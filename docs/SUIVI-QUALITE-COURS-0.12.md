# Suivi de la qualité et des compléments des cours — 7 décembre 2026

La demande porte sur les leçons de tous les langages et sur les cours du catalogue : rechercher les manques, les corriger en parallèle et vérifier les résultats des agents déjà actifs. Les 56 cours comprennent aussi des frameworks, outils, jeux et sciences. Aucun quota de leçons ni volume de documentation ne vaut validation pédagogique.

## Situation constatée

Le bilan `ETAT-COURS-0.11.md` décrit un état antérieur à la reprise courante : 56 cours avec un texte local, 75 manuels, 656 premiers pas, 1 989 étapes guidées et 64 projets sourcés. Ces nombres ne doivent pas être repris comme bilan des nouveaux ajouts avant régénération de l’export compilé. Le rapport maintient explicitement la complétude des formations à l’état non établi.

Le registre Git local contient les dossiers de travail comme fichiers non suivis. Les changements présents appartiennent aux travaux en cours ; aucun nettoyage ni rétablissement global n’est effectué. Les identifiants, sauvegardes et ordres relatifs des anciennes activités doivent être préservés.

## Répartition coordonnée

Les responsabilités ci-dessous ont été rapprochées du suivi Android et des sessions actives. Le statut « en cours » ne constitue pas un résultat de validation.

| Responsable | Périmètre | Écritures et état |
| --- | --- | --- |
| `ses_db1c5f4fcffeKUbn8hGwEzLypZ` | Coordination existante et transmission des responsabilités après reprise | A confirmé le relais ci-dessous ; voir `SUIVI-COMPILATION-2026-12-07.md`. |
| `ses_db0b8bc1affeu1orxIB9UYa4h3` | Intégration partagée, compilation et rapports finaux | A repris les fichiers partagés après l’arrêt de l’ancien intégrateur ; propriétaire exclusif de la campagne Flutter/Gradle, sans installation. |
| `ses_db0bf800dffeMil1qQhAD3cUds` | Ancien relais d’intégration | Arrêté après deux interruptions `ECONNRESET` ; les remises vont au relais actif ci-dessus. |
| `ses_db0bf40d8ffehJEMjwFh4MPnJe` | Extensions systèmes et correction des exemples ML | `foundations_language_extensions_systems.dart` et `curricula/professional_data.dart` ; rapprochement avec les notions déjà présentes avant publication. |
| `ses_db0bb207affe3nNLwdhFjKnKU6` | Exécution ciblée des nouveaux exemples Python, JavaScript et TypeScript ; Dart et SQL selon les outils disponibles | Réservation confirmée : `evidence/quality-execution-0.12/` et `EXECUTION-CIBLEE-COURS-0.12.md`. Aucun fichier de cours modifié sans rapprochement avec son propriétaire. |
| `ses_db0ba6209ffeZmQkdpYJ1ZFUp3` | Chat d’équipe et supervision de la livraison, à la suite d’une autre demande explicite de l’utilisateur | Réservation confirmée : nouveau `tools/team_chat/` et `CHAT-EQUIPE-2026-12-07.md` ; aucun fichier de l’application ni deuxième compilation. |
| `ses_db0ba92e7ffeD0e3SRfN4dqhZQ` | Contrôle indépendant des manques actuels, puis tentative de correction PHP précisément réservée | Audit terminé. Une coupure `ECONNRESET` a interrompu la tâche PHP avant toute écriture ; la coordination de qualité a repris et terminé ce module. |
| `ses_db0ba92daffeaFxcmgO3i9BjiT` | Recherche ciblée de ressources officielles | Terminée en lecture seule ; aucune nouvelle référence défectueuse établie dans le lot contrôlé. |
| `ses_db0bb08b5ffe4JQgP7EgMcOrdt` | Rapprochement des résultats, correction PHP réservée et présent suivi | Module PHP corrigé, exécuté et remis avec son gel ; aucune deuxième campagne Flutter ou Gradle. |

## Conditions de clôture

Chaque correction retenue doit préciser son cours, son identifiant, son prérequis, son apprentissage distinct et sa source. Les copies documentaires conservent leurs auteurs, version, droits, adresse et empreinte. Une référence externe reste distincte d’un texte embarqué.

Les essais distinguent analyse de syntaxe, compilation, exécution avec comparaison d’un résultat attendu, tests négatifs et revue pédagogique. Un outil absent, un projet non exécuté ou une vérification interrompue restent indiqués. Une assertion sans exécution ou un carnet rempli ne sont pas présentés comme une production corrigée.

