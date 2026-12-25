part of '../catalog.dart';

// Coordination integration of the frozen Web v3 package.
const _webV3Proposals = <String, List<Lesson>>{
  'html': [
    Lesson(
      id: r'''html-deep-v3-server-feedback''',
      title: r'''Retrouver sa saisie après un refus du serveur''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Un navigateur envoie une requête au serveur, puis reçoit un statut, des en-têtes et un contenu. action désigne l’adresse de traitement ; method="post" place les couples name/valeur dans le corps, ici encodé en application/x-www-form-urlencoded. required et step améliorent la saisie, mais le serveur doit vérifier aussi une demande envoyée par un autre client. Dans ce projet, la quantité 1.5 est une donnée lisible mais refusée : 422 accompagne une nouvelle page HTML. Son titre d’onglet et son h1 annoncent le problème. Un résumé avant le formulaire décrit la correction et chaque lien vise l’id du champ. aria-invalid indique le refus et aria-describedby relie aide et message ; le texte explique le problème sans dépendre de sa couleur. Le serveur réaffiche la saisie en échappant les caractères réservés : <Mina> reste du texte, même dans value entre guillemets. Une réussite choisit 303 avec Location : le navigateur visite ensuite le reçu en GET, dont le rechargement ne renvoie pas le formulaire. Ce protocole ne déduplique pas deux soumissions POST distinctes. Le serveur fourni s’exécute localement ; l’exercice consiste à construire et inspecter ce contrat HTML, sans préalable dans un autre langage.''',
      example:
          r'''<!doctype html><html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Inscription à corriger — Maison des ateliers</title><link rel="stylesheet" href="/shared.css"></head><body><a class="skip" href="#contenu">Aller au contenu</a><header><p>Maison des ateliers</p><nav aria-label="Principale"><a href="/html/index.html">Accueil</a><a href="/html/catalogue.html">Catalogue</a><a href="/html/inscription.html" aria-current="page">Inscription</a></nav></header><main id="contenu" tabindex="-1"><h1>Inscription à corriger</h1><section class="error" aria-labelledby="erreurs"><h2 id="erreurs">Corriger 1 erreur(s)</h2><ul><li><a href="#places">Choisissez un nombre entier de 1 à 4.</a></li></ul></section><p>Les champs sont obligatoires. La saisie est conservée si le serveur refuse la demande.</p><form action="/html/inscription" method="post"><label for="nom">Nom inventé</label><p id="aide-nom">Entre 1 et 60 caractères.</p><input id="nom" name="nom" required maxlength="60" autocomplete="name" value="Léo &lt;Mina&gt;" aria-describedby="aide-nom"><label for="places">Nombre de places</label><p id="aide-places">De 1 à 4 personnes, nombre entier.</p><input id="places" name="places" type="number" min="1" max="4" step="1" required value="1.5" aria-invalid="true" aria-describedby="aide-places erreur-places"><p class="error" id="erreur-places">Choisissez un nombre entier de 1 à 4.</p><label for="atelier">Atelier</label><p id="aide-atelier">Une seule séance ouverte dans cette démonstration.</p><select id="atelier" name="atelier" aria-describedby="aide-atelier"><option value="bois">Bois</option></select><button type="submit">Envoyer l’inscription</button></form></main><footer><p>Démonstration locale. Utilisez des noms inventés.</p></footer></body></html>''',
      task:
          r'''Démarre le serveur fourni et ouvre /html/inscription.html. Envoie un nom vide : observe le refus natif. Envoie ensuite Léo <Mina> et quatre places : relève POST, 303 puis GET du reçu et actualise. Pour le cas serveur, conserve un premier essai puis ajoute seulement novalidate dans les outils de développement afin d’envoyer 1.5 ; observe 422, le titre, la valeur conservée et le lien du résumé. Corrige en 1 et renvoie. Note : pour contourner la validation, ajouter novalidate au form ; pour la rétablir, le retirer.''',
      question:
          r'''Après un refus serveur, quelle combinaison permet de corriger sans reconstruire toute sa saisie ?''',
      explanation:
          r'''Le statut explique la réponse HTTP et le document fournit les informations nécessaires à la personne. Les labels, liens et descriptions ont chacun un rôle ; aucun n’est remplacé par la seule couleur.''',
      independentPractice:
          r'''Conçois un formulaire d’emprunt avec un refus serveur nouveau. Écris les messages et la carte des associations avant le HTML. Fournis trois observations : cas courant, borne et refus direct ; montre le chemin de correction au clavier.''',
      codeLanguage: r'''HTML''',
      answers: [
        r'''Un message rouge sans champ conservé.''',
        r'''Valeurs échappées conservées, résumé lié aux champs et messages associés.''',
        r'''Un code 200 vide qui cache le problème.''',
      ],
      correct: 1,
      documentTopics: [
        r'''mdn-html-b4c3b1c9f722f125c64e''',
        r'''mdn-html-a5840cf5519bb3559846''',
        r'''https://www.w3.org/WAI/tutorials/forms/notifications/''',
        r'''https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/303''',
        r'''https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/422''',
      ],
      requiresPractice: true,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''html-project-v3-editorial-site''',
      title: r'''Livrer un site relié qui fonctionne sans script''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Une page peut être correcte isolément et devenir inutilisable depuis une page voisine. Le projet vérifie l’ensemble accueil, catalogue, détail et inscription. Dessine d’abord les pages et les flèches de leurs liens. Une URL commençant par / part de la racine du site ; catalogue.html vise une voisine, et ../ remonte un dossier. Un fragment #contenu vise un id du même document. Chaque titre d’onglet distingue la page et chaque h1 annonce son sujet. header, nav, main et footer rendent leurs fonctions repérables ; aria-current marque la destination active. Une image informative possède une ressource réellement servie et une alternative décrivant son apport ; la légende visible peut compléter le contexte. Le tableau donne son nom avec caption et ses en-têtes avec th/scope. Les liens et le formulaire natifs gardent leur comportement sans script. Le serveur local fourni rend les pages de la référence ; conserve tes propres fichiers et actualise après enregistrement. Le cahier des charges du dossier distingue construction autonome, réalisation de référence et observations du banc.''',
      example:
          r'''<!doctype html><html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Construire un nichoir — Maison des ateliers</title><link rel="stylesheet" href="/shared.css"></head><body><a class="skip" href="#contenu">Aller au contenu</a><header><p>Maison des ateliers</p><nav aria-label="Principale"><a href="/html/index.html">Accueil</a><a href="/html/catalogue.html" aria-current="page">Catalogue</a><a href="/html/inscription.html">Inscription</a></nav></header><main id="contenu" tabindex="-1"><h1>Construire un nichoir</h1><figure><img src="atelier.svg" width="640" height="360" alt="Un nichoir à toit incliné avec une ouverture ronde"><figcaption>Le modèle construit pendant la séance.</figcaption></figure><h2>Préparer sa visite</h2><ul><li>Débutants accompagnés</li><li>Matériel prêté</li></ul><table><caption>Séance Bois</caption><thead><tr><th scope="col">Date</th><th scope="col">Durée</th></tr></thead><tbody><tr><td><time datetime="2027-01-12">12 janvier 2027</time></td><td>Deux heures</td></tr></tbody></table><p><a href="inscription.html">S’inscrire à Bois</a></p></main><footer><p>Démonstration locale. Utilisez des noms inventés.</p></footer></body></html>''',
      task:
          r'''À partir du cahier des charges Maison des ateliers, réalise les quatre destinations et l’aller-retour de chaque page avant de consulter la référence. Ouvre chaque URL directement, parcours les liens au clavier, active le lien d’évitement et termine l’inscription avec JavaScript désactivé. Vérifie la ressource SVG en Réseau et le texte disponible lorsqu’elle manque. Conserve la carte des liens, les fichiers et les résultats.''',
      question:
          r'''Pourquoi faut-il essayer aussi une URL de détail ouverte directement ?''',
      explanation:
          r'''L’accès direct révèle un chemin relatif mal calculé, une ressource absente ou une dépendance à un état de navigation. Les liens natifs doivent rester utilisables de plusieurs façons.''',
      independentPractice:
          r'''Reconstruis un site de médiathèque avec détail en sous-dossier, une image à toi et une inscription native. Remets d’abord une version sans solution consultée, puis ton diagnostic d’une URL cassée et sa preuve de correction. La relecture indépendante juge la production autonome.''',
      codeLanguage: r'''HTML''',
      answers: [
        r'''Pour vérifier les chemins et le document sans dépendre du trajet précédent.''',
        r'''Pour supprimer toutes les métadonnées.''',
        r'''Parce que toute ancre exige JavaScript.''',
      ],
      correct: 0,
      documentTopics: [
        r'''mdn-html-a40fa6164738729bbc81''',
        r'''mdn-html-b132527afdad54b8cd29''',
        r'''mdn-html-dc840c7dd7bcd1be68e9''',
      ],
      requiresPractice: true,
      estimatedMinutes: 120,
    ),
  ],
  'css': [
    Lesson(
      id: r'''css-deep-v3-text-spacing''',
      title: r'''Laisser les espacements du lecteur agrandir les cartes''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Une taille de police n’est pas le seul réglage de lecture. line-height règle les lignes, letter-spacing les lettres, word-spacing les mots et la marge du paragraphe l’espace entre blocs. em prend la taille de police du contexte ; rem celle de la racine. Le contrat d’espacement de WCAG2.2 1.4.12 demande de conserver contenu et fonctions lorsque le lecteur applique ensemble ligne1.5, paragraphes2em, lettres.12em et mots.16em. Il n’impose pas ces valeurs comme style initial. Une carte à hauteur fixe et overflow:hidden peut perdre sa dernière ligne ; une hauteur dictée par le contenu et un retour à la ligne préservent ce qui est écrit. min-inline-size:0 autorise le rétrécissement d’un élément de grille et overflow-wrap:anywhere permet de couper une chaîne longue. Mesure scrollWidth/clientWidth et les rectangles, puis lis et active le dernier lien ; la seule présence du texte dans le DOM ne prouve pas sa visibilité. Dans notre serveur, les feuilles de vérification sont externes pour respecter style-src self. Une police à200% et un viewport réduit sont des contrôles supplémentaires, distincts du zoom natif et d’une validation WCAG entière.''',
      example:
          r'''/* Feuille de vérification, chargée explicitement par le banc ou le relecteur. */
* { line-height: 1.5 !important; letter-spacing: .12em !important; word-spacing: .16em !important; }
p { margin-block-end: 2em !important; }

/* Feuille du site, fichier distinct */
/* Feuille partagée des références ; aucun téléchargement de police. */
* { box-sizing: border-box; }
:root { color-scheme: light; --paper: #ffffff; --ink: #172b3a; --accent: #12436b; --soft: #e9f0f4; --error: #9a2020; }
@media (prefers-color-scheme: dark) {
  :root { color-scheme: dark; --paper: #152632; --ink: #f1f6fa; --accent: #9ad4ff; --soft: #263e50; --error: #ffbbbb; }
}
html { font-family: system-ui, sans-serif; line-height: 1.5; background: var(--paper); color: var(--ink); }
body { margin: 0; }
header, main, footer { max-inline-size: 75rem; margin-inline: auto; padding: 1rem; }
main { min-inline-size: 0; }
h1 { font-size: clamp(1.5rem, 1.1rem + 2vw, 2.5rem); line-height: 1.25; }
h2 { font-size: 1.25rem; }
h1, h2, p, li, a, label, button, output { overflow-wrap: anywhere; }
p { max-inline-size: 70ch; }
a { color: var(--accent); text-underline-offset: .2em; }
nav, .actions { display: flex; flex-wrap: wrap; gap: .75rem; align-items: start; }
nav a, .actions a { display: inline-block; padding: .65rem; }
[aria-current="page"] { font-weight: 700; text-decoration-thickness: .2em; }
:focus-visible { outline: 3px solid var(--accent); outline-offset: 3px; }
.skip { position: absolute; inset-block-start: -10rem; padding: .75rem; background: var(--paper); }
.skip:focus { inset-block-start: .5rem; z-index: 2; }
form { max-inline-size: 36rem; display: grid; gap: .75rem; margin-block: 1.5rem; }
label { font-weight: 650; }
input, select, button { font: inherit; min-inline-size: 0; max-inline-size: 100%; padding: .7rem; border: 2px solid var(--accent); border-radius: .3rem; }
button { cursor: pointer; color: var(--ink); background: var(--soft); min-block-size: 2.75rem; }
button:disabled { cursor: wait; opacity: .7; }
button, a { touch-action: manipulation; }
img { max-inline-size: 100%; block-size: auto; }
figure { margin-inline: 0; }
table { border-collapse: collapse; inline-size: 100%; }
th, td { border: 1px solid currentColor; text-align: start; padding: .6rem; overflow-wrap: anywhere; }
caption { text-align: start; font-weight: 700; margin-block-end: .5rem; }
.catalogue { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr)); gap: 1rem; padding: 0; list-style: none; }
.card { min-inline-size: 0; padding: 1rem; border: 1px solid currentColor; background: var(--soft); }
.card h2 { margin-block-start: 0; }
.error { color: var(--error); border-inline-start: .3rem solid currentColor; padding-inline-start: .75rem; }
.status { min-block-size: 1.5em; }
@media (forced-colors: active) { .card, input, button { border-color: CanvasText; } }
@media print {
  :root { --paper: #fff; --ink: #000; --accent: #000; --soft: #fff; }
  header nav, .skip, .screen-only { display: none; }
  .catalogue { display: block; }
  .card { break-inside: avoid; margin-block-end: 1rem; }
  a[href]::after { content: " (" attr(href) ")"; }
}
''',
      task:
          r'''À320px, relève la hauteur de la première carte avant surcharge. Charge spacing-probe.css comme feuille externe : vérifie séparément les quatre réglages et le dernier lien de chaque carte. Ajoute ensuite text-probe.css. Relève hauteur, largeur du document et éléments dépassants. Provoque un défaut avec height/overflow dans ta copie, puis rétablis le flux naturel et explique la différence.''',
      question: r'''Que demande ce contrat d’espacement ?''',
      explanation:
          r'''Il porte sur l’adaptabilité aux réglages du lecteur. Une feuille test vérifie un scénario précis ; elle ne certifie pas seule le parcours ou tous les usages.''',
      independentPractice:
          r'''Crée une carte d’annonce depuis un texte brut avec une action finale. Garde une première version tronquée, applique uniquement les quatre espacements, diagnostique la perte puis corrige et mesure. Essaie ensuite une autre police et une chaîne sans espaces.''',
      codeLanguage: r'''CSS''',
      answers: [
        r'''Choisir obligatoirement ces quatre valeurs comme apparence initiale.''',
        r'''Permettre la surcharge simultanée sans perte de contenu ou de fonctionnalité.''',
        r'''Remplacer le zoom du navigateur par une capture d’écran.''',
      ],
      correct: 1,
      documentTopics: [
        r'''mdn-css-f69ef8d16ef2a487c0d0''',
        r'''mdn-css-3714d36f4f43f992b52f''',
        r'''mdn-css-ab00fe4da634127b400e''',
        r'''https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html''',
      ],
      requiresPractice: true,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''css-project-v3-readable-catalogue''',
      title:
          r'''Construire un catalogue résistant aux contenus et préférences''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Le catalogue réunit disposition, texte, états et préférences. Le HTML utile est repris : une liste ul/li contient les cartes, h2 leur titre et a leur destination ; une classe choisit les éléments auxquels appliquer une règle. Grid distribue les cartes ; repeat(auto-fit,minmax(min(100%,18rem),1fr)) répète autant de pistes qu’il en tient et borne leur minimum à la place disponible. min-inline-size et margin-inline suivent l’axe d’écriture. Les variables de couleur se redéfinissent pour prefers-color-scheme, puis les règles réutilisent ces jetons. Un focus visible et des espacements entre actions préservent le clavier. Les couleurs forcées gardent des bordures repérables. @media print enlève la navigation répétitive, remet les cartes en flux et expose les destinations des liens. Les préférences n’autorisent pas à cacher des informations utiles. Vérifie le contrat dans des largeurs intermédiaires aussi : deux captures extrêmes peuvent manquer un débordement. Le PDF du banc et les contrastes de jetons sont des preuves ciblées ; la lecture humaine du PDF, le zoom natif et l’usage tactile ont leurs essais propres.''',
      example:
          r'''/* Feuille partagée des références ; aucun téléchargement de police. */
* { box-sizing: border-box; }
:root { color-scheme: light; --paper: #ffffff; --ink: #172b3a; --accent: #12436b; --soft: #e9f0f4; --error: #9a2020; }
@media (prefers-color-scheme: dark) {
  :root { color-scheme: dark; --paper: #152632; --ink: #f1f6fa; --accent: #9ad4ff; --soft: #263e50; --error: #ffbbbb; }
}
html { font-family: system-ui, sans-serif; line-height: 1.5; background: var(--paper); color: var(--ink); }
body { margin: 0; }
header, main, footer { max-inline-size: 75rem; margin-inline: auto; padding: 1rem; }
main { min-inline-size: 0; }
h1 { font-size: clamp(1.5rem, 1.1rem + 2vw, 2.5rem); line-height: 1.25; }
h2 { font-size: 1.25rem; }
h1, h2, p, li, a, label, button, output { overflow-wrap: anywhere; }
p { max-inline-size: 70ch; }
a { color: var(--accent); text-underline-offset: .2em; }
nav, .actions { display: flex; flex-wrap: wrap; gap: .75rem; align-items: start; }
nav a, .actions a { display: inline-block; padding: .65rem; }
[aria-current="page"] { font-weight: 700; text-decoration-thickness: .2em; }
:focus-visible { outline: 3px solid var(--accent); outline-offset: 3px; }
.skip { position: absolute; inset-block-start: -10rem; padding: .75rem; background: var(--paper); }
.skip:focus { inset-block-start: .5rem; z-index: 2; }
form { max-inline-size: 36rem; display: grid; gap: .75rem; margin-block: 1.5rem; }
label { font-weight: 650; }
input, select, button { font: inherit; min-inline-size: 0; max-inline-size: 100%; padding: .7rem; border: 2px solid var(--accent); border-radius: .3rem; }
button { cursor: pointer; color: var(--ink); background: var(--soft); min-block-size: 2.75rem; }
button:disabled { cursor: wait; opacity: .7; }
button, a { touch-action: manipulation; }
img { max-inline-size: 100%; block-size: auto; }
figure { margin-inline: 0; }
table { border-collapse: collapse; inline-size: 100%; }
th, td { border: 1px solid currentColor; text-align: start; padding: .6rem; overflow-wrap: anywhere; }
caption { text-align: start; font-weight: 700; margin-block-end: .5rem; }
.catalogue { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr)); gap: 1rem; padding: 0; list-style: none; }
.card { min-inline-size: 0; padding: 1rem; border: 1px solid currentColor; background: var(--soft); }
.card h2 { margin-block-start: 0; }
.error { color: var(--error); border-inline-start: .3rem solid currentColor; padding-inline-start: .75rem; }
.status { min-block-size: 1.5em; }
@media (forced-colors: active) { .card, input, button { border-color: CanvasText; } }
@media print {
  :root { --paper: #fff; --ink: #000; --accent: #000; --soft: #fff; }
  header nav, .skip, .screen-only { display: none; }
  .catalogue { display: block; }
  .card { break-inside: avoid; margin-block-end: 1rem; }
  a[href]::after { content: " (" attr(href) ")"; }
}
''',
      task:
          r'''Réalise le catalogue depuis le cahier des charges et conserve une version avant correction. Éprouve320/390/577/768/1024/1280px, titre sans espaces, contact long et contenu multilingue. Relève absence de défilement horizontal, visibilité des liens, thème clair/sombre et focus. Active couleurs forcées puis impression ; garde le PDF. Exécute les espacements et le grand texte de la leçon précédente.''',
      question:
          r'''Un catalogue fonctionne à320 et1280px. Quelle vérification reste justifiée ?''',
      explanation:
          r'''Les pistes, retours à la ligne et minima intrinsèques changent selon la place disponible. Le contrat porte sur les contenus et dimensions essayés, sans transposition automatique.''',
      independentPractice:
          r'''Construis un annuaire de lieux avec tes propres classes, préférences et règles. Fournis les données, le diagnostic d’un défaut nouveau, une comparaison mesurée et le PDF. Défends ton choix de grille et de points de rupture sans recopier le CSS de référence.''',
      codeLanguage: r'''CSS''',
      answers: [
        r'''Tester les largeurs intermédiaires et les contenus extrêmes réellement fournis.''',
        r'''Réduire tout texte à un mot.''',
        r'''Déclarer automatiquement tous les navigateurs vérifiés.''',
      ],
      correct: 0,
      documentTopics: [
        r'''mdn-css-19deacbb8277a68a3335''',
        r'''mdn-css-9b5c3c6ea7742f49e8bc''',
        r'''mdn-css-a22e6e8ad27ec4ab815d''',
        r'''mdn-css-53c12974ad77260a716b''',
      ],
      requiresPractice: true,
      estimatedMinutes: 120,
    ),
  ],
  'react': [
    Lesson(
      id: r'''react-deep-v3-revision-conflict''',
      title: r'''Conserver une intention quand la disponibilité a changé''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Une lecture du catalogue décrit un instant. revision est un entier qui change quand le serveur modifie l’offre. Le formulaire conserve sa sélection, sa quantité et la révision lue. Au submit, preventDefault évite la navigation native et le gestionnaire envoie l’intention : une mutation suit l’action de la personne, pas un effet déclenché par le rendu. async renvoie une Promise ; await attend la réponse sans bloquer le navigateur. try traite la réussite, catch le refus et finally libère l’état d’attente. Une ref porte un verrou immédiat entre deux appels du gestionnaire ; un état pending rend l’attente visible et désactive les contrôles. Aucun de ces verrous locaux ne protège deux clients. Le serveur compare révision et capacité dans la même opération locale ; il renvoie409 si la décision ne correspond plus à l’offre. La vue conserve la quantité, explique le conflit et attend une actualisation puis une nouvelle décision. Annuler ou ignorer une lecture périmée ne revient pas à annuler une mutation déjà commise. Après une réponse perdue, consulter l’état serveur avant tout retry ; un protocole d’idempotence et une base transactionnelle sont des approfondissements distincts, encore ouverts ici.''',
      example: r'''function Catalogue({ session }) {
  const [state, reload] = useResource('/api/workshops', validateWorkshops);
  const [selected, setSelected] = useState(null);
  const [quantity, setQuantity] = useState('1');
  const [pending, setPending] = useState(false);
  const [message, setMessage] = useState('');
  const lock = useRef(false);
  const errorBox = useRef(null);
  const alive = useAlive();
  const item = state.kind === 'ready' ? state.data.find(w => w.id === selected) : null;
  // A missing choice is forgotten only after a successful catalogue response.
  useEffect(() => {
    if (state.kind === 'ready' && selected !== null && !state.data.some(w => w.id === selected)) setSelected(null);
  }, [state, selected]);
  // JSON tokens keep the placeholder distinct from every string id, including ''.
  const selectionValue = item ? JSON.stringify(item.id) : 'null';
  async function submit(event) {
    event.preventDefault();
    if (lock.current || !item) return;
    const n = Number(quantity);
    if (!session.user || !Number.isInteger(n) || n < 1 || n > 4) {
      setMessage('Connectez-vous et choisissez un nombre entier de 1 à 4.'); return;
    }
    lock.current = true; setPending(true); setMessage('');
    try {
      const booking = await request('/api/bookings', jsonOptions(session, 'POST', { workshop: item.id, quantity: n, revision: item.revision }));
      validateBookings([booking]);
      if (alive.current) { setMessage(`Réservation confirmée : ${booking.quantity} place(s). Retrouvez-la dans Mes réservations.`); reload(); }
    } catch (e) {
      if (alive.current) {
        setMessage(e.status === 409 ? 'Disponibilité modifiée. Votre saisie est conservée. Actualisez le catalogue avant une nouvelle décision.' : e.message);
        errorBox.current?.focus();
      }
    } finally {
      lock.current = false;
      if (alive.current) setPending(false);
    }
  }
  return h('section', { 'aria-labelledby': 'ateliers' }, h('h2', { id: 'ateliers' }, 'Choisir une séance'),
    h('p', { ref: errorBox, tabIndex: -1, role: 'status', className: 'status' }, message),
    h('button', { onClick: reload, disabled: pending }, 'Actualiser le catalogue'),
    h(ResourceMessage, { state, reload }),
    state.kind === 'ready' && (state.data.length === 0 ? h('p', null, 'Aucun atelier proposé.') : h(React.Fragment, null,
      h('ul', { className: 'catalogue' }, state.data.map(w => h('li', { className: 'card', key: w.id }, h('h3', null, w.title), h('p', null, `${w.remaining} place(s) disponible(s)`)))),
      h('form', { onSubmit: submit, 'aria-busy': pending },
        h('label', { htmlFor: 'seance' }, 'Séance'), h('select', { id: 'seance', value: selectionValue, required: true, disabled: pending, onChange: e => setSelected(JSON.parse(e.target.value)) },
          h('option', { value: 'null', disabled: true }, 'Choisir une séance'),
          state.data.map(w => h('option', { value: JSON.stringify(w.id), key: w.id }, w.title))),
        h('label', { htmlFor: 'quantite' }, 'Nombre de places'), h('p', { id: 'aide-quantite' }, 'Un nombre entier entre 1 et 4. Le serveur confirme la disponibilité.'),
        h('input', { id: 'quantite', type: 'number', min: 1, max: 4, step: 1, required: true, 'aria-describedby': 'aide-quantite', value: quantity, disabled: pending, onChange: e => setQuantity(e.target.value) }),
        h('button', { disabled: pending || !item || !session.user }, pending ? 'Réservation en cours…' : 'Réserver')))));
}
''',
      task:
          r'''Dans le projet fourni, connecte Mina, choisis explicitement une séance dans le sélecteur puis relève cette offre et sa révision. Un second client change cette offre avant ta soumission. Demande deux places : attends409, aucune réservation créée et quantité2 conservée. Actualise explicitement, relis la capacité et décide de renvoyer : une réussite201 crée un objet et la capacité passe4→2. Ouvre Mes réservations puis annule : le stock revient à4. Relève méthode, statut et liste serveur, pas seulement le texte du bouton.''',
      question:
          r'''La réponse d’une mutation est perdue. Que permet de conclure l’absence de succès affiché ?''',
      explanation:
          r'''Le transport et l’effet métier sont distincts. Une réponse absente ne prouve aucun rollback ; la reprise doit tenir compte de l’autorité serveur et d’un contrat d’idempotence s’il existe.''',
      independentPractice:
          r'''À partir d’un cahier des charges de prêt, dessine les états du formulaire puis réalise un conflit entre deux clients. Garde saisie et preuve de refus, distingue actualisation et nouvel envoi, et explique la procédure si la réponse de création se perd.''',
      codeLanguage: r'''JavaScript''',
      answers: [
        r'''Que le serveur n’a rien fait.''',
        r'''Qu’il faut renvoyer sans vérifier.''',
        r'''Que le résultat est incertain et doit être réconcilié avec le serveur.''',
      ],
      correct: 2,
      documentTopics: [
        r'''react-learn-508445aec3614604012e''',
        r'''react-learn-bfd211909bc4a2229d1a''',
        r'''react-learn-e9f2707283aebcfd8f2e''',
        r'''https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/409''',
      ],
      requiresPractice: true,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''react-project-v3-reservation-service''',
      title:
          r'''Assembler catalogue, réservation et suivi avec autorité serveur''',
      chapter: r'''13 · Projets complets et contrats vérifiables''',
      body:
          r'''Le projet fournit trois destinations : catalogue, liste personnelle et suivi de l’équipe. Des liens à fragments conservent une destination ouvrable et rechargeable ; le titre d’onglet, h1 et focus annoncent la navigation. Les composants se partagent les responsabilités : App pour destination/session, Login pour la connexion, Catalogue pour l’offre et la décision, Bookings pour les listes. Le Hook de lecture reçoit une URL, valide la forme réelle du JSON, distingue loading/error/ready et sépare une liste vide d’une erreur. Son nettoyage retire la validité de l’ancien résultat et annule la lecture coopérative avec AbortController. Les champs contrôlés restent des chaînes ; la quantité est convertie et contrôlée au moment de la décision. Les valeurs réseau s’affichent comme enfants React, sans injection HTML. Un cookie local désigne une session et un jeton anti-CSRF exprime l’intention de mutation ; ni le rôle affiché ni un bouton masqué ne donnent de droit. Le serveur vérifie rôle et propriétaire sur chaque route concernée. La référence utilise React18.3.1 en scripts locaux et createElement, sans compilation JSX. Le serveur mémoire est un support pédagogique fourni : il permet les essais réels, sans promettre stockage durable, authentification de production, HTTPS ou transaction multi-processus. Le cahier des charges demande une production autonome séparée de la référence.''',
      example:
          r'''/* React 18.3.1, sans JSX ni étape de compilation : createElement crée les mêmes éléments. */
'use strict';
const { createElement: h, useState, useEffect, useRef } = React;
class HttpError extends Error {
  constructor(status, message) { super(message); this.status = status; }
}
async function request(url, options = {}) {
  const response = await fetch(url, { credentials: 'same-origin', ...options });
  const value = await response.json();
  if (!response.ok) throw new HttpError(response.status, typeof value?.error === 'string' ? value.error : 'Requête refusée');
  return value;
}
function validateSession(value) {
  if (!value || typeof value.csrf !== 'string' || !(value.user === null || typeof value.user === 'string') || ![null, 'member', 'staff'].includes(value.role)) throw new Error('Session de forme invalide');
  return value;
}
function validateWorkshops(value) {
  if (!Array.isArray(value) || !value.every(w => w && typeof w.id === 'string' && typeof w.title === 'string' && Number.isInteger(w.remaining) && w.remaining >= 0 && Number.isInteger(w.revision) && w.revision > 0) || new Set(value.map(w => w.id)).size !== value.length)
    throw new Error('Catalogue de forme invalide');
  return value;
}
function validateBookings(value) {
  if (!Array.isArray(value) || !value.every(b => b && typeof b.id === 'string' && typeof b.title === 'string' && typeof b.user === 'string' && typeof b.workshop === 'string' && Number.isInteger(b.quantity) && b.quantity > 0)) throw new Error('Réservations de forme invalide');
  return value;
}
function useResource(url, validate, identity = '') {
  const [version, setVersion] = useState(0);
  const [state, setState] = useState({ kind: 'loading' });
  useEffect(() => {
    let active = true;
    const controller = new AbortController();
    setState({ kind: 'loading' });
    request(url, { signal: controller.signal }).then(validate).then(data => {
      if (active) setState({ kind: 'ready', data });
    }).catch(error => {
      if (active && error.name !== 'AbortError') setState({ kind: 'error', message: error.message, status: error.status });
    });
    return () => { active = false; controller.abort(); };
  }, [url, validate, identity, version]);
  return [state, () => setVersion(n => n + 1)];
}
function useAlive() {
  const alive = useRef(true);
  useEffect(() => { alive.current = true; return () => { alive.current = false; }; }, []);
  return alive;
}
const jsonOptions = (session, method, data) => ({ method, headers: { 'Content-Type': 'application/json', 'X-CSRF-Token': session.csrf }, ...(data ? { body: JSON.stringify(data) } : {}) });
function ResourceMessage({ state, reload }) {
  if (state.kind === 'loading') return h('p', { role: 'status' }, 'Chargement…');
  if (state.kind === 'error') return h('div', { className: 'error' }, h('p', { role: 'alert' }, state.message), h('button', { onClick: reload }, 'Réessayer la lecture'));
  return null;
}
function Login({ session, onSession }) {
  const [user, setUser] = useState('mina');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [pending, setPending] = useState(false);
  const lock = useRef(false);
  async function submit(event) {
    event.preventDefault();
    if (lock.current) return;
    lock.current = true; setPending(true); setError('');
    try { onSession(validateSession(await request('/api/session', jsonOptions(session, 'POST', { user, password })))); setPassword(''); }
    catch (e) { setError(e.message); }
    finally { lock.current = false; setPending(false); }
  }
  return h('section', { 'aria-labelledby': 'connexion' },
    h('h2', { id: 'connexion' }, session.user ? `Compte : ${session.user}` : 'Se connecter'),
    h('p', null, 'Comptes de démonstration : mina / club-mina et equipe / club-equipe.'),
    h('form', { onSubmit: submit },
      h('label', { htmlFor: 'compte' }, 'Compte'), h('select', { id: 'compte', value: user, onChange: e => setUser(e.target.value) }, h('option', { value: 'mina' }, 'Mina'), h('option', { value: 'equipe' }, 'Équipe')),
      h('label', { htmlFor: 'motdepasse' }, 'Mot de passe de démonstration'), h('input', { id: 'motdepasse', type: 'password', autoComplete: 'current-password', required: true, value: password, onChange: e => setPassword(e.target.value) }),
      h('button', { disabled: pending }, pending ? 'Connexion…' : 'Se connecter')),
    h('p', { role: 'status', className: 'status' }, error));
}
function Catalogue({ session }) {
  const [state, reload] = useResource('/api/workshops', validateWorkshops);
  const [selected, setSelected] = useState(null);
  const [quantity, setQuantity] = useState('1');
  const [pending, setPending] = useState(false);
  const [message, setMessage] = useState('');
  const lock = useRef(false);
  const errorBox = useRef(null);
  const alive = useAlive();
  const item = state.kind === 'ready' ? state.data.find(w => w.id === selected) : null;
  // A missing choice is forgotten only after a successful catalogue response.
  useEffect(() => {
    if (state.kind === 'ready' && selected !== null && !state.data.some(w => w.id === selected)) setSelected(null);
  }, [state, selected]);
  // JSON tokens keep the placeholder distinct from every string id, including ''.
  const selectionValue = item ? JSON.stringify(item.id) : 'null';
  async function submit(event) {
    event.preventDefault();
    if (lock.current || !item) return;
    const n = Number(quantity);
    if (!session.user || !Number.isInteger(n) || n < 1 || n > 4) {
      setMessage('Connectez-vous et choisissez un nombre entier de 1 à 4.'); return;
    }
    lock.current = true; setPending(true); setMessage('');
    try {
      const booking = await request('/api/bookings', jsonOptions(session, 'POST', { workshop: item.id, quantity: n, revision: item.revision }));
      validateBookings([booking]);
      if (alive.current) { setMessage(`Réservation confirmée : ${booking.quantity} place(s). Retrouvez-la dans Mes réservations.`); reload(); }
    } catch (e) {
      if (alive.current) {
        setMessage(e.status === 409 ? 'Disponibilité modifiée. Votre saisie est conservée. Actualisez le catalogue avant une nouvelle décision.' : e.message);
        errorBox.current?.focus();
      }
    } finally {
      lock.current = false;
      if (alive.current) setPending(false);
    }
  }
  return h('section', { 'aria-labelledby': 'ateliers' }, h('h2', { id: 'ateliers' }, 'Choisir une séance'),
    h('p', { ref: errorBox, tabIndex: -1, role: 'status', className: 'status' }, message),
    h('button', { onClick: reload, disabled: pending }, 'Actualiser le catalogue'),
    h(ResourceMessage, { state, reload }),
    state.kind === 'ready' && (state.data.length === 0 ? h('p', null, 'Aucun atelier proposé.') : h(React.Fragment, null,
      h('ul', { className: 'catalogue' }, state.data.map(w => h('li', { className: 'card', key: w.id }, h('h3', null, w.title), h('p', null, `${w.remaining} place(s) disponible(s)`)))),
      h('form', { onSubmit: submit, 'aria-busy': pending },
        h('label', { htmlFor: 'seance' }, 'Séance'), h('select', { id: 'seance', value: selectionValue, required: true, disabled: pending, onChange: e => setSelected(JSON.parse(e.target.value)) },
          h('option', { value: 'null', disabled: true }, 'Choisir une séance'),
          state.data.map(w => h('option', { value: JSON.stringify(w.id), key: w.id }, w.title))),
        h('label', { htmlFor: 'quantite' }, 'Nombre de places'), h('p', { id: 'aide-quantite' }, 'Un nombre entier entre 1 et 4. Le serveur confirme la disponibilité.'),
        h('input', { id: 'quantite', type: 'number', min: 1, max: 4, step: 1, required: true, 'aria-describedby': 'aide-quantite', value: quantity, disabled: pending, onChange: e => setQuantity(e.target.value) }),
        h('button', { disabled: pending || !item || !session.user }, pending ? 'Réservation en cours…' : 'Réserver')))));
}
function Bookings({ session, admin = false }) {
  const [state, reload] = useResource(admin ? '/api/admin/bookings' : '/api/bookings', validateBookings, session.user ?? 'anonymous');
  const [message, setMessage] = useState('');
  const [pending, setPending] = useState(false);
  const lock = useRef(false);
  const alive = useAlive();
  const status = useRef(null);
  async function remove(id) {
    if (lock.current) return;
    lock.current = true; setPending(true);
    try { await request(`/api/bookings/${id}`, jsonOptions(session, 'DELETE')); if (alive.current) { setMessage('Réservation annulée. Les places sont rendues disponibles.'); status.current?.focus(); reload(); } }
    catch (e) { if (alive.current) setMessage(e.message); }
    finally { lock.current = false; if (alive.current) setPending(false); }
  }
  return h('section', null, h('p', { ref: status, tabIndex: -1, role: 'status', className: 'status' }, message),
    h(ResourceMessage, { state, reload }),
    state.kind === 'ready' && (state.data.length === 0 ? h('p', null, 'Aucune réservation.') : h('ul', { className: 'catalogue' }, state.data.map(b => h('li', { className: 'card', key: b.id },
      h('h2', null, b.title), h('p', null, `${b.quantity} place(s) · ${b.user}`),
      !admin && h('button', { onClick: () => remove(b.id), disabled: pending, 'aria-label': `Annuler ${b.title}` }, 'Annuler cette réservation'))))));
}
function App() {
  const [sessionState, reloadSession] = useResource('/api/session', validateSession);
  const [signedIn, setSignedIn] = useState(null);
  const [route, setRoute] = useState(location.hash.slice(1) || 'catalogue');
  const heading = useRef(null);
  const first = useRef(true);
  useEffect(() => {
    const change = () => setRoute(location.hash.slice(1) || 'catalogue');
    addEventListener('hashchange', change);
    return () => removeEventListener('hashchange', change);
  }, []);
  const names = { catalogue: 'Réserver un atelier', suivi: 'Mes réservations', administration: 'Suivi de l’équipe' };
  useEffect(() => {
    document.title = `${names[route] ?? 'Page introuvable'} — Maison des ateliers`;
    if (first.current) first.current = false;
    else heading.current?.focus();
  }, [route]);
  const session = signedIn ?? (sessionState.kind === 'ready' ? sessionState.data : null);
  return h(React.Fragment, null,
    h('a', { className: 'skip', href: '#contenu', onClick: e => { e.preventDefault(); document.getElementById('contenu').focus(); } }, 'Aller au contenu'),
    h('header', null, h('p', null, 'Maison des ateliers'), h('nav', { 'aria-label': 'Principale' }, Object.entries(names).map(([id, name]) => h('a', { href: `#${id}`, key: id, 'aria-current': route === id ? 'page' : undefined }, name)))),
    h('main', { id: 'contenu', tabIndex: -1 }, h('h1', { ref: heading, tabIndex: -1 }, names[route] ?? 'Page introuvable'),
      !session ? h(ResourceMessage, { state: sessionState, reload: reloadSession }) : h(React.Fragment, null,
        h(Login, { session, onSession: setSignedIn }),
        route === 'catalogue' ? h(Catalogue, { session, key: 'catalogue' }) : route === 'suivi' ? h(Bookings, { session, key: 'suivi' }) : route === 'administration' ? h(Bookings, { session, admin: true, key: 'administration' }) : h('a', { href: '#catalogue' }, 'Revenir au catalogue'))),
    h('footer', null, h('p', null, 'Démonstration locale : les réservations et les sessions sont effacées à l’arrêt du serveur.')));
}
ReactDOM.createRoot(document.getElementById('root')).render(h(App));
''',
      task:
          r'''Construis ta version à partir du cahier des charges avant de lire app.js. Termine connexion, choix explicite de séance, conflit, confirmation, liste et annulation au clavier. Le sélecteur affiche Choisir une séance tant qu’aucune offre actuelle n’est choisie. Remplace le catalogue par une nouvelle séance puis par une liste vide et rétablis-le : conserve la quantité et choisis à nouveau avant tout envoi ; aucune actualisation ne doit créer une réservation. Éprouve catalogue vide, forme invalide,503, lecture lente remplacée et refus de rôle/propriétaire par appel direct au serveur. Recharge #suivi, teste320px et grand texte. Conserve contrat JSON, schéma des états, requêtes réelles et reproduction/correction d’un défaut inédit.''',
      question:
          r'''Quel contrôle prouve un droit d’accès à la liste de l’équipe ?''',
      explanation:
          r'''L’interface présente les choix, mais le serveur détient l’autorité sur ses données. Le contrôle direct évite de confondre présentation et autorisation.''',
      independentPractice:
          r'''Livre ton application de créneaux d’étude avec données et composants à toi. Une personne doit terminer une réservation puis corriger un conflit inconnu sans tutoriel. Remets sa production, les cas normal/limite/refus, les traces réseau et une défense des compromis en revue. Les essais de la référence ne valident pas automatiquement cette production.''',
      codeLanguage: r'''JavaScript''',
      answers: [
        r'''Masquer le lien dans le navigateur.''',
        r'''Faire vérifier la session et le rôle par la route serveur puis éprouver un appel direct refusé.''',
        r'''Stocker role=staff dans un état React.''',
      ],
      correct: 1,
      documentTopics: [
        r'''react-learn-0adc7c9539cd3d3703f7''',
        r'''react-learn-bfd211909bc4a2229d1a''',
        r'''react-learn-2cb89d4ab8f07652ee1c''',
        r'''react-learn-508445aec3614604012e''',
        r'''react-learn-bb63be116c84c743d53b''',
      ],
      requiresPractice: true,
      estimatedMinutes: 150,
    ),
  ],
  'angular': [
    Lesson(
      id: r'''angular-deep-v3-subject-pipe-distinct''',
      title:
          r'''Relier une source de saisie à une chaîne de valeurs distinctes''',
      chapter: r'''06 · HTTP et flux asynchrones''',
      body:
          r'''Une Observable expose des notifications next, error et complete. subscribe attache les fonctions qui les reçoivent et rend une Subscription ; unsubscribe retire cette consommation et ne déclenche pas complete. Un Subject est à la fois source observable et destinataire : next y fournit une valeur aux abonnés actuels ; le passé n’est pas rejoué. Subject<string> est une classe avec un argument de type TypeScript pour les chaînes ; new crée l’objet et import sélectionne des noms exportés par rxjs. Une flèche décrit un callback. pipe prend des opérateurs dans l’ordre et construit une autre Observable ; il ne démarre pas seul une requête HTTP. distinctUntilChanged() laisse passer la première valeur, puis compare la nouvelle au dernier résultat émis avec ===. Deux chaînes identiques consécutives sont donc filtrées ; une ancienne valeur qui revient après une différente est émise. Le suffixe $ rencontré dans le module est une convention de nom, sans effet sur l’exécution. Les objets auraient une comparaison d’identité : ne pas transposer le contrat des chaînes à leur contenu.''',
      example: r'''import { Subject, distinctUntilChanged } from 'rxjs';

const recherches = new Subject<string>();
const abonnement = recherches.pipe(distinctUntilChanged()).subscribe({
  next: texte => console.log(texte),
  error: erreur => console.error('Flux refusé', erreur),
  complete: () => console.log('Terminé'),
});
recherches.next('bois');
recherches.next('bois');
recherches.next('papier');
recherches.next('bois');
abonnement.unsubscribe();
recherches.next('après retrait');
''',
      task:
          r'''Dans le projet TypeScript avec RxJS7.8.2 déjà fourni, exécute distinct.ts et conserve la version/commande. Prédis les lignes pour bois, bois, papier, bois et l’émission après retrait. Essaie ensuite deux valeurs identiques seulement, puis une nouvelle valeur. N’annonce aucune observation si le runtime manque ; la lecture des sources conserve les attentes séparées.''',
      question:
          r'''Après bois, papier, bois, que supprime distinctUntilChanged() sur ces chaînes ?''',
      explanation:
          r'''La comparaison porte sur le précédent résultat émis, pas sur un ensemble historique. Le retour d’une valeur après une différente reste significatif.''',
      independentPractice:
          r'''Construis un flux de choix de ville avec répétitions et retour à la première. Dessine sa sortie avant le code, retire l’abonnement puis prouve l’absence d’un résultat ultérieur quand le runtime est disponible.''',
      codeLanguage: r'''TypeScript''',
      answers: [
        r'''Toute occurrence de bois après la première.''',
        r'''Seulement les valeurs égales au dernier résultat émis.''',
        r'''L’abonnement complet à chaque mot.''',
      ],
      correct: 1,
      documentTopics: [
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/Subject.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/Observable.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/operators/distinctUntilChanged.ts''',
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: r'''angular-deep-v3-debounce-silence''',
      title: r'''Attendre une pause de saisie avant de lancer la recherche''',
      chapter: r'''06 · HTTP et flux asynchrones''',
      body:
          r'''setTimeout planifie un callback après un délai minimal : il ne garantit pas une heure exacte si le thread est occupé. debounceTime(250) conserve la notification la plus récente et la transmet après250ms sans nouvelle notification. Une nouvelle frappe avant la fin remplace l’attente précédente. Dans l’exemple, b à0, bo à100 et bois à180 produisent bois vers430ms ; le minuteur n’est pas mesuré depuis la première frappe. distinctUntilChanged vient ensuite et supprime une deuxième livraison identique de bois. L’ordre des opérateurs définit ce contrat. Une source qui termine livre sa dernière notification en attente avant complete ; une source en erreur ne la livre pas. L’exemple ne termine pas sa source : le retrait final nettoie les minuteurs. Ne pas compter cette attente de frappe comme annulation d’une requête ou rollback d’une écriture ; ces contrats sont distincts.''',
      example:
          r'''import { Subject, debounceTime, distinctUntilChanged } from 'rxjs';

const saisie = new Subject<string>();
const abonnement = saisie.pipe(
  debounceTime(250),
  distinctUntilChanged(),
).subscribe({ next: texte => console.log(texte), error: console.error });
saisie.next('b');
setTimeout(() => saisie.next('bo'), 100);
setTimeout(() => saisie.next('bois'), 180);
setTimeout(() => saisie.next('bois'), 600);
setTimeout(() => saisie.next('papier'), 1000);
setTimeout(() => abonnement.unsubscribe(), 1500);
''',
      task:
          r'''Prédis chaque émission et son moment minimal, puis lance le fichier dans le runtime RxJS fourni. Compare absence de pause, pause supérieure250ms et texte répété. Relève les temps réels et tolère les retards de planification ; vérifie surtout quelles valeurs sortent. N’utilise pas un simple parsing TypeScript comme preuve de délai.''',
      question:
          r'''Une frappe arrive180ms après le début. Avec250ms de silence requis, quand sa livraison devient-elle possible ?''',
      explanation:
          r'''Le délai se rapporte à la dernière émission source et une planification peut être retardée. Le contenu livré et le minimum temporel doivent être vérifiés séparément.''',
      independentPractice:
          r'''Écris une chronologie de cinq frappes avec deux pauses et un doublon ; reconstruis la chaîne puis compare les sorties et les temps dans le vrai runtime.''',
      codeLanguage: r'''TypeScript''',
      answers: [
        r'''Toujours à250ms depuis le début.''',
        r'''À partir de430ms en l’absence de nouvelle frappe, sous réserve du planificateur.''',
        r'''Seulement après fermeture du navigateur.''',
      ],
      correct: 1,
      documentTopics: [
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/operators/debounceTime.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/operators/distinctUntilChanged.ts''',
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: r'''angular-deep-v3-switchmap-inner-error''',
      title:
          r'''Remplacer une lecture et récupérer son erreur sans fermer la recherche''',
      chapter: r'''06 · HTTP et flux asynchrones''',
      body:
          r'''Un opérateur de projection reçoit une valeur et renvoie ici une autre Observable, appelée intérieure. switchMap conserve l’abonnement de la plus récente et retire le précédent lorsqu’une nouvelle recherche arrive. new Observable reçoit une fonction de démarrage qui peut rendre son nettoyage ; lire planifie un résultat et clearTimeout retire son minuteur. abonne.next livre la valeur, complete termine normalement et error termine cette lecture en échec. catchError intercepte le canal d’erreur et le remplace par une Observable ; of émet chaque argument synchroniquement puis termine. Placé dans la lecture intérieure, catchError(() => of("Échec récupéré")) termine seulement cette lecture, tandis que le Subject de recherches reste écouté. À l’extérieur, un remplacement fini peut terminer toute la chaîne : une recherche ultérieure ne passe plus. HttpClient fournit lui-même la source intérieure dans l’application Angular ; le retrait peut annuler son transport en cours, sans prouver l’annulation d’une écriture déjà acceptée par un serveur. Ce petit programme de minuteurs sert à comprendre les opérateurs avant de les appliquer à HTTP.''',
      example:
          r'''import { Observable, Subject, switchMap, catchError, of } from 'rxjs';

function lire(texte: string): Observable<string> {
  return new Observable(abonne => {
    const delai = texte === 'lent' ? 500 : 80;
    const minuteur = setTimeout(() => {
      if (texte === 'erreur') abonne.error(new Error('Lecture refusée'));
      else { abonne.next('Résultat ' + texte); abonne.complete(); }
    }, delai);
    return () => clearTimeout(minuteur);
  });
}
const recherche = new Subject<string>();
const abonnement = recherche.pipe(
  switchMap(texte => lire(texte).pipe(
    catchError(() => of('Échec récupéré')),
  )),
).subscribe({ next: console.log, error: e => console.error('Flux terminé en échec', e) });
recherche.next('lent');
setTimeout(() => recherche.next('rapide'), 20);
setTimeout(() => recherche.next('erreur'), 200);
setTimeout(() => recherche.next('reprise'), 400);
setTimeout(() => abonnement.unsubscribe(), 800);
''',
      task:
          r'''Prédis la sortie avant lancement. Compare lent remplacé par rapide, erreur puis reprise. Dans une copie, déplace catchError à l’extérieur du switchMap : cherche la perte de reprise et explique le mécanisme. Conserve normal, frontière où la première lecture est déjà terminée, erreur et retrait avant réponse. Attends la disponibilité du runtime pour déclarer les observations.''',
      question:
          r'''Pourquoi placer le remplacement d’erreur à l’intérieur de switchMap dans ce cas ?''',
      explanation:
          r'''La portée du remplacement est la lecture intérieure. La source extérieure peut encore produire une nouvelle recherche ; ce n’est pas une garantie métier sur des mutations.''',
      independentPractice:
          r'''Construis une recherche de titres à deux réponses dans l’ordre inversé et une erreur récupérable. Remets chronologie, code sans solution copiée et preuve du nettoyage quand les outils sont fournis.''',
      codeLanguage: r'''TypeScript''',
      answers: [
        r'''Pour laisser la source de prochaines recherches active après l’échec d’une lecture.''',
        r'''Pour rendre toute écriture distante annulable.''',
        r'''Pour supprimer le besoin d’un abonnement.''',
      ],
      correct: 0,
      documentTopics: [
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/Observable.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/operators/switchMap.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/operators/catchError.ts''',
        r'''https://raw.githubusercontent.com/ReactiveX/rxjs/7.8.2/src/internal/observable/of.ts''',
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
};
