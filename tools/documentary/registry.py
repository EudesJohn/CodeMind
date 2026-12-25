"""Local editorial registry. No network, AI, HTTP server or client-side roles.

The SQLite file is trusted local editorial tooling, not a multi-user security
boundary. Its owner can edit it. A public service needs authenticated principals
and protected storage before exposing these operations remotely.
"""
from __future__ import annotations

from contextlib import contextmanager
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sqlite3


CRITERIA = (
    'identity', 'publisher', 'authenticity', 'publication_date', 'currency',
    'relevance', 'depth', 'accuracy', 'bibliography', 'rights', 'availability',
    'curriculum',
)
OPERATIONS = {'retain_text', 'redistribute', 'lexical_index', 'embed',
              'send_to_model', 'adapt', 'publish_solution'}
STAGES = ('draft', 'documentary_analysis', 'verification', 'pedagogical_validation', 'published')
STAGE_ROLES = {'documentary_analysis': 'documentalist', 'verification': 'reviewer',
               'pedagogical_validation': 'pedagogue', 'published': 'publisher'}


def now() -> str:
    return datetime.now(timezone.utc).isoformat()


def canonical(value) -> str:
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(',', ':'))


def fingerprint(value) -> str:
    return hashlib.sha256(canonical(value).encode('utf-8')).hexdigest()


class EditorialError(ValueError):
    pass


