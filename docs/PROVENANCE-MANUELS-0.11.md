# Attributions accessibles depuis les manuels

L’audit indépendant des ressources restantes a relevé un manque d’affichage : les fichiers documentaires conservaient les attributions, les versions, les transformations et les historiques Wikibooks, mais « Source et licence » ne les présentait pas explicitement. Le lecteur voyait surtout l’éditeur, l’URL générale et le texte de licence.

`ManualInfoScreen` utilise maintenant le composant `ManualProvenance` pour présenter les informations réellement présentes dans les métadonnées :

- l’édition consultée, l’attribution et les transformations de la copie, sous forme de texte sélectionnable ;
- les conditions de réutilisation explicitement enregistrées, dont les restrictions NC/ND des originaux Unity ;
- les historiques d’auteurs des pages, avec l’ouverture du lien permanent de l’édition et de son historique.

La liste des historiques se déplie sur demande. Les URL passent par le même validateur d’originaux que le reste du lecteur et par sa fonction d’ouverture existante. Les historiques identiques sont regroupés ; une URL locale, non HTTPS ou comportant des identifiants ne reçoit pas de bouton. Les champs absents restent absents de l’affichage. Ce composant ne fabrique ni attribution ni autorisation de réutilisation.

Les sources documentaires et leurs empreintes ne sont pas modifiées par ce changement. Les notices Cg et les trois variantes WTFPL relevées dans l’audit restent à préciser par le propriétaire de l’import ; les afficher ne modifie pas leurs droits d’origine.

## Vérifications

Les **six tests de widgets de provenance ont réussi** dans `app/test/manual_provenance_test.dart` : informations sélectionnables, ouverture des URL exactes, rejet des URL inadmissibles, restrictions explicites à 320 pixels avec texte agrandi à 200 %, absence de métadonnées inventées et raccordement dans l’écran « Source et licence » existant.

L’analyse ciblée finale du composant, de l’écran et des tests retourne **`No issues found!`, code 0**. Le contrôle du formateur indique **deux fichiers, zéro changement, code 0**.

Le ciblage Flutter central du 7 décembre 2026 a terminé avec **40 tests réussis, aucun échec, code 0**, en **25,7 secondes** selon les horaires enregistrés. Il réunit les six tests de provenance et huit tests de reprise du lecteur, ainsi que 26 tests de parcours, de progression des langages et d’environnement. Le [reçu de vérification](../evidence/delivery-0.10/flutter-regressions-1/verification.json) donne la commande et les horaires ; la [sortie complète](../evidence/delivery-0.10/flutter-regressions-1/command-output.log) confirme `+40: All tests passed!`. L’intégrateur a exécuté cette commande depuis `app/` :

```powershell
D:\tools\flutter\bin\flutter.bat --no-version-check test --no-pub --concurrency=2 --reporter expanded test/learning_route_widget_test.dart test/manual_catalog_retry_test.dart test/manual_provenance_test.dart test/language_foundations_progression_test.dart test/example_environment_test.dart
```

Ces résultats incluent le rendu des widgets dans le banc Flutter. Ils ne constituent pas une vérification visuelle sur téléphone ni une validation de toute la compilation Android. L’auteur de ce lot a uniquement actualisé les rapports après lecture des preuves ; la campagne Flutter/Gradle reste centralisée par l’intégrateur.
