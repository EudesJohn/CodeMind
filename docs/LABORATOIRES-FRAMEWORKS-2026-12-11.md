# Laboratoires frameworks — 11 décembre 2026

**Les trois projets distribués Angular/Vue/Next compilent réellement, les 13 tests TestBed/RxJS et les 34 vérifications dans Chromium passent.** La nouvelle copie ajoute les verrous npm, un banc navigateur autonome et les étapes d'environnement correspondantes dans les huit leçons existantes. Les deux CSS Tailwind et leur verrou proviennent de la preuve déjà acquise, par identité des sources ; aucune compilation Tailwind n'est rejouée. L'overlay est destiné à la revue et à l'assemblage par la coordination `ses_d9c64a900ffe2dvw9wVg676N1G`.

Le lot est dans [framework-implementation/](../evidence/course-completion-20261211/framework-implementation/). Le seul fichier de production écrit est [acceleration_frameworks.dart](../app/lib/data/completions/acceleration_frameworks.dart). L'archive et l'index applicatifs sont en lecture seule. Les huit IDs de leçon restent identiques et dans le même ordre. Les propositions et historiques du ZIP sont conservés octet pour octet ; `LIRE-MOI.md` précise leur portée historique face au README actuel du laboratoire.

## Origine et procédure

La copie provient de l'asset réellement distribué `app/assets/projects/cours-20261209-web-frameworks.zip`, **118 236 octets**, SHA-256 `49a1d7d1745474dfee59dfd0c2057aef541482ce2d10e7c98990fc23b6ea2e40`, avec 47 entrées. Le [snapshot initial](../evidence/course-completion-20261211/framework-implementation/preparation.json) et `before/zip/` conservent chaque préimage. Les correctifs précédents CP001/004 sont présents : auxiliaire TypeScript portable et parent Next qui retire réellement l'enfant.

La demande actuelle autorise l'acquisition locale des paquets officiels pour compléter les laboratoires. Les anciennes phrases « ne télécharge pas les paquets » ou « verrou absent » deviennent donc des étapes explicites `npm ci`, bornées au dossier extrait, avec versions cohérentes et verrous. Ce changement est documenté dans les [décisions](../evidence/course-completion-20261211/framework-implementation/DECISIONS.md). Aucune installation globale ni modification du PATH système n'a lieu. Le runner donne seulement à ses processus enfants le Node 24 en tête du PATH, ainsi qu'un cache et des configurations npm privés. Les installations utilisent `--ignore-scripts`, `--no-audit`, `--no-fund` et le registre officiel npm ; les sorties gardent les avertissements réels.

Runtime exécuté : **Node 24.24.0 / npm 11.20.0**, binaire Node SHA `48d1892809ac34d21aed7b21b3fbf6d6a4273b34a6637215e02f2d8fcefcb38e`, retrouvé dans l'environnement portable déjà acquis. Angular v21 documente Node `^20.19.0 || ^22.12.0 || ^24.0.0`, TypeScript `>=5.9 <6` et RxJS `^6.5.3 || ^7.4.0`. Node 26 n'est pas utilisé pour ces projets. Le navigateur déjà installé est **Chromium 159.0.8154.58**, piloté par **Playwright Core 1.56.1**, sans acquisition de navigateur.

Les [sources officielles enregistrées](../evidence/course-completion-20261211/framework-implementation/sources/registry.json) donnent URL, date, réponse, taille et SHA des pages consultées et des métadonnées npm exactes. Les versions framework existantes restent Angular 21.0.0, Vue 3.5.13/Vite 6.1.0/plugin 5.2.1 et Next 16.0.10/React 19.2.3. Le seul changement de version d'outil après l'installation initiale concerne Vitest, décrit ci-dessous. Les documents téléchargés servent à la preuve de consultation ; ils ne sont pas ajoutés comme manuels dans le ZIP.

## Changements utiles au laboratoire