class Registry:
    def __init__(self, path: str | Path):
        self.db = sqlite3.connect(str(path), timeout=10, isolation_level=None)
        self.db.row_factory = sqlite3.Row
        self.db.executescript('''
            PRAGMA foreign_keys=ON;
            CREATE TABLE IF NOT EXISTS actors (
                id TEXT NOT NULL, role TEXT NOT NULL, PRIMARY KEY(id,role));
            CREATE TABLE IF NOT EXISTS versions (
                id TEXT PRIMARY KEY, source_id TEXT NOT NULL, payload TEXT NOT NULL,
                digest TEXT NOT NULL, state TEXT NOT NULL DEFAULT 'draft',
                revision INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
            CREATE TABLE IF NOT EXISTS rights (
                version_id TEXT NOT NULL REFERENCES versions(id), operation TEXT NOT NULL,
                decision TEXT NOT NULL, evidence TEXT NOT NULL, actor TEXT NOT NULL,
                PRIMARY KEY(version_id,operation));
            CREATE TABLE IF NOT EXISTS reviews (
                version_id TEXT NOT NULL REFERENCES versions(id), criterion TEXT NOT NULL,
                digest TEXT NOT NULL, outcome TEXT NOT NULL, evidence TEXT NOT NULL,
                actor TEXT NOT NULL, PRIMARY KEY(version_id,criterion));
            CREATE TABLE IF NOT EXISTS publications (
                version_id TEXT PRIMARY KEY REFERENCES versions(id), manifest TEXT NOT NULL,
                digest TEXT NOT NULL, withdrawn INTEGER NOT NULL DEFAULT 0);
            CREATE TABLE IF NOT EXISTS events (
                sequence INTEGER PRIMARY KEY, version_id TEXT, actor TEXT NOT NULL,
                action TEXT NOT NULL, detail TEXT NOT NULL, at TEXT NOT NULL);
        ''')

    def close(self):
        self.db.close()

    @contextmanager
    def transaction(self):
        self.db.execute('BEGIN IMMEDIATE')
        try:
            yield
        except BaseException:
            self.db.execute('ROLLBACK')
            raise
        else:
            self.db.execute('COMMIT')

    def bootstrap(self, actor: str):
        """Local owner initialization, refused once any actor exists."""
        if not actor.strip():
            raise EditorialError('actor_required')
        with self.transaction():
            if self.db.execute('SELECT 1 FROM actors LIMIT 1').fetchone():
                raise EditorialError('already_initialized')
            self.db.execute('INSERT INTO actors VALUES (?,?)', (actor, 'admin'))
            self.event(None, actor, 'bootstrap', {})

    def require(self, actor: str, role: str):
        if not self.db.execute('SELECT 1 FROM actors WHERE id=? AND role=?', (actor, role)).fetchone():
            raise EditorialError('role_required:' + role)

    def grant(self, admin: str, actor: str, role: str):
        if not actor.strip() or role not in {'admin', 'collector', 'rights', 'documentalist', 'reviewer', 'pedagogue', 'publisher'}:
            raise EditorialError('invalid_role_or_actor')
        with self.transaction():
            self.require(admin, 'admin')
            self.db.execute('INSERT OR IGNORE INTO actors VALUES (?,?)', (actor, role))
            self.event(None, admin, 'grant', {'actor': actor, 'role': role})

    def event(self, version: str | None, actor: str, action: str, detail):
        self.db.execute('INSERT INTO events(version_id,actor,action,detail,at) VALUES (?,?,?,?,?)',
                        (version, actor, action, canonical(detail), now()))

    def get(self, version: str):
        row = self.db.execute('SELECT * FROM versions WHERE id=?', (version,)).fetchone()
        if row is None:
            raise EditorialError('unknown_version')
        return row

    def create(self, actor: str, source: str, payload: dict) -> str:
        """Immutability: a changed payload always receives a new version id."""
        if not source or not isinstance(payload, dict):
            raise EditorialError('invalid_source')
        digest = fingerprint(payload)
        version = source + ':' + digest
        with self.transaction():
            self.require(actor, 'collector')
            if not self.db.execute('SELECT 1 FROM versions WHERE id=?', (version,)).fetchone():
                self.db.execute('INSERT INTO versions(id,source_id,payload,digest,created_at) VALUES (?,?,?,?,?)',
                                (version, source, canonical(payload), digest, now()))
                self.event(version, actor, 'acquire', {'digest': digest})
        return version

    def decide_right(self, actor: str, version: str, operation: str, decision: str, evidence: str):
        if operation not in OPERATIONS or decision not in {'allowed', 'denied', 'unknown'} or not evidence.strip():
            raise EditorialError('invalid_rights_decision')
        with self.transaction():
            self.require(actor, 'rights')
            self.get(version)
            self.db.execute('INSERT OR REPLACE INTO rights VALUES (?,?,?,?,?)',
                            (version, operation, decision, evidence, actor))
            # A rights change invalidates the review chain and any live publication.
            self.db.execute('DELETE FROM reviews WHERE version_id=?', (version,))
            self.db.execute("UPDATE versions SET state='draft',revision=revision+1 WHERE id=?", (version,))
            self.db.execute('UPDATE publications SET withdrawn=1 WHERE version_id=?', (version,))
            self.event(version, actor, 'rights', {'operation': operation, 'decision': decision, 'evidence': evidence})

    def allowed(self, version: str, operation: str) -> bool:
        row = self.db.execute('SELECT decision FROM rights WHERE version_id=? AND operation=?', (version, operation)).fetchone()
        return row is not None and row['decision'] == 'allowed'

    def review(self, actor: str, version: str, criterion: str, outcome: str, evidence: str):
        if criterion not in CRITERIA or outcome not in {'satisfied', 'insufficient', 'not_applicable'} or not evidence.strip():
            raise EditorialError('invalid_review')
        role = 'rights' if criterion == 'rights' else 'pedagogue' if criterion == 'curriculum' else 'reviewer' if criterion in {'accuracy', 'depth', 'currency', 'relevance'} else 'documentalist'
        with self.transaction():
            self.require(actor, role)
            row = self.get(version)
            if row['state'] == 'published':
                raise EditorialError('published_version_immutable')
            self.db.execute('INSERT OR REPLACE INTO reviews VALUES (?,?,?,?,?,?)',
                            (version, criterion, row['digest'], outcome, evidence, actor))
            self.db.execute('UPDATE versions SET revision=revision+1 WHERE id=?', (version,))
            self.event(version, actor, 'review', {'criterion': criterion, 'outcome': outcome, 'evidence': evidence})

    def blockers(self, version: str) -> list[str]:
        row = self.get(version)
        payload = json.loads(row['payload'])
        errors = []
        if fingerprint(payload) != row['digest']:
            errors.append('content_integrity')
        reviews = {x['criterion']: x for x in self.db.execute('SELECT * FROM reviews WHERE version_id=?', (version,))}
        for criterion in CRITERIA:
            review = reviews.get(criterion)
            if review is None or review['digest'] != row['digest'] or review['outcome'] == 'insufficient':
                errors.append('review_missing:' + criterion)
        for operation in payload.get('operations', []):
            if operation not in OPERATIONS or not self.allowed(version, operation):
                errors.append('rights_missing:' + operation)
        if not payload.get('operations'):
            errors.append('operations_required')
        for block in payload.get('blocks', []):
            if not block.get('anchor') or not block.get('text') or hashlib.sha256(block['text'].encode()).hexdigest() != block.get('sha256'):
                errors.append('passage_not_locatable')
        if not payload.get('blocks') or not payload.get('url') or not payload.get('raw_sha256'):
            errors.append('source_evidence_required')
        return sorted(set(errors))

    def transition(self, actor: str, version: str, target: str, expected_revision: int):
        if target not in STAGE_ROLES:
            raise EditorialError('invalid_transition')
        with self.transaction():
            self.require(actor, STAGE_ROLES[target])
            row = self.get(version)
            if row['revision'] != expected_revision:
                raise EditorialError('concurrent_change')
            if STAGES.index(target) != STAGES.index(row['state']) + 1:
                raise EditorialError('editorial_transition_forbidden')
            if target == 'published':
                blockers = self.blockers(version)
                if blockers:
                    raise EditorialError(','.join(blockers))
                manifest = {'schemaVersion': 1, 'version': version, 'contentDigest': row['digest'],
                            'rights': [dict(x) for x in self.db.execute('SELECT * FROM rights WHERE version_id=? ORDER BY operation', (version,))],
                            'reviews': [dict(x) for x in self.db.execute('SELECT * FROM reviews WHERE version_id=? ORDER BY criterion', (version,))],
                            'actor': actor, 'at': now()}
                self.db.execute('INSERT OR REPLACE INTO publications VALUES (?,?,?,0)',
                                (version, canonical(manifest), fingerprint(manifest)))
            self.db.execute('UPDATE versions SET state=?,revision=revision+1 WHERE id=?', (target, version))
            self.event(version, actor, 'transition', {'from': row['state'], 'to': target})

    def published(self) -> list[dict]:
        return [json.loads(row['payload']) for row in self.db.execute(
            "SELECT v.* FROM versions v JOIN publications p ON p.version_id=v.id WHERE p.withdrawn=0 AND v.state='published'")
                if not self.blockers(row['id'])]

    def withdraw(self, actor: str, version: str, reason: str):
        if not reason.strip():
            raise EditorialError('reason_required')
        with self.transaction():
            self.require(actor, 'publisher')
            self.get(version)
            self.db.execute('UPDATE publications SET withdrawn=1 WHERE version_id=?', (version,))
            self.event(version, actor, 'withdraw', {'reason': reason})

    def backup(self, destination: Path):
        if destination.exists():
            raise EditorialError('backup_destination_exists')
        target = sqlite3.connect(str(destination))
        try:
            self.db.backup(target)
        finally:
            target.close()
