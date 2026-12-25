# Quatre consignes de module backend — 10 décembre 2026

Le raccord complète uniquement les quatre arguments `ProfessionalModule.assignment` de [professional_web.dart](../app/lib/data/curricula/professional_web.dart), aux lignes 518, 1017, 1205 et 1355. Chaque consigne initiale est conservée intégralement, en tête de son ajout. Les projets dédiés sont présentés comme des prolongements à aborder après les préalables locaux, conformément à [l’exigence pédagogique](EXIGENCE-PEDAGOGIQUE.md). Aucune nouvelle leçon, modification d’identifiant ou réorganisation du parcours n’est introduite par ce lot.

Les textes nouveaux demandent une construction personnelle avant comparaison à la référence, des cas normaux, limites et refus, puis des états avant/après et des commandes reproductibles. Ils présentent les environnements nécessaires et les limites des projets, sans reprendre l’état du poste de rédaction ni la coordination du chantier. Les propositions du 9 décembre ont servi de point de départ ; leurs quatre champs `new` n’ont pas été copiés tels quels.

| Consigne | Préalables avant le prolongement | Projet dédié et preuves demandées | Appuis effectivement lus |
| --- | --- | --- | --- |
| `php-pro-6-1` | HTTP, PDO, sessions/droits/CSRF, tests, exploitation ; rappels de clé de rejeu dans la leçon dédiée. | `php-accel-orders-owner-transaction` / `php-orders` : création, limites de quantité, stock insuffisant, rejeu, clé contradictoire, tiers et CSRF refusés, rollback après débit, deux processus sur la dernière place. L’objectif commande **et lignes** reste demandé. | Manuel local : transactions `php-manual-4294e01f482574e112ae`, requêtes paramétrées `php-manual-00e870061f52f894a867`, description `rowCount` `php-manual-87ed352a9bd8fc8f7af4`, `hash_equals` et renouvellement de session ; recherche S01–S04 ; README PHP distribué. |
| `nodejs-pro-3-1` | Promesses/flux, HTTP/validation, transactions, authentification, arrêt propre ; rappels NDJSON et révision dans la leçon dédiée. | `nodejs-accel-private-stream-revision` / `node-import` : vide/Unicode/CRLF, 256/257 octets de ligne, 4096/4097 octets de corps, 64/65 objets, refus tardifs/tiers/révision, un gagnant, annulation avant/après commit, base intacte après arrêt. Le gros fichier et son nettoyage restent un exercice distinct. | Manuel local : `readable.iterator`, `TextDecoder` construction/décodage, fermetures HTTP, `DatabaseSync` ; recherche S05, S07–S11 ; README Node et `LIRE-MOI.md` distribués. |
| `django-pro-7-1` | Modèles/migrations, formulaires, sessions/droits, transactions et tests ; tâche Outbox expliquée avant assemblage. | `django-accel-owner-cancel-outbox` / `django-cancellation` : annulation/rejeu, CSRF activé et jeton valide pour isoler le refus du tiers, panne stock/Outbox, deux connexions, verrou 503 puis reprise, reçu SQL local unique. Les deux réservations et l’échec de notification d’origine restent demandés. | Manuel local : `update()` `django-manual-4933d106630cf7b5359e`, `F()` `django-manual-2b7447288df01e5db3e4`, `select_for_update()` `django-manual-05ecc2ff670342387c2b`, `on_commit` `django-manual-a4a654e1c56aca306e68` ; recherche S12–S14 ; README, settings et tests Django distribués. |
| `aspnet-core-pro-7-1` | Injection, transactions/concurrence, identité/droits, asynchronisme, tests d’intégration ; rappels C# avant assemblage. | `aspnet-core-accel-resource-owner-revision` / `aspnet-orders` : règle sur ressource chargée, propriétaire/révision revérifiés au dépôt, refus sans effet, révision négative, annulation avant mutation, succès/conflit, révision finale 1, stock 2 et rejeu sans restitution. Les essais HTTP sont distingués du programme de dépôt. | Manuel local : authentification/autorisation `aspnet-manual-10474e7de6f97f097d75`, règles impératives `aspnet-manual-72486922fd2b7fba94c3`, portées `aspnet-manual-569964cbc036d1ea96b0`, intégration `aspnet-manual-4bbdcba35f493dffe146` ; recherche S15–S19 ; README et `Program.cs` distribués. |

