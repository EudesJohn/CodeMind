# Référence C++ — extension du snapshot 0.10

L’extension importe les articles originaux de la branche C++ de l’archive HTML cppreference `20250209`, disponible dans le cache local. Elle n’ajoute ni traduction, ni cours rédigé par IA, ni copie de la norme ISO. Le corpus déclaré est strictement `reference/en/cpp.html` et `reference/en/cpp/**/*.html` de cette archive fixée.

L’import hors connexion a produit 6 011 pages et 36 958 sections originales, réparties dans 289 parties actives. Toutes les pages C++ disponibles dans l’archive sont représentées ; les files `pendingPages` et `failedPages` sont vides. Les résultats et contrôles finaux sont consignés sous `evidence/cpp-completion-0.10/`.

| Mesure | État sauvegardé | Après extension |
| --- | ---: | ---: |
| Pages intégrées | 230 | 6 011 |
| Sections originales | 2 512 | 36 958 |
| Parties actives | 20 | 289 |
| Pages en attente | 5 781 | 0 |
| Pages en échec | 0 | 0 |
| Couverture du périmètre déclaré | `partial_snapshot` | `snapshot` |

L’extension ajoute donc 5 781 pages et 34 446 sections. Le snapshot initial est `0208a9c19b9d9aa8d7f4b02cd576bf501d96f9f5176754eefff4b205bacf5f3b` ; le nouveau est `e445bcb6702331736de336756d6b9f1413a1535a911ed9974e886d58b2d0e7bf`. L’asset `app/assets/manuals/cpp-reference.json` publié porte le SHA-256 `8a0866e734d6f2d064350c44affb9a8a153781b3f3113e67291836fc7b8eda93`.

L’archive locale fait 6 650 380 octets compressés. Son SHA-256 est `ac50671a1f52d7f0ab0911d14450eb35e8c2f812edd0e426b2cd1e3d9db91d6f`. Le téléchargement existant, effectué le 6 décembre 2026, est réutilisé : l’extension se lance avec `--offline`. Les 6 011 pages C++ représentent 321 251 705 octets décompressés selon l’inventaire initial. La limite de 384 Mio au total et de 2 Mio par page reste active. Les membres d’archive sont lus en mémoire ; aucun chemin de l’archive n’est exécuté ou extrait sur le disque. Les chemins absolus, traversées, liens et doublons sont refusés.

La base de redistribution reste la notice upstream de cppreference-doc, qui attribue `reference/en.cppreference.com/w/*` aux auteurs cppreference sous `GFDL-NIV or CC-BY-SA-3.0`. L’import choisit CC-BY-SA-3.0. Le texte intégral de licence, la notice de copyright, les auteurs, la base juridique et les preuves de consultation restent identiques à ceux du document initial. La licence du logiciel qui génère l’archive ne sert pas de licence documentaire. Les pages de droits cppreference n’avaient pas été accessibles lors de la consultation initiale ; aucune nouvelle consultation réussie n’est prétendue ici. Les détails et URL sont dans `docs/IMPORT-LANGAGES-0.10.md` et dans les métadonnées du manuel.

Avant toute publication, les fichiers v2 et compilé v1 initiaux sont copiés dans `evidence/cpp-completion-0.10/before/`. `baseline.json` conserve tous les identifiants, les métadonnées de chaque passage, les empreintes de tous ses blocs, les clés de lecture effectives et huit échantillons d’empreintes de code. Il conserve également les empreintes des vingt parties distribuées et celle de l’archive.

Le correctif C++ de `acquire_missing_languages.py` vérifie les parties distribuées avant de transférer un historique : empreintes, identité du manuel, unicité des passages et pointeurs. Il compare ensuite tous les anciens blocs et leurs métadonnées de contenu, ainsi que les notices d’attribution et la provenance des pages déjà importées. Un passage absent, du code modifié même seulement dans ses espaces, une autre URL ou une licence différente fait échouer la publication avant remplacement. Si le snapshot global change, `readingSnapshots` conserve la révision effective de chaque ancien passage après cette comparaison. Une révision historique plus ancienne reste conservée lors des extensions successives. Les nouvelles sections utilisent le nouveau snapshot. Les anciennes parties restent présentes.