La coordination a demandé de réutiliser les preuves existantes lorsque leurs entrées sont identiques : `reference-runs-3-result.json`, `browser-result.json` et `source-consultations.json`, dans `evidence/course-completion-0.12/`. Les différences récentes déterminent les nouveaux essais. Les audits ne reprennent aucun contenu réservé et n’importent pas de nouveau manuel. Les limites pédagogiques historiques ne bloquent pas indéfiniment une compilation de l’état effectivement livré.

Le bilan final doit provenir des sources stabilisées et de leur export compilé. Les agents transmettent les fichiers modifiés et les preuves avant la campagne commune. La compilation reste centralisée pour conserver des résultats attribuables à un même état des sources.

## Résultats de cette reprise

Les deux audits sont terminés en lecture seule. Ils n’établissent aucune nouvelle régression du lot courant. La relecture des sources a confirmé les deux contrats incorrects ci-dessous dans des modules historiques ; ils sont transmis à l’intégrateur et au relais de compilation avec leurs empreintes. La correction appartient au propriétaire du fichier, pour éviter les écritures concurrentes.

| Cours et activité | Constat confirmé par lecture | Suite ciblée |
| --- | --- | --- |
| PHP, `php-pro-8-1`, « Fichiers, JSON et exceptions » | Le code initial utilisait `json_decode($texte, true, …)` puis `is_array`, acceptant une liste JSON malgré le contrat objet et confondant `{}` avec `[]`. | **Corrigé et vérifié** : décodage en objet `stdClass`, champ `quantite` entier strictement positif, absence/null et types refusés explicités ; 18 cas exécutés avec PHP 8.5.13 déjà présent. |
| Machine Learning, `machine-learning-pro-7-1`, « Apprentissage non supervisé et réseaux » | Le fragment initial employait un `X_train` non défini ; les données précédentes n’avaient qu’une caractéristique pour deux composantes demandées. | **Corrigé dans la source par son propriétaire** : huit lignes et trois caractéristiques définies localement, deux composantes, affichage des dimensions, prérequis et source exacte. Le reçu d’exécution appartient au lot systems/ML et reste attendu lors de cette relecture. |

Empreintes des fichiers lors du constat, reconfirmées par la coordination de qualité : `professional_web.dart` = `8c7651212116cc3b37cfcc54af68f988448a7f1fbd9e6b9ea51e1ddae1d5f16f` ; `professional_data.dart` = `7c6e5c0f18a1670bdee6933fbe0655e602e9caf1c3e2bde3a4d592d766bb2cf4`.

La relecture ultérieure du PCA conserve le SHA-256 du code corrigé `175feec67689422eeef2652ebb2a8cc83fff0a3690948db2265e4ec9da8e133d` dans `evidence/quality-review-0.12/pca-source-review.json`. Cette équipe ne revendique pas une exécution de cet exemple sur cette seule lecture.

La revue relève aussi une limite historique de traçabilité : les modules de `ProfessionalModule` ne portent pas de `documentTopics` précis. Les variantes génériques restent une pratique complémentaire ; leur présence ne démontre pas une couverture pédagogique section par section. Ce chantier dépasse les deux réparations de contrat et n’est pas transformé en blocage automatique de compilation.

### Correspondance des preuves existantes

La commande suivante contrôle les empreintes des entrées actuelles sans relancer les exemples, le navigateur ou les consultations HTTP :

```powershell
python -B -X utf8 evidence/quality-review-0.12/check_evidence_bindings.py
```

Le contrôle a rendu le code 0, avec des entrées stables et les deux exemples JavaScript identiques aux empreintes de `browser-result.json`. Les sept contrôles navigateur enregistrés restent donc attribuables à ces codes. Ce résultat n’est pas une nouvelle exécution dans le navigateur.

Les empreintes complètes des deux fichiers de fondations diffèrent de celles de `reference-runs-3-result.json`. Ses 27 résultats enregistrés ne peuvent pas être étendus globalement aux fichiers actuels : les nouveaux essais ou le rapprochement individuel des programmes appartiennent au lot d’exécution ciblée. Le rapport détaille cette différence dans `evidence/quality-review-0.12/evidence-bindings.json`.

La recherche ne relève aucun nouveau lien cassé ni défaut de provenance dans les 36 consultations du lot contrôlé : les reçus indiquent 36 réponses lisibles, sans indisponibilité ni fragment manquant. Ces reçus sont réutilisés ; aucune nouvelle acquisition n’est annoncée.

Les limites conservées dans les anciennes preuves sont l’absence d’exécution JUnit et Minitest dans leur campagne, un exemple de fichier Ruby limité à la syntaxe à cause du convertisseur d’encodage absent, ainsi que les environnements C#, Unity et Pygame à contrôler séparément. Elles restent distinctes d’une erreur de source. Les projets d’apprenants et la revue exhaustive des 56 formations ne sont pas validés par ces essais.

