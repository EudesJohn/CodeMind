# Compléments des cours — travail parallèle 0.10

Travail demandé après la livraison Android 0.9.0 du 6 décembre 2026. L'utilisateur a explicitement demandé plusieurs agents pour répartir recherche sur Internet, implémentation et vérification. Le numéro 0.10 identifie ce lot de travail ; il ne désigne pas encore une version livrée.

## Répartition et intégration

| Lot | Travail confié | Fichiers principaux attribués |
| --- | --- | --- |
| Recherche | Vérifier les ressources et droits des vingt cours sans manuel local | `docs/manuals/research-0.10.json`, `docs/RECHERCHE-RESSOURCES-0.10.md` |
| Import des langages | Acquérir les textes authentiques Java, C++, Verilog et Solidity exploitables | `tools/manuals/acquire_missing_languages.py`, nouveaux manuels de ces sources |
| Import des outils | Acquérir les guides exploitables Docker, Pygame, ASP.NET, Power BI, Tailwind et autres outils du lot | `tools/manuals/acquire_missing_tools.py`, nouveaux manuels de ces sources |
| Projets | Rechercher des consignes originales pour les cours sans projet documentaire | `tools/manuals/course_projects_extension.json`, `docs/PROJETS-SOURCES-0.10.md` |
| Leçons des langages | Relire et compléter les prérequis/manipulations des dix-neuf parcours | `app/lib/data/foundations_languages.dart`, test et rapport dédiés |
| Leçons des frameworks | Relire et compléter les dix-neuf parcours web/frameworks | `app/lib/data/foundations_frameworks.dart`, test et rapport dédiés |
| Leçons appliquées | Relire et compléter les dix-huit parcours d'outils, données et sciences | `app/lib/data/foundations_applied.dart`, test et rapport dédiés |
| Exécution externe | Vérifier réellement les exemples avec les compilateurs disponibles | `tools/check_external_foundations.py`, tests et preuves dédiés |
| Coordination | Réparer des imports partiels, fusionner les résultats et vérifier l'ensemble | Outils d'intégration, registre/index, bilan et campagne finale |

Les agents ne modifient pas les mêmes fichiers. Les imports ne publient pas chacun un nouvel index global. La fusion du registre, de la navigation et des empreintes est centralisée. Les tests Flutter et Gradle sont exécutés après stabilisation des sources pour éviter les conflits dans les fichiers générés.

## Critères des compléments

Les nouveaux passages doivent conserver leurs auteurs, adresses, version ou date de consultation, notices et empreintes. Un lien inaccessible ou un droit de redistribution non confirmé reste un manque documenté. Les chapitres retenus sont déterminés par leur contenu et leurs prérequis, sans quota de leçons.

Les identifiants existants des leçons, brouillons et lectures sont conservés. Une activité nouvelle doit apporter un apprentissage distinct, une explication, une manipulation réalisable et un résultat vérifiable. Les rapports distinguent code relu, syntaxe contrôlée et exécution réelle dans le langage concerné.

Les résultats et limites seront inscrits ici après retour des lots et exécution des vérifications. La présence de ce plan ne signifie pas que tous les cours sont terminés.

## Reprise et intégration

La reprise a réparti le travail entre six agents : import IA/SwiftUI, import sciences et Excel, recherche puis import Flowbite, import OWASP, exécution des exemples, et QA des parcours/références. Le coordinateur réunit les livrables et conduit la campagne Flutter/Android. Les nouveaux importateurs ne réécrivent pas les fichiers partagés.

Les défauts de raccordement corrigés concernent le format imbriqué des projets, les titres et URL réellement importés, la conservation des reçus de disponibilité, les portées des chapitres de projets et le retrait des fragments d'URL dans le lecteur Dart. Les projets gardent leur identifiant de carnet. Les versions historiques et les outils nécessaires sont présentés avant de commencer les projets concernés.

Après stabilisation des acquisitions, l'intégration est reproductible sans réseau :

```powershell
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries --check
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries
python -B -X utf8 tools/manuals/verify_manuals.py --report
```

`--check` prépare et valide la fusion sans écrire le registre ou l'index. La commande de publication rattache seulement les textes présents ; les recherches sans asset ne deviennent pas des copies hors connexion. Les bilans d'acquisition et de QA restent dans les rapports de chaque lot.

Si une ancienne fusion a déjà retiré les reçus des projets, `--prior-apk dist/code-libre-0.9.0-arm64.apk` peut les récupérer depuis le catalogue embarqué de la livraison précédente. La récupération ne s'applique qu'aux mêmes cours, identifiants et URL publiques ; elle conserve les dates d'origine, ne remplace pas un reçu présent et n'effectue aucune nouvelle consultation. Cette reprise a retrouvé les 37 reçus de la 0.9, dont cinq indisponibilités.

Les compléments acquis à la reprise sont détaillés dans les rapports [IA et SwiftUI](IMPORT-IA-SWIFTUI-0.10.md), [sciences et Excel](IMPORT-SCIENCES-0.10.md), [cybersécurité](IMPORT-CYBERSECURITE-0.10.md) et [Flowbite](IMPORT-FLOWBITE-0.10.md). Les [recherches complémentaires](RECHERCHE-COMPLEMENTS-0.10.md) distinguent ces textes des pistes historiques Pygame/Unity encore à traiter.