Les deux commandes de vérification finale ont terminé avec le code de sortie 0. Le contrôle `--verify`, limité à `cpp-reference`, retrouve exactement les 192 362 blocs des 36 958 sections dans les 289 parties et dans la compilation originale. Le contrôle historique confirme les 2 512 anciens identifiants et clés de lecture, leurs métadonnées de contenu, tous leurs blocs dont 1 361 blocs de code, les vingt anciennes parties et toutes les notices d’attribution inchangés. Les 6 011 chemins et empreintes HTML de l’inventaire initial correspondent exactement à l’inventaire final. Les URL et blocs satisfont aussi aux contraintes de lecture du client. `checks.json` consigne les commandes, leurs sorties et les codes de retour ; `asset-verification.json` et `preservation-verification.json` détaillent les deux contrôles.

Le fichier de métadonnées distribué fait 17 339 562 octets ; les 289 parties actives font 30 494 222 octets. Les anciennes parties qui ne figurent plus parmi les parties actives ajoutent 709 209 octets conservés sur disque. L’ensemble C++ distribué avec ces anciennes parties représente donc 48 542 993 octets avant compression de l’APK. La compilation v1 de preuve fait 39 862 190 octets, SHA-256 `e321d10ebb6b5390bc4ebe7ec0ee6055193b31f999cffa7f9a42cc535248cb83` ; elle reste sous `evidence/manuals/compiled/`, hors des assets de l’application. Le corpus final contient 8 481 blocs de code originaux.

Les 18 tests ciblés de `test_missing_languages.py` passent, ainsi que les 14 tests existants de `test_manuals.py`. Les sept nouveaux tests C++ couvrent la stabilité des lectures, les extensions successives, les modifications de code/prose/métadonnées, la conservation des parties, les parties altérées ou mal dirigées, l’isolation du manifeste et une vérification limitée à C++ qui rejette aussi les métadonnées ou historiques distribués modifiés. Les sous-cas incluent douze altérations de contenu ou d’attribution, trois défauts de parties et trois altérations après conditionnement. Le jeu initial des nouvelles régressions échouait avant le correctif ; les sorties avant/après et celles des tests existants sont conservées dans `evidence/cpp-completion-0.10/tests-before.log`, `tests-after.log` et `tests-manuals.log`.

L’extraction reste celle de l’import initial : prose et exemples dans l’ordre source, ancres `mw-headline` pour les sections MediaWiki, suppression des menus répétitifs `t-navbar`, du fil d’Ariane et du pied de page. Les tableaux deviennent du texte. Les illustrations, vidéos, styles et outils interactifs restent externes. La couverture de l’archive fixée n’implique ni celle du site actuel, ni une formation progressive complète, ni celle de la norme ISO C++.

Commandes depuis la racine du dépôt :

```powershell
python tools/manuals/acquire_missing_languages.py --complete-cpp --only cpp-reference --offline
python tools/manuals/acquire_missing_languages.py --verify --complete-cpp --only cpp-reference --offline
python evidence/cpp-completion-0.10/audit_cpp.py verify
python -m unittest discover -s tools/manuals -p test_missing_languages.py -v
python -m unittest discover -s tools/manuals -p test_manuals.py -v
```

Pour cette combinaison `--complete-cpp --only cpp-reference`, l’import et `--verify` utilisent automatiquement `evidence/cpp-completion-0.10/sources.json`. L’option `--manifest` permet aussi de désigner explicitement ce reçu. Le manifeste annexe des quatre langages et les états partagés des sources bloquées ne sont pas écrits dans ce mode. Le script d’audit ne doit exécuter son action `baseline` qu’avant la première extension : il refuse d’écraser une sauvegarde existante.

Le parent doit intégrer l’entrée C++ du reçu autonome, recalculer ses compteurs et son empreinte depuis le fichier final, puis effectuer sa reconstruction centralisée de l’index, de la navigation et de la couverture. Les `readingSnapshots`, anciens identifiants et anciennes parties doivent être conservés pendant cette intégration. Le registre partagé `missing_languages_sources.json` contient encore l’état C++ initial tant que le parent n’a pas fait son intégration ; un `--verify` sans le manifeste autonome ne valide donc pas ce nouveau lot. Aucun autre manuel de langage, fichier d’index, de couverture ou de curriculum n’est écrit par cette extension.
