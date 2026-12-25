# Audit des quinze cours de langages et systèmes

## Raccord des corrections contrôlé le11décembre2026

Les constats bornés ci-dessous ont désormais leurs corrections intégrées :8V3après correction des quiz/exercice et avis favorable d'adoption,2compléments EEPROM/PLC relus,12modules réservés enrichis,alignement Kotlin1.8.0 et56rattachements documentaires. Aucun module principal effectif du lot ne reste sans documentTopics dans le catalogue compilé. Ce constat ne ferme pas les limites de couverture partielle des sources, de runtime ou d'évaluation indépendante du cours entier.

Le contrôle de liaison réelle est `languages-systems-coordination/FINAL-LOT-INTEGRATION.json` :11ajouts,681modifications attendues,anciensIDs/ordre/supplémentaires conservés,93sources vérifiées. L'analyse SDK de toute l'application passe après raccord et leZIPv2 réellement publié est contrôlé par `FINAL-ASSET-VERIFICATION.json`. Voir [la remise finale](REMISE-LANGAGES-SYSTEMES-2026-12-11.md) pour les avis attribués et la matrice d'exécutions/limites. **Aucun cours entier n'est accepté ;0/56reste.** Les constats ci-dessous conservent l'état audité avant intégration.

La relecture indépendante est attribuée à `ses_d9c7e77e5ffehOvWC7g0B567Gq`. Ce rapport est transcrit par la coordination depuis sa réponse réelle, car cet agent impose une lecture seule stricte, y compris pour les rapports. La relecture reste ciblée : les 477 leçons principales présentes dans le relevé des quinze cours ne sont pas toutes validées pédagogiquement.

Le correctif Verilog 9 reçoit un avis favorable borné : programme publié identique au fichier autonome, seul module réservé changé, dix IDs préservés, deux questions cohérentes, instants et mutant vérifiés par raisonnement indépendant. Cet avis est conservé avec l'attribution et les SHA dans `languages-systems-coordination/verilog-independent-review-transcript.json`. Aucune simulation RTL ni validation physique n'est revendiquée.

| Priorité | Cours / activités | Manque confirmé | Suite attribuée |
| --- | --- | --- | --- |
| P1 | Verilog, Solidity, Arduino, PLC | Huit leçons V3 déjà rédigées ne figurent ni dans la production Dart ni dans le ZIP matériel distribué. Les 65 artefacts du manifest V3 correspondent aux SHA/tailles ; le manifest conserve `applicationIntegrated=false` et `targetRuntimeExecuted=false`. | Même auditeur : contre-revue des huit candidats avant raccord, puis coordination avec les ajouts EEPROM/PLC. |
| P2 | `cpp-pro-7-1`, `rust-pro-5-1` | Première lambda / closure utilisée avant son explication locale. | Auteur natif : programme complet, syntaxe, prédicat, parcours paresseux et cas vide/refus/mixte. |
| P2 | `c-pro-9-1` | Politique d'accès concurrent demandée sans atelier C de synchronisation. | Auteur natif : laboratoire C17/pthreads Linux avec invariant protégé, création/jonction et erreurs. |
| P2 | `java-pro-9-1` | Rollback et migration JDBC demandés sans moteur, pilote, connexion ni schéma réalisables. | Auteur Java/C# : conserver l'exemple JUnit, ajouter une préparation JDBC versionnée et des essais distincts. |
| P2 | `csharp-pro-9-1`, `csharp-pro-10-1` | Démonstration concurrente sans assertions ; `dotnet test` demandé sans projet de tests introduit. | Auteur Java/C# : expliquer `lock` et préparer un projet de tests versionné avec mutant. |
| P2 | `go-pro-5-1`, `ruby-pro-8-1` | Deux textes correctifs déjà distribués restent absents des modules. | Auteur Go/Ruby : raccorder les explications du manifest existant sans réécrire les corrections de code déjà livrées. |
| P2 | `go-pro-9-1`, `ruby-pro-10-1` | Fuzzing/benchmark et Gemfile/gemspec non expliqués malgré les fichiers déjà fournis. | Auteur Go/Ruby : préparation et commandes reproductibles reliées aux fichiers distribués. |
| P2 | Kotlin, première suspension et bibliothèques | Premier atelier coroutines en 1.11.0, autres ateliers en 1.8.0 sans environnement commun expliqué ; test de temps virtuel non exécuté. | Auteur d'exécution : unifier ou isoler explicitement les éditions avec preuves propres aux versions. |
| P2 | 60 modules principaux du lot | `documentTopics=[]` après correction Verilog, malgré des références générales de programme. | Recherche documentaire : rattacher les passages utiles aux notions sans assimiler le lien à une validation pédagogique. |

Les huit IDs V3 non raccordés sont `verilog-hw-datapath-pipeline`, `verilog-hw-cdc-timing-evidence`, `solidity-hw-bounded-abi`, `solidity-hw-migration-roles`, `arduino-hw-bounded-serial-pwm`, `arduino-hw-atomic-config`, `plc-hw-scaled-regulator` et `plc-hw-register-freshness-restart`. Leurs candidats, ancres et préalables sont sous `evidence/course-finish-20261209/acceleration/systems-hardware/v3/`.

Le signalement Lua initial est retiré : `regles-v1\n` mesure bien dix octets et les indices 10/11 sont cohérents. Les défauts déjà corrigés de somme C, concept C++, `string_view`, threads/poison Rust et écritures partielles assembleur ne sont pas réémis. Les résultats des nouveaux laboratoires restent distincts de l'acceptation d'une formation entière.