Les quatre apports retenus du [lot Excel/Pygame/Unity](RESSOURCES-RESTANTES-0.10.md) sont sélectionnés par `remaining_delivery_sources.json`. L'autre document `tailwind-flowbite` reste exclu : il recoupe `flowbite-manual` et son import présente les deux défauts décrits par l'[audit indépendant](AUDIT-RESSOURCES-FINAL-0.10.md). Le manifeste brut à cinq entrées n'est donc pas utilisé pour la publication centrale. Les originaux Unity 6000.6 gardent leurs restrictions non commerciales, sans adaptation ni traduction distribuée.

Les notices de Unity Wikibooks et du GameBook ont été précisées dans les métadonnées d'acquisition et reconstruites hors réseau. Les onze pages Cg déclarent leurs exemples dans le domaine public sauf mention contraire ; cela ne s'étend pas aux autres textes ni aux médias. Trois variantes du GameBook conservent leur notice WTFPL et leur auteur, à côté de la règle générale GPL avec version 3 retenue pour cette copie. La preuve `evidence/course-completion-0.11/integration/remaining-rights/verification.json` confirme la conservation des identifiants, empreintes de lecture, textes, sources éditables, preuves de licence et quatre parties. Les recettes Excel anciennes restent dans la référence.

Les [compléments de consignes TypeScript DOM et Blink](IMPORT-PROJETS-COMPLEMENTS-0.11.md) et le tutoriel Angular Homes disposent de leurs propres documents. Le raccordement change seulement la source et la portée des projets existants ; les carnets restent `manual-project:<cours>:<projet>`. Blink conserve aussi le chapitre explicatif `arduino-start` dans le parcours. Angular ajoute l'introduction comme préparation distincte des quatorze leçons du tutoriel. Le sélecteur réellement utilisé par Dart doit être contrôlé sur ces nouveaux raccordements après publication.

La [recherche ciblée des projets](RECHERCHE-COMPLETUDE-0.11.md) reste distincte de ses reçus publiables. `--all-deliveries` vérifie les huit réponses conservées dans `evidence/course-completion-0.11/project-repairs-delivery/` avant toute écriture. Les réparations Docker, Arduino, Pygame et Flutter n'héritent pas du reçu d'une ancienne URL. La page Flutter sélectionnée couvre la création et le lancement du squelette Birdle ; Landmarks reste historique et externe, avec une coquille HTML demandant JavaScript. Aucune consultation ne vaut réalisation du projet.

L'[extension C++](REFERENCE-CPP-0.10.md) complète les 6 011 pages de l'archive fixée, conserve les identifiants et lectures des 2 512 sections initiales, et fournit son reçu autonome dans `evidence/cpp-completion-0.10/sources.json`. L'intégration recalcule les empreintes depuis le fichier final ; le bilan de l'import initial des quatre langages reste historique.

Le contrôle Android compare également l'index, chaque manuel publié et toutes leurs parties à leurs octets réellement présents dans l'APK. Un fichier absent, ancien ou dupliqué fait échouer la livraison ; vérifier uniquement les sources locales ne suffit plus à franchir ce contrôle.

Le gel précède l'unique campagne Flutter/Gradle. Les sources de l'application, des outils et du registre sont hachées avant et après ; un verrou empêche deux campagnes de livraison simultanées. `MANUALS_DART` est défini par le script Android pour exécuter les bancs Dart indépendants. Le bilan des 56 cours est régénéré par son propriétaire après stabilisation du contenu et de l'index, puis sa correspondance avec les sources est recontrôlée pendant la livraison. Les 8 tests de reprise du cache et les 6 tests de provenance font partie de la suite Flutter complète.

Après les deux signaux finaux, le parent a confié à l'intégrateur la seule génération de ses sorties de bilan, sans changement de son outillage. Cette génération a réussi, avec 56 cours disposant de texte local, 75 manuels, 261 733 sections, 1 989 étapes guidées, 4 500 compléments et 656 premiers pas. Les preuves sont dans `evidence/course-completion-0.11/final-report/`. Le gel utilise les empreintes finalisées des langages et du classificateur Pyodide ; les cinq tests d'intégration des langages sont inclus dans la campagne centrale. La version reste `0.10.0+13` et aucune installation sur téléphone n'est exécutée par cette campagne.

La tentative `android-final-3` a conservé ses quatre échecs Flutter et sa sortie complète ; elle n'a produit aucun APK. Les deux seuls fichiers corrigés après ce contrôle sont des tests : la liste des manuels frameworks inclut Godot, et les attentes du parcours TypeScript comprennent le nouveau manuel DOM, son ordre et son chargement réel. Le ciblage de 40 tests a ensuite réussi, dont les quatorze contrôles cache/provenance et les cinq tests des langages. La comparaison avec le gel précédent est dans `evidence/delivery-0.10/android-final-3/correction-scope.json`. La suite de la campagne utilise un nouveau dossier de preuves et conserve la sortie de toutes les commandes indépendamment du transcript PowerShell.
