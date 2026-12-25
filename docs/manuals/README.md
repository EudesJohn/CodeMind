# Manuels, progression et couverture des cours

La directive du 6 décembre 2026 remplace les quotas de leçons. La longueur d’un cours dépend de ses notions, de ses prérequis et de ses documents, et non d’un objectif de 100, 1 000 ou 20 000 étapes. Une section de référence n’est pas présentée comme une leçon pédagogique validée.

## Parcours dans l’application

Les 56 cours utilisent la même organisation : découverte et environnement, bases, pratique et diagnostic, référence avancée, bibliothèques, puis projets. HTML, CSS, JavaScript, TypeScript et Django utilisent des séquences explicites de pages dans `curriculum_paths.py`, définies à partir des contenus et prérequis locaux. L’ordre interne de chaque page reste celui du document original ; le reader respecte l’ordre des `sectionIds` publiés pour les sélections du parcours. Sans sélection, le manuel complet reste dans son ordre d’import. Cette organisation interne n’est pas attribuée aux auteurs des manuels. Le [rapport d’ordre 0.9](../ORDRE-MANUELS-0.9.md) distingue les 2 523 sections de 187 pages explicitement ordonnées des 44 092 sections conservées dans ces cinq manuels.

Python conserve un démarrage par les calculs, les variables, le texte et les instructions simples avant les fonctions. Les branches distinguent installation des paquets, tests, NumPy, pandas, Matplotlib, SciPy, scikit-learn, PyTorch et développement web. La référence complète et l’API C restent disponibles sans devenir une lecture intégrale obligatoire avant les premiers projets de données.

Les projets sourcés disposent de leur écran, de leurs prérequis, des consignes originales intégrées quand elles sont présentes et d’un carnet personnel sauvegardé. Le carnet accepte le code, les résultats, les erreurs et les questions. Il ne remplace pas un environnement d’exécution ni une correction. Un échec de sauvegarde conserve la saisie à l’écran.

Les anciennes activités, leurs identifiants, leurs brouillons et leur progression sont conservés dans l’accès historique. Leurs compteurs ne définissent plus la longueur des nouveaux cours. Enregistrer une lecture ou une note n’attribue ni XP d’atelier ni compétence.

## Documents et intégrité

`sources.json` relie chaque cours à des manuels identifiés. Les importateurs conservent les textes originaux, les exemples, les URL, les licences consultées et les empreintes des captures. Les archives officielles sont utilisées pour Python et PHP. Swift est importé depuis une révision fixe du manuscrit officiel, dans l’ordre de son sommaire.

Les gros manuels sont distribués en parties locales chargées à la demande. Leur index contient les titres, les adresses et un court extrait pour la recherche de sujets ; les textes complets sont dans les parties, avec une empreinte par fichier. La mise en parties ne modifie pas les identifiants de lecture et ne coupe pas les blocs de code. Les captures complètes restent dans `evidence/manuals/compiled/`.

« Source et licence » rend accessibles l'attribution, la version, les transformations et les liens de provenance de chaque page quand ces métadonnées existent. Les conditions particulières restent attachées à leur document : les pages originales Unity 6000.6 sont partagées dans le cadre non commercial déclaré, sans adaptation ni traduction distribuée. Les notices individuelles des exemples Cg et WTFPL restent distinctes des licences générales de prose et de code.

L’importeur ne publie pas une copie vide. Une interruption de collecte garde le cache et la liste des pages restantes. Les chemins des archives sont vérifiés avant lecture, sans extraction de fichiers arbitraires. Les traductions et versions historiques d’une même référence ne doivent pas multiplier artificiellement le programme.

## Vérifier et reconstruire

Pour modifier uniquement la navigation à partir des manuels déjà distribués, depuis la racine :

```powershell
python -B -X utf8 tools/manuals/refresh_navigation.py
python -B -X utf8 -m unittest discover -s tools/manuals -p test_curriculum_paths.py -v
python -B -X utf8 -m unittest discover -s tools/manuals -p test_published_curriculum.py -v
python -B -X utf8 tools/manuals/verify_manuals.py
```

