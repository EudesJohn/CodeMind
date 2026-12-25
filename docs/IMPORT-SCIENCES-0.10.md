# Imports OpenStax — sciences et Excel — 0.10

La livraison couvre les sources existantes **`chemistry-book`** du cours `chemistry` et **`physics-book`** du cours `physics`, vérifiées dans `docs/manuals/sources.json`, ainsi que la nouvelle sélection **`excel-openstax`** pour le cours `excel`. Cette dernière reste distincte du lien Microsoft `excel-manual`. L'import produit des textes locaux et une proposition d'intégration ; le parent conserve l'écriture du registre, de l'index, de la couverture et des parcours partagés.

## Éditions et droits

Les copies proviennent exclusivement des instantanés historiques identifiés dans [RECHERCHE-RESSOURCES-0.10.md](RECHERCHE-RESSOURCES-0.10.md) et, pour Excel, dans [RECHERCHE-COMPLEMENTS-0.10.md](RECHERCHE-COMPLEMENTS-0.10.md). Aucun texte des pages actuelles de 2026 sous CC BY-NC-SA 4.0 n'est acquis ou mélangé à ces éditions.

| Source | Dépôt et commit figés | Collection retenue | Modules attendus |
| --- | --- | --- | ---: |
| `chemistry-book` | `openstax/osbooks-chemistry-bundle` — `9928441ef0badc3ff024c6a1fe2842c0048ea858`, 20 décembre 2024 | `collections/chemistry-2e.collection.xml` | 149 |
| `physics-book` | `openstax/osbooks-university-physics-bundle` — `9364cbc32511afea3d4695e70a88687ffc1a3696`, 2 décembre 2024 | `collections/university-physics-volume-1.collection.xml` | 124 |
| `excel-openstax` | `openstax/osbooks-workplace-software-skills` — `0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb`, 15 avril 2024 | Sélection de `collections/workplace-software-skills.collection.xml` | 23 sur 105 |

Pour les deux dépôts sciences, `LICENSE`, `README.md` et la collection XML sont lus au **même commit** avant l'acquisition des modules. Le README applique explicitement la Creative Commons Attribution License aux livres ; LICENSE contient le texte légal complet **CC BY 4.0**. Pour Workplace, le LICENSE historique ne contient que `CC-BY 4.0` : la preuve documentaire complémentaire est l'autorisation explicite dans la préface `m00105`, conservée avec les auteurs. Le README historique a répondu 404 dans la recherche ; il n'est pas invoqué. Le texte légal complet de CC BY 4.0 déjà acquis sur le site de Creative Commons est fourni dans l'asset Excel.

Les trois collections portent `md:license url="http://creativecommons.org/licenses/by/4.0/"`. L'import refuse les branches mobiles, les autres commits, une collection NC-SA ou un nombre de modules différent de celui déclaré. Pour Excel, il relit et copie uniquement les octets et reçus vérifiés du cache de recherche dans son propre espace de preuves ; les preuves du chercheur restent inchangées. Leur SHA-256, taille, URL, statut 200, proxy imposé et TLS sont contrôlés avant réutilisation.

Preuves brutes :

