# Code Libre pour Android — livraison du 13 décembre 2026

La campagne `0.11.0-20261213-03` a produit l’[APK 0.11.0+14 ARM64](../dist/code-libre-0.11.0-arm64.apk). La compilation a terminé à 13 h 17 UTC, l’inspection indépendante à 13 h 19 et le rapprochement final à 13 h 21. Les trois contrôles ont réussi.

| Propriété | Valeur contrôlée |
| --- | --- |
| Identifiant | `dev.coderebuild.code_libre` |
| Architecture | `arm64-v8a` |
| Android | API 24 minimum, cible 36 |
| Taille | 278 638 547 octets |
| SHA-256 de l’APK | `6b25261900db9ce3bca644490d98cc33a1e9923f6bb40357167a67754c8a96e6` |
| Signature | v2, un signataire de développement `Android Debug` |
| SHA-256 du certificat | `06df799ecc46a5565eec2d33116887ffa7a8a53baf8b07f20137ea03cd8d4eef` |

L’empreinte de l’APK concorde avec [SHA256SUMS.txt](../dist/SHA256SUMS.txt). Les dix APK précédents sont intacts. La campagne n’a contacté aucun téléphone. La dernière installation documentée reste la 0.10.0+13 du 7 décembre.

## Contrôles effectués

| Étape | Résultat |
| --- | --- |
| Documentation et manuels | 25 et 306 tests réussis |
| Analyse Flutter | Aucun diagnostic |
| Suite Flutter | 1 112 tests réussis en 19 min 38 s |
| Exemples sur ordinateur | 315 cas Python, 307 JavaScript, 308 TypeScript et 96 exemples Python de démarrage réussis |
| TypeScript | 101 solutions vérifiées en mode strict |
| Chromium | 400 vérifications sur 300 références HTML, CSS et React, aucun échec |
| Gradle hors connexion | `assembleRelease` réussi en 10 min 29 s |
| Sources | 4 214 empreintes identiques au gel, avant et après la campagne et lors du rapprochement |

Les contrôles de livraison couvrent 17 fichiers des moteurs d’exécution, 2 217 fichiers documentaires pour les 75 manuels et leurs 261 733 sections, ainsi que l’index et les 16 archives de projets reliées aux leçons par 137 associations. La [lecture indépendante du ZIP](../evidence/supervision-20261213/independent/inputs-0.11.0-20261213-03/apk-readback.json) confirme 3 942 entrées sans doublon. En incluant les fichiers annexes, elle a comparé les empreintes de 2 251 fichiers sous `manuals`, 17 sous `projects` et 19 sous `runtime`.

Les [56 cours](REMISE-COURS-2026-12-13.md) comptent 2 311 étapes principales et 4 500 activités complémentaires. Les décisions pédagogiques indépendantes restent en attente pour les 56 parcours. Les essais matériels et les projets des apprenants gardent les limites décrites dans le bilan des cours.

## Historique et preuves

La tentative 01 a révélé cinq attentes obsolètes sur des exemples web dans un test historique. Le [correctif](../evidence/supervision-20261213/independent/test-fix-review.json) protège les 656 comparaisons et les sauvegardes de 23 parcours. La tentative 02 a rencontré des dépassements de délai dans deux fichiers de références, avec quatre cas distincts en échec. Les [13 tests de ces fichiers](../evidence/supervision-20261213/campaign-02/serial.json) ont réussi en série. La coordination a réglé la concurrence Flutter sur un processus dans `tools/build_android.ps1` pour la tentative 03. Les assertions, les délais et les suites sont conservés.

- [Supervision et attributions](SUPERVISION-2026-12-13.md) · [Avis indépendant](../evidence/supervision-20261213/independent/inputs-0.11.0-20261213-03/review.json) · [Scellement](../evidence/supervision-20261210/delivery-preparation/inputs-0.11.0-20261213-03/seal-result.json)
- [Reçu terminal](../evidence/supervision-20261210/coordination-20261211/build/launch-0.11.0-20261213-03/terminal.json) · [Journal intégral](../evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261213-03-command.log) · [Résultat de la campagne](../evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261213-03/result.json)
- [Inspection indépendante](../evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261213-03/final-inspection.json) · [Métadonnées](../evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261213-03/artifact-badging.log) · [Certificat](../evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261213-03/artifact-certificate.log) · [Rapprochement final](../evidence/supervision-20261210/coordination-20261211/build/completed-0.11.0-20261213-03.json)
