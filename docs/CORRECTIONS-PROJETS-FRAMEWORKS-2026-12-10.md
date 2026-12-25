# Corrections des projets frameworks — 10 décembre 2026

**CP-PROJ-001 et CP-PROJ-004 sont corrigés dans un nouvel overlay candidat, avec les seules consignes correspondantes intégrées dans le fichier Dart réservé.** Le ZIP et l'index de production restent ceux distribués avant cette intervention. La fabrication d'une archive distincte et son raccord sont laissés à la coordination après contre-revue.

Le [manifest-overlay.json](../evidence/course-completion-20261210/frameworks/manifest-overlay.json) donne la correspondance exacte **entrée ZIP → fichier candidat, SHA-256, taille et SHA initial**. Il contient **8 remplacements, 2 ajouts, aucune suppression** : 47 entrées candidates, dont 37 conservées à l'identique. Son SHA-256 est `2068c0d9ba904b6e4a5209ec0b4d66278d1887bb74c7cd05b7739b1d05fff0b6`.

## Résultats et point de coordination

Le nouvel auxiliaire a réellement été exécuté avec **TypeScript 6.0.3 et Node 26.13.1**, depuis le dossier du projet extrait. Les **neuf contrats Node passent**, sans échec ni test ignoré. Les trois modes de sélection du compilateur produisent le même JavaScript. Le contrôle JSX du parent Next et la vérification syntaxique du Dart réussissent ; aucun build ni runtime Next n'est revendiqué.

Le contrôle de périmètre valide les modifications de ce lot, mais signale **deux dérives concurrentes hors des réservations connues** : `app/lib/data/curricula/professional_data.dart` et `app/lib/data/curricula/professional_mobile.dart`. Cette session n'a écrit aucun de ces fichiers. Le [relevé de vérification](../evidence/course-completion-20261210/frameworks/verification.json) conserve leurs SHA avant/après et les sépare des changements backend déjà réservés. Le vérificateur renvoie volontairement **2** tant que ces dérives sont présentes, au lieu d'élargir silencieusement sa liste de réservations. L'attribution de ces deux changements relève de la coordination ; les corrections frameworks sont prêtes pour contre-revue.

La première vérification a arrêté son contrôle global sur ces deux chemins ; cet [incident conservé](../evidence/course-completion-20261210/frameworks/verification-attempt-1.json) n'a pas été effacé. Le ZIP/index de production et les preuves historiques frameworks sont restés identiques au snapshot.

## Origine et limites des écritures

Le staging [frameworks/](../evidence/course-completion-20261210/frameworks/) provient du ZIP effectivement distribué `app/assets/projects/cours-20261209-web-frameworks.zip`, SHA `a771435843e06f051dbada8b720711d0197c29987ab17c32da4f5990161444ec`. Ses **45 entrées originales** ont été copiées sans transformation sous `before/zip/` et `candidate/`. La [préparation](../evidence/course-completion-20261210/frameworks/preparation.json) enregistre le snapshot de 300 fichiers protégés et la copie initiale du Dart.

En production, seul [acceleration_frameworks.dart](../app/lib/data/completions/acceleration_frameworks.dart) a été modifié par cette session. Le vérificateur masque les deux tâches et les seules sections autorisées, puis exige l'identité du reste du fichier, avec conservation des huit IDs de leçon. Les champs modifiés sont :

| Leçon | Champs |
| --- | --- |
| `angular-deep-v4-json-unknown-contract` | `task` et section « Mesure de la preuve » |
| `nextjs-project-v4-routed-catalogue-contract` | `task`, section « Fichiers et environnement » et nouvelle section « Annuler ou démonter » |

SHA du Dart avant : `c39e9d46a5b1edc1ca570b18ba400ea30b5be3c9ec7ef91a03fd6e2f40fc4ff6` ; après : `f67d7245dd9923c4ae02e4bedff166918f19edce117a1a458caeaf465db77e88`. Le [candidat Dart copié](../evidence/course-completion-20261210/frameworks/production-candidate.dart), la copie avant et les [différences](../evidence/course-completion-20261210/frameworks/diffs/) sont conservés. Les diffs sont rendus avec fins de ligne normalisées pour lecture ; les SHA portent sur les octets réels.

