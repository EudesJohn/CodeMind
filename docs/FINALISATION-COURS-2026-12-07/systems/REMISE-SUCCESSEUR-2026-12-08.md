# Remise systems — continuation successor 2026-12-08

Production réservée : `app/lib/data/curricula/professional_systems.dart`.
SHA transféré contrôlé avant reprise : `babcbeb48451a492f480704faf588bb83f0fd9b7001107e894a4e9fdae32e22e`; SHA après changements de cette continuation : `e2e073468f72cea3bbbe5bb82f71a91e6c262e21aaf9871276a4130f6159ff09`.

## Portée réellement lue

Le diff baseline → SHA transféré a d'abord été affiché : les corrections héritées retirent les prérequis externes d'Assembly, Solidity et Arduino et ajoutent leurs explications locales. Le fichier de travail n'avait pas de commit Git exploitable; la comparaison a donc utilisé le snapshot baseline conservé.

Les paquets `*-unique.md` et les sélections de manuels sont des extractions. Dans cette continuation, seuls les intervalles affichés dans `readings/successor-reading-record.json` sont revendiqués comme lus. Je ne revendique pas une relecture humaine complète des 212 leçons principales exportées.

## Changements intégrés

- **C** : Ajout d'une leçon complète sur les plages de int, limits.h et la vérification avant addition, avec deux sections et deux questions. Export : 118 activités enregistrées, 28 leçons principales, IDs historiques conservés = `True`.
- **C++** : Ajout d'une leçon complète sur copie, référence, string_view et durée de vie, avec compilation/procédure et deux questions. Export : 119 activités enregistrées, 29 leçons principales, IDs historiques conservés = `True`.
- **Rust** : Ajout d'une leçon complète sur let, u32 et if-expression, avec cas zéro/positif et deux questions. Export : 121 activités enregistrées, 31 leçons principales, IDs historiques conservés = `True`.
- **Assembly** : Prérequis C supprimé et autonomie locale conservée; les modules de registres et ABI ont des sections et quiz; les limites System V/Linux sont explicites. Export : 114 activités enregistrées, 24 leçons principales, IDs historiques conservés = `True`.
- **Verilog** : Ajout d'une leçon complète sur circuit/testbench, racine Icarus, compilation vvp et limites de la simulation, avec deux questions. Export : 114 activités enregistrées, 24 leçons principales, IDs historiques conservés = `True`.
- **Solidity** : Prérequis JavaScript supprimé et JavaScript expliqué localement; contrat Solidity 0.8.30 avec état, transaction et événement, sections et quiz. Export : 116 activités enregistrées, 26 leçons principales, IDs historiques conservés = `True`.
- **Arduino** : Prérequis C/C++ supprimés et constructions locales expliquées; sketch Uno R3 non bloquant avec millis, sections et quiz. Export : 116 activités enregistrées, 26 leçons principales, IDs historiques conservés = `True`.
- **PLC Programming** : Environnement CODESYS/ST/PLC_PRG en simulation précisé; sections et quiz complets pour R_TRIG et TON, avec limites des E/S simulées. Export : 114 activités enregistrées, 24 leçons principales, IDs historiques conservés = `True`.

## Export isolé

Commande Dart directe avec `app/.dart_tool/package_config.json`, sans Flutter/pub/Gradle : `evidence/course-finish-20261207/systems/isolated/20261208T211750425436Z/export-receipt.json`. Code de sortie `0`. Le premier essai après une proposition Verilog a été refusé par Dart à cause de `$` non échappés dans une chaîne; le banc a été corrigé puis l'export final a réussi. Cette limite est conservée dans le worklog.

## Limites et décision

Les runtimes natifs, NASM/GCC/C++, Rust, Icarus, solc/Remix VM, Arduino IDE/board et CODESYS n'ont pas été vérifiés ou exécutés. Les projets restent préparatoires. Les huit matrices restent `in_progress`, `readyForIndependentReview=false`; aucun cours n'est `completed` ou `accepted`. Le reviewer indépendant seul peut signer après une remise conforme.

Preuves : `courses/*.json`, `proposals/successor-complete-lessons-20261208.json`, `proofs/successor-static-checks-20261208.json`, `readings/successor-reading-record.json`.
