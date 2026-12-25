# Vérification des éditeurs intégrés — 6 décembre 2026

La vérification porte sur les sources locales `0.8.3+11`. Les preuves de cette campagne sont conservées dans `evidence/editor-audit-2026-12-06-r1/`. L’analyse statique est sans anomalie et la suite complète compte **806 tests Flutter réussis**, dont **127 scénarios d’éditeurs couvrant les 56 cours**. Les résultats Android sont en cours de collecte.

## Ce que l’application propose réellement

Le catalogue contient 56 cours et 5 833 étapes. Il définit **606 espaces de code guidé dans six cours**, **5 600 carnets de pratique**, **54 exercices à compléter dans 18 cours**, ainsi qu’un éditeur de projets HTML/CSS. Les champs des dossiers de projet et des notes documentaires sont des espaces de rédaction supplémentaires, couverts par leurs tests dédiés.

L’éditeur de code effectue des contrôles structurels et ne fournit pas d’interpréteur général. L’aperçu HTML affiche un document local avec JavaScript et chargements réseau désactivés. CSS et React disposent d’exemples de référence vérifiés sur le poste, mais pas d’un aperçu exécutant le programme saisi dans l’application. Les 50 autres cours n’ont pas d’éditeur de code guidé : leur carnet conserve du code et des notes, sans compiler ni exécuter le langage.

## Périmètre des essais

- L’inventaire parcourt les 5 833 étapes : validité des quiz, présence des consignes, solutions acceptées, code vide, modèle incomplet et solution entièrement commentée refusés, réponses des exercices et consignes de pratique.
- Les essais d’interface ouvrent le premier et le dernier éditeur de code de chaque cours concerné, ainsi que la première référence HTML de navigateur. Chaque autre espace de code utilise le même composant, mais toutes les leçons ne sont pas ouvertes individuellement dans l’interface.
- Un carnet est ouvert pour chacun des 56 cours ; les 54 exercices à compléter sont tous ouverts et testés.
- Les scénarios vérifient les accents, tabulations, retours à la ligne, emoji et caractères japonais, la conservation exacte des brouillons après réouverture, l’annulation et la confirmation de réinitialisation, les erreurs de stockage et leur reprise, le rejet d’une réponse incorrecte, puis la réussite et la progression enregistrée.
- Une modification après correction annule la vérification du code. Un carnet sauvegardé seul n’attribue ni validation ni points. Les ateliers demandent aussi le quiz et, lorsque requis, le carnet de pratique.
- Les mêmes scénarios utilisent une petite fenêtre de 320 × 640 dans les tests Flutter et le stockage Android réel sur le Motorola Edge 2024 sous Android 16. La saisie des scénarios Android est pilotée par le banc Flutter ; ce n’est pas une vérification manuelle de tous les claviers Android.
- Le projet HTML/CSS est testé avec aperçu, échec d’enregistrement, sauvegarde lente et réouverture. Les essais Android utilisent le paquet séparé `dev.coderebuild.code_libre.editor_audit`.

La suite de 127 scénarios comporte 13 essais de code, 56 essais de carnet, 54 exercices à compléter, trois régressions de fermeture avec sauvegarde lente et un projet HTML/CSS. `flutter-summary.json` et `flutter-tests-final.jsonl` contiennent les résultats de la suite complète, terminée en 199 secondes, sans test ignoré.

## Défaut reproduit et corrigé

La fermeture d’une leçon ne plaçait pas l’écran dans son état occupé. Pendant une écriture lente, le code, le carnet ou la réponse d’exercice pouvaient encore accepter une mise à jour du clavier. L’écran se fermait ensuite avec une sauvegarde antérieure au dernier texte affiché.

Trois tests ont reproduit cette perte de saisie avant correction, puis sont passés après correction. La fermeture verrouille maintenant les champs et les actions jusqu’à la fin de la sauvegarde ; un échec rend l’écran à nouveau modifiable. Les journaux sont `slow-close-before.log` et `slow-close-after.log`. Les scénarios résident dans `app/test/editor_audit_scenarios.dart` et sont partagés entre les essais Flutter et Android.

## Inventaire par cours