- Les projets disposent de verrous npm réels et de scripts de build. Angular reçoit une cible de test et les sources TestBed/RxJS ; `browser/` reçoit son propre paquet et verrou.
- Vue expose désormais **Annuler** dans la vraie référence et dans l'exemple de leçon. Cette action garde l'enfant et son mode, tandis que le parent continue de retirer/remonter l'instance par `v-if`.
- Next donne explicitement la racine commune à Turbopack et au traçage dans `next.config.mjs`, pour les modules partagés voisins. La page serveur, le parent client, l'enfant et la route gardent leurs responsabilités.
- Les guides partent d'une extraction autonome et expliquent Node 24, `npm ci`, builds, tests, démarrage/arrêt des serveurs et absence de navigateur à télécharger implicitement. Les leçons distinguent les preuves Node, TestBed sous jsdom, chronologies RxJS et vrais clics navigateur.
- Tailwind reçoit le verrou et les deux CSS déjà produits. Les sources HTML/CSS et versions Tailwind restent identiques ; l'ouverture locale des pages est possible hors ligne.

La validation TypeScript utilise le **5.9.3 du verrou Angular**, avec `strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes` et les trois assertions négatives intactes. Elle retrouve exactement le JavaScript partagé SHA `d090739cb88f45d6f0d762b589163dad46371175374420aff166cd609c35f68f`. Aucun changement du parseur, du lecteur standard ou du handler n'est requis par les essais.

## Résultats exécutés

Les [reçus de commandes](../evidence/course-completion-20261211/framework-implementation/execution/) conservent arguments, cwd, horaires, borne externe, version/SHA Node, sorties brutes et code de sortie. Les reçus de build/test identifient aussi leurs sources avant/après. Les essais échoués sont conservés et ne sont pas transformés en réussites.

| Preuve | Résultat et portée |
| --- | --- |
| TypeScript 5.9.3 | Code 0, trois contrats négatifs, source et JS liés par SHA ; aucun framework exécuté par cette commande |
| Contrats Node sous 24.24.0 | **9 tests, 9 réussites, 0 échec/ignoré** ; parseur, lecteur, handler et serveur HTTP loopback |
| Build Angular 21.0.0 | Code 0 ; vrais composants standalone, templates stricts et bundle navigateur |
| Build Vue 3.5.13/Vite 6.1.0 | Code 0 ; vrais SFC, 12 modules transformés |
| Build Next 16.0.10/Turbopack | Code 0 ; page `/` préconstruite et route dynamique `/api/catalogue` découverte |
| TestBed/HttpTestingController + RxJS | **13 tests réussis, 0 échec**, deux fichiers, code 0 et stderr vide sous Vitest 4.1.12/jsdom 27.2.0 : sept tests de composants et six chronologies RxJS |
| Trois applications dans Chromium | **34 vérifications réussies**, aucune erreur JavaScript de page ; vrais événements, hooks et DOM |
| Syntaxe du Dart réservé | SDK Dart invoqué directement avec `format --output=none`, code 0 ; aucune commande Flutter/pub/Gradle |

Le [reçu navigateur](../evidence/course-completion-20261211/framework-implementation/browser-results/receipt.json) contient **10 vérifications Angular, 12 Vue et 12 Next**. Les trois [captures](../evidence/course-completion-20261211/framework-implementation/browser-results/) ont aussi été relues visuellement. Chaque application rend le titre avec chevrons en texte, quatre et zéro places, le vide distinct d'une erreur, un refus de forme 200, un 503 puis la reprise. Les API directes couvrent normal, vide, invalide, indisponible, inconnu, valeur vide, clé répétée et POST 405 ; `no-store` est vérifié sur les GET.

Son SHA est `878b526122269d88176502e7d367f6eaa9e0fd2b55fa13c74d0ac716c0a84d54`. Le reçu des 13 tests finaux porte `38dd3696116522c989c1598cece1acb172850feb2a46be3814160eef8f45d126`. Après mise à jour du seul runner, le build Angular a été refait avec le verrou final ; tous ses fichiers produits sont identiques octet pour octet à ceux éprouvés dans le navigateur, comme le vérifie l'inventaire final. Aucun replay navigateur supplémentaire n'est déduit de cette identité.