Les constats et leurs empreintes sont conservés dans `evidence/quality-review-0.12/findings.json`. La liste distingue la correction PHP vérifiée, le défaut PCA remis à son propriétaire et le chantier historique de rattachement documentaire.

### Correction PHP livrée au relais

La seule modification de production de cette équipe se trouve dans le module « Fichiers, JSON et exceptions » de `app/lib/data/curricula/professional_web.dart`. La comparaison du préfixe et du suffixe avec la copie initiale confirme que tous les autres octets du fichier sont conservés : modules voisins, ordre et identité des activités restent inchangés.

L’exemple est un programme autonome. Il distingue une erreur de syntaxe JSON d’un refus de schéma, vérifie un champ présent même s’il vaut `null`, refuse les conversions implicites et précise que les champs supplémentaires sont autorisés. Il n’effectue aucune sauvegarde : les garanties d’écriture de fichiers restent un travail de projet distinct.

Le contrôle reproduit d’abord les trois acceptations incorrectes de l’ancien exemple pour `[1,2]`, `[]` et `{}`. Le code corrigé passe ensuite **18 cas** : objets valides et borne positive, champ supplémentaire autorisé, listes, objet vide et clés numériques, chaîne numérique, décimal, booléen, null, zéro, négatif, racines scalaires et JSON mal formé. La vérification syntaxique PHP réussit ; les sorties correspondent exactement aux attentes et aucun diagnostic inattendu n’est émis.

```powershell
python -B -X utf8 evidence/quality-review-0.12/php-object-contract/verify_php_contract.py --php 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\php-runtime-09-m0fnt05r\runtime\php.exe'
```

Le programme exécuté correspond au champ Dart de l’exemple, SHA-256 `fcb51a7e805e94669f02cec86450b72c22a4d426c7c938c6d4edee03196e4ebc`. Le fichier final remis a pour SHA-256 `0bcaa2c5fdb465d084f16b5aa2a6ca7b0ec0086eb84d207a5d53fd6a47e98b83`. `verification.json`, les sorties de chaque cas, la copie initiale et `module.diff` sont conservés dans le dossier de preuves PHP. Le contrôle Dart de format rend le code 0 : un fichier, zéro changement demandé. Aucun Flutter, Gradle, `pub` ou installateur n’est lancé.

Les quatre sources PHP précises — `json_decode`, `stdClass`, `property_exists` et `is_int` — sont citées dans le programme et consultées séparément. Leurs corps, dates et empreintes sont conservés dans `php-object-contract/sources.json` ; ce contrôle n’ajoute aucun manuel au catalogue.

**Gel du fichier de production remis au relais actif.** L’équipe qualité ne réserve plus aucune autre modification de ce module après la remise.

L’équipe d’exécution a accusé réception indépendamment dans `evidence/quality-execution-0.12/php-receipt-check.json` : fichier et exemple identiques, comparaison hors module confirmée en octets avec la marque BOM, 18 sorties conformes, trois faux positifs initiaux reproduits et quatre corps de sources rehachés. Elle ne relance pas les tests et conserve le PHP séparé de son compteur de 89 contrôles.

### Résultats de l’équipe d’exécution ciblée

Le rapport `EXECUTION-CIBLEE-COURS-0.12.md` remet **89 contrôles supplémentaires réussis** et **20 résultats antérieurs réutilisés** : Python 16 nouveaux + 13 antérieurs ; JavaScript/TypeScript 50 + 7 ; Dart/SQLite 23. Ces cas, commandes, compilations et scénarios sont des mesures différentes, sans conversion en nombre de cours terminés.

Le rapprochement indépendant de l’équipe qualité vérifie les trois remises et les **77 fichiers de preuve** cités, puis confirme **18 champs de code sur 15 leçons** identiques aux empreintes exécutées, avec des sources stables pendant le contrôle. La commande de vérification termine avec le code 0 et ne relance aucun de ces exemples. La preuve se trouve dans `evidence/quality-review-0.12/execution-handoff-bindings.json`.

Le SDK Dart local est 3.10.3 ; l’atelier `package:test 1.32.0` demande au moins Dart 3.11 et ses quatre tests ne sont pas annoncés exécutés. Le générateur et son lanceur natif disposent de leurs essais séparés. Les cas SQLite emploient le moteur natif 3.50.4 lié à Python, sans revendication d’essai Android ni PostgreSQL. Les mêmes limites restent attachées aux résultats réutilisés.