- [Chimie — LICENSE](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/LICENSE), [README](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/README.md), [collection](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/collections/chemistry-2e.collection.xml).
- [Physique — LICENSE](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/LICENSE), [README](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/README.md), [collection](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/collections/university-physics-volume-1.collection.xml).
- [Excel OpenStax — LICENSE](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/LICENSE), [préface](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/modules/m00105/index.cnxml), [collection](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/collections/workplace-software-skills.collection.xml), [texte légal complet](https://creativecommons.org/licenses/by/4.0/legalcode.txt).

Les auteurs principaux de Chemistry 2e sont **Paul Flowers, Klaus Theopold, Richard Langley et William R. Robinson**. Ceux de University Physics sont **Samuel J. Ling, Jeff Sanny et William Moebs**. Ceux de Workplace Software and Skills sont **Tammie Bolling, Angela Mitchell, Tanya Scott et Nyrobi Wheeler**. Leurs noms, biographies, autres contributeurs, relecteurs et notices d'origine restent dans les préfaces importées. Les assets portent aussi attribution, édition, commit, licence et description des modifications. Une note éditoriale identifiée en début de préface rappelle l'attribution et explique la notation des formules et les absences de médias.

## Périmètre réel

La sélection porte sur **la totalité du texte des deux collections CNXML sciences retenues**, et sur **22 modules Excel avec la préface** de Workplace. L'ordre de lecture XML reste celui des sources. Il ne s'agit pas de l'intégralité des bundles ou du livre Workplace, ni d'une reproduction des livres imprimés avec toutes leurs figures.

- Chemistry 2e : préface, 21 chapitres et treize annexes, du module `m68662` au module `m68871` dans l'ordre de la collection. Le livre distinct *Chemistry: Atoms First 2e* est exclu afin de ne pas doubler le contenu du même cours.
- University Physics Volume 1 : préface, 17 chapitres de mécanique, fluides, oscillations, ondes et acoustique, et sept annexes, de `m62204` à `m58620` dans l'ordre de la collection. Les modules ne sont jamais triés par identifiant : par exemple `m58719` reste à son emplacement réel dans le chapitre Work and Kinetic Energy.
- Les volumes 2 et 3 de University Physics restent hors périmètre. Thermodynamique, électricité, magnétisme, optique et physique moderne ne sont donc pas réputés importés. Leurs collections et les raisons de l'exclusion sont conservées dans `excludedCollections`.
- Excel : la préface `m00105`, les cinq modules `m00001`–`m00005`, puis les dix-sept modules `m00010`–`m00026`, dans l'ordre de la collection. Les quatre scénarios de chapitre sont présents. Les modules couvrent bases, données, formats, formules, fonctions, PivotTables, audit, validation, analyse de scénarios et graphiques, comptabilité et fonctions financières.
- Les quatre modules Google Sheets `m00006`–`m00009` sont exclus. Les **82 modules du livre hors sélection** sont tous listés dans `excludedPages`, avec leur identifiant, chapitre, URL immuable et motif ; il n'y a pas de prétention de copie complète de Workplace. La préface vise Microsoft 365 sans préciser son build ; VBA, Power Query, Power Pivot et les fonctions ou écrans récents ne sont pas déclarés couverts. Aucun classeur, corrigé réservé ou ressource enseignant n'a été acquis ou exécuté.

`pageInventory` contient chaque module attendu **dans le périmètre déclaré**, son ordre, sa hiérarchie de chapitres, son URL immuable, la taille et l'empreinte des octets reçus, et les résultats de fidélité. Une page refusée ou en échec reste explicitement dans `failedPages`. La sélection Excel est déclarée avant acquisition et n'est pas redéfinie selon les réponses reçues. Aucune limite arbitraire de pages n'est appliquée ; aucun échec n'est transformé en exclusion afin de faire passer une copie partielle pour une copie complète.

Le statut `snapshot` signifie ici **instantané du texte dans ce périmètre déclaré**. Il ne signifie ni reproduction complète des médias, ni cours entièrement couvert, ni exercice scientifiquement validé. `fidelity.textScopeComplete` et `fidelity.mediaComplete` distinguent ces deux constats. Les assets affichent les limites des images et de l'édition historique.

## Fidélité et limites de rendu

Le parseur conserve le titre, les objectifs de `md:abstract`, le contenu, les glossaires après le contenu, les légendes, exemples, problèmes, solutions effectivement fournies, notes et crédits. Il ne produit aucune synthèse ni traduction et ne complète aucune réponse absente. Les marqueurs éditoriaux entre crochets désignent les rôles du CNXML, par exemple `[Exercise identifiant]` ou `[Solution identifiant]` ; ils n'inventent pas une nouvelle numérotation pédagogique.

Chaque fragment textuel non MathML est recherché dans l'ordre dans le texte distribué, après normalisation des espaces. Cette vérification détecte une suppression ou une permutation de prose, y compris dans les solutions et légendes. Les tableaux gardent l'ordre des cellules et séparent les colonnes par `|` ; les cellules fusionnées conservent leurs indications `namest`, `nameend`, `morerows`. Les listes gardent les puces, styles alphabétiques/romains, préfixes/suffixes et valeurs initiales explicitement présents.

Les formules ont une transcription linéaire explicitement groupée :

| Construction source | Lecture locale |
| --- | --- |
| Exposant et indice | `(x)^(2)`, `(a)_(i)` |
| Fraction et racines | `(a + b)/(c)`, `sqrt(x)`, `root[3](x)` |
| Vecteur, gras et styles de lettre explicites | `over(v; →)`, `bold(v)`, `boldItalic(v)`, `upright(e)`, `script(L)` |
| Annotations inférieure/supérieure | `under(x; a)`, `underOver(∫; a; b)` |
| Tableau ou matrice MathML | `[a | b ; c | d]` |
| Terme barré ou espacement invisible | `enclose[horizontalstrike](x)`, `phantom(x)` |
| Deux entrées sans barre de fraction | `stack(a; b)` |

Le gras n'est pas supprimé : il distingue notamment les grandeurs vectorielles. Le MathML sérialisé avec ses attributs et enfants est conservé pour **chaque expression**, dans le champ `mathml` du bloc distribué, avec sa propre empreinte et la transcription. Les octets CNXML d'origine restent intégralement dans les preuves ; une nouvelle sérialisation XML peut changer les préfixes de namespace sans changer l'arbre. Les tests comparent aussi les arbres indépendamment de ces préfixes.

Les constructions inconnues restent nommées dans la transcription et sont relevées dans `mathFallbackTags` ou `cnxmlUnknownTags`. Ce mécanisme ne permet pas d'affirmer qu'un rendu inconnu est validé. La copie n'est pas un rendu MathML 2D, et ne reproduit pas les polices, espacements, pagination ou numéros que la chaîne de publication OpenStax ajoute aux figures et exercices. Les références sans texte sont accompagnées de leur cible source immuable ; une cible externe au livre peut rester absente localement.

**Aucun fichier d'image, vidéo ou simulation n'est embarqué.** Chaque référence connue produit une mention `[Media unavailable offline: URL]`. Les descriptions alternatives, légendes et crédits restent lisibles dans leur position d'origine. Les inventaires `chemistry-book-media.json`, `physics-book-media.json` et `excel-openstax-media.json` donnent les URL, attributs, identifiants de figures et crédits retrouvés. Les douze `iframe` de physique sont des simulations externes et restent des liens explicitement indisponibles hors connexion. Les captures Excel conservent notamment les mentions « Used with permission from Microsoft » ; cela ne donne pas de licence générale sur des médias Microsoft.

Une description alternative ne restitue pas une courbe, une structure chimique, un tableau périodique ou une figure nécessaire à la résolution d'un problème. Les crédits Flickr, adaptations et autres exceptions ne sont pas convertis en une licence uniforme de tous les médias. Leur éventuelle incorporation demande un travail séparé sur les droits et la fidélité. Les ressources interactives et les errata récents ne sont ni exécutés ni repris.

## Fichiers et intégration par le parent

- [Configuration figée](../tools/manuals/sciences_sources.json), [importateur](../tools/manuals/acquire_sciences.py) et [tests](../tools/manuals/test_sciences.py).
- `app/assets/manuals/chemistry-book.json`, `app/assets/manuals/physics-book.json` et `app/assets/manuals/excel-openstax.json` : documents de schéma 2, compatibles avec le lecteur existant.
- `app/assets/manuals/parts/chemistry-book-*.json`, `physics-book-*.json` et `excel-openstax-*.json` : blocs texte locaux ; empreintes vérifiées à la lecture.
- `evidence/parallel-0.10/sciences/originals/` : octets des réponses HTTPS et métadonnées de provenance, indexés par SHA-256 de l'URL immuable.
- `evidence/parallel-0.10/sciences/compiled/` : documents de schéma 1 avant découpage, limités à cet espace réservé.
- `evidence/parallel-0.10/sciences/integration.json` : proposition d'intégration contenant identifiants existants, cours propriétaires, assets, empreintes, couverture et limites.
- Dans le même dossier : `*-originals.json`, `*-fidelity.json`, `*-media.json` et résumés par manuel.

Le découpage reprend le schéma et les limites de `publish_manuals.package_manual` : environ 256 000 caractères ou 128 sections par partie, sans troncature de bloc ni de section. Une comparaison avec ce packager vérifie les mêmes payloads, empreintes et métadonnées ; sa copie intermédiaire est déplacée dans l'espace de preuves réservé à cet agent pour respecter l'exclusivité des écritures. Aucun nettoyage d'autres manuels n'est effectué.

Le champ `navigationStage` est présent sur chaque section et préservé dans les métadonnées : **`start` pour la préface uniquement, `foundations` pour tous les autres modules**. Le champ `stage` garde la hiérarchie du chapitre source, sans découpage artificiel en leçons ou projets. Le parent peut reprendre ces valeurs avec sa modification partagée de navigation.

Commande proposée au parent, à fusionner avec les propositions des autres agents dans **une seule** intégration :

```powershell
python tools/manuals/integrate_parallel.py --extra-sources evidence/parallel-0.10/sciences/integration.json
```

Cette commande n'a pas été lancée par l'agent sciences. Le parent exécute ensuite sa vérification globale et la génération de couverture. L'importateur sciences n'écrit ni `index.json`, ni `sources.json`, ni registre, ni couverture, ni `curriculum_paths.py`.

Le dossier `/evidence/*` est ignoré par Git dans ce dépôt : les preuves et la proposition d'intégration existent dans le workspace partagé, mais leur inclusion éventuelle dans une livraison versionnée relève du parent. Les deux répertoires d'assets nécessaires, `assets/manuals/` et `assets/manuals/parts/`, sont déjà déclarés dans `app/pubspec.yaml`.

## Reproduction et vérification

Acquisition réseau, si les originaux ne sont pas déjà présents :

```powershell
python tools/manuals/acquire_sciences.py --workers 8
```

Toutes les requêtes passent par `tools/documentary/network.py`, avec `require_proxy=True`, HTTPS, validation TLS et liste explicite des instantanés autorisés. Les exceptions réseau sont réduites à leur type ; aucune adresse ni information d'authentification du proxy n'est imprimée. Une réponse en cache dont l'empreinte, l'URL ou la route diverge est refusée sans repli silencieux.

Reconstruction locale reproductible à partir des originaux déjà acquis :

```powershell
python tools/manuals/acquire_sciences.py --offline
python -m unittest discover -s tools/manuals -p test_sciences.py -v
```

Les tests couvrent le parseur CNXML, les expressions MathML, les vecteurs en gras, les tableaux et listes, les descriptions/crédits, les solutions, l'ordre des modules, les licences historiques, la protection du cache et le transport imposé. Ils relisent aussi les textes, arbres MathML, empreintes et blocs **effectivement distribués**, pas seulement des exemples artificiels. Aucun test Flutter, Gradle, pub-get, build ou install n'est requis ou lancé.

Contrôle final : **28 tests réussis**, commande ci-dessus terminée avec code 0. Les vérifications sur les fichiers livrés ont également relu **305 réponses originales**, **35 parties**, les empreintes des trois documents et leur copie compilée, sans divergence. Les snapshots des sections correspondent à leurs blocs effectifs. Le relevé chiffré est [delivery-verification.json](../evidence/parallel-0.10/sciences/delivery-verification.json) et le reçu de tests est [test-results.json](../evidence/parallel-0.10/sciences/test-results.json).

| Manuel | Modules intégrés / périmètre | Sections | Parties | Fragments de prose contrôlés | MathML conservés | Exercices | Solutions fournies |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Chemistry 2e | 149 / 149 | 2 064 | 18 | 56 231 | 5 369 | 1 736 | 873 |
| University Physics Volume 1 | 124 / 124 | 1 684 | 14 | 27 938 | 9 512 | 2 001 | 1 079 |
| Excel OpenStax, sélection + préface | 23 / 23 sélectionnés sur 105 | 299 | 3 | 2 625 | 5 | 145 | 0 |

Les 518 exemples balisés des deux livres sciences sont conservés. L'édition Excel n'a pas de balise `example` ni de solution fournie dans ces modules ; ses explications, formules, questions et 145 exercices restent présents sans ajout de corrigé. Au total, **14 886 expressions MathML** et **86 794 fragments de prose** ont été comparés dans l'ordre. Aucun type CNXML ou MathML inconnu n'est signalé pour les modules livrés.

Il reste **1 156 références de médias non embarqués en chimie**, **803 en physique** — dont douze simulations — et **237 dans la sélection Excel**. Ces nombres sont des références dans les textes, pas nécessairement des fichiers tous distincts. Les volumes 2/3 de physique et les 82 modules Workplace exclus restent hors périmètre, explicitement décrits. La relecture scientifique de chaque explication et exercice reste distincte des vérifications documentaires.
