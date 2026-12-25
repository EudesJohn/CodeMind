# Régressions des tests historiques — 0.9

État au 6 décembre 2026 : corrections préparées à partir du journal `evidence/foundations-0.9/flutter-full-tests.log` et des sources présentes. Aucun test Flutter ni aucune build n’a été lancé dans cette intervention : la session parente a demandé de réserver l’exécution à une campagne unique après stabilisation des sources, pour éviter les conflits dans `build/unit_test_assets`.

## Échecs observés et corrections

| Test | Preuve dans le journal précédent | Correction ou dépendance |
| --- | --- | --- |
| `discovery_widget_test.dart` | Ligne 863 : le centre de l’onglet Exercice est hors de la fenêtre de 360 px ; ligne 885 : le champ de réponse est ensuite introuvable. Même séquence pour les autres cours de découverte. | Faire défiler l’onglet avant de le toucher ; utiliser le helper de quiz qui valide toutes les questions et place ses contrôles dans la fenêtre. Conserver le mauvais essai, la reprise, les erreurs enregistrées, les 20 XP et la restauration de la leçon terminée. |
| `browser_workshop_widget_test.dart` | Lignes 190–206 : React échoue dans l’ancien `showInList` en cherchant `code-to-practice`. | Aucun changement local : dépend du correctif du helper partagé effectué par la session parente. Le scénario exige toujours quiz, code correct et carnet enregistré avant complétion. |
| `expanded_languages_widget_test.dart` | Lignes 2015–2031 : TypeScript échoue dans l’ancien `showInList` en revenant à l’éditeur après un essai incorrect. | Dépend du correctif partagé. Choisir explicitement un atelier du programme historique `expandedCurricula` et vérifier ses trois questions pour conserver cette couverture après l’ajout des premiers pas. |
| `manuals_widget_test.dart` | Lignes 2071–2077 : le texte « sans avoir suivi un autre cours » n’est pas encore construit à 320 × 640 avec texte ×2. | Atteindre le paragraphe dans `manual-path-list` avant l’assertion. Conserver l’accès à l’introduction et la vérification que les premiers pas précèdent les lectures. |
| `course_outline_test.dart` | Lignes 833–841 : `pumpAndSettle` expire après ouverture de la documentation. | Précharger l’index `SuppliedDocuments` hors de l’horloge simulée, comme le catalogue de manuels déjà préchargé. Conserver l’ouverture des manuels après une recherche sans résultat et le contrôle du cours transmis à la documentation. |
| `offline_fonts_test.dart` | Lignes 2137–2145 : `pumpAndSettle` expire après ouverture de la documentation. | Précharger le même index. Adapter le chemin d’accès au contrat actuel : accueil du cours → Programme → Documentation → licences. Conserver les assertions sur chacune des six notices de polices embarquées et l’ouverture de `LicensePage`. |

Le plan de travail ne contient plus la référence : les sources actuelles la placent dans la carte Documentation, après les leçons du programme. Le test vérifie toujours les prérequis, l’environnement, le projet et le texte exact de la référence, dans ce nouvel emplacement. Le nombre de leçons et de chapitres affiché reste calculé depuis le catalogue ; aucun nombre historique fixe de leçons n’est introduit.

## Vérification de cette intervention

Aucune commande `flutter test` exécutée ; aucun résultat fonctionnel nouveau n’est revendiqué. Les contrôles de format Dart portent uniquement sur les cinq fichiers de tests modifiés. Le test des ateliers navigateur reste inchangé et doit être inclus dans la reprise groupée pour vérifier le helper partagé.