Tous les cours ci-dessous possèdent 100 carnets de pratique. Les compteurs représentent des étapes utilisant un composant partagé.

| Cours | Éditeurs de code guidé | Exercices à compléter |
| --- | ---: | ---: |
| HTML | 106 | 0 |
| CSS | 100 | 0 |
| Python | 100 | 0 |
| JavaScript | 100 | 0 |
| TypeScript | 100 | 0 |
| React | 100 | 0 |
| Next.js | 0 | 0 |
| PHP | 0 | 0 |
| Java | 0 | 0 |
| C# | 0 | 0 |
| Go | 0 | 0 |
| Ruby | 0 | 0 |
| Kotlin | 0 | 0 |
| Lua | 0 | 0 |
| C | 0 | 0 |
| C++ | 0 | 0 |
| Rust | 0 | 0 |
| Assembleur | 0 | 0 |
| Verilog | 0 | 0 |
| Solidity | 0 | 0 |
| Swift | 0 | 0 |
| SwiftUI | 0 | 0 |
| Dart | 0 | 0 |
| Unity | 0 | 0 |
| Godot | 0 | 0 |
| Pygame | 0 | 0 |
| GDScript | 0 | 0 |
| Roblox | 0 | 0 |
| Luau | 0 | 0 |
| SQLite | 0 | 0 |
| R | 0 | 0 |
| Excel | 0 | 0 |
| Machine Learning | 0 | 0 |
| Prompts IA | 0 | 0 |
| Terminal | 0 | 0 |
| Git | 0 | 0 |
| Docker | 0 | 0 |
| Kubernetes | 0 | 0 |
| Ingénierie IA | 0 | 3 |
| Angular | 0 | 3 |
| Arduino | 0 | 3 |
| ASP.NET Core | 0 | 3 |
| Chimie | 0 | 3 |
| COBOL | 0 | 3 |
| Cybersécurité | 0 | 3 |
| Django | 0 | 3 |
| Flutter | 0 | 3 |
| Node.js | 0 | 3 |
| Physique | 0 | 3 |
| Automates industriels | 0 | 3 |
| PostgreSQL | 0 | 3 |
| Power BI | 0 | 3 |
| PowerShell | 0 | 3 |
| PySpark | 0 | 3 |
| Tailwind CSS | 0 | 3 |
| Vue | 0 | 3 |
| **Total** | **606** | **54** |

## Références exécutées sur le poste

- Python : 300 cas dans 100 ateliers, tous réussis.
- JavaScript : 300 cas dans 100 ateliers, tous réussis.
- TypeScript 6.0.3 : 100 solutions compilées en mode strict, puis 300 cas exécutés, tous réussis.
- Démarrage Python : 96 essais des exemples originaux et français, aucun échec ; seule la comparaison des espaces est normalisée.
- HTML/CSS/React : 300 références, 400 vérifications Chromium incluant React avec et sans Strict Mode, aucun échec.

Le total est de 996 essais Python/JavaScript/TypeScript, en plus des 400 contrôles Chromium. L’intégrité de la bibliothèque et ses 25 tests documentaires passent également. Ces résultats vérifient les solutions de référence. Ils ne constituent pas une exécution du code de l’utilisateur dans l’application Android.

## Reproduire les contrôles

Depuis `app/`, avec Flutter et Dart configurés :

```powershell
dart run tool/audit_editors.dart ../evidence/nouvel-audit/inventory.json
flutter test --no-pub --concurrency=2 --reporter expanded
flutter analyze --no-pub
```

Depuis la racine, avec le téléphone connecté :

```powershell
.\tools\verify_editors_device.ps1 -EvidenceDirectory 'D:\Coddy-Rebuild\evidence\nouvel-audit\device'
```

Le dossier de preuves doit être nouveau. Le paramètre `-Smoke` ne couvre qu’un sous-ensemble de cours et ne suffit pas à revendiquer la vérification de tout le catalogue. Si les dépendances Android de test ne sont pas déjà en cache, `-OnlineDependencies` utilise le proxy configuré. Le script vérifie le nom du paquet avant l’installation et compare l’empreinte de l’application principale avant et après les essais.