Les copies candidates de `proposals/lessons.dart` et `proposals/lessons.json` reprennent exactement ces mêmes consignes. Leurs références SHA dans `proposals/insertion.json` et le manifeste `CONTENU.json` candidat sont actualisés. Les exemples, quiz, sources TypeScript, tests et ancien enfant Next conservent leur contenu. Les fichiers sous `proposals/history/` restent des brouillons historiques identifiés ; ils ne sont pas réécrits.

## CP-PROJ-001 — Auxiliaire TypeScript autonome

Le nouveau [verify_contract.mjs](../evidence/course-completion-20261210/frameworks/candidate/evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/verify_contract.mjs) est placé à l'entrée exacte `evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/verify_contract.mjs`. Il accepte, par priorité : un argument de chemin vers `lib/typescript.js` ou son dossier de paquet, la variable `CATALOGUE_TYPESCRIPT`, puis un paquet `typescript` déjà résolvable. Il ne contient aucun chemin d'installation VS Code et ne télécharge rien.

Il vérifie les deux sources avec `strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes` et les **trois `@ts-expect-error` conservés à l'identique**. Après succès seulement, il régénère `shared/catalogue.mjs` depuis le source exact, en LF, et affiche version et SHA. Un outil manquant ou une erreur de types conserve le JavaScript précédent. Le fichier produit a le SHA `d090739cb88f45d6f0d762b589163dad46371175374420aff166cd609c35f68f` ; son contenu exécutable est identique à celui de v8 avec ce compilateur, seul le commentaire de provenance change de nom de générateur.

Le [guide racine candidat](../evidence/course-completion-20261210/frameworks/candidate/LIRE-MOI.md) et le [README catalogue](../evidence/course-completion-20261210/frameworks/candidate/evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/README.md) partent d'une extraction autonome. Après avoir rejoint le dossier `catalogue/` indiqué par le guide :

```powershell
node ./verify_contract.mjs 'CHEMIN/vers/typescript/lib/typescript.js'
node --test ./shared/contract.test.mjs
```

Le chemin témoin doit désigner un compilateur déjà disponible. L'essai réalisé a utilisé explicitement le TypeScript local connu ; ce chemin concret est enregistré uniquement dans les reçus d'exécution. Pour éprouver la résolution de paquet, le banc a exposé le paquet existant via `NODE_PATH`, sans copie de dépendances ni installation.

## CP-PROJ-004 — Retrait et remontage Next réels dans la fixture

Le nouveau [CataloguePanel.js](../evidence/course-completion-20261210/frameworks/candidate/evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/next/app/CataloguePanel.js) est un parent client au niveau module, avec `'use client'`, `useState(true)` et un bouton à mise à jour fonctionnelle. `visible` conditionne effectivement `<Catalogue />`. [page.js](../evidence/course-completion-20261210/frameworks/candidate/evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/next/app/page.js) reste une page serveur et importe ce parent. Le bouton demeure présent pendant le retrait et expose `aria-expanded`/`aria-controls`.

L'enfant `Catalogue.js` n'est pas modifié : son nettoyage `useEffect` ferme son lecteur, tandis que son bouton Annuler ne fait qu'annuler la lecture. La recette et le tableau distinguent désormais :

1. **Annulation** : Lent → Charger → Annuler ; l'enfant reste monté et la sélection reste Lent.
2. **Démontage** : Lent → Charger → vérifier la requête encore en attente → Retirer ; l'enfant et ses contrôles disparaissent. Attendre la fin ou l'abandon de l'ancienne requête.
3. **Remontage** : Monter ; une nouvelle instance revient au mode Normal et démarre sa propre lecture. L'ancien résultat ne doit pas remplacer cette nouvelle instance.

Le README demande de recommencer si la réponse était déjà arrivée avant le retrait. Il ne transforme ni le témoin de 600 ms en délai garanti, ni Strict Mode en nombre universel de requêtes, ni une annulation de lecture en rollback de mutation serveur.

