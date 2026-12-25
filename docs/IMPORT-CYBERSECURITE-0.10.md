# Import documentaire cybersécurité — 0.10

Le **6 décembre 2026**, le texte anglais du **OWASP Web Security Testing Guide v4.2** a été réellement acquis, découpé et empaqueté pour le lecteur local, sous l’ID existant **`owasp-web`**. Le commit retenu est **`dd33419e10edb22b78d89325a6c2aad9f184e3a2`**. Le registre associe cet ID au cours `cybersecurity` ; son autre source `nist-csf` reste un lien, sans texte local annoncé par cette mission.

L’import comprend **136 pages Markdown distinctes** : le sommaire original et les **135 pages** qu’il désigne, avec **1 599 sections**, **394 blocs de code** et **1 037 796 caractères de blocs**. Les sections sont distribuées dans **13 parties locales**. Aucune page de ce périmètre n’est en échec ni en attente. Ce constat porte sur ce corpus documentaire web, pas sur l’exhaustivité du cours de cybersécurité.

## Sources, droits et fidélité

Le [sommaire source figé](https://github.com/OWASP/wstg/blob/dd33419e10edb22b78d89325a6c2aad9f184e3a2/document/README.md) donne l’ordre : préface d’Eoin Keary, Frontispiece, introduction, cadre OWASP, tests de sécurité des applications web, reporting et annexes A à F. L’import suit la première apparition de chaque page dans ce sommaire. Les liens vers plusieurs ancres de la même page ne créent pas de copies supplémentaires. Les sous-chapitres SQL sont conservés à leur emplacement d’origine ; les réponses réseau ne déterminent jamais l’ordre.

Le [README du commit](https://github.com/OWASP/wstg/blob/dd33419e10edb22b78d89325a6c2aad9f184e3a2/README.md), la [licence entière](https://github.com/OWASP/wstg/blob/dd33419e10edb22b78d89325a6c2aad9f184e3a2/LICENSE) et le chapitre Frontispiece confirment **Creative Commons Attribution-ShareAlike 4.0 International**. Le fichier `licenseText` de l’asset contient le texte intégral de `LICENSE`, avec ses fins de ligne d’origine, et `licenseEvidence` conserve le texte et les empreintes des preuves. L’attribution nomme OWASP, Eoin Keary et les auteurs, réviseurs et éditeurs du Frontispiece ; la liste originale des personnes, le copyright 2020, les marques et les avis d’origine sont conservés dans le chapitre. L’adaptation documentaire reste sous **CC BY-SA 4.0**.

Le README du tag cite encore 4.1 comme dernière version stable et évoque des travaux sur 5.0. Cette incohérence historique est conservée dans la preuve ; l’asset est explicitement présenté comme **v4.2 au commit indiqué**, sans promesse de dernière édition.

Les paragraphes, listes, tableaux, avertissements, remédiations, exemples et commentaires HTML restent ceux des auteurs. Un lecteur Markdown dédié est nécessaire : le lecteur commun retire les commentaires HTML avant l’analyse des blocs de code, alors que des exemples WSTG en utilisent comme données. Le lecteur dédié préserve ces commentaires dans les exemples et dans la prose. Les titres et délimiteurs de blocs servent uniquement au découpage technique ; les fins de ligne des blocs sont normalisées en LF et les octets Markdown exacts restent dans le cache.

Chaque page conserve son URL publique **versionnée `/v42/`**, son URL Markdown brute au commit, son permalien GitHub, sa date de réception, sa taille et son SHA-256. Les identifiants WSTG restent inchangés dans le texte ; les métadonnées ajoutent leurs formes versionnées, par exemple `WSTG-v42-INFO-01`. Les liens présents dans la prose restent textuels ; ils ne sont pas parcourus par l’importateur.

## Livrables et intégration par le parent

| Livrable | Chemin | Rôle |
| --- | --- | --- |
| Importateur | `tools/manuals/acquire_cybersecurity.py` | Acquisition par réseau du dépôt, cache contrôlé, ordre du sommaire, parsing conservateur et publication |
| Déclarations de sources | `tools/manuals/cybersecurity_sources.json` | Les seuls IDs `owasp-web` et `nist-csf`, version, preuve de licence, attribution et limites |
| Tests ciblés | `tools/manuals/test_cybersecurity.py` | Parsing, frontières d’acquisition, ordre, fidélité ligne par ligne et intégrité des livrables |
| Asset du lecteur | `app/assets/manuals/owasp-web.json` | Métadonnées, navigation, licence complète et inventaire des pages ; schéma 2 |
| Parties de texte | `app/assets/manuals/parts/owasp-web-*.json` | Treize fichiers adressés par empreinte, contenant tous les blocs |
| Originaux reçus | `evidence/parallel-0.10/cybersecurity/cache/` | 138 corps exacts et leurs métadonnées : 136 pages, le README racine et LICENSE |
| Document avant découpage en parties | `evidence/parallel-0.10/cybersecurity/compiled/owasp-web.json` | Schéma 1 avec tous les blocs, empreinte liée à l’asset |
| Proposition d’intégration | `evidence/parallel-0.10/cybersecurity/integration.json` | Deux sources, asset utilisable et lacune NIST explicite |
| Bilans par source | `evidence/parallel-0.10/cybersecurity/owasp-web.json`, `nist-csf.json` | Volumes, empreintes, portée et statut d’acquisition |
| Relevé de validation | `evidence/parallel-0.10/cybersecurity/verification.json` | Résultats observés des tests, reconstruction hors réseau et empreintes |

L’empaquetage réutilise `publish_manuals.package_manual` avec un répertoire de cache redirigé **dans le processus de cet importateur**, afin que le document compilé reste dans le périmètre de cet agent. Aucun script commun n’est modifié. Le parent peut utiliser la proposition `integration.json` pour raccorder l’asset au lecteur. Cette mission ne modifie ni registre partagé, ni index, ni coverage, ni fondations ; le raccordement global reste à la charge du parent.

Les URL versionnées du nouvel asset remplacent les liens mouvants uniquement dans ces livrables. Le registre partagé n’est pas réécrit par l’importateur.

## Métadonnées de navigation

Le champ optionnel `navigationStage` est ajouté aux sections et préservé dans les métadonnées du schéma 2. L’ordre des pages, des sections et des blocs reste celui du guide.

| Parties relues | `navigationStage` | Sections |
| --- | --- | ---: |
| Sommaire, préface, crédits et présentation du projet dans l’introduction | `start` | 179 |
| Principes de test et « The Need for a Balanced Approach », avec leurs sous-titres | `foundations` | 19 |
| Techniques, inspections, modélisation des menaces, revue de code, exigences, workflows et reporting de l’introduction ; cadre OWASP ; chapitre 4 ; reporting final | `practice` | 1 308 |
| Références de l’introduction et annexes A à F | `reference` | 93 |

Les sections de sommaire et de crédits expliquent le volume de `start` ; ce nombre ne désigne pas 179 leçons introductives. Aucun classement n’est inventé par recherche de mots isolés : les groupes de niveau 2 de l’introduction sont énumérés explicitement dans `INTRO_GROUPS`, et un groupe inattendu fait échouer la reconstruction. Les autres chapitres sont affectés par chemin source relu. Aucun passage pédagogique n’est réécrit par ce classement.

## Vérifications exécutées

```powershell
python -B tools/manuals/acquire_cybersecurity.py --workers 6
python -B tools/manuals/acquire_cybersecurity.py --workers 4
python -B -m unittest discover -s tools/manuals -p test_cybersecurity.py -v
python -B tools/manuals/acquire_cybersecurity.py --offline --workers 4
```

La première acquisition a rencontré des erreurs réseau et conservé les réponses réussies en cache ; la reprise a obtenu les trois pages restantes et publié le document. Les **18 tests passent**. Ils vérifient les identifiants du registre, les URL immuables, le refus des URL avec identifiants, l’usage de `require_proxy=True`, la non-divulgation des messages d’exception réseau, le refus des originaux corrompus, les commentaires HTML dans les exemples, les fences, les titres répétés et l’ordre des sous-chapitres. Les tests portant sur les livrables vérifient ensuite :

- les 136 corps Markdown contre leurs tailles et empreintes ;
- la représentation **une seule fois de chaque ligne non vide d’origine**, avec contenu inchangé dans son bloc, à l’exception de la syntaxe des titres et des délimiteurs de fences qui sert au découpage ;
- l’égalité de tous les blocs des parties avec le document compilé ;
- les SHA-256 des treize parties et du document compilé ;
- la licence intégrale, l’attribution, les identifiants WSTG versionnés, les métadonnées de navigation et l’absence de faux asset NIST.

La reconstruction `--offline` a réussi et produit exactement la même empreinte d’asset que l’acquisition effective.

| Objet | SHA-256 |
| --- | --- |
| `owasp-web.json` publié | `86cbf2817111c157c1189962b1116e077ab837d60b1d90b185657360fb5977ab` |
| Document complet compilé | `752afd2ec3cc85c0bccb149baccaa941dbf55c9887e23b58f1958278eaee062a` |
| Instantané des sections (`snapshot`) | `bbab7ec70c9bef3ce21b14a92746d5e7b5bf35d72b8b54505af50417e4d43d6e` |
| Sommaire Markdown original | `84bbed0c0f4170d309cb10c6e66a74fb642bc897b549653d832a45704501315c` |
| Licence originale | `9312b09a6848f26c6046652238ddd6b32ea2124847faed48854c375c5194238d` |

Les 138 réponses originales totalisent **1 086 151 octets** ; les treize parties **1 630 552 octets** et les métadonnées publiées **1 602 418 octets**. Les empreintes détaillées par page et partie sont consultables dans l’asset et dans le cache.

## Manques et portée

**Images et fichiers annexes :** aucune image, capture, figure, logo, police, PDF, liste de données ou programme externe n’est importé. Les références et légendes restent présentes comme texte. Certaines explications supposent la consultation des figures de l’édition d’origine. Les fichiers éventuels du dépôt qui ne sont pas désignés par le sommaire ne sont pas annoncés comme acquis.

**Autres domaines de cybersécurité :** la gouvernance générale, les systèmes, les réseaux, la réponse aux incidents, la forensique, la sécurité matérielle et le cloud ne sont pas couverts intégralement par ce guide consacré aux applications et services web. NIST CSF 2.0 n’est pas importé : la recherche initiale a relevé HTTP 406 sur le PDF CSWP 29, et cette mission ne prétend pas l’avoir obtenu.

**Édition et pratique :** v4.2 est une édition historique. L’acquisition fidèle ne valide pas l’actualité de chaque outil ni de chaque méthode. Aucun exemple, scanner, test offensif, outil ou service tiers cité dans le guide n’a été exécuté. Les seules requêtes de cette mission ciblent les fichiers documentaires du dépôt OWASP au commit prévu, par `tools/documentary/network.py`, avec `require_proxy=True` et vérification TLS. Aucun secret réseau n’est publié. Aucun Flutter, Gradle, pub-get, build, install, commit ni sous-agent n’a été lancé.