Les références de recherche S01–S19 sont attribuées dans [RESSOURCES-COURS-2026-12-10.md](RESSOURCES-COURS-2026-12-10.md) et [le registre documentaire](../evidence/course-completion-20261210/research/sources.json). Les nouvelles consignes sont des rédactions pédagogiques originales. Les corps locaux réellement relus, leurs chemins exacts et leurs SHA figurent dans [sources.json](../evidence/course-completion-20261210/backend/sources.json) et [exact-source-bodies.md](../evidence/course-completion-20261210/backend/exact-source-bodies.md). Les 26 sections sont rapprochées des index et des parties JSON réellement embarqués ; aucune lecture exhaustive des manuels n’est revendiquée.

L’archive examinée est `app/assets/projects/cours-20261209-web-backend.zip`, SHA-256 `b84cca000a497dd92223f14ef402b46b88e17e83cdedf9efca28db2c25f63b31`. Son CRC et ses 39 fichiers déclarés par `CONTENU.json` sont vérifiés, avec taille et SHA. Elle contient 40 entrées au total. Les quatre README et les fichiers nécessaires aux commandes sont présents. Les chemins du projet commencent réellement par `evidence/course-finish-20261209/acceleration/web-backend/projects/` depuis la racine extraite. Le [reçu ZIP](../evidence/course-completion-20261210/backend/zip.json) garde ces contrôles.

`run_proofs.py` ne fait pas partie de cette archive. Le `LIRE-MOI.md` distribué contient déjà les commandes autonomes pour Node et Django ; les nouvelles consignes s’appuient sur cette procédure. Dans chaque dossier de projet extrait, les commandes sont les suivantes.

Pour PHP, avec Python 3 et un PHP muni de PDO/pdo_sqlite :

```powershell
python -B verify_prepared.py --php "CHEMIN_DU_PHP"
```

Pour Node 24.24.0 avec `node:sqlite`, choisir une sortie neuve à chaque essai :

```powershell
$env:BACKEND_NODE_OUTPUT = Join-Path $PWD ('essai-' + [guid]::NewGuid().ToString('N'))
node --test service.test.mjs
```

Pour un Python disposant de Django 5.2 :

```powershell
$env:BACKEND_LAB_SECRET = [guid]::NewGuid().ToString('N') + [guid]::NewGuid().ToString('N')
$env:BACKEND_LAB_TEST_DATABASE = Join-Path $PWD ('test-' + [guid]::NewGuid().ToString('N') + '.sqlite3')
$env:BACKEND_LAB_STATE_DIR = Join-Path $PWD ('etats-' + [guid]::NewGuid().ToString('N'))
python -B manage.py test bookings --noinput --verbosity 2
```

Pour ASP.NET Core, avec le SDK .NET 10 et ses packs disponibles, chaque commande attend la réussite de la précédente :

```powershell
dotnet restore --configfile NuGet.Config
dotnet build --no-restore
dotnet run --no-build -- --contract
```

Les tests distribués constituent une référence de comparaison. Certains cas demandés, notamment des variantes personnelles de quantité ou de refus, doivent aussi être construits par l’apprenant. La présence d’une consigne n’attribue pas au banc une assertion qu’il ne contient pas.

La preuve Node 24 nouvelle, réalisée séparément par le coordinateur, est [node24/run-20261210T194606644935Z/receipt.json](../evidence/course-completion-20261210/node24/run-20261210T194606644935Z/receipt.json) : version 24.24.0, sept tests réussis, aucun échec, démonstration HTTP 200. Ce reçu porte sur la même archive ; les SHA des quatre fichiers Node sont recoupés avec le ZIP. Ce lot de consignes ne rejoue pas cette exécution et ne transforme pas ces sept tests en acceptation du cours.

Les limites utiles à conserver sont celles des projets : SQLite et HTTP local pour PHP, préparation Node bornée en mémoire, absence de verrou `SELECT FOR UPDATE` SQLite et de preuve de livraison distante pour Django, dépôt mémoire dans un seul processus pour ASP.NET. EF Core, migrations et transactions persistantes restent demandés dans le fil rouge. Les cours complets et les productions autonomes ne sont pas déclarés acceptés par ce raccord.

Les preuves d’intégrité sont dans [backend/](../evidence/course-completion-20261210/backend/). Le snapshot original est `professional_web.before.dart`, SHA-256 `ce916619d5f8aa25e7f25893e2ba19881703a5f70d767617619ae0a363089ec8`. La source après les quatre ajouts porte le SHA-256 `609c995b0c60fdc42145e8ef44d964ca9a365b08f1fdce8ae9fe0730dc187727`. Les quatre lignes modifiées sont les seules différences : aucun formatage global et aucun octet changé dans les cinq plages complémentaires du fichier. Les snapshots sont produits sans réécrire la source.

