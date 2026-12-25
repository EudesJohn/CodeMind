"""Local simulations of the transition between coordination and the next agent."""
import json
from pathlib import Path
import tempfile
import time
import unittest
from unittest.mock import patch

import server
from test_server import COORDINATOR, WORKER, FakeAPI


class ContinuityTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        self.registry = self.root / 'evidence/supervision-20261207/ownership.json'
        self.registry.parent.mkdir(parents=True)
        self.write_registry()
        self.api = FakeAPI()
        for session in self.api.sessions.values():
            session['location']['directory'] = str(self.root)
            session['time']['idle'] = int((time.time() - 1200) * 1000)
            session['outcome'] = 'succeeded'
        self.posts = []
        call = self.api.call

        def request(method, path, body=None):
            if method == 'post' and path.endswith('/synthetic'):
                self.posts.append((path, body))
                if self.api.lose_prompt_ack:
                    raise server.ChatError('Lost response', 504)
                return {'data': {'id': body['id'], 'sessionID': path.split('/')[-2]}}
            return call(method, path, body)

        self.api.call = request
        self.chat = self.restore()

    def write_registry(self, owner=COORDINATOR, status='pending'):
        self.registry.write_text(json.dumps(dict(supervisorSessionID=owner, buildOwnerSessionID=owner,
                                               chatRuntime='runtime', buildState=status)), encoding='utf-8')

    def restore(self):
        return server.TeamChat(self.api, self.root / 'runtime', COORDINATOR, project=self.root,
                               relay_sessions=[COORDINATOR, WORKER])

    def notify(self, kind='idle', session=COORDINATOR):
        return self.chat.continuity(session, COORDINATOR, kind, 'b' * 32)

    def test_idle_delivery_is_synthetic_and_persists_across_restart(self):
        result = self.notify()
        self.chat = self.restore()
        self.assertEqual(self.notify(), result)
        self.assertEqual(len(self.posts), 1)
        path, body = self.posts[0]
        self.assertEqual(path, f'/api/session/{COORDINATOR}/synthetic')
        self.assertTrue(body['resume'])
        self.assertEqual(self.chat.store.data['requests'], {})

    def test_transfer_during_activity_read_prevents_delivery(self):
        request = self.api.call

        def transfer(method, path, body=None):
            if path.endswith('/active'):
                self.write_registry(WORKER)
            return request(method, path, body)

        with patch.object(self.api, 'call', side_effect=transfer), self.assertRaises(server.ChatError):
            self.notify()
        self.assertEqual(self.posts, [])

    def test_neither_a_pending_nor_a_confirmed_relay_can_be_woken(self):
        for sid in (COORDINATOR, WORKER):
            for status in ('preparing', 'created', 'error', 'queued'):
                self.chat.store.data['relays'] = {sid: {'status': status, 'sourceID': sid, 'successorID': 'ses_next'}}
                with self.subTest(session=sid, status=status), self.assertRaises(server.ChatError):
                    self.notify('review', WORKER)
        self.assertEqual(self.posts, [])

    def test_uncertain_notice_is_not_resent(self):
        self.api.lose_prompt_ack = True
        with self.assertRaises(server.ChatError):
            self.notify()
        self.api.lose_prompt_ack = False
        self.chat = self.restore()
        with self.assertRaises(server.ChatError):
            self.notify()
        self.assertEqual(len(self.posts), 1)

    def test_relay_raced_with_auto_attempt_does_not_retry(self):
        self.chat.sessions[WORKER] = {'canRelay': True}
        self.chat.store.data['relays'][WORKER] = {'sourceID': WORKER, 'status': 'created', 'successorID': 'ses_next'}
        with self.assertRaises(server.ChatError):
            self.chat.relay(WORKER, only_if_new=True)
        self.assertFalse(any(method == 'post' for method, *_ in self.api.calls))

    def test_active_recent_or_finished_mission_is_not_resumed(self):
        self.api.active[COORDINATOR] = {'type': 'running'}
        with self.assertRaises(server.ChatError):
            self.notify()
        self.api.active.clear()
        self.api.sessions[COORDINATOR]['time']['idle'] = int(time.time() * 1000)
        with self.assertRaises(server.ChatError):
            self.notify()
        self.write_registry(status='delivery_verified')
        with self.assertRaises(server.ChatError):
            self.notify('review', WORKER)
        self.assertEqual(self.posts, [])

    def test_handoff_notice_does_not_restart_an_active_agent(self):
        self.api.active[WORKER] = {'type': 'running'}
        self.notify('handoff', WORKER)
        self.assertFalse(self.posts[0][1]['resume'])


if __name__ == '__main__':
    unittest.main()
