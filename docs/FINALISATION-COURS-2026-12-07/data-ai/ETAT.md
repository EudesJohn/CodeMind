# État data-ai et relais auteur

Les neuf cours restent **en cours**. Aucune remise finale ready_for_review ni décision completed ne sont déclarées. Le périmètre complet et ses approfondissements obligatoires restent ouverts dans chaque matrice.

| Cours | Rapport | Matrice | État |
| --- | --- | --- | --- |
| sqlite | [sqlite.md](sqlite.md) | `evidence/course-finish-20261207/data-ai/courses/sqlite.json` | in_progress |
| r | [r.md](r.md) | `evidence/course-finish-20261207/data-ai/courses/r.json` | in_progress |
| excel | [excel.md](excel.md) | `evidence/course-finish-20261207/data-ai/courses/excel.json` | in_progress |
| machine-learning | [machine-learning.md](machine-learning.md) | `evidence/course-finish-20261207/data-ai/courses/machine-learning.json` | in_progress |
| ai-prompts | [ai-prompts.md](ai-prompts.md) | `evidence/course-finish-20261207/data-ai/courses/ai-prompts.json` | in_progress |
| ai-engineering | [ai-engineering.md](ai-engineering.md) | `evidence/course-finish-20261207/data-ai/courses/ai-engineering.json` | in_progress |
| postgresql | [postgresql.md](postgresql.md) | `evidence/course-finish-20261207/data-ai/courses/postgresql.json` | in_progress |
| power-bi | [power-bi.md](power-bi.md) | `evidence/course-finish-20261207/data-ai/courses/power-bi.json` | in_progress |
| pyspark | [pyspark.md](pyspark.md) | `evidence/course-finish-20261207/data-ai/courses/pyspark.json` | in_progress |

Production réservée : `app/lib/data/curricula/professional_data.dart`, SHA-256 `ed284b460cc7b7736bdc4001a7670ea475b2a467de106c6ffa5e1a2829692c2d`. Les identifiants historiques sont conservés. Les 90 modules ont des questions propres. Parmi les vingt propositions v2 gelées, dix-neuf sont intégrées et liées à une revue préparatoire ; Power Query M reste retenue pour sa source de gestion des erreurs. La correction venv reste retenue pour sa lecture source. Ces limites ne valent pas acceptation de cours.

Preuves : `isolated-export-receipt.json`, `validation.json`, `execution-index.json`, `proposal-verification.json`, projets SQLite et IA locale, et `bundle-verification.json`. Dix exemples SQLite révisés ont réussi ; huit IA locaux se sont exécutés ; deux nouvelles manipulations SQLite et deux IA ont été éprouvées. Le premier écart de banc SQLite 9 est conservé et sa correction ciblée a réussi.

Limites : le projet IA utilise un double local sans modèle réel ; le projet SQLite a un reçu et une restauration relue mais son dernier code de sortie shell a été perdu au redémarrage. Excel a produit des résultats partiels avant erreur de banc puis timeout ; ML a passé le premier nouvel exemple avant blocage natif au chargement de metrics. R, PostgreSQL et PySpark n’ont pas été exécutés. Les trois anciens programmes ML restent identiques à la baseline, sans réouverture du défaut PCA ; les journaux bruts antérieurs manquent encore.

Continuité précise : `evidence/course-finish-20261207/data-ai/handoff-current.md`. Journal append-only : `worklog.jsonl`. Aucun Flutter, Gradle, pub, build, téléphone, installation globale ou appel modèle payant. La revue indépendante et l’intégration sont obligatoires avant toute décision finale.

Relais exclusif actuel : `ses_dae18bafcffeoI23McdaGlAggF`. Le paquet v3 `evidence/course-finish-20261207/data-ai/v3/delivery-sqlite-core/manifest.json` fige huit nouvelles leçons SQLite, 71 contrôles SQL et 27 contrôles complémentaires de projet. SHA-256 : `967b742235e4007a6f6632e47fe5bc5ec9848b9d3bf3e551454b65a664258e8b`. Les exemples exacts et variantes sont liés à leurs processus ; parsing Dart réussi, intégration et compilation non déclarées. Les trente-quatre empreintes de production/propositions antérieures sont préservées. Les neuf matrices courantes rapprochent les ajouts v2 de leur photographie intégrée ; SQLite possède désormais des attentes mesurables et des références non ambiguës aux deux reçus historiques SQLite 9.

Le nouveau projet ouvre la sauvegarde historique en lecture seule, vérifie une copie restaurée et ses refus, puis contrôle le dernier siège entre deux utilisateurs distincts. Ses 27 contrôles ont un code de processus 0 ; ils ne réécrivent pas le reçu historique et ne certifient ni charge, ni pannes, ni WAL. Voir le cahier `sqlite-v3-project-continuation.md`.

Second paquet v3 : `evidence/course-finish-20261207/data-ai/v3/followup/delivery-prerequisites/manifest.json`, SHA-256 `1a5a47c89ecbfb863baf4de1243bc10ccc153ca9a4841e0dd90ec062bd2424f5`. Trois nouveaux préalables ML sont proposés avant modèle/pipeline/réseaux, avec quinze cas passés en Python standard et aucun import ML natif. La version v3 de la leçon M retenue lie désormais le contrat try réellement lu et corrige ses explications ; son exécution M reste ouverte. La correction venv est également sourcée par les corps Python/sklearn lus, sans création d’environnement ni installation. Voir `prealables-v3.md`.

Gel de production : `production-freeze-supervision.json`, SHA-256 `14e46e976bf2381820325a8a8a3502645712724ffcdd45edbc252542e142c5a3`. La reprise dans app/lib doit être explicitement ordonnée par le coordinateur. Les dossiers de preuves et propositions peuvent continuer selon la propriété exclusive courante. Le prochain relais détaillé est `evidence/course-finish-20261207/data-ai/handoff-current-v3.md` ; le reçu d’arrêt v3, lorsqu’il existe, prime sur les indications d’auteur actif de cet historique.