La vérification utilise directement le SDK Dart existant et le `package_config.json` existant, sans `dart run`, résolution de dépendances ou lancement de Flutter. Les commandes exécutées depuis la racine sont :

```powershell
python -B evidence/course-completion-20261210/backend/audit.py before
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages='D:\Coddy-Rebuild\app\.dart_tool\package_config.json' 'D:\Coddy-Rebuild\evidence\course-completion-20261210\backend\verify_catalog.dart' before 'D:\Coddy-Rebuild\evidence\course-completion-20261210\backend'
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages='D:\Coddy-Rebuild\app\.dart_tool\package_config.json' 'D:\Coddy-Rebuild\evidence\course-completion-20261210\backend\verify_catalog.dart' after 'D:\Coddy-Rebuild\evidence\course-completion-20261210\backend'
python -B evidence/course-completion-20261210/backend/audit.py after
```

La phase `before` a été exécutée avant l’édition applicative et son snapshot est conservé ; ne pas la relancer pour écraser ce témoin. La phase `after` est rejouable avec ce témoin. La vérification lit réellement `professionalPrograms` et `courses`, compare tous les champs des quatre programmes backend et des quarante activités dérivées, ainsi que les identifiants et l’ordre des 56 programmes et de toutes les leçons. Elle contrôle explicitement `body`, `objectives[1]`, la section « Travail autonome du module » et `independentPractice`, et vérifie l’ordre des préalables avant chaque leçon dédiée. Les questionnaires dérivés suivent aussi la consigne lorsqu’ils la réutilisent.

Une dernière exécution est encapsulée par `python -B evidence/course-completion-20261210/backend/run_dart.py`. Cet outil appelle exactement le même SDK Dart direct avec le même `--packages`, conserve commande, code, sorties et SHA de tous les fichiers Dart applicatifs et de `package_config.json` avant/après l’exécution dans [dart-execution.json](../evidence/course-completion-20261210/backend/dart-execution.json). `audit.py after` exige leur stabilité pendant cette dernière exécution avant de produire [receipt.json](../evidence/course-completion-20261210/backend/receipt.json) et [SHA256SUMS.json](../evidence/course-completion-20261210/backend/SHA256SUMS.json).

Résultat du SDK Dart 3.10.3 : **167 contrôles avant édition**, puis **7 247 contrôles finaux réussis, zéro échec**, code de sortie 0. Les 56 programmes et les 6 795 leçons gardent leurs identifiants et leur ordre ; les 2 295 leçons principales et les activités complémentaires conservent leur sélection. Exactement 40 activités dérivées portent les quatre nouvelles consignes. Aucun fichier Dart applicatif ni `package_config.json` ne change pendant la dernière exécution. Le [diff des quatre arguments](../evidence/course-completion-20261210/backend/professional_web.diff), les snapshots et les cinq plages d’octets préservées permettent une revue indépendante du raccord.

Le catalogue partagé évolue pendant ce travail. Les changements de texte extérieurs aux quarante activités dérivées sont listés séparément avec les fichiers observés ; ils ne sont pas attribués à ce lot et ne sont pas écrasés. La preuve de zéro différence hors des quatre arguments porte sur les octets de `professional_web.dart`. Les reçus conservent le périmètre précis de la comparaison du catalogue et les éventuels changements concurrents.

Une tentative intermédiaire de contrôle global des 56 contenus de programmes échoue après des changements concurrents dans `professional_mobile.dart` (Dart) et `professional_data.dart` (Power BI). Elle conserve déjà les quarante activités backend conformes et tous les identifiants dans leur ordre. Son reçu est préservé dans `backend/attempts/`. Le contrôle final compare le contenu des seuls programmes backend réservés et continue de vérifier les identifiants/ordre sur l’ensemble du catalogue ; les autres changements de programmes et de leçons restent explicitement recensés.

La première tentative de vérification a détecté un guillemet non échappé dans le nouveau fichier de spécification `assignments.json`, avant toute édition applicative. Le fichier a été corrigé par patch puis les contrôles ont été relancés. Aucun Flutter, pub, Gradle, installation, appareil ou agent supplémentaire n’a été lancé pour ce raccord.