Contrôle exécuté depuis `app` :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' format --output=none --set-exit-if-changed test/discovery_widget_test.dart test/expanded_languages_widget_test.dart test/course_outline_test.dart test/manuals_widget_test.dart test/offline_fonts_test.dart
```

Résultat final : code de sortie `0`, `Formatted 5 files (0 changed)`. Le premier contrôle signalait uniquement un appel à reformater dans `course_outline_test.dart` ; il a été corrigé avec `patch` puis le contrôle a été relancé. Ce contrôle valide le format et l’analyse syntaxique du formateur, sans compilation ni exécution des scénarios Flutter.

La session parente a signalé un conflit de reconstruction des assets entre lancements simultanés, avec `Asset shaders/ink_sparkle.frag not found`. Cette erreur de cache n’a pas été rencontrée directement ici et n’apparaît pas dans le journal précédent consulté. Elle doit rester distincte des échecs fonctionnels ci-dessus.

Commande ciblée prévue, à exécuter par la session parente depuis `D:\Coddy-Rebuild\app` lorsque les sources et les assets sont stables :

```powershell
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = 'D:/tools/flutter'
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check test --no-pub --no-test-assets --concurrency=1 test/discovery_widget_test.dart test/expanded_languages_widget_test.dart test/browser_workshop_widget_test.dart test/course_outline_test.dart test/manuals_widget_test.dart test/offline_fonts_test.dart
```

`--no-test-assets` suppose que les assets de test existent déjà et correspondent aux sources stabilisées. Le résultat de cette commande reste à renseigner après exécution. Aucun défaut applicatif supplémentaire n’a été confirmé par une nouvelle exécution dans cette intervention.

## Reprise de la livraison du 6 décembre

La commande de compilation et d’installation a été relancée à la demande de l’utilisateur. La première campagne complète a arrêté la livraison avant Gradle : **956 tests Flutter réussis et 31 échecs**, après une analyse statique sans anomalie, 25 tests documentaires et 88 tests d’import réussis. Le journal est conservé dans `evidence/delivery-0.9/build-install-20261206-210228.log`.

Les corrections de cette reprise conservent les assertions sur les sauvegardes, la progression et les XP :

- Les scénarios font défiler les listes et les onglets avant de toucher ou lire un contrôle. Les mesures d’espacement utilisent des coordonnées dans le contenu, même quand le contrôle précédent a été détruit par une liste paresseuse.
- Les pannes simulées ciblent l’écriture manuelle testée. Pour la fermeture d’un éditeur, une nouvelle modification impose une écriture même si la sauvegarde automatique a déjà conservé la version précédente. Pour la vérification du code, la panne est injectée après le défilement, juste avant le déclenchement de l’écriture.
- Les tests ferment le message de sauvegarde échouée avant de toucher un bouton qu’il recouvre. Ils retirent le focus de l’éditeur avant de faire défiler la commande de vérification pour éviter que le déplacement automatique du curseur ne reprenne le défilement.
- Les chargements de documents et de blocs sont attendus avec `runAsync` au moment de leur ouverture ; un préchargement hors de l’horloge simulée ne suffit pas toujours à terminer les callbacks d’un futur réutilisé.
- Le contrôle de fin du programme comprend désormais les lectures et projets ajoutés après les ateliers. La sélection d’un chapitre repart du début du menu avant de chercher une option qui peut être hors écran.
- L’explication PHP nomme explicitement la « valeur de secours » utilisée lorsque la clé GET manque.

Les campagnes ciblées sont conservées dans `targeted-fixes-r1.log` et `targeted-fixes-r2.log`, dans le même dossier de preuves. Elles ont permis de repérer des étapes supplémentaires auparavant masquées par le premier échec. Après les derniers ajustements, les deux contrôles de navigation Django/TypeScript ainsi que le scénario complet `html/html-title` réussissent.

La reprise complète `build-install-r4.log` confirme ensuite **987 tests Flutter réussis, sans échec**, en 8 min 19 s. Elle conserve les 56 cours, 488 premiers pas, 6 321 étapes et 168 projets lors de l’export. Gradle termine la version release avec `BUILD SUCCESSFUL in 4m 57s` ; la signature, les métadonnées et les 17 assets runtime de l’APK sont vérifiés.

Le contrôle final de stabilité retient l’artefact parce que Flutter a régénéré `app/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java`. La comparaison de toutes les empreintes confirme que les autres fichiers du relevé initial n’ont pas changé. L’interruption reste enregistrée dans `release-r4/result.json`. Après cette vérification complémentaire, la mise à jour `adb install -r` réussit ; le téléphone confirme `0.9.0+12`, l’empreinte de l’APK installé correspond à la livraison et l’activité principale est au premier plan. Ces preuves finales sont conservées dans `release-r4/installed-verification.json` et détaillées dans [la livraison 0.9](LIVRAISON-0.9.md).
