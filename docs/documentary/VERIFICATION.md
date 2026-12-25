# Vérification de l'audit et commandes de reproduction

Date : **5 décembre 2026**. Ces résultats concernent les sources locales examinées pendant cette session. Aucun cours, service documentaire, certificat, déploiement ou résultat scientifique n'est déclaré validé par ces commandes.

Ce rapport conserve les vérifications de l’audit initial. Les résultats de l’implémentation documentaire et de sa livraison locale sont consignés séparément dans [LIVRAISON-0.8.md](../LIVRAISON-0.8.md).

## Résultats réellement obtenus

| Contrôle | Résultat observé | Limite |
| --- | --- | --- |
| `flutter analyze --no-pub` | `No issues found!` | Analyse logicielle ; pas de contrôle scientifique ni de recherche de CVE exhaustive. |
| `flutter test --no-pub --concurrency=2 --reporter expanded` | **646 tests réussis**, `All tests passed!` | Contrats de catalogue, correction guidée, progression, sauvegarde et interface simulée. Pas d'essai réel sur téléphone. |
| Références Python | **300 exemples**, 100 ateliers, commande terminée sans erreur. | Solutions locales exécutées sur le poste ; aucun moteur Python ajouté à Android. |
| Références JavaScript | **300 cas**, 100 ateliers, commande terminée sans erreur. | Solutions locales, pas exécution des productions apprenantes. |
| Références TypeScript | Compilateur observé **6.0.3**, 100 solutions en mode strict, **300 cas exécutés**. | Version du compilateur de cette exécution ; aucune affirmation qu'il s'agit de la dernière version mondiale. |
| Références HTML/CSS/React | **300 références, 400 vérifications Chromium, 0 échec**. | React est vérifié avec et sans StrictMode ; les 400 contrôles ne sont pas 400 leçons. Rapport : `generated/2026-12-05/browser-checks.json`. |
| Tests documentaires hors réseau | **10 tests réussis** au passage final : empreintes, répétitions, PDF invalide, métadonnées, accès impossible, hôtes/protocoles/ports, adresses publiques, réponse trop grande et HTTP 200 sans approbation. | Ne démontrent pas une protection SSRF de production ; voir SEC-03 dans l'audit. |
| Inventaire | **56 cours, 5 816 leçons, 17 016 questions, 168 projets, 24 parcours, 3 cartes, 5 PDF / 2 411 pages**. | Aucun mapping explicite de notion à passage dans le modèle actuel. |
| Cohérence des preuves | **19 contrôles réussis** avec `verify_audit.py` : compteurs, contenu des exports, empreintes, statuts et rapport navigateur. | Cohérence technique, sans validation du fond ni authentification des relecteurs. |
| Consultations initiales | **44 tentatives : 35 consultations, 3 erreurs HTTP, 6 impossibles/incomplètes**. | Titres, métadonnées et sommaires uniquement. |
| Références déclarées des cours | **56 tentatives : 52 consultations, 4 impossibles/incomplètes**. | Unity et la référence `ai-prompts` : redirection hors hôtes autorisés ; Godot et GDScript : limite de 1 Mio. |

Les deux premiers essais de lancement des tâches Flutter et de sondage ont été interrompus par un délai de tâche trop court avant résultat. Ils n'ont pas été comptés comme réussis. Les tâches ont été relancées avec un délai adapté et leurs sorties complètes ont ensuite été reçues. Un échec de lancement n'a pas été présenté comme preuve de test.

## Reproduire l'inventaire sans modifier les cours