Les trois pages officielles React/Next ont été réellement consultées avant implémentation : [état et retrait](https://react.dev/learn/preserving-and-resetting-state), [nettoyage useEffect](https://react.dev/reference/react/useEffect#parameters) et [frontière use client](https://nextjs.org/docs/app/api-reference/directives/use-client). Les passages lus, citations limitées, interprétations et la tentative expirée de consultation Next à l'étiquette v16.0.10 sont consignés dans [consultation.md](../evidence/course-completion-20261210/frameworks/sources/consultation.md). La documentation courante n'est pas présentée comme une preuve d'exécution de la fixture Next 16.0.10/React 19.2.3.

## Vérifications réellement exécutées

Le [reçu d'exécution complet](../evidence/course-completion-20261210/frameworks/execution/20261210T195631481546Z/receipt.json) conserve commandes, heures, codes attendus/observés, stdout/stderr et SHA. Il a le SHA `e05c610b8cdb14c0a8922722590f22aff6ea14e78e4ca45b45e748e06d5c824b`.

| Vérification | Résultat observé |
| --- | --- |
| `node --check verify_contract.mjs` | Code 0 |
| Compilateur par argument, avec variable volontairement erronée | Code 0 ; l'argument est prioritaire |
| Compilateur par `CATALOGUE_TYPESCRIPT` | Code 0 ; même SHA généré |
| Paquet TypeScript déjà présent | Code 0 ; même SHA généré |
| Chemin de compilateur inexistant | Code 1 attendu ; JavaScript inchangé |
| Fixture séparée : troisième `@ts-expect-error` devenu inutile | Code 1 attendu, diagnostic TS2578 ; JavaScript inchangé |
| Contrats Node du projet candidat | 9 réussites, 0 échec, 0 ignoré ; le serveur loopback du test est fermé |
| Analyse JSX et revue statique ciblée | Trois fichiers analysés sans diagnostic de syntaxe ; frontière client, enfant conditionnel et séparation annulation/nettoyage vérifiés |
| Réémission indépendante du source TypeScript | Identité exacte avec `shared/catalogue.mjs` candidat |
| SDK Dart direct : `format --output=none` du seul fichier réservé | Code 0, syntaxe analysée ; le formateur propose une mise en forme mais n'écrit pas le fichier |
| Intégrité et périmètre de l'overlay | Lot propre conforme ; code 2 conservant les deux dérives externes détaillées plus haut |

Next n'est pas présent dans les emplacements de dépendances examinés ; le React local disponible est celui du laboratoire historique, pas une preuve de React 19.2.3. L'hydratation, les clics et le nettoyage dans Next réel restent à exécuter par un laboratoire équipé. Aucun Angular, Vue, Tailwind ou Next n'a été compilé par cette remise.

## Utilisation par la contre-revue et la coordination

Le [vérificateur](../evidence/course-completion-20261210/frameworks/verify_overlay.py) est en lecture seule sans option :

```powershell
python -B evidence/course-completion-20261210/frameworks/verify_overlay.py
```

Il contrôle copie avant, SHA de l'archive source, entrées candidates et delta exact, manifeste `CONTENU.json`, références de propositions, égalité des consignes app/ZIP, différences, reçus et arbres protégés. Le code 2 désigne le changement externe observé ; il ne masque pas un échec TypeScript ou Node. Une assertion sur l'overlay ou une consigne hors périmètre reste une erreur.

La coordination peut superposer les dix entrées de `manifest-overlay.json` sur les 45 entrées du ZIP v8 au SHA enregistré, puis fabriquer et identifier sa propre archive distincte. L'index et la nouvelle identité d'archive restent à sa charge. Les nouvelles consignes de l'app désignent le contenu candidat : le raccord de ce contenu est donc nécessaire avant livraison.

Les preuves historiques `evidence/course-finish-...`, les ZIP/index de production, les tâches CP-PROJ-002/003 et le travail Node 24 n'ont pas été modifiés par cette session. Aucun npm install, téléchargement de dépendances, Flutter, pub, Gradle ou agent n'a été lancé. Les seules consultations réseau ont porté sur les sources documentaires officielles indiquées.
