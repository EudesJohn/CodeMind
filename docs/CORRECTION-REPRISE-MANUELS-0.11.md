# Reprendre le chargement des manuels après une erreur

Le lecteur pouvait conserver indéfiniment une erreur dans son cache. Si le chargement de l’index ou d’un manuel échouait une première fois, le rouvrir renvoyait la même `Future` échouée. Une erreur de décodage ou d’empreinte pouvait aussi laisser les octets défectueux dans le cache des assets. Enfin, `ManualCatalog.load(reload: true)` remettait seulement le cache du catalogue à zéro : il pouvait relire les anciens octets de l’index.

La correction se limite à la gestion des chargements dans `app/lib/data/manuals.dart`. Un échec retire la requête concernée et ses octets en cache, ce qui permet à un appel ultérieur de réellement relancer la lecture. Le rechargement explicite invalide aussi les octets de l’index. Les appels simultanés continuent de partager leur requête, les résultats valides restent en cache et le cache des livres reste limité à trois entrées.

Chaque nettoyage vérifie que sa requête est toujours celle du cache. Un ancien échec ne peut donc pas effacer un catalogue plus récent obtenu par un rechargement, ni un manuel rechargé après son éviction du cache. L’achèvement tardif d’un ancien catalogue ne remplace pas non plus le résultat plus récent.

Les contrôles SHA-256, le décodage, les portées des projets et les identifiants des lectures sont conservés. Un manuel dont les octets ne correspondent pas à l’index reste refusé ; seul le retour des octets attendus permet sa lecture.

## Reproduction indépendante

Le banc `tools/manuals/test_manual_loading_recovery.py`, écrit par un autre agent, exécute le code Dart réel du lecteur avec un transport mémoire contrôlé. Il copie les méthodes de production sans les réimplémenter. Il couvre six scénarios et exige au moins vingt assertions : erreurs de transport, index invalide, rechargement explicite, requêtes simultanées, contrôle d’empreinte et échec tardif d’un ancien chargement.

Depuis la racine :

```powershell
$env:MANUALS_DART = 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe'
python -B -X utf8 -m unittest discover -s tools/manuals -p test_manual_loading_recovery.py -v
```

Avant la correction, cette commande échoue avec `Bad state: transport` et le code 1. Après la correction, elle termine avec **un test réussi, code 0**, en 2,345 secondes. Ce contrôle utilise le SDK Dart ; il ne lance ni Flutter, ni Gradle, ni le bundle réel de l’application.

L’analyse ciblée des deux fichiers Dart termine avec **`No issues found!`, code 0**. Le contrôle du formateur indique **deux fichiers, zéro changement, code 0**. Les ajustements de présentation ont été appliqués avec patch.

## Contrôles applicatifs exécutés

Le nouveau `app/test/manual_catalog_retry_test.dart` contient huit tests qui utilisent le canal Flutter réel de chargement des assets, avec des réponses contrôlées :

1. Échec temporaire de l’index partagé entre deux appelants, puis reprise sans relancer l’application.
2. Réparation d’un index au JSON invalide ou au schéma inconnu, avec nouvelle lecture des octets.
3. Rechargement explicite d’un index dont les octets précédents étaient encore en cache.
4. Ancien échec reçu après un rechargement réussi, sans perte du catalogue ni des octets récents.
5. Ancien succès reçu après un rechargement réussi, sans remplacement du catalogue récent.
6. Réouverture d’un manuel après une erreur temporaire, dans la même instance de catalogue.
7. Refus d’une empreinte différente, puis reprise avec les octets attendus et la même identité de lecture.
8. Échec tardif d’un manuel sorti du cache de trois livres, sans effacement de son remplacement.

Les **huit tests de reprise ont réussi** dans le ciblage Flutter central du 7 décembre 2026. Ce passage réunit cinq fichiers : **40 tests réussis, aucun échec, code 0**, en **25,7 secondes** selon les heures de début et de fin du reçu. Il inclut aussi les six tests de provenance, cinq tests de progression des langages, treize tests d’environnement et huit tests de parcours. Les 40 tests ne sont donc pas tous attribués à cette correction.

Le [reçu de vérification](../evidence/delivery-0.10/flutter-regressions-1/verification.json) contient la commande, le code de sortie et les horaires ; la [sortie complète](../evidence/delivery-0.10/flutter-regressions-1/command-output.log) se termine par `+40: All tests passed!`. L’intégrateur a exécuté la commande suivante depuis `app/` :

```powershell
D:\tools\flutter\bin\flutter.bat --no-version-check test --no-pub --concurrency=2 --reporter expanded test/learning_route_widget_test.dart test/manual_catalog_retry_test.dart test/manual_provenance_test.dart test/language_foundations_progression_test.dart test/example_environment_test.dart
```

Ce résultat établit le succès du ciblage applicatif, pas celui de toute la livraison Android. Ce correctif rétablit une possibilité de reprise ; il ne répare pas automatiquement un asset réellement absent de la distribution et ne remplace pas le contrôle de présence et d’intégrité de l’APK.