Depuis `D:\Coddy-Rebuild\app`, utiliser un nouveau nom d'export pour distinguer les prises d'état :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' run tool/export_documentary_audit.dart '../evidence/documentary/2026-12-05/catalogue-v2.json'
```

Depuis la racine :

```powershell
python tools/documentary/audit_project.py --catalogue evidence/documentary/2026-12-05/catalogue-v2.json --output docs/documentary/generated/2026-12-05
python -m unittest discover -s tools/documentary -p 'test_*.py' -v
python tools/documentary/verify_audit.py --catalogue evidence/documentary/2026-12-05/catalogue-v2.json --directory docs/documentary/generated/2026-12-05
```

L'export lit les objets applicatifs ; il ne lit aucune progression du téléphone. Le rapport contient l'empreinte de l'export utilisé. Pour une nouvelle date de travail, changer les dossiers pour conserver les rapports historiques. Les exports détaillés sous `evidence/` sont volontairement locaux et exclus de Git ; les rapports résumés sont dans `docs/documentary/generated/`.

`verify_audit.py` vérifie la cohérence entre l'export, les rapports, les empreintes des fichiers et des PDF, les statuts non approuvés et le rapport navigateur. Cette vérification exige les preuves locales de cette exécution ; un export absent provoque un échec visible. Après une modification des fichiers sources, régénérer l'inventaire avant le contrôle d'empreintes. L'outil ne contacte aucun site et ne valide pas le fond des cours.

## Reproduire les consultations réseau

```powershell
python tools/documentary/probe_sources.py --manifest docs/documentary/source-seeds.json --output docs/documentary/generated/2026-12-05/source-consultations.json
python tools/documentary/probe_sources.py --manifest docs/documentary/generated/2026-12-05/course-source-seeds.json --output docs/documentary/generated/2026-12-05/course-source-consultations.json
```

Ces commandes effectuent des GET publics bornés et sans authentification, sur les destinations listées explicitement. Elles ne sont pas nécessaires aux tests unitaires hors réseau. Elles ne suivent pas les liens découverts, n'approuvent aucune ressource, ne vérifient pas les droits et ne doivent pas être exposées comme service de téléchargement public. Réponses intégrales non conservées ; empreinte de réponse et métadonnées conservées lorsque la consultation complète tient dans la limite.

L'empreinte d'une réponse HTML à un instant ne prouve ni sa vérité, ni son édition officielle. Les métadonnées GitHub sont déclaratives, et une licence de dépôt ne couvre pas automatiquement les documents liés.

## Reproduire l'analyse et les références

Depuis `app/`, les commandes nécessitent les SDK et dépendances déjà présents :

```powershell
$env:GIT_CONFIG_COUNT='1'
$env:GIT_CONFIG_KEY_0='safe.directory'
$env:GIT_CONFIG_VALUE_0='D:/tools/flutter'
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check analyze --no-pub
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check test --no-pub --concurrency=2 --reporter expanded
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' run tool/export_python_examples.dart '../evidence/documentary/2026-12-05/python-references.json'
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' run tool/export_curriculum.dart '../evidence/documentary/2026-12-05/curriculum-references.json'
python ../tools/check_python_examples.py ../evidence/documentary/2026-12-05/python-references.json
node ../tools/check_javascript_examples.mjs ../evidence/documentary/2026-12-05/curriculum-references.json
node ../tools/check_typescript_examples.mjs ../evidence/documentary/2026-12-05/curriculum-references.json
node ../tools/web_validation/check_browser_examples.mjs ../evidence/documentary/2026-12-05/curriculum-references.json ../docs/documentary/generated/2026-12-05/browser-checks.json
```

N'exécuter ces validateurs que sur les solutions locales inspectées du projet. Ils ne constituent pas un bac à sable pour les ressources téléchargées ou le code d'un tiers. Aucun paquet, navigateur ou compilateur n'a été installé par l'audit.

## Ce qui reste à vérifier lors de l'implémentation

Les règles de `CONTRATS.md` sont une spécification, pas un contrôle actif dans l'application actuelle. Il reste à implémenter et tester la base documentaire, les permissions, les transitions éditoriales, la fidélité des passages, les droits par usage, les références de réponse, l'abstention, l'isolement des utilisateurs, la restauration du service et le déploiement.

Les lectures ciblées de pages complètes et leurs limites sont dans `SOURCES-CONSULTEES.md`. La recherche générale a échoué HTTP 402 ; l'extraction scientifique complète et la revue des licences des cinq PDF restent en attente. Aucun seuil professionnel ou certificat officiel n'a été créé.
