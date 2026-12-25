part of '../catalog.dart';

const _webPrograms = <String, ProfessionalProgram>{
  'html': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Un navigateur récent, ses outils de développement et un éditeur UTF-8. '
        'Sers les fichiers depuis localhost pour les essais de navigation. '
        'L’aperçu Android des repères bloque JavaScript et le réseau ; teste les interactions dans le navigateur.',
    reference: 'https://developer.mozilla.org/fr/docs/Web/HTML',
    project: 'Site éditorial et inscription à des ateliers',
    requirements: [
      'Livrer des pages accueil, catalogue, détail et inscription avec navigation cohérente et titres hiérarchisés.',
      'Rendre les formulaires utilisables au clavier, avec labels, aide, erreurs et confirmation.',
      'Prévoir des images adaptées, alternatives, légendes et transcriptions des médias.',
      'Vérifier le HTML, les noms accessibles, le zoom, les liens et le comportement sans CSS ou JavaScript.',
    ],
    modules: [
      ProfessionalModule(
        'Document, encodage et métadonnées',
        'Le doctype active le mode standard. html déclare la langue, head décrit le document et body contient son contenu. Le titre d’onglet est distinct du titre visible ; UTF-8 évite les caractères mal décodés.',
        '<!doctype html>\n<html lang="fr">\n<head><meta charset="utf-8"><title>Ateliers</title></head>\n<body><h1>Nos ateliers</h1></body>\n</html>',
        'Crée trois documents complets avec langue, titre unique et liens relatifs ; inspecte l’arbre produit.',
        'Le navigateur répare certaines erreurs de balisage : une page visible ne prouve pas la conformité du document.',
        documentTopics: [
          'mdn-html-54db25939eaf3a82c816',
          'mdn-html-f4841b68fe399681db0e',
          'mdn-html-fbc49c819c162049a20a',
          'mdn-html-0b92799e3abb5af193a0',
        ],
      ),
      ProfessionalModule(
        'Texte et sémantique',
        'Les titres décrivent une hiérarchie, les paragraphes structurent la prose et les listes expriment des groupes ou un ordre. strong signale l’importance ; em marque une emphase. Le sens guide le choix avant l’apparence.',
        '<article>\n  <h1>Apprendre le web</h1>\n  <h2>Préparer les outils</h2>\n  <ol><li>Installer un éditeur</li><li>Ouvrir le navigateur</li></ol>\n</article>',
        'Structure un tutoriel avec titres, liste ordonnée, citation, code et abréviation explicitée.',
        'Utiliser des titres seulement pour grossir le texte détruit la hiérarchie de navigation.',
        documentTopics: [
          'mdn-html-231d0797f2c27755c676',
          'mdn-html-1283794971d37d36baee',
        ],
      ),
      ProfessionalModule(
        'Liens, URL et navigation',
        'Une ancre avec href est un lien navigable au clavier. Une URL relative dépend de la base du document. Le fragment vise un identifiant ; un libellé précis rend la destination compréhensible hors contexte.',
        '<nav aria-label="Principale">\n  <a href="/ateliers/">Ateliers</a>\n  <a href="#inscription">S’inscrire</a>\n</nav>\n<section id="inscription"><h2>Inscription</h2></section>',
        'Construis une navigation entre quatre pages, un sommaire à fragments et un état de page courante.',
        'Un gestionnaire de clic sur un div ne fournit pas les comportements natifs d’un lien.',
        documentTopics: [
          'mdn-html-30dff16f520307927cc9',
          'mdn-html-54ab6db83d6f23437fb7',
          'mdn-html-c3adb2ecc7212c7275b2',
        ],
      ),
      ProfessionalModule(
        'Images et médias adaptés',
        'alt fournit l’alternative d’une image ; une image purement décorative reçoit alt vide. Les dimensions limitent les déplacements de mise en page. picture et srcset sélectionnent une ressource adaptée ; les médias parlés demandent des alternatives textuelles.',
        '<figure>\n  <img src="atelier.jpg" alt="Trois personnes assemblent un circuit" width="800" height="450" loading="lazy">\n  <figcaption>Atelier électronique du samedi</figcaption>\n</figure>',
        'Livre une galerie avec image informative, décorative, responsive et une vidéo sous-titrée avec transcription.',
        'Une légende ne remplace pas automatiquement alt ; décrire une décoration ajoute du bruit à la lecture.',
        documentTopics: [
          'mdn-html-2412a770fa48cbb97305',
          'mdn-html-4df446310906ee81f386',
          'mdn-html-6d66ee8c9d9362024ef5',
        ],
      ),
      ProfessionalModule(
        'Régions et composants natifs',
        'header, nav, main, aside et footer rendent les régions repérables. Un seul main visible porte le contenu principal. button déclenche une action, details propose une divulgation et dialog demande une gestion du focus adaptée à son mode.',
        '<header><nav aria-label="Principale"><a href="/">Accueil</a></nav></header>\n<main><h1>Questions fréquentes</h1>\n<details><summary>Quel matériel ?</summary><p>Un ordinateur suffit.</p></details>\n</main><footer>Contact</footer>',
        'Compose une page avec lien d’évitement, régions nommées, FAQ native et contrôle des interactions au clavier.',
        'Ajouter des rôles ARIA contradictoires à un élément natif peut supprimer le comportement attendu.',
        documentTopics: [
          'mdn-html-a40fa6164738729bbc81',
          'mdn-html-952ae3bbeb79dd78f732',
          'mdn-html-3329fe0681a34df4895d',
        ],
      ),
      ProfessionalModule(
        'Formulaires et noms accessibles',
        'Un label explicite relie for à un id unique. name définit la clé envoyée, tandis que id sert aux relations dans le document. fieldset et legend regroupent des choix. Un bouton dans form soumet par défaut sauf type explicite.',
        '<form method="post" action="/inscriptions">\n<label for="mail">Adresse e-mail</label>\n<input id="mail" name="email" type="email" autocomplete="email" required>\n<button type="submit">S’inscrire</button>\n</form>',
        'Réalise un formulaire avec choix groupés, aides reliées, données envoyées et boutons dont le type est explicite.',
        'Un placeholder disparaît pendant la saisie et ne remplace pas un label persistant.',
        documentTopics: [
          'mdn-html-df9f98258427b8ba58d7',
          'mdn-html-8de34b3e411b2333c0d4',
        ],
      ),
      ProfessionalModule(
        'Validation et soumission',
        'required, minlength et les types de champ contribuent à la validation native. Les contrôles désactivés ne sont pas soumis ; une case décochée peut être absente. La validation côté serveur reste nécessaire même lorsque le navigateur accepte le formulaire.',
        '<label for="places">Places</label>\n<input id="places" name="places" type="number" min="1" max="8" required aria-describedby="aide">\n<p id="aide">Entre 1 et 8 places.</p>',
        'Observe les données soumises pour champs vides, désactivés et cases décochées ; conçois des messages d’erreur reliés aux champs.',
        'La présence de contraintes HTML ne protège pas le serveur contre une requête construite manuellement.',
        documentTopics: [
          'mdn-html-48cc34ecaacdabfa504c',
          'mdn-html-be476da399dd2cdd2034',
          'mdn-html-d692cc7665e57dc49211',
        ],
      ),
      ProfessionalModule(
        'Tableaux et données structurées',
        'Un tableau de données relie des cellules à leurs en-têtes. caption décrit sa fonction et scope précise les relations simples. time et les données structurées expriment des informations exploitables sans transformer une table en outil de mise en page.',
        '<table>\n<caption>Places restantes</caption>\n<thead><tr><th scope="col">Atelier</th><th scope="col">Places</th></tr></thead>\n<tbody><tr><th scope="row">Web</th><td>4</td></tr></tbody>\n</table>',
        'Présente un planning avec caption, en-têtes, dates machine et une version lisible sur petit écran.',
        'Des cellules visuellement en gras ne créent pas les relations sémantiques d’un véritable en-tête.',
        documentTopics: [
          'mdn-html-8905213b54b3d3e57d2a',
          'mdn-html-c95e6e7fc2dc46855d68',
        ],
      ),
      ProfessionalModule(
        'Chargement, sécurité et amélioration progressive',
        'L’ordre de chargement des ressources affecte l’affichage et les interactions. Une page doit garder son information essentielle avant l’enrichissement JavaScript. Une donnée non fiable doit être encodée dans son contexte ; un attribut ne remplace pas une politique serveur.',
        '<link rel="stylesheet" href="/styles.css">\n<script src="/app.js" defer></script>\n<a href="/programme.pdf" download>Télécharger le programme PDF</a>',
        'Teste le site sans script, avec réseau lent et ressources absentes ; documente les en-têtes serveur requis et les textes de repli.',
        'Injecter du texte externe comme du HTML actif crée un risque d’exécution de contenu non prévu.',
        documentTopics: [
          'mdn-html-37c8dea06bdb2cac3f61',
          'mdn-html-95a333e299aced3bab91',
        ],
      ),
      ProfessionalModule(
        'Audit et livraison du site',
        'Une livraison vérifie structure, navigation, formulaires, alternatives, liens et métadonnées sur les pages réelles. Le validateur détecte une partie des erreurs ; les essais clavier, zoom et lecture assistée examinent des usages complémentaires.',
        '<a href="#contenu">Aller au contenu</a>\n<main id="contenu"><h1>Catalogue des ateliers</h1></main>\n<!-- Essais : clavier, zoom, liens, soumission et validation HTML -->',
        'Livre le site complet avec rapport d’audit, défauts reproduits puis corrigés et procédure de publication reproductible.',
        'Un score d’outil automatique ne démontre pas que chaque tâche utilisateur peut être accomplie.',
        documentTopics: [
          'mdn-html-fa6b982df24d1e3f9930',
          'mdn-html-c3adb2ecc7212c7275b2',
        ],
      ),
    ],
  ),
  'css': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Navigateur récent avec inspecteur des styles et tailles d’écran variables ; '
        'HTML sémantique conservé séparément du CSS. Teste aussi zoom, clavier et préférence de mouvement réduit.',
    reference: 'https://developer.mozilla.org/fr/docs/Web/CSS',
    project: 'Interface responsive d’un catalogue de services',
    requirements: [
      'Créer des jetons de couleur, typographie et espacement puis plusieurs composants cohérents.',
      'Adapter navigation, grille, formulaires et tableau aux tailles de conteneur et aux textes longs.',
      'Prévoir focus visible, contrastes vérifiés, zoom et mouvement réduit.',
      'Mesurer débordements, déplacements de mise en page et coût des effets avant livraison.',
    ],
    modules: [
      ProfessionalModule(
        'Cascade, héritage et sélecteurs',
        'La cascade départage les déclarations selon origine, importance, couches, spécificité puis ordre applicable. L’héritage ne concerne que certaines propriétés. Lire les styles calculés permet de comprendre la valeur réellement utilisée.',
        '@layer base, composants;\n@layer base { p { color: #17202a; } }\n@layer composants { .notice { color: #7d1630; } }',
        'Construis un conflit de règles, prédis la couleur puis explique la décision de la cascade dans l’inspecteur.',
        'Ajouter des identifiants ou important à chaque conflit rend la cascade difficile à maintenir.',
        documentTopics: [
          'mdn-css-3b2cec7610f498855a73',
          'mdn-css-42a154b2930a30badbdc',
          'mdn-css-d7509d1ff98c82065da7',
        ],
      ),
      ProfessionalModule(
        'Boîtes, flux et dimensions',
        'Le modèle de boîte distingue contenu, padding, bordure et marge. border-box inclut padding et bordure dans la dimension déclarée. min-width, contenu intrinsèque et débordement expliquent de nombreuses mises en page cassées.',
        '*, *::before, *::after { box-sizing: border-box; }\n.carte { inline-size: min(100%, 36rem); padding: 1rem; border: 1px solid; }\n.carte__texte { overflow-wrap: anywhere; }',
        'Vérifie une carte avec texte court, URL sans espace, image grande et zoom ; mesure sa largeur réelle.',
        'Une largeur fixe et une hauteur imposée peuvent masquer ou couper le contenu agrandi.',
        documentTopics: [
          'mdn-css-33c03969119d651b87d2',
          'mdn-css-19deacbb8277a68a3335',
        ],
      ),
      ProfessionalModule(
        'Typographie et couleur',
        'Les unités relatives relient la composition à la taille du texte. Une hauteur de ligne sans unité suit les descendants. Les couleurs doivent garder une lisibilité suffisante dans chaque état et ne pas porter seules l’information.',
        ':root { --texte: #17202a; --fond: #ffffff; }\nbody { color: var(--texte); background: var(--fond); font: 1rem/1.6 system-ui; }\nh1 { font-size: clamp(2rem, 1rem + 3vw, 4rem); max-inline-size: 20ch; }',
        'Établis une échelle typographique, vérifie les contrastes et teste un contenu français long à 200 % de zoom.',
        'Une couleur atténuée peut devenir illisible sur un fond translucide ou dans un état désactivé.',
        documentTopics: [
          'mdn-css-06f66f71a58824622d2f',
          'mdn-css-2a4350a7be3ef7d74385',
          'https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html#success-criterion',
        ],
      ),
      ProfessionalModule(
        'Flexbox et distribution',
        'Flexbox distribue un axe principal et un axe secondaire. Les tailles intrinsèques, shrink, grow et basis participent au calcul. min-inline-size: 0 permet souvent à un enfant de rétrécir dans une ligne flexible.',
        '.barre { display: flex; align-items: center; gap: 1rem; flex-wrap: wrap; }\n.barre__titre { flex: 1 1 15rem; min-inline-size: 0; }\n.barre__actions { display: flex; gap: .5rem; }',
        'Réalise une barre d’outils qui supporte une traduction longue et des boutons supplémentaires sans chevauchement.',
        'justify-content agit sur l’axe principal, qui change lorsque flex-direction change.',
        documentTopics: [
          'mdn-css-3a1876881bbc8d99b04b',
          'mdn-css-d65c0be0592ecc626350',
        ],
      ),
      ProfessionalModule(
        'Grid et mise en page',
        'Grid décrit lignes, colonnes et placement. minmax(0, 1fr) autorise un rétrécissement que le minimum automatique peut empêcher. auto-fit et une borne minimale adaptée créent des grilles fluides sans multiplier les points de rupture.',
        '.grille { display: grid; gap: 1rem; grid-template-columns: repeat(auto-fit, minmax(min(100%, 16rem), 1fr)); }\n.fiche { min-inline-size: 0; }',
        'Construis catalogue et page de détail avec grille, alignement et ordre de lecture logique du document.',
        'Réordonner visuellement les éléments ne change pas leur ordre de tabulation ou de lecture.',
        documentTopics: [
          'mdn-css-489bd1050d7270fe7e1a',
          'mdn-css-566099c951ae235ff5ab',
        ],
      ),
      ProfessionalModule(
        'Responsive et conteneurs',
        'Une requête de média dépend de l’environnement ; une requête de conteneur dépend d’un ancêtre déclaré. Les propriétés logiques suivent le sens d’écriture. Le point de rupture doit répondre au contenu qui ne tient plus.',
        '.zone { container-type: inline-size; }\n.fiche { display: grid; gap: 1rem; }\n@container (min-width: 32rem) { .fiche { grid-template-columns: 1fr 2fr; } }',
        'Réutilise la même fiche dans une colonne étroite et une page large ; vérifie aussi un sens d’écriture différent.',
        'Concevoir seulement pour deux modèles de téléphone ignore les largeurs intermédiaires et le zoom.',
        documentTopics: [
          'mdn-css-1c97071b449728b44f44',
          'mdn-css-e597bafea80e92b06c95',
        ],
      ),
      ProfessionalModule(
        'Positionnement et empilement',
        'absolute prend un repère de positionnement ; fixed et sticky ont des règles propres liées aux ancêtres. Un contexte d’empilement isole les z-index de ses descendants. Une valeur élevée ne traverse pas cette frontière.',
        '.entete { position: sticky; inset-block-start: 0; z-index: 10; }\n.carte { position: relative; }\n.badge { position: absolute; inset-block-start: .5rem; inset-inline-end: .5rem; }',
        'Diagnostique un menu masqué par un ancêtre et un sticky inactif ; schématise les repères et contextes.',
        'Un overflow sur un ancêtre peut changer le conteneur de défilement utilisé par sticky.',
        documentTopics: [
          'mdn-css-e58aff02387dda3a457d',
          'mdn-css-07a4c6f9f3e896bf6563',
        ],
      ),
      ProfessionalModule(
        'États interactifs et accessibilité',
        'hover ne remplace pas les états clavier et tactiles. focus-visible rend le focus identifiable sans dépendre de la souris. Les erreurs doivent rester compréhensibles par le texte et les relations HTML, même sans la couleur.',
        '.action { min-block-size: 2.75rem; padding: .6rem 1rem; }\n.action:focus-visible { outline: 3px solid #1746a2; outline-offset: 3px; }\n@media (hover: hover) { .action:hover { background: #e5edff; } }',
        'Style un formulaire dans ses états initial, focus, erreur, attente et réussite puis accomplis la tâche au clavier.',
        'Supprimer outline sans fournir un indicateur équivalent rend la position du clavier invisible.',
        documentTopics: [
          'mdn-css-3f3d2eb15cf07bf5b8da',
          'mdn-css-a0b51e6cb80e93edfe05',
          'mdn-css-a1b5cf4218c77661b29e',
        ],
      ),
      ProfessionalModule(
        'Transitions, effets et performance',
        'Une transition interpole une propriété lorsque sa valeur change. Ici, le bouton garde sa place et change seulement d’opacité quand aria-busy passe de false à true : cet attribut décrit l’attente, il ne désactive pas une action à lui seul. transform et opacity évitent généralement le recalcul de mise en page mais leur coût se mesure. display: none interrompt la présentation : ajouter hidden ne ferait pas apparaître un fondu avec ce simple exemple. Les préférences de mouvement réduit conservent l’état final sans transition.',
        '.action { opacity: 1; transition: opacity 160ms ease-out; }\n.action[aria-busy="true"] { opacity: .65; }\n@media (prefers-reduced-motion: reduce) { .action { transition: none; } }',
        'Mesure une interaction avec les outils de performance, supprime un effet coûteux et vérifie le mode mouvement réduit.',
        'Animer toutes les propriétés ou ajouter will-change partout augmente le coût et complique les interruptions.',
        documentTopics: [
          'mdn-css-aa589eab3de6ad4f8c29',
          'mdn-css-b162e58f066e3becdb5f',
        ],
      ),
      ProfessionalModule(
        'Architecture CSS et livraison',
        'Des jetons stables, des composants aux responsabilités claires et des conventions de nommage réduisent les conflits. Les essais visuels doivent couvrir contenu extrême, impression et thèmes réellement pris en charge.',
        ':root { --espace-1: .5rem; --espace-2: 1rem; --rayon: .75rem; }\n.carte { padding: var(--espace-2); border-radius: var(--rayon); }\n@media print { .navigation { display: none; } }',
        'Livre un petit système de composants documenté avec états, captures de comparaison et défauts corrigés.',
        'Un fichier partagé sans limites de composants transforme une correction locale en régression éloignée.',
        documentTopics: [
          'mdn-css-7f06b0bd26591a5687ae',
          'mdn-css-0fbe739050219c67ac0a',
          'mdn-css-3151ed5cb2f564b3f201',
        ],
      ),
    ],
  ),
  'react': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent HTML, JavaScript, fichiers et terminal avant React ; aucun autre cours terminé n’est requis. '
        'Les ateliers de référence utilisent React et React DOM 18.3.1 ; les API d’une autre version demandent une migration explicite. '
        'Dans src/App.jsx, importe chaque Hook utilisé depuis react et exporte App ; src/main.jsx monte App avec createRoot dans #root. '
        'Les fragments isolent une notion ; le projet assemble réellement imports, données, erreurs et navigation dans un navigateur.',
    reference: 'https://react.dev/learn',
    project: 'Application de réservation et tableau de suivi',
    requirements: [
      'Permettre recherche, sélection, formulaire de réservation et suivi avec états vide, attente et erreur.',
      'Garder un propriétaire clair pour chaque état et des clés stables pour les listes.',
      'Traiter les réponses réseau obsolètes, annulations et droits côté serveur.',
      'Livrer tests d’usage, navigation clavier, mesures de rendu et installation reproductible.',
    ],
    modules: [
      ProfessionalModule(
        'Composants, JSX et composition',
        'Un composant décrit une interface à partir de ses entrées. JSX insère des expressions mais ne constitue pas une chaîne HTML. Des composants purs évitent les effets pendant le rendu ; children permet de composer sans multiplier les options.',
        'function Encadre({ titre, children }) {\n  return <section><h2>{titre}</h2>{children}</section>;\n}\nfunction Accueil() { return <Encadre titre="Ateliers"><p>Bienvenue</p></Encadre>; }',
        'Découpe une page en composants avec responsabilités nommées et propriétés minimales, puis justifie leurs frontières.',
        'Modifier un objet partagé pendant le rendu produit des résultats dépendant du nombre de rendus.',
        documentTopics: [
          'react-learn-5c3556c71e32599b9c45',
          'react-learn-90a05d263fe1c6703d0a',
          'react-learn-9341e9a2a51f7dae34b7',
        ],
      ),
      ProfessionalModule(
        'Props, listes et identité',
        'Les props sont des entrées à lire. Les clés identifient les éléments parmi leurs frères entre deux rendus. Une identité stable conserve le bon état ; une clé aléatoire ou un indice dans une liste réordonnée peut rattacher un état au mauvais élément.',
        'function Liste({ ateliers }) {\n  return <ul>{ateliers.map(a => <li key={a.id}>{a.titre}</li>)}</ul>;\n}',
        'Construis une liste modifiable avec tri, suppression et édition ; démontre que chaque champ garde la bonne identité.',
        'La prop key sert à React et n’est pas automatiquement reçue comme une prop métier par l’enfant.',
        documentTopics: [
          'react-learn-5dc885edd6393b6e25ce',
          'react-learn-60a0b42154bb756e6c81',
        ],
      ),
      ProfessionalModule(
        'État, événements et mises à jour',
        'L’état observé par un gestionnaire est un instantané du rendu. La fonction de mise à jour exprime une transformation de l’état précédent. Copier les structures modifiées préserve les références utiles au raisonnement et aux optimisations.',
        'function Compteur() {\n  const [n, setN] = useState(0);\n  return <button onClick={() => { setN(v => v + 1); setN(v => v + 1); }}>{n}</button>;\n}',
        'Réalise un panier avec quantités, suppression et total dérivé ; explique les mises à jour groupées.',
        'Lire une ancienne valeur capturée pour plusieurs mises à jour peut perdre une opération attendue.',
        documentTopics: [
          'react-learn-770f0f54775459a26d00',
          'react-learn-18210394043b7e85c3cf',
        ],
      ),
      ProfessionalModule(
        'Formulaires et état partagé',
        'Un champ contrôlé reçoit value et onChange cohérents. Remonter l’état au plus proche ancêtre commun évite deux sources divergentes. Les données calculables, comme un total, se dérivent plutôt que de se synchroniser dans un effet.',
        'function Filtre({ valeur, onChanger }) {\n  return <label>Recherche<input value={valeur} onChange={e => onChanger(e.target.value)} /></label>;\n}',
        'Crée un formulaire contrôlé avec validation, retour d’erreur, envoi et réinitialisation explicitement testés.',
        'Passer de undefined à une chaîne change le mode d’un champ et indique souvent une initialisation incohérente.',
        documentTopics: [
          'react-learn-e9f2707283aebcfd8f2e',
          'react-learn-66a5bb57e32a99523242',
        ],
      ),
      ProfessionalModule(
        'Effets, références et nettoyage',
        'Un effet synchronise un composant avec un système extérieur. Ses dépendances représentent les valeurs réactives utilisées. Le nettoyage annule l’ancienne synchronisation. Une référence garde une valeur sans demander de rendu et permet l’accès impératif au DOM.',
        'useEffect(() => {\n  const id = setInterval(() => setSecondes(s => s + 1), 1000);\n  return () => clearInterval(id);\n}, []);',
        'Crée un abonnement et un chronomètre qui se nettoient au démontage ; vérifie les montages répétés en développement.',
        'Un effet utilisé pour recopier un état dérivable ajoute des rendus et des risques de désynchronisation.',
        documentTopics: [
          'react-learn-a2b84d8a9ea3087e31a9',
          'react-learn-b2bc745406ef29a39b05',
        ],
      ),
      ProfessionalModule(
        'Réducteurs, contexte et Hooks',
        'Un reducer transforme un état selon une action explicite et doit rester pur. Le contexte transmet une valeur aux descendants ; ses changements rendent à nouveau les consommateurs concernés. Un Hook personnalisé partage une logique, pas automatiquement un état unique.',
        'function reducer(etat, action) {\n  if (action.type === "ajouter") return [...etat, action.item];\n  if (action.type === "vider") return [];\n  return etat;\n}',
        'Modélise un flux de réservation avec reducer, actions et Hook dédié puis sépare les dépendances de lecture et d’écriture.',
        'Un contexte global contenant toutes les valeurs changeantes multiplie les rendus et cache les responsabilités.',
        documentTopics: [
          'react-learn-001e31b7adbc7e7d8303',
          'react-learn-471b24b020983c79d4ba',
          'react-learn-dbd36454f261147f7bbf',
        ],
      ),
      ProfessionalModule(
        'Données distantes et concurrence',
        'Une requête peut se terminer après une plus récente ou après le démontage. L’effet ci-dessous suppose id fourni par une prop et un état initial {phase:"attente"}. charger est une fonction qui reçoit id et un signal, vérifie response.ok, décode le JSON puis valide sa forme. Chaque exécution possède son booléen actif : le nettoyage retire son autorité de publier, puis annule le transport coopératif. Les deux protections sont utiles car une dépendance peut terminer malgré une annulation. Une réussite avec [] est un état vide, pas une erreur. Le rejet doit lui aussi être traité seulement si cette génération est encore active.',
        'useEffect(() => {\n  let actif = true;\n  const controle = new AbortController();\n  setEtat({ phase: "attente" });\n  charger(id, controle.signal).then(\n    donnees => { if (actif) setEtat({ phase: "succes", donnees }); },\n    erreur => { if (actif) setEtat({ phase: "erreur", message: "Chargement impossible" }); }\n  );\n  return () => { actif = false; controle.abort(); };\n}, [id]);',
        'Teste deux recherches dont les réponses arrivent dans l’ordre inverse puis gère annulation, erreur et nouvelle tentative.',
        'Un effet avec tableau vide ne recharge pas les données lorsque la prop utilisée change.',
        documentTopics: [
          'react-learn-bfd211909bc4a2229d1a',
          'react-learn-e338cb8581007a884d65',
        ],
        sections: [
          LessonSection(
            'Expliquer chaque génération',
            'id provient du parent et change quand la sélection change. Le cleanup de l’effet précédent met son actif à false et demande l’annulation de son transport. Le second chargement est seul autorisé à publier, même si la première promesse se termine plus tard. Dans le projet, injecte une source contrôlable : termine B avant A, puis rejette A. B doit rester affiché. Essaie aussi rejet de B, réussite vide et démontage avant réponse.',
          ),
        ],
        questions: [
          QuizQuestion(
            'La requête A précède B mais se termine après elle. Pourquoi le booléen actif appartient-il à chaque exécution de l’effet ?',
            [
              'Pour empêcher l’ancienne génération de publier après son nettoyage.',
              'Pour transformer toutes les erreurs en listes vides.',
              'Pour partager un indicateur global entre toutes les instances.',
            ],
            0,
            'Chaque exécution possède sa propre durée de vie. Le nettoyage retire à A son autorité de modifier l’état, sans annuler celle de B ni les autres instances.',
          ),
        ],
      ),
      ProfessionalModule(
        'Accessibilité, erreurs et navigation',
        'Les composants doivent conserver les contrôles natifs, les noms accessibles et la continuité du focus. Les frontières d’erreur traitent certaines erreurs de rendu ; les erreurs asynchrones et les refus métier demandent leurs propres états.',
        'function ErreurChamp({ message }) {\n  return message ? <p id="erreur-mail" role="alert">{message}</p> : null;\n}\n// Le champ utilise aria-describedby="erreur-mail" lorsque le message existe.',
        'Accomplis une réservation au clavier puis injecte une erreur réseau et une erreur de rendu en vérifiant les reprises.',
        'Une frontière d’erreur ne capture pas automatiquement toutes les erreurs d’un gestionnaire ou d’une promesse.',
        documentTopics: [
          'react-learn-a86809690aa6113a7dfc',
          'react-learn-3f89a5f4d021db92b141',
        ],
      ),
      ProfessionalModule(
        'Tests et performance mesurée',
        'Un test de composant doit observer une tâche utilisateur et des sorties visibles. Le profiler permet d’identifier le travail coûteux. memo, useMemo et useCallback sont des outils ciblés ; leur présence ne prouve pas une amélioration.',
        'const visibles = ateliers.filter(a => a.titre.includes(recherche));\nreturn <><label>Recherche<input value={recherche} onChange={e => setRecherche(e.target.value)} /></label>\n<Liste ateliers={visibles} /></>;',
        'Écris un test de recherche, un test d’échec et un test de réservation puis mesure avant et après une optimisation.',
        'Vérifier uniquement le nom d’une fonction ou un détail interne rend les tests fragiles face à une refactorisation correcte.',
        documentTopics: [
          'react-learn-ebfa96bac48c6b70a969',
          'react-learn-7136da1cf0c2f0eee8d0',
        ],
      ),
      ProfessionalModule(
        'Architecture et livraison React',
        'Séparer présentation, logique de domaine et accès aux données permet de tester les contrats. Les données exposées au client sont publiques pour son utilisateur. La livraison vérifie compilation, configuration, routes et comportement après rechargement.',
        'export async function chargerAteliers(signal) {\n  const reponse = await fetch("/api/ateliers", { signal });\n  if (!reponse.ok) throw new Error("Chargement impossible");\n  return reponse.json();\n}',
        'Livre l’application avec couche de données testable, validation des réponses, tests d’usage et rapport de performance.',
        'Une variable de configuration intégrée au JavaScript client ne peut pas conserver un secret.',
        documentTopics: [
          'react-learn-07a6e68a1bf1d30d913a',
          'react-learn-c3bfcc0b4a8c730079d4',
          'react-learn-bfd211909bc4a2229d1a',
        ],
      ),
    ],
  ),
  'nextjs': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent HTML, JavaScript, composants React, fichiers et terminal avant App Router. '
        'Conserve dans package.json et le verrou les versions exactes de Next.js, React et React DOM et note node --version. '
        'La documentation locale est une capture App Router : les API récentes de cache et params asynchrones doivent correspondre à la version installée. '
        'Une page .js utilise JSX ; les annotations des extraits .tsx nécessitent le projet TypeScript, expliqué avant leur emploi. Base isolée et navigateur local pour les essais.',
    reference: 'https://nextjs.org/docs/app',
    project: 'Portail de réservation avec espace privé',
    requirements: [
      'Créer routes publiques et privées, pages de détail, navigation et métadonnées.',
      'Valider et autoriser chaque lecture et mutation sur le serveur.',
      'Définir explicitement les politiques de cache, d’invalidation et de traitement des erreurs.',
      'Tester compilation de production, rechargement direct, sessions et déploiement.',
    ],
    modules: [
      ProfessionalModule(
        'Routes et layouts',
        'Les segments de dossiers forment les URL ; page expose une route et layout compose une structure persistante. (groupe) organise le code sans ajouter de segment public ; [id] reçoit un segment variable. Le layout racine fournit html, body et children. Dans les versions récentes décrites par la capture locale, params est une promesse : await params précède la lecture de id. Un segment de route reste une entrée textuelle à valider et une ressource absente reçoit notFound().',
        '// app/ateliers/[id]/page.js\nimport { notFound } from "next/navigation";\nconst ateliers = { web: "Atelier web" };\nexport default async function Page({ params }) {\n  const { id } = await params;\n  if (!Object.hasOwn(ateliers, id)) notFound();\n  return <main><h1>{ateliers[id]}</h1></main>;\n}',
        'Crée liste, détail et espace personnel avec layouts adaptés puis vérifie les URL directes.',
        'Confondre un groupe de routes avec un segment public conduit à documenter une URL inexistante.',
        documentTopics: [
          'nextjs-manual-6c67c10c15143ca4629b',
          'nextjs-manual-6c71270d0a83e8bbae26',
        ],
        sections: [
          LessonSection(
            'Vérifier les deux chemins',
            'Crée ce fichier dans le projet des premiers pas, garde son layout racine et ouvre /ateliers/web directement puis par un lien Next. Le titre attendu est Atelier web. /ateliers/absent doit conduire au repli not-found. params est attendu avant id ; un exemple d’une autre version de Next doit annoncer son contrat. Le tableau local rend cet essai autonome, puis le dépôt du projet remplacera cette source.',
          ),
        ],
        questions: [
          QuizQuestion(
            'app/(public)/ateliers/[id]/page.js reçoit id=web. Quelle adresse ouvre cette page ?',
            ['/public/ateliers/web', '/ateliers/web', '/app/ateliers/[id]'],
            1,
            'Les parenthèses créent un groupe sans segment public. [id] reçoit web ; app et page.js organisent les fichiers sans entrer dans l’URL.',
          ),
        ],
      ),
      ProfessionalModule(
        'Frontières serveur et client',
        'Un composant serveur accède aux ressources serveur. Une frontière client permet état et événements ; les props qui la traversent doivent respecter les possibilités de sérialisation du framework.',
        '"use client";\nexport default function Action() {\n  return <button onClick={() => alert("Choisi")}>Choisir</button>;\n}',
        'Isole un petit contrôle interactif et garde l’accès aux données sensibles sur le serveur.',
        'Transmettre un secret dans une prop client l’expose même si sa lecture initiale a eu lieu sur le serveur.',
        documentTopics: [
          'nextjs-manual-ff1195e6fe70868864ad',
          'nextjs-manual-db23957c2a2fa110800f',
        ],
        questions: [
          QuizQuestion(
            "La page lit les ateliers sur le serveur. Seul le bouton Choisir utilise onClick. Où placer la directive \"use client\" pour limiter le code client à ce contrôle ?",
            [
              "En tête du fichier de la page qui importe le bouton.",
              "En tête du fichier qui exporte le composant Action.",
              "Dans la fonction Action, juste avant le retour du bouton.",
            ],
            1,
            "La directive en tête du module délimite la partie cliente. La page serveur peut ainsi importer Action et lui laisser la gestion du clic.",
          ),
        ],
      ),
      ProfessionalModule(
        'Lecture de données et streaming',
        'La lecture asynchrone peut être placée près du besoin. Une frontière Suspense permet d’afficher une attente locale sans imposer le blocage de toute la page.',
        'import { Suspense } from "react";\nreturn <Suspense fallback={<p>Chargement…</p>}><Disponibilites /></Suspense>;',
        'Sépare des données rapides et lentes puis mesure ce que l’utilisateur voit pendant chaque attente.',
        'Attendre séquentiellement des opérations indépendantes crée une cascade de latences évitable.',
        documentTopics: [
          'nextjs-manual-c5a28e3b9ce91cf0dd94',
          'nextjs-manual-8f15ad42d491fe91f21c',
        ],
        sections: [
          LessonSection(
            'Placer l’attente au bon endroit',
            'Dans app/ateliers/page.js, garde l’import en tête. Place le return dans le composant de page et définis Disponibilites comme composant serveur asynchrone. Fais attendre la lecture dans cet enfant. Affiche le titre de page au-dessus de Suspense. Avec une source locale lente, relève l’ordre du titre, du message d’attente et du résultat. Déplace ensuite le await dans le parent avant son return et compare le moment où la page peut rendre cette zone.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le titre de l’atelier est prêt. Seul Disponibilites, placé dans Suspense avec le texte de repli « Chargement… », attend encore ses données au premier rendu. Que peut déjà voir le visiteur ?",
            [
              "Le titre et « Chargement… » à la place des disponibilités.",
              "« Chargement… » à la place de la page entière, titre compris.",
              "Le titre seul, puis « Chargement… » après la réponse.",
            ],
            0,
            "Suspense affiche son contenu de repli pendant l’attente de ses enfants. Le titre situé en dehors de cette zone peut apparaître immédiatement.",
          ),
        ],
      ),
      ProfessionalModule(
        'Cache et fraîcheur',
        'La mise en cache dépend de la version et des API utilisées. Définis la durée de fraîcheur, les clés, les données propres à un utilisateur et le déclenchement de l’invalidation.',
        'const reponse = await fetch(url, { cache: "no-store" });\nif (!reponse.ok) throw new Error("Lecture impossible");',
        'Compare une lecture publique réutilisable et une lecture privée qui doit rester propre à la session.',
        'Réutiliser une réponse personnelle entre utilisateurs est une fuite de données, même si le cache accélère la page.',
        documentTopics: [
          'nextjs-manual-286ab13aa9d251b63f5a',
          'nextjs-manual-90965b3e0fa62a8fb46f',
        ],
        sections: [
          LessonSection(
            'Distinguer une nouvelle requête et une nouvelle lecture',
            'Dans un composant serveur, appelle une URL absolue de ton service local qui renvoie un numéro de version. Compare no-store et force-cache sur deux requêtes distinctes après modification de la donnée publique. Relève le numéro affiché et les appels reçus à la source. Utilise une URL différente pour chaque série. Vérifie aussi avec npm run build puis npm run start, car le rechargement de développement peut conserver des résultats. Garde la lecture privée hors du cache partagé.',
          ),
        ],
        questions: [
          QuizQuestion(
            "En production, deux requêtes successives exécutent chacune fetch(url, { cache: \"no-store\" }) sur le serveur. Comment Next.js traite-t-il la seconde lecture ?",
            [
              "Il réutilise la première réponse si l’URL est identique.",
              "Il sert la première réponse et l’actualise en arrière-plan.",
              "Il interroge à nouveau la source pour obtenir la réponse.",
            ],
            2,
            "Avec no-store, cet appel consulte la source à chaque requête au lieu de réutiliser une réponse du cache de données de Next.js.",
          ),
        ],
      ),
      ProfessionalModule(
        'Mutations et validation',
        'Une action serveur ou un Route Handler constitue une frontière d’entrée. Elle doit valider les données, vérifier la session et l’autorisation sur la ressource, puis traiter les erreurs de façon explicite.',
        '"use server";\nexport async function reserver(formData) {\n  const id = String(formData.get("atelierId") ?? "");\n  // Valider id, session, droits et disponibilité avant la transaction.\n}',
        'Implémente une réservation transactionnelle avec quantité invalide, refus de droits et conflit de disponibilité.',
        'Une fonction exécutée sur le serveur ne devient pas autorisée pour tous les appelants.',
        documentTopics: ['nextjs-manual-8bf628cf31012f373591'],
        sections: [
          LessonSection(
            'Une véritable frontière réseau',
            'Une Server Function est atteignable par POST direct. Récupère donc l’identité depuis la session serveur, valide les champs, charge uniquement les objets autorisés et applique la transaction avant d’invalider le cache concerné. Un userId reçu dans formData n’est pas l’identité de l’appelant. Les erreurs de saisie, de droits et de conflit doivent donner trois parcours testables.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Le bouton Réserver est masqué à un autre utilisateur. Que doit encore faire reserver ?',
            [
              'Accepter toute demande grâce à use server.',
              'Vérifier la session et les droits sur l’atelier à chaque appel.',
              'Lire userId dans le formulaire comme preuve d’identité.',
            ],
            1,
            'Le bouton est une présentation. La fonction reçoit une requête et décide elle-même si la session peut agir sur cette ressource.',
          ),
        ],
      ),
      ProfessionalModule(
        'Route Handlers et HTTP',
        'Un handler traduit les règles applicatives en méthodes, statuts et corps HTTP. Les erreurs publiques ne doivent pas inclure les détails sensibles des dépendances.',
        'export async function GET() {\n  return Response.json({ disponible: true }, { status: 200 });\n}',
        'Conçois un endpoint de disponibilité avec contrat, validation des paramètres et tests de statuts.',
        'Répondre 200 pour chaque échec empêche clients et observabilité de distinguer succès et erreur.',
        documentTopics: [
          'nextjs-manual-1c1db7fc5c775e1f9d92',
          'nextjs-manual-8f089c15e62eb320c748',
        ],
        sections: [
          LessonSection(
            'Définir la ressource avant la vérification',
            'Enregistre le gestionnaire GET dans app/api/disponibilite/route.js. Sur le serveur local, ouvre /api/disponibilite et relève dans Réseau le statut 200 et la valeur booléenne de disponible. Pour ta variante, définis le paramètre de séance et compare un identifiant valide, un paramètre mal formé et une séance absente. Distingue aussi une séance connue mais complète, qui reste consultable avec disponible égal à false.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un Route Handler GET renvoie Response.json({ disponible: true }, { status: 200 }). Quel résultat obtient le client après lecture du corps JSON ?",
            [
              "Un statut 200 et un objet contenant disponible et status.",
              "Un statut 200 et le booléen true comme unique valeur du corps.",
              "Un statut 200 et un objet dont la propriété disponible vaut true.",
            ],
            2,
            "Response.json sérialise le premier argument dans le corps. Le second règle le statut HTTP, qui reste distinct des données JSON.",
          ),
        ],
      ),
      ProfessionalModule(
        'Sessions et accès',
        'La session identifie l’appelant ; l’autorisation décide ce qu’il peut faire sur chaque objet. Les cookies sensibles demandent une configuration adaptée et la protection des mutations contre les requêtes indésirables.',
        'const session = await lireSession();\nif (!session) redirect("/connexion");\nconst reservation = await lireReservationAutorisee(session.userId, id);',
        'Teste accès anonyme, propriétaire et autre utilisateur sur une même réservation.',
        'Masquer un lien dans l’interface ne protège pas la route ni la mutation correspondante.',
        documentTopics: [
          'nextjs-manual-bd9532554d05a4783dd7',
          'nextjs-manual-2363ed02a1a0acea506a',
        ],
        questions: [
          QuizQuestion(
            "La page exécute if (!session) redirect(\"/connexion\") avant d’appeler lireReservationAutorisee(session.userId, id). Que se passe-t-il si lireSession() renvoie null ?",
            [
              "Le rendu s’interrompt pour rediriger vers /connexion avant la lecture.",
              "La lecture reçoit un identifiant vide avant la redirection.",
              "La page poursuit le rendu et affiche le formulaire sous la réservation.",
            ],
            0,
            "La condition est vraie quand la session est absente. redirect interrompt le rendu du segment et l’appel suivant ne s’exécute pas.",
          ),
        ],
      ),
      ProfessionalModule(
        'Erreurs et métadonnées',
        'Les états loading, error et not-found répondent à des situations différentes. Les métadonnées décrivent la page ; les images et polices optimisées demandent des dimensions et politiques de chargement cohérentes.',
        'export const metadata = { title: "Ateliers — Réserver" };\n// app/ateliers/not-found.tsx décrit une ressource absente.',
        'Rends chaque route compréhensible pendant attente, absence et échec ; vérifie titres et aperçus de partage.',
        'Afficher une page vide pour une ressource absente cache le problème et dégrade la navigation.',
        documentTopics: [
          'nextjs-manual-7e1425d1047e0a5ea66d',
          'nextjs-manual-5f435e6ad7d6197d2f4f',
          'nextjs-manual-66ae1e5d06b4c8fb4bf0',
        ],
        questions: [
          QuizQuestion(
            "La recherche d’un atelier est terminée et aucun atelier ne correspond. La page appelle notFound(). Quel fichier du segment ateliers définit le message d’absence ?",
            [
              "app/ateliers/loading.tsx",
              "app/ateliers/not-found.tsx",
              "app/ateliers/error.tsx",
            ],
            1,
            "notFound() déclenche l’affichage de l’interface not-found du segment. loading couvre l’attente et error les erreurs de rendu inattendues.",
          ),
          QuizQuestion(
            "Une page exporte const metadata = { title: \"Ateliers — Réserver\" }. Sans modèle de titre dans le layout parent, où retrouver ce texte dans le document ?",
            [
              "Dans le premier h1 de la page.",
              "Dans la description de la page.",
              "Dans l’élément title de l’en-tête HTML.",
            ],
            2,
            "Le champ metadata.title définit le titre du document utilisé notamment dans l’onglet. Le composant de page doit rendre lui-même son titre visible.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests du comportement complet',
        'Les tests doivent couvrir frontières serveur/client, sessions, invalidation et navigation après mutation. Le développement et la production peuvent présenter des différences de cache et de rendu.',
        'await page.goto("/ateliers");\nawait page.getByRole("link", { name: "Atelier web" }).click();\nawait expect(page.getByRole("heading", { level: 1 })).toContainText("Atelier web");',
        'Automatise réservation, conflit et accès refusé dans une base de test isolée.',
        'Un test qui réutilise une session ou des données d’un autre test peut passer par accident.',
        documentTopics: [
          'nextjs-manual-47713608c707c1701992',
          'nextjs-manual-0cd1daacedca60199684',
        ],
        sections: [
          LessonSection(
            'Préparer le scénario Playwright',
            'L’extrait appartient à un test asynchrone de Playwright Test qui reçoit page et importe test et expect depuis @playwright/test. Configure baseURL avec l’origine du serveur local pour que /ateliers soit résolu. Démarre le serveur, puis lance npx playwright test dans le projet équipé. Le clic ne vérifie que le détail. Pour la réservation, remets une place en base avant chaque scénario et vérifie aussi après rechargement le nombre de réservations enregistré.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Après le clic sur « Atelier web », le h1 affiche « Détail » et le h2 « Atelier web ». Que donne l’assertion toContainText(\"Atelier web\") sur getByRole(\"heading\", { level: 1 }) ?",
            [
              "Elle échoue, car le h1 contient seulement « Détail ».",
              "Elle réussit, car le h2 contient le texte recherché.",
              "Elle réussit, car le lien activé portait déjà ce texte.",
            ],
            0,
            "Le sélecteur cible le titre de niveau 1 après la navigation. L’assertion vérifie le texte de ce titre précis.",
          ),
        ],
      ),
      ProfessionalModule(
        'Production et exploitation',
        'Une livraison fixe versions, variables, migrations et processus de démarrage. Les logs et mesures doivent rendre les erreurs diagnostiquables sans exposer les secrets.',
        'npm ci\nnpm run build\nnpm run start',
        'Déploie dans un environnement propre, vérifie un retour arrière et documente cache, sessions et migrations.',
        'Un serveur de développement fonctionnel ne prouve pas que la compilation de production réussit.',
        documentTopics: [
          'nextjs-manual-b36d3c6508093692b3ae',
          'https://docs.npmjs.com/cli/v11/commands/npm-ci/#description',
        ],
        questions: [
          QuizQuestion(
            "Sur une installation propre, npm ci vient de réussir. Les scripts build et start lancent respectivement next build et next start. Quelle séquence permet d’essayer la version de production ?",
            [
              "npm run start, puis npm run build",
              "npm run build, puis npm run start",
              "npm run build, puis npm run dev",
            ],
            1,
            "next build prépare la version de production que next start doit charger. Le serveur de développement suit un autre mode d’exécution.",
          ),
        ],
      ),
    ],
  ),
  'php': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas expliquent fichiers, terminal, HTML et PHP avant HTTP. '
        'PHP 8.5 pour la référence locale, Composer 2 et PDO avec le pilote de la base choisie ; fixe les correctifs dans le dossier de livraison. '
        'Exécute un programme autonome avec php fichier.php et vérifie php -m avant PDO ; le serveur intégré écoute uniquement 127.0.0.1 pendant les essais. '
        'Active les erreurs en développement ; journalise-les sans les exposer en production.',
    reference: 'https://www.php.net/manual/fr/',
    project: 'Gestionnaire de commandes PHP',
    requirements: [
      'Valider formulaires et règles métier avec types et erreurs explicites.',
      'Utiliser PDO paramétré et transactions pour les écritures cohérentes.',
      'Protéger sessions, autorisations, sorties HTML et mutations.',
      'Fournir tests, dépendances verrouillées, migrations et guide d’installation.',
    ],
    modules: [
      ProfessionalModule(
        'Valeurs, types et opérateurs',
        'Les paramètres et retours typés annoncent un contrat. declare(strict_types=1) agit fichier par fichier : pour les arguments scalaires, c’est le fichier appelant qui décide du refus des conversions implicites, pas seulement celui qui définit la fonction. Un int peut encore satisfaire un paramètre float. Ce mode ne vérifie ni qu’une quantité est positive ni la forme d’un tableau reçu. Le point concatène ; === compare valeur et type. Teste total(2.5, 2), puis total(2.5, "2") depuis ce fichier strict et depuis un appelant non strict pour observer la différence.',
        '<?php\ndeclare(strict_types=1);\nfunction total(float \$prix, int \$quantite): float { return \$prix * \$quantite; }',
        'Implémente un calcul de facture en précisant les unités, conversions et domaines acceptés.',
        'Une comparaison faible peut confondre des valeurs textuelles et numériques de façon inattendue.',
        documentTopics: ['php-manual-30e647540d612cd1b97a'],
        sections: [
          LessonSection(
            'Essai de deux appelants',
            'Enregistre la définition dans calcul.php. Dans strict.php, écris declare(strict_types=1), charge calcul.php avec require et appelle total(2.5, "2") dans try/catch(TypeError) : le type de quantité doit être refusé. Dans souple.php, sans declare, le même appel peut convertir "2" en 2 et donner 5. Le fichier qui appelle choisit ce comportement pour les paramètres scalaires.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Une fonction définie dans un fichier strict reçoit "2" pour un paramètre int depuis un fichier non strict. Quel principe appliquer ?',
            [
              'Le fichier appelant décide ici de la conversion scalaire.',
              'Le nom de la fonction impose toujours le mode strict.',
              'strict_types vérifie aussi que la quantité est positive.',
            ],
            0,
            'Le mode strict des arguments scalaires dépend de l’appelant. Une quantité positive est une règle du domaine qui exige un contrôle distinct.',
          ),
        ],
      ),
      ProfessionalModule(
        'Tableaux et transformations',
        'Un array est une structure ordonnée de clés et valeurs. foreach parcourt ses entrées ; array_filter conserve celles dont le callback renvoie vrai, avec leurs clés originales. Ici, le filtre retient la clé 1 : array_values reconstruit ensuite une liste indexée 0 pour que JSON produise [...] plutôt qu’un objet {"1":...}. Les flèches fn définissent une fonction courte et => sépare son paramètre de son résultat. Une clé absente se traite avec array_key_exists ou ?? selon que null compte comme présent.',
        '<?php\n\$profils = [["nom" => "Lin", "actif" => false], ["nom" => "Ada", "actif" => true]];\n\$actifs = array_values(array_filter(\$profils, fn(\$p) => \$p["actif"]));\necho json_encode(\$actifs, JSON_THROW_ON_ERROR);',
        'Transforme une liste de commandes en totaux par catégorie sans perdre les clés utiles.',
        'array_filter conserve les clés, ce qui peut changer la forme JSON attendue pour une liste.',
        documentTopics: [
          'php-manual-6ebb4511c4f76063a8f4',
          'php-manual-fc546d1bc72dc1bcf42f',
          'php-manual-1c87e2cb412712aab1bd',
        ],
        sections: [
          LessonSection(
            'Choisir les clés du résultat',
            'Lance php profils.php après avoir enregistré l’exemple. Compare la forme du JSON avec puis sans array_values. Dans une copie, désactive tous les profils et vérifie que la liste vide reste []. Pour la variante, additionne en centimes deux montants de 120 et 80 dans une catégorie et 50 dans une autre. Les totaux 200 et 50 doivent rester associés au bon nom. Indique comment tu traites une commande sans catégorie.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans \$profils, Lin occupe la clé 0 et Ada la clé 1. Seule Ada est active. Quelles clés obtient-on après array_filter sur les profils actifs, puis après array_values sur le résultat ?",
            [
              "La clé 0 après le filtre, puis la clé 0.",
              "La clé 1 après le filtre, puis la clé 0.",
              "La clé 1 après le filtre, puis la clé 1.",
            ],
            1,
            "array_filter préserve la clé 1 d’Ada. array_values réindexe les valeurs à partir de 0 pour que json_encode produise une liste JSON.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et contrats',
        'Une fonction sépare calcul et effets ; ses paramètres et son retour documentent le contrat. Pour cette remise, centimes est un entier non négatif et taux un entier de 0 à 100. Le résultat tronque les fractions de centime vers zéro ; pour ces montants positifs cela arrondit vers le bas. Décomposer le montant en quotient et reste avant multiplication évite le débordement que centimes * 100 pourrait produire. % donne le reste entier et intdiv le quotient. Teste 101 centimes à 50 %, zéro, 100 %, un montant négatif et PHP_INT_MAX. Un choix commercial d’arrondi différent demande un autre contrat explicite.',
        '<?php\ndeclare(strict_types=1);\nfunction remise(int \$centimes, int \$taux): int {\n  if (\$centimes < 0 || \$taux < 0 || \$taux > 100) {\n    throw new InvalidArgumentException("Montant ou taux invalide");\n  }\n  \$facteur = 100 - \$taux;\n  return intdiv(\$centimes, 100) * \$facteur\n      + intdiv((\$centimes % 100) * \$facteur, 100);\n}\necho remise(101, 50), PHP_EOL;',
        'Écris des fonctions de prix en centimes avec tests de bornes et politique d’arrondi.',
        'Les flottants ne représentent pas exactement toutes les fractions décimales monétaires.',
        documentTopics: [
          'php-manual-774e0ddb818d58219462',
          'php-manual-30e647540d612cd1b97a',
        ],
        sections: [
          LessonSection(
            'Lire le calcul sans débordement',
            'Écris centimes = 100q + r avec q = intdiv(centimes, 100) et r = centimes % 100. Le montant remisé vaut q * facteur + intdiv(r * facteur, 100). r est inférieur à 100 et facteur entre 0 et 100 ; leur produit reste borné. Le résultat ne dépasse pas le montant initial. Pour 101 à 50 %, on obtient 50 centimes ; ce contrat arrondit vers le bas et ne promet pas un arrondi au plus proche.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel est le résultat de remise(101, 50) selon ce contrat ?',
            [
              '50,5 centimes conservés dans un entier.',
              '51 centimes grâce à un arrondi implicite.',
              '50 centimes, car la fraction est tronquée.',
            ],
            2,
            'Le contrat renvoie un entier de centimes. intdiv tronque la fraction ; la mise en forme de la valeur ne choisit pas la politique d’arrondi.',
          ),
          QuizQuestion(
            'Pourquoi décomposer le montant avant la multiplication ?',
            [
              'Pour éviter un produit intermédiaire trop grand.',
              'Pour accepter les montants négatifs.',
              'Pour rendre les entiers indépendants de PHP_INT_MAX.',
            ],
            0,
            'Même un résultat final représentable peut être précédé d’un produit qui déborde. Quotient et reste évitent ce produit ; les domaines sont toujours contrôlés.',
          ),
        ],
      ),
      ProfessionalModule(
        'Objets, interfaces et modules',
        'Une interface définit un comportement et permet de remplacer une dépendance. Les espaces de noms et l’autoload Composer organisent les classes sans inclure manuellement chaque fichier.',
        'interface Horloge { public function maintenant(): DateTimeImmutable; }\nfinal class Service { public function __construct(private Horloge \$horloge) {} }',
        'Injecte une horloge et un dépôt pour tester un service de commande sans base réelle.',
        'Une classe qui crée toutes ses dépendances masque les effets et complique les essais isolés.',
        documentTopics: [
          'php-manual-771ae9e477d8af1d7529',
          'php-manual-6f84648748e37f19611f',
          'https://getcomposer.org/doc/01-basic-usage.md#autoloading',
        ],
        sections: [
          LessonSection(
            'Assembler deux dépendances de test',
            'Place le fragment après la balise PHP dans un fichier sans espace de noms. Le constructeur reçoit une horloge mais aucune méthode ne la consulte encore. Implémente Horloge avec une date fixe, ajoute un dépôt en mémoire et écris une méthode qui lui confie la date de la commande. Vérifie la date enregistrée et l’absence d’écriture en cas de refus. Une fois les classes séparées, charge le fichier vendor/autoload.php généré par Composer après configuration de leur chargement.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le constructeur de Service attend une Horloge dont la méthode maintenant() renvoie un DateTimeImmutable. Quel objet injecter pour tester une commande à une date fixe ?",
            [
              "Une instance qui implémente Horloge et renvoie la date fixe sous forme de DateTimeImmutable.",
              "Un objet DateTimeImmutable initialisé à la date fixe et transmis directement au constructeur.",
              "Un objet dont la classe possède maintenant() mais n’implémente pas Horloge.",
            ],
            0,
            "Le type Horloge impose le contrat de l’interface. Une implémentation de test peut renvoyer la même date à chaque appel, indépendamment de l’heure réelle.",
          ),
        ],
      ),
      ProfessionalModule(
        'HTTP et formulaires',
        'Les superglobales portent des données externes. La méthode, le type de contenu et la forme des champs doivent être vérifiés avant les règles métier.',
        '\$quantite = filter_input(INPUT_POST, "quantite", FILTER_VALIDATE_INT);\nif (\$quantite === false || \$quantite === null || \$quantite < 1) {\n  http_response_code(422);\n}',
        'Construis un traitement de formulaire avec redirection après succès et erreurs de champ.',
        'Un champ absent, zéro et une conversion invalide ne représentent pas le même cas.',
        documentTopics: [
          'php-manual-265cbde5290b64c1fd17',
          'php-manual-1d035eb82bf91eee6a67',
          'php-manual-ffd7f17df53c163ea083',
        ],
        sections: [
          LessonSection(
            'Observer un véritable envoi de formulaire',
            'Enregistre un formulaire HTML avec method="post" et un champ nommé quantite. Fais pointer son action vers le fichier PHP qui contient le fragment après la balise ouvrante. Depuis ce dossier, lance php -S 127.0.0.1:8000 puis ouvre le formulaire par cette adresse. Dans Réseau, compare 2, 0, un texte et l’absence du champ. Pour les trois refus, vérifie le statut 422 et affiche la cause avant de terminer le traitement. Pour le succès, renvoie une redirection 303 avec Location avant toute sortie et contrôle la requête GET suivante.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un formulaire envoie quantite avec la chaîne « 0 ». Le code utilise filter_input(INPUT_POST, 'quantite', FILTER_VALIDATE_INT), puis exige une valeur d’au moins 1. Quel est le résultat ?",
            [
              "Le filtre renvoie false, car zéro est un entier invalide.",
              "Le filtre renvoie null, car zéro équivaut à un champ absent.",
              "Le filtre renvoie l’entier 0, puis la borne minimale entraîne le statut 422.",
            ],
            2,
            "La chaîne « 0 » représente un entier valide. La comparaison \$quantite < 1 déclenche ensuite le refus prévu par la règle métier.",
          ),
          QuizQuestion(
            "Que renvoie filter_input(INPUT_POST, 'quantite', FILTER_VALIDATE_INT) si le champ quantite est absent, puis si un second envoi contient « deux » ?",
            [
              "null pour le champ absent, puis false pour « deux ».",
              "false pour le champ absent, puis null pour « deux ».",
              "0 pour le champ absent, puis false pour « deux ».",
            ],
            0,
            "Par défaut, filter_input renvoie null pour un champ absent et false quand le filtre échoue. Les comparaisons strictes distinguent ces résultats de l’entier 0.",
          ),
        ],
      ),
      ProfessionalModule(
        'PDO, schéma et transactions',
        'Les paramètres SQL séparent données et syntaxe. Une transaction regroupe les écritures cohérentes et doit traiter échec et concurrence selon le contrat du moteur.',
        '\$stmt = \$pdo->prepare("SELECT id FROM commandes WHERE proprietaire_id = :id");\n\$stmt->execute(["id" => \$utilisateurId]);\n\$commandes = \$stmt->fetchAll(PDO::FETCH_ASSOC);',
        'Enregistre commande et lignes dans une transaction puis teste un échec intermédiaire. Prolongement à aborder ensuite, après les modules HTTP, PDO, sessions et sécurité web, tests et exploitation : la leçon « Commander avec une identité de session et une clé de rejeu » reprend les préalables locaux avant le projet php-orders. La clé de rejeu et les contrôles de session, de propriétaire et de CSRF doivent être expliqués avant cet assemblage. Extrais le ZIP cours-20261209-web-backend.zip dans un dossier neuf, lis LIRE-MOI.md puis evidence/course-finish-20261209/acceleration/web-backend/projects/php-orders/README.md. Dans ce dossier de projet, avec Python 3 et PHP 8 muni de PDO/pdo_sqlite, lance python -B verify_prepared.py --php "CHEMIN_DU_PHP". Construis ton contrat avant de comparer à la référence. Relève attendu et obtenu pour une commande normale, les quantités 1 et 8 avec stock adapté, zéro et stock insuffisant, le rejeu sans second débit, la même clé avec une quantité différente, une lecture par un tiers et un CSRF absent ou invalide. Injecte une panne après débit : stock initial et aucune nouvelle commande après rollback. Pour deux processus sur la dernière place, exige une seule nouvelle commande et un stock final nul ; un conflit ou un verrou refusé doit rester visible. Conserve le reçu, les commandes, versions et états avant/après. Le banc SQLite et HTTP local ne démontre ni les garanties des autres moteurs ni celles de la production ; garde aussi la transaction commande/lignes de cet atelier.',
        'Concaténer une entrée dans une requête contourne la protection des paramètres.',
        documentTopics: [
          'php-manual-4294e01f482574e112ae',
          'php-manual-00e870061f52f894a867',
        ],
        sections: [
          LessonSection(
            'Établir la connexion puis le schéma',
            'PDO est une classe d’accès aux bases et son DSN décrit le pilote et la destination. Pour un essai local, new PDO("sqlite:commandes.sqlite") nécessite pdo_sqlite dans php -m. Crée avant la requête une table commandes avec id comme clé primaire et proprietaire_id comme référence de propriétaire. Active PDO::ATTR_ERRMODE à PDO::ERRMODE_EXCEPTION. beginTransaction ouvre une transaction ; commit la valide et rollBack l’annule. Les paramètres remplacent des valeurs, pas des noms de table ni des mots SQL : choisis ces derniers dans une liste autorisée.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Le client choisit une colonne de tri. Peut-on passer son nom à ORDER BY :colonne ?',
            [
              'Oui, un paramètre remplace tout fragment de SQL.',
              'Non : sélectionner un nom connu côté serveur, puis paramétrer les seules valeurs.',
              'Oui, si le nom a d’abord été échappé pour HTML.',
            ],
            1,
            'Les marqueurs représentent des valeurs complètes. La structure SQL et les identifiants demandent une construction limitée à des choix connus, indépendamment de l’encodage HTML.',
          ),
        ],
      ),
      ProfessionalModule(
        'Sessions et sécurité web',
        'Une session ne dispense pas des contrôles d’accès par ressource. L’encodage HTML protège le contexte de sortie ; CSRF et injection SQL demandent des protections distinctes.',
        'echo htmlspecialchars(\$nom, ENT_QUOTES | ENT_SUBSTITUTE, "UTF-8");\n// Vérifier aussi session, droits et jeton CSRF avant une mutation.',
        'Protège consultation et modification d’une commande avec essais de propriétaire, autre utilisateur et session absente.',
        'Échapper pour HTML ne rend pas une donnée sûre pour SQL ou pour du JavaScript actif.',
        documentTopics: ['php-manual-eeed3471dcdb84fd3512'],
        sections: [
          LessonSection(
            'Créer puis contrôler la session',
            'Avant toute sortie, configure session.use_strict_mode, les cookies HttpOnly et SameSite puis appelle session_start(). En HTTPS de production, active aussi Secure. L’authentification valide un mot de passe avec password_verify et renouvelle l’identifiant après connexion. Le propriétaire provient de la session ; chaque lecture SQL est filtrée par ce propriétaire. Une mutation vérifie méthode, jeton CSRF indépendant et droits avant l’écriture. SameSite réduit certains envois intersites mais ne remplace pas le jeton ni les droits.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le nom de l’atelier est « Arts & Métiers ». Quelle chaîne produit htmlspecialchars(\$nom, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') avant l’affichage dans le navigateur ?",
            ["Arts %26 Métiers", "Arts & Métiers", "Arts &amp; Métiers"],
            2,
            "htmlspecialchars remplace le caractère & par l’entité HTML &amp;. À l’affichage, le navigateur restitue le caractère & dans le nom.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fichiers, JSON et exceptions',
        'Un JSON valide peut être un objet, une liste ou une valeur simple. Ici, le contrat exige un objet avec quantite, un entier strictement positif ; les champs supplémentaires sont autorisés mais ne sont pas utilisés. Avec false comme deuxième argument, json_decode conserve les objets sous forme de stdClass et les listes sous forme de tableaux. instanceof vérifie cette classe et -> lit une propriété. property_exists vérifie sa présence, même si sa valeur est null ; is_int refuse chaînes, décimaux et booléens. Les tests séparés par || s’arrêtent au premier échec, avant de lire un champ absent. JSON_THROW_ON_ERROR produit une JsonException pour une erreur de décodage ; InvalidArgumentException signale un schéma refusé. Ce programme PHP 8 autonome valide un texte fourni, sans lire ni écrire de fichier : la sauvegarde reste une étape distincte, après validation.',
        r'''<?php
// Contrats du manuel PHP ; exemple pédagogique propre au cours :
// https://www.php.net/manual/fr/function.json-decode.php
// https://www.php.net/manual/fr/class.stdclass.php
// https://www.php.net/manual/fr/function.property-exists.php
// https://www.php.net/manual/fr/function.is-int.php
function decoderCommande(string $texte): stdClass {
    $donnees = json_decode($texte, false, 512, JSON_THROW_ON_ERROR);
    if (!($donnees instanceof stdClass)) {
        throw new InvalidArgumentException("Objet JSON attendu");
    }
    if (!property_exists($donnees, "quantite")
        || !is_int($donnees->quantite)
        || $donnees->quantite < 1) {
        throw new InvalidArgumentException("quantite : entier strictement positif attendu");
    }
    return $donnees;
}

$texte = '{"quantite":2}';
try {
    $commande = decoderCommande($texte);
    echo "Quantite acceptee : ", $commande->quantite, PHP_EOL;
} catch (JsonException $erreur) {
    echo "JSON mal forme : aucune sauvegarde effectuee", PHP_EOL;
} catch (InvalidArgumentException $erreur) {
    echo "Contenu refuse : ", $erreur->getMessage(), PHP_EOL;
}''',
        'Enregistre le programme entier dans importer.php et lance php importer.php : il affiche Quantite acceptee : 2. Remplace seulement le texte JSON : [{"quantite":2}], [1,2] et [] doivent donner Objet JSON attendu ; {} doit refuser le champ absent ; {"quantite":"2"}, {"quantite":2.0}, {"quantite":true}, {"quantite":null}, {"quantite":0} et {"quantite":-1} doivent refuser le champ. Une accolade manquante doit déclencher le message JSON mal forme. Vérifie aussi {"quantite":1} et un objet avec un champ supplémentaire. Relève chaque résultat attendu et obtenu, puis construis l’import de commandes avec un rapport d’erreurs et une sauvegarde préservée en cas d’échec ; cette dernière demande ses propres essais de fichiers.',
        'Avec true, json_decode transforme aussi les objets en tableaux : is_array ne distingue plus une liste d’un objet, notamment [] et {}. Un objet vide respecte la forme objet, mais pas ce schéma qui exige quantite. Ne remplace pas un refus par une liste vide ni par une sauvegarde silencieuse.',
        documentTopics: ['php-manual-9ae057f9ec8affc1d6fd'],
        sections: [
          LessonSection(
            'Préparer la sauvegarde séparément',
            'Pour l’import de fichier, borne la lecture avant décodage puis prépare entièrement le contenu validé. Écris dans un temporaire du même dossier, vérifie chaque écriture et le flush, ferme puis publie par renommage. Les écrivains concurrents doivent partager le même protocole de verrou. Le projet de référence conserve avant/après les octets de la sauvegarde pour chaque refus. Un essai de JSON seul ne prouve ni l’écriture ni la durabilité après coupure électrique.',
          ),
        ],
        questions: [
          QuizQuestion(
            'json_decode retourne un stdClass dont quantite vaut null. Que fait le programme ?',
            [
              'Il accepte parce que property_exists vaut true.',
              'Il refuse : la propriété existe, mais null n’est pas un entier.',
              'Il transforme null en zéro puis en une place.',
            ],
            1,
            'La présence et le type sont deux contrôles distincts. property_exists reconnaît la propriété à null ; is_int la refuse avant le test numérique.',
          ),
          QuizQuestion(
            'Les dix-huit cas de décodage réussissent. Quelle preuve manque encore pour l’import de fichier ?',
            [
              'Vérifier la préservation des octets de sauvegarde après un refus ou une erreur d’écriture.',
              'Ajouter davantage de variantes du même titre de leçon.',
              'Déduire que toutes les écritures sont atomiques du seul nombre de tests.',
            ],
            0,
            'Le décodeur ne touche aucun fichier. L’écriture, la publication et les refus d’accès ont leurs propres effets et doivent être éprouvés séparément.',
          ),
        ],
      ),
      ProfessionalModule(
        'Tests, qualité et dépendances',
        'Les tests unitaires examinent les règles ; les tests d’intégration examinent contrats SQL et HTTP. Le verrou Composer fixe la résolution des dépendances pour une installation reproductible.',
        'composer install\ncomposer validate\nvendor/bin/phpunit',
        'Teste une règle pure, un dépôt sur base isolée et un parcours HTTP avec entrées invalides.',
        'Un test qui touche les données de production peut détruire des informations réelles.',
        documentTopics: [
          'https://getcomposer.org/doc/03-cli.md#install--i',
          'https://getcomposer.org/doc/03-cli.md#validate',
          'https://docs.phpunit.de/en/12.5/installation.html#installing-phpunit-with-composer',
          'https://docs.phpunit.de/en/12.5/writing-tests-for-phpunit.html#data-providers',
        ],
        sections: [
          LessonSection(
            'Préparer le lanceur de tests',
            'Les trois commandes supposent un projet Composer équipé. Dans un projet neuf sous PHP 8.5, ajoute PHPUnit avec composer require --dev phpunit/phpunit:^12.5 et conserve le verrou. Depuis le dossier contenant composer.json, vérifie composer validate puis la version avec php vendor/bin/phpunit --version. Lance php vendor/bin/phpunit tests pour le dossier de tests préparé. Compare les cas 101 à 50 %, zéro et un taux de 101 %. Attends respectivement 50 centimes, zéro et le refus du taux. Le test du dépôt utilise une base distincte.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Une nouvelle copie du projet contient un composer.lock à jour. Quelle commande installe dans vendor les versions de dépendances enregistrées dans ce fichier ?",
            ["composer validate", "composer install", "composer update"],
            1,
            "composer install utilise les versions verrouillées. validate vérifie les fichiers du projet et update résout à nouveau les versions compatibles.",
          ),
        ],
      ),
      ProfessionalModule(
        'Architecture et exploitation',
        'Le serveur public ne doit exposer que les fichiers destinés au web. Configuration et secrets restent hors des sources publiques ; migrations, logs et sauvegardes font partie de la livraison.',
        'public/index.php\nsrc/Domain/\nsrc/Infrastructure/\ntests/',
        'Livre une application installable avec migrations, logs utiles, sauvegarde et procédure de retour arrière.',
        'Exposer un dossier de configuration ou de sauvegardes via le serveur révèle des données sensibles.',
        documentTopics: [
          'php-manual-99fa2fe02e6f43673a80',
          'php-manual-d374efe16d4976350845',
          'php-manual-a9727dede8648fe449f1',
        ],
        sections: [
          LessonSection(
            'Choisir la racine du site',
            'Les lignes de l’exemple représentent une arborescence. Crée public/index.php et place le domaine, les tests et les sauvegardes hors de public. Pour un essai de développement depuis la racine, lance php -S 127.0.0.1:8000 -t public. Vérifie l’accueil puis provoque une erreur métier prévue. Compare le message affiché et la trace utile au diagnostic. Sur une copie isolée, restaure une commande avec ses lignes et compare le total avant et après.',
          ),
        ],
        questions: [
          QuizQuestion(
            "L’application contient public/index.php, src/Domain/, src/Infrastructure/ et tests/. Quel dossier choisir comme racine web pour servir le point d’entrée et les ressources publiques ?",
            [
              "public/",
              "La racine du projet contenant public/, src/ et tests/",
              "src/Infrastructure/",
            ],
            0,
            "public/ contient le point d’entrée index.php et les fichiers à servir. Le code métier et les tests restent en dehors de la racine web.",
          ),
        ],
      ),
    ],
  ),
  'angular': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Angular et CLI dans des versions compatibles, Node.js adapté et navigateur. '
        'Les exemples utilisent des composants standalone et les API modernes documentées dans la version du projet.',
    reference: 'https://angular.dev/overview',
    project: 'Back-office de réservations Angular',
    requirements: [
      'Composer liste, filtres, détail et formulaire avec composants testables.',
      'Gérer services, requêtes, états d’erreur et annulation.',
      'Protéger les API côté serveur et tester les parcours par rôle.',
      'Livrer tests, accessibilité et compilation de production.',
    ],
    modules: [
      ProfessionalModule(
        'Composants et templates',
        'Un composant relie template, logique et dépendances. La liaison de propriété transmet une valeur ; la liaison d’événement réagit à une action sans mêler directement la manipulation du DOM.',
        '@Component({ selector: "app-titre", template: "<h1>{{ titre }}</h1>" })\nexport class Titre { titre = "Ateliers"; }',
        'Découpe un écran en composants standalone avec entrées explicites.',
        'Interpoler du texte et injecter du HTML n’offrent pas les mêmes garanties.',
        documentTopics: [
          'angular-manual-75e72a12b574b9b9d5d9',
          'angular-manual-383a77f07c6962938196',
          'angular-manual-fc1942f03c6360d639a9',
        ],
        sections: [
          LessonSection(
            'Distinguer champ local et entrée',
            'Dans le projet Angular 21, importe Component depuis @angular/core et place Titre dans les imports du composant parent avant d’utiliser <app-titre>. Le champ titre initial appartient à Titre. Pour la variante, importe aussi input, déclare une entrée titre avec input("Ateliers") et lis titre() dans le template. Monte deux instances, l’une sans valeur et l’autre avec titre="Web". Vérifie que les textes affichés diffèrent et conserve cette version pour le test de setInput.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le composant Titre affiche {{ titre }} et possède une méthode renommer(). Quelle liaison sur un bouton appelle cette méthode à chaque clic ?",
            [
              "[title]=\"renommer()\"",
              "(click)=\"renommer\"",
              "(click)=\"renommer()\"",
            ],
            2,
            "Les parenthèses autour de click désignent l’événement à écouter. Celles de renommer() déclenchent l’appel de la méthode.",
          ),
        ],
      ),
      ProfessionalModule(
        'Signaux et état dérivé',
        'Un signal porte une valeur réactive. computed représente une dérivation ; un effet convient à la synchronisation extérieure, pas à la duplication inutile de valeurs calculables.',
        'quantite = signal(1);\nprix = signal(1200);\ntotal = computed(() => this.quantite() * this.prix());',
        'Modélise un panier avec signaux et total dérivé sans double stockage.',
        'Modifier un objet contenu sans notifier le changement attendu peut laisser l’interface incohérente.',
        documentTopics: [
          'angular-manual-ecfdc01bcc647466acbf',
          'angular-manual-4c724073044faa6199c9',
        ],
        questions: [
          QuizQuestion(
            "Le panier définit total = computed(() => this.quantite() * this.prix()). Le prix vaut 1 200 et la quantité passe de 1 à 3 avec quantite.set(3). Que renvoie la prochaine lecture de total() ?",
            [
              "1 200, jusqu’à une affectation explicite du total.",
              "3 600, grâce au recalcul à partir des signaux.",
              "4 800, en ajoutant trois unités à la quantité initiale.",
            ],
            1,
            "set(3) remplace la quantité par 3. Comme computed dépend de ce signal, la lecture suivante donne 3 × 1 200.",
          ),
        ],
      ),
      ProfessionalModule(
        'Contrôle de flux et identité',
        'Les blocs conditionnels expriment les états d’interface. Une boucle suit les éléments par une identité stable afin de préserver le bon DOM et les états des contrôles.',
        '@for (atelier of ateliers(); track atelier.id) {\n  <p>{{ atelier.titre }}</p>\n} @empty { <p>Aucun atelier</p> }',
        'Ajoute tri et suppression à une liste tout en vérifiant l’identité des champs.',
        'Un suivi par index dans une liste réordonnée peut réutiliser le mauvais contrôle.',
        documentTopics: [
          'angular-manual-2f3012dd34bf8f03ec96',
          'https://v21.angular.dev/guide/templates/control-flow#providing-a-fallback-for-for-blocks-with-the-empty-block',
        ],
        questions: [
          QuizQuestion(
            "Chaque atelier a un identifiant unique et stable. Deux ateliers portent le même titre et la liste peut être triée. Quelle expression de @for garde chaque champ d’édition associé au bon atelier ?",
            ["track atelier.id", "track \$index", "track atelier.titre"],
            0,
            "L’identifiant suit l’atelier quand sa position change. L’index désigne une place dans la liste et le titre peut désigner plusieurs ateliers.",
          ),
        ],
      ),
      ProfessionalModule(
        'Services et injection',
        'L’injection rend les dépendances explicites et remplaçables. La portée du fournisseur détermine le partage d’une instance entre composants.',
        '@Injectable({ providedIn: "root" })\nexport class Catalogue { /* accès aux ateliers */ }\n// Dans un composant : catalogue = inject(Catalogue);',
        'Injecte un dépôt simulé dans les tests et explique la portée de son état.',
        'Un service racine mutable partage son état entre tous ses consommateurs.',
        documentTopics: [
          'https://v21.angular.dev/guide/di/creating-and-using-services#how-services-become-available',
          'https://v21.angular.dev/guide/di/creating-and-using-services#injecting-a-service',
        ],
        questions: [
          QuizQuestion(
            "Catalogue est déclaré avec providedIn: \"root\". Deux composants de la même application appellent inject(Catalogue) sans fournisseur local. Qu’obtiennent-ils ?",
            [
              "Une instance par composant, conservée jusqu’à sa destruction.",
              "La même instance, avec un état partagé entre les deux composants.",
              "Deux instances qui partagent seulement leurs valeurs initiales.",
            ],
            1,
            "Les deux injections remontent au même fournisseur racine. Angular réutilise l’instance qu’il a créée pour ce service.",
          ),
        ],
      ),
      ProfessionalModule(
        'Formulaires et validation',
        'Les formulaires réactifs modélisent contrôles, valeurs et contraintes. Les erreurs doivent être reliées au champ et la validation serveur doit compléter les contraintes locales.',
        'form = new FormGroup({\n  email: new FormControl("", { nonNullable: true, validators: [Validators.required, Validators.email] })\n});',
        'Réalise un formulaire avec erreurs, attente d’envoi et reprise après refus du serveur.',
        'Un formulaire localement valide ne prouve ni l’autorisation ni la disponibilité d’une réservation.',
        documentTopics: [
          'angular-manual-6912972c850fef6d55c6',
          'https://v21.angular.dev/guide/forms/form-validation#validating-input-in-reactive-forms',
          'angular-manual-4bff407ec3f22e9ad57b',
        ],
        questions: [
          QuizQuestion(
            "Un FormControl d’adresse électronique utilise Validators.required et Validators.email. On saisit « atelier » sans arobase. Quelle erreur de validation porte le contrôle ?",
            ["required seulement", "required et email", "email seulement"],
            2,
            "Le champ contient du texte, ce qui satisfait required. La valeur ne respecte pas le format d’adresse attendu par email.",
          ),
        ],
      ),
      ProfessionalModule(
        'HTTP et flux asynchrones',
        'Après les préliminaires locaux Observable/Subject, pipe, distinctUntilChanged, debounceTime et switchMap/catchError, assembler la recherche HTTP. La source de saisie est un Subject explicite. Chaque lecture est remplacée par la suivante ; son erreur intérieure devient un message sans terminer les recherches futures. Un abonnement explicite est retiré par ngOnDestroy. Le type unknown ne valide pas la réponse : contrôler titre avant affichage. AsyncPipe et toSignal demandent encore leurs propres préliminaires avant une variante.',
        r'''import { Component, OnDestroy, inject, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Subject, Subscription, debounceTime, distinctUntilChanged, switchMap, catchError, of } from 'rxjs';

@Component({
  selector: 'app-root', standalone: true,
  template: `<h1>Recherche d’ateliers</h1>
    <label for="recherche">Rechercher</label>
    <input id="recherche" #saisie (input)="rechercher(saisie.value)">
    <p role="status">{{ message() }}</p>`,
})
export class App implements OnDestroy {
  private http = inject(HttpClient);
  private recherches = new Subject<string>();
  private abonnement: Subscription;
  message = signal('Prêt');

  constructor() {
    this.abonnement = this.recherches.pipe(
      debounceTime(250),
      distinctUntilChanged(),
      switchMap(q => {
        this.message.set('Chargement');
        return this.http.get<unknown>('/api/titre', { params: { q } }).pipe(
          catchError(() => of({ titre: 'Lecture refusée' })),
        );
      }),
    ).subscribe({
      next: valeur => {
        if (typeof valeur !== 'object' || valeur === null ||
            !('titre' in valeur) || typeof valeur.titre !== 'string') {
          this.message.set('Réponse de forme invalide');
          return;
        }
        this.message.set(valeur.titre);
      },
      error: () => this.message.set('Flux de recherche arrêté'),
    });
  }
  rechercher(texte: string) { this.recherches.next(texte); }
  ngOnDestroy() { this.abonnement.unsubscribe(); }
}

// main.ts du support fourni
import { bootstrapApplication } from '@angular/platform-browser';
import { provideHttpClient } from '@angular/common/http';
import { App } from './app';
bootstrapApplication(App, { providers: [provideHttpClient()] })
  .catch(() => console.error('Démarrage refusé'));
''',
        'Teste une recherche rapide avec réponses inversées et erreur récupérable.',
        'Des abonnements imbriqués sans stratégie de durée de vie créent fuites et réponses obsolètes.',
        documentTopics: [
          'https://v21.angular.dev/guide/http/setup#providing-httpclient-through-dependency-injection',
          'https://v21.angular.dev/guide/http/making-requests#fetching-json-data',
          'https://v21.angular.dev/guide/http/making-requests#http-observables',
          'https://github.com/ReactiveX/rxjs/blob/7.8.2/src/internal/operators/switchMap.ts#L101-L108',
        ],
        sections: [
          LessonSection(
            'Séparer les fichiers et provoquer deux vraies lectures',
            'Dans un projet Angular 21 avec RxJS 7.8.2, enregistre le composant jusqu’à la fin de la classe App dans src/app.ts. Place les imports qui suivent le commentaire main.ts et l’appel à bootstrapApplication dans src/main.ts. Vérifie que index.html contient <app-root>. Prépare sur la même origine une route de test GET /api/titre qui lit q et renvoie un objet avec un titre texte. Fais répondre lentement à bois. Attends de voir partir cette requête avant de saisir papier et laisse passer les 250 ms de silence. Le remplacement intervient quand switchMap reçoit le nouveau terme. Une frappe seule ne retire pas la lecture en cours. Vérifie que papier reste affiché, puis essaie un refus HTTP, un objet sans titre et une recherche valide. Distingue une requête annulée dans Réseau d’une réponse reçue tardivement.',
          ),
          LessonSection(
            'Assembler après les préliminaires',
            'Le composant fourni déclare la source, son abonnement, les imports et le nettoyage. Ne pas employer AsyncPipe/toSignal dans cette première version. Leurs API et durée de vie seront expliquées et éprouvées avant une variante ; conserver ce manque dans la matrice.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux recherches distinctes « web » puis « vue » atteignent switchMap. La requête HTTP pour « web » est encore en cours. Que fait switchMap quand « vue » arrive ?",
            [
              "Il se désabonne de la lecture « web » et lance celle de « vue ».",
              "Il attend la fin de la lecture « web » avant de lancer celle de « vue ».",
              "Il conserve les deux lectures et transmet les réponses à leur arrivée.",
            ],
            0,
            "À chaque nouvelle recherche, switchMap remplace l’abonnement HTTP précédent. Une réponse tardive de « web » ne peut plus remplacer le résultat de « vue ».",
          ),
          QuizQuestion(
            "Dans switchMap, chaque appel HTTP contient catchError(() => of({ titre: 'Lecture refusée' })). Une lecture échoue, puis une nouvelle recherche distincte arrive. Quel comportement attend-on ?",
            [
              "Le flux affiche « Flux de recherche arrêté » et ignore la nouvelle saisie.",
              "Le flux relance la lecture en échec avant de traiter la nouvelle saisie.",
              "Le flux affiche « Lecture refusée » et accepte la recherche suivante.",
            ],
            2,
            "Le catchError interne transforme l’erreur de cette lecture en une valeur avec un titre. L’abonnement à la source des recherches reste actif.",
          ),
        ],
      ),
      ProfessionalModule(
        'Routage et autorisations',
        'Le routeur organise navigation et paramètres. Un guard améliore le flux utilisateur ; le serveur doit revérifier les droits sur chaque opération.',
        'const routes: Routes = [\n  { path: "ateliers/:id", component: DetailAtelier }\n];',
        'Ajoute détail, route absente et espace privé avec essais d’accès direct.',
        'Un guard côté navigateur ne protège pas une API appelée directement.',
        documentTopics: [
          'https://v21.angular.dev/guide/routing/define-routes#define-url-paths-with-route-parameters',
          'https://v21.angular.dev/guide/routing/define-routes#wildcards',
          'https://v21.angular.dev/guide/routing/route-guards#canactivate',
        ],
        questions: [
          QuizQuestion(
            "Le routeur associe le chemin ateliers/:id à DetailAtelier. Quel paramètre de chemin reçoit le composant pour l’adresse /ateliers/42 ?",
            [
              "Un paramètre ateliers de valeur « 42 ».",
              "Un paramètre id de valeur « 42 ».",
              "Un paramètre id de valeur « ateliers/42 ».",
            ],
            1,
            "Le segment fixe ateliers fait partie du chemin. Le segment :id capture la valeur qui vient ensuite et lui donne le nom id.",
          ),
        ],
      ),
      ProfessionalModule(
        'Accessibilité et composants partagés',
        'Les composants partagés gardent les comportements natifs, le focus et les noms accessibles. Les états d’erreur et de chargement doivent rester compréhensibles au clavier.',
        '<button type="button" [disabled]="envoi()" (click)="reserver()">\n  {{ envoi() ? "Envoi…" : "Réserver" }}\n</button>',
        'Crée un composant de champ et un panneau d’erreur puis vérifie la tâche au clavier.',
        'Un élément cliquable sans rôle ni comportement clavier prive certains utilisateurs de l’action.',
        documentTopics: [
          'https://v21.angular.dev/best-practices/a11y#augmenting-native-elements',
          'https://v21.angular.dev/best-practices/a11y#accessibility-attributes',
        ],
        questions: [
          QuizQuestion(
            "Le bouton utilise [disabled]=\"envoi()\" et affiche {{ envoi() ? 'Envoi…' : 'Réserver' }}. Quel état observe-t-on lorsque le signal envoi vaut true ?",
            [
              "Le bouton affiche « Envoi… » et il est désactivé.",
              "Le bouton affiche « Envoi… » et reste activable au clavier.",
              "Le bouton affiche « Réserver » et il est désactivé.",
            ],
            0,
            "La liaison met la propriété native disabled à true. La même valeur sélectionne « Envoi… » dans l’expression du libellé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et détection de changement',
        'Les tests de composants observent rendu et interactions ; les tests de service remplacent les frontières réseau. Les mesures de rendu guident les optimisations et les stratégies de détection.',
        'fixture.componentRef.setInput("titre", "Web");\nfixture.detectChanges();\nexpect(fixture.nativeElement.textContent).toContain("Web");',
        'Teste liste vide, erreur et formulaire ; mesure les rendus d’une liste importante.',
        'Tester seulement la création du composant ne vérifie aucun comportement utilisateur.',
        documentTopics: [
          'https://v21.angular.dev/guide/testing/components-scenarios#test-the-dashboardhero-component-standalone',
          'https://v21.angular.dev/guide/testing/utility-apis#componentfixture-methods',
        ],
        sections: [
          LessonSection(
            'Vérifier que le composant accepte l’entrée',
            'Crée la fixture avec TestBed.createComponent(Titre) après avoir importé Titre dans le module de test. Reprends la variante où titre est une entrée déclarée. setInput ne transforme pas un simple champ en entrée. Après detectChanges, vérifie Web dans le titre rendu. Passe ensuite une seconde valeur et relance la détection. Un test qui retrouve seulement le premier texte manque cette mise à jour.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un test modifie l’entrée titre avec fixture.componentRef.setInput(\"titre\", \"Web\"). Quel appel met immédiatement le rendu à jour avant la lecture de fixture.nativeElement.textContent ?",
            [
              "fixture.detectChanges()",
              "fixture.componentRef.changeDetectorRef.markForCheck()",
              "fixture.componentRef.changeDetectorRef.detach()",
            ],
            0,
            "detectChanges met le rendu à jour immédiatement. markForCheck signale une vérification à effectuer et detach retire la vue du cycle de détection.",
          ),
        ],
      ),
      ProfessionalModule(
        'Compilation et architecture Angular',
        'Les fonctionnalités doivent garder leurs dépendances cohérentes. La compilation de production, le chargement des routes et les variables publiques font partie du contrat de livraison.',
        'ng test\nng build --configuration production',
        'Livre le back-office avec installation propre, routes rechargeables et rapport de vérification.',
        'Une configuration envoyée au navigateur ne peut contenir de secret serveur.',
        documentTopics: [
          'https://v21.angular.dev/tools/cli/deployment#manual-deployment-to-a-remote-server',
          'https://v21.angular.dev/tools/cli/deployment#routed-apps-must-fall-back-to-indexhtml',
        ],
        questions: [
          QuizQuestion(
            "Les tests du back-office passent. Le projet définit une configuration de compilation nommée production. Quelle commande la sélectionne explicitement pour produire les fichiers à livrer ?",
            [
              "ng test --configuration production",
              "ng serve --configuration production",
              "ng build --configuration production",
            ],
            2,
            "ng build produit les fichiers de l’application. L’option --configuration choisit les réglages de compilation nommés dans le projet.",
          ),
        ],
      ),
    ],
  ),
  'vue': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Vue 3, projet avec composants monofichiers et navigateur. '
        'Les exemples utilisent Composition API et script setup ; fixe les versions du projet.',
    reference: 'https://fr.vuejs.org/guide/introduction.html',
    project: 'Catalogue et réservations Vue',
    requirements: [
      'Créer des composants avec props, événements et slots documentés.',
      'Gérer formulaires, navigation, requêtes et états d’erreur.',
      'Tester identité des listes, nettoyage des effets et accessibilité.',
      'Livrer une application compilée et installable avec contrats de données vérifiés.',
    ],
    modules: [
      ProfessionalModule(
        'Templates et composants',
        'Un composant monofichier regroupe template, logique et styles. Le template évalue des expressions dans son contexte ; les événements transmettent une intention à la logique.',
        '<script setup>\nconst titre = "Ateliers";\n</script>\n<template><h1>{{ titre }}</h1></template>',
        'Décompose une page en composants dont la responsabilité tient en une phrase.',
        'Utiliser v-html sur une entrée externe permet du HTML actif non prévu.',
        documentTopics: [
          'vue-manual-3e89a9a76cf0d9a840b3',
          'vue-manual-0fe7ea8afc63a34318e4',
        ],
        questions: [
          QuizQuestion(
            "Dans un composant monofichier, <script setup> déclare const titre = \"Ateliers\". Quelle ligne du template affiche la valeur de cette constante comme texte du titre ?",
            [
              "<h1>titre</h1>",
              "<h1>{{ titre }}</h1>",
              "<h1>{{ 'titre' }}</h1>",
            ],
            1,
            "Le template a accès à la constante déclarée dans script setup. Les doubles accolades évaluent titre, tandis que 'titre' désigne une chaîne littérale.",
          ),
        ],
      ),
      ProfessionalModule(
        'Réactivité et dérivations',
        'ref porte une valeur réactive ; computed décrit une valeur calculée à partir de dépendances. Une dérivation doit rester sans effets extérieurs.',
        'const quantite = ref(1);\nconst total = computed(() => quantite.value * 1200);',
        'Construis un panier avec quantités et total dérivé puis trace les changements.',
        'Déstructurer naïvement un objet réactif peut perdre la connexion réactive attendue.',
        documentTopics: [
          'vue-manual-8143a31249ce6620789f',
          'vue-manual-7ff87202fe5d6d728857',
        ],
        sections: [
          LessonSection(
            'Relier la quantité au total',
            'Dans le bloc <script setup> du composant, importe ref et computed depuis vue. Dans le template, affiche quantite et total avec les doubles accolades. Le script utilise .value pour lire ou changer la valeur de la ref. Dans le template, Vue déballe ici ces deux refs de premier niveau. Passe la quantité de 1 à 2 puis à 0 et vérifie 1200, 2400 puis 0 centimes sans affecter directement le total.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le panier définit const quantite = ref(1) et const total = computed(() => quantite.value * 1200). Dans le script, comment passer à deux articles et obtenir un total de 2 400 ?",
            ["total.value = 2400", "quantite = 2", "quantite.value = 2"],
            2,
            "Dans le script, .value donne accès à la valeur de la ref. Sa modification actualise le calcul de total, défini ici en lecture seule.",
          ),
        ],
      ),
      ProfessionalModule(
        'Props, événements et slots',
        'Les props descendent du parent ; les événements remontent une intention. Les slots composent le contenu sans imposer tous ses détails au composant partagé.',
        'const props = defineProps({ titre: String });\nconst emit = defineEmits(["choisir"]);\n// template : <button @click="emit(\'choisir\')">{{ props.titre }}</button>',
        'Crée une fiche réutilisable avec événement de sélection et slot de contenu.',
        'Modifier directement une prop casse le contrat de propriété de l’état.',
        documentTopics: [
          'vue-manual-a528e176ea6a40de0727',
          'vue-manual-470ac01342d975937ddd',
          'vue-manual-1a57e6ab92fefecb02b6',
        ],
        questions: [
          QuizQuestion(
            "Au clic, le composant Fiche exécute emit('choisir'). Quelle écriture dans le parent appelle sa méthode selectionner quand cet événement est émis ?",
            [
              "<Fiche @choisir=\"selectionner\" />",
              "<Fiche :choisir=\"selectionner\" />",
              "<Fiche @selectionner=\"choisir\" />",
            ],
            0,
            "Après @ vient le nom de l’événement émis par la fiche. La valeur de la liaison indique quelle fonction du parent doit le traiter.",
          ),
        ],
      ),
      ProfessionalModule(
        'Listes et formulaires',
        'Une key stable conserve l’identité des éléments. v-model relie saisie et état selon le contrôle ; la forme et le domaine de la valeur restent à valider.',
        '<label>Nom<input v-model="nom"></label>\n<ul><li v-for="a in ateliers" :key="a.id">{{ a.titre }}</li></ul>',
        'Ajoute édition, tri et validation sans déplacer l’état d’un élément vers un autre.',
        'L’index de liste n’est pas une identité stable lorsque les éléments changent de place.',
        documentTopics: [
          'vue-manual-7444f58d1c249999f4b5',
          'vue-manual-932a8303c6583ea6b6f3',
        ],
        questions: [
          QuizQuestion(
            "Dans une liste éditable, deux ateliers peuvent avoir le même titre. Chaque atelier conserve un id unique lors d’un tri. Quelle clé permet à Vue de déplacer le champ avec son atelier ?",
            [
              ":key=\"index\" avec l’index de la ligne",
              ":key=\"a.titre\" avec le titre affiché",
              ":key=\"a.id\" avec l’identifiant de l’atelier",
            ],
            2,
            "La clé a.id reste attachée au même atelier après le tri. Vue peut ainsi réutiliser le bon champ et conserver son état.",
          ),
        ],
      ),
      ProfessionalModule(
        'Cycle de vie et composables',
        'Les composables réutilisent une logique de composition. Les ressources créées lors du montage doivent être nettoyées au démontage et leur portée doit rester claire.',
        '<script setup>\nimport { ref, onMounted, onUnmounted } from "vue";\nconst secondes = ref(0);\nlet id;\nonMounted(() => { id = setInterval(() => { secondes.value += 1; }, 1000); });\nonUnmounted(() => clearInterval(id));\n</script>\n<template><output>{{ secondes }}</output></template>',
        'Extrais un composable de minuteur et prouve que plusieurs montages ne cumulent pas les abonnements.',
        'Partager une variable de module crée un état commun, même si chaque appel ressemble à une nouvelle instance.',
        documentTopics: [
          'vue-manual-2f3b3aa9a17698a2ff6b',
          'vue-manual-293bbafe09156269bea8',
        ],
        sections: [
          LessonSection(
            'Suivre le propriétaire du minuteur',
            'script setup s’exécute pour chaque instance. La variable id appartient donc à cette instance et son onUnmounted retire le minuteur créé par son onMounted. Enregistre ces hooks synchroniquement pendant setup, avant un éventuel await. Monter deux compteurs, en retirer un puis le remonter ne doit pas doubler la fréquence du compteur restant. Mettre la variable dans un fichier de module partagé changerait ce contrat.',
          ),
        ],
        questions: [
          QuizQuestion(
            "À chaque montage, le minuteur démarre un intervalle avec id = setInterval(..., 1000). Quelle instruction empêche les anciens intervalles de continuer après plusieurs allers-retours entre les vues ?",
            [
              "onUnmounted(() => { secondes.value = 0 })",
              "onUnmounted(() => clearInterval(id))",
              "onUnmounted(() => { id = null })",
            ],
            1,
            "clearInterval arrête l’intervalle désigné par id au démontage. Réinitialiser le compteur ou effacer la variable laisse le minuteur actif.",
          ),
          QuizQuestion(
            "Deux composants appellent chacun useMinuteur(). Où déclarer la ref secondes pour que la remise à zéro de l’un laisse l’autre compteur intact ?",
            [
              "Dans la fonction useMinuteur, à chaque appel.",
              "Au niveau du module qui exporte useMinuteur.",
              "Dans un magasin partagé par les deux composants.",
            ],
            0,
            "Créer la ref dans la fonction donne à chaque appel son propre compteur. Une ref créée une seule fois dans le module serait partagée.",
          ),
        ],
      ),
      ProfessionalModule(
        'Requêtes et surveillance',
        'watch synchronise une dépendance avec un effet. Une requête obsolète doit être annulée ou ignorée ; l’interface distingue attente, vide, résultat et erreur.',
        'watch(id, async (valeur, ancien, onCleanup) => {\n  const controle = new AbortController();\n  onCleanup(() => controle.abort());\n  // Charger avec controle.signal et traiter les erreurs.\n});',
        'Teste deux recherches inversées, l’annulation et une nouvelle tentative après échec.',
        'Une réponse lente peut écraser un résultat récent si son identité n’est pas contrôlée.',
        documentTopics: ['vue-manual-8b6c362965d8519f4f0c'],
        sections: [
          LessonSection(
            'Compléter le cycle d’une requête',
            'Le troisième paramètre onCleanup enregistre le retrait de l’ancienne requête. Transmets controle.signal à fetch, vérifie response.ok puis le JSON. Une annulation se distingue d’une panne ; un résultat tardif doit encore vérifier l’identité de sa requête avant de remplacer les données. Dans Vue 3.5+, onWatcherCleanup existe aussi mais exige un appel synchrone avant await. Le callback onCleanup montré ici reste lié à l’observateur.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans watch(id, ...), la lecture de l’atelier A utilise controle.signal et enregistre onCleanup(() => controle.abort()). L’identifiant passe à B avant la réponse. Que fait ce nettoyage ?",
            [
              "Il attend la réponse de A avant de commencer la lecture de B.",
              "Il arrête la surveillance de id pour les prochains changements.",
              "Il demande l’annulation de la lecture de A devenue obsolète.",
            ],
            2,
            "Avant de réexécuter le callback, Vue lance le nettoyage de l’exécution précédente. Son contrôleur est celui de la requête pour A.",
          ),
        ],
      ),
      ProfessionalModule(
        'Navigation et état applicatif',
        'Le routeur représente les URL et les paramètres. Un magasin partagé convient à un état réellement commun ; une valeur locale à une vue doit garder une portée limitée.',
        'const routes = [{ path: "/ateliers/:id", component: Detail }];\n// Le détail valide le paramètre avant de charger la ressource.',
        'Ajoute favoris partagés et détail navigable directement avec route absente.',
        'Stocker tous les états locaux dans un magasin global rend leurs durées de vie difficiles à comprendre.',
        documentTopics: [
          'https://router.vuejs.org/guide/essentials/dynamic-matching.html#Dynamic-Route-Matching-with-Params',
          'https://router.vuejs.org/guide/essentials/dynamic-matching.html#Catch-all-404-Not-found-Route',
          'vue-manual-32cef8ffc7ae0a0d5106',
        ],
        questions: [
          QuizQuestion(
            "Le détail /ateliers/:id doit s’ouvrir par un lien direct. Les favoris sont communs au catalogue et au détail. L’ouverture du panneau d’aide concerne uniquement le détail. Quelle répartition convient ?",
            [
              "Identifiant dans l’URL, favoris dans un magasin partagé, panneau en état local.",
              "Identifiant en état local, favoris dans l’URL, panneau dans le magasin partagé.",
              "Identifiant dans le magasin partagé, favoris en état local, panneau dans l’URL.",
            ],
            0,
            "L’URL identifie l’atelier dès l’ouverture du lien. Le magasin donne aux deux vues la même liste de favoris et la vue détail gère son propre panneau.",
          ),
        ],
      ),
      ProfessionalModule(
        'Accessibilité et sécurité',
        'Les contrôles natifs, noms accessibles et transitions de focus restent nécessaires dans une interface réactive. Les autorisations appartiennent au serveur pour chaque ressource.',
        '<button type="submit" :disabled="envoi">Réserver</button>\n<p v-if="erreur" role="alert">{{ erreur }}</p>',
        'Réalise le parcours au clavier et teste une réservation refusée côté serveur.',
        'Masquer un bouton selon un rôle client ne garantit pas que l’action distante est autorisée.',
        documentTopics: [
          'https://vuejs.org/guide/best-practices/accessibility.html#labels',
          'https://vuejs.org/guide/best-practices/accessibility.html#aria-describedby',
        ],
        questions: [
          QuizQuestion(
            "Le formulaire contient <p v-if=\"erreur\" role=\"alert\">{{ erreur }}</p>. Après un refus, erreur passe de la chaîne vide à « Atelier complet ». Quel changement a lieu dans le DOM ?",
            [
              "Un paragraphe déjà présent perd son attribut hidden.",
              "Un paragraphe de rôle alert apparaît avec le texte « Atelier complet ».",
              "Le texte apparaît seulement après que le paragraphe a reçu le focus.",
            ],
            1,
            "v-if crée le paragraphe quand le message devient non vide. Le rôle alert signale l’importance de ce nouveau message aux technologies d’assistance.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et performances',
        'Les tests observent événements, contenu et navigation. Les outils de profilage montrent le coût des listes et composants ; les optimisations doivent préserver le comportement mesuré.',
        'await wrapper.get("input").setValue("Web");\nawait wrapper.get("form").trigger("submit");\nexpect(wrapper.emitted("rechercher")).toBeTruthy();',
        'Teste recherche, formulaire et erreur puis mesure une liste avant toute optimisation.',
        'Des instantanés seuls peuvent accepter une interface inutilisable sans expliquer le défaut.',
        documentTopics: [
          'https://test-utils.vuejs.org/guide/essentials/forms.html#Setting-element-values',
          'https://test-utils.vuejs.org/guide/essentials/forms.html#Triggering-events',
          'vue-manual-cf22025d58a605d75fe8',
        ],
        sections: [
          LessonSection(
            'Observer ce que reçoit le parent',
            'Monte le composant avec mount de @vue/test-utils dans un test asynchrone doté d’un DOM. Le résultat de mount est le wrapper. Prévois une entrée liée au terme et un formulaire qui intercepte sa soumission et émet rechercher. Attends setValue puis trigger. Vérifie aussi que le premier argument du premier événement vaut Web. Recommence avec un champ vide sur une instance neuve et définis le refus attendu. Mesure ensuite la liste dans un navigateur réel.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un test saisit « Web », soumet le formulaire, puis exécute expect(wrapper.emitted('rechercher')).toBeTruthy(). Que vérifie précisément cette dernière assertion ?",
            [
              "L’événement rechercher a reçu exactement l’argument « Web ».",
              "L’événement rechercher a été émis exactement une fois.",
              "Le composant a émis l’événement rechercher au moins une fois.",
            ],
            2,
            "emitted('rechercher') fournit l’historique des émissions de cet événement. Il faut examiner sa longueur et ses entrées pour vérifier le nombre d’appels et leurs arguments.",
          ),
        ],
      ),
      ProfessionalModule(
        'Architecture et publication Vue',
        'La séparation composants, logique de domaine et accès réseau simplifie les remplacements et les tests. Le build doit produire des routes rechargeables et une configuration publique cohérente.',
        'npm ci\nnpm run test\nnpm run build',
        'Livre le catalogue avec tests, dépendances verrouillées et vérification après rechargement direct.',
        'Le serveur de développement peut masquer une configuration de routage incorrecte en hébergement réel.',
        documentTopics: [
          'vue-manual-d8662d2c9a733ff4ad28',
          'https://router.vuejs.org/guide/essentials/history-mode.html#HTML5-Mode',
        ],
        sections: [
          LessonSection(
            'Vérifier le chemin après rechargement',
            'Lis les scripts de package.json avec npm run. La commande npm run test suppose un script test déclaré avec le lanceur de ton projet. Si le projet fournit seulement dev et build, prépare et exécute les tests séparément. Après npm run build, sers le dossier généré depuis un serveur local. Avec createWebHistory, compare l’accès au détail par un clic et par rechargement direct. Configure le repli sur index.html pour les routes de l’application et vérifie qu’un fichier absent ne reçoit pas cette page à la place.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le catalogue utilise l’historique HTML5 de Vue Router. Sur l’hébergement final, quelle vérification montre que le serveur sait aussi servir une page de détail ouverte directement ?",
            [
              "Charger l’accueil puis cliquer sur le lien de l’atelier 12.",
              "Ouvrir /ateliers/12 dans un nouvel onglet et vérifier le détail après rechargement.",
              "Relancer la compilation et vérifier la présence de index.html.",
            ],
            1,
            "Le rechargement envoie le chemin complet au serveur. Celui-ci doit fournir l’application pour que Vue Router puisse afficher le détail demandé.",
          ),
        ],
      ),
    ],
  ),
  'tailwindcss': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Tailwind CSS dans une version fixée et son outil de compilation. '
        'Consulte les conventions de configuration de cette version, puis vérifie le CSS réellement généré.',
    reference: 'https://tailwindcss.com/docs',
    project: 'Bibliothèque d’interface pour un catalogue',
    requirements: [
      'Définir des jetons puis cartes, navigation, formulaires et états.',
      'Composer des variantes et points de rupture sans classes dynamiques introuvables au build.',
      'Vérifier clavier, contraste, zoom et contenus extrêmes.',
      'Livrer une compilation de production et une documentation des composants.',
    ],
    modules: [
      ProfessionalModule(
        'Utilitaires et CSS produit',
        'Une classe utilitaire exprime une propriété ciblée. Le navigateur applique toujours la cascade CSS ; connaître la propriété sous-jacente permet de diagnostiquer un résultat.',
        '<article class="rounded-xl border p-6">\n<h2 class="text-xl font-semibold">Atelier web</h2>\n</article>',
        'Inspecte les propriétés produites par une carte puis reconstruis-la aussi en CSS ordinaire.',
        'Mémoriser des noms de classes sans comprendre le CSS rend les conflits opaques.',
        documentTopics: [
          'https://tailwindcss.com/docs/installation/tailwind-cli',
          'https://tailwindcss.com/docs/styling-with-utility-classes#conflicting-utility-classes',
        ],
        sections: [
          LessonSection(
            'Retrouver la règle dans la feuille produite',
            'Pour reproduire la galerie, utilise Tailwind CSS et @tailwindcss/cli 4.1.0. Dans un dossier d’essai neuf avec Node 24, lance npm init -y puis npm install -D tailwindcss@4.1.0 @tailwindcss/cli@4.1.0. Crée entree.css contenant @import "tailwindcss" suivi d’un point-virgule. Dans index.html, charge sortie.css avec un élément link de relation stylesheet et place la carte dans body. Lance npx @tailwindcss/cli -i ./entree.css -o ./sortie.css. Inspecte le padding, retire p-6 puis recompile et recharge avant de comparer.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Sur la carte <article class=\"rounded-xl border p-6\">, quelle propriété CSS faut-il inspecter pour retrouver l’espace créé par p-6 entre le contenu et la bordure ?",
            ["padding", "margin", "border-width"],
            0,
            "p-6 règle l’espacement intérieur sur les quatre côtés. La marge se situe à l’extérieur de la bordure, dont border-width règle l’épaisseur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Jetons et cohérence',
        'Les couleurs, espacements et tailles doivent exprimer un système cohérent. La configuration et les variables de thème dépendent de la version de Tailwind utilisée.',
        '<div class="space-y-4 p-6"><h1 class="text-3xl">Catalogue</h1><p class="max-w-prose">Choisis un atelier.</p></div>',
        'Définis une palette et une échelle d’espacement puis applique-les à trois composants.',
        'Multiplier les valeurs arbitraires rend les ajustements globaux difficiles.',
        documentTopics: [
          'https://tailwindcss.com/docs/theme#what-are-theme-variables',
        ],
        questions: [
          QuizQuestion(
            "Un bloc class=\"space-y-4 p-6\" contient un titre puis un paragraphe. On veut augmenter leur écart vertical tout en conservant l’espace intérieur autour du bloc. Quelles classes utiliser ?",
            ["space-y-4 p-8", "space-x-6 p-6", "space-y-6 p-6"],
            2,
            "space-y-6 augmente l’écart vertical entre les enfants directs. Garder p-6 conserve la même marge intérieure sur les quatre côtés du bloc.",
          ),
        ],
      ),
      ProfessionalModule(
        'Boîtes et dimensions',
        'Les classes de largeur, padding et débordement suivent les règles du modèle de boîte. Les minima intrinsèques doivent être traités pour supporter les contenus longs.',
        '<div class="min-w-0 max-w-full break-words p-4">Texte long</div>',
        'Teste une fiche avec une URL sans espace, grande image et zoom.',
        'Une hauteur fixe peut couper le texte augmenté même si la maquette initiale est correcte.',
        documentTopics: [
          'https://tailwindcss.com/docs/min-width#basic-example',
          'https://tailwindcss.com/docs/overflow-wrap#wrapping-mid-word',
          'https://github.com/tailwindlabs/tailwindcss/blob/v4.1.0/packages/tailwindcss/src/utilities.ts#L2078-L2083',
        ],
        sections: [
          LessonSection(
            'Vérifier la coupure sans cacher le texte',
            'Dans la version 4.1.0 de l’atelier, break-words et wrap-break-word produisent tous deux overflow-wrap avec la valeur break-word. Essaie chaque nom séparément et vérifie la propriété calculée après compilation. Dans une ligne flex étroite, retire ensuite min-w-0 de la fiche. Compare la largeur de la boîte et les coupures du texte long. Rétablis le minimum nul et contrôle que le dernier caractère reste lisible au zoom.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans une ligne flex, une fiche contenant une longue URL résiste au rétrécissement. Quelle classe de l’exemple fixe explicitement à zéro la largeur minimale de cette fiche ?",
            ["max-w-full", "min-w-0", "w-full"],
            1,
            "min-w-0 fixe min-width à zéro. La fiche peut alors rétrécir en dessous de la largeur minimale imposée par son contenu.",
          ),
        ],
      ),
      ProfessionalModule(
        'Flex et Grid',
        'Les utilitaires de disposition exposent Flexbox et Grid. La structure HTML et les tailles minimales restent déterminantes pour l’alignement et la répartition.',
        '<div class="grid grid-cols-1 gap-4 md:grid-cols-3">\n<article class="min-w-0">Atelier</article>\n</div>',
        'Compose catalogue et barre d’actions avec retour à la ligne contrôlé.',
        'Une grille à trois colonnes forcée sur un conteneur étroit provoque des débordements.',
        documentTopics: [
          'https://tailwindcss.com/docs/grid-template-columns#specifying-the-grid-columns',
          'https://tailwindcss.com/docs/flex-wrap#wrap-normally',
        ],
        questions: [
          QuizQuestion(
            "Une grille utilise grid grid-cols-1 gap-4 md:grid-cols-3. Combien de lignes occupent sept cartes à partir du seuil md si chaque carte occupe une cellule ?",
            [
              "Trois lignes, avec une carte sur la dernière.",
              "Quatre lignes, avec une carte sur la dernière.",
              "Sept lignes, avec une carte sur chacune.",
            ],
            0,
            "À partir de md, la grille comporte trois colonnes. Deux lignes accueillent six cartes et la septième commence une troisième ligne.",
          ),
        ],
      ),
      ProfessionalModule(
        'Responsive et conteneurs',
        'Les variantes de taille appliquent des règles conditionnelles. Le contenu doit guider les seuils et les composants réutilisables doivent répondre à leur espace réel.',
        '<nav class="flex flex-col gap-3 sm:flex-row">\n<a href="/">Accueil</a><a href="/ateliers">Ateliers</a>\n</nav>',
        'Teste les largeurs intermédiaires et deux conteneurs différents pour le même composant.',
        'Un écran large ne garantit pas qu’un composant placé dans une colonne dispose d’une grande largeur.',
        documentTopics: [
          'https://tailwindcss.com/docs/responsive-design#working-mobile-first',
          'https://tailwindcss.com/docs/responsive-design#basic-example',
        ],
        sections: [
          LessonSection(
            'Faire varier une seule largeur',
            'Le préfixe sm: de l’exemple dépend de la fenêtre. Duplique la navigation dans une colonne large et une étroite sur la même page. Dans la variante, donne à chaque parent la classe @container et remplace sm:flex-row par @sm:flex-row sur son enfant. Recompile. Garde la fenêtre fixe et fais varier la largeur d’une seule colonne. Relève dans l’inspecteur à quel moment la direction change et quelle navigation reste inchangée.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La navigation utilise flex flex-col gap-3 sm:flex-row. La fenêtre dépasse le seuil sm, mais la navigation se trouve dans une colonne étroite. Comment les liens se disposent-ils ?",
            [
              "En colonne, car la largeur du parent est inférieure au seuil sm.",
              "En colonne, car sm:flex-row s’applique uniquement sous le seuil sm.",
              "En ligne, car sm:flex-row dépend ici de la largeur de la fenêtre.",
            ],
            2,
            "La variante sm: s’applique à partir du seuil de largeur de la fenêtre. Une variante de requête de conteneur permettrait de réagir à la largeur du parent.",
          ),
        ],
      ),
      ProfessionalModule(
        'États et interactions',
        'Les variantes focus-visible, hover et disabled décrivent des états différents. Les styles doivent préserver la lisibilité et le repérage du clavier.',
        '<button class="rounded px-4 py-3 focus-visible:outline-2 focus-visible:outline-offset-2 disabled:opacity-60">Réserver</button>',
        'Documente initial, focus, erreur, attente et désactivation pour un formulaire.',
        'Un état hover seul ne fournit aucun retour fiable sur une interface tactile.',
        documentTopics: [
          'https://tailwindcss.com/docs/hover-focus-and-other-states#focus-visible',
          'https://tailwindcss.com/docs/hover-focus-and-other-states#required-and-disabled',
        ],
        questions: [
          QuizQuestion(
            "Le bouton Réserver doit afficher un contour quand le navigateur signale un focus visible, notamment lors de la navigation avec Tab. Quelle variante cible cet état ?",
            [
              "focus-visible:outline-2",
              "hover:outline-2",
              "disabled:outline-2",
            ],
            0,
            "focus-visible: cible l’état :focus-visible du bouton. hover: répond au survol et disabled: à la désactivation du contrôle.",
          ),
        ],
      ),
      ProfessionalModule(
        'Thèmes et accessibilité',
        'Un thème doit conserver des contrastes suffisants pour chaque combinaison réellement affichée. Les informations importantes demandent une forme ou un texte en plus de la couleur.',
        '<p class="text-slate-900 dark:text-slate-100">Réservation confirmée</p>',
        'Vérifie les contrastes de tous les états en thèmes clair et sombre et à fort zoom.',
        'Inverser arbitrairement des couleurs ne garantit pas un thème sombre lisible.',
        documentTopics: [
          'https://tailwindcss.com/docs/dark-mode#overview',
          'https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html#success-criterion',
        ],
        sections: [
          LessonSection(
            'Associer le texte à un fond mesurable',
            'La variante de l’exemple change uniquement le texte. Définis également le fond du parent, par exemple avec bg-white et dark:bg-slate-950. Dans chaque thème, relève les deux couleurs calculées et mesure leur contraste. Pour le texte courant de cette confirmation, vise au moins 4,5 pour 1. Vérifie aussi à 200 % de zoom que le message reste entier et qu’il exprime le résultat même sans couleur.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le message « Réservation confirmée » utilise text-slate-900 dark:text-slate-100. En thème sombre, quelle combinaison faut-il mesurer pour vérifier la lisibilité du texte ?",
            [
              "La couleur slate-900 et la couleur slate-100 du texte.",
              "La couleur slate-100 et le fond réel derrière le message.",
              "La couleur slate-900 et le fond réel du thème sombre.",
            ],
            1,
            "Lorsque dark: est actif, le texte utilise slate-100. Son contraste dépend de la couleur du fond sur lequel il apparaît.",
          ),
        ],
      ),
      ProfessionalModule(
        'Composition et variantes',
        'Une table de variantes explicites permet au compilateur de retrouver les classes. Extraire un composant partagé clarifie son contrat sans cacher les propriétés essentielles.',
        'const tons = { succes: "bg-green-100 text-green-950", erreur: "bg-red-100 text-red-950" };\n// Appliquer la chaîne complète correspondant au ton validé.',
        'Crée un badge et un bouton avec variantes explicites et états documentés.',
        'Construire bg- suivi d’une couleur au runtime peut produire une classe absente du CSS compilé.',
        documentTopics: [
          'https://tailwindcss.com/docs/detecting-classes-in-source-files#dynamic-class-names',
        ],
        questions: [
          QuizQuestion(
            "Le badge accepte les tons succes et erreur. Sans configuration supplémentaire, quelle définition rend les deux classes de fond directement détectables par Tailwind dans les sources analysées ?",
            [
              "const fond = 'bg-' + couleur + '-100'",
              "const fond = `bg-\${couleur}-100`",
              "const fonds = { succes: 'bg-green-100', erreur: 'bg-red-100' }",
            ],
            2,
            "Tailwind repère les noms de classes complets dans les fichiers. La table contient les deux noms en entier, même si le choix du ton se fait à l’exécution.",
          ),
        ],
      ),
      ProfessionalModule(
        'Effets et vérifications visuelles',
        'Les effets doivent servir la lecture et respecter le mouvement réduit. Les tests visuels comparent des états et contenus déterminés dans un environnement stable.',
        '<div class="transition-opacity motion-reduce:transition-none">Contenu</div>',
        'Vérifie contenus extrêmes, impression et préférence de mouvement réduit puis corrige un débordement.',
        'Ajouter de l’ombre et du flou à tous les éléments peut alourdir le rendu et diminuer la hiérarchie.',
        documentTopics: [
          'https://tailwindcss.com/docs/transition-property#supporting-reduced-motion',
        ],
        sections: [
          LessonSection(
            'Déclencher le changement à observer',
            'La classe transition-opacity choisit la propriété à animer. Elle ne change pas son opacité. Ajoute une variante hover:opacity-60 dans le fichier source, recompile puis survole la zone avec et sans réduction du mouvement. Dans les deux cas, vérifie la valeur finale. Avec la préférence réduite, le changement doit être immédiat. Compare les styles calculés avec les mêmes dimensions de fenêtre.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un élément utilise transition-opacity motion-reduce:transition-none. Si la préférence de mouvement réduit est active, que se passe-t-il quand son opacité passe de 100 % à 50 % ?",
            [
              "L’opacité reste à 100 % jusqu’à la désactivation de la préférence.",
              "L’opacité passe directement à 50 %, sans transition.",
              "L’opacité atteint 50 % avec une transition deux fois plus courte.",
            ],
            1,
            "motion-reduce:transition-none désactive la transition lorsque la préférence est active. La nouvelle valeur d’opacité s’applique immédiatement.",
          ),
        ],
      ),
      ProfessionalModule(
        'Build et maintenance',
        'Le build de production doit inclure les classes réellement utilisées et exclure les dépendances inutiles. Une mise à niveau exige une vérification des changements de configuration et de rendu.',
        'npm ci\nnpm run build\n// Inspecter le CSS final et les états de chaque composant.',
        'Livre la bibliothèque avec exemples, tests visuels et procédure de migration de version.',
        'Une classe visible en développement peut manquer en production si ses sources ne sont pas détectées.',
        documentTopics: [
          'https://tailwindcss.com/docs/detecting-classes-in-source-files#explicitly-registering-sources',
          'https://tailwindcss.com/docs/detecting-classes-in-source-files#disabling-automatic-detection',
          'https://docs.npmjs.com/cli/v11/commands/npm-ci/#description',
        ],
        sections: [
          LessonSection(
            'Choisir la commande du projet',
            'Depuis le dossier qui contient package-lock.json, installe avec npm ci puis liste les scripts avec npm run. Lance npm run build si le projet déclare build. Dans la galerie catalogue/tailwind, les commandes sont npm run css et npm run theme. La dernière ligne de l’exemple est une consigne de lecture. Avec source(none), retire dans une copie le seul @source couvrant une classe propre à la page de détail. Recompile, constate son absence dans la feuille, puis restaure la source et vérifie son retour.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Après npm run build, une classe écrite en entier dans le fichier d’un badge est absente du CSS produit. Les autres composants sont bien stylés. Quel contrôle cible la génération de cette classe ?",
            [
              "Vérifier que la compilation analyse le fichier qui contient le badge.",
              "Vérifier l’ordre des classes dans l’attribut class du badge rendu.",
              "Vérifier la priorité des sélecteurs qui ciblent le badge dans le navigateur.",
            ],
            0,
            "La génération dépend des fichiers parcourus par Tailwind. Si le fichier du badge en est exclu, une classe utilisée uniquement dans ce fichier peut manquer au CSS final.",
          ),
        ],
      ),
    ],
  ),
  'nodejs': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Node.js LTS, modules ESM ou CommonJS choisis explicitement, base de test et client HTTP. '
        'Les services d’essai écoutent seulement les interfaces prévues.',
    reference: 'https://nodejs.org/docs/latest-v24.x/api/',
    project: 'API de commandes avec traitement de tâches',
    requirements: [
      'Valider entrées, autoriser chaque ressource et documenter le contrat HTTP.',
      'Gérer persistance transactionnelle, concurrence et idempotence des écritures.',
      'Borner délais, flux et traitements asynchrones avec arrêt propre.',
      'Livrer tests, logs structurés, configuration et procédure de restauration.',
    ],
    modules: [
      ProfessionalModule(
        'Runtime et modules',
        'Node fournit un environnement JavaScript distinct du navigateur. Les modules organisent les dépendances et package.json fixe le mode de résolution et les scripts.',
        'import { readFile } from "node:fs/promises";\nconst texte = await readFile("config.json", "utf8");',
        'Crée un outil CLI modulaire avec contrat de sortie et versions documentées.',
        'Une API DOM comme document n’existe pas nativement dans un processus Node.',
        documentTopics: [
          'nodejs-manual-32d6088e8b10fcb196ed-3',
          'nodejs-manual-cf80c1633ce99664abc9-40',
          'nodejs-manual-bed4f29f776d183434fe-53',
        ],
        sections: [
          LessonSection(
            'Préparer le fichier et le répertoire courant',
            'Dans un dossier neuf, crée lire.mjs et config.json contenant un objet JSON avec une propriété nom. Le suffixe .mjs sélectionne les modules ECMAScript et autorise ici await en dehors d’une fonction. Depuis ce dossier, lance node lire.mjs avec Node 24. L’extrait conserve le texte en mémoire sans rien afficher. Dans ta variante, affiche le nom après décodage et distingue dans le terminal un fichier absent d’un JSON illisible. Relève le code de sortie de chaque essai.',
          ),
        ],
        questions: [
          QuizQuestion(
            "config.json contient le texte {\"places\":3}. Avec readFile importé de node:fs/promises, que vaut le résultat de await readFile('config.json', 'utf8') ?",
            [
              "Un objet JavaScript avec une propriété places de valeur 3.",
              "Une chaîne de caractères contenant le texte JSON.",
              "Un Buffer contenant les octets du fichier.",
            ],
            1,
            "L’encodage utf8 demande à readFile de renvoyer du texte. Il faut ensuite appeler JSON.parse pour obtenir l’objet JavaScript.",
          ),
        ],
      ),
      ProfessionalModule(
        'Boucle événementielle et promesses',
        'Les opérations asynchrones libèrent l’attente d’entrée-sortie mais un calcul synchrone long bloque toujours la boucle. Les promesses doivent propager ou traiter leurs erreurs.',
        'const [a, b] = await Promise.all([lireCatalogue(), lireDisponibilites()]);\n// Paralléliser seulement les lectures indépendantes.',
        'Mesure latence et blocage puis borne une opération distante par un délai.',
        'Une fonction async contenant un calcul coûteux ne le déplace pas automatiquement vers un autre thread.',
        documentTopics: ['nodejs-manual-7a77c6cd41241c427788-3'],
        sections: [
          LessonSection(
            'Introduire promesse, await et délai',
            'Une promesse représente un résultat à venir, réussi ou rejeté. async fait renvoyer une promesse à une fonction ; await suspend sa suite, sans déplacer ses calculs synchrones vers un autre thread. Promise.all convient à des lectures indépendantes et rejette dès un échec ; ses autres opérations ne sont pas annulées automatiquement. Transmets un AbortSignal aux dépendances coopératives et traite séparément annulation, délai et refus HTTP. Une boucle CPU longue reste bloquante même dans async.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Une fonction async exécute une boucle CPU de trois secondes avant son premier await. Que deviennent les autres requêtes sur ce thread ?',
            [
              'Elles continuent forcément sans retard grâce au mot async.',
              'Leur traitement est retardé par la boucle synchrone.',
              'Node lance automatiquement un worker pour chaque appel.',
            ],
            1,
            'async organise des promesses ; il ne déplace pas un calcul synchrone. Il faut réduire, découper ou déléguer ce calcul à un worker selon son contrat.',
          ),
        ],
      ),
      ProfessionalModule(
        'Fichiers et flux',
        'Un stream traite des données par morceaux et la contre-pression limite l’accumulation. pipeline relie les flux et propage les erreurs pour nettoyer les ressources.',
        'import { pipeline } from "node:stream/promises";\nawait pipeline(source, transformation, destination);',
        'Importe un fichier important avec limites de taille, erreurs de format et nettoyage en cas d’arrêt. Reviens ensuite au projet node-import de la leçon « Publier un import privé après sa lecture complète », une fois expliqués localement promesses et flux, HTTP et validation, transactions, authentification et arrêt propre. Ce complément attend ces préalables ; il ne conditionne pas le premier atelier de fichiers. Extrais le ZIP cours-20261209-web-backend.zip dans un dossier neuf, lis LIRE-MOI.md et evidence/course-finish-20261209/acceleration/web-backend/projects/node-import/README.md. Dans ce dossier de projet, utilise Node 24.24.0 avec node:sqlite ; prépare BACKEND_NODE_OUTPUT vers un dossier neuf à chaque essai selon LIRE-MOI.md, puis lance node --test service.test.mjs. Construis le contrat avant de lire la référence : NDJSON est un objet JSON par ligne, If-Match porte la révision attendue. Compare succès et catalogue vide, UTF-8 coupé entre paquets accepté et UTF-8 tronqué en fin de flux refusé, ligne CRLF de 256 octets hors CR/LF acceptée quelle que soit la découpe et 257 refusés, corps de 4096/4097 octets et 64/65 objets. Vérifie erreur tardive, doublon, tiers refusé et révision périmée sans modifier le catalogue publié. Deux imports à la même révision doivent donner un seul gagnant. Conserve les états avant/après : annulation avant commit sans publication, annulation après commit avec résultat encore présent, arrêt pendant une requête incomplète puis base rouverte intacte. Relève commandes, versions et sorties. La préparation de ce projet est une liste bornée en mémoire, sans fichier temporaire ; elle complète l’import de gros fichiers et son nettoyage demandés ici.',
        'Charger tout un fichier non borné en mémoire peut épuiser le processus.',
        documentTopics: ['nodejs-manual-788c523fcdba66d12399-5'],
        questions: [
          QuizQuestion(
            "Pendant await pipeline(source, transformation, destination), la transformation signale une erreur de format au milieu du fichier. Comment le code qui attend la fin de l’import en est-il informé ?",
            [
              "La promesse se résout avec le nombre de lignes déjà traitées.",
              "La promesse se résout avec false après fermeture de la destination.",
              "La promesse est rejetée et un bloc catch autour de await peut traiter l’erreur.",
            ],
            2,
            "La version de pipeline fournie par node:stream/promises propage les erreurs des flux en rejetant sa promesse. Le code peut alors signaler que l’import a échoué.",
          ),
        ],
      ),
      ProfessionalModule(
        'HTTP et validation',
        'Un service HTTP traduit méthodes, statuts et contenu en contrat public. Les paramètres et corps doivent être bornés et validés avant les règles métier.',
        'if (req.method !== "POST") { res.writeHead(405); res.end(); return; }\n// Lire un corps borné, valider sa forme et construire une réponse explicite.',
        'Implémente création et consultation de commande avec erreurs 400, 401, 403, 404 et conflit justifiées.',
        'Un JSON valide syntaxiquement peut encore violer tous les champs attendus.',
        documentTopics: [
          'nodejs-manual-17e8224c37a26c84fb73-122',
          'nodejs-manual-17e8224c37a26c84fb73-109',
          'https://www.rfc-editor.org/rfc/rfc9110.html#section-15.5.6',
        ],
        sections: [
          LessonSection(
            'Compléter le contrat de méthode',
            'Le fragment correspond à une route réservée à POST et s’insère dans le gestionnaire qui reçoit req et res. Pour la réponse 405, indique aussi les méthodes admises dans l’en-tête Allow avant de terminer la réponse. Utilise une route distincte pour lire une commande avec GET. Commence par comparer méthode refusée, corps invalide et création réussie. Après le module sur les droits, reprends les cas 401 et 403 avec les identités de test du projet.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le gestionnaire commence par if (req.method !== 'POST') { res.writeHead(405); res.end(); return; }. Quel résultat obtient une requête GET envoyée à cette route ?",
            [
              "Une réponse 405 terminée avant la lecture du corps.",
              "Une réponse 400 après la validation du corps vide.",
              "Une réponse 404 après la recherche de la commande.",
            ],
            0,
            "GET diffère de POST. Le gestionnaire fixe le statut 405, termine la réponse avec res.end() puis quitte la fonction avec return.",
          ),
        ],
      ),
      ProfessionalModule(
        'Services et dépendances',
        'Séparer handler, service et dépôt rend les règles testables sans serveur. Les effets externes doivent être accessibles par des interfaces remplaçables.',
        'export function creerService(depot, horloge) {\n  return { lire: id => depot.lire(id), maintenant: () => horloge() };\n}',
        'Injecte dépôt et horloge dans un service de commande puis teste un refus métier.',
        'Un singleton global mutable complique l’isolation et rend certains tests dépendants de leur ordre.',
        documentTopics: [
          'nodejs-manual-b052e451e4ebfba2666d-26',
          'nodejs-manual-b052e451e4ebfba2666d-77',
        ],
        sections: [
          LessonSection(
            'Isoler la dépendance avant le refus métier',
            'Le service montré sait lire et demander l’heure. Pour tester ces deux opérations, fournis un objet avec une méthode lire et une fonction qui renvoie une date fixe. Relève les identifiants transmis et vérifie que deux lectures ne changent pas la date. Dans ta variante, ajoute une règle de quantité positive avant d’appeler le dépôt. Vérifie qu’une quantité nulle est refusée sans appel supplémentaire au dépôt.',
          ),
        ],
        questions: [
          QuizQuestion(
            "creerService(depot, horloge) expose maintenant: () => horloge(). Quel second argument donne exactement la valeur 1000 à chaque appel de service.maintenant() dans un test ?",
            ["1000", "() => 1000", "{ maintenant: () => 1000 }"],
            1,
            "Le service appelle directement horloge comme une fonction. La fonction injectée renvoie la valeur fixe à chaque appel, ce qui rend le test reproductible.",
          ),
        ],
      ),
      ProfessionalModule(
        'Données et transactions',
        'Une transaction protège une opération cohérente sur plusieurs écritures. Contraintes, isolation et traitement des conflits restent nécessaires en présence d’appels simultanés.',
        'await db.transaction(async tx => {\n  await reserverStock(tx, articleId, quantite);\n  await creerCommande(tx, commande);\n});',
        'Simule deux achats simultanés du dernier article et prouve l’absence de stock négatif.',
        'Lire un stock puis l’écrire hors transaction laisse une fenêtre de concurrence.',
        documentTopics: [
          'nodejs-manual-91a41de4e44996b86521-2',
          'nodejs-manual-91a41de4e44996b86521-3',
        ],
        sections: [
          LessonSection(
            'Une transaction concrète sur SQLite',
            'Une table regroupe des lignes ; sa clé primaire identifie chaque ligne et CHECK(places >= 0) garde la dernière borne en base. Pour le projet local Node 24, DatabaseSync ouvre une connexion SQLite synchrone : chaque instruction bloque le thread pendant son exécution. BEGIN IMMEDIATE réserve l’écriture, UPDATE stocks SET places=places-? WHERE id=? AND places>=? fait le contrôle et le débit ensemble, puis son nombre de lignes modifiées décide du succès. INSERT ajoute commande et tâche avant COMMIT ; un échec impose ROLLBACK. Les paramètres sont des valeurs ; les noms de table restent définis par le code.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Deux connexions visent la dernière place. Quelle preuve établit le contrat du projet ?',
            [
              'Observer une seule demande dans le navigateur.',
              'Voir une transaction dans la source.',
              'Lancer les deux demandes, puis relire le stock et le nombre de commandes sur la base réelle.',
            ],
            2,
            'Le comportement concurrent se prouve avec des connexions distinctes et les données finales. Une transaction présente dans le code ne démontre pas à elle seule que la règle de stock est correcte.',
          ),
        ],
      ),
      ProfessionalModule(
        'Authentification et autorisation',
        'La session ou le jeton identifie l’appelant ; l’autorisation est vérifiée pour chaque ressource. Validation, limitation et protection des secrets s’appliquent aux frontières.',
        'const utilisateur = await authentifier(req);\nconst commande = await depot.lirePourProprietaire(id, utilisateur.id);',
        'Teste accès anonyme, jeton expiré et commande d’un autre propriétaire.',
        'Faire confiance à un userId transmis dans le corps permet d’usurper une autorité.',
        documentTopics: [
          'https://www.rfc-editor.org/rfc/rfc9110.html#section-15.5.2',
          'https://www.rfc-editor.org/rfc/rfc9110.html#section-15.5.4',
        ],
        questions: [
          QuizQuestion(
            "Dans un test, authentifier(req) renvoie { id: 7 } et la commande demandée porte l’identifiant 42. Quel appel au dépôt correspond à lirePourProprietaire(id, utilisateur.id) ?",
            [
              "depot.lirePourProprietaire(7, 42)",
              "depot.lirePourProprietaire(42, 42)",
              "depot.lirePourProprietaire(42, 7)",
            ],
            2,
            "Le premier argument désigne la commande demandée. Le second désigne son propriétaire attendu, ici l’utilisateur 7 identifié par authentifier.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tâches, reprises et idempotence',
        'Une tâche peut être reçue plusieurs fois, parfois simultanément. Une vérification puis une écriture séparées laissent deux appelants appliquer le même effet. Le stockage doit imposer une clé unique et réserver cette clé dans la transaction qui applique l’effet ; un conflit relit le résultat déjà enregistré. Le reçu lie aussi la clé au contenu normalisé : réutiliser la même clé avec une autre demande est un conflit, pas le succès précédent. Pour un effet extérieur non transactionnel, conserve une intention durable puis traite-la avec une stratégie de reprise adaptée au destinataire.',
        '// Contrat du dépôt, à implémenter sur le moteur choisi :\nreturn depot.transaction(async tx => {\n  const precedent = await tx.lireOperation(cle);\n  if (precedent) return verifierMemeDemande(precedent, demande);\n  await tx.reserverCleUnique(cle);\n  const resultat = await appliquer(tx, demande);\n  await tx.terminerOperation(cle, demande, resultat);\n  return resultat;\n});\n// Traiter le conflit de clé unique et relire le résultat après commit.',
        'Traite un import rejoué après interruption avec bilan des lignes déjà appliquées.',
        'Une nouvelle tentative sans idempotence peut doubler une réservation ou un paiement simulé.',
        documentTopics: [
          'https://www.sqlite.org/lang_upsert.html#description',
          'https://www.sqlite.org/lang_transaction.html#transactions',
          'nodejs-manual-91a41de4e44996b86521-37',
        ],
        sections: [
          LessonSection(
            'Lier la clé et la demande',
            'Construis une représentation normalisée des seuls champs métier puis son empreinte. La contrainte unique porte sur propriétaire et clé. Dans la transaction, une opération déjà terminée avec la même empreinte retourne son ancien résultat ; avec une empreinte différente elle renvoie un conflit. Une tâche SQL locale peut appliquer son effet et terminer son état dans la même transaction. Un courriel, un paiement ou un autre effet distant n’y participe pas : conserve une intention durable et un protocole de déduplication avec ce destinataire.',
          ),
        ],
        questions: [
          QuizQuestion(
            'La même clé est rejouée avec une quantité différente. Quel résultat garde le contrat d’idempotence ?',
            [
              'Répondre conflit sans appliquer une seconde opération.',
              'Confirmer le résultat ancien sans vérifier le contenu.',
              'Créer une autre commande puis garder la même clé.',
            ],
            0,
            'Une clé identifie une demande donnée. Un contenu différent doit être refusé ; sinon le client peut croire que la nouvelle quantité a été appliquée.',
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et observabilité',
        'Les tests unitaires examinent les règles et les tests HTTP vérifient le contrat réel. Les logs structurés relient les événements d’une requête sans enregistrer les secrets.',
        'import test from "node:test";\nimport assert from "node:assert/strict";\ntest("quantité nulle refusée", () => assert.throws(() => valider(0)));',
        'Teste succès, frontières, dépendance en panne et arrêt durant une requête.',
        'Un log contenant un mot de passe ou un jeton crée une fuite durable hors du flux applicatif.',
        documentTopics: [
          'nodejs-manual-b052e451e4ebfba2666d-38',
          'nodejs-manual-ce6f42cc85505d126552-34',
        ],
        sections: [
          LessonSection(
            'Éviter un test positif par accident',
            'Dans commande.test.mjs, importe explicitement la fonction valider de ton module ou définis-la avant les tests. Si son nom est absent, une ReferenceError peut suffire à faire réussir un simple assert.throws. Choisis une erreur précise pour une quantité nulle, par exemple RangeError, et vérifie son type. Ajoute un test où 1 est accepté. Lance node --test commande.test.mjs puis retire temporairement le contrôle dans ta copie et vérifie que le test échoue pour la bonne raison.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le test « quantité nulle refusée » contient assert.throws(() => valider(0)). Après une modification, valider(0) renvoie false sans lever d’exception. Que devient le test ?",
            [
              "Il réussit, car false signifie que la quantité est refusée.",
              "Il réussit, car valider reçoit bien la valeur 0.",
              "Il échoue, car l’appel se termine sans exception.",
            ],
            2,
            "assert.throws attend une exception synchrone pendant l’appel de la fonction. Un retour normal, même avec la valeur false, fait échouer cette assertion.",
          ),
        ],
      ),
      ProfessionalModule(
        'Arrêt propre et déploiement',
        'Un service cesse d’accepter de nouvelles requêtes, termine le travail borné puis ferme ses dépendances. La fermeture est idempotente : plusieurs signaux partagent la même Promise et ne lancent pas deux nettoyages concurrents. Le délai de cinq secondes couvre la fermeture HTTP ET celle des dépendances. Si ce délai expire, le processus est arrêté avec un code d’échec ; ce dernier recours peut abandonner des écritures ou des journaux en attente et ne vaut jamais nettoyage réussi. Le timer reste actif après un refus de nettoyage et disparaît seulement quand toutes les fermetures ont réussi. Les connexions WebSocket demandent leur propre suivi. SIGINT permet le contrôle par Ctrl+C ; SIGTERM n’a pas les mêmes garanties sous Windows. Le build, les migrations et la restauration restent des essais séparés.',
        'let fermeture;\nfunction arreter() {\n  if (fermeture) return fermeture;\n  fermeture = (async () => {\n    const limite = setTimeout(() => {\n      try { serveur.closeAllConnections(); }\n      finally { process.exit(1); }\n    }, 5000);\n    await new Promise((ok, refus) => serveur.close(e => e ? refus(e) : ok()));\n    await fermerDependances();\n    // Annuler le délai seulement après un nettoyage entièrement réussi.\n    clearTimeout(limite);\n  })();\n  return fermeture;\n}\nfor (const signal of ["SIGINT", "SIGTERM"]) {\n  process.on(signal, () => { arreter().catch(() => { console.error("Arrêt échoué"); process.exitCode = 1; }); });\n}',
        'Livre le service avec vérification de santé, arrêt propre, sauvegarde et guide d’exploitation. Pour éprouver le délai global avant ton propre service, extrais le projet associé « Node — arrêt HTTP et dépendances », lis README.md, relève node --version puis lance node verifier.mjs depuis le dossier extrait. Prédis les quatre scénarios et conserve leurs fichiers d’état : normal, dépendance bloquée, dépendance refusée, réponse HTTP interminable. Le laboratoire utilise uniquement Node et la boucle locale, sans paquet npm. Il ne remplace pas tes essais de sauvegarde et de restauration.',
        'Tuer le processus sans politique de fermeture peut interrompre des écritures ou abandonner des tâches.',
        documentTopics: [
          'nodejs-manual-bc3cc42b5dc4ad86321b-17',
          'https://nodejs.org/docs/v24.24.0/api/process.html#processexitcode',
          'https://nodejs.org/docs/v24.24.0/api/process.html#processexitcode_1',
        ],
        sections: [
          LessonSection(
            'Prouver le nettoyage sur la plateforme',
            'Appelle directement la fonction arreter dans un test local avec une requête en cours et vérifie que deux appels partagent la même fermeture. Sous Unix, teste aussi SIGTERM depuis le gestionnaire prévu par l’exploitation. Sous Windows, process.kill avec SIGTERM peut terminer sans laisser exécuter le nettoyage ; un tel arrêt ne remplace pas le premier test. Conserve le délai maximal, les connexions actives et l’état durable des tâches à reprendre.',
          ),
          LessonSection(
            'Délai global et dernier recours',
            'process.exitCode choisit le code de la sortie naturelle ; il ne ferme ni un pool ni un intervalle qui maintient la boucle active. process.exit(1) termine explicitement le processus, même si fermerDependances ne résout jamais ou refuse en laissant des ressources actives. Exerce séparément nettoyage normal, dépendance bloquée, dépendance refusée et réponse HTTP qui ne finit pas. Vérifie le code de sortie du vrai processus enfant : zéro après succès, un après dépassement du délai. Le timer dépend encore de la boucle JavaScript ; un calcul synchrone qui la bloque exige une limite extérieure par le superviseur. Une sortie forcée ne prouve ni rollback ni sauvegarde : retrouve les tâches durables au redémarrage.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La fonction arreter() mémorise sa promesse dans fermeture et commence par if (fermeture) return fermeture. Que reçoit un deuxième appel pendant la fermeture HTTP ?",
            [
              "La même promesse de fermeture que le premier appel.",
              "Une nouvelle promesse qui relance le nettoyage en parallèle.",
              "Une promesse déjà résolue qui indique la fin du nettoyage.",
            ],
            0,
            "Le second appel retrouve la promesse enregistrée et la renvoie aussitôt. Les deux appels attendent ainsi la même opération de fermeture.",
          ),
          QuizQuestion(
            "Le délai global d’arrêt est de cinq secondes. La fermeture HTTP prend trois secondes, puis fermerDependances() reste en attente. Si la boucle événementielle est libre, quand le processus s’arrête-t-il ?",
            [
              "Au bout de trois secondes, dès la fermeture HTTP.",
              "Vers cinq secondes après le début de l’arrêt, avec le code 1.",
              "Vers huit secondes après le début de l’arrêt, avec le code 1.",
            ],
            1,
            "Le minuteur démarre avant la fermeture HTTP et couvre aussi les dépendances. Après trois secondes, il ne reste qu’environ deux secondes avant process.exit(1).",
          ),
        ],
      ),
    ],
  ),
  'django': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent Python, HTML, terminal, HTTP et SQLite avant Django. '
        'Python 3.12 dans un environnement virtuel, Django 5.2 avec correctif fixé, base de test isolée et navigateur. '
        'Utilise les vérifications de déploiement adaptées à la version choisie.',
    reference: 'https://docs.djangoproject.com/fr/5.2/',
    project: 'Service de réservation Django',
    requirements: [
      'Concevoir modèles, migrations, vues et formulaires cohérents.',
      'Appliquer validation, CSRF et autorisations par objet.',
      'Tester concurrence, requêtes ORM et erreurs des dépendances.',
      'Livrer tests, statiques, configuration de production et restauration.',
    ],
    modules: [
      ProfessionalModule(
        'Projet, applications et URL',
        'Un projet compose des applications aux responsabilités distinctes. La configuration d’URL associe chemins et vues ; les noms de routes évitent de dupliquer les chemins dans les templates.',
        'urlpatterns = [path("ateliers/", views.liste, name="ateliers")]\n# Dans un template : {% url "ateliers" %}',
        'Crée catalogue et détail dans une application dédiée avec noms de routes stables.',
        'Construire des URL en concaténant des chaînes disperse le contrat de navigation.',
        documentTopics: [
          'django-manual-4d3d2462455e34fad2c1',
          'django-manual-d42547b8695a76f1ffdd',
          'django-manual-0a024a2a13e75c0d0083',
        ],
        sections: [
          LessonSection(
            'Distinguer les fichiers Python et HTML',
            'Dans urls.py de l’application, importe path depuis django.urls et le module views de cette application. Définis liste dans views.py et raccorde les routes au projet avec include. Place la balise url dans le fichier HTML. Pour ce premier essai, utilise une liste en mémoire et une vue qui renvoie une réponse simple. Lance python manage.py runserver depuis le dossier de manage.py, puis compare le chemin nommé, le détail connu et une route absente. Change le chemin en gardant son nom et vérifie le lien généré.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans la configuration d’URL à la racine du site, le chemin ateliers/ devient catalogue/ et conserve name=\"ateliers\". Quel chemin produit désormais {% url \"ateliers\" %} dans le template ?",
            ["/ateliers/", "/ateliers/catalogue/", "/catalogue/"],
            2,
            "La balise url recherche la route par son nom. Comme ce nom reste ateliers, le template récupère automatiquement le nouveau chemin /catalogue/.",
          ),
        ],
      ),
      ProfessionalModule(
        'Modèles et migrations',
        'Un modèle décrit des champs et des contraintes ; une migration versionne leur évolution. Ici, actif sert aux filtres suivants et places représente un stock non négatif. PositiveIntegerField admet zéro ; la contrainte de base protège aussi les écritures qui contournent le formulaire. save et objects.create n’appellent pas full_clean automatiquement : utilise Form ou ModelForm pour normaliser les entrées, puis les contraintes comme dernier contrôle concurrent. Une migration de données définit des valeurs compatibles avant de durcir un schéma existant ; vérifie aussi le retour arrière.',
        'from django.db import models\n\nclass Atelier(models.Model):\n    titre = models.CharField(max_length=160)\n    actif = models.BooleanField(default=True)\n    places = models.PositiveIntegerField(default=0)\n    class Meta:\n        constraints = [models.CheckConstraint(condition=models.Q(places__gte=0), name="atelier_places_non_negatives")]',
        'Ajoute une contrainte et une migration de données testée sur une copie représentative.',
        'Modifier seulement le modèle ne modifie pas le schéma de la base déployée.',
        documentTopics: ['django-manual-a93852b47f8514cab599'],
        sections: [
          LessonSection(
            'Distinguer validation et contrainte',
            'Form.is_valid normalise et valide la demande. Model.full_clean peut vérifier explicitement une instance, mais Model.save ne l’appelle pas automatiquement. La contrainte SQL protège encore les écritures directes et la concurrence. Le modèle de réservation du projet ajoute une ForeignKey vers Atelier, une ForeignKey vers le propriétaire et une quantité positive ; les migrations doivent créer ces tables avant les essais du service.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le modèle Atelier définit places = models.PositiveIntegerField(default=0) et la contrainte places__gte=0. Peut-on enregistrer un atelier complet avec places égal à 0 ?",
            [
              "Oui, le champ et la contrainte acceptent tous deux zéro.",
              "Non, PositiveIntegerField exige une valeur d’au moins 1.",
              "Oui, uniquement si zéro provient de la valeur par défaut.",
            ],
            0,
            "PositiveIntegerField accepte zéro. La condition gte signifie « supérieur ou égal », donc la contrainte accepte aussi un stock nul.",
          ),
          QuizQuestion(
            "La contrainte de stock vient d’être ajoutée à Meta.constraints et aucune migration ne la décrit encore. Quelles commandes créent puis appliquent la migration ?",
            [
              "python manage.py migrate puis python manage.py makemigrations",
              "python manage.py makemigrations puis python manage.py migrate",
              "python manage.py makemigrations puis python manage.py check",
            ],
            1,
            "makemigrations décrit le changement du modèle dans un fichier de migration. migrate applique ensuite ce changement au schéma de la base.",
          ),
        ],
      ),
      ProfessionalModule(
        'ORM et requêtes',
        'Un QuerySet est généralement évalué à la consommation. Les relations peuvent créer des requêtes répétées ; select_related et prefetch_related répondent à des cas différents.',
        'ateliers = Atelier.objects.filter(actif=True).order_by("titre", "id")\n# Mesurer les requêtes avant d’optimiser les relations.',
        'Construis filtres et pagination déterministe puis mesure le nombre de requêtes.',
        'Accéder à une relation dans chaque ligne peut déclencher un problème N+1.',
        documentTopics: [
          'django-manual-6e1d06f82fd59bcadb13',
          'django-manual-ed2354fbb787fc51e694',
          'django-manual-dca7e1f1eb5ab85fce08',
        ],
        sections: [
          LessonSection(
            'Éprouver un tri à égalité',
            'Crée quatre ateliers actifs dont deux portent le même titre et un cinquième inactif. Découpe le résultat avec Paginator en pages de deux. En l’absence d’écriture entre les lectures, relève les identifiants des deux pages et vérifie que chacun des quatre actifs apparaît une fois. Le second critère id départage les titres égaux. Dans le test, mesure les requêtes pendant la lecture effective des objets, puis répète avec leurs relations.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La requête filter(actif=True).order_by('titre', 'id') trouve deux ateliers actifs intitulés « Web », d’identifiants 18 et 7. Dans quel ordre apparaissent-ils ?",
            [
              "18 puis 7, car le second critère est décroissant.",
              "7 puis 18, car l’identifiant départage les titres identiques.",
              "Dans un ordre indéterminé, car les deux titres sont identiques.",
            ],
            1,
            "Django trie d’abord par titre, puis par id croissant à titre égal. Ce second critère unique stabilise l’ordre pour la pagination.",
          ),
        ],
      ),
      ProfessionalModule(
        'Vues et templates',
        'La vue adapte une requête au cas d’usage ; le template présente des données. L’échappement automatique protège certains contextes HTML mais ne remplace pas toutes les règles de sortie.',
        'def liste(request):\n    ateliers = Atelier.objects.filter(actif=True)\n    return render(request, "ateliers/liste.html", {"ateliers": ateliers})',
        'Crée liste, détail, état vide et page absente avec titres et liens accessibles.',
        'Marquer une entrée externe comme sûre désactive une protection utile de l’échappement.',
        documentTopics: [
          'django-manual-e4c5a3c42bc3f86cbd56',
          'django-manual-14fe5e62d7314767b6c0',
        ],
        questions: [
          QuizQuestion(
            "La vue appelle render(request, 'ateliers/liste.html', {'ateliers': ateliers}). Quelle boucle du template parcourt précisément la collection transmise par la vue ?",
            [
              "{% for atelier in liste %}",
              "{% for atelier in request.ateliers %}",
              "{% for atelier in ateliers %}",
            ],
            2,
            "Le dictionnaire passé à render définit le contexte du template. Sa clé ateliers fournit le nom à utiliser pour parcourir la collection.",
          ),
        ],
      ),
      ProfessionalModule(
        'Formulaires et validation',
        'Un formulaire normalise les champs et produit des erreurs structurées. La validation métier multi-champs complète les contraintes des champs et de la base.',
        'form = ReservationForm(request.POST if request.method == "POST" else None)\nif request.method == "POST" and form.is_valid():\n    reserver(form.cleaned_data)\n# Un POST vide reste lié et produit les erreurs required du formulaire.',
        'Réalise une réservation avec erreurs reliées aux champs et redirection après succès.',
        'Lire directement request.POST après validation peut contourner les valeurs normalisées de cleaned_data.',
        documentTopics: ['django-manual-116c943b1556c01bc14a'],
        sections: [
          LessonSection(
            'Un POST vide n’est pas une visite GET',
            'request.POST peut être un dictionnaire vide. Avec request.POST or None, sa valeur fausse deviendrait None et le formulaire serait non lié : ses erreurs required ne seraient pas celles d’une demande reçue. Choisis les données à partir de request.method, puis vérifie is_bound, is_valid et les erreurs pour un POST sans clé. Au succès, utilise cleaned_data puis une redirection vers une consultation GET ; cette redirection ne garantit pas l’idempotence de deux soumissions distinctes.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Un POST sans aucun champ arrive. Quelle construction conserve son statut de formulaire lié ?',
            [
              'ReservationForm(request.POST or None)',
              'ReservationForm(request.POST if request.method == "POST" else None)',
              'ReservationForm() dans les deux méthodes',
            ],
            1,
            'Un dictionnaire vide est une donnée reçue. Le choix sur la méthode lie le POST vide et permet d’afficher ses erreurs de champs obligatoires.',
          ),
        ],
      ),
      ProfessionalModule(
        'Sessions et droits par objet',
        'L’utilisateur authentifié n’a pas automatiquement accès à tous les objets. Les lectures et mutations doivent limiter leur ensemble aux ressources autorisées.',
        '@login_required\ndef detail(request, pk):\n    commande = get_object_or_404(Commande, pk=pk, proprietaire=request.user)\n    return render(request, "detail.html", {"commande": commande})',
        'Teste anonyme, propriétaire et autre utilisateur sur les mêmes identifiants.',
        'Un décorateur de connexion seul ne vérifie pas la propriété de la ressource.',
        documentTopics: [
          'django-manual-491ec8441a31df55e897',
          'django-manual-14fe5e62d7314767b6c0',
        ],
        questions: [
          QuizQuestion(
            "La vue appelle get_object_or_404(Commande, pk=pk, proprietaire=request.user). L’utilisateur est connecté, mais aucune commande ne satisfait les deux critères. Quel statut HTTP reçoit-il ?",
            [
              "404, car la recherche ne trouve aucune commande correspondante.",
              "302, car login_required le redirige vers la connexion.",
              "200, car le template reçoit une commande de valeur None.",
            ],
            0,
            "La recherche combine la clé primaire et le propriétaire. Si aucun objet ne correspond, get_object_or_404 lève Http404 avant le rendu du template.",
          ),
        ],
      ),
      ProfessionalModule(
        'Transactions et tâches',
        'atomic regroupe les écritures mais ne choisit pas la règle métier. select_for_update verrouille des lignes sur les moteurs compatibles, sans effet sous SQLite : ne déduis pas une protection de stock de sa présence. L’exemple fait une mise à jour conditionnelle : la base décrémente seulement si places est encore suffisant, et le nombre de lignes modifiées décide du succès. F("places") lit la valeur en base au moment de cette instruction. La création de Reservation appartient à la même transaction ; son échec annule le débit. Place une notification après commit ; on_commit évite une annonce avant validation mais ne garantit ni livraison ni reprise durable de cette notification.',
        'from django.db import transaction\nfrom django.db.models import F\n\ndef reserver(pk, utilisateur, quantite):\n    if type(quantite) is not int or quantite < 1:\n        raise ValueError("Quantité entière positive attendue")\n    with transaction.atomic():\n        modifiees = Atelier.objects.filter(pk=pk, actif=True, places__gte=quantite).update(places=F("places") - quantite)\n        if modifiees != 1:\n            raise ValueError("Atelier absent ou places insuffisantes")\n        reservation = Reservation.objects.create(atelier_id=pk, proprietaire=utilisateur, quantite=quantite)\n    return reservation\n# Reservation est le modèle du projet : atelier, proprietaire et quantite.',
        'Simule deux réservations simultanées et un échec de notification après l’écriture. Après les modules modèles et migrations, formulaires, sessions et droits, transactions et tests, aborde la leçon « Annuler sa réservation et reprendre une tâche après erreur » et ses rappels locaux avant le projet django-cancellation. L’Outbox y est expliquée comme une tâche conservée en base avec la transition ; ce prolongement ne remplace pas les deux réservations de cet atelier. Extrais le ZIP cours-20261209-web-backend.zip dans un dossier neuf, lis LIRE-MOI.md puis evidence/course-finish-20261209/acceleration/web-backend/projects/django-cancellation/README.md. Depuis ce dossier de projet, avec un Python disposant de Django 5.2, prépare BACKEND_LAB_SECRET, une BACKEND_LAB_TEST_DATABASE neuve et BACKEND_LAB_STATE_DIR selon LIRE-MOI.md ; lance python -B manage.py test bookings --noinput --verbosity 2. Construis ton annulation avant de comparer au service livré. Avec les contrôles CSRF activés dans le client de test, vérifie succès, rejeu sans seconde restitution, tiers avec CSRF valide refusé et CSRF absent refusé, puis une panne entre restitution du stock et création de la tâche : réservation, stock et Outbox doivent revenir à leur état initial. Deux connexions ne doivent restituer les places qu’une fois ; relève le refus 503 sous verrou puis la réussite après libération. Provoque aussi une erreur du traitement local : aucun reçu ni marqueur done validé, puis un seul reçu SQL après reprise. Conserve attendu, obtenu, commandes, versions et états avant/après. Le client traverse les middlewares, sans serveur réseau ; SQLite ne fournit pas SELECT FOR UPDATE et ce reçu local ne prouve pas une livraison de notification distante.',
        'Envoyer un message avant la validation de transaction peut annoncer une opération finalement annulée.',
        documentTopics: [
          'django-manual-05ecc2ff670342387c2b',
          'django-manual-a4a654e1c56aca306e68',
        ],
        sections: [
          LessonSection(
            'Éprouver stock et rollback',
            'Sur la base de test, crée une dernière place et démarre deux connexions : exactement une réservation doit réussir et le stock final doit être zéro. Un refus temporaire de verrou reste un refus visible, jamais une confirmation. Injecte ensuite une erreur lors de la création de Reservation après le débit : le stock doit revenir à sa valeur précédente. Pour tester select_for_update sur un moteur compatible, utilise TransactionTestCase et ce moteur ; TestCase masque certains usages hors transaction et SQLite ne fournit pas ce verrou.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Le cours utilise SQLite. Que garantit select_for_update dans cet environnement ?',
            [
              'Le même verrou de ligne que PostgreSQL.',
              'Aucun verrou FOR UPDATE ; le contrat doit utiliser une autre protection et ses essais.',
              'L’arrêt automatique de tous les autres processus Django.',
            ],
            1,
            'SQLite n’ajoute pas SELECT FOR UPDATE. Le projet utilise une mise à jour conditionnelle avec contrainte et transaction, puis vérifie le résultat avec des connexions séparées.',
          ),
          QuizQuestion(
            'Un callback on_commit échoue après validation de la transaction. Le débit est-il annulé ?',
            [
              'Oui, tous les callbacks appartiennent encore à la transaction.',
              'Non : prévoir une reprise durable de cet effet si elle est requise.',
              'Oui, si le callback imprime une erreur.',
            ],
            1,
            'Le callback intervient après commit. Son échec ne défait pas les écritures validées ; une intention durable et une reprise sont nécessaires pour les effets importants.',
          ),
        ],
      ),
      ProfessionalModule(
        'API et fichiers',
        'Une API expose un contrat de données distinct des objets internes. Les fichiers reçus demandent limites, validation et stockage séparé du code exécutable.',
        'return JsonResponse({"id": atelier.id, "titre": atelier.titre})\n# Valider les paramètres et limiter les champs exposés.',
        'Ajoute une API paginée et un import borné avec rapport des erreurs.',
        'Sérialiser tous les champs d’un modèle peut exposer des informations qui n’appartiennent pas au contrat public.',
        documentTopics: [
          'django-manual-edf1ae0ba4e7062884f9',
          'django-manual-917b4b9673355163fc3a',
        ],
        questions: [
          QuizQuestion(
            "L’atelier 12 s’intitule « Web », est actif et possède cinq places. Quel corps JSON produit JsonResponse({'id': atelier.id, 'titre': atelier.titre}) ?",
            [
              "[{\"id\": 12, \"titre\": \"Web\"}]",
              "{\"id\": 12, \"titre\": \"Web\"}",
              "{\"id\": 12, \"titre\": \"Web\", \"actif\": true, \"places\": 5}",
            ],
            1,
            "JsonResponse sérialise le dictionnaire fourni. Il contient exactement les clés id et titre, ce qui fixe les champs de la réponse publique.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et diagnostics Django',
        'Le client de test vérifie vues, sessions et formulaires sur une base isolée. Les assertions de requêtes rendent visibles des régressions de performance.',
        'response = self.client.get(reverse("ateliers"))\nself.assertEqual(response.status_code, 200)\nself.assertContains(response, "Ateliers")',
        'Teste droits, validation, migrations et conflits puis réduis une requête lente.',
        'Un test de modèle seul ne prouve pas que les autorisations d’une vue sont correctes.',
        documentTopics: [
          'django-manual-d40593acbe8890482ba2',
          'django-manual-daec4e5340d0ceb5d526',
          'https://docs.djangoproject.com/fr/5.2/topics/testing/tools/#django.test.TransactionTestCase.assertNumQueries',
        ],
        questions: [
          QuizQuestion(
            "Le client de test obtient une réponse 200 dont le seul texte est « Catalogue ». Que donnent assertEqual(response.status_code, 200) puis assertContains(response, 'Ateliers') ?",
            [
              "Les deux assertions réussissent puisque la réponse a le statut 200.",
              "La première échoue et interrompt le test avant la seconde.",
              "La première réussit et la seconde échoue sur le texte manquant.",
            ],
            2,
            "Le statut attendu est bien 200. assertContains vérifie aussi la présence du texte demandé dans la réponse et « Ateliers » en est absent.",
          ),
        ],
      ),
      ProfessionalModule(
        'Déploiement et exploitation Django',
        'DEBUG, hôtes, secrets, statiques, HTTPS et serveur applicatif demandent une configuration de production. La restauration des données doit être essayée avant un incident.',
        'python manage.py check --deploy\npython manage.py migrate\npython manage.py collectstatic --noinput',
        'Livre le service avec configuration séparée, migrations vérifiées, logs et essai de restauration.',
        'Utiliser le serveur de développement comme configuration finale ne fournit pas les garanties attendues en production.',
        documentTopics: [
          'django-manual-405299a80f77779a5659',
          'django-manual-139870dbd0dfc709cc3e',
          'django-manual-ed7a96814e7b3197567b',
          'django-manual-1b28200ba0b7e8d0b516',
          'django-manual-62dda9030a58c053da7f',
        ],
        sections: [
          LessonSection(
            'Vérifier l’export hors de la base de départ',
            'Les points de suspension de la commande abrégée signalent un argument à choisir. Si ton application se nomme ateliers, remplace-les par ateliers et inclus aussi les données liées nécessaires à la restauration. Dans un environnement de test distinct, applique les migrations, lance python manage.py loaddata sauvegarde.json et vérifie le nombre de lignes, les accents et les liens vers les objets associés. Indique dans le carnet les données que cet export ne contient pas.',
          ),
          LessonSection(
            'Sauvegarder puis restaurer les vrais octets',
            'Conserve la version des migrations avec la sauvegarde des données. Sous Windows, fixe UTF-8 pour dumpdata, par exemple python -X utf8 manage.py dumpdata ... --output sauvegarde.json, puis reconstruis un schéma isolé et lance loaddata. Relis un titre accentué et les relations : un export créé sans erreur peut encore être illisible à la restauration si l’encodage système a été utilisé. La restauration doit être effectuée sur une base de test, sans effacer celle de l’atelier.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Les migrations sont appliquées. Quelle commande rassemble les fichiers statiques des applications dans STATIC_ROOT en vue de leur publication ?",
            [
              "python manage.py collectstatic --noinput",
              "python manage.py check --deploy",
              "python manage.py migrate --noinput",
            ],
            0,
            "collectstatic rassemble les fichiers statiques dans le répertoire de destination. L’option --noinput permet d’exécuter la commande sans question interactive.",
          ),
          QuizQuestion(
            "Une sauvegarde dumpdata contient l’atelier « Théâtre » et ses réservations. Quel essai vérifie à la fois la restauration du texte accentué et celle des relations ?",
            [
              "Contrôler le code de sortie de dumpdata et la taille du fichier obtenu.",
              "Charger le fichier avec loaddata sur une base de test migrée, puis relire le titre et les réservations associées.",
              "Rejouer les migrations sur une base vide, puis vérifier la présence des tables.",
            ],
            1,
            "La relecture après import permet de comparer le titre et les liens aux données attendues. Elle vérifie concrètement que la sauvegarde est exploitable.",
          ),
        ],
      ),
    ],
  ),
  'aspnet-core': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent terminal, C#, HTML et HTTP. SDK .NET 10 requis pour construire les exemples ASP.NET Core 10 ; dotnet --list-sdks vérifie sa présence, un runtime seul ne suffit pas. '
        'EF Core et son fournisseur SQL doivent être fixés dans leurs versions compatibles, avec base isolée et client HTTP. '
        'Les commandes et packages doivent être consignés dans le dépôt.',
    reference: 'https://learn.microsoft.com/aspnet/core/',
    project: 'API de réservations ASP.NET Core',
    requirements: [
      'Concevoir endpoints, validation et erreurs HTTP cohérentes.',
      'Appliquer injection, transactions, autorisation et contrôle de concurrence.',
      'Tester API et persistance sur des dépendances isolées.',
      'Livrer configuration, migrations, observabilité et arrêt propre.',
    ],
    modules: [
      ProfessionalModule(
        'Hôte et pipeline HTTP',
        'Le pipeline ordonne les middlewares ; leur ordre influence routage, erreurs et sécurité. L’hôte compose configuration, services et cycle de vie.',
        'var builder = WebApplication.CreateBuilder(args);\nvar app = builder.Build();\napp.MapGet("/sante", () => Results.Ok(new { status = "ok" }));\napp.Run();',
        'Crée un service minimal et trace le passage d’une requête dans le pipeline.',
        'Un middleware placé après un traitement terminal ne voit pas la requête attendue.',
        documentTopics: [
          'aspnet-manual-2dcc967879d9d50c78ad',
          'aspnet-manual-635bde51841d81840b03',
        ],
        sections: [
          LessonSection(
            'Observer une requête jusqu’à la réponse',
            'Dans un terminal équipé du SDK .NET 10, lance dotnet new web -n Atelier puis ouvre le dossier Atelier. Remplace le contenu de Program.cs par l’exemple et lance dotnet run. Depuis l’adresse locale indiquée, demande /sante puis un chemin absent. Compare les statuts 200 et 404 et le corps de la première réponse. Pour tracer le trajet, ajoute avant le point de terminaison un middleware qui journalise le chemin avant l’appel au suivant et le statut à son retour.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un middleware répond sur /sante sans appeler le middleware suivant. Le composant de journalisation vient juste après lui dans le pipeline. Quelle trace produit-il pour cette requête ?",
            [
              "Une trace avant la génération de la réponse.",
              "Aucune trace, car la requête ne lui parvient pas.",
              "Une trace au retour de la réponse uniquement.",
            ],
            1,
            "Le premier middleware termine le traitement sans appeler la suite du pipeline. Pour observer cette requête, le composant de journalisation doit intervenir plus tôt.",
          ),
        ],
      ),
      ProfessionalModule(
        'Injection et durées de vie',
        'Transient, scoped et singleton définissent différentes durées de vie. Une dépendance scoped ne doit pas être capturée durablement par un singleton.',
        'builder.Services.AddScoped<ICommandes, CommandesService>();\n// Les dépendances d’une requête sont résolues dans sa portée.',
        'Injecte dépôt et horloge puis vérifie le partage d’instances par requête.',
        'Capturer un contexte de données dans un singleton mélange les états de requêtes concurrentes.',
        documentTopics: ['aspnet-manual-569964cbc036d1ea96b0'],
        sections: [
          LessonSection(
            'Comprendre interface et durée de vie',
            'Une interface C# décrit les méthodes promises par un service ; la classe fournit leur implémentation. AddScoped associe ici le contrat à cette classe dans une portée de requête. Transient crée une instance à chaque résolution ; singleton partage une instance pour la vie de l’application et exige une conception concurrente adaptée. Un middleware classique vivant longtemps reçoit son service scoped dans InvokeAsync, pas dans son constructeur ; un service de fond ouvre une portée à chaque unité de travail.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Un singleton conserve un DbContext scoped reçu à sa création. Quel défaut faut-il corriger ?',
            [
              'La durée de vie du contexte devient celle du singleton et mélange les requêtes.',
              'La base devient automatiquement en lecture seule.',
              'AddScoped impose une copie complète de la base par appel.',
            ],
            0,
            'Le singleton capture une dépendance prévue pour une portée courte. Le contexte doit être résolu dans une portée appropriée et ne pas être partagé entre opérations concurrentes.',
          ),
        ],
      ),
      ProfessionalModule(
        'Endpoints et contrats',
        'Les modèles publics d’entrée et sortie doivent exprimer le contrat HTTP sans exposer directement toute la persistance. Les statuts rendent les résultats distinguables.',
        'app.MapGet("/ateliers/{id:int}", async (int id, IDepot depot) =>\n    await depot.Lire(id) is { } a ? Results.Ok(a) : Results.NotFound());',
        'Définis lecture, création et annulation avec exemples de succès et d’échec.',
        'Renvoyer toujours le même statut rend les erreurs métier invisibles pour le client.',
        documentTopics: [
          'aspnet-manual-ebe0c3d731fce376be84',
          'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/responses?view=aspnetcore-10.0#iresult-return-values',
        ],
        sections: [
          LessonSection(
            'Préparer une lecture de détail',
            'Enregistre une implémentation de IDepot auprès des services avant Build. Pour le premier essai, Lire peut renvoyer une tâche qui fournit un objet public pour 1 et une valeur nulle pour 2. Le motif is { } a capture le résultat présent. Compare /ateliers/1, /ateliers/2 et /ateliers/abc en relevant aussi les appels au dépôt. Pour abc, la contrainte int écarte cette route avant la lecture. Pour 2, la lecture a lieu et ne trouve rien.',
          ),
        ],
        questions: [
          QuizQuestion(
            "GET /ateliers/12 correspond à la route /ateliers/{id:int}. Le dépôt renvoie null et le gestionnaire choisit entre Results.Ok(a) et Results.NotFound(). Quel résultat reçoit le client ?",
            [
              "Un statut 200 avec une valeur nulle.",
              "Un statut 400 pour un identifiant invalide.",
              "Un statut 404 pour un atelier introuvable.",
            ],
            2,
            "12 satisfait la contrainte de route int. Comme le dépôt ne trouve aucun atelier, le gestionnaire renvoie Results.NotFound(), qui produit le statut 404.",
          ),
        ],
      ),
      ProfessionalModule(
        'Validation et erreurs',
        'La liaison des paramètres ne suffit pas à toutes les règles métier. Une réponse d’erreur structurée doit rester utile sans dévoiler la pile ou les secrets.',
        'if (demande.Quantite < 1)\n    return Results.ValidationProblem(new Dictionary<string, string[]> { ["quantite"] = ["Au moins une place"] });',
        'Valide formes, bornes et règles multi-champs puis teste les messages publics.',
        'Exposer les exceptions internes en production révèle la structure et parfois les données du service.',
        documentTopics: [
          'aspnet-manual-04b27acda8e26a639990',
          'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/responses?view=aspnetcore-10.0#problem-and-validationproblem',
        ],
        questions: [
          QuizQuestion(
            "Le modèle reçu contient Quantite = 0. Pour Quantite < 1, le gestionnaire renvoie Results.ValidationProblem avec l’entrée [\"quantite\"] = [\"Au moins une place\"]. Quel résultat le client peut-il exploiter ?",
            [
              "Une réponse 400 avec le message associé au champ quantite.",
              "Une réponse 200 avec la quantité automatiquement corrigée à 1.",
              "Une réponse 409 avec un message de conflit de stock.",
            ],
            0,
            "La valeur 0 déclenche la règle de validation. Par défaut, ValidationProblem produit un statut 400 et regroupe les messages par nom de champ.",
          ),
        ],
      ),
      ProfessionalModule(
        'EF Core et migrations',
        'Le contexte suit les entités et applique les changements. Les migrations versionnent le schéma ; les requêtes doivent sélectionner les données nécessaires et traiter les relations.',
        'var ateliers = await db.Ateliers.AsNoTracking()\n    .Where(a => a.Actif).Select(a => new { a.Id, a.Titre }).ToListAsync(ct);',
        'Crée schéma, migration et requête paginée puis mesure les accès à la base.',
        'Charger toutes les entités pour filtrer en mémoire gaspille ressources et peut exposer des données.',
        documentTopics: [
          'https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/#create-your-first-migration',
          'https://learn.microsoft.com/en-us/ef/core/performance/efficient-querying#project-only-properties-you-need',
        ],
        sections: [
          LessonSection(
            'Séparer migration et lecture',
            'Travaille avec un fournisseur relationnel et des outils EF Core 10 compatibles, dans un projet qui déclare son DbContext et le modèle Atelier. Depuis le projet configuré avec les outils de conception, lance dotnet ef migrations add InitialCreate pour le premier schéma. Relis le fichier produit avant dotnet ef database update sur la base d’essai. Le fragment attend db, le contexte, et ct, le jeton d’annulation. Pour la pagination, ajoute un ordre unique avant Skip et Take. Observe les colonnes du SQL produit et compare deux pages successives.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La requête EF Core utilise AsNoTracking().Where(a => a.Actif).Select(a => new { a.Id, a.Titre }).ToListAsync(ct). Quelle partie limite les champs du résultat à Id et Titre ?",
            [
              "AsNoTracking()",
              "Where(a => a.Actif)",
              "Select(a => new { a.Id, a.Titre })",
            ],
            2,
            "Select définit les valeurs à projeter pour chaque atelier. Where filtre les lignes actives et AsNoTracking concerne le suivi des entités.",
          ),
        ],
      ),
      ProfessionalModule(
        'Transactions et concurrence',
        'Une transaction protège plusieurs écritures ; un jeton de concurrence détecte une mise à jour fondée sur un état devenu obsolète. La politique de conflit doit être explicite.',
        'await using var tx = await db.Database.BeginTransactionAsync(ct);\nawait AppliquerReservation(db, demande, ct);\nawait tx.CommitAsync(ct);',
        'Teste le dernier siège réservé simultanément et une annulation pendant le traitement.',
        'Une transaction seule ne choisit pas automatiquement la bonne règle métier en cas de conflit.',
        documentTopics: [
          'https://learn.microsoft.com/en-us/ef/core/saving/transactions#controlling-transactions',
          'https://learn.microsoft.com/en-us/ef/core/saving/concurrency#optimistic-concurrency',
        ],
        sections: [
          LessonSection(
            'Vérifier le moment de la sauvegarde',
            'AppliquerReservation est une méthode du projet à écrire. Si elle modifie des entités suivies, elle doit appeler SaveChangesAsync dans la transaction avant CommitAsync. Lancer la validation de la transaction ne sauvegarde pas automatiquement les modifications en mémoire. Avec deux contextes distincts, vérifie une seule confirmation pour le dernier siège, puis relis le stock depuis un nouveau contexte. Essaie aussi une interruption avant validation et vérifie l’état effectivement conservé.',
          ),
          LessonSection(
            'Contrat du dernier siège',
            'Deux requêtes lisant le même stock peuvent calculer chacune une réservation acceptable. La base doit départager leurs écritures : mise à jour conditionnelle sur le stock restant, ou jeton de concurrence vérifié lors de SaveChanges selon le modèle choisi. Un conflit provoque une reprise bornée ou une réponse 409, jamais une confirmation inventée. Chaque DbContext appartient à sa portée et ne doit pas être utilisé simultanément par plusieurs tâches.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux réservations lisent le même dernier siège. La première écriture modifie le jeton de concurrence du stock. Que doit détecter EF Core quand la seconde tente d’enregistrer avec le jeton initial ?",
            [
              "Un conflit de concurrence à traiter avant de confirmer la réservation.",
              "Un succès, puisque les deux lectures indiquaient une place libre.",
              "Une annulation automatique de la première réservation déjà validée.",
            ],
            0,
            "Le jeton initial ne correspond plus à la ligne en base. La seconde mise à jour ne touche aucune ligne et EF Core signale le conflit à l’enregistrement.",
          ),
          QuizQuestion(
            "Une transaction EF Core contient la diminution du stock et la création d’une réservation. La seconde écriture échoue et la transaction est annulée. Quel état doit subsister en base ?",
            [
              "Le stock diminué et aucune nouvelle réservation.",
              "Le stock initial et aucune nouvelle réservation.",
              "Le stock initial et une réservation partiellement créée.",
            ],
            1,
            "L’annulation de la transaction défait les écritures réalisées dans cette transaction, y compris la diminution du stock effectuée avant l’échec.",
          ),
        ],
      ),
      ProfessionalModule(
        'Identité et autorisation',
        'L’authentification construit l’identité ; des politiques et contrôles par objet décident les droits. La présence d’un identifiant dans une URL n’autorise pas sa lecture.',
        'app.MapGet("/mes-commandes", LireMesCommandes).RequireAuthorization();\n// Le service limite aussi la requête à l’utilisateur courant.',
        'Teste absence de session, droits insuffisants et accès à l’objet d’un autre utilisateur. Aborde ensuite le projet aspnet-orders avec la leçon « Autoriser l’objet chargé et vérifier la révision à l’écriture », après injection, transactions et concurrence, identité et droits, asynchronisme et tests d’intégration, puis ses rappels locaux sur record, claim, CancellationToken et lock. Ce complément attend ces explications avant son assemblage. Extrais le ZIP cours-20261209-web-backend.zip dans un dossier neuf, lis LIRE-MOI.md puis evidence/course-finish-20261209/acceleration/web-backend/projects/aspnet-orders/README.md. Dans ce dossier de projet, avec le SDK .NET 10 et ses packs disponibles, lance successivement dotnet restore --configfile NuGet.Config, dotnet build --no-restore puis dotnet run --no-build -- --contract, en poursuivant seulement après réussite. Construis la règle avant de lire la référence : autoriser la ressource chargée, puis recontrôler propriétaire et révision au dépôt. Vérifie annulation normale, tiers refusé avec objet et stock inchangés, révision négative refusée et annulation du traitement avant mutation sans effet. Deux appels à la révision 0 doivent donner un succès et un conflit ; exige révision finale 1, stock rendu de 0 à 2 et rejeu à la révision courante sans nouvelle restitution. Une réponse perdue après mutation ne restaure pas l’état. Conserve attendu, obtenu, commandes, versions et sorties ; vérifie aussi séparément identité et droits dans le pipeline HTTP décrit au README, car --contract ne teste que le dépôt. Ce dépôt mémoire dans un processus perd ses données au redémarrage ; EF Core, migrations et transactions persistantes du fil rouge restent à réaliser sur une vraie base.',
        'Un endpoint authentifié peut encore souffrir d’un défaut d’autorisation par objet.',
        documentTopics: [
          'aspnet-manual-10474e7de6f97f097d75',
          'aspnet-manual-72486922fd2b7fba94c3',
        ],
        sections: [
          LessonSection(
            'Identité et ressource sont deux décisions',
            'L’authentification construit l’identité de l’appelant. Une politique vérifie ensuite un droit et, pour une réservation privée, le service limite aussi l’objet à son propriétaire. UseAuthentication précède UseAuthorization dans un pipeline explicite ; configurer l’authentification seul ne protège pas automatiquement tous les endpoints. Vérifie sans session, avec propriétaire puis avec autre compte, y compris un appel direct sans passer par l’interface.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Sur /mes-commandes, le compte 7 est connecté. Le dépôt contient deux commandes du compte 7 et une du compte 8. Quel résultat respecte le contrat de LireMesCommandes ?",
            [
              "Les trois commandes, puisque RequireAuthorization a accepté la requête.",
              "La dernière commande du compte 7, puisque l’identité est unique.",
              "Les deux commandes dont le propriétaire est le compte 7.",
            ],
            2,
            "Le service filtre les commandes selon l’identité courante. Les deux lignes du compte 7 satisfont ce critère.",
          ),
        ],
      ),
      ProfessionalModule(
        'Asynchronisme et services de fond',
        'Les opérations asynchrones doivent transmettre le CancellationToken. Un service de fond gère reprises, portée des dépendances et arrêt sans abandon silencieux du travail.',
        'protected override async Task ExecuteAsync(CancellationToken stop) {\n    while (!stop.IsCancellationRequested) await TraiterUneTache(stop);\n}',
        'Construis une tâche idempotente avec annulation, délai maximal et reprise.',
        'Lancer une tâche détachée depuis une requête ne garantit pas sa survie ni la durée de vie de ses dépendances.',
        documentTopics: [
          'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/host/hosted-services?view=aspnetcore-10.0#backgroundservice-base-class',
          'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/host/hosted-services?view=aspnetcore-10.0#consuming-a-scoped-service-in-a-background-task',
        ],
        sections: [
          LessonSection(
            'Préparer l’attente et l’arrêt',
            'Place la méthode dans une classe dérivée de BackgroundService et enregistre le service avec AddHostedService avant Build. Définis TraiterUneTache pour attendre une entrée de la file quand celle-ci est vide et transmets stop à cette attente. Un retour immédiat en boucle peut monopoliser le processeur. Pour un dépôt scoped, crée une portée par tâche. Compare l’arrêt pendant l’attente, une tâche terminée et une reprise portant la même clé. Relis le nombre d’effets conservés.',
          ),
        ],
        questions: [
          QuizQuestion(
            "ExecuteAsync(CancellationToken stop) vérifie déjà stop.IsCancellationRequested avant chaque tour de boucle. Pourquoi transmettre aussi stop à TraiterUneTache(stop) ?",
            [
              "Pour que la tâche en cours puisse réagir à une demande d’arrêt.",
              "Pour lancer le tour suivant avant que la tâche actuelle soit terminée.",
              "Pour que l’hôte relance automatiquement une tâche interrompue.",
            ],
            0,
            "Le test de la boucle intervient entre deux tâches. Transmettre le jeton permet aux opérations en cours qui le prennent en charge de réagir pendant leur exécution.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests d’intégration et logs',
        'Une fabrique d’application de test permet de vérifier le contrat HTTP avec configuration isolée. Les logs structurés doivent porter des identifiants de diagnostic sans secrets.',
        'var response = await client.GetAsync("/sante");\nAssert.Equal(HttpStatusCode.OK, response.StatusCode);',
        'Teste endpoints, droits, validation et panne de dépôt dans une application de test.',
        'Un fournisseur mémoire ne reproduit pas toujours les contraintes d’un vrai moteur SQL.',
        documentTopics: ['aspnet-manual-4bbdcba35f493dffe146'],
        questions: [
          QuizQuestion(
            'Un test avec stockage mémoire passe, mais une clé étrangère est refusée en SQLite. Quel essai manque ?',
            [
              'Un test d’intégration sur le véritable fournisseur SQL et son schéma.',
              'Un second test qui recompte seulement les méthodes de la classe.',
              'Un changement du statut attendu en 200 dans tous les cas.',
            ],
            0,
            'Le fournisseur mémoire ne reproduit pas nécessairement contraintes, transactions et traductions SQL. Le contrat de persistance doit être testé avec le moteur retenu.',
          ),
        ],
      ),
      ProfessionalModule(
        'Publication et exploitation .NET',
        'La publication produit l’application attendue pour un runtime choisi. Configuration, migrations, santé, logs et restauration font partie du livrable.',
        'dotnet test\ndotnet publish -c Release',
        'Livre le service sur un environnement propre avec guide de configuration et procédure de retour arrière.',
        'Un secret stocké dans un fichier commité reste exposé même si son nom contient Development.',
        documentTopics: [
          'aspnet-manual-a8e5264becc551894f6b',
          'aspnet-manual-21faa6101799e51d8720',
        ],
        questions: [
          QuizQuestion(
            "Après dotnet test, quelle commande prépare le dossier de publication du service avec la configuration Release pour le déploiement ?",
            [
              "dotnet build -c Release",
              "dotnet publish -c Release",
              "dotnet run -c Release",
            ],
            1,
            "dotnet publish rassemble l’application et les fichiers nécessaires à son exécution dans le dossier de publication. L’option -c Release choisit la configuration de compilation.",
          ),
        ],
      ),
    ],
  ),
};