`refresh_navigation.py` ne fait aucune acquisition. Il ne réécrit que `app/assets/manuals/index.json` et conserve les métadonnées des sources et des projets. Les textes, parties, PDF, licences et empreintes des captures restent inchangés. Les tests relisent l’index réellement distribué, ses IDs et ses parties locales. Si Dart est dans le `PATH`, le test du reader exécute ses méthodes réelles de sélection dans un petit banc indépendant de Flutter. Sinon, définir `$env:MANUALS_DART` vers l’exécutable Dart pour activer ce contrôle ; son absence apparaît comme un test sauté. Aucune commande Flutter n’est nécessaire à cette correction d’ordre.

Pour la suite Python complète :

```powershell
python -B -X utf8 -m unittest discover -s tools/manuals -v
```

La reconstruction des contenus et leur publication constituent une autre opération. Elle peut réécrire les manuels, leurs parties et les bilans :

Pour raccorder les livraisons acquises du lot 0.10 et les compléments de projets, sans réacquérir les archives :

```powershell
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries --check
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries
python -B -X utf8 tools/manuals/verify_manuals.py --report
```

Cette intégration valide aussi les octets des huit reçus de projets conservés dans leur dossier de preuves. Un reçu suit l'URL consultée ; réparer une URL ne transpose pas sa date ou son empreinte. L'intégrateur conserve les identifiants des projets et leurs carnets. Le manifeste `remaining_delivery_sources.json` retient les quatre apports Excel/Pygame/Unity ; le second import `tailwind-flowbite` reste exclu pour éviter une duplication et les défauts identifiés par l'audit.

Depuis la racine du projet :

```powershell
python -X utf8 -m unittest discover -s tools/manuals -v
python -X utf8 tools/manuals/build_manuals.py --offline
python -X utf8 tools/manuals/publish_manuals.py
python -X utf8 tools/manuals/verify_manuals.py --report
```

L’option `--offline` reconstruit depuis les consultations enregistrées. Sans elle, les références absentes du cache sont consultées par le proxy configuré. Les acquisitions sont séparées pour ne pas télécharger des milliers de pages pendant une compilation :

```powershell
python -X utf8 tools/manuals/acquire_catalog.py --only typescript-handbook go-tutorials rust-reference
python -X utf8 tools/manuals/acquire_languages.py --only kotlin-manual csharp-manual ruby-manual
python -X utf8 tools/manuals/acquire_more.py --only flutter-manual nextjs-manual
python -X utf8 tools/manuals/acquire_php_archive.py
python -X utf8 tools/manuals/acquire_swift.py
```

Un budget de pages interrompt une acquisition technique ; ce n’est jamais un quota de leçons. Les pages en attente restent déclarées. Sans budget, la collecte parcourt les liens accessibles dans le périmètre explicite de la source. Cette méthode ne prouve pas que l’éditeur expose tous ses documents par ces liens.

La chaîne Android exécute la vérification des manuels et les tests d’import, puis l’analyse et les tests Flutter. Le bilan généré se trouve dans [COVERAGE.md](COVERAGE.md) et `coverage.json`.

## Ce qui reste nécessaire pour une formation exhaustive

La couverture indique séparément les textes intégrés, les copies partielles, les références sans texte intégré et les projets repérés. Des pages peuvent être inaccessibles, des licences ne pas permettre la redistribution, et des illustrations ou jeux de données demander une intégration distincte. Ces cas restent des lacunes explicites.

Copier un manuel ne crée pas automatiquement une explication adaptée à chaque débutant, des exercices gradués et des corrections exécutées. La relecture pédagogique, les environnements d’exécution et l’évaluation des projets restent à réaliser pour les contenus qui n’en disposent pas. L’exhaustivité demandée n’est pas déclarée tant que ces travaux et les lacunes documentaires ne sont pas résolus.