Pour Angular/Vue, l'API de ces essais est l'adaptateur Node fourni et les fichiers servis sont les builds compilés. Pour Next, le banc démarre **`next start` sur le build de production** et traverse son vrai Route Handler. Il vérifie donc routage, hydratation interactive et nettoyage de cette page, sans appeler cela une validation de tout le SSR ou de toute navigation Next.

La concurrence utilise deux fixtures explicitement distinctes : le vrai XHR Angular est annulé et une ancienne réponse interceptée ne remplace pas le vide ; pour Vue/React, un fetch contrôlé dans le navigateur **ignore volontairement AbortSignal** et livre l'ancien succès, l'ancien refus ou la fin tardive de `json()`. Les vrais `watch/onCleanup/onUnmounted` et `useEffect` restent exécutés par les frameworks. Après annulation, l'enfant et Lent restent présents ; après retrait/remontage, Normal et une instance neuve reviennent. Angular attend un nouveau clic, Vue/Next démarrent leur lecture initiale. Les résultats tardifs ne prennent pas la main sur la nouvelle vue. Ce fetch contrôlé ne constitue pas une observation de latence réseau distante.

## Incidents du banc et correction de version

Le premier essai Angular recherchait automatiquement `catalogue:build:development`, configuration absente de la fixture ; le test utilise maintenant explicitement `catalogue:build`. L'essai suivant a trouvé `Disposable` et l'itération DOM absents du tsconfig de tests ; `ESNext.Disposable` et `DOM.Iterable` sont ajoutés sans désactiver le contrôle des bibliothèques.

Vitest **4.0.8** a ensuite compilé les fichiers mais ses workers forks, puis threads, ont expiré au démarrage ; aucun test n'avait été exécuté. Le code officiel installé fixe sa borne interne à **5 secondes**. Le [source officiel au tag 4.1.12](../evidence/course-completion-20261211/framework-implementation/sources/vitest-pool-4.1.12.html) fixe cette borne à **90 secondes** ; ses métadonnées confirment Node 24, et cette version respecte le pair `^4.0.8` du builder Angular 21.0.0. Le paquet officiel **4.1.12** est acquis et verrouillé, avec un worker thread unique. Les [13 tests finaux](../evidence/course-completion-20261211/framework-implementation/execution/20261211T053927973599Z-test-angular/receipt.json) ont réellement réussi, en 6,17 secondes pour la phase Vitest. Aucun fichier de dépendance installé n'est modifié à la main. L'ancien verrou est conservé dans le reçu de la mise à jour.

Le premier lancement Chrome a également expiré avant le premier scénario, avec une borne de 20 secondes ; l'essai à 45 secondes a ensuite exécuté les 34 contrôles. Il n'y a pas de test ignoré présenté comme succès. Les logs Next gardent l'avertissement de données Baseline anciennes, sans mise à jour transitive opportuniste. Les premières sorties npm gardent leurs avertissements de dépréciation.

## Tailwind réutilisé par identité

La [liaison neuve](../evidence/course-completion-20261211/framework-implementation/tailwind-binding.json) vérifie les sources exactes contre le ZIP distribué, les commandes historiques, le verrou, les CSS et le reçu Chromium antérieur. Elle passe sans rejouer le CLI ni le navigateur. Le vérificateur historique global renvoie encore 1 pour les évolutions ultérieures du ZIP backend et de l'index partagé ; ce résultat est conservé explicitement, sans élargir une invariance Tailwind à ces publications externes.

| CSS repris de la preuve 4.1.0 | Octets | SHA-256 |
| --- | ---: | --- |
| `tailwind/sortie.css` | 8 330 | `c0f2da052f5d37f8da2ac8441c73a889a27b3ebc4a641992e32edcc886657d55` |
| `tailwind/theme-v2/sortie.css` | 5 738 | `d9ffa1cc13a447978d8881d168b10ed25a49319b295978ee003f91abc3f16f7e` |

Les sept mesures historiques viennent de Chromium 158.0.8127.108 : fond mission `rgb(18, 67, 107)`, racine 16 px, une colonne à 959 px et deux à 960 px pour 60rem, galerie à 320/640/960 px sans débordement. Cette observation de navigateur est datée et distincte du Chromium 159 utilisé ici pour les frameworks.

## Intégration et limites

Le [manifeste d'overlay](../evidence/course-completion-20261211/framework-implementation/manifest-overlay.json), SHA `394c819fbb11ab2d578a6e5a1cf4c3f63dea04f7963fdefb86fed92d54507fa9`, donne chaque chemin **interne au ZIP**, opération ajout/remplacement, SHA et taille de préimage, fichier candidat, SHA et taille proposés, avec les différences lisibles. Il contient **8 remplacements, 14 ajouts et 39 entrées identiques**, soit **61 entrées candidates**. Les cinq verrous sont inclus ; `node_modules`, `.next`, `dist`, `bin`, `obj`, caches et sorties de tests sont exclus. `CONTENU.json` recalculé porte le SHA `c5239d7220338bf1852762d3d53921f62aec7d4b876b001ff3add0205c20a5c2`. Aucune entrée n'est supprimée, et aucune entrée sous `proposals/` n'est remplacée.

Le Dart applicatif passe du SHA `f67d7245dd9923c4ae02e4bedff166918f19edce117a1a458caeaf465db77e88` au SHA `36114339b7acf28862bbd71885054c7690d90f8d8f139b6578a97d2845c32134`. Sa [copie candidate](../evidence/course-completion-20261211/framework-implementation/production-candidate.dart), la préimage et le diff sont conservés. Le vérificateur contrôle aussi l'identité des exemples Angular/Vue et des composants réellement testés.

Après revue, le parent peut superposer ce manifeste sur l'archive au SHA source, assembler une nouvelle archive séparée, puis publier ZIP/index et lier leurs nouvelles identités. Les nouvelles consignes Dart attendent ce raccord de projets. Le travail de cette session ne réalise pas cette publication. Les [inventaires de dépendances et de builds](../evidence/course-completion-20261211/framework-implementation/inventory.json) identifient les versions installées, les intégrités des tarballs du cache et les 158 fichiers produits sans les embarquer dans le ZIP. Les 546 paquets présents dans les quatre environnements neufs ont chacun leur intégrité de tarball vérifiée dans le cache privé ; Tailwind réemploie sa preuve antérieure et n'est pas réinstallé.

Restent hors preuve : session privée, authentification/autorisation de mutation, réservation transactionnelle, durabilité, SSR complet, déploiement, performances et autres navigateurs. Tailwind reste borné aux compilations et sept mesures acquises ; retrait/restauration de `@source`, `@theme inline/static`, détail et aperçu GET, zoom natif, mode sombre, impression, contraste exhaustif et lecteur écran restent à éprouver. Les contrôles clavier frameworks ne constituent pas un audit d'accessibilité complet. Aucune acceptation de cours ou validation automatique de la production autonome de l'apprenant n'est déduite.

Le gel est identifié par [FREEZE.json](../evidence/course-completion-20261211/framework-implementation/FREEZE.json) : candidat, consignes, manifeste, sources, reçus, captures, différences et rapport sont figés. Aucun serveur de laboratoire ne reste actif ; le reçu de fermeture navigateur et le contrôle de processus du gel le distinguent d'une simple absence de sortie. Le contrôle est reproductible en lecture seule :

```powershell
python -B evidence/course-completion-20261211/framework-implementation/verify.py
```

Pour reproduire une commande isolée avec le runtime portable de ce poste, le runner conserve les appels exacts : `python -B evidence/course-completion-20261211/framework-implementation/run.py build angular`, `build vue`, `build next`, `test angular`, `typescript`, `node-contract` ou `browser`. Le README du projet donne les commandes portables pour l'apprenant. Chaque invocation écrit une nouvelle preuve dans le staging et possède une borne externe. Aucun autre agent, Flutter, pub, Gradle, APK ou téléphone n'a été utilisé.
