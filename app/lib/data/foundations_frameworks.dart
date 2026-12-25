part of 'catalog.dart';

const frameworkFoundationTopics = <String, List<FoundationTopic>>{
  'html': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à HTML',
      language: 'HTML',
      explanation:
          r'''HTML sert à décrire le contenu d'une page : un titre, une recette, une liste ou un lien. Un navigateur, comme Firefox ou Chrome, lit cette description et affiche la page. Tu écris dans un fichier texte ; le navigateur en montre le résultat. Nous allons fabriquer une petite page de club, sans connaissance préalable. Pour chaque étape, lis l'exemple, recopie-le, observe le résultat puis change un détail. Les chevrons délimitent des balises : ils indiquent le rôle du texte. La couleur et les interactions viendront avec d'autres outils ; ici, tu apprends à donner une structure compréhensible.''',
      example: r'''<h1>Le club des explorateurs</h1>
<p>Notre première aventure commence ici.</p>''',
      walkthrough:
          r'''Dans cet aperçu, <h1> ouvre un titre principal et </h1> le ferme. Le texte situé entre les deux apparaît comme titre. Le signe / distingue la fermeture. La paire <p> et </p> délimite un paragraphe. Chaque ensemble forme un élément HTML. Les retours à la ligne rendent le fichier lisible, mais le navigateur décide de l'affichage selon les éléments. Tu ouvriras réellement ce premier fichier à l'étape suivante.''',
      task:
          'Invente le nom de ton club et une phrase annonçant sa première mission.',
      question: 'Quel est le rôle du HTML dans cet exemple ?',
      answers: [
        'Donner un rôle au titre et au paragraphe.',
        'Installer le navigateur.',
        'Calculer automatiquement un score.',
      ],
      correct: 0,
      feedback:
          'HTML structure le contenu. h1 indique un titre principal et p un paragraphe ; le navigateur interprète ces éléments pour afficher la page.',
      documentTopics: [
        'mdn-html-de98ddaa8ef40d60994b',
        'mdn-html-70b9319075fa63c09d4e',
        'html-css-2020/roles',
        'html-css-2020/balises',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Créer un fichier et ouvrir sa page',
      language: 'HTML',
      explanation:
          r'''Crée un dossier club sur ton ordinateur. Ouvre un éditeur de texte, par exemple VS Code, puis enregistre l'exemple dans ce dossier sous le nom index.html, en UTF-8. Vérifie que le nom ne se termine pas par .txt ; sous Windows, active l'affichage des extensions dans l'Explorateur. Double-clique sur index.html pour l'ouvrir dans ton navigateur. Garde les deux fenêtres ouvertes : tu modifies le texte dans l'éditeur, tu enregistres, puis tu actualises le navigateur. Cette boucle suffit pour apprendre HTML en local. Le fichier reste sur ton ordinateur et tu n'as encore aucun site à publier.''',
      example: r'''<!doctype html>
<html lang="fr">
  <head>
    <meta charset="utf-8">
    <title>Mon club</title>
  </head>
  <body>
    <h1>Bienvenue au club</h1>
  </body>
</html>''',
      walkthrough:
          r'''doctype annonce un document HTML moderne. html contient la page et lang="fr" précise sa langue : lang est un attribut, une information portée par une balise. head regroupe les informations sur le document. meta charset="utf-8" permet de lire les accents ; meta ne possède pas de fermeture. title nomme l'onglet. body contient ce que le visiteur voit. Change le h1, enregistre avec Ctrl+S, puis actualise pour vérifier que tu modifies le bon fichier.''',
      task:
          'Donne un nom différent à l’onglet et au grand titre, puis retrouve chacun dans le navigateur.',
      question:
          'Tu modifies le fichier, mais la page affiche encore l’ancien titre. Que faire ?',
      answers: [
        'Renommer body en title.',
        'Enregistrer le fichier puis actualiser la page.',
        'Supprimer les chevrons.',
      ],
      correct: 1,
      feedback:
          'Le navigateur affiche la dernière version qu’il a chargée. Enregistrer dans l’éditeur, puis actualiser le bon fichier, permet de voir la modification.',
      documentTopics: [
        'mdn-html-54db25939eaf3a82c816',
        'html-css-2020/structure',
        'html-css-2020/enregistrer',
      ],
    ),
    FoundationTopic(
      id: 'elements',
      title: 'Assembler des éléments sans croiser les balises',
      language: 'HTML',
      explanation:
          r'''Dans le body de ta page, chaque morceau de texte reçoit un rôle. Le titre principal utilise h1 ; une rubrique située dessous utilise h2. Un paragraphe utilise p et un passage important peut utiliser strong. Les éléments peuvent en contenir d'autres : on parle d'imbrication. Imagine des boîtes rangées les unes dans les autres. Une boîte intérieure doit se fermer avant celle qui la contient. Les espaces placés au début des lignes, appelés indentation, montrent ce rangement dans le fichier. Ils t'aident à retrouver une fermeture manquante, même quand le navigateur tente de réparer une erreur.''',
      example: r'''<h1>Le club des explorateurs</h1>
<h2>La mission du jour</h2>
<p>Retrouver <strong>trois indices</strong> dans le jardin.</p>''',
      walkthrough:
          r'''Remplace le contenu de body par cet exemple, tout en conservant le reste du document. h2 introduit une rubrique sous h1. Dans p, strong commence avant « trois indices » et se ferme juste après. Le paragraphe se ferme ensuite : les balises ne se croisent pas. strong signifie que ces mots sont importants, même si le navigateur les affiche souvent en gras. Le chiffre du titre indique son niveau dans le document, pas une taille à choisir au hasard.''',
      task:
          'Ajoute une rubrique « Matériel » et un paragraphe contenant un objet important avec strong.',
      question: 'Quelle imbrication ferme les éléments dans le bon ordre ?',
      answers: [
        '<p><strong>Indice</p></strong>',
        '<p><strong>Indice</strong></p>',
        '<strong><p>Indice</strong></p>',
      ],
      correct: 1,
      feedback:
          'L’élément ouvert à l’intérieur se ferme en premier. Le passage strong appartient au paragraphe, donc </strong> précède </p>.',
      documentTopics: [
        'mdn-html-dac0e38e1fb9ff7ba46a',
        'mdn-html-de98ddaa8ef40d60994b',
        'mdn-html-70b9319075fa63c09d4e',
        'html-css-2020/importance',
        'html-css-2020/commentaires-html',
      ],
    ),
    FoundationTopic(
      id: 'listes',
      title: 'Préparer une liste de matériel et des étapes',
      language: 'HTML',
      explanation:
          r'''Une liste rassemble plusieurs éléments de même nature. Elle évite de fabriquer de faux points avec des tirets dans un paragraphe. Pour le matériel du club, l'ordre ne change pas le sens : utilise ul, une liste non ordonnée. Pour les actions d'une mission, l'ordre compte : utilise ol, une liste ordonnée. Chaque entrée se place dans un élément li. Le navigateur ajoute lui-même les puces ou les numéros. Cette structure reste compréhensible quand on écoute la page avec un lecteur d'écran. Tu peux ajouter une entrée sans renuméroter les suivantes ni modifier toute la présentation.''',
      example: r'''<h2>Matériel</h2>
<ul>
  <li>Une carte</li>
  <li>Un crayon</li>
</ul>
<h2>Mission</h2>
<ol>
  <li>Trouver le grand arbre</li>
  <li>Dessiner son symbole</li>
</ol>''',
      walkthrough:
          r'''ul contient les deux entrées du matériel ; chacune commence par <li> et se termine par </li>. ol contient les actions à réaliser dans l'ordre. Les numéros affichés ne figurent pas dans le texte du fichier : ils découlent du type de liste. Les h2 annoncent les deux rubriques. Place cet ensemble dans body. Ajoute ensuite une entrée au milieu de ol : le navigateur actualise les numéros lorsque tu recharges la page.''',
      task:
          'Prépare le sac de ton explorateur avec trois objets et une mission en trois actions.',
      question: 'Quel élément convient pour les étapes d’une recette ?',
      answers: [
        'p, répété avec des espaces.',
        'ul, car toute liste est sans ordre.',
        'ol, car l’ordre des étapes compte.',
      ],
      correct: 2,
      feedback:
          'ol exprime une suite ordonnée. Ses entrées li seront numérotées automatiquement ; ul convient lorsque l’ordre n’est pas significatif.',
      documentTopics: [
        'mdn-html-70b9319075fa63c09d4e',
        'mdn-html-de98ddaa8ef40d60994b',
        'html-css-2020/listes',
      ],
    ),
    FoundationTopic(
      id: 'liens',
      title: 'Relier deux pages avec un chemin',
      language: 'HTML',
      explanation:
          r'''Un lien permet de passer d'une page à une autre. Il possède un texte visible et une destination, stockée dans l'attribut href de l'élément a. Crée missions.html dans le même dossier que index.html en reprenant le squelette complet de la page. Donne-lui un titre et une mission. Le nom missions.html devient alors un chemin relatif : le navigateur cherche ce fichier à côté de la page actuelle. Une adresse commençant par https:// désigne une destination complète sur le Web. Choisis un texte de lien qui annonce clairement ce qu'on trouvera après le clic, comme « Découvrir nos missions ».''',
      example: r'''<!-- Dans le body de index.html -->
<a href="missions.html">Découvrir nos missions</a>

<!-- Dans le body de missions.html -->
<a href="index.html">Revenir à l’accueil du club</a>''',
      walkthrough:
          r'''a ouvre un lien ; href="missions.html" en précise la destination entre guillemets. Le texte placé avant </a> reste visible et activable au clavier. Les passages <!-- ... --> sont des commentaires : ils servent à te guider et ne s'affichent pas. Les deux liens appartiennent à deux fichiers différents. Respecte exactement les noms enregistrés, y compris l'extension. Si le fichier n'existe pas à l'emplacement indiqué, le navigateur ne pourra pas afficher la destination.''',
      task:
          'Crée une page tresor.html et installe un aller-retour entre cette page et l’accueil.',
      question: 'À quoi sert href="missions.html" ?',
      answers: [
        'À définir le texte du lien.',
        'À indiquer le fichier à ouvrir.',
        'À rendre tous les titres plus grands.',
      ],
      correct: 1,
      feedback:
          'href contient la destination du lien. Ici, le navigateur cherche missions.html dans le même dossier que la page de départ.',
      documentTopics: ['mdn-html-dc840c7dd7bcd1be68e9', 'html-css-2020/liens'],
    ),
    FoundationTopic(
      id: 'regions',
      title: 'Organiser une page avec des régions utiles',
      language: 'HTML',
      explanation:
          r'''Quand la page grandit, ses grandes parties méritent aussi un nom. header peut contenir son en-tête, nav ses liens de navigation, main son contenu principal et footer les informations de fin. Ces éléments donnent des repères au navigateur et aux personnes qui utilisent des outils d'assistance. Ils ne créent pas automatiquement des colonnes ni des couleurs. Garde un seul main visible pour le contenu principal de la page. Les titres continuent à organiser ce contenu à l'intérieur des régions. Tu peux maintenant reprendre ta page de club et y placer des repères faciles à retrouver.''',
      example: r'''<header><h1>Le club des explorateurs</h1></header>
<nav><a href="missions.html">Nos missions</a></nav>
<main>
  <h2>Bienvenue</h2>
  <p>Choisis une aventure pour cet après-midi.</p>
</main>
<footer><p>Rendez-vous samedi au jardin.</p></footer>''',
      walkthrough:
          r'''Chaque paire de balises contient une partie de la page. Le lien placé dans nav garde son href et son fonctionnement habituel. main accueille le titre de rubrique et son paragraphe. footer reste un contenu HTML ordinaire auquel on donne un rôle de pied de page. Remplace seulement le body par cet ensemble. Sans feuille de style, les régions s'empilent généralement ; leur intérêt immédiat est de décrire clairement l'organisation du document.''',
      task:
          'Range l’accueil du club en quatre régions et ajoute un lien de navigation vers ton trésor.',
      question: 'Quel élément représente le contenu principal de cette page ?',
      answers: ['main', 'footer', 'title'],
      correct: 0,
      feedback:
          'main identifie le contenu principal. title nomme l’onglet dans head ; footer contient les informations de fin.',
      documentTopics: [
        'mdn-html-54db25939eaf3a82c816',
        'html-css-2020/semantique',
      ],
    ),
    FoundationTopic(
      id: 'formulaire',
      title: 'Recueillir un surnom avec un formulaire',
      language: 'HTML',
      explanation:
          r'''Un formulaire rassemble des champs dans lesquels une personne saisit des informations. Nous allons préparer une inscription de club. label nomme le champ, input permet d'y écrire et button propose l'envoi. Associer le label au champ rend le formulaire plus facile à comprendre et à utiliser. Un attribut name donne le nom sous lequel la valeur sera envoyée ; id identifie le champ dans la page. HTML peut demander une saisie avec required, mais il ne stocke pas les inscriptions. L'envoi et l'enregistrement nécessiteront un serveur. Pour cette première expérience, observe surtout la saisie, le focus et le contrôle d'un champ vide.''',
      example: r'''<form method="get">
  <label for="surnom">Ton surnom d’explorateur</label>
  <input id="surnom" name="surnom" type="text" required>
  <button type="submit">Rejoindre le club</button>
</form>''',
      walkthrough:
          r'''form contient les contrôles et method="get" choisit un envoi dont les valeurs apparaissent dans l'adresse. Sans action, la destination est la page actuelle. for="surnom" relie le label au champ dont id vaut surnom. input est un élément vide, sans </input>. type="text" autorise du texte. required exige une valeur dans le navigateur. Le bouton submit déclenche l'envoi ; sur un fichier local, aucun programme ne traite encore ce surnom.''',
      task:
          'Essaie l’envoi à vide, puis invente un surnom et clique sur son étiquette pour sélectionner le champ.',
      question: 'Quelle paire associe le libellé au champ ?',
      answers: [
        'method et type',
        'name et submit',
        'for sur label et id sur input',
      ],
      correct: 2,
      feedback:
          'Le for du label doit reprendre l’id du champ. name sert à nommer la valeur envoyée, ce qui est un rôle différent.',
      documentTopics: [
        'mdn-html-cf47ffa2726ca0ffa507',
        'html-css-2020/formulaires',
        'html-css-2020/champs',
        'php-mysql-2020/formulaire-html',
      ],
    ),
    FoundationTopic(
      id: 'validation-formulaire',
      title: 'Tester les contraintes avant de préparer un vrai envoi',
      language: 'HTML',
      explanation:
          r'''Une inscription demande parfois un nombre de places plutôt qu'un simple surnom. Le type du champ et ses attributs décrivent alors les valeurs attendues. Crée reservation.html dans le dossier club et recopie ce document complet. Ouvre-le par double-clic, puis enregistre et actualise après chaque changement. type="number" prépare une saisie numérique ; min, max et step fixent ici un entier de un à six. required demande une valeur. Le formulaire utilise GET vers ce même fichier local : il sert à observer la validation et l'adresse obtenue, sans inscrire qui que ce soit. Une contrainte dans le navigateur aide la saisie ; un futur serveur devra refaire ses contrôles.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Préparer une réservation</title>
</head>
<body>
  <main>
    <h1>Préparer les places du club</h1>
    <p>Choisis de une à six places, sans fraction.</p>
    <form method="get">
      <label for="places">Nombre de places</label>
      <input id="places" name="places" type="number"
        min="1" max="6" step="1" required>
      <button type="submit">Essayer la demande</button>
    </form>
    <a href="index.html">Accueil du club</a>
  </main>
</body>
</html>''',
      walkthrough:
          r'''id et for relient le champ et son label ; name donne le nom envoyé dans l'adresse. min="1" inclut un et max="6" inclut six. step="1" fixe des pas entiers à partir de un. Le bouton submit demande au navigateur de valider avant l'envoi : vide, zéro, sept et une fraction comme 1.5 doivent être refusés, éventuellement dès la frappe selon le navigateur. Un et six doivent être acceptés ; l'adresse contient alors places=1 ou places=6. Le fichier rechargé ne confirme aucun stockage. Ouvre aussi reservation.html?places=99 en modifiant l'adresse : écrire une URL contourne cette validation de saisie et ne donne pas au fichier HTML un programme de contrôle serveur.''',
      task:
          'Relève les résultats pour vide, 0, 1, 6, 7 et une fraction. Passe ensuite la capacité à quatre et refais les essais aux deux bornes. Parcours le champ, le bouton et le lien avec Tab.',
      question:
          'Une personne ouvre directement une adresse contenant places=99. Que garantit le required de ce fichier ?',
      answers: [
        'Que la valeur a été validée et enregistrée par un serveur.',
        'Seulement une aide à la saisie lors de la soumission normale du formulaire.',
        'Que toute adresse contenant 99 sera refusée par Internet.',
      ],
      correct: 1,
      feedback:
          'Les contraintes HTML sont vérifiées par le navigateur pendant la soumission habituelle. Elles ne créent ni traitement serveur ni stockage ; une adresse peut être construite directement.',
      documentTopics: [
        'mdn-html-8841d2f3e77ceec49b1f',
        'mdn-html-96aa9d89b89e61f76b9f',
        'mdn-html-3aefb4c7cec6ffdd76fc',
        'mdn-html-4ed4148245eb1b255f15',
      ],
    ),
  ],
  'css': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à CSS',
      language: 'CSS',
      explanation:
          r'''CSS décrit l'apparence d'une page : couleur, espaces, taille du texte et disposition. Le navigateur lit d'abord le HTML, qui nomme les éléments du contenu, puis applique des règles CSS à ces éléments. Tu vas créer une carte de personnage et apprendre à la rendre lisible sur plusieurs tailles d'écran. Ce cours reprend le HTML nécessaire : aucun autre cours n'est obligatoire. À chaque étape, conserve un résultat qui fonctionne, change une propriété et compare avant et après. Une règle choisit une cible, appelée sélecteur, puis lui donne des propriétés et des valeurs. Le navigateur possède déjà des styles de base que tes règles peuvent modifier.''',
      example: r'''p { color: navy; }''',
      walkthrough:
          r'''En HTML, <p> et </p> délimitent un paragraphe. La règle CSS de cet aperçu demande de colorer les paragraphes : le sélecteur p les désigne et les accolades entourent les déclarations. color nomme une propriété et navy sa valeur, une couleur bleu foncé. Les deux-points relient propriété et valeur ; le point-virgule termine la déclaration. Tu prépareras à l'étape suivante une page HTML et le fichier style.css où recopier cette règle.''',
      task:
          'Imagine une carte de personnage et choisis la couleur que tu voudras essayer en premier.',
      question:
          'Quelle partie de p { color: navy; } désigne les éléments concernés ?',
      answers: ['navy', 'p', 'color'],
      correct: 1,
      feedback:
          'p est le sélecteur : il cible les paragraphes. color est la propriété modifiée et navy la valeur choisie.',
      documentTopics: [
        'mdn-css-ae065bf4e1cca1f90928',
        'mdn-css-2c14375b1e3829de3a11',
        'html-css-2020/regles-css',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer son atelier HTML et CSS',
      language: 'HTML',
      explanation:
          r'''Crée un dossier carte, puis deux fichiers texte dans un éditeur comme VS Code : index.html et style.css. Une extension est la fin du nom du fichier ; vérifie qu'aucun .txt ne s'est ajouté. Le premier fichier contient la structure de la page ; le second contiendra les règles de présentation. Ouvre index.html dans un navigateur par double-clic. Ajoute ensuite p { color: navy; } dans style.css et enregistre les deux fichiers. Actualise la page pour voir le paragraphe changer. Garde l'éditeur et le navigateur côte à côte : tu pourras retrouver rapidement quel changement produit quel effet.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Ma carte</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Mina, exploratrice</h1>
  <p>Spécialité : retrouver les chemins perdus.</p>
</body>
</html>''',
      walkthrough:
          r'''html enveloppe la page, head ses informations et body son contenu visible. h1 est un titre et p un paragraphe ; leurs fermetures commencent par /. meta charset préserve les accents et la ligne viewport adapte les dimensions aux écrans mobiles. link rel="stylesheet" charge une feuille de style ; href indique son chemin, ici un fichier voisin. Les éléments link et meta ne se ferment pas. Si aucune couleur n'apparaît, vérifie d'abord le nom style.css et l'enregistrement.''',
      task:
          'Charge une règle qui colore le paragraphe en green, puis retrouve style.css dans ton dossier.',
      question:
          'Quel fichier faut-il ouvrir dans le navigateur pour voir la carte mise en forme ?',
      answers: [
        'index.html',
        'style.css uniquement',
        'Un fichier nommé obligatoirement navigateur.txt',
      ],
      correct: 0,
      feedback:
          'Le navigateur ouvre index.html, puis charge style.css grâce à link. La feuille CSS seule ne contient pas le contenu de la carte.',
      documentTopics: [
        'mdn-css-7100c512d940422b5044',
        'mdn-html-54db25939eaf3a82c816',
        'html-css-2020/ecrire-css',
      ],
    ),
    FoundationTopic(
      id: 'regles',
      title: 'Écrire une règle et lire ses valeurs',
      language: 'CSS',
      explanation:
          r'''Une règle peut appliquer plusieurs changements à la même cible. Tu vas rendre le titre identifiable et le paragraphe confortable à lire. color modifie le texte, background-color son fond, font-size sa taille et line-height l'espace entre les lignes. Une longueur exprimée en px utilise des pixels CSS ; rem prend comme référence la taille de texte de la racine du document, habituellement 16 pixels par défaut. Une hauteur de ligne sans unité multiplie la taille du texte. Commence avec peu de propriétés : il sera plus facile de comprendre une valeur inattendue et de conserver un texte lisible.''',
      example: r'''h1 {
  color: navy;
  font-size: 2rem;
}
p {
  background-color: aliceblue;
  font-size: 1rem;
  line-height: 1.6;
}''',
      walkthrough:
          r'''Place ces règles dans style.css. La première paire d'accolades regroupe les consignes pour h1 ; la seconde concerne p. 2rem représente deux fois la taille du texte racine. La valeur 1.6 de line-height demande une ligne haute de 1,6 fois la taille de police. Les noms anglais des propriétés doivent garder leurs tirets. Change une valeur, enregistre, actualise, puis vérifie que seule la cible attendue a changé ; une accolade oubliée peut perturber les règles suivantes.''',
      task:
          'Crée une ambiance « nuit polaire » avec un titre foncé et un fond de paragraphe clair.',
      question: 'Que signifie line-height: 1.6 sans unité ?',
      answers: [
        'Le paragraphe contient exactement 1,6 mot.',
        'Le texte devient transparent.',
        'La hauteur de ligne vaut 1,6 fois la taille du texte.',
      ],
      correct: 2,
      feedback:
          'Une hauteur de ligne sans unité est un multiplicateur de la taille de police. Elle suit donc mieux les changements de taille du texte.',
      documentTopics: [
        'mdn-css-2c14375b1e3829de3a11',
        'mdn-css-7100c512d940422b5044',
        'html-css-2020/interlignes',
      ],
    ),
    FoundationTopic(
      id: 'classes-cascade',
      title: 'Cibler une classe et comprendre qui gagne',
      language: 'HTML',
      explanation:
          r'''Cibler tous les paragraphes devient gênant si un seul doit signaler une information importante. En HTML, l'attribut class ajoute un nom de groupe à un élément. En CSS, un point devant ce nom sélectionne les membres du groupe. Plusieurs règles peuvent viser le même élément : le navigateur détermine alors quelle déclaration s'applique. Pour nos règles simples, une classe est plus précise qu'un nom de balise ; à précision égale, la déclaration écrite plus tard gagne. Cette sélection fait partie de la cascade. Apprends à expliquer le résultat avant d'ajouter d'autres règles : tu éviteras de corriger une couleur par hasard.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <title>Les annonces du club</title>
  <style>
    p { color: navy; }
    .alerte { color: maroon; }
  </style>
</head>
<body>
  <p class="alerte">Dernière place dans l’équipe !</p>
  <p>Départ samedi.</p>
</body>
</html>''',
      walkthrough:
          r'''Remplace index.html par ce document complet, enregistre et actualise. style contient les règles dans head ; les paragraphes restent dans body. class="alerte" affecte le premier au groupe alerte. Le sélecteur .alerte comprend un point ; la valeur HTML ne le comprend pas. Les deux paragraphes correspondent à p, mais seul le premier correspond à .alerte. Sa couleur sera maroon, car une classe l'emporte ici sur un sélecteur de balise. Le second reste navy. Pour revenir à une feuille séparée, déplace les règles dans style.css et rétablis le link de l'atelier.''',
      task:
          'Ajoute un deuxième paragraphe alerte, puis vérifie que le paragraphe ordinaire garde sa couleur.',
      question:
          'Avec ces deux règles, quelle couleur aura le paragraphe class="alerte" ?',
      answers: [
        'navy, car p figure en premier.',
        'maroon, car .alerte est plus spécifique.',
        'Aucune couleur, car les règles s’annulent.',
      ],
      correct: 1,
      feedback:
          'La classe .alerte est plus spécifique que p dans cet exemple. Elle fournit donc la couleur du paragraphe qui possède cette classe.',
      documentTopics: [
        'mdn-css-1bb9debe851ccb8a9470',
        'mdn-css-7100c512d940422b5044',
        'html-css-2020/class-id',
        'html-css-2020/cascade',
      ],
    ),
    FoundationTopic(
      id: 'boites',
      title: 'Faire de la place autour et à l’intérieur',
      language: 'CSS',
      explanation:
          r'''Chaque élément affiché occupe une boîte. Son contenu peut être entouré d'un espace intérieur, padding, puis d'une bordure, border, puis d'un espace extérieur, margin. Tu peux comparer la carte à une enveloppe : padding sépare le message du bord ; margin sépare l'enveloppe de ses voisines. width fixe une largeur, mais une largeur rigide peut déborder sur un petit écran. Utilise plutôt une largeur maximale avec max-width et conserve une largeur disponible souple. box-sizing: border-box fait compter padding et bordure dans la largeur annoncée. Ces repères permettent de comprendre un débordement avant de déplacer tout le contenu.''',
      example: r'''/* Règle à placer dans style.css. */
.carte {
  box-sizing: border-box;
  max-width: 24rem;
  padding: 1rem;
  border: 2px solid navy;
  margin: 1rem auto;
}''',
      walkthrough:
          r'''Dans index.html, remplace l'ouverture <p> du paragraphe ordinaire par <p class="carte">. Rétablis dans head <link rel="stylesheet" href="style.css"> et place la règle dans style.css. Le commentaire CSS commence par /* et se termine par */. .carte vise le paragraphe portant cette classe. padding ajoute un espace intérieur de 1rem sur les quatre côtés. border regroupe épaisseur, style du trait et couleur. margin: 1rem auto conserve un espace vertical et répartit automatiquement l'espace horizontal restant. max-width limite la largeur de la carte tout en lui permettant de rétrécir.''',
      task:
          'Transforme ton paragraphe en carte, puis double padding et observe où l’espace apparaît.',
      question:
          'Quelle propriété ajoute de l’espace entre le texte et sa bordure ?',
      answers: ['padding', 'margin', 'color'],
      correct: 0,
      feedback:
          'padding crée l’espace intérieur. margin agit à l’extérieur de la bordure ; color concerne la couleur du texte.',
      documentTopics: [
        'mdn-css-e03073dc187b86d6e938',
        'html-css-2020/boites',
        'html-css-2020/box-sizing',
        'html-css-2020/margin',
      ],
    ),
    FoundationTopic(
      id: 'flexbox',
      title: 'Ranger des objets avec Flexbox',
      language: 'HTML',
      explanation:
          r'''Pour présenter les objets du sac côte à côte, un système de disposition est plus utile qu'une suite d'espaces dans le texte. Flexbox organise les enfants directs d'un conteneur selon un axe. Un conteneur est simplement l'élément qui contient les autres. display: flex active ce mode ; par défaut, les enfants se suivent sur une ligne. gap crée un espacement régulier entre eux. flex-wrap: wrap autorise de nouvelles lignes quand la place manque. Ces règles concernent le parent : tu n'as pas à calculer manuellement la position de chaque objet. Garde le HTML dans un ordre logique, car cet ordre reste celui de la lecture.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Le sac de l’exploratrice</title>
  <style>
    .sac { display: flex; flex-wrap: wrap; gap: 1rem; }
    .sac p { margin: 0; padding: 1rem; background: aliceblue; }
  </style>
</head>
<body>
  <div class="sac">
    <p>Carte</p>
    <p>Lampe</p>
    <p>Boussole</p>
  </div>
  <a href="https://example.org">Une autre aventure</a>
</body>
</html>''',
      walkthrough:
          r'''Remplace index.html par ce document complet ; ses règles sont dans style, à l'intérieur de head. div regroupe trois paragraphes sans ajouter de signification particulière. Sa classe sac reçoit display: flex, donc ses enfants deviennent des éléments flexibles. Le sélecteur .sac p, avec un espace, vise les paragraphes situés dans sac. Leur marge par défaut est supprimée pour que gap contrôle clairement l'écart. background colore leur fond. Réduis la fenêtre pour observer le retour à la ligne ; le lien servira aussi à l'essai clavier suivant.''',
      task:
          'Ajoute une corde et une gourde au sac, puis réduis la fenêtre jusqu’à obtenir deux lignes.',
      question:
          'Sur quel élément placer display: flex pour aligner les trois paragraphes ?',
      answers: [
        'Sur chaque lettre.',
        'Sur le conteneur .sac.',
        'Uniquement sur le troisième paragraphe.',
      ],
      correct: 1,
      feedback:
          'Flexbox s’active sur le parent ; ses enfants directs participent à la disposition. gap et flex-wrap se règlent aussi sur ce conteneur.',
      documentTopics: [
        'mdn-css-725b8cb83dd8204e5b55',
        'mdn-css-e03073dc187b86d6e938',
        'html-css-2020/flexbox',
      ],
    ),
    FoundationTopic(
      id: 'responsive',
      title: 'Adapter la carte à la largeur disponible',
      language: 'CSS',
      explanation:
          r'''Une page peut être consultée sur un téléphone, un ordinateur ou avec un fort zoom. Une mise en page adaptable commence par des éléments qui tiennent dans un espace étroit. Une requête média ajoute ensuite des règles lorsque certaines conditions sont remplies. Nous allons garder les objets du sac en colonne sur une petite largeur et les ranger en ligne à partir de 40rem. Ce seuil concerne la largeur de la fenêtre d'affichage, pas une marque de téléphone. Vérifie aussi que les textes restent lisibles et que les liens restent accessibles au clavier. Une adaptation réussie préserve les informations tout en changeant leur disposition.''',
      example: r'''.sac {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}
@media (min-width: 40rem) {
  .sac { flex-direction: row; flex-wrap: wrap; }
}
a:focus-visible { outline: 3px solid navy; }''',
      walkthrough:
          r'''Dans le bloc style de index.html, remplace l'ancienne règle .sac par les règles de cet exemple ; conserve .sac p et le contenu de body. flex-direction: column empile les enfants. @media ouvre un groupe conditionnel ; min-width: 40rem signifie « au moins 40rem de large ». À ce seuil, row rétablit une ligne et wrap autorise son retour. Les deux accolades finales ferment des blocs différents. a:focus-visible cible un lien lorsqu'un indicateur de focus est nécessaire, notamment au clavier ; outline dessine son contour sans changer la taille de la boîte.''',
      task:
          'Dans le body conservé, ajoute id="sac" au div de classe sac. Après le lien existant, ajoute <a href="#sac">Retour au sac</a>. De part et d’autre de 40rem, passe d’un lien à l’autre avec Tab puis Maj+Tab. Vérifie le contour à chaque arrêt et active Retour au sac avec Entrée pour retrouver la cible #sac.',
      question:
          'Quand la règle située dans @media (min-width: 40rem) s’applique-t-elle ?',
      answers: [
        'Seulement sur un téléphone.',
        'Toujours, même sous le seuil.',
        'Quand la largeur disponible atteint au moins 40rem.',
      ],
      correct: 2,
      feedback:
          'min-width exprime un seuil de largeur de la zone d’affichage. Les règles de base restent utilisées ; celles du bloc conditionnel les complètent au seuil indiqué.',
      documentTopics: [
        'html-css-2020/responsive',
        'html-css-2020/viewport',
        'html-css-2020/media-queries',
        'mdn-css-eff0ab434087008b7252',
      ],
    ),
    FoundationTopic(
      id: 'diagnostic-debordement',
      title: 'Retrouver et corriger un texte qui dépasse sa carte',
      language: 'HTML',
      explanation:
          r'''Une carte peut tenir à l'écran avec un nom court et déborder avec une adresse sans espaces. Testons cette erreur avec un document isolé : crée diagnostic.html dans carte, recopie l'exemple et ouvre-le dans le navigateur. Le CSS est dans style, donc aucun fichier externe n'est nécessaire. max-width limite la boîte, mais ne crée pas à lui seul de points de coupure dans un long mot. overflow-wrap: anywhere autorise cette coupure lorsque le texte ne tient plus. Nous allons désactiver puis réactiver cette propriété dans les outils de développement pour vérifier la cause, avant d'enregistrer la correction dans le fichier.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Diagnostic de la carte</title>
  <style>
    .carte {
      box-sizing: border-box;
      max-width: 22rem;
      margin: 1rem auto;
      padding: 1rem;
      border: 2px solid navy;
      overflow-wrap: anywhere;
    }
    p { line-height: 1.6; }
  </style>
</head>
<body>
  <article class="carte">
    <h1>Le carnet de Mina</h1>
    <p>exploratriceDesForetsLumineusesSansAucunEspacePourCouperLaLigne</p>
    <a href="index.html">Retour à la carte</a>
  </article>
</body>
</html>''',
      walkthrough:
          r'''À une largeur de fenêtre proche de 320 pixels, tout le mot doit rester dans la bordure et le lien sous le texte doit rester accessible. Clique droit sur le paragraphe puis Inspecter. Dans Styles, retrouve .carte, héritée par le paragraphe, et décoche overflow-wrap : observe le dépassement. Réactive la déclaration et retrouve la coupure. Les essais dans l'inspecteur sont temporaires : actualiser recharge le fichier enregistré. Dans l'éditeur, retire la déclaration, enregistre, actualise pour reproduire le défaut, puis restaure-la. Le texte reste entier ; aucun caractère n'est supprimé. Ne confonds pas cette correction avec cacher la partie qui dépasse, ce qui rendrait le contenu inaccessible.''',
      task:
          'Teste un nom court, la chaîne sans espaces et un paragraphe de plusieurs phrases, à petite largeur puis avec un zoom de 200 %. Note la règle responsable et conserve la correction après actualisation.',
      question:
          'Tu coches une propriété dans l’inspecteur, mais le défaut revient après actualisation. Pourquoi ?',
      answers: [
        'L’inspecteur ne modifie pas automatiquement ton fichier diagnostic.html enregistré.',
        'max-width efface le fichier à chaque chargement.',
        'Le navigateur interdit les textes de plusieurs lignes.',
      ],
      correct: 0,
      feedback:
          'L’inspecteur permet d’essayer une hypothèse dans la page chargée. Il faut reporter la correction dans le CSS du fichier, l’enregistrer puis recharger pour la conserver.',
      documentTopics: [
        'mdn-css-19deacbb8277a68a3335',
        'mdn-css-c490743c769fb75f4268',
      ],
    ),
  ],
  'php': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à PHP',
      language: 'PHP',
      explanation:
          r'''PHP est un langage qui prépare des réponses sur un serveur. Le navigateur demande une page ; le serveur exécute le programme PHP et renvoie du contenu, souvent du HTML. Le navigateur affiche ce résultat. Tu vas fabriquer un petit accueil personnalisé pour un club. Nous reprenons ici les fichiers, le HTML, les valeurs et les formulaires avant de recevoir une saisie. Lis chaque exemple comme une suite d'instructions, reproduis le résultat puis réalise le petit défi. Tu n'as besoin ni de connaître un autre langage ni de créer une base de données pour commencer. Un premier message visible suffit à comprendre le trajet.''',
      example: r'''<?php
echo 'Bienvenue au club !';''',
      walkthrough:
          r'''<?php annonce le début d'instructions PHP. echo envoie du texte dans la réponse. Les apostrophes délimitent une chaîne, c'est-à-dire une valeur textuelle ; elles ne sont pas affichées. Le point-virgule termine l'instruction. Dans un fichier contenant seulement du PHP, la fermeture ?> peut être omise. Ce code sera exécuté par PHP, puis le navigateur recevra seulement le message produit. Nous préparerons le serveur local avant de l'essayer réellement.''',
      task:
          'Choisis la phrase d’accueil de ton club et repère les caractères qui entourent le texte.',
      question: 'Où le code PHP de cette page est-il exécuté ?',
      answers: [
        'Dans les balises du navigateur uniquement.',
        'Sur le serveur qui prépare la réponse.',
        'Dans le clavier du visiteur.',
      ],
      correct: 1,
      feedback:
          'PHP s’exécute sur le serveur. Le navigateur reçoit le résultat produit, comme du texte ou du HTML, puis l’affiche.',
      documentTopics: [
        'php-manual-d797179a8321c39e8320',
        'php-mysql-2020/introduction',
        'php-mysql-2020/client-serveur',
      ],
    ),
    FoundationTopic(
      id: 'terminal-fichiers',
      title: 'Préparer un fichier et reconnaître son terminal',
      language: 'PowerShell',
      explanation:
          r'''Un éditeur sert à écrire le programme et le terminal à demander son exécution. Installe un éditeur comme VS Code, crée un dossier club-php puis ouvre ce dossier avec Fichier > Ouvrir le dossier. Crée index.php, recopie le premier exemple et enregistre-le en UTF-8 avec Ctrl+S. L'extension .php fait partie du nom ; sous Windows, affiche les extensions dans l'Explorateur pour éviter index.php.txt. Ouvre Terminal > Nouveau terminal. Sur Windows, choisis PowerShell dans le sélecteur du terminal pour les deux commandes proposées ici. Le dossier courant est l'endroit où les commandes cherchent les fichiers dont tu donnes seulement le nom.''',
      example: r'''Get-Location
Get-ChildItem''',
      walkthrough:
          r'''Saisis une commande puis Entrée et attends le retour de l'invite avant la suivante. L'invite est le texte déjà affiché avant le curseur, souvent PS suivi d'un chemin et de > ; ne la recopie pas. Get-Location affiche le dossier courant et Get-ChildItem son contenu : retrouve club-php et index.php. Sur macOS ou Linux, pwd et ls jouent ces rôles. Pour changer de dossier, cd suivi de son chemin entre guillemets convient dans ces terminaux. Ces commandes ne lancent pas PHP : la prochaine étape installera le programme qui lit index.php.''',
      task:
          'Retrouve index.php dans les fichiers listés, puis distingue le texte du programme de la commande saisie au terminal.',
      question:
          'Le terminal cherche index.php dans un autre dossier. Quelle information vérifier en premier ?',
      answers: [
        'Le dossier courant affiché par Get-Location.',
        'La couleur du texte dans l’éditeur.',
        'Le nombre d’onglets du navigateur.',
      ],
      correct: 0,
      feedback:
          'Un nom de fichier sans dossier est cherché à partir du dossier courant. Ouvrir club-php dans l’éditeur puis son terminal, ou y entrer avec cd, permet de retrouver index.php.',
      documentTopics: [
        'html-css-2020/editeur',
        'php-mysql-2020/premier-script',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Lancer PHP dans un dossier de travail',
      language: 'PowerShell',
      explanation:
          r'''Installe PHP 8 avec l'outil prévu pour ton système : une distribution locale comme XAMPP sur Windows fournit notamment php.exe. Reprends index.php et le terminal ouvert dans club-php. Vérifie php -v avant de lancer le serveur local. Si php est introuvable, PATH désigne la liste de dossiers où le terminal cherche ses programmes ; ajoute le dossier de PHP à cette liste puis rouvre le terminal, ou utilise directement le chemin de php.exe. Ce chemin dépend de ton installation, par exemple C:\xampp\php\php.exe. Ouvre ensuite http://127.0.0.1:8000/index.php dans le navigateur et laisse le terminal ouvert pendant l'essai.''',
      example: r'''php -v
php -S 127.0.0.1:8000''',
      walkthrough:
          r'''Tape chaque commande dans le terminal, pas dans index.php. -v demande la version ; -S démarre le serveur intégré. 127.0.0.1 désigne ton propre ordinateur et 8000 son port, comme un numéro de porte. Le serveur utilise le dossier courant pour chercher index.php. Dans PowerShell, un chemin entre guillemets se lance avec &, par exemple & "C:\xampp\php\php.exe" -v puis & "C:\xampp\php\php.exe" -S 127.0.0.1:8000. Après le démarrage, le serveur occupe ce terminal ; Ctrl+C l'arrête et rend l'invite. Si le port est déjà pris, utilise 8001 dans la commande et dans toutes les adresses suivantes. Enregistre puis actualise pour voir les modifications. Cet atelier utilise le serveur uniquement en local.''',
      task:
          'Affiche ton message dans le navigateur, modifie-le, puis arrête et relance le serveur.',
      question:
          'Que faut-il saisir dans la barre d’adresse pour faire exécuter index.php par le serveur local ?',
      answers: [
        'http://127.0.0.1:8000/index.php',
        'Le texte php -v',
        'Uniquement le chemin file:/// du fichier',
      ],
      correct: 0,
      feedback:
          'L’adresse HTTP envoie la demande au serveur PHP. Ouvrir un fichier local par file:/// ne lance pas PHP pour produire sa réponse.',
      documentTopics: [
        'php-manual-99fa2fe02e6f43673a80',
        'php-manual-d797179a8321c39e8320',
        'php-mysql-2020/environnement',
        'php-mysql-2020/premier-script',
      ],
    ),
    FoundationTopic(
      id: 'html',
      title: 'Comprendre la page HTML envoyée au navigateur',
      language: 'PHP',
      explanation:
          r'''HTML donne un rôle au contenu d'une page. Une balise commence par un chevron et un nom : h1 indique un titre principal, p un paragraphe. Une balise fermante commence par /. Une page complète contient html, puis head pour ses informations et body pour son contenu visible. PHP peut conserver ce HTML tel quel et insérer du contenu calculé à certains endroits. Remplace index.php par l'exemple : le serveur renverra le titre et le paragraphe. Apprends à distinguer ce que tu écris sur le serveur de ce que le navigateur reçoit. Cette distinction sera essentielle lorsque la page contiendra une saisie.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Le club</title></head>
<body>
  <h1>Le club des explorateurs</h1>
  <p><?php echo 'La mission commence.'; ?></p>
</body>
</html>''',
      walkthrough:
          r'''doctype annonce le type de document, lang="fr" sa langue et meta charset l'encodage des accents. Les attributs sont les informations ajoutées dans une balise, comme lang. title nomme l'onglet. Entre <p> et </p>, <?php ouvre une zone PHP ; ?> la ferme pour reprendre le HTML. echo produit le texte du paragraphe. Dans le navigateur, affiche le code source de la page : tu verras le message à la place des instructions PHP.''',
      task:
          'Ajoute un second paragraphe HTML, puis compare index.php avec le code source reçu dans le navigateur.',
      question: 'Que reçoit le navigateur à la place de <?php echo ...; ?> ?',
      answers: [
        'Le programme PHP complet à compiler.',
        'Le résultat écrit par echo.',
        'Le chemin d’installation de PHP.',
      ],
      correct: 1,
      feedback:
          'Le serveur exécute echo et insère son résultat dans la réponse HTML. Les instructions PHP restent du côté du serveur.',
      documentTopics: [
        'php-manual-d797179a8321c39e8320',
        'mdn-html-54db25939eaf3a82c816',
        'html-css-2020/balises',
        'html-css-2020/structure',
        'php-mysql-2020/afficher',
      ],
    ),
    FoundationTopic(
      id: 'diagnostic',
      title: 'Vérifier la syntaxe et retrouver une erreur PHP',
      language: 'PowerShell',
      explanation:
          r'''Une erreur de syntaxe signifie que PHP ne comprend pas la forme des instructions, par exemple une chaîne dont l'apostrophe de fermeture manque. Avant de chercher dans le navigateur, on peut demander une lecture du fichier sans exécuter ses instructions : php -l index.php. Le l est une lettre minuscule. Arrête le serveur avec Ctrl+C ou ouvre un second terminal dans club-php, puis lance cette commande sur la page de l'étape précédente. Elle affiche le nom du fichier et signale soit une syntaxe correcte, soit une erreur. Cette vérification porte sur le PHP ; elle ne contrôle ni la validité du HTML ni la justesse d'un calcul.''',
      example: r'''php -l index.php''',
      walkthrough:
          r'''Avec le fichier enregistré, tu dois lire « No syntax errors detected ». Si php n'est accessible que par son chemin complet, reprends la forme & "C:\xampp\php\php.exe" -l index.php dans PowerShell en adaptant le chemin. Retire seulement l'apostrophe après La mission commence. dans la zone echo, enregistre et relance le contrôle : une erreur de syntaxe apparaît. Le numéro de ligne indique où PHP détecte le problème, qui peut commencer juste avant. Rétablis l'apostrophe, enregistre et vérifie à nouveau. Relance ensuite le serveur si tu l'avais arrêté et actualise la page.''',
      task:
          'Provoque l’erreur de fermeture de chaîne, retrouve la ligne signalée puis corrige-la et vérifie une seconde fois.',
      question: 'Que prouve un résultat « No syntax errors detected » ?',
      answers: [
        'Le formulaire enregistre déjà les visiteurs.',
        'Le PHP enregistré est syntaxiquement lisible, sans prouver tous ses comportements.',
        'Tout le HTML et tous les calculs ont été testés.',
      ],
      correct: 1,
      feedback:
          'L’option -l lit la syntaxe sans exécuter le programme. Une syntaxe correcte ne remplace pas l’essai dans le navigateur ni la vérification des résultats.',
      documentTopics: [
        'php-manual-e217b6ff6a49add5e5d1',
        'php-mysql-2020/erreurs',
      ],
    ),
    FoundationTopic(
      id: 'valeurs-variables',
      title: 'Nommer des valeurs avec les variables PHP',
      language: 'PHP',
      explanation:
          r'''Un programme manipule des valeurs. Une chaîne représente du texte entre guillemets ou apostrophes ; un nombre s'écrit sans ces délimiteurs. Une variable donne un nom à une valeur pour pouvoir la retrouver et la modifier. En PHP, ce nom commence par $. Le signe = affecte la valeur de droite au nom de gauche. Notre club possède un nom et un nombre de places : calculons les places restantes au lieu d'écrire le résultat à la main. Chaque demande réexécute ce petit programme. À ce stade, les valeurs ne sont pas conservées entre deux visites ; elles viennent des instructions du fichier.''',
      example: r'''<?php
$club = 'Les Lucioles';
$places = 8;
$inscrits = 3;
$restantes = $places - $inscrits;
echo '<p>' . $club . ' : ' . $restantes . ' places libres.</p>';''',
      walkthrough:
          r'''$club contient une chaîne, $places et $inscrits des nombres entiers. Le signe - soustrait 3 à 8 et stocke 5 dans $restantes. Les points réunissent plusieurs morceaux de texte : c'est la concaténation. PHP transforme ici le nombre en texte pour echo. Les balises p sont elles-mêmes dans des chaînes : elles seront interprétées ensuite par le navigateur. Garde les noms sans accents pour simplifier la saisie et respecte leurs majuscules.''',
      task:
          'Agrandis le club à douze places, ajoute cinq inscrits et prédis le résultat avant d’actualiser.',
      question: 'Quelle écriture stocke le nombre 8 dans une variable PHP ?',
      answers: ['places == 8', r'$places = 8;', 'echo = places;'],
      correct: 1,
      feedback:
          r'$places est un nom de variable PHP et = lui affecte une valeur. == sert à comparer des valeurs ; ce n’est pas une affectation.',
      documentTopics: [
        'php-manual-9f35f8eb83b062faef18',
        'php-mysql-2020/variables',
        'php-mysql-2020/types',
        'php-mysql-2020/operateurs',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un message selon les places restantes',
      language: 'PHP',
      explanation:
          r'''Une condition permet de choisir les instructions à exécuter selon une situation. Notre panneau doit annoncer soit des places disponibles, soit une équipe complète. Une comparaison produit une valeur booléenne : true signifie vrai, false signifie faux. if exécute son bloc lorsque le test est vrai ; else exécute l'autre bloc dans le cas contraire. Les accolades regroupent les instructions de chaque possibilité. Ce choix se fait sur le serveur pendant la préparation de la page. Pour observer les deux chemins, modifie la valeur puis demande à nouveau la page. Tu peux ainsi vérifier le comportement sans attendre de vrais visiteurs.''',
      example: r'''<?php
$restantes = 2;
if ($restantes > 0) {
    echo '<p>Tu peux rejoindre la mission.</p>';
} else {
    echo '<p>Équipe complète !</p>';
}''',
      walkthrough:
          r'''$restantes reçoit 2. L'expression $restantes > 0 demande si ce nombre est supérieur à zéro ; les parenthèses entourent le test. Seul le premier echo est alors exécuté. Si tu remplaces 2 par 0, le test devient faux et le bloc else fournit la réponse. > compare, alors que = affecte une valeur. Les espaces au début des lignes rendent les blocs visibles pour toi ; ce sont les accolades qui les délimitent pour PHP.''',
      task:
          'Teste une équipe avec deux places, puis zéro place, et invente un message pour chaque cas.',
      question: r'Avec $restantes = 0, quel bloc est exécuté ?',
      answers: [
        'Les deux blocs.',
        'Le bloc if, car zéro est positif.',
        'Le bloc else.',
      ],
      correct: 2,
      feedback:
          '0 > 0 est faux. Le bloc if est ignoré et else fournit le message « Équipe complète ! ».',
      documentTopics: [
        'php-mysql-2020/comparaisons',
        'php-mysql-2020/conditions',
      ],
    ),
    FoundationTopic(
      id: 'fonctions',
      title: 'Réutiliser un calcul dans une fonction',
      language: 'PHP',
      explanation:
          r'''Une fonction rassemble des instructions sous un nom. Tu peux ensuite l'appeler avec des valeurs différentes. Cela devient utile si plusieurs missions affichent leur nombre de places : le calcul doit garder la même règle partout. Les valeurs reçues s'appellent des paramètres et return rend un résultat au code qui a appelé la fonction. Définir une fonction ne lance pas son calcul ; l'appel, écrit avec son nom et des parenthèses, le déclenche. Nous séparons ici le calcul de l'affichage. La fonction renvoie un nombre, puis echo choisit comment le présenter dans la réponse destinée au navigateur.''',
      example: r'''<?php
function placesLibres($capacite, $inscrits) {
    return $capacite - $inscrits;
}
$restantes = placesLibres(10, 4);
echo '<p>Places libres : ' . $restantes . '</p>';''',
      walkthrough:
          r'''function annonce la définition de placesLibres. Ses deux paramètres existent dans le corps de la fonction. À l'appel placesLibres(10, 4), 10 devient $capacite et 4 devient $inscrits, dans cet ordre. return renvoie 6 ; ce résultat est affecté à $restantes. La fonction ne produit aucune balise elle-même : echo le fait ensuite. Si tu changes l'appel en placesLibres(8, 8), tu obtiens zéro sans réécrire la soustraction.''',
      task:
          'Utilise la fonction pour deux missions et affiche un paragraphe de places libres pour chacune.',
      question: 'Quel rôle joue return dans placesLibres ?',
      answers: [
        'Renvoyer le résultat du calcul au code appelant.',
        'Ouvrir une page dans le navigateur.',
        'Installer une nouvelle fonction sur le disque.',
      ],
      correct: 0,
      feedback:
          'return termine l’appel et transmet son résultat. echo sert à écrire dans la réponse ; ces deux opérations ont des rôles différents.',
      documentTopics: ['php-mysql-2020/fonctions', 'php-mysql-2020/retour'],
    ),
    FoundationTopic(
      id: 'tableaux-associatifs',
      title: 'Retrouver une valeur par sa clé dans un tableau PHP',
      language: 'PHP',
      explanation:
          r'''Un tableau associe plusieurs valeurs dans une même collection. Avec des clés textuelles, on parle de tableau associatif : chaque nom permet de retrouver une valeur précise. Nous allons rassembler le titre et les places d'une mission, sans recevoir encore de saisie. Remplace index.php par l'exemple puis consulte-le avec le serveur PHP local. Les crochets extérieurs construisent le tableau ; à l'intérieur, => relie une clé à sa valeur et une virgule sépare les entrées. Une lecture comme $mission['titre'] demande ensuite la valeur de cette clé. Ce mécanisme servira à lire les données d'un formulaire, mais prenons d'abord le temps de l'observer sur des valeurs connues.''',
      example: r'''<?php
$mission = ['titre' => 'Explorer le jardin', 'places' => 3];
echo '<p>' . $mission['titre'] . '</p>';
echo '<p>Places : ' . $mission['places'] . '</p>';''',
      walkthrough:
          r'''$mission nomme le tableau. La clé 'titre' est associée à une chaîne et 'places' à l'entier 3. Les clés entre apostrophes sont du texte, pas des variables : $mission['titre'] lit exactement l'entrée titre. Les points assemblent les morceaux envoyés par echo. Respecte l'orthographe et les majuscules des clés. L'opérateur => construit une entrée ; il ne remplace pas =, qui affecte ici le tableau complet à $mission. Nous lirons uniquement des clés présentes dans cette première expérience.''',
      task:
          'Ajoute la clé lieu avec la valeur Jardin et affiche-la dans un troisième paragraphe.',
      question: r"Que fournit $mission['places'] dans cet exemple ?",
      answers: [
        'Le mot places sans lire le tableau.',
        'Le nombre 3 associé à cette clé.',
        'Le titre complet de la mission.',
      ],
      correct: 1,
      feedback:
          'Les crochets lisent une entrée du tableau par sa clé. places est ici la clé de la valeur numérique 3 ; titre possède une autre valeur.',
      documentTopics: [
        'php-manual-185676f49e097b60e56e',
        'php-mysql-2020/associatifs',
        'php-mysql-2020-p0150',
      ],
    ),
    FoundationTopic(
      id: 'cle-optionnelle',
      title: 'Prévoir une clé absente sans la confondre avec du texte vide',
      language: 'PHP',
      explanation:
          r'''Une collection ne possède pas toujours toutes les clés souhaitées. Lire directement une clé inexistante peut produire un avertissement. L'opérateur ?? fournit une valeur de secours si la clé manque ou si sa valeur est null, une valeur spéciale qui représente ici une absence. Il ne remplace pas une chaîne vide : '' est bien une valeur textuelle présente. Remplace index.php par l'exemple. Nous utilisons un tableau local vide pour prévoir le cas d'un visiteur qui n'enverra aucun surnom. Cette étape ne contrôle pas encore le type ou la longueur : elle résout seulement la lecture d'une entrée optionnelle.''',
      example: r'''<?php
$donnees = [];
$pseudo = $donnees['pseudo'] ?? 'Explorateur';
echo '<p>Bienvenue, ' . $pseudo . ' !</p>';''',
      walkthrough:
          r'''[] crée un tableau sans entrée. Comme pseudo n'y figure pas, ?? choisit la chaîne Explorateur. Essaie ensuite $donnees = ['pseudo' => 'Mina']; : l'entrée présente est conservée. Avec ['pseudo' => ''], l'accueil n'a aucun surnom visible, car ?? ne teste pas si le texte est vide. Avec ['pseudo' => null], le secours revient. Ces différences sont utiles pour préparer une vraie vérification plutôt que supposer qu'une valeur par défaut traite tous les cas.''',
      task:
          'Compare successivement le tableau vide, le surnom Mina et une chaîne vide ; prédis le surnom retenu pour chacun.',
      question:
          r"Que choisit $donnees['pseudo'] ?? 'Explorateur' si pseudo contient déjà '' ?",
      answers: [
        'La chaîne vide présente dans le tableau.',
        'Explorateur dans tous les cas.',
        'Une nouvelle clé choisie automatiquement.',
      ],
      correct: 0,
      feedback:
          '?? traite une clé absente ou null. Une chaîne vide est une valeur présente ; il faudra un test distinct pour la refuser si la règle du formulaire l’exige.',
      documentTopics: [
        'php-mysql-2020/ternaire',
        'php-mysql-2020-p0083',
        'php-manual-ddb7919ee6e796ca0222',
      ],
    ),
    FoundationTopic(
      id: 'verifier-texte',
      title: 'Vérifier qu’une valeur est du texte avant de l’utiliser',
      language: 'PHP',
      explanation:
          r'''Une valeur présente dans un tableau peut être une chaîne, un nombre ou même un autre tableau. Une fonction qui attend une chaîne ne doit pas recevoir ces autres formes par surprise. is_string est une fonction fournie par PHP : elle renvoie true si la valeur reçue est une chaîne et false sinon. Le signe ! inverse ce booléen. Nous allons remplacer une valeur non textuelle par un surnom de secours, avant tout affichage. Essaie le programme dans index.php : le tableau local représente une donnée de forme inattendue. Cette précaution sera réutilisée avant de lire une vraie entrée du navigateur, dont le serveur ne doit pas supposer le type.''',
      example: r'''<?php
$pseudo = ['nom' => 'Mina'];
if (!is_string($pseudo)) {
    $pseudo = 'Explorateur';
}
echo '<p>Bienvenue, ' . $pseudo . ' !</p>';''',
      walkthrough:
          r'''$pseudo contient un tableau. is_string($pseudo) vaut donc false et ! le transforme en true : le bloc if remplace la valeur par Explorateur. Si tu utilises $pseudo = 'Mina';, le test inversé est faux et le bloc est ignoré. Une chaîne vide reste une chaîne et passe donc ce contrôle de type. Une vérification de type ne garantit ni un texte non vide ni un affichage HTML sûr ; nous traiterons ces règles séparément. Le programme n'affiche la valeur qu'après avoir garanti qu'il s'agit d'une chaîne.''',
      task:
          'Essaie un tableau, le nombre 7 et la chaîne Mina ; explique pour quels cas le secours est choisi.',
      question: r'Que vaut !is_string($pseudo) lorsque $pseudo contient 7 ?',
      answers: [
        'false, car tous les nombres sont des chaînes.',
        'Le nombre 7 lui-même.',
        'true : 7 n’est pas une chaîne et ! inverse false.',
      ],
      correct: 2,
      feedback:
          'is_string(7) renvoie false, car 7 est un entier. !false vaut true : la condition déclenche donc le remplacement par le texte de secours.',
      documentTopics: [
        'php-manual-610c0249db93a3ec39a2',
        'php-mysql-2020/types',
        'php-mysql-2020/logique',
      ],
    ),
    FoundationTopic(
      id: 'echappement-html',
      title: 'Afficher des chevrons comme du texte dans une page',
      language: 'PHP',
      explanation:
          r'''Le navigateur interprète les balises du HTML reçu. Un surnom contenant <Mina> ne doit pas être interprété comme une balise : ces caractères appartiennent à la valeur à montrer. La fonction htmlspecialchars encode les caractères qui ont un sens spécial en HTML. L'encodage de < devient par exemple &lt;, que le navigateur affiche comme un chevron textuel. Testons cette opération avec une chaîne fixe avant de recevoir une saisie. Remplace index.php par l'exemple et ouvre sa réponse avec le serveur local. Cette préparation concerne ici du texte inséré entre deux balises HTML ; un autre contexte, comme une adresse ou du JavaScript, demanderait d'autres règles.''',
      example: r'''<?php
$pseudo = 'Capitaine <Mina>';
$texte = htmlspecialchars($pseudo, ENT_QUOTES, 'UTF-8');
echo '<h1>Bienvenue, ' . $texte . ' !</h1>';''',
      walkthrough:
          r'''Le premier argument est la chaîne à encoder. ENT_QUOTES est une constante fournie par PHP, écrite sans apostrophes : cette option inclut les guillemets dans l'encodage. Le troisième argument précise UTF-8, l'encodage du texte. $texte reçoit la version préparée ; $pseudo conserve la chaîne initiale. Le navigateur affiche les chevrons autour de Mina au lieu d'en faire du balisage. Compare la page avec son code source reçu pour retrouver &lt; et &gt;. Encoder pour l'affichage ne vérifie pas si un surnom convient au club et ne l'enregistre pas.''',
      task:
          'Essaie Capitaine <Mina> puis Mina & Léo et vérifie le texte visible ainsi que les caractères encodés du code source.',
      question:
          r'Pourquoi envoyer $texte entre les balises plutôt que $pseudo ?',
      answers: [
        'Pour afficher la valeur comme du texte dans ce contexte HTML.',
        'Pour enregistrer automatiquement le nom dans un fichier.',
        'Pour prouver que le surnom respecte toutes les règles du club.',
      ],
      correct: 0,
      feedback:
          'htmlspecialchars prépare les caractères spéciaux pour ce contexte HTML. La validation du contenu et son enregistrement sont deux opérations différentes.',
      documentTopics: [
        'php-manual-49b14dca1bf9ea40664b',
        'php-mysql-2020/securiser-formulaire',
      ],
    ),
    FoundationTopic(
      id: 'tableaux-boucles',
      title: 'Produire une liste HTML avec foreach',
      language: 'PHP',
      explanation:
          r'''Le club possède plusieurs missions. Un tableau numéroté les range dans un ordre : les valeurs sont séparées par des virgules entre crochets, sans clé textuelle à écrire. foreach parcourt ce tableau et répète un bloc pour chaque valeur. Nous allons produire une entrée HTML par mission au lieu de recopier les echo. Crée missions.php dans club-php avec l'exemple, conserve le serveur actif puis ouvre http://127.0.0.1:8000/missions.php. Les valeurs restent écrites dans le fichier : cette étape apprend à parcourir une collection, sans ajouter de stockage. L'encodage HTML déjà étudié reste nécessaire pour chaque titre inséré dans la page.''',
      example: r'''<?php
$missions = ['Explorer le jardin', 'Observer <les lucioles>'];
echo '<h1>Les missions du club</h1><ul>';
foreach ($missions as $titre) {
    echo '<li>' . htmlspecialchars($titre, ENT_QUOTES, 'UTF-8') . '</li>';
}
echo '</ul><p>Fin des missions.</p>';''',
      walkthrough:
          r'''Dans foreach ($missions as $titre), as donne successivement chaque valeur au nom $titre. Les accolades délimitent le bloc répété. ul ouvre une liste non ordonnée et li représente une entrée ; le premier echo ouvre ul une seule fois et le dernier le ferme après la boucle. Deux valeurs produisent deux li ; les chevrons de la seconde restent du texte visible grâce à htmlspecialchars. Avec $missions = []; la boucle ne fait aucun tour, la liste ne contient aucune entrée et « Fin des missions. » reste affiché. Il n'y a aucun accès à un indice absent. Enregistre puis utilise php -l missions.php avant d'actualiser la page.''',
      task:
          'Ajoute une troisième mission, vérifie les trois entrées, puis essaie [] et explique pourquoi le paragraphe final reste visible.',
      question:
          'Avec un tableau vide, combien de fois le echo placé entre les accolades de foreach s’exécute-t-il ?',
      answers: [
        'Une fois avec le dernier titre reçu.',
        'Aucune fois ; le programme continue après la boucle.',
        'Une fois pour chaque lettre de missions.',
      ],
      correct: 1,
      feedback:
          'foreach parcourt les valeurs présentes. Un tableau vide n’en contient aucune ; seul le bloc répété est ignoré, et le echo placé après la boucle s’exécute.',
      documentTopics: [
        'php-manual-a85f6c5a0b3ad498107a',
        'php-manual-49b14dca1bf9ea40664b',
        'php-mysql-2020/tableaux',
        'php-mysql-2020-p0148',
      ],
    ),
    FoundationTopic(
      id: 'formulaire-html',
      title: 'Construire le formulaire avant de lire sa saisie',
      language: 'HTML',
      explanation:
          r'''Un formulaire HTML permet au visiteur d'écrire une valeur puis de l'envoyer au serveur. Crée formulaire.html dans club-php avec le document complet de l'exemple. label est l'étiquette, input la zone de saisie et button le déclencheur. L'attribut name choisit la clé sous laquelle la valeur voyagera ; id sert à relier le champ à son étiquette. action indique le fichier destinataire et method la façon d'envoyer. Nous utiliserons GET pour un surnom de démonstration. Ouvre http://127.0.0.1:8000/formulaire.html avec le serveur actif. Prépare d'abord l'interface ; l'étape suivante créera bonjour.php pour recevoir réellement son envoi.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Rejoindre le club</title></head>
<body>
  <h1>Ton accueil au club</h1>
  <form action="bonjour.php" method="get">
    <label for="pseudo">Ton surnom</label>
    <input id="pseudo" name="pseudo" type="text" required>
    <button type="submit">Ouvrir mon accueil</button>
  </form>
</body>
</html>''',
      walkthrough:
          r'''form regroupe les champs et envoie vers bonjour.php, un fichier voisin que nous allons créer. method="get" placera les valeurs dans l'adresse de la demande. for="pseudo" reprend l'id du input ; cliquer sur le label sélectionne ainsi ce champ. name="pseudo" fournit le nom à lire en PHP. required demande une valeur dans le navigateur. input n'a pas de balise fermante. Le bouton de type submit lance l'envoi lorsque tu l'actives.''',
      task:
          'Prépare l’écran d’accueil du club et vérifie que l’étiquette sélectionne bien le champ de surnom.',
      question:
          'Quel attribut détermine le nom de la donnée envoyée au serveur ?',
      answers: ['id', 'for', 'name'],
      correct: 2,
      feedback:
          'name donne la clé de la valeur envoyée. id et for relient le champ à son étiquette dans la page.',
      documentTopics: [
        'php-manual-bbaf9bd6d2dac7ca00f0',
        'php-mysql-2020/formulaire-html',
        'php-mysql-2020-p0661',
      ],
    ),
    FoundationTopic(
      id: 'requete-get',
      title: 'Suivre une requête GET jusqu’à sa réponse',
      language: 'PHP',
      explanation:
          r'''Une requête est le message envoyé par le navigateur au serveur. En soumettant notre formulaire, il demande par exemple bonjour.php?pseudo=Mina. La partie après ? contient des paramètres : pseudo est le nom et Mina la valeur. PHP prépare $_GET, un tableau associatif disponible automatiquement pour lire ces paramètres. Son nom spécial commence par $_ et sa lecture par clé fonctionne comme celle des tableaux locaux étudiés. Crée bonjour.php avec l'exemple puis ouvre http://127.0.0.1:8000/formulaire.html. Nous assemblons les protections déjà apprises : valeur de secours si la clé manque, contrôle du type, puis encodage pour l'affichage HTML. La nouvelle notion est le trajet des données depuis le navigateur.''',
      example: r'''<?php
$pseudo = $_GET['pseudo'] ?? 'Explorateur';
if (!is_string($pseudo)) {
    $pseudo = 'Explorateur';
}
$texte = htmlspecialchars($pseudo, ENT_QUOTES, 'UTF-8');
echo '<h1>Bienvenue, ' . $texte . ' !</h1>';''',
      walkthrough:
          r'''Le name="pseudo" du formulaire choisit la clé lue dans $_GET. Les lignes suivantes reprennent le contrôle de type et htmlspecialchars étudiés séparément. Teste d'abord le formulaire avec Mina, puis ouvre directement /bonjour.php sans paramètre : le secours apparaît. Enfin, /bonjour.php?pseudo[]=Mina demande une valeur sous forme de tableau ; le contrôle de type la remplace aussi par Explorateur. Cette écriture [] est une notation de paramètres reçus par PHP, pas du code à coller dans bonjour.php. Le programme répond sans enregistrer le surnom.''',
      task:
          'Envoie « Capitaine <Mina> » et vérifie que les chevrons restent du texte visible dans l’accueil.',
      question:
          'Que fait cet accueil si tu ouvres bonjour.php sans paramètre pseudo ?',
      answers: [
        'Il crée une inscription permanente avec un nom vide.',
        'Il accueille Explorateur grâce à la valeur de secours.',
        'Il lit automatiquement le dernier surnom saisi par un autre visiteur.',
      ],
      correct: 1,
      feedback:
          r'La clé pseudo manque dans $_GET, donc ?? fournit Explorateur. Ce texte passe le contrôle de type puis est préparé pour l’affichage ; aucun nom de visite précédente n’est mémorisé.',
      documentTopics: [
        'php-manual-bbaf9bd6d2dac7ca00f0',
        'php-mysql-2020/superglobales',
        'php-mysql-2020/donnees-formulaire',
        'php-mysql-2020/securiser-formulaire',
        'php-mysql-2020-p0666',
      ],
    ),
    FoundationTopic(
      id: 'texte-non-vide',
      title: 'Distinguer du texte présent et une proposition non vide',
      language: 'PHP',
      explanation:
          r'''Une valeur peut être une chaîne tout en ne contenant aucun mot. Pour une proposition de mission, nous refuserons le texte vide et les espaces seuls. trim renvoie une chaîne dont les espaces usuels des extrémités ont été retirés ; il ne modifie pas la variable à lui seul. Le test === compare strictement une valeur et son type ; $mission === '' demande ici si le texte est vide. Après un contrôle de type, cette opération peut recevoir une chaîne. Dans cet exemple, nous écrivons directement une chaîne connue : remplace index.php par le programme puis consulte http://127.0.0.1:8000/index.php avec le serveur actif. Compare ensuite une proposition entourée d'espaces et des espaces seuls. La validation du contenu et l'encodage pour l'affichage gardent leurs rôles distincts.''',
      example: r'''<?php
$mission = '   Explorer le jardin   ';
$mission = trim($mission);
if ($mission === '') {
    echo '<p>Écris une mission.</p>';
} else {
    echo '<p>Proposition : ';
    echo htmlspecialchars($mission, ENT_QUOTES, 'UTF-8');
    echo '</p>';
}''',
      walkthrough:
          r'''La chaîne initiale possède trois espaces à chaque extrémité. trim renvoie Explorer le jardin et l'affectation stocke cette version dans $mission. Le test avec '' est faux et else affiche la proposition préparée. Avec $mission = '   ';, trim renvoie une chaîne vide et if affiche le message de refus. La validation ne supprime pas des balises pour faire croire qu'une valeur est sûre : htmlspecialchars continue à traiter l'affichage. trim ne couvre pas toutes les formes d'espace Unicode ; cet exercice porte sur les espaces courants tapés dans notre formulaire.''',
      task:
          'Prédis les réponses pour une phrase, une chaîne vide et trois espaces, puis observe chaque réponse dans le navigateur.',
      question:
          'Une saisie composée de trois espaces passe par trim. Quel bloc est exécuté ?',
      answers: [
        'else, car required a déjà tout vérifié.',
        'if, car le texte obtenu est la chaîne vide.',
        'Les deux, car === effectue une affectation.',
      ],
      correct: 1,
      feedback:
          "trim retire ces espaces et renvoie ''. Le test strict avec la chaîne vide est vrai, donc if fournit le message de refus. required dans le navigateur ne remplace pas ce contrôle.",
      documentTopics: [
        'php-manual-a78a0654ebb5c7340ae2',
        'php-manual-ed210a3d34333e4d1b4d',
        'php-mysql-2020/securiser-formulaire',
      ],
    ),
    FoundationTopic(
      id: 'formulaire-post',
      title: 'Créer le fichier HTML qui envoie une proposition POST',
      language: 'HTML',
      explanation:
          r'''Pour transmettre une proposition, nous utiliserons POST : le navigateur place les données dans le corps de la requête plutôt que dans ses paramètres d'adresse. POST ne chiffre pas ce transport ; sur un site publié, HTTPS protège les échanges. Crée proposition.html dans club-php avec le document complet de l'exemple. Il contient seulement du HTML et s'ouvre par http://127.0.0.1:8000/proposition.html avec le serveur actif. Son destinataire, proposition.php, sera un second fichier créé à l'étape suivante. Garde ces deux rôles distincts : cette page présente les champs et la suivante recevra les données. Prépare l'interface avant de tester l'envoi.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Proposer une mission</title></head>
<body>
  <h1>La prochaine aventure</h1>
  <form action="proposition.php" method="post">
    <label for="mission">Ta mission</label>
    <input id="mission" name="mission" type="text" required>
    <button type="submit">Proposer</button>
  </form>
</body>
</html>''',
      walkthrough:
          r'''action="proposition.php" nomme le fichier voisin auquel envoyer. method="post" choisit POST, donc le programme lira bientôt $_POST plutôt que $_GET. name="mission" choisit la clé à lire. for et id relient l'étiquette au champ ; required demande une saisie dans le navigateur. Ce contrôle aide l'utilisateur mais une requête peut être fabriquée sans ce formulaire. Crée le récepteur à l'étape suivante avant d'essayer l'envoi complet : pour l'instant, seule l'interface de saisie est prête.''',
      task:
          'Enregistre proposition.html et vérifie le titre, le libellé et le champ avant de créer son récepteur.',
      question:
          'Quel fichier contient le programme qui recevra cette proposition ?',
      answers: [
        'proposition.php, indiqué par action.',
        'Le navigateur lui-même après fermeture de la page.',
        'proposition.html, car method installe PHP dans ce fichier.',
      ],
      correct: 0,
      feedback:
          'action désigne la destination de l’envoi. proposition.html présente l’interface ; proposition.php devra recevoir la requête POST et vérifier la valeur.',
      documentTopics: [
        'php-mysql-2020/formulaire-html',
        'php-mysql-2020/donnees-formulaire',
        'php-mysql-2020-p0661',
      ],
    ),
    FoundationTopic(
      id: 'post-validation',
      title: 'Recevoir une proposition et vérifier son contenu',
      language: 'PHP',
      explanation:
          r'''Crée maintenant proposition.php dans club-php et place uniquement le programme PHP de l'exemple dans ce fichier. Le formulaire reste séparément dans proposition.html. $_POST est le tableau préparé par PHP à partir du corps de la requête POST. Nous réutilisons les contrôles appris : une valeur absente donne un texte vide, une valeur non textuelle est remplacée, puis trim permet de tester si une proposition est présente. Le serveur refait ces vérifications même si le formulaire possède required. Ouvre http://127.0.0.1:8000/proposition.html et envoie ta proposition ; le navigateur affiche la réponse PHP. Rien n'est stocké encore : la page confirme seulement une valeur acceptable pour cette première règle.''',
      example: r'''<?php
$mission = $_POST['mission'] ?? '';
if (!is_string($mission)) {
    $mission = '';
}
$mission = trim($mission);
if ($mission === '') {
    echo '<p>Écris une mission avant de l’envoyer.</p>';
} else {
    echo '<p>Proposition reçue : ';
    echo htmlspecialchars($mission, ENT_QUOTES, 'UTF-8');
    echo '</p>';
}''',
      walkthrough:
          r'''Le premier if garantit une chaîne avant l'appel à trim. Le second vérifie le contenu nettoyé et choisit le refus ou la confirmation. htmlspecialchars intervient au moment de l'insertion dans HTML. Essaie une mission normale, des espaces seuls, puis l'ouverture directe de /proposition.php sans formulaire : les deux derniers cas fournissent le refus. La phrase « Explorer <le jardin> & le bois » doit garder ses chevrons et son esperluette visibles. Ce programme appartient en entier à proposition.php ; php -l proposition.php permet d'en contrôler la syntaxe. Pour revenir au formulaire et envoyer une autre valeur, ouvre à nouveau proposition.html.''',
      task:
          'Propose une mission amusante, puis envoie seulement des espaces pour déclencher le message de contrôle.',
      question: 'Pourquoi contrôler la saisie sur le serveur malgré required ?',
      answers: [
        'Parce qu’une requête peut arriver sans passer par ce formulaire.',
        r'Parce que required remplit automatiquement $_GET.',
        'Parce que POST interdit les champs vides tout seul.',
      ],
      correct: 0,
      feedback:
          'required aide dans le navigateur, mais le serveur doit vérifier chaque entrée reçue. POST ne garantit ni le type ni la qualité des valeurs.',
      documentTopics: [
        'php-manual-bbaf9bd6d2dac7ca00f0',
        'php-mysql-2020/donnees-formulaire',
        'php-mysql-2020/securiser-formulaire',
        'php-mysql-2020-p0674',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Relier les fichiers du club dans un petit site local',
      language: 'HTML',
      explanation:
          r'''Tes programmes fonctionnent séparément ; assemblons leur accès. Remplace index.php par le document complet ci-dessous dans club-php. Un fichier .php peut contenir du HTML sans instruction PHP : le serveur transmet alors ce contenu. Un lien a possède une destination href ; un chemin comme missions.php désigne un fichier voisin. nav regroupe les liens de navigation et main le contenu principal. Garde missions.php, formulaire.html, bonjour.php, proposition.html et proposition.php déjà créés. Notre projet est un accueil qui conduit à une liste, à un surnom personnalisé et à une proposition contrôlée. Les fichiers sont locaux et le serveur doit rester actif pour exécuter les récepteurs PHP.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Le club des lucioles</title></head>
<body>
  <h1>Le club des lucioles</h1>
  <nav>
    <a href="missions.php">Consulter les missions</a>
    <a href="formulaire.html">Personnaliser mon accueil</a>
    <a href="proposition.html">Proposer une mission</a>
  </nav>
  <main><p>Choisis ce que tu veux préparer pour samedi.</p></main>
</body>
</html>''',
      walkthrough:
          r'''Ouvre http://127.0.0.1:8000/index.php. Un clic suit href et demande le fichier au même serveur ; le texte du lien annonce ce qu'on y fera. Ajoute dans body de chaque formulaire un lien <a href="index.php">Accueil du club</a> pour revenir au départ. Pour revenir depuis un récepteur PHP, utilise d'abord la barre d'adresse ou le retour du navigateur. Vérifie les trajets : la liste montre ses titres, GET accueille Mina, POST confirme une mission puis refuse des espaces seuls. Ouvre aussi proposition.php directement pour retrouver le refus sans donnée. Arrête et relance php -S 127.0.0.1:8000 depuis club-php : les fichiers restent, mais aucun surnom ni proposition n'a été enregistré par nos programmes.''',
      task:
          'Personnalise le club et ses missions, parcours les trois liens puis reprends le site après arrêt du serveur. Note pour chaque essai l’adresse demandée et le texte effectivement reçu.',
      question:
          'Après redémarrage du serveur, que conserve ce projet tel qu’il est écrit ?',
      answers: [
        'Les fichiers et leurs titres fixes, mais pas les propositions envoyées.',
        'Toutes les inscriptions dans une base créée par POST.',
        'Le dernier surnom de tous les visiteurs dans index.php.',
      ],
      correct: 0,
      feedback:
          'Le serveur relit les fichiers du dossier. Les exemples de réception produisent une réponse sans écrire de fichier de données ni de ligne en base : leur confirmation ne constitue pas un enregistrement.',
      documentTopics: [
        'html-css-2020/liens',
        'html-css-2020/semantique',
        'php-manual-bbaf9bd6d2dac7ca00f0',
        'php-manual-99fa2fe02e6f43673a80',
      ],
    ),
    FoundationTopic(
      id: 'validation-reutilisable',
      title: 'Séparer la règle de saisie de son affichage PHP',
      language: 'PHP',
      explanation:
          r'''Le contrôle du titre ne doit pas dépendre du navigateur pour être réutilisable et testable. Crée validation.php dans club-php avec cette définition seule. La fonction reçoit une valeur quelconque et renvoie soit un titre textuel nettoyé, soit la chaîne vide pour un refus. Une sortie anticipée avec return arrête l'appel avant trim si la valeur n'est pas une chaîne. Cette fonction n'affiche rien et n'échappe pas le titre : la présentation HTML reste la responsabilité du récepteur. Tu peux donc vérifier la même règle dans un script de terminal et l'utiliser ensuite dans un formulaire. Garde les fichiers du site existant ; cet atelier ajoute un outil à côté.''',
      example: r'''<?php
function nettoyerTitre($valeur) {
    if (!is_string($valeur)) {
        return '';
    }
    return trim($valeur);
}''',
      walkthrough:
          r'''Depuis club-php, php -l validation.php doit annoncer une syntaxe correcte ; cela ne teste pas encore les retours. Pour l'essayer par HTTP, crée essai-validation.php contenant <?php require __DIR__ . '/validation.php'; $titre = nettoyerTitre($_GET['titre'] ?? ''); echo '<p>' . htmlspecialchars($titre, ENT_QUOTES, 'UTF-8') . '</p>'; puis ouvre http://127.0.0.1:8000/essai-validation.php?titre=%20Mina%20 avec php -S 127.0.0.1:8000 actif. require charge les définitions d'un autre fichier ; __DIR__ est le dossier du fichier courant et le point assemble le chemin. Mina est affiché sans espaces aux extrémités. Avec ?titre[]=Mina, PHP reçoit un tableau : la fonction renvoie '' sans appeler trim. Avec ?titre=0, le titre reste le texte 0. L'échappement intervient seulement au moment d'écrire le paragraphe.''',
      task:
          'Vérifie le titre entouré d’espaces, l’absence de titre, titre[]=Mina et titre=0. Ajoute ensuite le même appel de fonction dans une copie de proposition.php, en conservant son échappement HTML.',
      question: 'Pourquoi nettoyerTitre ne contient-il pas echo ?',
      answers: [
        'Parce que return enregistre automatiquement la proposition dans un fichier.',
        'Parce que trim ne peut jamais être appelé depuis une page PHP.',
        'Pour renvoyer une donnée réutilisable, dont le code appelant choisit ensuite la présentation.',
      ],
      correct: 2,
      feedback:
          'La fonction traite une donnée et fournit son résultat. Le récepteur décide du message et échappe le texte lors de son insertion dans du HTML ; les tests peuvent comparer la chaîne sans analyser une page.',
      documentTopics: [
        'php-manual-610c0249db93a3ec39a2',
        'php-manual-a78a0654ebb5c7340ae2',
        'php-manual-a1775e544b15e8ebb2ec',
        'php-manual-196fa2725b86c47943e7',
      ],
    ),
    FoundationTopic(
      id: 'tests-validation',
      title: 'Exécuter des cas normaux, vides et mal typés en PHP',
      language: 'PHP',
      explanation:
          r'''Un test compare un résultat réel à une attente explicite. Crée tests-validation.php à côté de validation.php. Ce script charge la fonction précédente puis parcourt des cas indépendants ; chaque cas associe une entrée à sa sortie attendue. !== compare strictement, donc le nombre 0 reste différent du texte '0'. Au premier écart, le programme affiche ÉCHEC et exit(1) termine l'exécution avec un code d'échec. Il n'utilise pas assert, dont l'activation dépend de la configuration PHP. Lance php tests-validation.php dans le terminal de club-php ; aucun serveur n'est nécessaire pour exécuter ces tests de la règle.''',
      example: r'''<?php
require __DIR__ . '/validation.php';

$cas = [
    ['entree' => '  Explorer le jardin  ', 'attendu' => 'Explorer le jardin'],
    ['entree' => '   ', 'attendu' => ''],
    ['entree' => [], 'attendu' => ''],
    ['entree' => null, 'attendu' => ''],
    ['entree' => '0', 'attendu' => '0'],
    ['entree' => '<Mina>', 'attendu' => '<Mina>'],
];
foreach ($cas as $numero => $test) {
    $obtenu = nettoyerTitre($test['entree']);
    if ($obtenu !== $test['attendu']) {
        echo 'ÉCHEC du cas ' . $numero . PHP_EOL;
        exit(1);
    }
}
echo '6 cas réussis' . PHP_EOL;''',
      walkthrough:
          r'''Le tableau extérieur contient six tableaux associatifs. foreach fournit leur numéro à partir de zéro avec $numero => $test ; ce => est ici dans le parcours, pas dans une affectation. null représente une absence de valeur. PHP_EOL ajoute le retour à la ligne adapté au système. La sortie attendue est exactement « 6 cas réussis », suivie d'un retour à la ligne, et le processus se termine normalement. Change seulement l'attente du premier cas en 'Autre mission', relance : ÉCHEC du cas 0 doit apparaître. Dans PowerShell, $LASTEXITCODE affiche alors 1 ; après restauration du test il doit afficher 0. Si tu ajoutes un septième cas, actualise aussi le texte de bilan. Le cas <Mina> rappelle que nettoyer le titre ne l'échappe pas ; les essais HTTP restent nécessaires pour l'affichage.''',
      task:
          'Exécute les six cas, provoque puis corrige l’attente fausse et ajoute une entrée numérique 0, qui doit être refusée. Compare-la au texte 0 accepté et conserve les sorties observées.',
      question: 'Le script affiche « 6 cas réussis ». Qu’as-tu vérifié ?',
      answers: [
        'Les retours de nettoyerTitre pour ces six entrées, sans tester tout le site ni son stockage.',
        'La protection de chaque formulaire contre toutes les attaques possibles.',
        'L’enregistrement effectif de six missions dans une base.',
      ],
      correct: 0,
      feedback:
          'Les tests exécutent la fonction importée et comparent ses résultats. Ils couvrent ses cas choisis ; la réponse HTML, le routage et une éventuelle persistance demandent leurs propres essais.',
      documentTopics: [
        'php-manual-a1775e544b15e8ebb2ec',
        'php-manual-d45d9509d0e60e8f20c4',
        'php-manual-196fa2725b86c47943e7',
      ],
    ),
  ],
  'react': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à React',
      language: 'HTML',
      explanation:
          r'''React aide à construire une interface avec des morceaux réutilisables appelés composants. Une fiche de joueur, un bouton et une liste peuvent chacun former un composant. Le navigateur affiche finalement du HTML ; JavaScript décrit les données et les réactions aux actions. Tu vas fabriquer un petit compteur d'étoiles. Ce cours reprend le HTML et le JavaScript nécessaires avant les composants : tu peux commencer sans avoir suivi un autre parcours. Pour apprendre, reproduis chaque résultat, explique ce qui change puis tente le défi. Nous garderons d'abord des éléments fixes avant d'ajouter une mémoire à l'interface et de réagir aux clics.''',
      example: r'''<h1>Mon carnet d’étoiles</h1>
<button>Ajouter une étoile</button>''',
      walkthrough:
          r'''Cet aperçu montre le résultat HTML que nous voulons comprendre. h1 délimite un titre principal et button un vrai bouton, activable au clavier. La fermeture commence par /. Le texte du bouton annonce une action, mais aucune instruction ne lui répond encore. React servira ensuite à relier ce bouton à des données et à actualiser ce qu'on voit. À l'étape suivante, tu ouvriras un atelier où modifier le fichier de l'interface.''',
      task:
          'Donne un nom à ton carnet et choisis ce qu’il comptera : étoiles, potions ou trésors.',
      question: 'Dans React, qu’est-ce qu’un composant ?',
      answers: [
        'Un morceau d’interface avec son apparence et éventuellement son comportement.',
        'Un nouveau navigateur à installer.',
        'Un mot de passe de serveur.',
      ],
      correct: 0,
      feedback:
          'Un composant représente une partie de l’interface. On peut l’assembler avec d’autres composants pour former une page.',
      documentTopics: ['react-learn-3ebfa4f76a5898416673'],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Ouvrir un atelier React et voir ses modifications',
      language: 'React',
      explanation:
          r'''Pour commencer sans installation, ouvre https://vite.new/react dans un navigateur connecté à Internet. Cet atelier crée un projet React avec JavaScript et affiche des fichiers à gauche, un éditeur au centre et un aperçu. Attends la fin du démarrage, ouvre src/App.jsx, puis remplace son contenu par l'exemple. Enregistre si nécessaire et regarde l'aperçu se mettre à jour. src est un dossier de sources ; .jsx désigne un fichier JavaScript qui peut décrire une interface. Le projet fournit déjà le démarrage de React dans src/main.jsx. Tu ne dois modifier que App.jsx pour nos premiers essais ; les prochaines étapes expliqueront ses lignes.''',
      example: r'''export default function App() {
  return <h1>Mon atelier fonctionne !</h1>;
}''',
      walkthrough:
          r'''L'atelier contient déjà les outils qui transforment le fichier en une interface compréhensible par le navigateur. Dans App.jsx, App nomme ici le composant principal ; return indique ce qu'il affiche et export default permet au démarrage du projet de l'utiliser. Tu peux d'abord traiter ces lignes comme un cadre. Modifie seulement la phrase entre h1 et /h1. Si un panneau d'erreur apparaît, vérifie les fermetures et reviens à cet exemple avant de poursuivre.''',
      task:
          'Affiche « Atelier de [ton prénom] », puis ajoute un point d’exclamation et retrouve immédiatement le changement.',
      question:
          'Quel fichier modifies-tu dans cet atelier pour changer le premier titre ?',
      answers: [
        'Le programme du navigateur.',
        'src/App.jsx',
        'Un fichier image quelconque.',
      ],
      correct: 1,
      feedback:
          'Le projet démarre déjà React et utilise le composant exporté par src/App.jsx. C’est donc le bon fichier pour modifier ce premier écran.',
      documentTopics: [
        'Installation',
        'Créer et imbriquer des composants',
        'Écrire du balisage avec JSX',
      ],
    ),
    FoundationTopic(
      id: 'environnement-local',
      title: 'Conserver le projet React sur son ordinateur',
      language: 'Bash',
      explanation:
          r'''L'atelier en ligne n'est pas le seul endroit où utiliser React. Pour garder tes fichiers sur ton ordinateur, installe Node.js 24 LTS depuis nodejs.org et un éditeur comme VS Code. Node exécute les outils ; npm installe les dépendances et lance les commandes définies dans package.json. Ouvre Terminal > Nouveau terminal dans un dossier où ranger tes projets, puis exécute les lignes une par une. Vite prépare le projet JavaScript avec React et transforme JSX pour le navigateur. Une connexion est nécessaire pour la création et l'installation. Ce serveur externe à l'application de cours exécute réellement ton projet ; copier son programme dans un carnet ne le démarre pas.''',
      example: r'''node --version
npm create vite@latest carnet-react -- --template react
cd carnet-react
npm install
npm run dev -- --host 127.0.0.1''',
      walkthrough:
          r'''Saisis une ligne puis Entrée sans recopier l'invite déjà affichée. node --version vérifie Node ; la commande create choisit le modèle react, avec JavaScript. Accepte l'installation de l'outil si npm la demande ; si Vite propose de démarrer immédiatement, refuse pour effectuer toi-même les lignes suivantes. cd entre dans carnet-react. package.json décrit les dépendances ; npm install les place dans node_modules et package-lock.json garde les versions résolues. dev reste actif jusqu'à Ctrl+C : ouvre l'adresse annoncée, souvent http://127.0.0.1:5173, ou son autre port. Remplace src/App.jsx par l'exemple de l'étape précédente et garde src/main.jsx généré. Pour reprendre, rouvre carnet-react puis relance seulement la dernière commande. Un double-clic sur index.html ne remplace pas ce serveur.''',
      task:
          'Affiche ton titre local, arrête le serveur puis rouvre le même dossier et relance-le : la phrase enregistrée doit réapparaître.',
      question:
          'Tu reprends demain ce projet déjà créé et installé. Quelle action retrouve ton écran ?',
      answers: [
        'Recréer carnet-react dans le même dossier à chaque ouverture.',
        'Ouvrir src/App.jsx comme une adresse HTTP.',
        'Relancer npm run dev depuis carnet-react et ouvrir l’adresse annoncée.',
      ],
      correct: 2,
      feedback:
          'Les fichiers enregistrés restent dans carnet-react. Le serveur dev les prépare pour le navigateur ; la création et l’installation ne se répètent pas à chaque séance.',
      documentTopics: [
        'react-learn-0867dfa2f9bd53a014ca',
        'react-learn-6a0020cf867f24fd649b-1',
        'https://vite.dev/guide/#scaffolding-your-first-vite-project',
      ],
    ),
    FoundationTopic(
      id: 'html',
      title: 'Reconnaître le HTML qui forme l’écran',
      language: 'HTML',
      explanation:
          r'''Avant de programmer l'interface, lis ses éléments HTML. Une balise ouvrante annonce un rôle et une balise fermante le termine. h1 est le titre principal, p un paragraphe, button un bouton et section un regroupement thématique. Un attribut est une information ajoutée à une balise, comme type="button". Les éléments s'imbriquent : ferme le bouton avant de fermer sa section. Le navigateur construit une représentation de cette structure, appelée DOM, pour afficher les éléments et recevoir les actions. React s'appuiera sur cette structure. L'exemple est du HTML simple ; dans l'atelier, nous l'intégrerons bientôt à la valeur renvoyée par App.''',
      example: r'''<section>
  <h1>Le carnet d’étoiles</h1>
  <p>Une étoile pour chaque découverte.</p>
  <button type="button">Ajouter une étoile</button>
</section>''',
      walkthrough:
          r'''section contient les trois autres éléments. Le titre et le paragraphe ont des rôles différents, même si tous deux affichent du texte. Le type button indique un bouton ordinaire, qui ne soumet pas un formulaire. Les guillemets entourent la valeur de l'attribut. Les lignes indentées montrent que ces éléments appartiennent à section. Rien ne compte encore : le HTML exprime ce qui est présent à l'écran, tandis que les instructions de comportement arriveront avec JavaScript.''',
      task:
          'Dessine sur papier l’arbre section → titre, paragraphe et bouton, puis invente un deuxième paragraphe.',
      question: 'Quel élément représente une action activable au clavier ?',
      answers: ['button', 'p', 'section uniquement'],
      correct: 0,
      feedback:
          'button est un contrôle prévu pour une action. Un paragraphe seul ne fournit pas le comportement et l’accessibilité d’un bouton.',
      documentTopics: [
        'Syntaxe de base du HTML',
        'Titres et paragraphes',
        'Écrire du balisage avec JSX',
      ],
    ),
    FoundationTopic(
      id: 'javascript-valeurs',
      title: 'Distinguer valeurs, variables et objets JavaScript',
      language: 'JavaScript',
      explanation:
          r'''JavaScript manipule des valeurs : du texte entre apostrophes, des nombres sans guillemets et des booléens true ou false. const donne un nom à une valeur qui ne sera pas réaffectée ; let permet une réaffectation. Le signe = place la valeur de droite dans le nom de gauche. Un objet rassemble des informations nommées, comme le nom et le score d'une exploratrice. Nous préparons ainsi les données que React affichera plus tard. Tu peux essayer ce JavaScript dans la console de développement du navigateur, généralement accessible avec F12 puis Console. Ici, rien ne modifie encore le contenu visible de la page.''',
      example: r'''const joueuse = { nom: 'Mina', etoiles: 2 };
let bonus = 1;
bonus = bonus + 1;
console.log(joueuse.nom);
console.log(joueuse.etoiles + bonus);''',
      walkthrough:
          r'''Les accolades de l'objet contiennent deux propriétés séparées par une virgule. Chaque propriété associe un nom à une valeur avec :. Le point de joueuse.nom lit une propriété ; console.log affiche une valeur dans la console. bonus commence à 1 puis reçoit 2, car + additionne ici deux nombres. Le dernier affichage vaut donc 4. Les apostrophes autour de Mina indiquent du texte et le point-virgule termine une instruction. Pour refaire tout l'essai avec d'autres valeurs, recharge la page puis relance le bloc entier : effacer les messages de la console ne supprime pas ses variables, et redéclarer const ou let peut provoquer une erreur.''',
      task:
          'Crée ton personnage avec trois étoiles et un bonus de deux, puis prédis la somme affichée.',
      question: 'Que lit joueuse.nom ?',
      answers: [
        'Le nom du fichier JavaScript.',
        'Toutes les propriétés à la fois.',
        'La propriété nom de l’objet joueuse.',
      ],
      correct: 2,
      feedback:
          'Le point permet d’accéder à une propriété. joueuse.nom vaut ici la chaîne Mina ; joueuse.etoiles vaut le nombre 2.',
      documentTopics: [
        'Afficher des données',
        'PDF JavaScript : variables et types de données',
      ],
    ),
    FoundationTopic(
      id: 'fonctions',
      title: 'Appeler une fonction et récupérer son résultat',
      language: 'JavaScript',
      explanation:
          r'''Une fonction donne un nom à des instructions qu'on souhaite réutiliser. Elle peut recevoir des paramètres, effectuer un travail et renvoyer un résultat avec return. Définir la fonction n'exécute pas ce travail : l'appel ajoute des parenthèses après son nom et fournit des valeurs. Nous allons construire une phrase d'accueil à partir d'un prénom. Ce mécanisme prépare directement les composants React, qui sont eux aussi des fonctions. Il prépare également les réactions à un clic, car une fonction peut être transmise à un autre outil pour être appelée plus tard. Observe bien la différence entre nommer une fonction et l'appeler.''',
      example: r'''function accueil(nom) {
  return 'Bienvenue, ' + nom + ' !';
}
const phrase = accueil('Mina');
console.log(phrase);''',
      walkthrough:
          r'''function déclare accueil et nom est son paramètre. Les accolades regroupent le corps de la fonction. L'appel accueil('Mina') donne Mina à nom ; return renvoie la phrase construite. Avec du texte, + assemble les morceaux au lieu d'additionner des nombres. phrase reçoit le résultat, puis console.log l'affiche. accueil sans parenthèses désigne la fonction elle-même. Tu peux faire deux appels avec des prénoms différents sans recopier les instructions de la fonction.''',
      task:
          'Accueille deux explorateurs avec deux appels, puis ajoute le nom de ton club à la phrase renvoyée.',
      question:
          'Quelle écriture exécute la fonction accueil avec le prénom Mina ?',
      answers: ["accueil('Mina')", 'accueil uniquement', 'function uniquement'],
      correct: 0,
      feedback:
          'Les parenthèses déclenchent l’appel et contiennent les arguments. Le nom seul permet de désigner ou transmettre la fonction sans l’exécuter immédiatement.',
      documentTopics: [
        'Créer et imbriquer des composants',
        'Réagir à des événements',
        'PDF JavaScript : fonctions',
      ],
    ),
    FoundationTopic(
      id: 'composant-jsx',
      title: 'Écrire son premier composant avec JSX',
      language: 'React',
      explanation:
          r'''Un composant React est une fonction dont le nom commence par une majuscule et qui renvoie une description de l'interface. Cette description utilise ici JSX, une syntaxe proche du HTML à l'intérieur de JavaScript. Les accolades dans le texte JSX permettent d'insérer le résultat d'une expression JavaScript. Une valeur peut ainsi apparaître dans un paragraphe sans la recopier. JSX demande un parent commun pour les éléments renvoyés et la fermeture de toutes les balises. Remplace App.jsx par l'exemple. Tu retrouves les valeurs et les fonctions déjà étudiées ; leur résultat devient maintenant visible dans l'aperçu, au lieu de rester dans la console.''',
      example: r'''export default function App() {
  const etoiles = 3;
  return (
    <section>
      <h1>Le carnet d’étoiles</h1>
      <p>Étoiles trouvées : {etoiles}</p>
    </section>
  );
}''',
      walkthrough:
          r'''export default rend App disponible comme composant principal du fichier. La constante etoiles appartient à cet appel de fonction. return renvoie le bloc JSX, entouré de parenthèses pour l'écrire sur plusieurs lignes. section est son parent commun. Dans {etoiles}, les accolades demandent à JavaScript la valeur à afficher : tu vois 3. Sans accolades, le mot etoiles serait un texte littéral. Modifier la constante puis enregistrer fait recalculer l'interface par l'atelier.''',
      task:
          'Affiche le nom de ton personnage et son nombre d’étoiles à partir de deux constantes.',
      question:
          'Comment insérer la valeur JavaScript etoiles dans le paragraphe JSX ?',
      answers: [
        'Avec "etoiles" comme texte fixe.',
        'Avec {etoiles}.',
        'Avec une balise </etoiles>.',
      ],
      correct: 1,
      feedback:
          'Les accolades ouvrent une expression JavaScript dans JSX. React affiche ici la valeur de etoiles à l’endroit indiqué.',
      documentTopics: [
        'Créer et imbriquer des composants',
        'Écrire du balisage avec JSX',
        'Afficher des données',
      ],
    ),
    FoundationTopic(
      id: 'props',
      title: 'Créer plusieurs fiches avec des paramètres',
      language: 'React',
      explanation:
          r'''Un composant devient réutilisable lorsqu'il reçoit des informations de son parent. Ces informations s'appellent des props. Elles ressemblent aux paramètres d'une fonction, mais on les fournit dans le JSX à la manière d'attributs. Notre composant Fiche recevra un nom et un score : deux utilisations pourront afficher deux personnages différents. Le parent décide des valeurs et l'enfant les lit pour construire son affichage. Une prop reste une donnée reçue ; le composant enfant ne la modifie pas directement. Cette circulation rend l'écran plus facile à comprendre : cherche d'où vient la valeur pour savoir où la changer.''',
      example: r'''function Fiche(props) {
  return <p>{props.nom} : {props.etoiles} étoiles</p>;
}

export default function App() {
  return (
    <section>
      <Fiche nom="Mina" etoiles={3} />
      <Fiche nom="Léo" etoiles={5} />
    </section>
  );
}''',
      walkthrough:
          r'''Fiche commence par une majuscule : React le reconnaît comme un composant personnalisé. props est l'objet reçu par la fonction ; props.nom et props.etoiles lisent ses propriétés. nom="Mina" fournit du texte et etoiles={3} fournit un nombre JavaScript. La forme <Fiche ... /> ferme ce composant sans contenu intérieur. Les deux appels produisent deux paragraphes distincts. App reste l'export principal ; Fiche peut être déclarée dans le même fichier pour cette première expérience.''',
      task:
          'Ajoute un troisième membre à l’équipe en réutilisant Fiche, sans recopier son paragraphe.',
      question: 'Où changer le score initial de Léo dans cet exemple ?',
      answers: [
        'Dans la déclaration du mot function.',
        'Dans le navigateur uniquement.',
        'Dans la prop etoiles de sa Fiche.',
      ],
      correct: 2,
      feedback:
          'App fournit les données à chaque Fiche. Modifier etoiles={5} sur la fiche de Léo change sa valeur sans affecter celle de Mina.',
      documentTopics: ['react-learn-f984414d27502f0b8b58'],
    ),
    FoundationTopic(
      id: 'evenements',
      title: 'Répondre à un clic au bon moment',
      language: 'React',
      explanation:
          r'''Un événement signale une action, comme un clic ou l'activation d'un bouton au clavier. On peut fournir à React une fonction à appeler lorsque cet événement arrive : c'est un gestionnaire. Notre bouton annoncera une découverte dans une petite fenêtre du navigateur. La fonction est écrite pendant la préparation de l'interface, mais elle doit attendre l'action du joueur pour s'exécuter. Cette attente explique une écriture importante : on transmet le nom de la fonction, sans parenthèses d'appel. Commence avec une réaction simple et visible avant de modifier des données. Tu pourras ainsi vérifier séparément que le bouton répond bien.''',
      example: r'''export default function App() {
  function annoncer() {
    alert('Une étoile découverte !');
  }
  return <button onClick={annoncer}>Explorer</button>;
}''',
      walkthrough:
          r'''annoncer est une fonction locale au composant. alert est une fonction du navigateur qui affiche un message. onClick est le nom de l'événement React et sa majuscule C compte. Les accolades transmettent la valeur annoncer, c'est-à-dire la fonction elle-même. Écrire annoncer() à cet endroit l'exécuterait pendant la construction de l'écran. Remplace App.jsx par cet exemple puis active le bouton : le message ne doit apparaître qu'à ce moment-là.''',
      task:
          'Crée un bouton « Fouiller la grotte » qui annonce ta découverte après l’activation.',
      question: 'Quelle écriture laisse React appeler annoncer lors du clic ?',
      answers: [
        'onClick={annoncer()}',
        'onClick={annoncer}',
        'onClick="annoncer"',
      ],
      correct: 1,
      feedback:
          'onClick attend une fonction. annoncer la transmet ; annoncer() l’appellerait immédiatement pendant le rendu.',
      documentTopics: ['react-learn-0b904ead018dd06d3eaa'],
    ),
    FoundationTopic(
      id: 'etat',
      title: 'Donner une mémoire au compteur avec useState',
      language: 'React',
      explanation:
          r'''Pour compter les découvertes, l'interface doit mémoriser un nombre entre deux affichages. Une variable ordinaire recréée dans la fonction ne fournit pas cette mémoire à React. useState crée un état : une valeur conservée et une fonction pour demander sa modification. Quand cet état change, React appelle de nouveau le composant et met l'affichage à jour. import récupère useState depuis la bibliothèque react, un ensemble de fonctions déjà installé dans l'atelier. Nous ajoutons donc un état au composant principal, puis le bouton demande une nouvelle valeur. Le compteur recommence à zéro si tu recharges entièrement la page, car aucun stockage permanent n'est prévu ici.''',
      example: r'''import { useState } from 'react';

export default function App() {
  const [etoiles, setEtoiles] = useState(0);
  function ajouter() {
    setEtoiles(etoiles + 1);
  }
  return (
    <button onClick={ajouter}>
      Étoiles découvertes : {etoiles}
    </button>
  );
}''',
      walkthrough:
          r'''useState(0) fixe la valeur initiale à zéro. Les crochets extraient les deux éléments renvoyés : etoiles contient la valeur courante et setEtoiles permet de la remplacer. Ce nom suit une convention ; c'est bien une fonction. ajouter calcule un nombre supérieur de un et le lui transmet. React relance alors App avec le nouvel état. Appelle useState directement au début du composant, jamais à l'intérieur du gestionnaire, pour garder une organisation stable entre les rendus.''',
      task:
          'Collecte cinq étoiles, puis ajoute un bouton de remise à zéro avec une fonction dédiée.',
      question:
          'Quelle instruction demande à React d’afficher une étoile de plus ?',
      answers: [
        'setEtoiles(etoiles + 1)',
        'const etoiles = 0 à chaque clic',
        'etoiles dans un commentaire',
      ],
      correct: 0,
      feedback:
          'La fonction de mise à jour fournie par useState conserve la nouvelle valeur et provoque un nouveau rendu du composant.',
      documentTopics: [
        'react-learn-ac6bfb92ffb24fb340f7',
        'react-learn-50eabd75fd774c624d42',
      ],
    ),
    FoundationTopic(
      id: 'listes-conditions',
      title: 'Afficher une collection et un message de réussite',
      language: 'React',
      explanation:
          r'''Une collection de données évite d'écrire à la main un paragraphe pour chaque découverte. En JavaScript, un tableau range plusieurs valeurs entre crochets. Sa méthode map appelle une fonction pour chaque valeur et rassemble les résultats. React peut afficher le tableau d'éléments JSX ainsi produit. Chaque élément doit recevoir une clé stable, key, pour rester identifiable lorsque la collection change. Nous allons également choisir un message selon le nombre de découvertes. Une condition peut produire une valeur directement dans JSX avec l'opérateur ternaire. Cette première collection reste fixe ; elle te prépare à afficher ensuite des informations venues d'un formulaire ou d'un serveur.''',
      example: r'''export default function App() {
  const trouvailles = ['Carte', 'Boussole'];
  return (
    <section>
      <p>{trouvailles.length >= 2 ? 'Mission réussie !' : 'Continue !'}</p>
      <ul>
        {trouvailles.map(function (objet) {
          return <li key={objet}>{objet}</li>;
        })}
      </ul>
    </section>
  );
}''',
      walkthrough:
          r'''trouvailles est un tableau de deux chaînes. length donne son nombre d'éléments et >= compare avec deux. Dans test ? A : B, le premier message est choisi si le test est vrai, sinon le second. map reçoit une fonction dont objet prend successivement chaque chaîne. Elle renvoie un li, une entrée de liste. key utilise ici le nom, car les deux noms sont uniques et stables ; une vraie collection pourrait fournir un identifiant distinct.''',
      task:
          'Ajoute un trésor unique à la collection, puis retire des objets jusqu’à faire apparaître « Continue ! ».',
      question:
          'Si trouvailles devient [], que reste-t-il dans cette section ?',
      answers: [
        'Les deux découvertes initiales, car map les conserve.',
        'Le message « Mission réussie ! » et une découverte.',
        'Le message « Continue ! » et une liste sans entrée.',
      ],
      correct: 2,
      feedback:
          'Un tableau vide a une longueur de zéro : le test >= 2 est faux et le ternaire choisit « Continue ! ». map ne reçoit aucune entrée, donc aucun li n’est produit ; le parent ul reste présent.',
      documentTopics: [
        'react-learn-499591484ed7b5e2cfe6',
        'react-learn-2aff4155513ee082684f',
      ],
    ),
    FoundationTopic(
      id: 'saisie-controlee',
      title: 'Relier un champ de texte à l’état React',
      language: 'React',
      explanation:
          r'''Un champ input permet d'écrire du texte. Nous voulons afficher le nom saisi et pouvoir effacer le champ avec un bouton. Un état React deviendra la valeur commune au champ et au message : value indique le texte à montrer et onChange fournit une fonction qui reçoit l'événement de saisie. On parle de champ contrôlé. Remplace src/App.jsx par l'exemple dans carnet-react et ouvre l'adresse de npm run dev. Le label donne une étiquette au champ et l'entoure pour lui être associé ; cliquer sur son texte doit sélectionner la saisie. Ce travail reste dans le navigateur et n'envoie aucune inscription à un serveur.''',
      example: r'''import { useState } from 'react';

export default function App() {
  const [nom, setNom] = useState('');
  function saisir(evenement) {
    setNom(evenement.target.value);
  }
  function effacer() {
    setNom('');
  }
  return (
    <section>
      <h1>Mon accueil d’explorateur</h1>
      <label>Ton nom <input type="text" value={nom} onChange={saisir} /></label>
      <p>{nom.trim() === '' ? 'Choisis un nom.' : 'Bienvenue, ' + nom + ' !'}</p>
      <button type="button" onClick={effacer}>Effacer</button>
    </section>
  );
}''',
      walkthrough:
          r'''L'état commence avec la chaîne vide ''. saisir reçoit un objet événement ; target désigne ici le champ et value son nouveau texte. setNom stocke cette chaîne et React affiche la nouvelle valeur. Effacer appelle le même outil avec '' : le champ et le paragraphe changent ensemble. value sans un onChange qui met l'état à jour empêcherait ici la frappe de rester visible. trim() fournit pour le test un texte sans espaces aux extrémités ; === teste l'égalité stricte avec ''. Le ternaire choisit le message. Ce test ne change pas nom : une salutation conserve les espaces réellement saisis. React insère la valeur comme texte ; essaie <Mina> pour voir les chevrons.''',
      task:
          'Essaie Mina, trois espaces et <Mina>, puis utilise Effacer et vérifie que le champ et le message reviennent ensemble à leur état initial.',
      question:
          'Pourquoi le bouton Effacer doit-il appeler setNom plutôt que changer seulement le paragraphe ?',
      answers: [
        'Parce que setNom enregistre automatiquement le nom sur Internet.',
        'Parce que nom pilote à la fois la valeur du champ et le message affiché.',
        'Parce que label interdit toute modification du champ.',
      ],
      correct: 1,
      feedback:
          'Le même état alimente value et le paragraphe. Mettre nom à jour synchronise leurs descriptions au prochain rendu ; le programme ne modifie pas le DOM à leur place.',
      documentTopics: [
        'react-learn-e9f2707283aebcfd8f2e',
        'react-learn-a86809690aa6113a7dfc',
        'javascript-2020-p0054',
        'mdn-js-guide-3ac39c9b1d165bfd4269',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Partager le compteur dans un carnet React local',
      language: 'React',
      explanation:
          r'''Deux boutons doivent ajouter des étoiles au même carnet. Si chacun possède son propre useState, ils comptent séparément. Plaçons donc la mémoire dans leur parent App, puis transmettons la valeur et la fonction d'action comme props. C'est un état partagé : l'enfant lit le nombre reçu et demande une action au parent. Remplace src/App.jsx dans carnet-react par ce programme complet. Il réunit le nom saisi, une salutation et deux boutons réutilisant le même composant. Ton projet peut maintenant relier une donnée à plusieurs endroits de l'écran. Aucun autre cours n'est requis : les fonctions, props, événements et états utilisés ont été exercés ici.''',
      example: r'''import { useState } from 'react';

function Exploration(props) {
  return (
    <button type="button" onClick={props.ajouter}>
      {props.lieu} : {props.etoiles} étoiles
    </button>
  );
}

export default function App() {
  const [nom, setNom] = useState('');
  const [etoiles, setEtoiles] = useState(0);
  function saisir(evenement) {
    setNom(evenement.target.value);
  }
  function ajouter() {
    setEtoiles(etoiles + 1);
  }
  function recommencer() {
    setEtoiles(0);
  }
  return (
    <main>
      <h1>Le carnet des découvertes</h1>
      <label>Ton nom <input value={nom} onChange={saisir} /></label>
      <p>{nom.trim() === '' ? 'Choisis un nom.' : 'Carnet de ' + nom}</p>
      <Exploration lieu="Forêt" etoiles={etoiles} ajouter={ajouter} />
      <Exploration lieu="Jardin" etoiles={etoiles} ajouter={ajouter} />
      <button type="button" onClick={recommencer}>Recommencer</button>
    </main>
  );
}''',
      walkthrough:
          r'''Exploration est déclarée hors d'App et ne possède aucun état propre. props.ajouter désigne la fonction reçue ; le onClick du bouton lui confie l'action. Les deux utilisations reçoivent la même valeur etoiles et la même fonction ajouter : une activation de Forêt met donc les deux nombres à un, puis une activation de Jardin les met à deux. Recommencer remet les deux à zéro sans toucher au nom. Enregistre, teste aussi les boutons au clavier avec Tab puis Entrée. Un rechargement complet remet les deux états initiaux, car ils sont en mémoire. Arrête le serveur avec Ctrl+C puis reprends npm run dev dans le même dossier : ton code est conservé, même si les saisies ne le sont pas.''',
      task:
          'Personnalise les lieux, ajoute un troisième bouton Exploration et vérifie le compteur commun, sa remise à zéro et sa réinitialisation après rechargement. Note un résultat réellement observé pour chaque cas.',
      question:
          'Après un clic sur Forêt puis un clic sur Jardin, quels nombres affichent les deux boutons ?',
      answers: [
        '1 et 1, car chaque bouton garde un useState indépendant.',
        '2 et 0, car le dernier clic efface le premier bouton.',
        '2 et 2, car App possède un unique état transmis aux deux boutons.',
      ],
      correct: 2,
      feedback:
          'Les deux actions modifient le même état etoiles d’App. Chaque nouveau rendu transmet sa valeur aux deux Exploration ; les props ne sont pas deux mémoires indépendantes.',
      documentTopics: [
        'react-learn-f984414d27502f0b8b58',
        'react-learn-e9f2707283aebcfd8f2e',
        'react-learn-0867dfa2f9bd53a014ca',
      ],
    ),
    FoundationTopic(
      id: 'liste-modifiable',
      title: 'Ajouter et retirer des découvertes sans muter l’état React',
      language: 'React',
      explanation:
          r'''Le carnet sait afficher une liste fixe et recevoir du texte. Relions ces deux acquis. Remplace src/App.jsx dans carnet-react par cet exemple complet, puis lance npm run dev depuis le dossier contenant package.json. Un formulaire appelle ajouter lors de sa soumission, y compris avec Entrée dans le champ. Chaque découverte reçoit un numéro distinct : deux titres identiques restent deux entrées différentes. Le tableau d'un état React se traite comme une valeur en lecture seule. concat construit un nouveau tableau avec une entrée de plus ; filter en construit un ne gardant que les entrées souhaitées. Nous transmettons ces nouveaux tableaux à React au lieu de modifier l'ancien avec push.''',
      example: r'''import { useRef, useState } from 'react';

export default function App() {
  const champ = useRef(null);
  const [saisie, setSaisie] = useState('');
  const [missions, setMissions] = useState([]);
  const [prochainId, setProchainId] = useState(1);
  const [erreur, setErreur] = useState('');

  function ajouter(evenement) {
    evenement.preventDefault();
    const titre = saisie.trim();
    if (titre === '') {
      setErreur('Écris une découverte.');
      return;
    }
    const mission = { id: prochainId, titre: titre };
    setMissions(function (actuelles) { return actuelles.concat(mission); });
    setProchainId(prochainId + 1);
    setSaisie('');
    setErreur('');
  }

  function retirer(id) {
    champ.current?.focus();
    setMissions(function (actuelles) {
      return actuelles.filter(function (mission) { return mission.id !== id; });
    });
  }

  return (
    <main>
      <h1>Mes découvertes</h1>
      <form onSubmit={ajouter}>
        <label>Découverte <input ref={champ} value={saisie} onChange={function (e) {
          setSaisie(e.target.value);
        }} /></label>
        <button type="submit">Ajouter</button>
      </form>
      <p role="status">{erreur}</p>
      <p>Découvertes : {missions.length}</p>
      {missions.length === 0 ? <p>Le carnet est vide.</p> : null}
      <ul>{missions.map(function (mission) {
        return <li key={mission.id}>{mission.titre}{' '}
          <button type="button" onClick={function () { retirer(mission.id); }}>
            Retirer {mission.titre}
          </button>
        </li>;
      })}</ul>
    </main>
  );
}''',
      walkthrough:
          r'''preventDefault empêche l'envoi HTML qui rechargerait la page ; React gère ici la session locale. trim et le if refusent le texte vide avant toute modification de la collection. La fonction passée à setMissions reçoit la dernière collection en attente, puis renvoie la suivante. filter conserve une mission lorsque sa fonction renvoie true ; !== écarte donc seulement l'id demandé. prochainId augmente après chaque ajout et ne diminue pas après un retrait. map crée les li avec ces identités stables. null signifie ici ne rien afficher pour l'alternative au message vide. role="status" identifie le message actualisé pour les outils d'assistance. Le champ est effacé grâce à setSaisie, puisqu'il est contrôlé. Recharger complètement la page vide ce carnet en mémoire.''',
      task:
          'Refuse trois espaces, ajoute deux fois Carte puis Lampe et retire seulement une Carte. Vérifie que le total passe de trois à deux, puis retire tout et retrouve le message vide. Recommence au clavier. useRef(null) prépare une référence au champ que React relie par ref={champ}. Avant de retirer le bouton actif, champ.current?.focus() rend le focus au champ s’il existe. Active Retirer avec Entrée, puis tape Lampe sans cliquer. Vérifie aussi le retour au champ après le dernier retrait.',
      question:
          'Pourquoi utiliser un id distinct du titre pour la clé et le retrait ?',
      answers: [
        'Pour que React enregistre automatiquement les titres sur le serveur.',
        'Pour distinguer deux découvertes de même titre et retirer seulement celle choisie.',
        'Parce que filter interdit toutes les chaînes de caractères.',
      ],
      correct: 1,
      feedback:
          'L’identité reste stable même si les titres sont identiques ou si une autre entrée disparaît. Le tableau suivant se calcule depuis l’état précédent sans modifier celui-ci directement.',
      documentTopics: [
        'react-learn-68d11041f4b0cdde0578-1',
        'react-learn-e9f2707283aebcfd8f2e',
        'react-learn-18210394043b7e85c3cf',
      ],
    ),
    FoundationTopic(
      id: 'chargement-json',
      title: 'Distinguer attente, liste vide et échec lors d’un chargement',
      language: 'React',
      explanation:
          r'''Des données peuvent arriver après l'affichage de la page. Une promesse représente un résultat à venir ; async permet d'écrire une fonction qui attend avec await sans bloquer la saisie du navigateur. fetch demande une ressource HTTP et renvoie une promesse de réponse. La méthode json attend son corps et le transforme depuis JSON, un format de données textuelles. Dans carnet-react, crée public/trouvailles.json contenant exactement ["Carte", "Lampe"], puis remplace src/App.jsx par ce programme. Lance npm run dev et ouvre son adresse. Le chargement commence seulement sur le bouton, ce qui permet de lire chaque phase. Une collection vide est une réponse réussie ; une erreur ne sera jamais présentée comme un carnet vide.''',
      example: r'''import { useState } from 'react';

export default function App() {
  const [etat, setEtat] = useState({ phase: 'initial', titres: [] });

  async function charger() {
    setEtat({ phase: 'chargement', titres: [] });
    try {
      const reponse = await fetch('/trouvailles.json', {
        cache: 'no-store', signal: AbortSignal.timeout(5000),
      });
      if (!reponse.ok) { throw new Error('Réponse HTTP refusée'); }
      const donnees = await reponse.json();
      if (!Array.isArray(donnees) || !donnees.every(function (titre) {
        return typeof titre === 'string' && titre.trim() !== '';
      })) { throw new Error('Liste de titres attendue'); }
      if (new Set(donnees).size !== donnees.length) {
        throw new Error('Titres uniques attendus');
      }
      setEtat({ phase: 'succes', titres: donnees });
    } catch {
      setEtat({ phase: 'erreur', titres: [] });
    }
  }

  return (
    <main>
      <h1>Le sac à charger</h1>
      <button type="button" onClick={charger} disabled={etat.phase === 'chargement'}>
        Charger les découvertes
      </button>
      <div role="status">
        {etat.phase === 'initial' ? <p>Appuie sur Charger.</p> : null}
        {etat.phase === 'chargement' ? <p>Chargement…</p> : null}
        {etat.phase === 'erreur' ? <p>Chargement impossible. Vérifie le fichier puis réessaie.</p> : null}
        {etat.phase === 'succes' && etat.titres.length === 0 ? <p>Le sac est vide.</p> : null}
      </div>
      <ul>{etat.titres.map(function (titre) { return <li key={titre}>{titre}</li>; })}</ul>
    </main>
  );
}''',
      walkthrough:
          r'''Le chemin /trouvailles.json correspond au fichier placé dans public, sans public dans l'URL. Les chaînes JSON utilisent des guillemets doubles. reponse.ok vaut true pour un statut de réussite : fetch peut recevoir un 404 sans échouer automatiquement. throw new Error signale un échec et catch choisit alors la phase erreur, y compris pour un JSON illisible. Array.isArray vérifie le tableau ; every exige que chaque entrée passe le test de type puis de texte non vide. && n'évalue la droite que si la gauche est vraie ; || signifie « ou ». Set conserve des valeurs distinctes : sa taille différente refuse les doublons, ce qui permet key={titre} pour cette liste reçue. no-store évite de réutiliser une réponse en cache pendant les essais et AbortSignal.timeout annule au bout de cinq secondes. Le bouton est désactivé pendant l'attente pour ne pas superposer les demandes.''',
      task:
          'Charge deux titres, puis remplace le fichier par [] et recharge avec le bouton : retrouve le message vide. Essaie ensuite {"titre":"Carte"}, un JSON tronqué et une entrée numérique. Restaure le tableau et vérifie la reprise. Dans F12 > Réseau, ralentis la connexion pour voir Chargement avant la réponse.',
      question:
          'Le serveur répond 200 avec un JSON valide égal à {"titre":"Carte"}. Que fait ce programme ?',
      answers: [
        'Il affiche Le sac est vide, car toute réponse 200 est un tableau.',
        'Il affiche automatiquement Carte sans lire le format.',
        'Il refuse la forme attendue et affiche le message d’erreur avec une possibilité de réessayer.',
      ],
      correct: 2,
      feedback:
          'Un statut 200 et une syntaxe JSON valide ne garantissent pas la structure métier. Le programme exige un tableau de titres textuels non vides et uniques ; un objet ne satisfait pas ce contrat.',
      documentTopics: [
        'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
        'react-learn-e9f2707283aebcfd8f2e',
        'https://developer.mozilla.org/en-US/docs/Web/API/AbortSignal/timeout_static',
      ],
    ),
  ],
  'nextjs': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Next.js',
      language: 'HTML',
      explanation:
          r'''Next.js organise une application web construite avec React. Il associe des adresses à des pages, prépare du contenu sur un serveur et permet d'ajouter de l'interactivité dans le navigateur. Tu vas créer un petit site de missions avec une page d'accueil et un compteur. Ce cours reprend ses dépendances : ce qu'est une page HTML, des valeurs et fonctions JavaScript, puis les composants React. Tu n'as donc pas à terminer ces autres cours avant de commencer. Suis les étapes dans l'ordre, fais fonctionner un écran simple, puis ajoute une capacité à la fois. Comprendre où un programme s'exécute sera aussi important que comprendre ce qu'il affiche.''',
      example: r'''<h1>Le bureau des missions</h1>
<a href="/missions">Choisir une aventure</a>''',
      walkthrough:
          r'''Ce HTML représente notre premier objectif visible. h1 contient le titre principal et a un lien. L'attribut href="/missions" indique une adresse du même site : / est sa racine et missions un segment du chemin. Le navigateur demande cette adresse au serveur. Next.js saura quelle page fournir grâce aux dossiers du projet. Le lien ne fonctionnera réellement qu'après la création de cette page ; pour l'instant, repère les deux rôles : afficher du contenu et proposer une navigation.''',
      task:
          'Invente deux missions et imagine l’accueil depuis lequel un joueur les découvrira.',
      question:
          'Quel service Next.js ajoute-t-il notamment à une application React ?',
      answers: [
        'L’organisation des pages selon les adresses du site.',
        'Le remplacement du navigateur par Python.',
        'Le branchement automatique d’un clavier.',
      ],
      correct: 0,
      feedback:
          'Next.js fournit notamment le routage et le rendu sur serveur autour des composants React. Nous allons construire ces mécanismes progressivement.',
      documentTopics: ['App Router', 'Layouts and Pages', 'React Foundations'],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Créer le projet et ouvrir localhost',
      language: 'Bash',
      explanation:
          r'''Installe la dernière version de Node.js 24 LTS depuis nodejs.org, puis un éditeur comme VS Code. Node exécute JavaScript sur ton ordinateur ; npm installe des bibliothèques et npx lance un outil de création. Dans l'éditeur, ouvre Terminal puis Nouveau terminal dans le dossier où ranger tes projets. Exécute les commandes une par une. Les options choisissent JavaScript, App Router, sans dossier src et sans Tailwind pour obtenir les mêmes chemins que les exemples. Si l'outil demande encore un choix, conserve sa proposition. Le terminal affiche l'adresse du serveur, habituellement http://localhost:3000. Ouvre cette adresse et conserve le terminal ouvert pendant ton travail.''',
      example: r'''node --version
npx create-next-app@latest missions --js --app --no-src-dir --no-tailwind --use-npm
cd missions
npm run dev''',
      walkthrough:
          r'''Une commande va dans le terminal : saisis une ligne puis Entrée et attends sa fin. L'invite déjà affichée avant le curseur ne se recopie pas. node --version doit annoncer v24 suivi de sa version de correctif. create-next-app crée missions ; --js choisit JavaScript et --app l'App Router. --use-npm choisit npm pour installer les dépendances. cd missions change le dossier courant, celui où npm cherche package.json. npm run dev démarre le serveur : il reste actif jusqu'à Ctrl+C. localhost désigne ton ordinateur et 3000 son port ; utilise 3001 dans la suite si le terminal l'annonce. Pour reprendre, rouvre missions dans l'éditeur et relance seulement npm run dev.''',
      task:
          'Ouvre la page de départ, retrouve app/page.js et app/layout.js, puis arrête et relance le serveur.',
      question: 'Dans quel dossier exécuter npm run dev après la création ?',
      answers: [
        'Dans un dossier de photos.',
        'Dans le dossier missions contenant package.json.',
        'Dans le navigateur comme adresse.',
      ],
      correct: 1,
      feedback:
          'npm cherche les commandes du package.json du projet. cd missions place le terminal dans le bon dossier avant le lancement.',
      documentTopics: [
        'Installation',
        'Quick start',
        'Create with the CLI',
        'System requirements',
      ],
    ),
    FoundationTopic(
      id: 'web-html',
      title: 'Comprendre navigateur, serveur et balises HTML',
      language: 'HTML',
      explanation:
          r'''Le navigateur est le programme dans lequel tu consultes le site. Le serveur attend ses demandes, appelées requêtes HTTP, puis envoie des réponses. Une réponse peut contenir du HTML, le langage qui structure une page. Les balises h1, p et button indiquent respectivement un titre, un paragraphe et un bouton. Une page complète possède un élément html et un body visible ; Next.js les place dans le layout racine. Les balises s'ouvrent et se ferment, la fermeture commençant par /. Lis d'abord l'exemple comme une structure de contenu. Nous apprendrons ensuite à produire cette structure avec des fonctions et des données.''',
      example: r'''<section>
  <h1>Le bureau des missions</h1>
  <p>Deux aventures sont disponibles.</p>
  <button type="button">Préparer mon sac</button>
</section>''',
      walkthrough:
          r'''section regroupe les éléments d'un même sujet. h1 et p contiennent du texte ; button représente un contrôle activable. type="button" est un attribut : son nom et sa valeur fournissent une information supplémentaire. Aucun code ne répond encore au bouton. Dans un document complet, ce groupe se placerait dans body. Avec Next.js, le composant de page décrira ce groupe et le layout fournira l'enveloppe générale. Ce partage évite de recopier html et body dans chaque page.''',
      task:
          'Repère les trois éléments enfants de section, puis remplace le texte de la mission par ton idée.',
      question: 'Qu’est-ce qu’une réponse HTML envoyée par le serveur ?',
      answers: [
        'Une description de contenu que le navigateur peut afficher.',
        'Une installation automatique de Node sur le téléphone.',
        'Une commande à saisir uniquement dans un terminal.',
      ],
      correct: 0,
      feedback:
          'Le HTML donne une structure au contenu reçu. Le navigateur l’interprète pour construire l’écran et ses contrôles.',
      documentTopics: [
        'Layouts and Pages',
        'Server and Client Components',
        'Syntaxe de base du HTML',
      ],
    ),
    FoundationTopic(
      id: 'javascript',
      title: 'Préparer des données JavaScript pour une page',
      language: 'JavaScript',
      explanation:
          r'''JavaScript est le langage utilisé pour décrire les calculs et les comportements de notre application. Il manipule des chaînes de texte, des nombres et des booléens true ou false. const associe un nom à une valeur qui ne sera pas réaffectée ; = effectue cette association. Un objet regroupe des propriétés nommées entre accolades. Une fonction regroupe des instructions et peut renvoyer un résultat avec return. Voici les bases que nous utiliserons dans nos pages React. Pour essayer ce morceau seul, utilise la console du navigateur. Dans le projet, des fichiers JavaScript pourront aussi être exécutés par Node sur le serveur.''',
      example: r'''const mission = { titre: 'La forêt', places: 4 };
function annonce(titre) {
  return 'Mission : ' + titre;
}
console.log(annonce(mission.titre));''',
      walkthrough:
          r'''Pour ouvrir la console du navigateur, utilise F12 ou le menu Outils de développement puis Console. L'objet mission contient deux propriétés séparées par une virgule ; : relie chaque nom à sa valeur. mission.titre lit La forêt. function déclare annonce avec un paramètre titre. À l'appel, ce paramètre reçoit le texte ; + assemble les chaînes et return rend la phrase. console.log l'affiche. Les parenthèses provoquent l'appel et les accolades regroupent les instructions. Pour modifier puis relancer tout le bloc, recharge d'abord la page : effacer les messages conserve les variables déjà déclarées.''',
      task:
          'Donne un autre titre à la mission et ajoute une fonction qui renvoie le nombre de places doublé.',
      question: 'Que renvoie annonce(mission.titre) ?',
      answers: [
        'Le nombre 4.',
        'La chaîne « Mission : La forêt ».',
        'Le nom du dossier app.',
      ],
      correct: 1,
      feedback:
          'mission.titre fournit La forêt au paramètre titre. La fonction assemble les deux textes puis return transmet la phrase obtenue.',
      documentTopics: [
        'React Foundations',
        'PDF JavaScript : variables et types de données',
        'PDF JavaScript : fonctions',
      ],
    ),
    FoundationTopic(
      id: 'react-jsx',
      title: 'Afficher un composant React dans app/page.js',
      language: 'React',
      explanation:
          r'''Un composant React est une fonction dont le nom commence par une majuscule et qui renvoie une description de l'écran. Cette description utilise JSX, proche du HTML, dans un fichier JavaScript. Les accolades à l'intérieur du JSX insèrent une valeur JavaScript. Le fichier app/page.js possède un rôle particulier : son composant exporté est la page de l'adresse /. Remplace son contenu par l'exemple, en conservant app/layout.js généré par le projet. Ton navigateur affichera une mission venant d'une constante. Aucun clic ni stockage n'est encore nécessaire. Tu relies pour la première fois les données, une fonction et le contenu visible de ta propre page.''',
      example: r'''export default function Page() {
  const titre = 'La forêt des lucioles';
  return (
    <main>
      <h1>{titre}</h1>
      <p>Prépare ta première aventure.</p>
    </main>
  );
}''',
      walkthrough:
          r'''export default permet à Next.js de retrouver le composant de page. Page est une fonction sans paramètre pour le moment. return renvoie main, le parent commun du titre et du paragraphe ; main indique le contenu principal. {titre} affiche la valeur de la constante. Les parenthèses autour du JSX facilitent son écriture sur plusieurs lignes. Enregistre le fichier avec le serveur dev actif et regarde l'adresse /. Le layout existant conserve l'enveloppe html et body.''',
      task:
          'Affiche une mission de montagne et un deuxième paragraphe décrivant son équipement.',
      question: 'Quel fichier définit ici le contenu de l’adresse / ?',
      answers: ['package.json', 'node_modules uniquement', 'app/page.js'],
      correct: 2,
      feedback:
          'Avec l’App Router, app/page.js définit la page racine. Le composant exporté fournit le contenu à placer dans son layout.',
      documentTopics: [
        'Creating a page',
        'Écrire du balisage avec JSX',
        'Afficher des données',
      ],
    ),
    FoundationTopic(
      id: 'composant-props',
      title: 'Réutiliser une carte React dans la page',
      language: 'React',
      explanation:
          r'''Un site affiche souvent plusieurs contenus construits de la même manière. Plutôt que recopier leurs balises, crée un composant qui reçoit des données de son parent. Ces paramètres d'interface s'appellent des props. Nous allons afficher deux cartes de mission avec un seul composant Carte. Un objet props rassemble les informations reçues et le point permet de lire une propriété. Le parent choisit le titre de chaque carte. Pour débuter, les deux composants restent dans app/page.js : tu peux ainsi suivre tout le trajet sans chercher dans plusieurs fichiers. La répétition devient une utilisation explicite du composant et son balisage reste défini à un seul endroit.''',
      example: r'''function Carte(props) {
  return <p>Mission : {props.titre}</p>;
}

export default function Page() {
  return (
    <main>
      <h1>Nos aventures</h1>
      <Carte titre="La forêt" />
      <Carte titre="La montagne" />
    </main>
  );
}''',
      walkthrough:
          r'''Carte commence par une majuscule pour être reconnue comme composant. Le paramètre props reçoit les attributs fournis par le parent ; props.titre lit le titre. La syntaxe <Carte ... /> ferme le composant sans enfant. Les guillemets passent une chaîne fixe. Les deux utilisations produisent deux paragraphes différents. Page reste l'export principal attendu par Next.js. Si tu modifies le texte « Mission : » dans Carte, les deux cartes changent ensemble lors du prochain affichage.''',
      task:
          'Ajoute une troisième mission et change une seule fois le préfixe commun des trois cartes.',
      question:
          'Quel changement personnalise uniquement la carte de montagne ?',
      answers: [
        'Modifier sa prop titre dans Page.',
        'Modifier le paragraphe commun dans Carte.',
        'Renommer le dossier app.',
      ],
      correct: 0,
      feedback:
          'Chaque utilisation reçoit son propre titre. Modifier une prop personnalise une carte ; modifier le balisage de Carte affecte toutes ses utilisations.',
      documentTopics: [
        'Créer et imbriquer des composants',
        'Passing data from Server to Client Components',
        'Layouts and Pages',
      ],
    ),
    FoundationTopic(
      id: 'routes',
      title: 'Créer une deuxième page avec un dossier',
      language: 'React',
      explanation:
          r'''Une route relie un chemin d'adresse à un contenu. Dans l'App Router, les dossiers donnent les segments du chemin et un fichier page.js rend la page accessible. Crée le dossier app/missions puis son fichier page.js avec l'exemple. Le serveur fournira cette page à l'adresse /missions. L'accueil app/page.js reste accessible à /. Cette organisation te permet de savoir où intervenir en lisant l'adresse. Un dossier seul ne suffit pas à afficher une page : il doit contenir le fichier prévu. Commence par des chemins fixes avant d'introduire des paramètres de route, des données distantes ou des formulaires.''',
      example: r'''// app/missions/page.js
export default function MissionsPage() {
  return (
    <main>
      <h1>Choisis une mission</h1>
      <p>La forêt ouvre ses portes samedi.</p>
    </main>
  );
}''',
      walkthrough:
          r'''Le commentaire // indique ici le fichier dans lequel écrire. MissionsPage peut avoir ce nom descriptif ; c'est le nom page.js qui compte pour la route. Son composant est exporté par défaut et renvoie un contenu principal. Avec npm run dev actif, ouvre http://localhost:3000/missions. Les segments du chemin correspondent aux dossiers sous app ; app lui-même ne figure pas dans l'adresse. Garde l'accueil pour vérifier que les deux pages restent consultables séparément.''',
      task:
          'Crée app/equipement/page.js pour afficher un petit inventaire, puis ouvre directement /equipement.',
      question: 'Quel fichier correspond à l’adresse /equipement ?',
      answers: [
        'app/equipement.js seulement.',
        'app/equipement/page.js',
        'app/page/equipement.json',
      ],
      correct: 1,
      feedback:
          'Le dossier equipement fournit le segment et page.js fournit la page. Cette convention est la base du routage par fichiers de l’App Router.',
      documentTopics: [
        'Layouts and Pages',
        'Creating a nested route',
        'Creating a page',
      ],
    ),
    FoundationTopic(
      id: 'layout-navigation',
      title: 'Partager une enveloppe et naviguer avec Link',
      language: 'React',
      explanation:
          r'''Un layout enveloppe plusieurs pages avec une partie commune, comme le nom du site et ses liens. Le layout racine se trouve dans app/layout.js et doit contenir html et body. Il reçoit une prop children : c'est le contenu de la page que Next.js est en train d'afficher. Place-la à l'endroit où cette page doit apparaître. Pour relier nos adresses, Link fournit un lien adapté à la navigation Next.js. import récupère ce composant depuis next/link. Tu peux maintenant garder un menu commun et passer de l'accueil aux missions sans recopier la même enveloppe dans chaque fichier de page.''',
      example: r'''// app/layout.js
import Link from 'next/link';

export default function RootLayout(props) {
  return (
    <html lang="fr">
      <body>
        <nav>
          <Link href="/">Accueil</Link>{' '}
          <Link href="/missions">Missions</Link>
        </nav>
        {props.children}
      </body>
    </html>
  );
}''',
      walkthrough:
          r'''Remplace ici le layout généré ; nos pages fournissent déjà leur main. Link est un composant importé qui produit un lien vers href. {' '} insère un espace entre les deux liens dans le JSX. props.children accueille la page choisie, par exemple MissionsPage. Sans cette expression, le menu s'afficherait mais la page serait absente. lang="fr" indique la langue du document. Passe par les liens puis ouvre directement /missions pour vérifier les deux modes d'accès.''',
      task:
          'Ajoute ton lien Équipement dans le menu partagé et visite les trois pages.',
      question:
          'Que faut-il afficher dans le layout pour laisser apparaître la page courante ?',
      answers: [
        'Uniquement le texte children.',
        'Le dossier node_modules.',
        'La valeur props.children dans le JSX.',
      ],
      correct: 2,
      feedback:
          'Next.js transmet le contenu de la page à children. Les accolades permettent au layout de l’insérer à l’endroit choisi.',
      documentTopics: [
        'Creating a layout',
        'Nesting layouts',
        'Linking and Navigating',
      ],
    ),
    FoundationTopic(
      id: 'client-etat',
      title: 'Ajouter un compteur interactif côté navigateur',
      language: 'React',
      explanation:
          r'''Par défaut, une page de l'App Router est un composant serveur : elle peut préparer son contenu près des données. Une réaction au clic et un état React nécessitent un composant client. Crée app/Compteur.js avec l'exemple, puis importe Compteur dans app/page.js avec import Compteur from './Compteur'; et ajoute <Compteur /> dans main. La directive 'use client' marque l'entrée de cette partie interactive. Le premier HTML peut néanmoins être préparé sur le serveur ; le navigateur reçoit aussi le JavaScript nécessaire pour activer le bouton. Cette distinction te permet de placer l'interactivité là où elle sert sans transformer toute la page en gestionnaire d'événements.''',
      example: r'''// app/Compteur.js
'use client';
import { useState } from 'react';

export default function Compteur() {
  const [etoiles, setEtoiles] = useState(0);
  function ajouter() {
    setEtoiles(etoiles + 1);
  }
  return <button onClick={ajouter}>Étoiles : {etoiles}</button>;
}''',
      walkthrough:
          r'''La directive doit précéder les imports. useState(0) fournit une valeur mémorisée et une fonction pour la changer ; les crochets leur donnent les noms etoiles et setEtoiles. onClick reçoit ajouter sans parenthèses : React l'appelle lors de l'action. Le nouvel état provoque un affichage actualisé. Le chemin './Compteur' part du même dossier que page.js. Garde les deux fichiers distincts : la page peut rester serveur et utiliser ce petit composant client pour les clics.''',
      task:
          'Collecte trois étoiles depuis l’accueil et ajoute un bouton qui remet le compteur à zéro.',
      question: 'Pourquoi ce composant contient-il la directive use client ?',
      answers: [
        'Parce qu’il utilise un état et un gestionnaire de clic.',
        'Parce que tous les titres HTML en ont besoin.',
        'Parce qu’il crée une nouvelle base de données.',
      ],
      correct: 0,
      feedback:
          'Les états et gestionnaires d’événements font partie des capacités interactives des composants clients. use client marque leur frontière dans l’App Router.',
      documentTopics: [
        'Server and Client Components',
        'When to use Server and Client Components?',
        'Using Client Components',
        'Mettre à jour l’affichage',
      ],
    ),
    FoundationTopic(
      id: 'compteur-parametrable',
      title: 'Transmettre une valeur initiale du serveur au compteur',
      language: 'React',
      explanation:
          r'''Une page serveur peut fournir des données à un composant client par ses props. Nous voulons choisir les étoiles initiales depuis la page et garder les clics dans Compteur. Remplace seulement app/Compteur.js par l'exemple. Le paramètre props reçoit l'objet des données ; props.depart lit le nombre proposé par le parent. ?? fournit zéro si cette prop est absente ou vaut null. Le fichier reste un composant client, car il utilise useState et onClick. Un nombre peut être transmis dans la réponse préparée par le serveur : React sait le sérialiser, c'est-à-dire le représenter pour le transporter au navigateur. L'action ajouter reste définie dans le composant qui l'exécutera.''',
      example: r'''// app/Compteur.js
'use client';
import { useState } from 'react';

export default function Compteur(props) {
  const [etoiles, setEtoiles] = useState(props.depart ?? 0);
  function ajouter() {
    setEtoiles(etoiles + 1);
  }
  return <button onClick={ajouter}>Étoiles : {etoiles}</button>;
}''',
      walkthrough:
          r'''Le fichier app/page.js utilise déjà import Compteur from './Compteur'; et <Compteur /> dans main. Garde l'import et remplace cette utilisation par <Compteur depart={2} />. Les accolades passent le nombre 2 : à l'ouverture il est affiché, puis un clic donne 3. Le secours ?? conserve aussi une valeur égale à 0 ; il ne remplace que l'absence ou null. useState utilise ce nombre pour initialiser une instance, puis garde son propre état. Après une modification de depart dans le fichier, enregistre et recharge complètement la page pour repartir de cette valeur ; un rafraîchissement de développement peut conserver l'état. Revenir à <Compteur /> doit donner zéro après rechargement.''',
      task:
          'Essaie les départs 2, 0 et la prop absente, avec un rechargement complet entre les cas ; note la valeur initiale puis celle obtenue après un clic.',
      question:
          'Quelle valeur initiale fournit props.depart ?? 0 lorsque depart vaut le nombre 0 ?',
      answers: [
        'Le nombre 0, qui est une valeur présente.',
        'Le nombre 2 conservé obligatoirement depuis le fichier précédent.',
        'La fonction ajouter à la place du nombre.',
      ],
      correct: 0,
      feedback:
          '?? conserve zéro : il fournit le secours uniquement pour null ou une valeur absente. Le clic modifie ensuite l’état client de cette instance.',
      documentTopics: [
        'nextjs-manual-db23957c2a2fa110800f',
        'react-learn-f984414d27502f0b8b58',
        'mdn-js-guide-9bcad8f1c73f660ba6c8',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Assembler les pages et deux compteurs du bureau local',
      language: 'React',
      explanation:
          r'''Le bureau possède maintenant un layout partagé, plusieurs adresses et un compteur client paramétrable. Remplace app/page.js par cet accueil complet dans le dossier missions. Garde app/layout.js, app/missions/page.js, app/equipement/page.js créé lors du défi et app/Compteur.js de l'étape précédente. Carte reçoit un titre et un départ, puis affiche un Compteur dans sa section. Page reste un composant serveur et réutilise Carte deux fois. Chaque Compteur construit sa propre mémoire client. Ce projet permet de suivre une information depuis le fichier serveur jusqu'à une interaction réelle dans le navigateur, tout en retrouvant les fichiers qui définissent les adresses.''',
      example: r'''// app/page.js
import Compteur from './Compteur';

function Carte(props) {
  return (
    <section>
      <h2>{props.titre}</h2>
      <Compteur depart={props.depart} />
    </section>
  );
}

export default function Page() {
  return (
    <main>
      <h1>Le bureau des missions</h1>
      <Carte titre="Forêt" depart={2} />
      <Carte titre="Jardin" depart={0} />
    </main>
  );
}''',
      walkthrough:
          r'''Depuis le dossier missions contenant package.json, lance npm run dev et ouvre l'adresse annoncée. Forêt commence à deux et Jardin à zéro. Un clic dans Forêt doit afficher trois sans changer Jardin. Les deux instances possèdent chacune le useState de Compteur. Visite /missions et /equipement avec le menu du layout, puis ouvre directement ces adresses pour vérifier leurs fichiers page.js. Recharge complètement / : les départs du code reviennent, car aucun stockage ne conserve les clics. Si tu vois « Module not found », lis le nom signalé et vérifie app/Compteur.js, la majuscule et './Compteur'. Si une page répond 404, vérifie son dossier et son page.js. Arrête puis reprends le même serveur sans recréer le projet.''',
      task:
          'Ajoute une carte Montagne avec quatre étoiles initiales. Vérifie son clic indépendant, les trois adresses et le retour aux valeurs initiales après rechargement ; conserve les résultats observés.',
      question:
          'Forêt passe de deux à trois étoiles. Pourquoi Jardin reste-t-il à zéro ?',
      answers: [
        'Parce que le layout bloque toutes les données de Jardin.',
        'Parce que chaque instance de Compteur possède son propre état React.',
        'Parce que tous les composants serveur interdisent plusieurs boutons.',
      ],
      correct: 1,
      feedback:
          'Chaque Compteur appelle useState pour sa propre instance. Les props choisissent ses données initiales ; partager un même fichier de composant ne partage pas automatiquement sa mémoire.',
      documentTopics: [
        'nextjs-manual-db23957c2a2fa110800f',
        'nextjs-manual-8bb09797641db091ba1d',
        'nextjs-manual-7dbf4078867b52a1eb5e',
        'react-learn-f984414d27502f0b8b58',
      ],
    ),
    FoundationTopic(
      id: 'route-json',
      title: 'Créer une route de données avec des réponses explicites',
      language: 'JavaScript',
      explanation:
          r'''Une page renvoie une interface ; un gestionnaire de route peut renvoyer des données à un autre programme. Dans missions, crée les dossiers app/api/mission puis route.js avec cet exemple. Conserve les pages et le layout précédents ; aucun page.js ne doit partager ce même dossier. GET est une fonction exportée par son nom, que Next.js appelle pour une consultation. Elle reçoit une requête dont url contient l'adresse complète. JSON représente ici un objet avec des propriétés et des valeurs, écrit avec des guillemets doubles lors du transport. Response.json construit ce corps et annonce son format.

Avant de choisir une réponse, reprenons la condition JavaScript : if (test) { instructions } exécute les instructions du bloc entre accolades seulement si le test vaut true, c'est-à-dire vrai. Si le test vaut false, faux, ce bloc est sauté et le programme continue après sa fermeture. Les parenthèses délimitent le test. Une comparaison produit ce booléen : numero < 1 vaut true pour zéro et false pour deux. === teste strictement le type et la valeur ; !== teste leur différence, tandis que = affecte une valeur. Un return dans le bloc termine immédiatement l'appel de GET et renvoie sa réponse : les instructions et les autres if placés après ne sont plus exécutés pour cette demande. Nous différencierons ainsi une entrée refusée, un numéro acceptable mais absent, et une mission trouvée.''',
      example: r'''// app/api/mission/route.js
export function GET(requete) {
  const adresse = new URL(requete.url);
  const texte = adresse.searchParams.get('numero');
  if (texte === null || texte === '') {
    return Response.json({ erreur: 'Numéro requis.' }, { status: 400 });
  }
  if (!/^[1-9][0-9]*$/.test(texte)) {
    return Response.json({ erreur: 'Numéro décimal positif attendu.' }, { status: 400 });
  }
  const numero = Number(texte);
  if (!Number.isSafeInteger(numero) || numero < 1) {
    return Response.json({ erreur: 'Entier positif attendu.' }, { status: 400 });
  }
  if (numero !== 1) {
    return Response.json({ erreur: 'Mission introuvable.' }, { status: 404 });
  }
  return Response.json({ numero: 1, titre: 'La forêt' });
}''',
      walkthrough:
          r'''Lance npm run dev depuis missions, puis ouvre http://localhost:3000/api/mission?numero=1. Tu dois recevoir les données numero et titre avec 200, sans le menu du layout. URL analyse l'adresse et searchParams.get lit le paramètre textuel placé après ?. Une clé absente donne null. || signifie « ou » et ! inverse un test. Ici, nous acceptons uniquement des chiffres décimaux sans zéro initial. Le motif /^[1-9][0-9]*$/ vérifie le texte entier entre ^ et $. Il exige un premier chiffre de 1 à 9, suivi de zéro ou plusieurs chiffres de 0 à 9. Cette vérification précède Number car Number("1.0000000000000001") donne déjà 1 par arrondi. Number.isSafeInteger vérifie ensuite que le nombre converti est un entier représenté de façon sûre. Chaque return termine la fonction avec sa réponse. Sans option status, Response.json utilise 200. Une demande sans paramètre, avec numero=0 ou avec numero=1.5 reçoit 400. Le numéro 2 reçoit 404. F12 > Réseau permet de comparer ces statuts. Une requête POST reçoit 405 puisqu'aucune fonction POST n'est exportée.''',
      task:
          'Observe les réponses pour 1, 2, 0, abc, 1.5 et le paramètre absent. Vérifie aussi le refus de 01, 0x1, 1e0 et 1.0000000000000001 avant conversion, puis celui de 9007199254740992 après conversion. Ajoute ensuite la mission numéro 2 dans une seconde branche, puis vérifie que le numéro 3 reste introuvable.',
      question:
          'Pourquoi numero=2 répond-il 404 alors que numero=0 répond 400 ?',
      answers: [
        '2 respecte la règle d’entrée mais ne correspond à aucune donnée ; 0 enfreint la règle de l’entier positif.',
        '404 signifie toujours que le serveur est éteint.',
        'Number transforme automatiquement toutes les valeurs en 1.',
      ],
      correct: 0,
      feedback:
          'La validation de la demande précède la recherche de la donnée. Une valeur de type attendu peut rester absente du catalogue, et les statuts permettent de distinguer ces situations.',
      documentTopics: [
        'https://nextjs.org/docs/app/getting-started/route-handlers',
        'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
        'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide/Control_flow_and_error_handling',
      ],
    ),
    FoundationTopic(
      id: 'tests-api',
      title: 'Vérifier les statuts et le JSON par de vraies requêtes',
      language: 'JavaScript',
      explanation:
          r'''Un navigateur permet d'essayer une adresse, mais un test peut répéter les mêmes demandes et comparer précisément leurs résultats. Reprends la route dans sa version avec seulement la mission 1. Dans missions, crée tests-api.mjs avec cet exemple. .mjs annonce un module JavaScript à Node ; import récupère le lanceur node:test et les assertions intégrées à Node 24 déjà installé pour Next.js. Aucune bibliothèque supplémentaire n'est nécessaire. Garde npm run dev actif dans un premier terminal, puis lance node --test tests-api.mjs dans un second terminal ouvert sur missions. Ces tests contactent réellement le serveur local ; ils échouent si celui-ci ne répond pas.''',
      example: r'''import test from 'node:test';
import assert from 'node:assert/strict';

const base = 'http://localhost:3000/api/mission';

test('mission trouvée avec son JSON', async function () {
  const reponse = await fetch(base + '?numero=1');
  assert.equal(reponse.status, 200);
  assert.deepEqual(await reponse.json(), { numero: 1, titre: 'La forêt' });
});

test('entrée absente ou refusée', async function () {
  const demandes = [
    '', '?numero=', '?numero=0', '?numero=abc', '?numero=1.5',
    '?numero=01', '?numero=0x1', '?numero=1e0',
    '?numero=1.0000000000000001', '?numero=9007199254740992',
  ];
  for (const suffixe of demandes) {
    const reponse = await fetch(base + suffixe);
    assert.equal(reponse.status, 400, 'Entrée à refuser ' + suffixe);
    assert.equal(typeof (await reponse.json()).erreur, 'string');
  }
});

test('donnée absente et méthode non prévue', async function () {
  const absente = await fetch(base + '?numero=2');
  assert.equal(absente.status, 404);
  assert.deepEqual(await absente.json(), { erreur: 'Mission introuvable.' });
  const post = await fetch(base, { method: 'POST' });
  assert.equal(post.status, 405);
});''',
      walkthrough:
          r'''test reçoit un nom puis une fonction à exécuter. async et await attendent les opérations réseau : fetch fournit la réponse puis json lit son corps une fois. Le premier argument d'une assertion est le résultat obtenu et le second l'attente. Dans node:assert/strict, equal compare strictement deux valeurs et deepEqual compare aussi les propriétés d'un objet. Une différence lève une erreur que node:test compte comme échec. for...of parcourt le tableau de suffixes ; [] construit un tableau, les virgules séparent ses chaînes et + les ajoute à l'URL. typeof vérifie ici que le corps de refus expose un message textuel. Le bilan attendu contient trois tests et zéro échec. Adapte base si dev utilise 3001. Change le titre attendu, constate l'échec du premier test, puis restaure-le. Ces demandes GET et POST refusées ne créent aucune mission.''',
      task:
          'Exécute les tests, provoque puis corrige une attente fausse. Retire temporairement le contrôle du motif dans GET et note quelle écriture de 1 passe à tort. Rétablis le contrôle. Arrête aussi dev pour reconnaître une erreur de connexion, relance-le et retrouve trois réussites. Si tu conserves ta mission 2, adapte le cas absent à 3.',
      question:
          'Le test de la mission trouvée reçoit 200 mais un titre incorrect. Que se passe-t-il ?',
      answers: [
        'Il réussit forcément, car seul le statut est lu.',
        'L’assertion sur le JSON échoue même si l’assertion sur 200 réussit.',
        'Le lanceur modifie le serveur pour corriger lui-même le titre.',
      ],
      correct: 1,
      feedback:
          'Les attentes portent séparément sur le statut et sur le corps décodé. Une réponse réussie au niveau HTTP peut contenir une donnée erronée et doit alors faire échouer le test.',
      documentTopics: [
        'nodejs-manual-b052e451e4ebfba2666d',
        'nodejs-manual-b052e451e4ebfba2666d-20',
        'nodejs-manual-ce6f42cc85505d126552-17',
        'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
      ],
    ),
  ],
  'django': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Django',
      language: 'Python',
      explanation:
          r'''Django est une boîte à outils Python pour créer des sites web. Un programme est une suite d'instructions exécutées par l'ordinateur ; Python est le langage dans lequel nous les écrirons. Django aide ce programme à recevoir une demande de page et à préparer sa réponse. Tu vas construire un petit tableau de missions. Tu peux partir de zéro : nous reprendrons ici les fichiers, le terminal, les valeurs et les fonctions Python, puis le navigateur et le HTML. Reproduis chaque exemple et vérifie son résultat avant de poursuivre. La base de données viendra après une première page qui fonctionne, lorsque tu sauras déjà comment elle est produite.''',
      example: r'''print("Bienvenue au bureau des missions !")''',
      walkthrough:
          r'''print est une fonction fournie par Python : elle affiche une valeur dans la sortie du programme. Les parenthèses contiennent ce qu'on lui demande d'afficher. Les guillemets délimitent une chaîne, c'est-à-dire du texte ; ils ne font pas partie du message affiché. Ce premier programme ne lance pas encore de site. Il permet de vérifier que Python exécute bien une instruction. L'étape suivante indique où écrire cette ligne et comment la lancer.''',
      task:
          'Invente le message du bureau des missions et repère le texte que tu peux modifier sans changer l’instruction.',
      question: 'Quel est le rôle de Python dans un projet Django ?',
      answers: [
        'C’est le langage des instructions du programme serveur.',
        'C’est le nom d’une balise HTML.',
        'C’est le navigateur du visiteur.',
      ],
      correct: 0,
      feedback:
          'Django est écrit et utilisé en Python. Nous allons apprendre les instructions nécessaires avant de construire le site avec cette boîte à outils.',
      documentTopics: [
        'django-manual-bd99cb4eadd62ed4daa2',
        'django-manual-f81064c65fc46dd90da3',
        'python-2022/introduction',
      ],
    ),
    FoundationTopic(
      id: 'terminal-fichiers',
      title: 'Préparer son fichier et lire les commandes du terminal',
      language: 'PowerShell',
      explanation:
          r'''L'éditeur sert à écrire du texte ; le terminal reçoit les commandes qui lanceront les programmes. Installe un éditeur comme VS Code, crée un dossier club-django et ouvre-le avec Fichier > Ouvrir le dossier. Crée bonjour.py, recopie le print de l'introduction puis enregistre en UTF-8. Affiche les extensions de fichiers sous Windows pour vérifier que le nom ne finit pas par .py.txt. Ouvre Terminal > Nouveau terminal ; sur Windows, choisis PowerShell dans son sélecteur. Le dossier courant est celui où une commande cherchera bonjour.py si tu ne fournis pas son chemin complet. Vérifions cet emplacement avant d'installer Python.''',
      example: r'''Get-Location
Get-ChildItem''',
      walkthrough:
          r'''Entre la première commande, appuie sur Entrée et lis le chemin de club-django. La seconde liste son contenu : bonjour.py doit y apparaître. L'invite, souvent PS suivi d'un chemin et de >, est déjà affichée par le terminal ; ne la recopie pas. Sur macOS ou Linux, pwd montre le dossier courant et ls ses fichiers. cd suivi d'un chemin entre guillemets change ce dossier dans ces terminaux. Une ligne de commande choisit un programme, puis ses arguments séparés par des espaces. Notre prochain appel utilisera Python pour lire le fichier ; les instructions print restent dans bonjour.py.''',
      task:
          'Affiche le dossier courant et retrouve bonjour.py dans la liste, puis identifie où vont le print et les commandes.',
      question:
          'Le terminal affiche déjà PS puis un chemin avant le curseur. Que faut-il recopier ?',
      answers: [
        'L’invite et toute la sortie précédente.',
        'Seulement la commande proposée, puis Entrée.',
        'Les balises HTML dans le nom du dossier.',
      ],
      correct: 1,
      feedback:
          'L’invite indique que le terminal attend une commande. Tu saisis uniquement cette commande ; sa sortie apparaît ensuite et le retour de l’invite permet l’appel suivant.',
      documentTopics: [
        'html-css-2020/editeur',
        'django-manual-cd39f880be26100463ff',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer Python et exécuter son premier fichier',
      language: 'PowerShell',
      explanation:
          r'''Installe Python 3.12 depuis python.org. Sous Windows, garde le lanceur Python et l'option qui ajoute Python au PATH si elle est proposée : PATH est la liste des dossiers où le terminal cherche ses programmes. Reprends bonjour.py et le terminal de club-django préparés à l'étape précédente. Le suffixe .py indique un fichier Python ; ce fichier contient du texte, pas un document de traitement de texte. Vérifie la version avec la première commande, puis lance ton fichier avec la seconde. Le message doit apparaître dans le terminal et l'invite revenir. Tu disposes alors d'un atelier pour comprendre Python avant d'installer Django.''',
      example: r'''py -3.12 --version
py -3.12 bonjour.py''',
      walkthrough:
          r'''Ces commandes vont dans le terminal, tandis que print(...) reste dans bonjour.py. Sur Windows, py -3.12 choisit le Python 3.12 installé, même si un autre Python est présent ; --version vérifie ce choix. La deuxième commande exécute le fichier du dossier courant. Sur macOS ou Linux, utilise python3.12 à la place de py -3.12. Si le fichier est introuvable, ouvre d'abord club-django dans l'éditeur ou utilise cd suivi de son chemin entre guillemets. Si Python 3.12 est introuvable, termine son installation puis rouvre le terminal. Enregistre avant chaque exécution.''',
      task:
          'Fais afficher deux lignes de bienvenue et vérifie que leur ordre correspond à celui du fichier.',
      question: 'Où écrire print("Bonjour") ?',
      answers: [
        'Dans la barre d’adresse du navigateur.',
        'Dans le fichier bonjour.py ouvert dans l’éditeur.',
        'Dans le nom du dossier uniquement.',
      ],
      correct: 1,
      feedback:
          'Le fichier contient les instructions Python. Le terminal sert ensuite à demander à Python d’exécuter ce fichier.',
      documentTopics: [
        'django-manual-34edffea94be8fefc47e',
        'python-2022/introduction',
      ],
    ),
    FoundationTopic(
      id: 'python-valeurs',
      title: 'Donner des noms aux données en Python',
      language: 'Python',
      explanation:
          r'''Python manipule des valeurs de plusieurs sortes : du texte entre guillemets, des nombres et des booléens True ou False. Une variable donne un nom à une valeur ; le signe = affecte la valeur de droite au nom de gauche. Pour préparer le site, nous avons aussi besoin de collections. Une liste range plusieurs valeurs dans un ordre, entre crochets. Un dictionnaire associe des clés à des valeurs, entre accolades. Ces formes reviendront dans les routes et dans les informations envoyées à une page. Essaie l'exemple dans bonjour.py : pour l'instant, affiche les résultats dans le terminal et prends le temps de distinguer chaque forme.''',
      example: r'''titre = "Chasse aux lucioles"
places = 6
ouverte = True
missions = ["Forêt", "Jardin"]
contexte = {"titre": titre, "places": places}
print(places - 2)
print(missions[0])
print(contexte["titre"])''',
      walkthrough:
          r'''titre nomme une chaîne, places un entier et ouverte un booléen. - soustrait deux à six, donc le premier affichage vaut 4. missions contient deux chaînes ; l'indice 0 lit la première. contexte utilise les clés textuelles titre et places ; les deux-points relient chaque clé à sa valeur et les virgules séparent les entrées. contexte["titre"] lit une entrée par son nom. Les mêmes crochets servent donc ici à accéder soit par indice, soit par clé, selon la collection.''',
      task:
          'Ajoute une mission « Montagne » et affiche le nombre de places restantes pour deux nouveaux inscrits.',
      question: 'Quelle valeur contient contexte["titre"] dans cet exemple ?',
      answers: [
        'Le texte « Chasse aux lucioles ».',
        'Le nombre 0.',
        'La liste complète des missions.',
      ],
      correct: 0,
      feedback:
          'Le dictionnaire associe la clé titre à la valeur de la variable titre. Lire cette clé fournit donc le nom de la mission.',
      documentTopics: [
        'python-2022/types',
        'python-2022/variables',
        'python-2022-p0008',
        'python-2022/listes',
        'python-2022/dictionnaires',
      ],
    ),
    FoundationTopic(
      id: 'python-erreurs',
      title: 'Lire un diagnostic et corriger un premier programme Python',
      language: 'Python',
      explanation:
          r'''Une erreur est une observation à examiner. Python peut refuser la forme du programme avec SyntaxError ou rencontrer une valeur impossible à utiliser pendant l'exécution. NameError indique notamment un nom inconnu. Remplace bonjour.py par l'exemple, enregistre puis lance py -3.12 bonjour.py sous Windows, ou python3.12 bonjour.py sur macOS ou Linux. La sortie normale est 3. Nous allons changer une seule chose pour produire une erreur, lire son nom et son emplacement, puis revenir à un programme qui fonctionne. Ce geste servira plus tard lorsque plusieurs fichiers Django appelleront les fonctions les uns des autres.''',
      example: r'''places = 3
print(places)''',
      walkthrough:
          r'''Remplace seulement print(places) par print(place), enregistre et relance. Le message se termine par NameError : place n'a pas été défini, contrairement à places. Au-dessus, le nom du fichier et le numéro de ligne indiquent où l'exécution s'est arrêtée. Rétablis places et observe à nouveau 3. Retire ensuite la parenthèse fermante de print(places) : SyntaxError signale une forme incomplète avant de lancer le fichier. L'emplacement signalé est celui de la détection ; le caractère manquant peut se trouver juste avant. Rétablis enfin la parenthèse et vérifie le résultat.''',
      task:
          'Compare l’erreur de nom et l’erreur de parenthèse, puis restaure le programme et retrouve la sortie 3.',
      question:
          'La dernière ligne indique NameError pour place. Quelle correction correspond à cet exemple ?',
      answers: [
        'Réinstaller Django avant d’utiliser print.',
        'Changer le nom du navigateur.',
        'Lire la variable places déjà définie, avec son s.',
      ],
      correct: 2,
      feedback:
          'place et places sont deux noms différents. La variable définie est places ; rétablir ce nom corrige cette erreur sans changer Python ni installer Django.',
      documentTopics: [
        'python-manual-a3711a028bea8d4d847d',
        'python-manual-bb23d18ba8329bd50e89',
      ],
    ),
    FoundationTopic(
      id: 'python-conditions-boucles',
      title: 'Choisir un message et parcourir une liste Python',
      language: 'Python',
      explanation:
          r'''Avant de confier des données à une page, apprenons à les parcourir et à choisir un message. Une comparaison comme places > 0 donne un booléen : True si elle est vraie et False sinon. if exécute un bloc lorsque son test est vrai ; else fournit l'autre possibilité. Une boucle for répète un bloc pour chaque valeur d'une collection, ici une liste de noms. En Python, les deux-points annoncent un bloc et son indentation indique ce qui lui appartient. Remplace bonjour.py par l'exemple et lance-le avec la commande déjà utilisée. Tu peux vérifier ces mécanismes sans serveur : ils serviront aussi à comprendre les choix et les listes du site.''',
      example: r'''places = 2
if places > 0:
    print("Mission ouverte")
else:
    print("Équipe complète")

missions = ["Forêt", "Jardin"]
for mission in missions:
    print("À explorer :", mission)
print("Fin des annonces")''',
      walkthrough:
          r'''Deux places rendent le test vrai : seul « Mission ouverte » est affiché. if et else restent au même niveau et leurs print sont décalés de quatre espaces. for donne successivement Forêt puis Jardin au nom mission ; son print est exécuté deux fois. Le dernier print revient au bord gauche : il s'exécute une fois après la boucle. = affecte une valeur, tandis que > compare et == testerait une égalité. Avec une liste vide [], la boucle ne produit aucune annonce.''',
      task:
          'Teste places à zéro, puis la liste vide : prédis les deux lignes qui restent avant de lancer le fichier.',
      question:
          'Avec places = 0 et missions = [], quels messages sont affichés ?',
      answers: [
        'Mission ouverte puis les deux missions.',
        'Équipe complète puis Fin des annonces.',
        'Aucun, car une liste vide arrête le programme.',
      ],
      correct: 1,
      feedback:
          '0 > 0 est faux : else produit « Équipe complète ». La liste vide ne répète pas le corps de for ; l’instruction après la boucle affiche toujours « Fin des annonces ».',
      documentTopics: [
        'python-manual-489975bd25fc5229e0c3',
        'python-manual-1cc9d0394fc5f9c25941',
        'python-2022/conditions',
        'python-2022/boucles',
      ],
    ),
    FoundationTopic(
      id: 'python-fonctions-imports',
      title: 'Définir une fonction et importer un outil Python',
      language: 'Python',
      explanation:
          r'''Une fonction rassemble un travail sous un nom pour pouvoir l'appeler plusieurs fois. Elle reçoit des paramètres, puis return renvoie un résultat. En Python, les deux-points annoncent son bloc et l'indentation, généralement quatre espaces, indique les instructions qui lui appartiennent. Un module est un fichier ou un ensemble de code réutilisable. import rend ses outils disponibles sans les recopier. Nous allons importer ceil, qui arrondit vers l'entier supérieur, pour répartir des joueurs par équipes de trois. Ces mécanismes réapparaîtront dans les vues Django : elles recevront une requête et renverront une réponse. Comprendre cet exemple suffit à préparer leur forme générale.''',
      example: r'''from math import ceil

def equipes(joueurs):
    return ceil(joueurs / 3)

print(equipes(7))''',
      walkthrough:
          r'''from math import ceil récupère une fonction du module math fourni avec Python. def définit equipes ; joueurs est son paramètre. Le corps est indenté après les deux-points. / calcule une division et ceil arrondit son résultat vers le haut. equipes(7) renvoie donc 3 : deux équipes ne suffiraient pas. Définir equipes ne calcule rien à lui seul ; l'appel entre parenthèses déclenche le travail. print affiche ensuite le résultat renvoyé par return.''',
      task:
          'Prédis le nombre d’équipes pour six puis huit joueurs, puis vérifie avec deux appels.',
      question: 'Qu’est-ce qui indique le corps d’une fonction Python ?',
      answers: [
        'Une balise HTML fermante.',
        'Des points-virgules obligatoires.',
        'Les lignes indentées après les deux-points.',
      ],
      correct: 2,
      feedback:
          'En Python, l’indentation délimite les blocs. Les instructions indentées après def appartiennent à la fonction.',
      documentTopics: [
        'python-manual-c552e6bf55f91d542ed5',
        'python-2022/fonctions',
        'python-2022/modules',
        'python-2022-p0063',
      ],
    ),
    FoundationTopic(
      id: 'python-arguments',
      title: 'Reconnaître les arguments nommés d’un appel Python',
      language: 'Python',
      explanation:
          r'''Une fonction peut recevoir ses arguments dans l'ordre, ou par leur nom. Le nom écrit dans l'appel indique alors quel paramètre reçoit la valeur. Un paramètre peut aussi avoir une valeur par défaut : elle sera utilisée si l'appel ne fournit rien pour lui. Django utilise souvent ces deux formes ensemble, par exemple un chemin et une vue dans l'ordre, puis name pour donner un nom à une route. Essayons d'abord une fonction ordinaire dans bonjour.py. À l'intérieur des parenthèses d'appel, nom="Mina" transmet un argument nommé ; ce n'est ni un test d'égalité ni une nouvelle variable créée hors de la fonction.''',
      example: r'''def annoncer(nom, lieu="jardin"):
    return nom + " explore le " + lieu

print(annoncer("Mina"))
print(annoncer(lieu="bois", nom="Léo"))''',
      walkthrough:
          r'''nom est obligatoire ; lieu possède la valeur par défaut "jardin". Le premier appel fournit Mina au premier paramètre et garde jardin pour le second. Le deuxième associe explicitement bois à lieu et Léo à nom : l'ordre de ces deux arguments nommés n'a pas d'importance. + assemble ici les chaînes. return renvoie les phrases, puis print les affiche. Dans un même appel, place les arguments ordinaires avant les arguments nommés, comme annoncer("Mina", lieu="bois").''',
      task:
          'Appelle annoncer avec ton personnage dans le lieu par défaut, puis dans un lieu fourni par son nom.',
      question: 'Que renvoie annoncer("Mina", lieu="bois") ?',
      answers: [
        'Mina explore le bois',
        'Mina explore le jardin',
        'Une comparaison entre Mina et bois',
      ],
      correct: 0,
      feedback:
          'Mina est transmis au paramètre nom par sa position. lieu="bois" remplace explicitement la valeur par défaut pour cet appel, donc la phrase mentionne le bois.',
      documentTopics: [
        'python-manual-4a3598afb1d57ee37a2e',
        'python-manual-998e0073e7ed1777cf04',
        'python-2022/fonctions',
      ],
    ),
    FoundationTopic(
      id: 'python-classes',
      title: 'Créer des objets Python à partir d’une classe',
      language: 'Python',
      explanation:
          r'''Une classe décrit des objets qui partagent une organisation et des comportements. Un objet concret créé à partir de cette définition est une instance. Ses attributs conservent ses données et ses méthodes sont des fonctions qui travaillent sur cette instance. Django représente notamment ses réponses et ses enregistrements par des objets ; apprenons cette forme avec une simple carte de mission. Remplace bonjour.py par l'exemple et lance-le comme précédemment. Aucune installation Django n'est nécessaire. Deux cartes peuvent posséder des titres différents tout en partageant la même méthode pour préparer leur annonce.''',
      example: r'''class Carte:
    def __init__(self, titre):
        self.titre = titre

    def annonce(self):
        return "Mission : " + self.titre

foret = Carte("Forêt")
jardin = Carte("Jardin")
print(foret.annonce())
print(jardin.titre)''',
      walkthrough:
          r'''class définit Carte et son bloc contient deux méthodes. Quand Carte("Forêt") crée une instance, Python appelle __init__ pour la préparer ; titre reçoit Forêt. self représente l'instance en cours et self.titre mémorise sa donnée. Le point dans foret.annonce() appelle sa méthode ; Python lui fournit self automatiquement. jardin.titre lit l'attribut de l'autre instance. Les deux affichages sont « Mission : Forêt » puis « Jardin ». Les doubles traits de soulignement de __init__ font partie de ce nom spécial.''',
      task:
          'Crée une troisième Carte, affiche son annonce et vérifie que les titres des deux autres restent distincts.',
      question:
          'Pourquoi jardin.titre vaut-il Jardin alors que foret.titre vaut Forêt ?',
      answers: [
        'Chaque appel à print change tous les titres.',
        'Carte impose toujours le même titre à toutes les instances.',
        'Chaque instance conserve son propre attribut titre.',
      ],
      correct: 2,
      feedback:
          'self.titre est affecté sur l’instance qui est en cours de création. foret et jardin sont deux objets distincts construits avec la même définition de classe.',
      documentTopics: [
        'python-manual-ad928cc177aedd24feae',
        'python-manual-836a7e1f096921c8026c',
        'python-manual-dcfc716fab2aa4a609b6',
        'python-2022/classes',
      ],
    ),
    FoundationTopic(
      id: 'web-html-http',
      title: 'Comprendre une demande de page et lire du HTML',
      language: 'HTML',
      explanation:
          r'''Un navigateur, comme Firefox ou Chrome, affiche des pages. Un serveur est un programme qui attend des demandes ; une requête HTTP est une de ces demandes. Lorsque tu ouvres une adresse, le navigateur demande un chemin et le serveur renvoie une réponse avec un contenu et un statut. Le contenu est souvent du HTML. Ses balises donnent un rôle au texte : h1 est un titre, p un paragraphe et a un lien. Crée accueil.html dans ton dossier et ouvre-le par double-clic pour découvrir une page statique. Django servira bientôt une page par HTTP au lieu de simplement ouvrir ce fichier sur ton disque.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Missions</title></head>
<body>
  <h1>Le bureau des missions</h1>
  <p>Bienvenue dans la forêt des lucioles.</p>
  <a href="https://example.org">Visiter une autre page</a>
</body>
</html>''',
      walkthrough:
          r'''html englobe la page ; lang est un attribut qui indique sa langue. head contient des informations comme title, le nom de l'onglet, et l'encodage des accents. body contient le visible. Les fermetures commencent par / ; meta n'en a pas. href donne la destination du lien. En cliquant, le navigateur contacte un autre serveur. Le code HTML organise l'affichage, tandis que les fonctions Python du futur serveur fabriqueront la réponse qui le transporte.''',
      task:
          'Remplace le titre et le paragraphe, puis distingue oralement le fichier, le navigateur et le serveur à venir.',
      question:
          'Que fait le navigateur lorsqu’il demande une page à un serveur ?',
      answers: [
        'Il envoie une requête et reçoit une réponse.',
        'Il exécute automatiquement tout Python du serveur.',
        'Il crée toujours une base de données.',
      ],
      correct: 0,
      feedback:
          'Le navigateur envoie une requête HTTP. Le serveur produit une réponse, dont le HTML peut ensuite être affiché par le navigateur.',
      documentTopics: [
        'django-manual-11d99a0fb6ee5ee27455',
        'django-manual-5447f2dd913cf42f6bfc',
        'mdn-html-54db25939eaf3a82c816',
        'html-css-2020/balises',
        'html-css-2020/structure',
        'html-css-2020-p0035',
      ],
    ),
    FoundationTopic(
      id: 'environnement-virtuel',
      title: 'Isoler les outils du projet et installer Django',
      language: 'PowerShell',
      explanation:
          r'''Une bibliothèque est du code déjà écrit qu'un programme peut utiliser. Django en est une et pip permet de l'installer. Pour que notre atelier garde ses propres bibliothèques, créons un environnement virtuel dans le dossier .venv. Il contient un Python associé aux dépendances de ce projet, ce qui évite de mélanger plusieurs ateliers. Dans le terminal ouvert sur club-django, lance les commandes Windows de l'exemple. Nous utiliserons ensuite ce même exécutable à chaque commande Django. Sur macOS ou Linux, crée l'environnement avec python3.12 -m venv .venv et remplace le chemin Windows par .venv/bin/python. Cette méthode ne nécessite pas d'activer l'environnement dans le terminal.''',
      example: r'''py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install "Django>=5.2,<5.3"
.\.venv\Scripts\python.exe -m django --version''',
      walkthrough:
          r'''-m demande à Python d'exécuter un module comme un programme. venv crée le dossier .venv, puis son python.exe exécute pip. L'intervalle entre guillemets choisit Django 5.2 avec ses correctifs, en restant sous 5.3. La dernière commande vérifie la version installée dans cet environnement. Tape une ligne à la fois et attends son résultat. Par la suite, le mot « Python du projet » désignera ce chemin complet, à utiliser depuis le dossier club-django.''',
      task:
          'Vérifie que Django annonce une version 5.2, puis retrouve le dossier .venv dans ton atelier.',
      question:
          'Pourquoi utiliser le Python situé dans .venv pour installer puis lancer Django ?',
      answers: [
        'Pour renommer automatiquement le navigateur.',
        'Pour garder les bibliothèques liées au même environnement de projet.',
        'Pour supprimer tous les autres fichiers Python.',
      ],
      correct: 1,
      feedback:
          'Le même exécutable utilise les dépendances de l’environnement virtuel. Installer avec un autre Python pourrait rendre Django introuvable lors du lancement.',
      documentTopics: [
        'python-manual-adcb95517f01dcfd321a',
        'django-manual-1a8c93b230fa19271bd9',
      ],
    ),
    FoundationTopic(
      id: 'projet',
      title: 'Créer le projet et reconnaître ses fichiers',
      language: 'PowerShell',
      explanation:
          r'''Un projet Django rassemble les réglages d'un site et les applications qui le composent. Générons sa structure dans club-django avec le Python du projet. startproject crée manage.py et un dossier config. manage.py sert à donner des commandes à ce site ; config/settings.py contient les réglages et config/urls.py choisira les routes. Le point final de la première commande signifie « dans le dossier courant ». Lance ensuite le serveur de développement et ouvre http://127.0.0.1:8000. Une page de bienvenue confirme que le programme répond par HTTP. Garde le terminal ouvert et réserve ce serveur à l'atelier local ; nous allons maintenant remplacer l'accueil par notre propre contenu.''',
      example: r'''.\.venv\Scripts\python.exe -m django startproject config .
.\.venv\Scripts\python.exe manage.py runserver''',
      walkthrough:
          r'''startproject se lance une fois dans ce dossier : pour reprendre le travail plus tard, garde les fichiers générés et relance seulement manage.py runserver. 127.0.0.1 désigne l'ordinateur local et 8000 son port. Si ce port est occupé, ajoute 8001 après runserver et utilise ce numéro dans toutes les adresses du cours. Sur macOS ou Linux, remplace le chemin Python par .venv/bin/python. Le message de migrations non appliquées concerne une base que nous préparerons plus tard. Ctrl+C rend l'invite du terminal ; tu peux aussi ouvrir un second terminal dans club-django pour une autre commande. Une erreur de connexion du navigateur indique que le serveur n'a pas répondu : vérifie sa sortie et son adresse.''',
      task:
          'Affiche la page de bienvenue et repère manage.py, settings.py et urls.py dans l’éditeur.',
      question: 'Quel fichier contient les réglages du projet généré ?',
      answers: ['bonjour.py', 'config/settings.py', 'accueil.html'],
      correct: 1,
      feedback:
          'config/settings.py contient les réglages du site. manage.py lance des commandes et config/urls.py décrit les routes du projet.',
      documentTopics: [
        'django-manual-cd39f880be26100463ff',
        'django-manual-59a53d1fceefa3204bcf',
      ],
    ),
    FoundationTopic(
      id: 'application',
      title: 'Ajouter une application qui gère les missions',
      language: 'PowerShell',
      explanation:
          r'''Une application Django regroupe une fonctionnalité du site, par exemple les missions ou un carnet d'inscriptions. Le projet fournit le cadre commun ; l'application contient son propre code. Arrête le serveur ou ouvre un deuxième terminal dans club-django, puis lance startapp avec le Python du projet. Un dossier missions apparaît. views.py contiendra les fonctions qui répondent aux demandes et models.py décrira plus tard les données à conserver. Enregistre ensuite cette application dans INSTALLED_APPS, une liste déjà présente dans config/settings.py. Cette inscription sera notamment nécessaire pour retrouver ses gabarits et gérer ses données. Nous avançons ainsi d'un site vide vers une fonctionnalité identifiable.''',
      example: r'''.\.venv\Scripts\python.exe manage.py startapp missions''',
      walkthrough:
          r'''La commande de l'exemple va au terminal et ne se lance qu'une fois pour créer missions. Ouvre ensuite config/settings.py dans l'éditeur et retrouve INSTALLED_APPS = [. À l'intérieur de ses crochets, ajoute une ligne contenant "missions.apps.MissionsConfig", avec ses guillemets et sa virgule finale. Conserve toutes les entrées existantes. Les points décrivent le chemin Python vers la classe de configuration générée ; la virgule sépare les entrées de la liste. Dans les futurs exemples Python, une ligne commençant par # est un commentaire explicatif. Sur macOS ou Linux, remplace seulement le chemin de l'exécutable par .venv/bin/python.''',
      task:
          'Crée l’application missions et retrouve ses fichiers views.py, models.py et apps.py.',
      question:
          'Quelle différence distingue le projet de l’application missions ?',
      answers: [
        'L’application est obligatoirement un autre ordinateur.',
        'Le projet ne contient jamais de réglages.',
        'Le projet fournit les réglages communs et l’application regroupe une fonctionnalité.',
      ],
      correct: 2,
      feedback:
          'Un projet rassemble réglages et applications. missions est une application dédiée à une fonction du site, et peut ensuite posséder ses vues, gabarits et modèles.',
      documentTopics: [
        'django-manual-451efab04968d3582810',
        'django-manual-d64013cd23ae50dca5a3',
      ],
    ),
    FoundationTopic(
      id: 'vue',
      title: 'Écrire une vue qui renvoie une réponse',
      language: 'Python',
      explanation:
          r'''Une vue Django est une fonction Python appelée pour traiter une requête. Son paramètre request représente la demande reçue ; elle doit renvoyer une réponse. Nous allons d'abord construire cette réponse directement avec HttpResponse, un outil importé depuis Django. Remplace le contenu de missions/views.py par l'exemple. Le HTML se trouve ici dans une chaîne Python : Django l'envoie comme contenu de la réponse et le navigateur l'interprète. Définir la vue ne lui donne pas encore une adresse. À l'étape suivante, une route reliera un chemin à cette fonction ; cela permettra de tester exactement le trajet entre demande, traitement et affichage.''',
      example: r'''# missions/views.py
from django.http import HttpResponse

def accueil(request):
    return HttpResponse("<h1>Le bureau des missions</h1><p>La forêt t’attend.</p>")''',
      walkthrough:
          r'''from django.http import HttpResponse récupère le constructeur de réponse. def accueil(request) définit notre fonction avec son paramètre. Django fournira request lors de l'appel ; nous n'avons pas encore besoin de le lire. L'instruction indentée crée la réponse avec une chaîne contenant h1 et p, puis return la rend à Django. Les guillemets entourent tout le contenu HTML. Cette forme réutilise les notions de fonction, import et chaîne déjà testées dans le terminal.''',
      task:
          'Prépare dans la réponse un titre et une description de ta première mission, sans ajouter de base de données.',
      question: 'Que doit renvoyer cette vue pour que Django puisse répondre ?',
      answers: [
        'Un objet de réponse comme HttpResponse.',
        'Uniquement le nom du dossier .venv.',
        'Le terminal lui-même.',
      ],
      correct: 0,
      feedback:
          'La vue construit et renvoie une réponse. Django peut alors l’envoyer au navigateur ; la route précisera quand appeler cette vue.',
      documentTopics: [
        'django-manual-11d99a0fb6ee5ee27455',
        'django-manual-5447f2dd913cf42f6bfc',
      ],
    ),
    FoundationTopic(
      id: 'route',
      title: 'Relier une adresse à la vue',
      language: 'Python',
      explanation:
          r'''Une route associe un chemin demandé à une vue. Dans config/urls.py, Django lit la liste urlpatterns pour choisir la fonction à appeler. Pour ce premier trajet, remplace ce fichier par l'exemple. Le chemin "" correspond à la racine du site, donc à http://127.0.0.1:8000/. Relance runserver si nécessaire, puis ouvre cette adresse. Django reconnaît la route, appelle accueil avec la requête et envoie sa réponse avec le statut 200, qui signifie ici réussite. Une adresse comme /inconnue/ reçoit le statut 404, page introuvable : le serveur a bien répondu, mais aucune route ne correspond. La route admin générée a été retirée par ce remplacement ; nous ne l'utilisons pas dans cet atelier.''',
      example: r'''# config/urls.py
from django.urls import path
from missions.views import accueil

urlpatterns = [
    path("", accueil, name="accueil"),
]''',
      walkthrough:
          r'''path est une fonction importée de Django. Le second import récupère accueil dans missions/views.py ; les points séparent les morceaux de ce chemin Python. urlpatterns est une liste entre crochets. path reçoit le chemin, la fonction et un nom de route. accueil est fourni sans parenthèses : Django l'appellera au bon moment. name="accueil" donne un nom interne réutilisable. Le chemin de path ne commence pas par / : la racine est ici représentée par une chaîne vide.''',
      task:
          'Affiche l’accueil puis essaie /inconnue/ pour comparer une route trouvée et une route absente.',
      question: 'Pourquoi écrire accueil sans parenthèses dans path ?',
      answers: [
        'Pour transformer accueil en texte.',
        'Pour transmettre la fonction que Django appellera pour une requête.',
        'Pour supprimer l’import Python.',
      ],
      correct: 1,
      feedback:
          'La route conserve la fonction de vue. Elle ne doit pas l’exécuter pendant le chargement de la configuration : Django l’appelle lorsqu’une requête correspond.',
      documentTopics: [
        'django-manual-11d99a0fb6ee5ee27455',
        'django-manual-cd39f880be26100463ff',
      ],
    ),
    FoundationTopic(
      id: 'gabarit',
      title: 'Séparer la page HTML avec un gabarit',
      language: 'Python',
      explanation:
          r'''Un gabarit est un fichier HTML contenant des emplacements pour des données. Il évite de conserver toute la page dans une chaîne Python. Crée les dossiers missions/templates/missions, puis accueil.html à l'intérieur. Écris-y <h1>{{ titre }}</h1><p>Mission ouverte.</p>. Les doubles accolades indiquent une donnée à insérer. Remplace ensuite missions/views.py par l'exemple. render charge le gabarit, lui transmet un dictionnaire de données et produit une réponse. L'application inscrite dans INSTALLED_APPS permet à Django de trouver son dossier templates. La route reste celle déjà créée : seul le travail de la vue change. Tu peux modifier le texte HTML sans réécrire la logique Python.''',
      example: r'''# missions/views.py
from django.shortcuts import render

def accueil(request):
    contexte = {"titre": "La forêt des lucioles"}
    return render(request, "missions/accueil.html", contexte)''',
      walkthrough:
          r'''render vient de django.shortcuts. Il reçoit la requête, le nom du gabarit et le dictionnaire contexte. La clé "titre" correspond au nom dans {{ titre }} dans accueil.html. Le chemin est relatif à templates, donc "missions/accueil.html" : le premier missions est l'application et le second évite de confondre ses gabarits avec ceux d'une autre. Consulte la page par http://127.0.0.1:8000/ avec runserver actif ; un double-clic sur le fichier du gabarit n'exécute pas Django. L'échappement transforme les caractères spéciaux des données pour les afficher comme texte HTML : < devient par exemple &lt; dans la réponse. Si TemplateDoesNotExist apparaît, vérifie le chemin et l'inscription de l'application.''',
      task:
          'Ajoute une clé lieu au contexte et un paragraphe <p>Rendez-vous : {{ lieu }}</p> dans le gabarit.',
      question: 'Où doit se trouver accueil.html avec cette organisation ?',
      answers: [
        'Dans .venv uniquement.',
        'À côté du programme du navigateur.',
        'Dans missions/templates/missions/accueil.html.',
      ],
      correct: 2,
      feedback:
          'Le chargeur cherche dans templates des applications installées. Le nom missions/accueil.html désigne ensuite le sous-dossier missions et son fichier.',
      documentTopics: [
        'django-manual-5447f2dd913cf42f6bfc',
        'django-manual-2f9ca8feaecd2d7a7f6c',
        'django-manual-4ce68e78eec7ef93e334',
        'django-manual-451efab04968d3582810',
      ],
    ),
    FoundationTopic(
      id: 'modele-orm',
      title: 'Comprendre un modèle avant de conserver une mission',
      language: 'Python',
      explanation:
          r'''Jusqu'ici, nos données venaient du code. Une base de données conserve des enregistrements quand le serveur s'arrête. Une table regroupe des lignes de même forme ; un champ décrit une information de chaque ligne. Django utilise un modèle Python pour décrire cette forme. class Mission(models.Model) crée une classe qui hérite de Model : elle reprend ses capacités au lieu de tout réécrire. L'ORM traduit ensuite les opérations sur les objets Python en opérations dans la base. Remplace missions/models.py par l'exemple. Cette étape ne crée encore aucune ligne : les prochaines prépareront la table puis ajouteront un enregistrement. Le projet utilise SQLite, une base conservée dans le fichier local db.sqlite3.''',
      example: r'''# missions/models.py
from django.db import models

class Mission(models.Model):
    titre = models.CharField(max_length=100)''',
      walkthrough:
          r'''models est le module importé depuis django.db. Les parenthèses après le nom de la classe indiquent ici son parent Model ; ce n'est pas un appel qui crée une mission. titre est une définition de champ. models.CharField construit un champ textuel et l'argument nommé max_length=100 précise sa longueur maximale. Cette règle décrit le modèle ; enregistrer le fichier ne crée pas encore sa table. Les données venant d'un formulaire demanderont aussi une validation explicite : save ou create ne valident pas automatiquement tous les champs.''',
      task:
          'Écris le modèle Mission, puis repère sa classe parente, son champ et la limite du titre.',
      question: 'Qu’as-tu défini en enregistrant ce fichier models.py ?',
      answers: [
        'La forme des données Mission, qui demandera encore une migration.',
        'Une mission déjà enregistrée avec son titre et son lieu.',
        'Le fichier HTML envoyé par toutes les routes.',
      ],
      correct: 0,
      feedback:
          'Le modèle définit la structure attendue des enregistrements. Il reste à préparer puis appliquer la migration avant de créer une ligne dans la table.',
      documentTopics: [
        'django-manual-d64013cd23ae50dca5a3',
        'django-manual-73630dd262995ddfc5e4',
        'django-manual-5f1c6192d87c0404955f',
        'django-manual-5447f2dd913cf42f6bfc',
      ],
    ),
    FoundationTopic(
      id: 'migrations',
      title: 'Préparer la table avant d’enregistrer une mission',
      language: 'PowerShell',
      explanation:
          r'''Une migration décrit un changement de structure à appliquer à la base, par exemple la création de la table des missions. makemigrations compare les modèles à leur historique et écrit ce changement dans un fichier Python sous missions/migrations. migrate applique ensuite les migrations encore manquantes dans db.sqlite3. Une migration ne crée donc pas notre première mission : elle prépare l'endroit où la conserver. Dans un terminal ouvert sur club-django, exécute les trois commandes de l'exemple avec le Python du projet. Arrête runserver avec Ctrl+C si tu utilises le même terminal. Conserve les fichiers de migration : ils font partie du projet au même titre que les modèles.''',
      example: r'''.\.venv\Scripts\python.exe manage.py makemigrations missions
.\.venv\Scripts\python.exe manage.py migrate
.\.venv\Scripts\python.exe manage.py showmigrations missions''',
      walkthrough:
          r'''Le dossier courant doit contenir manage.py. La première commande génère normalement 0001_initial.py et annonce Create model Mission. La deuxième prépare aussi les tables des applications Django installées. La troisième montre les migrations de missions : [X] indique que celle-ci est appliquée. Sur macOS ou Linux, remplace le chemin Windows par .venv/bin/python. « No changes detected » est normal si la migration existe déjà ; si aucune première migration n'est créée, vérifie l'enregistrement de models.py et l'entrée missions dans INSTALLED_APPS.''',
      task:
          'Applique la migration puis vérifie son indicateur [X] avec showmigrations, sans créer de mission pour le moment.',
      question:
          'Quelle commande applique réellement la nouvelle structure à la base ?',
      answers: [
        'makemigrations seulement, car il enregistre une description.',
        'migrate, qui exécute les changements encore manquants.',
        'showmigrations seulement, qui affiche leur état.',
      ],
      correct: 1,
      feedback:
          'makemigrations écrit les changements ; migrate les applique à la base et enregistre leur application. showmigrations permet ensuite de consulter cet état.',
      documentTopics: [
        'django-manual-73630dd262995ddfc5e4',
        'django-manual-d64013cd23ae50dca5a3',
      ],
    ),
    FoundationTopic(
      id: 'donnees-shell',
      title: 'Créer une mission puis la retrouver après fermeture',
      language: 'Python',
      explanation:
          r'''La table existe ; ajoutons une première ligne. Depuis club-django, lance .\.venv\Scripts\python.exe manage.py shell dans le terminal Windows, ou .venv/bin/python manage.py shell sur macOS ou Linux. Ce shell est une console Python qui connaît les réglages du site. Lorsque l'invite >>> apparaît, saisis les lignes de l'exemple une par une, sans recopier >>>. Mission.objects donne accès aux opérations de base. create construit et enregistre un objet ; count compte les lignes et get retrouve une ligne par sa clé. Une clé primaire, appelée pk par Django, identifie chaque enregistrement. Une simple création avec Carte ne sauvegardait rien ; ici, l'ORM écrit dans SQLite.''',
      example: r'''from missions.models import Mission

avant = Mission.objects.count()
mission = Mission.objects.create(titre="Explorer le jardin")
identifiant = mission.pk
print(Mission.objects.count() - avant)
print(identifiant)
print(Mission.objects.get(pk=identifiant).titre)''',
      walkthrough:
          r'''Le premier affichage vaut 1 : une ligne vient d'être ajoutée, quel que soit le nombre déjà présent. Note l'identifiant affiché, puis quitte le shell avec exit(). Rouvre-le avec la même commande, importe Mission et saisis Mission.objects.get(pk=TON_NUMERO).titre en remplaçant TON_NUMERO par le nombre noté, sans guillemets. Le titre doit être retrouvé. get échoue si la clé n'existe pas. Répéter create ajoute une autre ligne même si son titre est identique : il ne faut pas l'appeler à chaque visite de la page.''',
      task:
          'Ferme le shell puis retrouve la mission par sa clé dans un nouveau shell, sans appeler create une seconde fois.',
      question:
          'Tu rouvres le shell et répètes create avec le même titre. Que se passe-t-il ?',
      answers: [
        'La première mission est automatiquement remplacée.',
        'Une seconde ligne est ajoutée avec une autre clé primaire.',
        'Le titre est seulement affiché sans enregistrer de ligne.',
      ],
      correct: 1,
      feedback:
          'Le champ titre n’est pas déclaré unique. Chaque create ajoute ici une nouvelle ligne ; get avec la clé notée permet de lire la première sans en créer une autre.',
      documentTopics: [
        'django-manual-5f1c6192d87c0404955f',
        'django-manual-d64013cd23ae50dca5a3',
      ],
    ),
    FoundationTopic(
      id: 'liste-depuis-base',
      title: 'Transmettre les missions enregistrées au gabarit',
      language: 'Python',
      explanation:
          r'''Relions maintenant la base à la page déjà créée. Remplace missions/views.py par l'exemple. order_by demande une collection de missions rangées par titre : ce résultat, appelé QuerySet, peut être parcouru par le gabarit. Le dictionnaire contexte lui donne le nom missions. Cette étape prépare les données côté Python ; la prochaine ajoutera les éléments HTML pour les afficher. Il est utile de distinguer ces deux travaux : la vue choisit quelles données lire et le gabarit choisit comment les présenter. Une lecture ne doit pas créer un nouvel enregistrement chaque fois qu'une personne consulte la page.''',
      example: r'''# missions/views.py
from django.shortcuts import render
from .models import Mission

def accueil(request):
    contexte = {
        "titre": "Le bureau des missions",
        "missions": Mission.objects.order_by("titre"),
    }
    return render(request, "missions/accueil.html", contexte)''',
      walkthrough:
          r'''Le point de .models désigne le module models de la même application. order_by("titre") prépare la lecture dans l'ordre des titres sans créer de ligne. La clé "missions" rend cette collection accessible au gabarit, de la même manière que "titre" rend le titre accessible. render garde le chemin du fichier déjà utilisé, donc la route ne change pas. Relance runserver puis ouvre l'accueil pour vérifier qu'il répond toujours. La liste sera visible lorsque le gabarit utilisera sa nouvelle donnée à l'étape suivante.''',
      task:
          'Prépare la vue et repère les deux clés du contexte ; explique laquelle transporte la collection.',
      question:
          'Quel défaut créerait Mission.objects.create(...) dans accueil à la place de cette lecture ?',
      answers: [
        'Chaque demande ajouterait une ligne au lieu de simplement consulter les missions.',
        'Les données deviendraient automatiquement temporaires.',
        'Le navigateur pourrait exécuter le modèle Python lui-même.',
      ],
      correct: 0,
      feedback:
          'Une consultation doit ici lire les données déjà présentes. create écrit une ligne à chaque appel ; order_by construit la collection à lire et le gabarit la parcourt pour l’affichage.',
      documentTopics: [
        'django-manual-5447f2dd913cf42f6bfc',
        'django-manual-19b46dc9c09751e74e18',
        'django-manual-5f1c6192d87c0404955f',
      ],
    ),
    FoundationTopic(
      id: 'liste-gabarit',
      title: 'Afficher une liste et prévoir son état vide',
      language: 'HTML',
      explanation:
          r'''La vue transmet une collection nommée missions. Pour la parcourir, le gabarit utilise ses propres balises {% for ... %} et {% endfor %}. Elles ressemblent au for Python, mais appartiennent au langage de gabarit Django. À chaque tour, mission désigne un objet et {{ mission.titre }} insère son titre. Le bloc {% empty %} donne un message si la collection n'a aucune entrée. Remplace missions/templates/missions/accueil.html par le document complet de l'exemple puis actualise l'accueil avec runserver actif. Le navigateur reçoit les éléments HTML produits ; il ne doit pas voir les doubles accolades ni les balises de boucle.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>{{ titre }}</title></head>
<body>
  <h1>{{ titre }}</h1>
  <ul>
    {% for mission in missions %}
      <li>{{ mission.titre }}</li>
    {% empty %}
      <li>Aucune mission pour le moment.</li>
    {% endfor %}
  </ul>
</body>
</html>''',
      walkthrough:
          r'''ul est la liste HTML et chaque li une entrée. La boucle produit autant de li que de missions ; empty fournit une seule entrée de remplacement quand la collection est vide. endfor ferme l'ensemble de cette boucle. Django échappe les titres par défaut pour les insérer comme texte. Ajoute une mission depuis le shell puis actualise : elle apparaît sans modifier le fichier HTML. Pour observer l'état vide sans effacer tes lignes, remplace temporairement la valeur de "missions" dans le contexte par [], puis rétablis la lecture ORM.''',
      task:
          'Observe deux missions, teste le contexte avec une liste vide puis rétablis la collection venant de la base.',
      question:
          'Le contexte fournit missions: []. Que produit la boucle du gabarit ?',
      answers: [
        'Une erreur automatique parce que la liste est vide.',
        'Les missions de la visite précédente.',
        'Une entrée « Aucune mission pour le moment. ».',
      ],
      correct: 2,
      feedback:
          'Une collection vide ne produit aucun tour de for. Le bloc empty est alors utilisé et fournit le message de remplacement à l’intérieur de ul.',
      documentTopics: [
        'django-manual-5447f2dd913cf42f6bfc',
        'django-manual-19b46dc9c09751e74e18',
        'html-css-2020/structure',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Reprendre et diagnostiquer le tableau de missions local',
      language: 'PowerShell',
      explanation:
          r'''Rassemblons ce que tu as construit : config/urls.py dirige / vers accueil, missions/views.py lit Mission, missions/models.py décrit ses champs et missions/templates/missions/accueil.html affiche la collection. db.sqlite3 conserve les lignes et missions/migrations leur historique de structure. Le projet club-django reste sur ton ordinateur après l'arrêt du serveur. Pour reprendre, ouvre ce dossier contenant manage.py, garde le Python de .venv puis lance les commandes proposées. check cherche des problèmes courants de configuration ; showmigrations indique si la table a été préparée ; runserver permet ensuite d'observer le résultat dans un navigateur. Ces contrôles répondent à des questions différentes.''',
      example: r'''.\.venv\Scripts\python.exe manage.py check
.\.venv\Scripts\python.exe manage.py showmigrations missions
.\.venv\Scripts\python.exe manage.py runserver''',
      walkthrough:
          r'''Sur macOS ou Linux, utilise .venv/bin/python pour ces trois appels. Attends la fin des deux premiers avant de démarrer runserver. Dans le projet des étapes précédentes, check annonce normalement « System check identified no issues » et la migration initiale porte [X]. Ouvre http://127.0.0.1:8000/ puis actualise deux fois : les mêmes missions doivent rester visibles, sans doublon créé par les visites. Si le navigateur ne se connecte pas, regarde si runserver est actif et quel port il écoute. Une réponse 404 signifie que le serveur répond, mais que le chemin demandé n'a pas de route. Un gabarit absent renvoie vers le chemin templates ; « no such table » invite à vérifier migrate et le bon environnement. Ne supprime pas db.sqlite3 pour masquer ces erreurs.''',
      task:
          'Personnalise le titre du tableau, crée deux missions depuis le shell déjà appris, puis arrête et reprends le serveur : retrouve leurs titres, leurs clés et un nombre de lignes inchangé après actualisations.',
      question:
          'check ne signale aucune erreur, mais la page utilise un ancien titre fixe. Qu’a réellement vérifié check ?',
      answers: [
        'Que toutes les phrases de la page correspondent à ton intention.',
        'Que tous les visiteurs ont terminé une mission.',
        'Des problèmes courants de configuration ; le contenu et le comportement demandent encore des essais.',
      ],
      correct: 2,
      feedback:
          'check inspecte le projet selon les contrôles système de Django. Il ne compare pas la page à ton cahier des charges ; les visites et les tests de comportement complètent ce diagnostic.',
      documentTopics: [
        'django-manual-3d7a970c936d3f4ad72b',
        'django-manual-59a53d1fceefa3204bcf',
        'django-manual-73630dd262995ddfc5e4',
        'django-manual-5f1c6192d87c0404955f',
      ],
    ),
    FoundationTopic(
      id: 'tests-http',
      title: 'Vérifier automatiquement les réponses du projet Django',
      language: 'Python',
      explanation:
          r'''Un test exécute un cas connu et compare le résultat à une attente explicite. Remplace missions/tests.py par l'exemple. TestCase est une classe Django qui fournit des outils de vérification et isole les données de chaque test. Les méthodes dont le nom commence par test_ sont découvertes par le lanceur. self.client.get envoie une demande au vrai code de routage, de vue et de gabarit dans le processus de test ; aucun serveur runserver n'est nécessaire. Avec la configuration SQLite de ce cours, les tests utilisent une base distincte en mémoire. Les missions de ton atelier dans db.sqlite3 restent séparées. Le test du titre crée donc ses propres données avant de les consulter.''',
      example: r'''# missions/tests.py
from django.test import TestCase
from .models import Mission

class AccueilTests(TestCase):
    def test_liste_vide(self):
        reponse = self.client.get("/")
        self.assertContains(reponse, "Aucune mission pour le moment.")

    def test_titre_et_lecture_sans_creation(self):
        Mission.objects.create(titre="Capitaine <Mina>")
        avant = Mission.objects.count()
        reponse = self.client.get("/")
        self.assertContains(reponse, "Capitaine &lt;Mina&gt;")
        self.assertEqual(Mission.objects.count(), avant)

    def test_route_absente(self):
        reponse = self.client.get("/inconnue/")
        self.assertEqual(reponse.status_code, 404)''',
      walkthrough:
          r'''La classe hérite de TestCase comme Mission héritait de Model. self désigne l'instance de test et donne accès au client et aux assertions. assertContains vérifie ici une réponse 200 contenant le texte attendu ; assertEqual compare deux valeurs. &lt; et &gt; sont la représentation HTML attendue des chevrons du titre. Depuis club-django, lance .\.venv\Scripts\python.exe manage.py test missions --verbosity 2, ou .venv/bin/python manage.py test missions --verbosity 2 sur macOS ou Linux. Tu dois lire trois tests puis OK. Dans le test vide seulement, remplace la phrase attendue par « Introuvable dans cette page », relance et observe un échec signalant la méthode et l'attente. Rétablis la phrase et retrouve OK. Ces tests ne dessinent pas un écran et ne remplacent pas l'essai dans le navigateur.''',
      task:
          'Exécute les trois tests, provoque puis corrige l’attente erronée du cas vide. Relis ensuite ton tableau avec runserver et vérifie que ses missions locales sont conservées.',
      question:
          'Pourquoi le cas vide peut-il réussir alors que db.sqlite3 contient déjà deux missions ?',
      answers: [
        'TestCase utilise pour ces tests une base distincte, isolée des missions de l’atelier.',
        'La commande test efface obligatoirement db.sqlite3 avant chaque méthode.',
        'assertContains ignore le contenu de toutes les réponses.',
      ],
      correct: 0,
      feedback:
          'Le lanceur prépare une base de test séparée ; avec ces réglages SQLite elle est en mémoire. TestCase isole les méthodes. Les données du navigateur et celles du test ne sont donc pas les mêmes.',
      documentTopics: [
        'django-manual-d956511cb51f51c278cd',
        'django-manual-0762e376473118ca0956',
        'django-manual-e88207c92fa21072dffb',
        'django-manual-9b9ae5dad7aa54060094',
        'django-manual-42f957f34b888513b8a6',
      ],
    ),
    FoundationTopic(
      id: 'formulaire-validation',
      title: 'Valider un titre avec un formulaire Django',
      language: 'Python',
      explanation:
          r'''Le tableau lit ses missions depuis SQLite ; ajoutons une saisie contrôlée avant de lui permettre d'écrire. Crée missions/forms.py dans club-django avec l'exemple. Une classe Form décrit les champs reçus et leurs règles. Elle reste distincte de Model : Mission décrit le stockage, MissionForm décrit la demande de l'utilisateur. CharField attend du texte, refuse le vide par défaut et limite la longueur. strip=True retire les espaces aux extrémités avant ces contrôles. La méthode is_valid lance la validation ; cleaned_data expose ensuite les valeurs acceptées. Les messages explicites permettront de comprendre et de tester les refus sans dépendre de la langue installée du site.''',
      example: r'''# missions/forms.py
from django import forms

class MissionForm(forms.Form):
    titre = forms.CharField(
        label="Titre de la mission",
        max_length=100,
        strip=True,
        error_messages={
            "required": "Écris un titre.",
            "max_length": "Limite : 100 caractères.",
        },
    )''',
      walkthrough:
          r'''Comme pour le modèle, la classe hérite d'une classe fournie par Django, ici forms.Form. Les paramètres nommés règlent le champ ; error_messages est un dictionnaire qui associe un code de refus à un texte. Depuis club-django, lance .\.venv\Scripts\python.exe manage.py shell, ou .venv/bin/python manage.py shell sur macOS ou Linux. Saisis from missions.forms import MissionForm puis f = MissionForm({"titre": "  Explorer le jardin  "}), print(f.is_valid()) et print(f.cleaned_data). Tu dois lire True puis un dictionnaire contenant Explorer le jardin sans espaces extérieurs. Recrée f avec {"titre": "   "} : is_valid donne False et print(f.errors.as_text()) expose Écris un titre. Recommence avec {} puis {"titre": "x" * 101} ; * répète ici une chaîne 101 fois. Aucun de ces essais de formulaire n'écrit de mission.''',
      task:
          'Compare le titre normal, les espaces, la clé absente et 101 caractères. Essaie aussi exactement 100 caractères, qui doivent être acceptés. Quitte le shell avec exit().',
      question:
          'Après is_valid() égal à True, quelle donnée transmettre à la base ?',
      answers: [
        'La chaîne littérale "titre", quel que soit le texte saisi.',
        'La valeur titre de cleaned_data, qui a passé les règles du formulaire.',
        'Le contenu brut du formulaire sans vérifier ses erreurs.',
      ],
      correct: 1,
      feedback:
          'cleaned_data contient les valeurs normalisées et acceptées par les champs. Le modèle seul ne lançait pas automatiquement cette validation lors de create ; la vue devra appeler is_valid avant toute écriture.',
      documentTopics: [
        'django-manual-cca5e5cac65fe181bccd',
        'django-manual-54efd9f33c0c931077de',
      ],
    ),
    FoundationTopic(
      id: 'gabarit-formulaire',
      title: 'Préparer les champs, leurs erreurs et le jeton CSRF',
      language: 'HTML',
      explanation:
          r'''Un formulaire HTML réunit des champs et un bouton d'envoi. form définit le destinataire avec action et la méthode avec method. POST place les valeurs dans le corps de la demande, contrairement au GET de consultation. Remplace missions/templates/missions/accueil.html par ce document complet. {{ form }} demandera à Django de produire les champs, leurs labels et leurs erreurs à partir d'un MissionForm. Cette variable sera transmise par la vue à l'étape suivante ; prépare le fichier maintenant, sans attendre encore un formulaire fonctionnel avec l'ancienne vue. Garde la boucle qui lit les missions déjà enregistrées pour que saisie et résultat restent sur la même page.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>{{ titre }}</title></head>
<body>
  <h1>{{ titre }}</h1>
  <form action="/" method="post">
    {% csrf_token %}
    {{ form }}
    <button type="submit">Ajouter une mission</button>
  </form>
  <ul>
    {% for mission in missions %}
      <li>{{ mission.titre }}</li>
    {% empty %}
      <li>Aucune mission pour le moment.</li>
    {% endfor %}
  </ul>
</body>
</html>''',
      walkthrough:
          r'''Le gabarit est transformé sur le serveur. {{ form }} ne crée ni l'élément form qui l'entoure ni le bouton : nous les écrivons explicitement. {% csrf_token %} ajoute un champ caché portant un jeton, une valeur liée au contexte du navigateur que le middleware CSRF de Django vérifie lors du POST. Cette protection reste activée dans les réglages générés. Elle aide à refuser une demande forgée depuis un autre site ; elle ne valide pas le titre et n'identifie pas un compte utilisateur. Quand la vue renverra un formulaire lié invalide, ce même {{ form }} montrera sa saisie et ses erreurs au lieu de perdre le travail de la personne. Les titres de la liste gardent l'échappement du gabarit ; n'ajoute pas safe.''',
      task:
          'Prépare le gabarit, repère la destination et le bouton submit, puis poursuis avec la vue. Après cette intégration, inspecte le HTML reçu pour retrouver le label, le champ titre et csrfmiddlewaretoken.',
      question: 'Quel rôle joue le jeton CSRF de ce formulaire ?',
      answers: [
        'Il remplace toutes les règles de longueur du titre.',
        'Il enregistre automatiquement la mission.',
        'Il participe à la protection du POST contre les demandes forgées, séparément de la validation du titre.',
      ],
      correct: 2,
      feedback:
          'Le middleware compare le jeton et le contexte de la demande. La vue doit toujours valider les champs avec MissionForm avant une écriture ; ni le jeton ni POST ne garantissent un titre acceptable.',
      documentTopics: ['django-manual-ee8f4a6f276059014308'],
    ),
    FoundationTopic(
      id: 'creation-post',
      title: 'Écrire seulement après un POST valide puis rediriger',
      language: 'Python',
      explanation:
          r'''Relions le formulaire à la base. Reprends MissionForm dans missions/forms.py, le gabarit de l'étape précédente, le modèle migré et la route / déjà créée. Remplace missions/views.py par ce programme complet. GET construit un formulaire vierge et lit les missions ; POST lie les valeurs reçues, les valide puis crée une ligne si elles sont acceptables. Un formulaire invalide revient au gabarit avec ses erreurs, sans écriture. Après un ajout valide, une redirection demande au navigateur de consulter / par GET. Actualiser ce résultat répète alors la consultation, ce qui évite de renvoyer automatiquement le même POST lors d'une actualisation habituelle.''',
      example: r'''# missions/views.py
from django.http import HttpResponseNotAllowed, HttpResponseRedirect
from django.shortcuts import render
from .forms import MissionForm
from .models import Mission

def accueil(request):
    if request.method not in ["GET", "POST"]:
        return HttpResponseNotAllowed(["GET", "POST"])
    form = MissionForm()
    if request.method == "POST":
        form = MissionForm(request.POST)
        if form.is_valid():
            Mission.objects.create(titre=form.cleaned_data["titre"])
            return HttpResponseRedirect("/")
    contexte = {
        "titre": "Le bureau des missions",
        "form": form,
        "missions": Mission.objects.order_by("titre"),
    }
    return render(request, "missions/accueil.html", contexte)''',
      walkthrough:
          r'''request.method est le nom de la méthode HTTP. not in refuse les méthodes hors de la liste indiquée : HttpResponseNotAllowed répond alors 405 avec les méthodes autorisées. Le premier MissionForm() n'est lié à aucune donnée. Sur POST, request.POST fournit les champs ; un dictionnaire vide reçu reste un formulaire lié à valider, pas une simple consultation. create ne se trouve qu'après is_valid, et lit cleaned_data. HttpResponseRedirect renvoie 302 avec une destination / ; le navigateur la suit avec GET. Depuis club-django, lance .\.venv\Scripts\python.exe manage.py runserver puis ouvre http://127.0.0.1:8000/. Essaie des espaces : Écris un titre doit apparaître sans nouvelle ligne. Ajoute ensuite «  Observer <les lucioles>  » : le titre apparaît nettoyé, avec ses chevrons visibles, et subsiste après redémarrage. Cette redirection n'empêche pas deux soumissions distinctes d'ajouter deux lignes.''',
      task:
          'Note le nombre de missions avant et après un refus puis un ajout valide. Actualise deux fois après la redirection : aucune ligne supplémentaire ne doit apparaître. Vérifie dans F12 > Réseau le POST 302 suivi du GET 200.',
      question:
          'Un POST contient seulement des espaces. Quel chemin doit être suivi ?',
      answers: [
        'Le formulaire lié échoue à la validation et le gabarit le réaffiche sans appeler create.',
        'La méthode POST transforme automatiquement les espaces en titre valide.',
        'Le programme crée une ligne puis la supprime lors du GET suivant.',
      ],
      correct: 0,
      feedback:
          'Le contrôle précède l’écriture. Un formulaire lié invalide reste disponible pour le gabarit ; seul le chemin valide crée une ligne et renvoie une redirection.',
      documentTopics: [
        'django-manual-68a57c9ae3e000bee5fa',
        'django-manual-ee8f4a6f276059014308',
        'https://docs.djangoproject.com/fr/5.2/ref/request-response/#django.http.HttpResponseNotAllowed',
      ],
    ),
    FoundationTopic(
      id: 'tests-creation',
      title: 'Tester l’écriture, le refus et une protection CSRF active',
      language: 'Python',
      explanation:
          r'''Les premiers tests consultaient la liste ; ceux-ci vérifient maintenant quand une écriture est autorisée. Dans club-django, crée missions/test_creation.py avec l'exemple, en conservant missions/tests.py. La découverte Django reconnaît les fichiers test*.py et les méthodes test_. TestCase fournit une base isolée et un client qui appelle les vraies vues. assertRedirects vérifie une redirection et consulte ici sa destination ; assertContains vérifie une réponse 200 et son contenu. Le client habituel des tests désactive les contrôles CSRF pour faciliter les scénarios fonctionnels. Le dernier cas crée donc explicitement un autre client avec enforce_csrf_checks=True pour vérifier qu'un POST sans jeton reçoit 403.''',
      example: r'''# missions/test_creation.py
from django.test import Client, TestCase
from .models import Mission

class CreationTests(TestCase):
    def test_get_sans_ecriture(self):
        self.client.get("/")
        self.assertEqual(Mission.objects.count(), 0)

    def test_post_valide_et_actualisation(self):
        reponse = self.client.post("/", {"titre": "  Observer <les lucioles>  "})
        self.assertRedirects(reponse, "/")
        self.assertEqual(Mission.objects.get().titre, "Observer <les lucioles>")
        for _ in range(2):
            page = self.client.get("/")
            self.assertContains(page, "Observer &lt;les lucioles&gt;")
        self.assertEqual(Mission.objects.count(), 1)

    def test_post_refuses(self):
        for valeur in ["", "   ", "x" * 101]:
            reponse = self.client.post("/", {"titre": valeur})
            self.assertEqual(reponse.status_code, 200)
            self.assertIn("titre", reponse.context["form"].errors)
            self.assertEqual(Mission.objects.count(), 0)

    def test_methode_non_autorisee(self):
        self.assertEqual(self.client.put("/").status_code, 405)
        self.assertEqual(Mission.objects.count(), 0)

    def test_csrf_sans_jeton(self):
        client = Client(enforce_csrf_checks=True)
        reponse = client.post("/", {"titre": "Une mission"})
        self.assertEqual(reponse.status_code, 403)
        self.assertEqual(Mission.objects.count(), 0)''',
      walkthrough:
          r'''Lance .\.venv\Scripts\python.exe manage.py test missions.test_creation --verbosity 2, ou .venv/bin/python manage.py test missions.test_creation --verbosity 2 sur macOS ou Linux. Tu dois lire cinq tests puis OK. get() sans filtre dans le deuxième test suppose exactement une mission dans cette base isolée ; zéro ou plusieurs provoqueraient une erreur utile. for _ in range(2) répète deux visites ; _ est un nom conventionnel pour une valeur non utilisée. assertIn vérifie la présence de la clé titre parmi les erreurs du formulaire. Change l'attente de count dans le cas valide à deux : le test doit échouer, puis restaure un. Relance enfin manage.py test missions pour conserver aussi les trois tests de consultation. Le test CSRF négatif prouve le refus sans jeton ; l'envoi positif du formulaire dans le navigateur vérifie toujours son intégration réelle.''',
      task:
          'Exécute les cinq tests, constate puis corrige l’attente fausse et relance aussi les anciens tests. Ajoute un cas POST sans clé titre et vérifie l’absence de ligne. Reviens ensuite au navigateur pour envoyer une mission avec le jeton généré.',
      question: 'Pourquoi le dernier test utilise-t-il un client différent ?',
      answers: [
        'Pour écrire dans la base réelle du navigateur.',
        'Pour réactiver explicitement les contrôles CSRF et constater le refus d’un POST sans jeton.',
        'Pour rendre tout POST valide, même sans formulaire.',
      ],
      correct: 1,
      feedback:
          'Le client standard facilite les tests fonctionnels en ignorant CSRF. enforce_csrf_checks=True permet ici de tester séparément cette protection ; il conserve la base de test et ne valide pas un titre à la place du formulaire.',
      documentTopics: [
        'django-manual-9b9ae5dad7aa54060094',
        'django-manual-42f957f34b888513b8a6',
        'django-manual-68a57c9ae3e000bee5fa',
      ],
    ),
  ],
  'angular': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Angular',
      language: 'HTML',
      explanation:
          r'''Angular est un ensemble d'outils pour construire des applications web avec des composants. Chaque composant réunit un contenu d'écran et les données qui le font fonctionner. Le navigateur affiche du HTML ; les comportements sont décrits en TypeScript, un langage qui ajoute des indications de types à JavaScript. Tu vas créer un carnet de découvertes avec un bouton et un compteur. Nous reprendrons dans ce cours les balises HTML, les valeurs et les fonctions JavaScript, puis les classes et les types nécessaires. Avance en observant un petit résultat à chaque étape. Le but est de savoir relier une donnée à son affichage avant de construire plusieurs écrans.''',
      example: r'''<h1>Mon carnet de découvertes</h1>
<button type="button">J’ai trouvé un indice</button>''',
      walkthrough:
          r'''h1 délimite le titre principal ; button définit un contrôle activable à la souris ou au clavier. Le signe / commence une fermeture. type="button" est un attribut : il précise le rôle du bouton. Ce contenu est encore fixe et aucun programme ne réagit à l'action. Angular ajoutera une relation entre ce bouton, une fonction et une valeur affichée. Cet aperçu sert d'objectif ; l'atelier de l'étape suivante fournira les outils pour le reproduire.''',
      task:
          'Choisis ce que ton carnet comptera et donne un nom clair à son bouton.',
      question:
          'Quel langage sert ici à écrire le comportement d’un composant Angular ?',
      answers: [
        'Uniquement HTML.',
        'TypeScript, fondé sur JavaScript.',
        'Un nom de fichier image.',
      ],
      correct: 1,
      feedback:
          'Le contenu utilise un template HTML et le comportement une classe TypeScript. Les bases des deux seront expliquées dans ce cours.',
      documentTopics: [
        'What is Angular?',
        'Components',
        'Components are the foundational building blocks',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Créer et démarrer un projet Angular',
      language: 'Bash',
      explanation:
          r'''Installe la dernière version de Node.js 24 LTS depuis nodejs.org, puis VS Code ou un autre éditeur. Node exécute les outils JavaScript sur ton ordinateur ; npm et npx installent ou lancent ces outils. Ouvre Terminal puis Nouveau terminal dans l'éditeur, à l'endroit où ranger tes projets, et crée carnet avec la commande proposée. Elle choisit des composants autonomes, une feuille CSS et un rendu navigateur pour garder le départ simple. Ouvre ensuite le dossier carnet dans l'éditeur, démarre le serveur et consulte http://localhost:4200. Laisse le terminal ouvert : il transforme les fichiers et actualise l'aperçu à mesure que tu enregistres tes changements.''',
      example: r'''node --version
npx @angular/cli@latest new carnet --standalone --routing=false --style=css --ssr=false --defaults
cd carnet
npm start''',
      walkthrough:
          r'''Saisis une ligne puis Entrée, sans recopier l'invite déjà affichée avant le curseur. new génère le dossier et installe les bibliothèques ; attends sa fin avant cd carnet. cd change le dossier courant, celui où npm cherche package.json. npm start démarre le serveur et garde ce terminal occupé jusqu'à Ctrl+C. localhost désigne ton ordinateur et 4200 son port. Dans src/app, retrouve app.ts, le composant principal des projets récents, ainsi que son template HTML. Pour reprendre plus tard, ouvre carnet dans l'éditeur et relance seulement npm start.''',
      task:
          'Affiche l’écran généré et retrouve le composant principal dans src/app.',
      question:
          'Pourquoi garder le terminal du serveur ouvert pendant les essais ?',
      answers: [
        'Parce que le serveur fournit l’aperçu et prépare les fichiers modifiés.',
        'Parce qu’il contient le nom du joueur à chaque ligne.',
        'Parce que HTML disparaît quand on le ferme.',
      ],
      correct: 0,
      feedback:
          'Le serveur de développement prépare et sert l’application. L’arrêter met fin à ce service local ; les fichiers enregistrés restent sur le disque.',
      documentTopics: ['CLI', 'How to use this tutorial', 'Components'],
    ),
    FoundationTopic(
      id: 'html',
      title: 'Lire le HTML d’un template Angular',
      language: 'HTML',
      explanation:
          r'''Un template décrit le contenu d'un composant. Avant d'y ajouter les notations Angular, il faut lire ses éléments HTML. Une paire de balises indique le début et la fin d'un élément : h1 contient un titre, p un paragraphe et ul une liste non ordonnée. Chaque entrée de liste utilise li. Les éléments peuvent en contenir d'autres et doivent se fermer dans l'ordre inverse de leur ouverture. Le navigateur reçoit cette structure et l'affiche. Une information comme type="button" est un attribut ajouté à la balise ouvrante. Tu peux déjà concevoir un écran utile avec du HTML fixe avant de lui donner des données variables.''',
      example: r'''<section>
  <h1>Le carnet des indices</h1>
  <p>Mes découvertes du jour :</p>
  <ul><li>Une plume</li><li>Une empreinte</li></ul>
  <button type="button">Noter un indice</button>
</section>''',
      walkthrough:
          r'''section regroupe le sujet du carnet et contient le titre, le paragraphe, la liste et le bouton. Chaque li appartient à ul. Les retours à la ligne aident à lire le fichier ; les balises donnent les rôles qui déterminent l'affichage. Le bouton existe, mais n'appelle aucune fonction pour l'instant. Dans le projet généré, tu peux essayer ce contenu dans le fichier HTML désigné par templateUrl du composant principal, puis enregistrer pour observer le résultat.''',
      task:
          'Ajoute une troisième découverte dans la liste et remplace le texte du bouton par une action précise.',
      question: 'Quel élément représente une entrée à l’intérieur de ul ?',
      answers: ['section', 'h1', 'li'],
      correct: 2,
      feedback:
          'ul regroupe une liste non ordonnée et li représente chaque entrée. Cette structure évite de fabriquer les puces à la main.',
      documentTopics: ['Components', 'Templates', 'Syntaxe de base du HTML'],
    ),
    FoundationTopic(
      id: 'javascript',
      title: 'Nommer des valeurs et appeler une fonction',
      language: 'JavaScript',
      explanation:
          r'''JavaScript permet de calculer et de choisir quoi faire. Une chaîne est du texte entre apostrophes, un nombre s'écrit sans guillemets et un booléen vaut true ou false. const crée un nom non réaffectable ; let autorise une nouvelle affectation avec =. Une fonction regroupe des instructions, reçoit des paramètres et renvoie une valeur avec return. Ces bases restent les mêmes en TypeScript. Nous allons compter un indice supplémentaire sans encore utiliser Angular. Essaie ce morceau dans la console du navigateur, accessible avec les outils de développement. Le résultat y apparaît comme texte de diagnostic ; il ne modifie pas encore le template de ton carnet.''',
      example: r'''const carnet = 'Carnet de Mina';
let indices = 2;
function ajouter(nombre) {
  return nombre + 1;
}
indices = ajouter(indices);
console.log(carnet, indices);''',
      walkthrough:
          r'''Ouvre F12 ou le menu Outils de développement puis Console. carnet reçoit une chaîne et indices le nombre 2. function déclare ajouter avec le paramètre nombre. return transmet son résultat et + additionne ici des nombres. ajouter(indices) fournit 2 et renvoie 3, puis = réaffecte ce résultat à indices. console.log affiche les deux informations. Les accolades regroupent le corps et les parenthèses déclenchent l'appel. Pour refaire tout l'essai avec des valeurs modifiées, recharge la page puis relance le bloc entier : effacer les messages ne supprime pas les noms déjà déclarés.''',
      task:
          'Fais deux appels successifs à ajouter pour passer de deux indices à quatre.',
      question: 'Quelle valeur prend indices après l’appel montré ?',
      answers: ['2', '3', 'Le texte Carnet de Mina'],
      correct: 1,
      feedback:
          'ajouter reçoit 2 et renvoie 2 + 1. La nouvelle affectation stocke donc le nombre 3 dans indices.',
      documentTopics: [
        'Signals',
        'Handling user interaction',
        'PDF JavaScript : variables et fonctions',
      ],
    ),
    FoundationTopic(
      id: 'typescript-classe',
      title: 'Comprendre les types et la classe du composant',
      language: 'TypeScript',
      explanation:
          r'''TypeScript ajoute des indications qui aident à repérer une valeur incompatible avant de lancer l'application. : string annonce du texte et : number un nombre. Une classe rassemble des données, appelées propriétés, et des fonctions, appelées méthodes. Un objet créé depuis cette classe possède ses propres données. Angular utilise une classe pour décrire le comportement d'un composant. Le mot this désigne l'objet courant : il permet à une méthode de lire ou de modifier ses propriétés. L'exemple présente une classe simple indépendante d'Angular. Tu pourras ensuite reconnaître la même organisation dans le composant, auquel Angular ajoutera un template et des réglages.''',
      example: r'''class Carnet {
  nom: string = 'Mina';
  indices: number = 0;
  ajouter(): void {
    this.indices = this.indices + 1;
  }
}
const carnet = new Carnet();
carnet.ajouter();
console.log(carnet.indices);''',
      walkthrough:
          r'''Pour l'essayer séparément, ouvre https://www.typescriptlang.org/play, remplace l'exemple par ce code puis choisis Run ; sa console affiche 1. class définit Carnet et new Carnet() crée un objet. nom et indices sont ses propriétés. ajouter est une méthode sans paramètre ; void annonce qu'elle ne renvoie pas de résultat. this.indices lit le compteur de l'objet courant et lui ajoute un. carnet.ajouter() appelle sa méthode. L'atelier vérifie les types puis transforme le code en JavaScript pour l'exécuter ; une console JavaScript ordinaire n'accepte pas directement ces annotations.''',
      task:
          'Prédis le compteur après trois appels à ajouter et imagine l’erreur que provoquerait un texte affecté à indices.',
      question: 'Que désigne this.indices dans la méthode ajouter ?',
      answers: [
        'La propriété indices de l’objet courant.',
        'Une balise HTML nommée this.',
        'Tous les fichiers du projet.',
      ],
      correct: 0,
      feedback:
          'this désigne l’instance courante de la classe. Sa propriété indices peut donc être lue et mise à jour par la méthode.',
      documentTopics: [
        'Defining a component',
        'Components',
        'PDF TypeScript : Variable - Déclaration',
        'PDF TypeScript : Classes',
        'PDF TypeScript : Fonction – déclaration et appel',
        'typescript-2021/variables',
        'typescript-2021/fonctions',
        'typescript-2021/classes',
      ],
    ),
    FoundationTopic(
      id: 'composant',
      title: 'Associer la classe et son template',
      language: 'TypeScript',
      explanation:
          r'''Angular reconnaît un composant grâce à @Component, une annotation qui décrit son sélecteur et son template. Un sélecteur est le nom HTML sous lequel le composant est utilisé ; le projet a déjà prévu app-root pour son composant principal. Remplace src/app/app.ts par l'exemple dans le projet récent généré précédemment. Nous plaçons le template directement dans la configuration afin de lire tout le mécanisme dans un seul fichier. La classe App porte le nom à afficher et les doubles accolades le lisent dans le template. Le démarrage généré de l'application reste en place : il crée le composant et l'insère dans la page.''',
      example: r'''import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  standalone: true,
  template: `<h1>Le carnet de {{ nom }}</h1>`,
})
export class App {
  nom: string = 'Mina';
}''',
      walkthrough:
          r'''import récupère Component dans la bibliothèque Angular déjà installée. @Component reçoit un objet de configuration ; les propriétés sont séparées par des virgules. Les accents graves entourent le texte du template et autorisent plusieurs lignes. {{ nom }} lit la propriété nom de la classe. standalone: true indique un composant autonome. export rend App accessible au fichier qui démarre l'application. Si ton générateur utilise AppComponent et app.component.ts, conserve ce nom exporté attendu par son fichier main.ts.''',
      task:
          'Personnalise nom et ajoute un paragraphe fixe dans le template du même composant.',
      question: 'Quelle notation affiche la valeur de nom dans le template ?',
      answers: [
        'Le texte nom sans signe.',
        'Une affectation nom = dans le HTML.',
        '{{ nom }}',
      ],
      correct: 2,
      feedback:
          'Les doubles accolades créent une interpolation : Angular lit l’expression de la classe et l’affiche comme texte dans le template.',
      documentTopics: [
        'Defining a component',
        'Showing dynamic text',
        'Components',
      ],
    ),
    FoundationTopic(
      id: 'signal-evenement',
      title: 'Mémoriser les indices avec un signal',
      language: 'TypeScript',
      explanation:
          r'''Un signal est une valeur qu'Angular suit pour actualiser l'interface quand elle change. signal(0) crée un compteur initialisé à zéro. Lire un signal se fait par un appel avec des parenthèses ; sa méthode set fournit une nouvelle valeur. Notre classe reçoit aussi une méthode ajouter, qui sera appelée lors d'un clic. Dans un template Angular, les parenthèses de (click) annoncent un gestionnaire d'événement. Remplace le composant précédent par cet exemple complet, puis active son bouton. Tu peux maintenant suivre le trajet : une action appelle une méthode, la méthode modifie le signal et le texte du bouton affiche la nouvelle valeur.''',
      example: r'''import { Component, signal } from '@angular/core';

@Component({
  selector: 'app-root',
  standalone: true,
  template: `<button (click)="ajouter()">Indices : {{ indices() }}</button>`,
})
export class App {
  indices = signal(0);
  ajouter(): void {
    this.indices.set(this.indices() + 1);
  }
}''',
      walkthrough:
          r'''L'import ajoute signal aux outils disponibles. indices reçoit le signal, puis indices() en lit la valeur dans le template. Dans la méthode, this.indices() lit le même signal de l'objet courant et set remplace son contenu. (click)="ajouter()" demande à Angular d'appeler cette méthode au moment de l'action. Les {{ ... }} affichent le nombre. Le type est déduit à partir de 0, donc le signal attend ensuite des nombres et TypeScript peut signaler une affectation incompatible.''',
      task:
          'Compte quatre indices, puis crée une méthode remettreAZero et un second bouton qui l’appelle.',
      question: 'Quelle expression lit la valeur du signal dans le template ?',
      answers: ['indices()', 'indices.set sans argument', 'Le texte "signal"'],
      correct: 0,
      feedback:
          'Un signal se lit par un appel. Sa méthode set sert à écrire une nouvelle valeur, ce qui permet à Angular d’actualiser les dépendances affichées.',
      documentTopics: [
        'Signals',
        'Using signals in components',
        'Handling user interaction',
      ],
    ),
    FoundationTopic(
      id: 'condition-liste',
      title: 'Montrer un inventaire et un état vide',
      language: 'TypeScript',
      explanation:
          r'''Une interface doit aussi expliquer ce qui se passe quand elle n'a aucun élément. Un tableau JavaScript range plusieurs valeurs entre crochets et sa propriété length donne leur nombre. Le bloc @if choisit le contenu à afficher selon un test. Le bloc @for répète une partie du template pour chaque entrée de la collection. Son suivi track donne une identité stable aux éléments pour retrouver leurs correspondances lors des changements. Nous allons afficher les découvertes du carnet et un message si le tableau est vide. Cette étape reste volontairement simple : les données sont dans la classe, sans formulaire ni serveur, pour que tu voies clairement ce qui contrôle le résultat.''',
      example: r'''import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  standalone: true,
  template: `
    @if (objets.length === 0) {
      <p>Le sac attend sa première découverte.</p>
    } @else {
      <ul>
        @for (objet of objets; track objet) {
          <li>{{ objet }}</li>
        }
      </ul>
    }
  `,
})
export class App {
  objets = ['Plume', 'Boussole'];
}''',
      walkthrough:
          r'''objets contient deux chaînes et === compare strictement son nombre d'entrées à zéro. @if affiche le message vide lorsque le test est vrai ; @else affiche la liste sinon. Dans @for, objet prend chaque valeur et li affiche cette valeur. track objet utilise ici les textes comme identifiants, car ils sont uniques ; évite les doublons dans cette démonstration. Remplace le tableau par [] pour observer l'état vide sans modifier les balises du template.''',
      task:
          'Ajoute trois découvertes aux noms uniques, puis vide le tableau pour vérifier le message de départ.',
      question:
          'Quel changement affiche le message « Le sac attend sa première découverte » ?',
      answers: [
        'Renommer ul en ol.',
        'Affecter [] à objets dans le code.',
        'Ajouter un deuxième nom unique.',
      ],
      correct: 1,
      feedback:
          'Un tableau vide possède une longueur de zéro. Le test de @if devient vrai et son message remplace la liste.',
      documentTopics: [
        'Control flow with @if and @for',
        'Templates',
        'Showing dynamic text',
      ],
    ),
    FoundationTopic(
      id: 'saisie',
      title: 'Synchroniser un nom saisi et son affichage',
      language: 'TypeScript',
      explanation:
          r'''Le carnet doit accueillir un nom écrit dans un champ. label nomme ce champ input ; for reprend son id pour les associer. Angular fournit ngModel pour synchroniser la propriété de la classe et la saisie : [(ngModel)] combine une valeur envoyée vers le champ et ses modifications renvoyées vers la classe. Cette liaison dans les deux sens nécessite FormsModule, un outil du paquet @angular/forms déjà installé par le projet. Remplace src/app/app.ts par l'exemple complet, en gardant le démarrage généré. L'import TypeScript rend le nom FormsModule disponible dans le fichier ; imports dans @Component rend ses outils disponibles dans le template. Les deux opérations ont des rôles distincts.''',
      example: r'''import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [FormsModule],
  template: `
    <label for="nom">Ton nom d’explorateur</label>
    <input id="nom" type="text" [(ngModel)]="nom">
    @if (nom.trim() === '') {
      <p>Choisis un nom.</p>
    } @else {
      <p>Bienvenue, {{ nom }} !</p>
    }
    <button type="button" (click)="effacer()">Effacer</button>
  `,
})
export class App {
  nom: string = '';
  effacer(): void {
    this.nom = '';
  }
}''',
      walkthrough:
          r'''Depuis carnet, laisse npm start actif et ouvre http://localhost:4200. nom commence avec une chaîne vide. Écrire Mina change cette propriété et affiche la salutation. Effacer change la propriété dans la classe et vide aussi le champ. Les crochets et parenthèses entourent ensemble ngModel ; de simples guillemets ne créeraient pas cette liaison. trim() fournit pour le test une chaîne sans espaces aux extrémités et === compare strictement avec ''. Ainsi des espaces seuls gardent le message initial. {{ nom }} affiche le texte saisi, y compris ses chevrons éventuels. Si le compilateur annonce une liaison ngModel inconnue, vérifie l'import TypeScript et imports: [FormsModule] dans le composant.''',
      task:
          'Essaie Mina, trois espaces et <Mina>, puis Effacer. Vérifie la salutation, le message vide, les chevrons visibles et le champ réellement effacé. Pour une variante, entoure le label et le champ avec <form #fiche="ngForm"> et </form>. Ajoute name="nom" à l’input et <p>{{ fiche.value.nom }}</p> dans le formulaire. Saisis Mina et vérifie que le formulaire la reçoit sous la clé nom. Retire seulement name et observe le diagnostic NG01352 en développement. Rétablis name pour inscrire le contrôle dans le formulaire. Hors formulaire, le champ initial fonctionne déjà sans name.',
      question:
          'FormsModule est importé en haut du fichier, mais manque dans imports de @Component. Que vérifier face à une liaison ngModel inconnue ?',
      answers: [
        'Supprimer le label pour que le compilateur devine le champ.',
        'Ajouter FormsModule dans imports du composant pour rendre ngModel disponible au template.',
        'Renommer nom en ngModel dans toutes les chaînes.',
      ],
      correct: 1,
      feedback:
          'L’import TypeScript permet d’utiliser le nom dans le fichier. La liste imports du composant autonome déclare les outils que son template peut employer ; ngModel vient de FormsModule.',
      documentTopics: [
        'angular-manual-46726bc42076eb2f4da6',
        'angular-manual-9ffa935803112ceba80d',
        'mdn-html-cf47ffa2726ca0ffa507',
        'https://angular.dev/guide/templates/two-way-binding#two-way-binding-with-form-controls',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Composer le carnet Angular avec un résumé réutilisable',
      language: 'TypeScript',
      explanation:
          r'''Un carnet comporte plusieurs parties qui peuvent devenir des composants. Nous allons garder le nom et le compteur dans App, puis transmettre le nombre à Resume. La fonction input(0) déclare chez l'enfant une donnée reçue du parent avec zéro comme valeur par défaut. Elle renvoie un signal de lecture : total() lit ce nombre, et c'est le parent qui fournit sa valeur. Remplace src/app/app.ts par cet exemple, qui contient les deux classes pour suivre le trajet dans un seul fichier. Les composants autonomes se déclarent dans imports de celui qui les utilise. Le sélecteur app-resume relie alors la classe enfant à sa balise du template.''',
      example: r'''import { Component, input, signal } from '@angular/core';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-resume',
  standalone: true,
  template: `<p>Découvertes du carnet : {{ total() }}</p>`,
})
export class Resume {
  total = input(0);
}

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [FormsModule, Resume],
  template: `
    <h1>Le carnet des découvertes</h1>
    <label for="nom">Ton nom d’explorateur</label>
    <input id="nom" [(ngModel)]="nom">
    <p>{{ nom.trim() === '' ? 'Choisis un nom.' : 'Carnet de ' + nom }}</p>
    <button type="button" (click)="ajouter()">Explorer</button>
    <button type="button" (click)="recommencer()">Recommencer</button>
    <app-resume [total]="indices()"></app-resume>
  `,
})
export class App {
  nom: string = '';
  indices = signal(0);
  ajouter(): void { this.indices.set(this.indices() + 1); }
  recommencer(): void { this.indices.set(0); }
}''',
      walkthrough:
          r'''Resume est déclaré avant App, qui le référence dans imports. [total] fournit la valeur numérique de indices() à son entrée ; total="indices()" fournirait le texte littéral et ne conviendrait pas à cette entrée numérique. Le ternaire test ? A : B choisit ici le message du nom, comme @if choisissait un bloc. Avec npm start actif, trois activations d'Explorer affichent trois dans Resume. Recommencer remet ce nombre à zéro et conserve le nom. Ajoute un second <app-resume [total]="indices()"></app-resume> : les deux résumés lisent la même mémoire d'App. Un rechargement complet revient au nom vide et à zéro. Arrête puis relance npm start depuis carnet pour retrouver le code enregistré.''',
      task:
          'Personnalise le carnet, affiche deux résumés synchronisés, puis vérifie la saisie, trois découvertes, la remise à zéro et le rechargement. Explique quelle classe possède le compteur.',
      question:
          'Deux Resume reçoivent [total]="indices()". Où modifier le compteur commun lors du clic ?',
      answers: [
        'Dans chaque texte HTML de Resume séparément.',
        'Dans le nom app-resume du sélecteur.',
        'Dans le signal indices d’App, dont la valeur est transmise aux deux enfants.',
      ],
      correct: 2,
      feedback:
          'App possède le signal modifiable et les actions. Chaque Resume lit son entrée total ; appeler set sur cette entrée de lecture ne remplace pas une modification de la donnée du parent.',
      documentTopics: [
        'angular-manual-182496369b352d82bed3',
        'angular-manual-fc1942f03c6360d639a9',
        'angular-manual-46726bc42076eb2f4da6',
        'angular-manual-9ffa935803112ceba80d',
        'https://angular.dev/guide/templates/two-way-binding#two-way-binding-with-form-controls',
      ],
    ),
    FoundationTopic(
      id: 'tests-composant',
      title: 'Tester ensemble le template, la saisie et les signaux Angular',
      language: 'TypeScript',
      explanation:
          r'''App et Resume forment déjà un petit projet. Vérifions leurs liaisons, pas seulement les calculs de leur classe. Reprends src/app/app.ts dans la version projet-local avec un seul Resume et remplace src/app/app.spec.ts par cet exemple. Le projet récent créé dans ce cours fournit Vitest comme lanceur de tests. TestBed crée le vrai composant Angular dans l'environnement de test ; sa fixture donne accès au DOM, la représentation HTML de l'écran. Les actions du test passent par le champ et les boutons. Une fonction async peut attendre une promesse avec await : whenStable attend ici la fin des travaux Angular pour lire un affichage mis à jour.''',
      example: r'''import { TestBed } from '@angular/core/testing';
import { describe, it, expect } from 'vitest';
import { App } from './app';

describe('Le carnet Angular', () => {
  it('partage le compteur et conserve le nom à la remise à zéro', async () => {
    TestBed.configureTestingModule({ imports: [App] });
    const fixture = TestBed.createComponent(App);
    await fixture.whenStable();
    const hote: HTMLElement = fixture.nativeElement;
    const champ = hote.querySelector('input')!;
    champ.value = 'Mina';
    champ.dispatchEvent(new Event('input', { bubbles: true }));
    await fixture.whenStable();
    const boutons = hote.querySelectorAll('button');
    const lireResume = () => hote.querySelector('app-resume')!.textContent!.trim();
    boutons.item(0).click();
    boutons.item(0).click();
    await fixture.whenStable();
    expect(lireResume()).toBe('Découvertes du carnet : 2');
    boutons.item(1).click();
    await fixture.whenStable();
    expect(lireResume()).toBe('Découvertes du carnet : 0');
    expect(champ.value).toBe('Mina');
    expect(hote.textContent).toContain('Carnet de Mina');
  });

  it('traite les espaces comme un nom non choisi', async () => {
    TestBed.configureTestingModule({ imports: [App] });
    const fixture = TestBed.createComponent(App);
    await fixture.whenStable();
    const hote: HTMLElement = fixture.nativeElement;
    const champ = hote.querySelector('input')!;
    champ.value = '   ';
    champ.dispatchEvent(new Event('input', { bubbles: true }));
    await fixture.whenStable();
    expect(hote.textContent).toContain('Choisis un nom.');
    expect(hote.textContent).not.toContain('Carnet de    ');
  });
});''',
      walkthrough:
          r'''Depuis carnet, lance npx ng test --watch=false. Le fichier contient deux it, donc deux scénarios. describe leur donne un groupe. querySelector cherche un élément et querySelectorAll une collection ; item(0) est le premier bouton Explorer et item(1) le second Recommencer dans cet exemple. ! après querySelector indique au vérificateur TypeScript que ce test exige la présence de l'élément ; son absence reste une erreur d'exécution. Affecter champ.value seul ne déclenche pas ngModel : dispatchEvent envoie aussi l'événement input, avec propagation via bubbles. expect compare la valeur réellement obtenue ; toBe vérifie une égalité et toContain un texte présent. Change l'attente du compteur de deux à trois, constate l'échec, puis restaure-la. Ces tests du DOM ne remplacent pas les essais visuels et clavier dans un navigateur réel.''',
      task:
          'Exécute les deux tests. lireResume() lit le texte du résumé et trim() enlève les espaces aux extrémités. toBe compare la phrase entière. Essaie un gain de 10 au lieu de 1, puis rétablis le gain et essaie une remise à 10 au lieu de 0. Chaque variante doit échouer. Chercher seulement le chiffre 2 dans 20 ou 0 dans 10 laisserait passer l’erreur. Restaure les valeurs. Réordonne temporairement les boutons pour comprendre la dépendance du sélecteur, puis restaure leur ordre et retrouve deux réussites.',
      question:
          'Pourquoi le test envoie-t-il input après avoir changé champ.value ?',
      answers: [
        'Parce que changer cette propriété DOM seul ne transmet pas la saisie à ngModel.',
        'Parce que input recrée le projet depuis Internet.',
        'Parce que whenStable ne fonctionne qu’avec des noms de trois lettres.',
      ],
      correct: 0,
      feedback:
          'Le champ et le modèle sont reliés par l’événement prévu par Angular. Le test doit exercer cette liaison puis attendre son résultat, sinon il peut seulement modifier le DOM sans tester la donnée affichée.',
      documentTopics: [
        'https://angular.dev/guide/testing/components-basics',
        'https://angular.dev/guide/testing',
        'https://angular.dev/guide/testing/components-scenarios',
      ],
    ),
  ],
  'vue': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Vue',
      language: 'HTML',
      explanation:
          r'''Vue est un outil JavaScript pour relier les données d'une application à son affichage. Il permet de commencer avec une partie de page, puis d'assembler des composants plus grands. Tu vas fabriquer une carte d'explorateur qui accueille une saisie et compte des trouvailles. Nous reprendrons le HTML qui décrit l'écran, puis les valeurs et les fonctions JavaScript avant d'utiliser les outils de Vue. Ce cours ne suppose aucun autre parcours terminé. Reproduis les exemples dans l'atelier, observe le résultat puis change une petite chose. Le premier objectif est de comprendre pourquoi une valeur modifiée se retrouve automatiquement dans ce que le navigateur affiche.''',
      example: r'''<h1>Ma carte d’explorateur</h1>
<p>Prêt pour une nouvelle découverte.</p>''',
      walkthrough:
          r'''Le résultat souhaité commence avec deux éléments HTML. h1 porte le titre principal et p le paragraphe. Le texte est entouré d'une balise ouvrante et d'une balise fermante dont le nom commence par /. Cette page pourrait exister sans Vue, mais son contenu resterait celui écrit dans le fichier. Vue nous permettra ensuite d'alimenter ces éléments avec des données. L'atelier suivant fournira un éditeur et un aperçu pour voir chaque modification.''',
      task:
          'Donne un nom à ta carte et imagine les deux informations qu’elle devra afficher.',
      question: 'Que nous aidera à faire Vue dans ce cours ?',
      answers: [
        'Relier des données à l’interface et à ses interactions.',
        'Changer le système d’exploitation.',
        'Remplacer les fichiers par une base de données obligatoire.',
      ],
      correct: 0,
      feedback:
          'Vue suit les données utilisées dans le template et aide à mettre l’interface à jour. Nous allons construire cette relation progressivement.',
      documentTopics: [
        'Introduction',
        'Démarrage rapide',
        'Fondamentaux de la réactivité',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Ouvrir Vue dans son atelier en ligne',
      language: 'Vue',
      explanation:
          r'''Ouvre https://play.vuejs.org dans un navigateur connecté à Internet. Cet atelier fournit Vue, un éditeur de fichiers et un aperçu, sans installation locale. Sélectionne App.vue et remplace son contenu par l'exemple. L'extension .vue désigne un composant qui peut regrouper du comportement JavaScript, un template HTML et des styles. Pour l'instant, seule la partie template est nécessaire. L'aperçu doit afficher le titre après ta modification. Si un panneau signale une erreur, vérifie les balises et restaure cet exemple simple. Nous resterons dans App.vue pour les premières étapes afin de suivre les données sans gérer plusieurs fichiers.''',
      example: r'''<template>
  <h1>Mon atelier Vue fonctionne !</h1>
</template>''',
      walkthrough:
          r'''template ouvre la partie qui décrit l'interface du composant. Le h1 intérieur fonctionne comme un titre HTML ; la fermeture </template> termine cette partie du fichier Vue. App.vue est le composant principal affiché par l'atelier. Tu peux modifier la phrase et observer le changement dans l'aperçu. Le code du fichier .vue doit être transformé par les outils de Vue : ce format ne se colle pas tel quel dans la barre d'adresse du navigateur.''',
      task:
          'Personnalise le titre, puis ajoute un paragraphe à l’intérieur de template.',
      question: 'À quoi sert la partie template dans App.vue ?',
      answers: [
        'À installer le navigateur.',
        'À décrire ce que le composant affiche.',
        'À nommer le réseau Wi-Fi.',
      ],
      correct: 1,
      feedback:
          'template contient la description de l’interface. L’atelier prépare ce fichier pour que Vue puisse afficher son contenu dans l’aperçu.',
      documentTopics: [
        'Démarrage rapide',
        'Utiliser Vue depuis un CDN',
        'Introduction',
      ],
    ),
    FoundationTopic(
      id: 'html',
      title: 'Construire la structure HTML de la carte',
      language: 'Vue',
      explanation:
          r'''HTML donne un rôle au contenu d'une page. Dans notre template, section regroupe la carte, h1 est le titre et p le paragraphe. Un label nomme un champ input : ce champ permet d'écrire du texte. Un attribut est une information placée dans la balise ouvrante. L'id du champ et le for du label le relient à son étiquette, ce qui permet de le sélectionner en cliquant sur cette étiquette. input ne contient pas de texte enfant et n'utilise pas de fermeture </input>. Préparons cette structure avant d'ajouter les données : tu pourras ainsi distinguer les rôles du HTML et les comportements ajoutés par Vue.''',
      example: r'''<template>
  <section>
    <h1>Carte d’explorateur</h1>
    <label for="nom">Ton nom</label>
    <input id="nom" type="text">
    <p>Bienvenue dans l’équipe.</p>
  </section>
</template>''',
      walkthrough:
          r'''section contient les quatre éléments visibles. label porte une étiquette textuelle et for="nom" désigne le champ dont id vaut nom. type="text" choisit une saisie de texte ordinaire. Pour le moment, écrire dans le champ ne change pas le paragraphe : aucune relation n'existe encore entre eux. Place cet exemple dans App.vue et teste le clic sur l'étiquette. Les retours à la ligne et l'indentation rendent l'imbrication des balises plus facile à vérifier.''',
      task:
          'Remplace l’étiquette par « Ton nom d’aventurier » et vérifie qu’elle sélectionne toujours le champ.',
      question: 'Quels attributs relient ici l’étiquette et son champ ?',
      answers: [
        'type et text',
        'section et template',
        'for sur label et id sur input',
      ],
      correct: 2,
      feedback:
          'Le for de l’étiquette reprend l’id du champ. Le navigateur peut ainsi associer le libellé au bon contrôle.',
      documentTopics: [
        'Syntaxe des templates',
        'Liaisons des entrées utilisateur d’un formulaire',
        'Syntaxe de base du HTML',
      ],
    ),
    FoundationTopic(
      id: 'javascript',
      title: 'Lire des valeurs et une fonction JavaScript',
      language: 'JavaScript',
      explanation:
          r'''JavaScript apporte les calculs et les instructions du composant. Une chaîne est du texte entre apostrophes ; un entier est un nombre sans guillemets. const associe un nom à une valeur non réaffectable, tandis que let autorise une nouvelle affectation. Le signe = affecte une valeur et + peut additionner des nombres ou assembler du texte. Une fonction rassemble un travail réutilisable ; elle peut recevoir un paramètre et renvoyer une valeur avec return. Avant de les relier à Vue, essayons ces notions dans la console du navigateur. Tu pourras ensuite retrouver les mêmes symboles dans la partie script de ton composant.''',
      example: r'''const nom = 'Mina';
let trouvailles = 2;
function saluer(personne) {
  return 'Bienvenue, ' + personne;
}
trouvailles = trouvailles + 1;
console.log(saluer(nom), trouvailles);''',
      walkthrough:
          r'''Ouvre F12 ou le menu Outils de développement puis Console. nom contient Mina et trouvailles commence à 2. function définit saluer ; personne est le nom local de la valeur reçue. Les accolades délimitent son corps et return transmet la phrase construite. L'augmentation donne 3 à trouvailles, puis console.log affiche la salutation et ce nombre. Pour modifier puis relancer tout le bloc, recharge d'abord la page : effacer les messages ne supprime pas les variables déjà déclarées. Le template sera relié aux valeurs avec la réactivité à l'étape suivante.''',
      task:
          'Change le nom et prédis l’affichage après une deuxième augmentation de trouvailles.',
      question: 'Quelle écriture appelle saluer avec la valeur de nom ?',
      answers: ['saluer(nom)', 'function nom', 'saluer sans parenthèses'],
      correct: 0,
      feedback:
          'Les parenthèses déclenchent l’appel et contiennent l’argument. Le paramètre personne reçoit alors la valeur de nom.',
      documentTopics: [
        'Gestion d’événement',
        'Fondamentaux de la réactivité',
        'PDF JavaScript : variables et fonctions',
      ],
    ),
    FoundationTopic(
      id: 'reactivite',
      title: 'Afficher un état réactif avec ref',
      language: 'Vue',
      explanation:
          r'''Une ref est une valeur enveloppée par Vue pour suivre ses changements. Quand une ref utilisée dans le template change, Vue actualise la partie de l'écran qui la lit. Pour créer cette valeur, import récupère la fonction ref dans la bibliothèque vue. La partie <script setup> du composant prépare les données rendues disponibles au template. Les doubles accolades y affichent une expression comme du texte. Remplace App.vue par l'exemple complet. Dans le JavaScript, une ref se lit avec .value ; dans le template, Vue la déballe automatiquement. Cette distinction est importante pour savoir comment écrire le prochain gestionnaire de bouton.''',
      example: r'''<script setup>
import { ref } from 'vue';
const nom = ref('Mina');
const trouvailles = ref(0);
</script>

<template>
  <h1>Le carnet de {{ nom }}</h1>
  <p>Découvertes : {{ trouvailles }}</p>
</template>''',
      walkthrough:
          r'''import { ref } récupère un outil nommé, fourni par Vue. ref('Mina') crée une valeur réactive textuelle et ref(0) un compteur. const empêche de remplacer la ref elle-même, mais sa propriété value peut évoluer. Dans le template, {{ nom }} affiche directement Mina et {{ trouvailles }} affiche zéro. Les deux sections, script et template, restent dans App.vue. Remplacer la valeur initiale puis relancer l'aperçu permet de vérifier que chaque emplacement lit bien la donnée prévue.''',
      task:
          'Change les valeurs initiales pour créer un explorateur qui possède déjà deux trouvailles.',
      question:
          'Comment lire nom dans le JavaScript lorsqu’il contient une ref ?',
      answers: [
        'Avec </nom>.',
        'Avec nom.value.',
        'Avec name="nom" uniquement.',
      ],
      correct: 1,
      feedback:
          'Une ref contient sa valeur dans .value côté JavaScript. Le template déballe les refs pour permettre l’écriture plus simple {{ nom }}.',
      documentTopics: [
        'Fondamentaux de la réactivité',
        'ref()',
        'Déclarer un état réactif',
      ],
    ),
    FoundationTopic(
      id: 'clic',
      title: 'Relier un bouton à une fonction',
      language: 'Vue',
      explanation:
          r'''Un événement est un signal émis par l'interface lorsqu'une action se produit. Le clic d'un bouton peut appeler une fonction et cette fonction peut modifier une ref. Dans un template Vue, @click est le raccourci pour écouter l'événement click. Nous allons ajouter une trouvaille par activation du bouton. Garde une vraie balise button : elle fonctionne aussi au clavier. Le trajet est maintenant complet : l'action appelle ajouter, ajouter change la valeur et Vue actualise le texte qui en dépend. Aucun stockage permanent n'est encore utilisé ; recharger entièrement l'atelier recrée la valeur initiale du compteur.''',
      example: r'''<script setup>
import { ref } from 'vue';
const trouvailles = ref(0);
function ajouter() {
  trouvailles.value = trouvailles.value + 1;
}
</script>

<template>
  <button type="button" @click="ajouter">
    Trouvailles : {{ trouvailles }}
  </button>
</template>''',
      walkthrough:
          r'''La fonction ajouter ne reçoit aucun paramètre ; ses parenthèses sont donc vides. Elle lit trouvailles.value, ajoute un et réaffecte le résultat à la même propriété. @click="ajouter" indique à Vue quelle fonction appeler pour l'événement. Dans le texte du bouton, la ref est déballée automatiquement et s'affiche sans .value. Remplace App.vue par l'ensemble, puis active plusieurs fois le bouton. Observe que le nombre évolue sans rechargement complet de la page.''',
      task:
          'Ajoute un bouton de remise à zéro relié à une fonction qui affecte zéro à la ref.',
      question: 'Que fait @click="ajouter" sur ce bouton ?',
      answers: [
        'Il crée automatiquement une nouvelle page.',
        'Il transforme le nombre en couleur.',
        'Il relie l’événement click à la fonction ajouter.',
      ],
      correct: 2,
      feedback:
          '@click installe un gestionnaire d’événement. Vue appelle ajouter lors de l’action, puis suit la modification de la ref affichée.',
      documentTopics: ['vue-manual-b77ababdbede3647ea19'],
    ),
    FoundationTopic(
      id: 'saisie-condition',
      title: 'Accueillir une saisie avec v-model',
      language: 'Vue',
      explanation:
          r'''Un champ de texte et une valeur JavaScript peuvent rester synchronisés avec v-model. Lorsque l'utilisateur écrit, la ref change ; lorsque la ref change dans le programme, le champ reflète cette valeur. Nous allons afficher une salutation seulement si un nom a été saisi. v-if ajoute ou retire un élément selon un test, et v-else fournit l'autre possibilité. Ce petit formulaire reste entièrement dans le navigateur : il ne transmet ni ne conserve le nom sur un serveur. Tu peux ainsi comprendre la relation entre champ, données et message avant d'ajouter un envoi réseau. Les balises label et input conservent leurs rôles HTML habituels.''',
      example: r'''<script setup>
import { ref } from 'vue';
const nom = ref('');
</script>

<template>
  <label for="nom">Ton nom d’aventurier</label>
  <input id="nom" v-model="nom">
  <p v-if="nom.trim() !== ''">Bienvenue, {{ nom }} !</p>
  <p v-else>Choisis ton nom pour commencer.</p>
</template>''',
      walkthrough:
          r'''La chaîne vide '' fournit la valeur initiale. v-model="nom" relie le champ à la ref sans écrire de gestionnaire input à la main. trim() retire les espaces aux extrémités et !== teste une différence stricte avec la chaîne vide. v-if utilise ce résultat pour choisir le paragraphe de bienvenue ; v-else doit suivre immédiatement l'élément conditionnel. Les doubles accolades affichent la saisie comme texte. Essaie un nom, puis seulement des espaces, pour observer les deux possibilités.''',
      task:
          'Accueille un personnage inventé, puis efface son nom et vérifie le retour du message de départ.',
      question:
          'Tu saisis seulement trois espaces dans le champ. Quel paragraphe apparaît ?',
      answers: [
        'Choisis ton nom pour commencer.',
        'Bienvenue, avec trois espaces à la place du nom.',
        'Les deux paragraphes en même temps.',
      ],
      correct: 0,
      feedback:
          'v-model met bien les espaces dans nom, mais trim() renvoie une chaîne vide pour le test. La condition de v-if est donc fausse et v-else affiche le message de départ.',
      documentTopics: ['vue-manual-1aa7f3e38de2cf61f259'],
    ),
    FoundationTopic(
      id: 'environnement-local',
      title: 'Garder et reprendre son atelier Vue sur disque',
      language: 'Bash',
      explanation:
          r'''L'atelier en ligne fonctionne déjà ; préparons une copie locale dont tu retrouveras les fichiers après fermeture. Installe une version à jour de Node.js 24 LTS, au moins 24.12, et VS Code avec l'extension Vue - Official. Node exécute les outils ; npm installe les dépendances et lance les tâches du projet. Ouvre Terminal > Nouveau terminal dans le dossier où ranger l'atelier. Une commande se saisit ligne par ligne suivie d'Entrée, sans recopier l'invite déjà affichée avant le curseur. La première commande lance create-vue, l'outil officiel qui prépare les fichiers. Une connexion est nécessaire pour la création et l'installation.''',
      example: r'''node --version
npm create vue@latest
cd carnet-vue
npm install
npm run dev -- --host 127.0.0.1''',
      walkthrough:
          r'''À la question Project name, saisis carnet-vue. Pour cet atelier, réponds No aux fonctionnalités optionnelles, notamment TypeScript, JSX, Router et Pinia ; si un menu à cases est proposé, laisse-les décochées. Attends la fin avant cd carnet-vue, qui place le terminal dans ce dossier. package.json décrit les dépendances et commandes ; npm install prépare node_modules et le fichier de versions package-lock.json. Le serveur dev reste actif jusqu'à Ctrl+C. Ouvre l'adresse annoncée, souvent http://127.0.0.1:5173. Remplace src/App.vue par le composant de saisie de l'étape précédente et conserve src/main.js généré. Pour reprendre demain, rouvre carnet-vue et relance seulement dev. Les fichiers .vue sont transformés par cet outil ; un double-clic sur App.vue ne lance pas Vue.''',
      task:
          'Retrouve le champ et la salutation localement, enregistre un titre personnel, arrête puis relance le serveur et vérifie que ton code est resté dans src/App.vue.',
      question: 'Où lancer npm run dev pour reprendre le projet déjà créé ?',
      answers: [
        'Dans la barre d’adresse du navigateur.',
        'Dans un nouveau dossier vide pour recréer les fichiers à chaque séance.',
        'Dans carnet-vue, le dossier qui contient package.json.',
      ],
      correct: 2,
      feedback:
          'npm utilise les tâches du package.json du dossier courant. Les fichiers enregistrés restent sur disque ; le serveur doit être relancé pour transformer et servir leur interface.',
      documentTopics: ['vue-manual-5e70c46d0deb903f9f9e'],
    ),
    FoundationTopic(
      id: 'projet-liste',
      title: 'Composer un carnet Vue avec ajout, refus et retrait',
      language: 'Vue',
      explanation:
          r'''Le champ, les refs et les conditions permettent maintenant de garder une collection de découvertes pendant la session. Remplace src/App.vue dans carnet-vue par cet exemple complet et lance npm run dev. Un tableau JavaScript utilise des crochets et contient ici des objets : chacun rassemble un id numérique et un titre. push ajoute une entrée ; filter renvoie un tableau des entrées qui satisfont son test. Vue suit la modification du tableau enveloppé dans une ref. Dans le template, v-for produit une entrée li par mission et :key fournit son identité stable. Les titres identiques restent autorisés parce que l'id, attribué une fois lors de l'ajout, les distingue.''',
      example: r'''<script setup>
import { ref, useTemplateRef } from 'vue';
const champ = useTemplateRef('champ');
const saisie = ref('');
const missions = ref([]);
const erreur = ref('');
let prochainId = 1;

function ajouter() {
  const titre = saisie.value.trim();
  if (titre === '') {
    erreur.value = 'Écris une découverte.';
    return;
  }
  missions.value.push({ id: prochainId, titre: titre });
  prochainId = prochainId + 1;
  saisie.value = '';
  erreur.value = '';
}

function retirer(id) {
  champ.value?.focus();
  missions.value = missions.value.filter(function (mission) {
    return mission.id !== id;
  });
}
</script>

<template>
  <main>
    <h1>Le carnet des découvertes</h1>
    <form @submit.prevent="ajouter">
      <label for="titre">Découverte</label>
      <input id="titre" ref="champ" v-model="saisie">
      <button type="submit">Ajouter</button>
    </form>
    <p role="status">{{ erreur }}</p>
    <p>Découvertes : {{ missions.length }}</p>
    <p v-if="missions.length === 0">Le carnet est vide.</p>
    <ul>
      <li v-for="mission in missions" :key="mission.id">
        {{ mission.titre }}
        <button type="button" @click="retirer(mission.id)">Retirer {{ mission.titre }}</button>
      </li>
    </ul>
  </main>
</template>''',
      walkthrough:
          r'''if exécute un bloc quand son test est vrai ; return quitte ajouter avant push pour le texte vide après trim. @submit.prevent intercepte la soumission HTML et empêche son rechargement de page, y compris avec Entrée. prochainId est une variable interne, sans ref, car le template ne l'affiche pas ; elle augmente à chaque ajout et ne recule pas après un retrait. Les objets se construisent avec { nom: valeur } et leur point permet de lire id ou titre. v-for donne successivement chaque objet au nom mission. :key est une liaison de valeur, pas le texte littéral mission.id. Dans @click, retirer(mission.id) est une expression exécutée au moment du clic par Vue. filter garde les objets dont l'id est différent de celui choisi. Le champ se vide après un ajout et les erreurs précédentes sont retirées. Le carnet reste en mémoire et se vide au rechargement complet.''',
      task:
          'Essaie les espaces puis deux entrées Carte et une entrée <Lampe>. Retire une seule Carte, vérifie les chevrons affichés comme texte et le total de deux, puis retire tout. Depuis Vue 3.5, useTemplateRef("champ") retrouve l’élément marqué ref="champ". Avant le retrait, champ.value?.focus() rend le focus au champ s’il existe. Recommence au clavier, active Retirer avec Entrée puis tape Lampe sans cliquer. Vérifie aussi le retour au champ après le dernier retrait et le message vide après rechargement.',
      question:
          'Deux missions ont le titre Carte. Quelle entrée retirer(mission.id) supprime-t-il ?',
      answers: [
        'Toutes les entrées qui portent ce titre.',
        'Seulement l’entrée dont l’id est transmis, même si le titre est répété.',
        'Toujours la dernière entrée du tableau.',
      ],
      correct: 1,
      feedback:
          'Le filtre compare les identifiants et les clés du rendu utilisent ces mêmes identités. Le texte affiché peut être identique sans rendre deux entrées interchangeables.',
      documentTopics: [
        'vue-manual-fa9e49140d86eb2698b8',
        'vue-manual-7444f58d1c249999f4b5',
        'vue-manual-75f7345f59b926770409',
      ],
    ),
  ],
  'nodejs': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Node.js',
      language: 'JavaScript',
      explanation:
          r'''Node.js exécute JavaScript en dehors du navigateur. Il permet de fabriquer un outil de terminal, de lire un fichier ou de répondre à une demande web. JavaScript est le langage des instructions ; Node fournit le programme qui les exécute et des bibliothèques pour communiquer avec l'ordinateur. Tu vas construire un petit panneau de missions accessible dans le navigateur. Nous reprendrons les valeurs et les fonctions JavaScript, puis les fichiers, le HTML et les échanges HTTP. Tu peux donc commencer sans cours préalable. Observe d'abord un message dans le terminal, puis nous ajouterons progressivement des capacités jusqu'à obtenir une réponse de serveur que tu peux réellement consulter.''',
      example: r'''console.log('Le bureau des missions ouvre ses portes.');''',
      walkthrough:
          r'''console.log est une fonction d'affichage disponible avec Node. Le point accède à la fonction log de l'objet console ; les parenthèses contiennent la valeur à afficher. Les apostrophes délimitent une chaîne textuelle et le point-virgule termine l'instruction. Sous Node, ce message apparaît dans le terminal qui lance le programme. Il ne crée pas encore de page web. La prochaine étape indique comment enregistrer ce code puis demander à Node de l'exécuter.''',
      task:
          'Invente la phrase d’ouverture de ton bureau des missions et repère la partie textuelle de l’instruction.',
      question: 'Que fournit Node.js ?',
      answers: [
        'Un langage de balises pour les titres.',
        'Un environnement qui exécute JavaScript hors du navigateur.',
        'Une base de données obligatoire pour chaque fichier.',
      ],
      correct: 1,
      feedback:
          'JavaScript est le langage ; Node.js est un environnement d’exécution qui lui donne notamment accès aux fichiers et au réseau.',
      documentTopics: [
        'Introduction to Node.js',
        'Usage and example',
        'Differences between Node.js and the Browser',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer Node et lancer un fichier JavaScript',
      language: 'Bash',
      explanation:
          r'''Installe la dernière version de Node.js 24 LTS depuis nodejs.org, puis un éditeur comme VS Code. Crée un dossier missions-node et ouvre-le dans l'éditeur. Enregistre l'exemple précédent dans bonjour.js, un fichier texte dont l'extension indique du JavaScript. Ouvre Terminal puis Nouveau terminal : cette fenêtre reçoit les commandes et affiche leur sortie. Vérifie la version de Node et lance le fichier. npm est également installé ; il servira plus tard à gérer les bibliothèques d'un projet, mais aucun paquet supplémentaire n'est nécessaire pour nos premiers essais. Conserve ton code dans les fichiers et les commandes de lancement dans le terminal.''',
      example: r'''node --version
npm --version
node bonjour.js''',
      walkthrough:
          r'''Entre une commande puis Entrée et attends le retour de l'invite avant la suivante ; l'invite déjà affichée avant le curseur ne se recopie pas. Les deux premières lignes vérifient les outils. node bonjour.js lit le fichier depuis le dossier courant. Si le fichier est introuvable, rouvre missions-node dans l'éditeur puis son terminal et vérifie l'extension .js. cd suivi du chemin du dossier entre guillemets permet aussi de s'y déplacer. Après une modification, enregistre puis relance node bonjour.js. Ce programme se termine seul ; un serveur restera actif jusqu'à Ctrl+C.''',
      task:
          'Affiche deux annonces successives et vérifie que le terminal les montre dans l’ordre du fichier.',
      question: 'Quelle commande exécute bonjour.js ?',
      answers: ['node bonjour.js', 'npm --version seulement', 'cd console.log'],
      correct: 0,
      feedback:
          'node suivi du chemin du fichier exécute ce programme JavaScript. --version vérifie seulement la version d’un outil.',
      documentTopics: [
        'Run Node.js scripts from the command line',
        'Introduction to Node.js',
        'Usage and example',
      ],
    ),
    FoundationTopic(
      id: 'javascript-valeurs',
      title: 'Manipuler les valeurs et tester une condition',
      language: 'JavaScript',
      explanation:
          r'''Un programme manipule des valeurs. Les chaînes contiennent du texte entre apostrophes ; les nombres s'écrivent sans guillemets et les booléens valent true ou false. const donne un nom non réaffectable à une valeur, tandis que let permet une réaffectation. Un objet rassemble des propriétés nommées entre accolades. Nous allons représenter une mission et choisir une annonce selon les places restantes. if exécute un bloc si une comparaison est vraie ; else exécute l'autre. Essaie l'exemple dans bonjour.js pour distinguer les données, le calcul et l'affichage avant de les utiliser dans un serveur. Modifier une valeur suffit à explorer les deux cas possibles.''',
      example: r'''const mission = { titre: 'La forêt', places: 4 };
let inscrits = 3;
const restantes = mission.places - inscrits;
if (restantes > 0) {
  console.log(mission.titre, 'est ouverte');
} else {
  console.log('Équipe complète');
}''',
      walkthrough:
          r'''Les propriétés titre et places sont séparées par une virgule ; : associe leurs noms aux valeurs. mission.places lit 4. La soustraction calcule une place restante. > compare ce nombre à zéro et produit vrai, donc le premier bloc s'exécute. Les accolades après if regroupent ses instructions ; celles de else regroupent l'autre possibilité. console.log peut recevoir plusieurs valeurs séparées par des virgules. Remplace inscrits par 4 pour observer le message de l'autre branche.''',
      task:
          'Crée une mission de huit places et teste successivement sept puis huit inscrits.',
      question: 'Quel est le rôle du signe = dans const restantes = ... ?',
      answers: [
        'Comparer deux nombres.',
        'Créer une balise HTML.',
        'Affecter une valeur au nom restantes.',
      ],
      correct: 2,
      feedback:
          '= affecte la valeur calculée à restantes. Les comparaisons utilisent d’autres opérateurs, comme > ou ===.',
      documentTopics: [
        'How much JavaScript do you need to know to use Node.js?',
        'PDF JavaScript : variables et conditions',
      ],
    ),
    FoundationTopic(
      id: 'fonctions-modules',
      title: 'Réutiliser une fonction et importer un module',
      language: 'JavaScript',
      explanation:
          r'''Une fonction rassemble des instructions sous un nom. Ses paramètres reçoivent les valeurs fournies lors de l'appel et return renvoie le résultat. Pour réutiliser des outils déjà écrits, Node propose des modules. Un import récupère ce qu'un module expose, comme une fonction de calcul ou de lecture de fichier. Nous utiliserons les modules JavaScript modernes : crée essai.mjs dans missions-node et lance-le avec node essai.mjs. L'extension .mjs indique explicitement ce format à Node, même sans configuration supplémentaire. Le préfixe node: désigne un module intégré à Node. Cette étape prépare les imports réseau et fichiers sans ajouter une bibliothèque extérieure.''',
      example: r'''import { basename } from 'node:path';

function annonce(fichier) {
  return 'Mission chargée : ' + basename(fichier);
}
console.log(annonce('missions/foret.txt'));''',
      walkthrough:
          r'''import { basename } récupère un outil nommé dans node:path. Il extrait le dernier morceau d'un chemin. La fonction annonce reçoit un chemin textuel ; basename(fichier) lui donne ici foret.txt. Avec du texte, + assemble des chaînes et return transmet la phrase. annonce(...) déclenche le calcul, puis console.log l'affiche. Définir annonce seul ne l'exécute pas. Garde l'extension .mjs pour cet exemple et les suivants qui contiennent import.''',
      task:
          'Change le chemin pour missions/montagne.txt et crée deux annonces avec la même fonction.',
      question: 'Pourquoi utilisons-nous l’extension .mjs ici ?',
      answers: [
        'Pour transformer le texte en image.',
        'Pour indiquer à Node le format de module utilisant import.',
        'Pour démarrer automatiquement un navigateur.',
      ],
      correct: 1,
      feedback:
          '.mjs indique explicitement un module JavaScript moderne. Node peut ainsi interpréter import sans dépendre d’un réglage type dans package.json.',
      documentTopics: [
        'Modules: ECMAScript modules',
        'Usage and example',
        'PDF JavaScript : Les modules JavaScript – import et export',
      ],
    ),
    FoundationTopic(
      id: 'fichier-asynchrone',
      title:
          'Attendre la lecture d’un fichier sans confondre résultat et promesse',
      language: 'JavaScript',
      explanation:
          r'''Lire un fichier prend un temps que le programme ne contrôle pas exactement. Une opération asynchrone fournit une promesse de résultat ; await attend ce résultat avant de poursuivre les instructions qui en dépendent. Crée un fichier mission.txt contenant « Explorer la forêt » dans missions-node, puis lis-le depuis lecture.mjs. Le module node:fs/promises propose des fonctions de fichiers qui renvoient des promesses. Le nom du fichier est relatif au dossier depuis lequel tu lances Node. Un fichier absent peut faire échouer la lecture : try et catch permettent de présenter un message compréhensible. Tu découvres ainsi le cas de réussite et le cas d'erreur sur une opération concrète.''',
      example: r'''import { readFile } from 'node:fs/promises';

try {
  const texte = await readFile('mission.txt', 'utf8');
  console.log(texte);
} catch (erreur) {
  console.log('Lecture impossible : vérifie le fichier et son accès.');
}''',
      walkthrough:
          r'''readFile reçoit le chemin et l'encodage utf8 pour obtenir du texte. await récupère le résultat de sa promesse et peut être utilisé à ce niveau d'un fichier .mjs. try contient le travail susceptible d'échouer ; catch reçoit l'erreur si la lecture échoue. Le fichier peut manquer ou être présent sans que le programme ait le droit de le lire : le message annonce donc une lecture impossible. erreur permettrait de consulter un diagnostic détaillé. Lance node lecture.mjs depuis missions-node pour lire le fichier voisin.''',
      task:
          'Lis ta mission, puis renomme temporairement mission.txt pour vérifier le message d’erreur.',
      question: 'À quoi sert await devant readFile ?',
      answers: [
        'À obtenir le texte avant d’exécuter l’affichage qui en dépend.',
        'À créer le fichier manquant.',
        'À transformer Node en navigateur.',
      ],
      correct: 0,
      feedback:
          'readFile renvoie une promesse. await attend sa réussite pour fournir la valeur ; si elle échoue, le contrôle passe ici à catch.',
      documentTopics: ['nodejs-manual-bed4f29f776d183434fe-53'],
    ),
    FoundationTopic(
      id: 'http-html',
      title: 'Comprendre ce qu’un navigateur demande à un serveur',
      language: 'HTML',
      explanation:
          r'''Le navigateur envoie une requête HTTP lorsqu'on ouvre une adresse de site. Le serveur reçoit notamment un chemin, puis prépare une réponse avec un statut et un contenu. Le statut 200 signifie que la demande a réussi. Un en-tête Content-Type indique comment lire le contenu, par exemple text/html pour une page. HTML structure ce contenu avec des balises : h1 est un titre et p un paragraphe. Les balises fermantes commencent par /. Avant d'écrire le serveur Node, lis la page que nous allons envoyer. Elle ne nécessite ni React ni autre framework ; une petite réponse HTML suffit pour observer tout le trajet.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Mission</title></head>
<body>
  <h1>Mission du jour</h1>
  <p>Explorer la forêt des lucioles.</p>
</body>
</html>''',
      walkthrough:
          r'''doctype annonce un document HTML. html porte la langue avec lang="fr" ; head regroupe les informations et body le contenu visible. meta charset="utf-8" permet de lire les accents et title nomme l'onglet. h1 et p délimitent leurs textes. Tu peux déjà enregistrer cela dans une page .html et l'ouvrir localement pour voir le résultat. Le serveur suivant enverra une réponse par le réseau local, avec les en-têtes nécessaires pour que le navigateur lise ce HTML correctement.''',
      task:
          'Imagine le titre et le paragraphe de ta réponse, puis explique la différence entre une requête et son contenu reçu.',
      question: 'À quoi sert Content-Type: text/html dans une réponse ?',
      answers: [
        'À définir le nom du dossier Node.',
        'À signaler que le contenu est une page HTML.',
        'À installer JavaScript chez le visiteur.',
      ],
      correct: 1,
      feedback:
          'Content-Type indique le format du contenu envoyé. Le navigateur sait ainsi traiter le corps de la réponse comme du HTML.',
      documentTopics: [
        'An Example Node.js Application',
        'HTTP',
        "Anatomie d'un document HTML",
      ],
    ),
    FoundationTopic(
      id: 'serveur',
      title: 'Servir sa première page avec node:http',
      language: 'JavaScript',
      explanation:
          r'''Crée serveur.mjs dans missions-node avec l'exemple, puis lance node serveur.mjs depuis ce dossier. Le programme reste actif : il attend des requêtes. Ouvre http://127.0.0.1:3000 dans le navigateur. createServer reçoit une fonction qui sera appelée à chaque demande avec deux objets : la requête et la réponse. Nous indiquons le statut et le format, puis end termine la réponse en envoyant son contenu. listen choisit l'adresse et le port à écouter. Tu disposes maintenant d'un serveur local complet pour ce premier usage. Modifie le contenu, arrête Node avec Ctrl+C, relance-le et actualise le navigateur pour vérifier ta nouvelle version.''',
      example: r'''import { createServer } from 'node:http';

const serveur = createServer(function (requete, reponse) {
  reponse.statusCode = 200;
  reponse.setHeader('Content-Type', 'text/html; charset=utf-8');
  reponse.end('<h1>Mission du jour</h1><p>Retrouver la boussole.</p>');
});
serveur.listen(3000, '127.0.0.1');''',
      walkthrough:
          r'''node:http est intégré, donc aucun npm install n'est nécessaire. La fonction passée à createServer n'a pas de nom : elle sera appelée plus tard par Node. requete représente la demande ; reponse fournit les méthodes pour répondre. Le point accède à statusCode, setHeader et end. 127.0.0.1 limite l'écoute à ton ordinateur et 3000 choisit le port. Si ce port est déjà pris, arrête l'autre essai ou choisis un autre nombre et utilise-le aussi dans l'adresse du navigateur.''',
      task:
          'Transforme la réponse en panneau de mission avec un titre et deux paragraphes, puis vérifie dans le navigateur.',
      question:
          'Quelle instruction termine la réponse et envoie ici son contenu ?',
      answers: ['import', 'serveur.listen uniquement', 'reponse.end(...)'],
      correct: 2,
      feedback:
          'end termine la réponse HTTP et peut fournir son contenu. listen démarre l’écoute ; setHeader annonce le format envoyé.',
      documentTopics: [
        'nodejs-manual-17e8224c37a26c84fb73-165',
        'nodejs-manual-17e8224c37a26c84fb73-86',
      ],
    ),
    FoundationTopic(
      id: 'donnees-json',
      title: 'Décoder un fichier de données puis contrôler sa forme',
      language: 'JavaScript',
      explanation:
          r'''JSON est un format de données textuelles : ["Carte", "Lampe"] représente une liste de deux chaînes. Les guillemets doubles y sont obligatoires et on n'y écrit ni fonction ni commentaire. JSON.parse transforme ce texte en valeurs JavaScript ; une syntaxe invalide provoque une erreur. Mais un JSON lisible peut encore avoir la mauvaise forme, comme {"titre":"Carte"}. Crée donnees.mjs dans missions-node avec cette fonction exportée. Elle exige un tableau de textes non vides, nettoie leurs espaces extérieurs et accepte une liste vide. Le code qui appelle cette règle pourra ensuite choisir un message de terminal ou une réponse HTTP. Cette séparation garde les vérifications réutilisables.''',
      example: r'''// donnees.mjs
export function lireTitres(texte) {
  const donnees = JSON.parse(texte);
  if (!Array.isArray(donnees)) {
    throw new Error('Tableau attendu.');
  }
  const titres = [];
  for (const titre of donnees) {
    if (typeof titre !== 'string' || titre.trim() === '') {
      throw new Error('Titre textuel non vide attendu.');
    }
    titres.push(titre.trim());
  }
  return titres;
}''',
      walkthrough:
          r'''export rend lireTitres importable depuis un autre module. Array.isArray teste la collection et typeof indique le type d'une valeur. || signifie « ou » et s'arrête si son premier test est vrai : trim n'est donc jamais appelé sur un nombre. throw new Error termine le chemin courant en signalant un refus ; l'appelant devra le recevoir dans catch. for...of parcourt les entrées, push remplit un tableau local neuf et return le fournit. Crée essai-json.mjs contenant import { lireTitres } from './donnees.mjs'; console.log(lireTitres('[" Carte ", "Lampe"]')); puis lance node essai-json.mjs depuis missions-node. Le tableau affiché contient Carte et Lampe. Remplace la chaîne par '[]' puis '[1]' pour observer le succès vide et l'erreur de type. La fonction n'a ni lu ni écrit un fichier de données par elle-même.''',
      task:
          'Essaie le tableau normal, [], un objet, [1], [null] et un JSON tronqué. Reprends try/catch de la lecture asynchrone pour afficher un refus compréhensible dans essai-json.mjs.',
      question:
          'JSON.parse accepte {"titre":"Carte"}. Pourquoi lireTitres le refuse-t-il quand même ?',
      answers: [
        'Parce que ce JSON est un objet et que le contrat exige un tableau de titres.',
        'Parce que JSON ne permet jamais de stocker du texte.',
        'Parce que parse lance automatiquement un serveur.',
      ],
      correct: 0,
      feedback:
          'La syntaxe JSON et le contrat métier sont deux vérifications distinctes. parse décode une représentation ; Array.isArray et les tests d’entrées déterminent si elle convient à cette fonction.',
      documentTopics: [
        'https://developer.mozilla.org/fr/docs/Web/JavaScript/Reference/Global_Objects/JSON/parse',
        'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide/Control_flow_and_error_handling',
      ],
    ),
    FoundationTopic(
      id: 'serveur-donnees',
      title: 'Relier lecture asynchrone, JSON validé et statuts HTTP',
      language: 'JavaScript',
      explanation:
          r'''Relions le serveur et la lecture de fichiers déjà appris. Dans missions-node, crée missions.json avec ["Carte", "Lampe"], garde donnees.mjs et crée serveur-json.mjs avec cet exemple. Lance node serveur-json.mjs puis ouvre http://127.0.0.1:3000/missions. Le fichier est lu à chaque consultation, donc modifier ses données ne demande pas de redémarrer le serveur. Un fichier absent, illisible ou invalide produit un échec 500, tandis qu'une vraie liste vide produit 200 avec []. La fonction async peut attendre readFile dans le gestionnaire ; try/catch entoure tout le travail asynchrone susceptible d'échouer avant la réponse. Aucune donnée n'est écrite par ce serveur.''',
      example: r'''import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { lireTitres } from './donnees.mjs';

const fichier = new URL('./missions.json', import.meta.url);
const serveur = createServer(async function (requete, reponse) {
  reponse.setHeader('Content-Type', 'application/json; charset=utf-8');
  if (requete.url !== '/missions') {
    reponse.statusCode = 404;
    reponse.end(JSON.stringify({ erreur: 'Adresse introuvable.' }));
    return;
  }
  if (requete.method !== 'GET') {
    reponse.statusCode = 405;
    reponse.setHeader('Allow', 'GET');
    reponse.end(JSON.stringify({ erreur: 'GET attendu.' }));
    return;
  }
  try {
    const texte = await readFile(fichier, 'utf8');
    const titres = lireTitres(texte);
    reponse.statusCode = 200;
    reponse.end(JSON.stringify(titres));
  } catch (erreur) {
    console.error(erreur);
    reponse.statusCode = 500;
    reponse.end(JSON.stringify({ erreur: 'Missions indisponibles.' }));
  }
});
serveur.listen(3000, '127.0.0.1');''',
      walkthrough:
          r'''import.meta.url désigne l'adresse du module exécuté et new URL construit ici celle du fichier voisin. Ce chemin ne dépend donc plus du dossier courant comme notre premier readFile. JSON.stringify fait l'opération inverse de parse : il prépare un texte JSON à envoyer. Les contrôles d'adresse et de méthode renvoient leur réponse puis return termine le gestionnaire, évitant deux end pour la même requête. Ce premier routage compare volontairement le chemin exact, sans paramètres de recherche : /missions?tri=nom reçoit aussi 404. La réussite attendue est 200 avec ["Carte","Lampe"]. Le catch journalise le diagnostic détaillé dans le terminal, mais répond au navigateur avec un message stable sans chemin interne. Remplace le fichier par [] : il doit rester distinct de l'erreur. Renomme-le temporairement pour observer 500, puis restaure-le et actualise.''',
      task:
          'Compare /missions, /absente, la liste vide et le fichier absent avec F12 > Réseau. Essaie aussi un JSON tronqué puis [1]. Restaure le fichier normal et vérifie que la réponse 200 revient sans relancer le serveur.',
      question:
          'Pourquoi ne pas remplacer une lecture échouée par [] avec le statut 200 ?',
      answers: [
        'Parce que readFile interdit les fichiers vides dans tous les cas.',
        'Parce que 200 déclenche forcément une écriture en base.',
        'Parce que cela ferait passer une indisponibilité des données pour une collection réellement vide.',
      ],
      correct: 2,
      feedback:
          'Le statut et le corps expriment des situations différentes : 200 avec [] est une lecture réussie d’une liste vide ; 500 signale ici que le serveur n’a pas pu fournir des données valides.',
      documentTopics: [
        'nodejs-manual-17e8224c37a26c84fb73-165',
        'nodejs-manual-17e8224c37a26c84fb73-86',
        'nodejs-manual-cf80c1633ce99664abc9-17',
        'nodejs-manual-bed4f29f776d183434fe-53',
      ],
    ),
    FoundationTopic(
      id: 'tests-donnees',
      title: 'Exécuter les règles de données et un trajet HTTP en Node',
      language: 'JavaScript',
      explanation:
          r'''Node 24 fournit son propre lanceur node:test : une fonction test reçoit un nom et un scénario. Les assertions de node:assert/strict comparent les valeurs et provoquent un échec si une attente n'est pas satisfaite. Crée donnees.test.mjs dans missions-node avec cet exemple, conserve donnees.mjs et remets missions.json à ["Carte", "Lampe"]. Dans un premier terminal, garde node serveur-json.mjs actif ; dans un second, lance node --test donnees.test.mjs. Les trois premiers tests appellent la vraie règle de données et le dernier envoie de vraies requêtes au serveur local. Aucun paquet supplémentaire n'est installé et un serveur arrêté fait échouer le cas HTTP.''',
      example: r'''import test from 'node:test';
import assert from 'node:assert/strict';
import { lireTitres } from './donnees.mjs';

test('nettoie les titres sans changer leur ordre', function () {
  assert.deepEqual(lireTitres('[" Carte ", "Lampe"]'), ['Carte', 'Lampe']);
});

test('accepte une collection vide', function () {
  assert.deepEqual(lireTitres('[]'), []);
});

test('refuse syntaxe, structure et entrées invalides', function () {
  for (const texte of ['{', '{}', '[1]', '[null]', '["   "]']) {
    assert.throws(function () { lireTitres(texte); }, Error);
  }
});

test('répond en JSON et distingue route et méthode', async function () {
  const base = 'http://127.0.0.1:3000';
  const liste = await fetch(base + '/missions');
  assert.equal(liste.status, 200);
  assert.deepEqual(await liste.json(), ['Carte', 'Lampe']);
  const absente = await fetch(base + '/absente');
  assert.equal(absente.status, 404);
  const post = await fetch(base + '/missions', { method: 'POST' });
  assert.equal(post.status, 405);
  assert.equal(post.headers.get('allow'), 'GET');
});''',
      walkthrough:
          r'''deepEqual compare les entrées des tableaux ; equal compare strictement les statuts et le texte d'en-tête. throws reçoit une fonction à appeler et exige qu'elle lance une erreur de la famille Error, dont les erreurs de syntaxe JSON font partie. Ne lance pas lireTitres avant de le transmettre à throws : c'est le test qui doit observer son échec. for...of répète ce contrôle pour les cinq textes invalides. Dans le dernier test, fetch est disponible dans Node et fournit une promesse ; await attend la réponse, puis json attend et décode son corps. Le bilan attendu est quatre tests et zéro échec. Change seulement l'attente ['Carte', 'Lampe'] du premier test en ['Lampe', 'Carte'] : le test doit échouer, puis restaure-la. Cela vérifie aussi que l'ordre fait partie du contrat.''',
      task:
          'Exécute les quatre tests, provoque puis corrige le défaut d’attente. Ajoute un cas de titres Unicode. Pour le serveur, relève aussi manuellement son 500 avec le fichier renommé, puis restaure-le avant de relancer le test HTTP normal.',
      question:
          'Pourquoi assert.throws reçoit-il une fonction plutôt que lireTitres(texte) déjà appelé ?',
      answers: [
        'Pour cacher le contenu du fichier à Node.',
        'Pour que l’assertion déclenche elle-même l’appel et observe l’erreur attendue.',
        'Pour ignorer tous les échecs de JSON.parse.',
      ],
      correct: 1,
      feedback:
          'L’assertion doit entourer l’opération susceptible d’échouer. Une erreur levée avant l’appel d’assert.throws ne serait pas reçue par ce contrôle et ferait échouer le scénario hors de son attente.',
      documentTopics: [
        'nodejs-manual-b052e451e4ebfba2666d',
        'nodejs-manual-b052e451e4ebfba2666d-20',
        'nodejs-manual-ce6f42cc85505d126552-17',
        'nodejs-manual-ce6f42cc85505d126552-34',
        'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
      ],
    ),
  ],
  'aspnet-core': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à ASP.NET Core',
      language: 'C#',
      explanation:
          r'''ASP.NET Core permet de créer des applications web avec C# et la plateforme .NET. Une application serveur attend les demandes des navigateurs ou d'autres programmes, puis prépare des réponses. Tu vas construire un petit service de missions, d'abord avec un texte, puis une page et des données. Ce cours reprend les fichiers, le terminal, les valeurs et les fonctions C#, ainsi que le HTML et les échanges HTTP. Aucun autre cours n'est nécessaire pour commencer. Reproduis une étape, vérifie son résultat puis essaie le défi. Nous utiliserons une application minimale pour garder le trajet d'une requête visible avant d'introduire des contrôleurs ou une base de données.''',
      example: r'''Console.WriteLine("Le bureau des missions démarre.");''',
      walkthrough:
          r'''Cette première instruction C# affiche un message dans le terminal. Console est un outil de .NET et le point donne accès à sa méthode WriteLine. Les parenthèses contiennent une chaîne textuelle délimitée par des guillemets ; le point-virgule termine l'instruction. Ce message de diagnostic n'est pas encore une réponse web. Il montre la différence entre écrire pour la personne qui lance le programme et répondre au navigateur qui demandera une page.''',
      task:
          'Choisis le message de démarrage de ton service et repère les caractères qui délimitent son texte.',
      question:
          'Quel langage utiliserons-nous pour écrire le serveur ASP.NET Core ?',
      answers: [
        'HTML uniquement.',
        'Un format de photo.',
        'C# sur la plateforme .NET.',
      ],
      correct: 2,
      feedback:
          'ASP.NET Core utilise ici C# et .NET pour le programme serveur. Le HTML servira à décrire le contenu de certaines réponses.',
      documentTopics: [
        'Tutoriel : Créer une API minimale avec ASP.NET Core',
        'Overview',
        'Applications d’API HTTP',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer le SDK .NET et ouvrir un serveur local',
      language: 'Bash',
      explanation:
          r'''Installe le SDK .NET 10 depuis dotnet.microsoft.com : le SDK contient les outils pour construire le programme, en plus de ce qui permet de l'exécuter. Installe VS Code et son extension C# Dev Kit, puis ouvre un terminal dans le dossier où ranger tes projets. Les commandes créent un projet web minimal nommé Carnet et démarrent son serveur sur une adresse locale fixe. Ouvre le dossier Carnet dans l'éditeur et http://127.0.0.1:5050 dans le navigateur. Le modèle affiche un premier message. Program.cs contient le démarrage du serveur ; nous allons l'examiner progressivement. Le terminal doit rester ouvert pendant les essais.''',
      example: r'''dotnet --info
dotnet new web -o Carnet --framework net10.0
cd Carnet
dotnet run --no-launch-profile --urls http://127.0.0.1:5050''',
      walkthrough:
          r'''Saisis une commande puis Entrée et attends sa fin ; l'invite déjà affichée avant le curseur ne se recopie pas. dotnet --info doit lister un SDK .NET 10 : un environnement d'exécution seul ne suffit pas. new web crée le modèle ; -o choisit le dossier et --framework la version. cd Carnet change le dossier courant pour celui qui contient Carnet.csproj. run construit puis exécute le programme ; --urls fixe l'adresse locale. Ctrl+C arrête ce serveur. Pour reprendre plus tard, ouvre Carnet dans l'éditeur puis relance seulement la dernière commande, après avoir enregistré le code.''',
      task:
          'Ouvre le message du modèle, puis retrouve Program.cs et le fichier Carnet.csproj dans l’éditeur.',
      question:
          'Quelle différence distingue le SDK d’un simple environnement d’exécution ?',
      answers: [
        'Le SDK fournit aussi les outils pour créer et construire le programme.',
        'Le SDK est seulement une image de la page.',
        'Le SDK remplace le navigateur.',
      ],
      correct: 0,
      feedback:
          'Le SDK contient les outils de développement .NET nécessaires à dotnet new et à la construction. L’environnement d’exécution seul ne suffit pas pour cet atelier.',
      documentTopics: [
        'Prerequisites',
        'Créez un projet d’API',
        'Examiner le code',
      ],
    ),
    FoundationTopic(
      id: 'csharp-valeurs',
      title: 'Manipuler texte, nombres et conditions en C#',
      language: 'C#',
      explanation:
          r'''C# associe un type aux valeurs pour distinguer ce qu'on peut en faire. string représente du texte, int un entier et bool un vrai ou faux. Une variable donne un nom à une valeur et = lui affecte son contenu. Les calculs numériques utilisent des opérateurs comme -, tandis qu'un test peut utiliser >. if exécute un bloc quand le test est vrai ; else choisit l'autre possibilité. Pour essayer l'exemple dans notre projet, ajoute-le au début de Program.cs avant les instructions générées, puis relance le serveur. Les messages apparaîtront dans le terminal sans changer encore la réponse du site.''',
      example: r'''string mission = "La forêt des lucioles";
int places = 6;
int inscrits = 4;
bool ouverte = places > inscrits;
if (ouverte)
{
    Console.WriteLine(mission + " : places disponibles");
}
else
{
    Console.WriteLine("Équipe complète");
}''',
      walkthrough:
          r'''Chaque déclaration annonce un type, un nom et une valeur initiale. Les guillemets entourent le texte ; les nombres n'en ont pas. ouverte reçoit le résultat de la comparaison 6 > 4, donc true. if lit ce booléen et choisit son bloc entre accolades. + assemble ici deux textes. Les points-virgules terminent les instructions simples. Change inscrits en 6 et relance pour vérifier l'autre branche. Tu peux ensuite retirer ce bloc d'essai avant de remplacer entièrement Program.cs aux étapes suivantes.''',
      task:
          'Teste une mission ouverte puis complète, et annonce le nombre de places avec une variable int.',
      question: 'Quel type représente la valeur vraie ou fausse du test ?',
      answers: ['string', 'bool', 'int uniquement'],
      correct: 1,
      feedback:
          'bool représente true ou false. Une comparaison produit cette valeur, que if utilise pour choisir un bloc.',
      documentTopics: [
        'Examiner le code',
        'Classes de contexte de modèle et de base de données',
        'bool (référence C#)',
        'Instructions de sélection - if, if-else et switch',
      ],
    ),
    FoundationTopic(
      id: 'fonctions',
      title: 'Créer une fonction qui prépare un message',
      language: 'C#',
      explanation:
          r'''Une fonction regroupe un travail réutilisable sous un nom. Elle peut recevoir des paramètres et renvoyer une valeur avec return. Le type écrit avant le nom indique la nature de ce résultat. Dans un Program.cs utilisant des instructions au niveau principal, une fonction locale peut être écrite à côté de ces instructions. Nous allons préparer un message à partir d'un titre de mission. Cette forme servira bientôt de gestionnaire de route : ASP.NET Core appellera une fonction lorsqu'une demande correspondra à une adresse. Apprends d'abord à faire un appel explicite et à reconnaître la valeur rendue avant de laisser le serveur choisir le moment de l'appel.''',
      example: r'''Console.WriteLine(Annonce("La forêt"));

static string Annonce(string titre)
{
    return "Mission : " + titre;
}''',
      walkthrough:
          r'''Annonce reçoit un paramètre titre de type string et renvoie une string. return fournit la phrase à l'appelant. Annonce("La forêt") exécute la fonction ; Console.WriteLine affiche ensuite la valeur reçue. static indique ici que la fonction n'utilise pas de variables capturées autour d'elle. Les accolades délimitent le corps. Tu peux essayer l'appel au début du Program.cs généré et placer la définition après ses instructions existantes. Le nom seul permettra ensuite de transmettre la fonction au routage.''',
      task:
          'Prépare deux annonces avec des titres différents et vérifie leurs résultats dans le terminal.',
      question: 'Que signifie string avant le nom Annonce ?',
      answers: [
        'La fonction renvoie une valeur textuelle.',
        'Le fichier doit s’appeler string.cs.',
        'La fonction s’exécute seulement dans un navigateur.',
      ],
      correct: 0,
      feedback:
          'Le type de retour string annonce un résultat textuel. Le paramètre possède aussi son type, et return fournit la valeur correspondante.',
      documentTopics: [
        'Utilisez l’API TypedResults',
        'Les méthodes Map<HttpVerb> peuvent appeler des méthodes de gestionnaire de routage',
        'Méthodes (Guide de programmation C#)',
      ],
    ),
    FoundationTopic(
      id: 'http-html',
      title: 'Lire une requête et comprendre sa réponse HTML',
      language: 'HTML',
      explanation:
          r'''HTTP est la manière dont le navigateur échange des demandes et des réponses avec notre serveur. Ouvrir une adresse envoie généralement une requête GET pour consulter son contenu. La réponse contient un statut, comme 200 pour une réussite, et un corps, comme du texte ou du HTML. Le HTML décrit les rôles visibles à l'aide de balises : h1 représente un titre et p un paragraphe. Un attribut comme lang="fr" apporte une précision supplémentaire. Lis l'exemple comme une page à envoyer ; il ne contient aucun C#. Nous allons ensuite demander à une fonction serveur de fournir ce genre de contenu avec le format adapté.''',
      example: r'''<!doctype html>
<html lang="fr">
<head><meta charset="utf-8"><title>Mission</title></head>
<body>
  <h1>La forêt des lucioles</h1>
  <p>Départ samedi à dix heures.</p>
</body>
</html>''',
      walkthrough:
          r'''html contient l'ensemble du document. head regroupe les informations, dont title pour l'onglet et meta pour l'encodage des accents. body contient le titre et le paragraphe affichés. Les balises fermantes utilisent / ; meta ne possède pas de fermeture. Tu peux ouvrir ce texte depuis un fichier .html pour observer la page statique. Une réponse serveur devra annoncer text/html pour que le navigateur la lise comme une page, plutôt que d'afficher les balises comme du texte brut.''',
      task:
          'Prépare le titre et l’horaire de ta mission, puis distingue la requête GET de son contenu HTML reçu.',
      question: 'Quel élément indique le format HTML d’une réponse HTTP ?',
      answers: [
        'Le nom du clavier.',
        'Le type int de toutes les variables.',
        'L’en-tête Content-Type avec text/html.',
      ],
      correct: 2,
      feedback:
          'Content-Type annonce le format de la réponse. text/html permet au navigateur de traiter le contenu comme une page HTML.',
      documentTopics: [
        'Valeurs de retour',
        'Applications d’API HTTP',
        "Anatomie d'un document HTML",
      ],
    ),
    FoundationTopic(
      id: 'premiere-route',
      title: 'Relier GET / à un gestionnaire C#',
      language: 'C#',
      explanation:
          r'''Une route relie une méthode HTTP et un chemin à une fonction. Remplace entièrement Program.cs par l'exemple, puis relance le projet sur l'adresse locale déjà utilisée. CreateBuilder prépare les réglages du serveur et Build crée l'application. MapGet associe une consultation GET du chemin / à la fonction Accueil. Le serveur appelle cette fonction lorsque le navigateur demande la racine du site, puis transforme son résultat textuel en réponse. Run démarre l'écoute et garde le programme actif. Notre application possède maintenant un trajet que tu peux expliquer ligne par ligne. Une adresse non déclarée n'obtient pas le même contenu et renvoie une page introuvable.''',
      example: r'''var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", Accueil);
app.Run();

static string Accueil()
{
    return "Le bureau des missions est ouvert.";
}''',
      walkthrough:
          r'''var demande à C# de déduire le type de builder et app à partir des valeurs créées. args représente les arguments de lancement fournis au programme. Le point appelle les méthodes de ces objets. MapGet reçoit le chemin et Accueil sans parenthèses : la fonction sera exécutée à la demande. Sa définition renvoie une string. app.Run utilise les réglages de lancement, dont notre option --urls. Enregistre, arrête le serveur précédent puis relance pour tester la nouvelle version.''',
      task:
          'Crée une seconde fonction et une route /mission qui renvoie le nom de ton aventure.',
      question: 'Quand le serveur appelle-t-il Accueil dans cet exemple ?',
      answers: [
        'Quand une requête GET correspond au chemin /.',
        'Seulement quand on ouvre Program.cs.',
        'À chaque caractère tapé dans l’éditeur.',
      ],
      correct: 0,
      feedback:
          'MapGet enregistre le gestionnaire. ASP.NET Core l’appelle ensuite lorsqu’une demande GET correspond au chemin déclaré.',
      documentTopics: [
        'Examiner le code',
        'Examinez les points de terminaison GET',
        'Utilisez l’API TypedResults',
      ],
    ),
    FoundationTopic(
      id: 'reponse-html',
      title: 'Renvoyer une petite page avec le bon format',
      language: 'C#',
      explanation:
          r'''Une chaîne renvoyée directement par le gestionnaire est traitée comme du texte. Pour répondre avec une page, il faut annoncer son format HTML. Results.Content permet de choisir ce contenu et son type. Nous utilisons maintenant une petite fonction sans nom écrite avec () => : les parenthèses vides annoncent l'absence de paramètre et la flèche introduit le résultat. Elle joue le même rôle que la fonction Accueil précédente, avec une notation plus courte. Remplace Program.cs par l'exemple, relance et observe que h1 devient un titre. Les données de cette page sont entièrement fixes pour garder un résultat simple et éviter d'insérer une saisie non préparée dans le HTML.''',
      example: r'''var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => Results.Content(
    "<h1>Mission forêt</h1><p>Retrouver les lucioles.</p>",
    "text/html; charset=utf-8"));

app.Run();''',
      walkthrough:
          r'''() => crée une fonction anonyme, appelée aussi lambda, que MapGet conserve comme gestionnaire. Results.Content fabrique un résultat HTTP ; son premier argument est le contenu et le second son format. Les balises se trouvent dans une chaîne C# entre guillemets. Le navigateur les reçoit et construit un titre et un paragraphe. Le type charset=utf-8 indique comment lire les accents. Les parenthèses finales ferment Content puis MapGet ; le point-virgule termine l'instruction d'enregistrement de route.''',
      task:
          'Ajoute un deuxième paragraphe fixe à la page et vérifie qu’aucune balise ne s’affiche comme du texte brut.',
      question: 'Quel rôle joue () => dans cette route ?',
      answers: [
        'Nommer un dossier de pages.',
        'Définir une fonction sans paramètre qui fournit le résultat.',
        'Comparer deux chaînes de caractères.',
      ],
      correct: 1,
      feedback:
          'La lambda est une fonction passée à MapGet. ASP.NET Core l’appelle au moment de la demande pour obtenir le résultat HTTP.',
      documentTopics: [
        'Valeurs de retour',
        'Remplacez l’exemple WeatherForecast par l’API Todo',
        'Examiner le code',
      ],
    ),
    FoundationTopic(
      id: 'json-route',
      title: 'Recevoir un numéro et répondre en JSON',
      language: 'C#',
      explanation:
          r'''Une API fournit des données à d'autres programmes. Elle peut renvoyer du JSON, un format textuel qui associe des noms à des valeurs. Dans une route, un segment entre accolades reçoit une valeur variable du chemin. Nous allons accepter un numéro de mission entier, puis renvoyer soit des données, soit un refus si le numéro est trop petit. Le type int du paramètre indique ce que le gestionnaire attend. La contrainte :int dans la route précise aussi ce format. Cette première vérification n'utilise pas de base : elle montre comment une entrée reçue influence une réponse et son statut, avant de conserver de vrais enregistrements.''',
      example: r'''var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/missions/{numero:int}", (int numero) =>
{
    if (numero < 1) return Results.BadRequest("Numéro positif attendu.");
    return Results.Ok(new { numero, titre = "La forêt" });
});

app.Run();''',
      walkthrough:
          r'''Remplace entièrement Program.cs puis relance le serveur avec la même commande dotnet run. /missions/2 fournit 2 au paramètre numero. < compare ce nombre à un ; BadRequest produit 400 pour une entrée refusée. new { ... } crée un objet simple converti en JSON et Ok annonce 200. /missions/0 déclenche le refus. /missions/abc ne correspond pas à la contrainte int : le gestionnaire n'est pas appelé et l'application renvoie 404. Pour consulter ces statuts, ouvre F12 > Réseau avant d'actualiser la page et sélectionne la requête du document.''',
      task:
          'Compare les réponses de /missions/1, /missions/0 et /missions/abc, puis explique la différence.',
      question:
          'Quels statuts répondent aux chemins /missions/2, /missions/0 puis /missions/abc ?',
      answers: [
        '200, 200 et 200 : la route accepte tout.',
        '400, 404 et 200.',
        '200, 400 et 404.',
      ],
      correct: 2,
      feedback:
          '2 correspond à la contrainte int et passe le test : Ok répond 200. 0 correspond à int mais échoue au test métier : BadRequest répond 400. abc ne correspond pas à la route contrainte ; dans cette application sans autre route, la réponse est 404.',
      documentTopics: [
        'https://learn.microsoft.com/en-us/aspnet/core/tutorials/min-web-api?view=aspnetcore-10.0',
      ],
    ),
    FoundationTopic(
      id: 'collection-missions',
      title: 'Répondre depuis une collection et vérifier ses bornes',
      language: 'C#',
      explanation:
          r'''Une API doit souvent consulter plusieurs données plutôt que fabriquer le même titre pour chaque numéro. List<string> est une collection ordonnée de chaînes ; le type entre chevrons décrit ses entrées. Remplace Program.cs dans Carnet par cet exemple complet. Les accolades après new List<string> donnent les titres initiaux, séparés par des virgules. Count indique leur nombre et les crochets lisent une position, dont la première vaut zéro. Les numéros exposés ici commencent à un : on les convertit en position avec numero - 1 après contrôle. Cette petite liste est fixe pendant l'exécution ; ses numéros de position ne sont pas des identifiants durables de base de données.''',
      example: r'''var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
var missions = new List<string> { "La forêt", "Le jardin" };

app.MapGet("/missions", () => Results.Ok(missions));
app.MapGet("/missions/{numero:int}", (int numero) =>
{
    if (numero < 1) return Results.BadRequest("Numéro positif attendu.");
    if (numero > missions.Count) return Results.NotFound();
    return Results.Ok(new { numero, titre = missions[numero - 1] });
});

app.Run();''',
      walkthrough:
          r'''Depuis Carnet, lance dotnet run --no-launch-profile --urls http://127.0.0.1:5050. /missions répond 200 avec les deux titres en tableau JSON ; /missions/1 et /missions/2 donnent chacun leur titre réel. Le contrôle de Count évite un accès au-delà de la fin : /missions/3 répond 404, tandis que /missions/0 répond 400 avant les crochets. /missions/abc reste 404 car la contrainte int ne correspond pas. Les lambdas lisent la même variable missions déclarée avant leur enregistrement. Les imports usuels de List sont fournis implicitement par le projet web généré. Arrête avec Ctrl+C, remplace l'initialisation par new List<string>() puis relance : /missions doit donner [] et /missions/1 doit répondre 404 sans erreur d'indice. F12 > Réseau permet de lire les statuts ; restaure les titres après l'essai.''',
      task:
          'Teste les deux titres, le premier numéro absent, zéro et la collection vide. Ajoute ensuite une troisième mission dans le code, relance et vérifie que seule la nouvelle borne de présence change.',
      question:
          'Pourquoi lire missions[numero - 1] seulement après les deux contrôles ?',
      answers: [
        'Parce que Results.Ok peut lire des indices absents sans aucune erreur.',
        'Parce que les positions commencent à zéro et doivent rester entre zéro et Count - 1.',
        'Parce que List interdit plus de deux titres.',
      ],
      correct: 1,
      feedback:
          'Le numéro public 1 correspond à la position 0. Les contrôles évitent aussi bien un indice négatif qu’un indice égal ou supérieur au nombre d’entrées, y compris lorsque la collection est vide.',
      documentTopics: [
        'https://learn.microsoft.com/en-us/dotnet/csharp/tour-of-csharp/tutorials/arrays-and-collections',
        'https://learn.microsoft.com/en-us/aspnet/core/tutorials/min-web-api?view=aspnetcore-10.0',
      ],
    ),
  ],
  'tailwindcss': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Tailwind CSS',
      language: 'HTML',
      explanation:
          r'''Tailwind CSS fournit de petites classes de présentation à combiner dans le HTML. Une classe peut donner une couleur, un espacement ou une disposition. Le navigateur affiche toujours une structure HTML et applique du CSS ; Tailwind aide à produire ces styles avec un vocabulaire régulier. Tu vas construire une carte d'explorateur puis l'adapter à un petit écran. Ce cours reprend les balises et les bases du CSS avant les utilitaires : aucune connaissance préalable n'est nécessaire. Observe une classe à la fois, puis rassemble celles dont la carte a besoin. Les noms ont un sens précis ; les ajouter au hasard rendrait le résultat plus difficile à comprendre.''',
      example: r'''<h1>La carte de Mina</h1>
<p>Exploratrice des forêts lumineuses.</p>''',
      walkthrough:
          r'''h1 indique le titre principal et p un paragraphe. Le texte se place entre une ouverture et une fermeture, reconnaissable à /. Ce HTML simple est le contenu que nous allons mettre en forme. Pour recevoir des utilitaires Tailwind, il faudra lui ajouter un attribut class et charger l'outil qui fournit les styles. Aucun nom de classe ne fonctionne par magie dans une page qui ne charge pas Tailwind ; l'étape suivante prépare cet environnement.''',
      task:
          'Invente le nom et la spécialité d’un explorateur dont tu créeras la carte.',
      question: 'Que fournit principalement Tailwind CSS ?',
      answers: [
        'Des classes de présentation à combiner dans le HTML.',
        'Un serveur de base de données obligatoire.',
        'Une nouvelle syntaxe pour les fonctions Python.',
      ],
      correct: 0,
      feedback:
          'Tailwind permet de composer la présentation avec des classes utilitaires. Le HTML continue de donner un rôle au contenu.',
      documentTopics: [
        'Styling with utility classes',
        'Overview',
        'Get started with Tailwind CSS',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Préparer une page d’essai avec Tailwind 4',
      language: 'HTML',
      explanation:
          r'''Pour ce premier atelier, crée un dossier carte-tailwind et un fichier index.html dans un éditeur de texte comme VS Code. Copie le document complet de l'exemple, enregistre-le puis ouvre-le dans un navigateur connecté à Internet. Le script charge Tailwind 4 pour cet essai et prépare les classes présentes dans la page. Le titre doit apparaître grand, gras et bleu. Après chaque changement, enregistre puis actualise le navigateur. Cette méthode sert à découvrir et tester ; un projet publié utilisera une installation qui génère sa feuille CSS, par exemple avec Vite. Nous pouvons ainsi apprendre le vocabulaire avant de gérer les outils de construction.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Ma carte</title>
  <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body>
  <h1 class="text-3xl font-bold text-blue-800">Atelier prêt</h1>
</body>
</html>''',
      walkthrough:
          r'''html porte la langue, head les informations de page et body le contenu visible. meta charset préserve les accents ; viewport prépare l'affichage mobile. script charge un outil depuis l'adresse donnée par src. class contient trois noms séparés par des espaces : text-3xl agrandit le texte, font-bold l'épaissit et text-blue-800 le colore. Les guillemets regroupent toute la liste de classes. Vérifie la connexion et l'absence d'erreur de copie si le titre garde sa présentation ordinaire.''',
      task:
          'Remplace le titre par le nom de ton personnage et passe text-blue-800 à text-green-800.',
      question: 'Pourquoi la page doit-elle charger le script de cet atelier ?',
      answers: [
        'Pour stocker le personnage dans une base.',
        'Pour rendre les classes Tailwind disponibles dans cette page d’essai.',
        'Pour transformer h1 en fichier texte.',
      ],
      correct: 1,
      feedback:
          'Le script fournit Tailwind dans cet environnement d’essai. Les noms de classe seuls ne créent pas leurs styles dans une page ordinaire.',
      documentTopics: ['https://tailwindcss.com/docs/installation/play-cdn'],
    ),
    FoundationTopic(
      id: 'html-css',
      title: 'Comprendre ce que les classes demandent au CSS',
      language: 'HTML',
      explanation:
          r'''HTML décrit le contenu et CSS en modifie la présentation. Une classe HTML donne un nom de groupe à un élément ; un sélecteur CSS précédé d'un point vise ce groupe. Une règle place ses déclarations entre accolades. Chaque déclaration relie une propriété à une valeur avec deux-points, puis se termine par un point-virgule. Nous allons d'abord écrire une règle ordinaire pour comprendre ce que les utilitaires remplaceront. Dans la boîte de la carte, color concerne le texte, background-color le fond et padding l'espace intérieur. Lire cette traduction t'aidera à choisir une classe Tailwind pour une raison précise et à comprendre le résultat obtenu.''',
      example: r'''<!-- Placer ce style dans head de index.html. -->
<style>
  .carte {
    color: navy;
    background-color: aliceblue;
    padding: 1rem;
  }
</style>
<!-- Placer ce paragraphe dans body de index.html. -->
<p class="carte">Mina, exploratrice</p>''',
      walkthrough:
          r'''Ajoute le bloc style dans head et le paragraphe dans body, en conservant le document complet et le script Tailwind. Les commentaires <!-- ... --> indiquent ces emplacements et ne sont pas affichés. style contient du CSS. carte est écrite sans point dans class et avec un point dans le sélecteur .carte. Les déclarations donnent les deux couleurs et l'espace intérieur. rem mesure une longueur relativement à la taille du texte racine. Le paragraphe reste un p : changer sa présentation ne change pas son rôle HTML.''',
      task:
          'Change uniquement padding de 1rem à 2rem et observe l’espace entre le texte et le bord coloré.',
      question: 'Quel est le rôle de padding ?',
      answers: [
        'Ajouter de l’espace intérieur autour du contenu.',
        'Changer le texte affiché.',
        'Créer un lien vers une autre page.',
      ],
      correct: 0,
      feedback:
          'padding sépare le contenu du bord de sa boîte. La marge extérieure se règle avec margin ; la couleur du texte avec color.',
      documentTopics: [
        'Styling with utility classes',
        'Why not just use inline styles?',
        'Modèle de boîte CSS',
        'Bases de la syntaxe CSS',
      ],
    ),
    FoundationTopic(
      id: 'utilitaires',
      title: 'Composer une carte avec des classes précises',
      language: 'HTML',
      explanation:
          r'''Un utilitaire Tailwind exprime une petite décision de présentation. Plutôt que créer la classe carte et sa règle complète, nous pouvons combiner des utilitaires pour le fond, les espaces et le texte. Leur échelle commune aide à garder des dimensions cohérentes. p-6 ajoute un espace intérieur et rounded-xl arrondit les coins. max-w-sm limite la largeur ; mx-auto répartit les marges horizontales pour centrer la carte lorsqu'il reste de la place. Observe le rôle de chaque nom au lieu de mémoriser une longue liste. Garde la structure HTML lisible avec un titre et un paragraphe, puis ajoute seulement les styles utiles à cette carte.''',
      example:
          r'''<article class="max-w-sm mx-auto rounded-xl bg-blue-50 p-6 text-slate-900">
  <h1 class="text-2xl font-bold">Mina</h1>
  <p class="mt-2 text-base">Exploratrice des forêts lumineuses.</p>
</article>''',
      walkthrough:
          r'''article regroupe un contenu autonome, ici la fiche du personnage. Les utilitaires de sa balise règlent toute la boîte : largeur maximale, centrage, coins, fond, espace et couleur de texte héritée. h1 reçoit sa taille et son épaisseur. mt-2 ajoute une marge au-dessus du paragraphe. bg concerne le fond ; text peut désigner une couleur ou une taille selon la suite du nom. Le nombre d'une couleur désigne une nuance, pas une quantité de pixels.''',
      task:
          'Crée une version forêt en remplaçant le fond bleu par bg-green-50 et en augmentant l’espace intérieur.',
      question: 'Quelle classe limite la largeur de la carte ?',
      answers: ['font-bold', 'mt-2', 'max-w-sm'],
      correct: 2,
      feedback:
          'max-w-sm définit une largeur maximale. Elle n’oblige pas la carte à dépasser la largeur disponible dans son parent.',
      documentTopics: [
        'Styling with utility classes',
        'Overview',
        'Thinking in utility classes',
      ],
    ),
    FoundationTopic(
      id: 'disposition',
      title: 'Aligner des objets et comprendre le conteneur',
      language: 'HTML',
      explanation:
          r'''La disposition décrit comment plusieurs boîtes se placent les unes par rapport aux autres. Un conteneur est l'élément qui contient ces boîtes. L'utilitaire flex active Flexbox sur le conteneur et organise ses enfants directs sur un axe, horizontal par défaut. gap-3 ajoute un espace régulier entre eux ; items-center les aligne sur l'axe transversal et flex-wrap permet un retour à la ligne. Nous allons ranger le matériel du personnage. Les règles de disposition appartiennent au parent et celles du fond ou de l'espace intérieur peuvent appartenir aux enfants. Cette distinction évite de chercher une position manuelle pour chaque objet du sac.''',
      example: r'''<div class="flex flex-wrap items-center gap-3 p-4">
  <span class="rounded bg-slate-100 px-3 py-2">Carte</span>
  <span class="rounded bg-slate-100 px-3 py-2">Lampe</span>
  <span class="rounded bg-slate-100 px-3 py-2">Boussole</span>
</div>''',
      walkthrough:
          r'''div est le conteneur ; ses trois span deviennent des éléments flexibles. Un span regroupe ici un petit texte sans ajouter de rôle particulier. gap-3 règle les écarts entre enfants. Chaque enfant reçoit un fond et des coins arrondis. px-3 ajoute de l'espace intérieur à gauche et à droite ; py-2 en ajoute en haut et en bas. flex-wrap autorise plusieurs lignes si les objets ne tiennent plus. Réduis la fenêtre pour voir cette décision en action.''',
      task:
          'Ajoute une gourde et une corde, puis observe le retour à la ligne dans une fenêtre étroite.',
      question: 'Où faut-il placer flex pour organiser les trois objets ?',
      answers: [
        'Uniquement sur le dernier span.',
        'Sur leur conteneur div.',
        'Dans le texte visible des objets.',
      ],
      correct: 1,
      feedback:
          'Flexbox s’active sur le parent et organise ses enfants directs. Les utilitaires gap et flex-wrap règlent aussi ce conteneur.',
      documentTopics: [
        'Styling with utility classes',
        'Overview',
        'Boîtes flexibles',
      ],
    ),
    FoundationTopic(
      id: 'responsive',
      title: 'Changer de disposition quand la place augmente',
      language: 'HTML',
      explanation:
          r'''Une même carte doit rester lisible dans une fenêtre étroite ou large. Tailwind commence avec les styles sans préfixe ; les variantes de largeur ajoutent des règles à partir d'un seuil. sm: ne signifie pas « seulement sur téléphone » : par défaut, elle s'applique à partir de 40rem. Nous allons empiler deux cartes puis les ranger en ligne quand cet espace est disponible. Le CSS du préfixe devient actif selon la largeur de la zone d'affichage. Commence donc par la version qui fonctionne dans peu de place. Élargis ensuite la fenêtre et vérifie que toutes les informations restent présentes, y compris avec un texte un peu plus long.''',
      example: r'''<div class="flex flex-col gap-4 p-4 sm:flex-row">
  <article class="rounded bg-blue-50 p-4">
    <h1 class="font-bold">Mina</h1><p>Guide de la forêt</p>
  </article>
  <article class="rounded bg-green-50 p-4">
    <h2 class="font-bold">Léo</h2><p>Gardien du jardin</p>
  </article>
</div>''',
      walkthrough:
          r'''flex-col demande une colonne et reste la règle de départ. sm:flex-row remplace sa direction par une ligne lorsque le seuil sm est atteint. Le préfixe et les deux-points appartiennent au nom complet de la classe. gap-4 conserve un écart entre les cartes dans les deux dispositions. Les utilitaires sans préfixe ne sont pas supprimés : seules les propriétés concernées sont remplacées. Garde la ligne meta viewport de la page complète pour un affichage mobile correct.''',
      task:
          'Réduis puis agrandis la fenêtre et repère le moment où les deux cartes changent de direction.',
      question: 'Quand sm:flex-row devient-il actif avec le thème par défaut ?',
      answers: [
        'À partir d’une largeur de 40rem.',
        'Uniquement sur un téléphone précis.',
        'Seulement lorsque le bouton est cliqué.',
      ],
      correct: 0,
      feedback:
          'Les préfixes de largeur fonctionnent à partir de leur seuil. Le style sans préfixe constitue la base utilisée sur les petites largeurs.',
      documentTopics: [
        'Media queries and breakpoints',
        'Responsive design',
        'Styling with utility classes',
      ],
    ),
    FoundationTopic(
      id: 'etats',
      title: 'Rendre le focus et le survol visibles',
      language: 'HTML',
      explanation:
          r'''Un contrôle peut changer d'apparence selon son état. Une variante comme hover: applique une classe au survol ; focus-visible: la rend active lorsque le navigateur doit montrer le focus, notamment pendant la navigation au clavier. Ce retour visuel aide à savoir quel contrôle sera activé. Nous allons donner un contour clair au bouton sans lui ajouter d'animation. Les variantes de style n'ajoutent pas l'action métier : ce bouton ne sauvegarde encore rien. Garde un texte qui annonce son action future et teste la touche Tab, puis Entrée ou Espace. Une interface compréhensible demande autant un contrôle identifiable que des couleurs cohérentes.''',
      example: r'''<button type="button"
  class="rounded bg-blue-800 px-4 py-2 text-white hover:bg-blue-900 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-800">
  Préparer mon sac
</button>''',
      walkthrough:
          r'''bg-blue-800 et text-white définissent les couleurs de base. hover:bg-blue-900 remplace le fond au survol. Les trois classes focus-visible règlent l'épaisseur, l'écart et la couleur d'un contour pour le focus. Le bouton conserve son comportement clavier HTML. Plusieurs classes peuvent partager un préfixe sans modifier les autres propriétés. Évite d'ajouter deux utilitaires concurrents pour la même propriété dans le même état : leur ordre dans class ne suffit pas à déterminer lequel gagnera.''',
      task:
          'Atteins le bouton avec Tab et vérifie son contour, puis choisis une autre famille de couleurs suffisamment contrastée.',
      question:
          'Quelle variante sert ici à rendre le contrôle repérable pendant la navigation au clavier ?',
      answers: ['sm: uniquement.', 'bg: sans propriété.', 'focus-visible:'],
      correct: 2,
      feedback:
          'focus-visible: cible le focus lorsque son indication est nécessaire. hover: concerne le survol, qui ne couvre pas l’utilisation au clavier.',
      documentTopics: [
        'Styling hover and focus states',
        'Hover, focus, and other states',
        'Managing style conflicts',
      ],
    ),
    FoundationTopic(
      id: 'construction-locale',
      title: 'Construire une feuille CSS locale pour sa carte',
      language: 'HTML',
      explanation:
          r'''Le script de découverte prépare Tailwind dans le navigateur ; créons maintenant une feuille CSS à conserver avec le site. Installe Node.js 24 LTS à jour et ouvre le dossier carte-tailwind dans VS Code. Dans Terminal > Nouveau terminal, saisis node --version, puis npm init -y, puis npm install tailwindcss@4 @tailwindcss/cli@4, une commande par ligne suivie d'Entrée. npm init crée package.json et npm install installe les outils dans node_modules ; package-lock.json garde les versions résolues. Crée entree.css dans ce même dossier avec une seule ligne : @import "tailwindcss";. Remplace ensuite index.html par le document complet de l'exemple, qui charge une feuille locale au lieu du script d'essai.''',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>La carte construite</title>
  <link rel="stylesheet" href="sortie.css">
</head>
<body class="p-4 text-slate-900">
  <main class="mx-auto max-w-sm rounded-xl bg-blue-50 p-6">
    <h1 class="text-2xl font-bold">Mina, guide des forêts</h1>
    <p class="mt-2">Carte et lampe sont prêtes.</p>
    <a class="mt-4 inline-block underline focus-visible:outline-2"
      href="https://example.org">Découvrir une autre aventure</a>
  </main>
</body>
</html>''',
      walkthrough:
          r'''Depuis le terminal dont le dossier courant contient package.json et entree.css, lance npx @tailwindcss/cli -i ./entree.css -o ./sortie.css --watch. -i choisit l'entrée, -o le fichier généré et --watch surveille les changements jusqu'à Ctrl+C. L'outil lit les classes complètes des fichiers du projet et écrit leur CSS dans sortie.css. Ouvre index.html par double-clic : la carte doit apparaître mise en forme. Remplace bg-blue-50 par bg-green-50 dans le HTML, enregistre, attends la reconstruction puis actualise. Ne modifie pas sortie.css à la main : la prochaine construction l'écraserait. Après Ctrl+C, les fichiers générés restent utilisables ; une nouvelle classe absente de la feuille demandera de relancer la construction. Pour une construction unique sans surveillance, retire seulement --watch. Tu peux alors copier index.html et sortie.css ensemble sans node_modules pour consulter cette page statique.''',
      task:
          'Construis la carte, modifie une classe pendant la surveillance puis vérifie son résultat. Arrête l’outil, coupe la connexion et recharge : la feuille locale doit encore fonctionner. Renomme temporairement sortie.css pour diagnostiquer le lien manquant, puis restaure-le.',
      question:
          'L’outil est arrêté et tu ajoutes une classe encore absente de sortie.css. Quelle action prépare son style ?',
      answers: [
        'Ajouter le mot tailwind à title sans reconstruire.',
        'Attendre que HTML invente la règle CSS correspondante.',
        'Relancer la commande CLI pour produire la feuille, puis actualiser la page.',
      ],
      correct: 2,
      feedback:
          'La feuille contient les styles produits lors de la construction. Le navigateur charge ce fichier local ; il ne lance pas npm ni le CLI pour une nouvelle classe.',
      documentTopics: [
        'https://tailwindcss.com/docs/installation/tailwind-cli',
      ],
    ),
  ],
  'swiftui': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à SwiftUI',
      language: 'Swift',
      explanation:
          r'''SwiftUI sert à décrire les écrans des applications Apple avec le langage Swift. Tu écris quelles vues doivent apparaître et quelles données elles montrent ; le système met l'affichage à jour quand ces données évoluent. Une vue est un élément d'interface, comme un texte, un bouton ou un groupe d'autres vues. Tu vas construire une carte d'explorateur avec un compteur et un champ de nom. Ce cours reprend les valeurs, les fonctions et les structures Swift avant les vues personnalisées. Aucun autre cours n'est requis. Commence avec un résultat fixe, puis ajoute une interaction à la fois pour comprendre le lien entre les données et l'écran.''',
      example: r'''let nom = "Mina"
print("Bienvenue, \(nom) !")''',
      walkthrough:
          r'''let crée une constante, un nom dont la valeur ne sera pas remplacée. Les guillemets délimitent une chaîne textuelle. Dans une chaîne Swift, \(nom) insère la valeur de nom ; c'est l'interpolation. print affiche le résultat dans une console. Cet exemple présente le langage qui décrira nos vues, sans encore créer d'écran. Le prochain atelier utilisera Xcode sur un Mac pour voir et modifier une vraie interface SwiftUI.''',
      task:
          'Choisis le nom de ton explorateur et prédis la phrase obtenue après interpolation.',
      question: 'Quel lien unit Swift et SwiftUI ?',
      answers: [
        'SwiftUI est le langage et Swift le téléphone.',
        'Swift est le langage utilisé pour décrire l’interface avec SwiftUI.',
        'SwiftUI rend les variables inutiles.',
      ],
      correct: 1,
      feedback:
          'Swift est le langage de programmation. SwiftUI fournit les vues et les mécanismes pour décrire puis actualiser les interfaces.',
      documentTopics: [
        'Creating and combining views',
        'The Basics',
        'Functions and Closures',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Créer un projet SwiftUI dans Xcode',
      language: 'Swift',
      explanation:
          r'''Cet atelier demande un Mac compatible avec Xcode. Installe Xcode depuis le Mac App Store, ouvre-le et laisse les composants demandés terminer leur installation. Choisis File > New > Project, puis iOS > App. Nomme le projet Carnet, sélectionne SwiftUI comme interface et Swift comme langage ; désactive les options de stockage si elles sont proposées pour garder le projet simple. Ouvre ContentView.swift et remplace son contenu par l'exemple. Affiche le Canvas avec Editor > Canvas et lance l'aperçu. Tu peux aussi choisir un simulateur iPhone puis le bouton Run. Le fichier d'application généré garde le point d'entrée et affiche ContentView.''',
      example: r'''import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("Mon atelier fonctionne !")
    }
}

#Preview {
    ContentView()
}''',
      walkthrough:
          r'''import rend les outils de SwiftUI disponibles. ContentView est la vue personnalisée attendue par le projet ; body décrit son contenu avec Text. #Preview demande à Xcode de montrer cette vue dans le Canvas. Les parenthèses créent une valeur ou appellent une fonction ; les accolades regroupent le code. Pour ce premier essai, garde ce cadre et modifie seulement la phrase. Les prochaines étapes expliqueront les mots struct, var et some sans supposer que tu les connais déjà.''',
      task:
          'Affiche « Carnet de [ton prénom] » dans l’aperçu, puis lance le même écran dans le simulateur.',
      question:
          'Quel fichier du projet remplaces-tu pour modifier ce premier écran ?',
      answers: [
        'ContentView.swift',
        'Le programme du simulateur lui-même.',
        'Un fichier obligatoirement nommé index.html.',
      ],
      correct: 0,
      feedback:
          'Le projet généré affiche ContentView. Son fichier décrit ici le texte de l’écran et peut aussi contenir un aperçu Xcode.',
      documentTopics: [
        'Create a new project and explore the canvas',
        'Creating and combining views',
      ],
    ),
    FoundationTopic(
      id: 'swift-valeurs',
      title: 'Distinguer constantes, variables et types Swift',
      language: 'Swift',
      explanation:
          r'''Swift associe un type à chaque valeur. String représente du texte, Int un nombre entier et Bool une valeur true ou false. let crée une constante dont la valeur ne change pas ; var crée une variable qu'on pourra modifier. Le signe = affecte une valeur au nom de gauche. Swift peut déduire le type, mais nous l'écrivons ici pour rendre chaque rôle visible. Pour essayer ce programme, utilise File > New > Playground dans Xcode, choisis un modèle Blank et enregistre-le à côté du projet. Remplace son code d'exemple puis utilise son bouton d'exécution pour lire les print dans sa console. Ce programme de console ne se place pas au milieu du body de ContentView.''',
      example: r'''let nom: String = "Mina"
var etoiles: Int = 2
let missionOuverte: Bool = true
etoiles = etoiles + 1
print("\(nom) possède \(etoiles) étoiles.")''',
      walkthrough:
          r'''Les deux-points introduisent le type de chaque nom. nom reste constant tandis que etoiles reçoit une nouvelle valeur après l'addition. Le dernier affichage indique trois étoiles. L'interpolation \(...) transforme ces valeurs en contenu de la chaîne ; les guillemets entourent l'ensemble de la phrase. missionOuverte contient un booléen, utile plus tard pour un choix. Swift n'exige pas de point-virgule à la fin de ces lignes. Une affectation de texte à etoiles serait refusée par le compilateur.''',
      task:
          'Donne cinq étoiles à ton explorateur, ajoute-en deux et prédis le message avant d’exécuter.',
      question:
          'Quel mot-clé convient à un compteur dont la valeur doit changer ?',
      answers: ['let exclusivement.', 'var', 'import'],
      correct: 1,
      feedback:
          'var autorise la modification de la valeur. let convient aux valeurs que le programme conserve sans réaffectation.',
      documentTopics: [
        'The Basics',
        'Constants and Variables',
        'Type Annotations',
      ],
    ),
    FoundationTopic(
      id: 'fonctions-structures',
      title: 'Regrouper des données dans une structure',
      language: 'Swift',
      explanation:
          r'''Une fonction donne un nom à un travail et peut renvoyer un résultat. Une structure regroupe plusieurs informations et les fonctions qui les utilisent. Ses données s'appellent des propriétés et ses fonctions des méthodes. Swift utilise souvent des structures pour représenter des valeurs, et les vues SwiftUI suivront cette même forme. Nous allons décrire un explorateur avec un nom et un score, puis produire sa présentation. Chaque explorateur créé possède ses propres valeurs. Essaie ce code dans un Playground pour comprendre le modèle sans interface. Tu retrouveras ensuite struct, les propriétés et les accolades dans ContentView, où ils décriront un écran au lieu d'une simple fiche de données.''',
      example: r'''struct Explorateur {
    let nom: String
    let etoiles: Int

    func presentation() -> String {
        return "\(nom) : \(etoiles) étoiles"
    }
}
let mina = Explorateur(nom: "Mina", etoiles: 3)
print(mina.presentation())''',
      walkthrough:
          r'''struct définit Explorateur et ses deux propriétés constantes. L'appel Explorateur(nom:..., etoiles:...) construit une valeur en nommant ses arguments. func déclare une méthode sans paramètre et -> String annonce son résultat textuel. return rend la chaîne à l'appelant. Le point dans mina.presentation() accède à la méthode de cette valeur et les parenthèses la déclenchent. Cette structure ne fait pas partie de SwiftUI : elle montre un mécanisme Swift que les vues réutilisent.''',
      task:
          'Crée un deuxième explorateur avec un autre score et affiche sa présentation avec la même méthode.',
      question: 'Que signifie -> String après presentation() ?',
      answers: [
        'La méthode renvoie une valeur textuelle.',
        'La structure devient une image.',
        'La méthode crée un nouveau projet.',
      ],
      correct: 0,
      feedback:
          'La flèche annonce le type de retour. return fournit ici une chaîne String construite à partir des propriétés de la structure.',
      documentTopics: [
        'Functions',
        'Functions and Closures',
        'Structures and Classes',
      ],
    ),
    FoundationTopic(
      id: 'vue',
      title: 'Décrire une vue et appliquer des modificateurs',
      language: 'Swift',
      explanation:
          r'''Une vue personnalisée est ici une structure qui respecte le contrat View de SwiftUI. Ce contrat lui demande une propriété body décrivant son contenu. var body: some View est une propriété calculée : son bloc produit une vue, et Swift conserve son type précis derrière l'expression some View. Text crée une vue de texte. Les appels qui suivent, appelés modificateurs, donnent une nouvelle vue avec une présentation ajustée. Remplace ContentView.swift par l'exemple en gardant éventuellement le bloc #Preview. Tu peux maintenant relier le nom du personnage à son affichage et lire chaque modification dans l'ordre où elle est appliquée.''',
      example: r'''import SwiftUI

struct ContentView: View {
    let nom = "Mina"

    var body: some View {
        Text("Le carnet de \(nom)")
            .font(.title)
            .foregroundStyle(.blue)
            .padding()
    }
}''',
      walkthrough:
          r'''Le signe : après ContentView indique sa conformité au contrat View. La propriété nom fournit une donnée fixe. Le bloc body décrit Text. .font(.title) choisit un style système qui suit les préférences de taille ; .foregroundStyle(.blue) colore le texte et .padding() ajoute de l'espace. Le point initial laisse Swift déduire le type attendu. Pour garder le Canvas aux étapes suivantes, conserve à la fin du fichier le bloc #Preview de l'installation, qui contient ContentView(). Les exemples décrivent la vue à remplacer ; ce bloc reste nécessaire à son aperçu. Enregistre puis observe le Canvas ou lance le simulateur.''',
      task:
          'Personnalise le nom et essaie .font(.headline) pour comparer deux styles de texte système.',
      question: 'Où décrit-on le contenu visible de cette vue ?',
      answers: [
        'Dans le nom du fichier uniquement.',
        'Dans la propriété body.',
        'Dans print obligatoire.',
      ],
      correct: 1,
      feedback:
          'body fournit la description de la vue. Ses modificateurs produisent ensuite des vues qui ajustent l’apparence et l’espacement.',
      documentTopics: [
        'Customize the text view',
        'Creating and combining views',
        'Combine views using stacks',
      ],
    ),
    FoundationTopic(
      id: 'disposition',
      title: 'Combiner des vues avec VStack et HStack',
      language: 'Swift',
      explanation:
          r'''Une pile organise plusieurs vues sans choisir leurs coordonnées à la main. VStack les range verticalement et HStack horizontalement. Chaque pile devient elle-même une vue que tu peux placer dans une autre pile. C'est ainsi que body peut décrire une carte entière à partir de petits éléments. Le paramètre spacing choisit l'espace entre enfants et alignment précise leur alignement. SwiftUI négocie la place disponible avec les vues ; les textes système peuvent évoluer avec les réglages de lecture. Nous allons associer un titre et une ligne d'informations. Garde ce contenu simple avant d'ajouter une liste, une navigation ou une image venant d'un fichier.''',
      example: r'''import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mina").font(.title)
            HStack(spacing: 8) {
                Text("Exploratrice")
                Text("3 étoiles")
            }
        }
        .padding()
    }
}''',
      walkthrough:
          r'''VStack reçoit un alignement leading, c'est-à-dire du côté où commence la lecture, et un écart de douze points. Son bloc contient un Text et une HStack. Cette pile horizontale regroupe les deux détails avec huit points d'écart. Les blocs entre accolades sont des fermetures Swift qui fournissent ici les vues enfants. Le padding appartient à la pile extérieure et crée de l'espace autour de la carte entière. Tu n'as pas à renvoyer un tableau de vues dans body.''',
      task:
          'Ajoute un troisième détail dans HStack et un nouveau paragraphe sous cette ligne dans VStack.',
      question: 'Quelle pile range ses enfants du haut vers le bas ?',
      answers: ['HStack', 'Text', 'VStack'],
      correct: 2,
      feedback:
          'VStack organise verticalement et HStack horizontalement. Leur imbrication permet de composer une carte tout en gardant un seul contenu racine.',
      documentTopics: ['Combine views using stacks', 'Compose the detail view'],
    ),
    FoundationTopic(
      id: 'etat-bouton',
      title: 'Mémoriser un compteur avec State',
      language: 'Swift',
      explanation:
          r'''Une interface interactive doit mémoriser certaines valeurs entre deux calculs de body. @State fournit ce stockage à une vue. Lorsque la valeur change, SwiftUI actualise les parties qui la lisent. Nous allons conserver un nombre d'étoiles et l'augmenter lors de l'action d'un bouton. Le bloc passé à Button contient les instructions qui doivent attendre cette action ; il ne s'exécute pas simplement parce que la vue est décrite. private réserve cet état à la vue qui le possède. Ce compteur reste local à l'interface : il n'est pas encore sauvegardé après la fermeture de l'application. Tu peux ainsi comprendre la réaction sans introduire de stockage supplémentaire.''',
      example: r'''import SwiftUI

struct ContentView: View {
    @State private var etoiles = 0

    var body: some View {
        VStack(spacing: 12) {
            Text("Étoiles : \(etoiles)")
            Button("Explorer") {
                etoiles += 1
            }
        }
        .padding()
    }
}''',
      walkthrough:
          r'''@State demande à SwiftUI de gérer le stockage de etoiles ; var autorise sa modification. Le type Int est déduit du zéro initial. Le Text lit cette valeur avec l'interpolation. Button reçoit un titre puis une fermeture d'action entre accolades. += 1 signifie augmenter la valeur courante de un. SwiftUI constate ce changement et recalcule le contenu qui dépend du compteur. Appuie plusieurs fois dans l'aperçu interactif ou le simulateur pour vérifier que le nombre s'incrémente.''',
      task:
          'Collecte cinq étoiles et ajoute un bouton « Recommencer » qui réaffecte zéro à etoiles.',
      question:
          'Quel mécanisme permet à cette vue de mémoriser puis refléter le compteur ?',
      answers: [
        '@State sur sa propriété locale.',
        'Le titre du projet Xcode.',
        'Un print dans chaque Text.',
      ],
      correct: 0,
      feedback:
          '@State fournit un stockage géré par SwiftUI. Une modification de cette valeur actualise les vues qui la lisent.',
      documentTopics: [
        'State',
        'Handling user input',
        'Add a control to toggle the state',
      ],
    ),
    FoundationTopic(
      id: 'liaison-saisie',
      title: 'Relier un champ à une valeur avec une liaison',
      language: 'Swift',
      explanation:
          r'''Un champ de saisie doit lire une valeur et pouvoir la modifier. Une liaison, ou Binding, donne ces deux accès à une valeur possédée ailleurs. Avec une propriété @State, le préfixe $ fournit cette liaison. TextField peut donc recevoir $nom pour afficher le nom actuel et enregistrer ce que la personne tape. Le reste de la vue lit simplement nom. Nous allons ajouter une salutation et un message lorsque le champ est vide. Le test if choisit les vues à inclure dans body. Ce formulaire fonctionne localement sans compte ni serveur : observe d'abord la synchronisation entre une donnée, un contrôle et le texte qui en dépend.''',
      example: r'''import SwiftUI

struct ContentView: View {
    @State private var nom = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("Ton nom d’explorateur", text: $nom)
                .textFieldStyle(.roundedBorder)
            if nom.isEmpty {
                Text("Choisis un nom pour commencer.")
            } else {
                Text("Bienvenue, \(nom) !")
            }
        }
        .padding()
    }
}''',
      walkthrough:
          r'''nom commence avec une chaîne vide. text: $nom transmet une liaison, alors que Text("...\(nom)...") lit la valeur. isEmpty vaut true lorsque le texte ne contient aucun caractère. if choisit alors le message de départ et else la salutation. .textFieldStyle(.roundedBorder) applique un style fourni par SwiftUI au champ. Tape puis efface le nom pour tester les deux états. Aucun bouton de validation n'est nécessaire pour cette expérience, car la liaison suit la saisie à mesure qu'elle change.''',
      task:
          'Accueille un personnage inventé, puis efface tout le nom et retrouve le message initial.',
      question: r'Pourquoi TextField reçoit-il $nom plutôt que nom ?',
      answers: [
        'Pour transformer nom en nombre.',
        'Pour recevoir une liaison qui peut lire et modifier l’état.',
        'Pour cacher automatiquement le clavier.',
      ],
      correct: 1,
      feedback:
          r'$nom fournit un Binding vers l’état nom. Le champ peut ainsi refléter la valeur et transmettre ses modifications au même stockage.',
      documentTopics: [
        'State',
        'Handling user input',
        'Add a control to toggle the state',
      ],
    ),
    FoundationTopic(
      id: 'liste-validee',
      title: 'Composer une liste SwiftUI avec une saisie validée',
      language: 'Swift',
      explanation:
          r'''Une collection permet de garder plusieurs missions dans le carnet. Remplace ContentView.swift dans le projet Xcode Carnet par cet exemple complet, puis lance le simulateur avec Run, ou Commande+R. [Mission] signifie un tableau de valeurs Mission ; [] est sa valeur vide et append ajoute une entrée. La structure Mission conserve un titre et un identifiant. Identifiable est un contrat qui demande une propriété id pour retrouver chaque ligne ; nous attribuons un nouvel entier à chaque ajout, même si deux titres sont identiques. List fournit le défilement et ForEach décrit une ligne par valeur. Les états restent possédés par ContentView et les actions du bouton les modifient pendant la session.''',
      example: r'''import Foundation
import SwiftUI

struct Mission: Identifiable {
    let id: Int
    let titre: String
}

struct ContentView: View {
    @State private var saisie = ""
    @State private var missions: [Mission] = []
    @State private var prochainId = 1
    @State private var erreur = ""

    private func ajouter() {
        let titre = saisie.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !titre.isEmpty else {
            erreur = "Écris une mission."
            return
        }
        missions.append(Mission(id: prochainId, titre: titre))
        prochainId += 1
        saisie = ""
        erreur = ""
    }

    var body: some View {
        List {
            Text("Le carnet des missions").font(.title)
            TextField("Nouvelle mission", text: $saisie)
            Button("Ajouter", action: ajouter)
            Text(erreur)
            Text("Missions : \(missions.count)")
            if missions.isEmpty {
                Text("Le carnet est vide.")
            }
            ForEach(missions) { mission in
                Text(mission.titre)
            }
        }
    }
}

#Preview { ContentView() }''',
      walkthrough:
          r'''Foundation fournit ici le nettoyage des espaces et retours à la ligne ; il renvoie une nouvelle chaîne sans changer directement saisie. guard exige une condition pour continuer. ! inverse isEmpty ; lorsque le titre est vide, le bloc else affiche un message et return quitte ajouter avant append. La construction Mission(id:titre:) reprend les paramètres nommés de nos premières structures. Le compteur prochainId augmente seulement après un ajout réussi et n'est pas une donnée sauvegardée. ForEach reçoit le tableau puis une fermeture : mission in nomme l'élément courant et Text décrit sa ligne. Le bouton reçoit ajouter sans parenthèses pour déclencher l'action plus tard. Après un ajout, $saisie permet au champ de refléter la chaîne vide, et @State fait apparaître la nouvelle ligne. Ajouter de nombreuses missions doit permettre de défiler ; arrêter puis relancer l'application recrée un carnet vide.''',
      task:
          'Refuse trois espaces, ajoute «  Explorer le jardin  » puis deux titres identiques. Vérifie les trois lignes, les espaces extérieurs retirés et le champ vidé. Ajoute assez de missions pour défiler, puis observe la réinitialisation après arrêt et relance.',
      question:
          'Pourquoi chaque Mission conserve-t-elle son id plutôt que produire une nouvelle identité à chaque calcul de body ?',
      answers: [
        'Pour permettre à la liste de reconnaître la même entrée entre deux mises à jour.',
        'Pour écrire automatiquement le carnet dans iCloud.',
        'Parce qu’un titre identique doit obligatoirement être refusé.',
      ],
      correct: 0,
      feedback:
          'L’identité décrit une entrée du tableau et reste attachée à cette valeur. Recalculer body ne doit pas faire passer une ligne existante pour une nouvelle ; ce stockage local ne persiste pas après relance.',
      documentTopics: [
        'https://developer.apple.com/tutorials/data/tutorials/swiftui/building-lists-and-navigation.json',
        'swift-book-77f4e3c24aa173123b86',
        'https://developer.apple.com/tutorials/data/documentation/foundation/nsstring/trimmingcharacters(in:).json',
      ],
    ),
  ],
  'flutter': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Flutter',
      language: 'Dart',
      explanation:
          r'''Flutter permet de créer des interfaces avec le langage Dart pour plusieurs plateformes. Une interface se compose de widgets : un texte, un bouton ou une disposition sont des widgets. Tu vas fabriquer une carte d'explorateur, puis lui ajouter un compteur et un champ de nom. Nous commencerons par les valeurs, les fonctions et les classes Dart nécessaires : aucun autre cours n'est obligatoire. Pour apprendre, fais fonctionner un petit résultat, change un détail puis explique ce qui s'est passé. Le premier programme affiche simplement un message ; l'écran viendra après l'installation de l'atelier. Notre objectif est de comprendre comment une donnée et une description de widgets produisent un affichage.''',
      example: r'''void main() {
  print('Bienvenue au carnet des explorateurs !');
}''',
      walkthrough:
          r'''main est le point de départ d'un programme Dart et ses parenthèses vides indiquent l'absence de paramètres. void annonce qu'il ne renvoie pas de valeur. Les accolades regroupent les instructions exécutées au démarrage. print affiche ici une chaîne textuelle dans la sortie du programme ; les apostrophes délimitent cette chaîne et le point-virgule termine l'instruction. Aucun widget n'est encore créé. Ce petit message sert à découvrir le langage avant de décrire une interface.''',
      task:
          'Invente la phrase d’ouverture de ton carnet et repère les limites du bloc main.',
      question: 'Qu’est-ce qu’un widget dans Flutter ?',
      answers: [
        'Un élément de description de l’interface, comme un texte ou une disposition.',
        'Le nom d’une variable obligatoire.',
        'Un serveur à acheter avant de commencer.',
      ],
      correct: 0,
      feedback:
          'Les widgets sont les éléments qui décrivent l’interface Flutter. Nous allons les assembler après les premières bases Dart.',
      documentTopics: [
        'Flutter learning pathway',
        'Complete the Dart Getting Started tutorial',
        'Widget fundamentals',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer Flutter et lancer le projet dans Chrome',
      language: 'Bash',
      explanation:
          r'''Installe Git, VS Code et son extension Flutter. Dans VS Code, ouvre la palette de commandes et choisis Flutter: New Project ; si le SDK manque, utilise l'option de téléchargement proposée, choisis un dossier puis accepte son ajout au PATH. Le SDK contient Flutter et Dart. Redémarre le terminal pour retrouver ces commandes et installe Chrome pour notre cible de départ. Lance flutter doctor pour vérifier l'installation, puis crée le projet avec les commandes. Les outils Android ou iOS ne sont pas nécessaires pour cet essai web. Ouvre le dossier carnet et son fichier lib/main.dart : il contient l'application que nous remplacerons progressivement.''',
      example: r'''flutter doctor
flutter create carnet
cd carnet
flutter run -d chrome''',
      walkthrough:
          r'''Saisis une ligne puis Entrée et attends sa fin, sans recopier l'invite du terminal. doctor affiche l'état des outils ; concentre-toi sur Flutter et Chrome. create génère carnet ; cd carnet entre dans ce dossier, qui contient pubspec.yaml, puis run ouvre Chrome avec -d. Le terminal reste actif. Après une modification enregistrée de lib/main.dart, r demande un hot reload, qui conserve souvent l'état ; R redémarre l'application, notamment après un changement de main ou du type de widget racine. q arrête la session. Pour reprendre, ouvre carnet dans l'éditeur puis relance seulement flutter run -d chrome.''',
      task:
          'Lance l’application générée, retrouve lib/main.dart et teste une modification du texte avec un hot reload.',
      question:
          'Quel fichier contient le code de départ de cette application ?',
      answers: [
        'Une page obligatoirement appelée index.php.',
        'lib/main.dart',
        'Le dossier du navigateur lui-même.',
      ],
      correct: 1,
      feedback:
          'lib/main.dart contient le point d’entrée Dart et l’interface initiale. Flutter prépare ensuite cette application pour la cible choisie.',
      documentTopics: [
        'Quick install',
        'Create a Flutter app',
        'Set up your development environment',
      ],
    ),
    FoundationTopic(
      id: 'dart-valeurs',
      title: 'Manipuler texte, nombres et booléens en Dart',
      language: 'Dart',
      explanation:
          r'''Dart distingue les types de valeurs : String pour du texte, int pour un entier et bool pour vrai ou faux. final donne un nom à une valeur non réaffectable ; une variable ordinaire peut recevoir une nouvelle valeur. Le signe = affecte ce qui se trouve à droite au nom de gauche. Les calculs utilisent des opérateurs comme + et les tests comme >= produisent un booléen. Pour essayer les bases sans interface, ouvre dartpad.dev et remplace le programme par l'exemple. Le résultat apparaît dans sa console. Tu retrouveras ensuite ces mêmes valeurs dans les propriétés et les textes de tes widgets.''',
      example: r'''void main() {
  final String nom = 'Mina';
  int etoiles = 2;
  etoiles = etoiles + 1;
  bool missionReussie = etoiles >= 3;
  print('$nom : $etoiles étoiles');
  print(missionReussie);
}''',
      walkthrough:
          r'''Les types précèdent les noms. nom contient une chaîne et restera associé à cette valeur. etoiles commence à deux puis reçoit trois. >= compare le compteur à trois, donc missionReussie vaut true. Dans une chaîne Dart, $ suivi d'un nom insère sa valeur : c'est l'interpolation. Pour une expression plus complexe, la forme ${...} sera disponible. Les instructions de ce programme restent dans main. Elles n'ouvrent pas de fenêtre, ce qui permet d'observer les données avant les widgets.''',
      task:
          'Crée un explorateur à cinq étoiles et change le seuil de réussite pour obtenir false.',
      question: 'Quel type contient le résultat de etoiles >= 3 ?',
      answers: ['String', 'int', 'bool'],
      correct: 2,
      feedback:
          'Une comparaison produit un booléen true ou false. int représente le nombre d’étoiles ; String représente le texte du nom.',
      documentTopics: [
        'Variables',
        'Functions',
        'Complete the Dart Getting Started tutorial',
      ],
    ),
    FoundationTopic(
      id: 'dart-fonctions-classes',
      title: 'Comprendre une classe et sa méthode Dart',
      language: 'Dart',
      explanation:
          r'''Une fonction regroupe un travail sous un nom et return peut renvoyer son résultat. Une classe regroupe des données et les fonctions qui les utilisent. Les données s'appellent propriétés et les fonctions d'une classe méthodes. Un constructeur crée une valeur de cette classe en lui donnant ses premières données. Flutter utilise ces mécanismes pour ses widgets, donc prenons le temps de les lire dans un exemple sans écran. La classe Fiche conserve un nom et sa méthode saluer prépare un texte. Essaie-la dans DartPad. Plusieurs fiches pourront partager la même définition tout en portant des noms différents ; les futurs widgets fonctionneront selon un principe proche.''',
      example: r'''class Fiche {
  const Fiche(this.nom);
  final String nom;

  String saluer() {
    return 'Bienvenue, $nom !';
  }
}

void main() {
  final fiche = Fiche('Mina');
  print(fiche.saluer());
}''',
      walkthrough:
          r'''class définit Fiche et final String nom sa propriété. Fiche(this.nom) est le constructeur : this.nom place l'argument reçu dans la propriété de l'instance. const permet de construire une valeur constante lorsque ses arguments le sont. saluer annonce un résultat String et return le fournit. Dans main, Fiche('Mina') crée une fiche et le point accède à sa méthode. Les parenthèses de saluer() déclenchent son travail. Le type de fiche est déduit, donc il n'est pas répété après final.''',
      task:
          'Construis deux fiches et affiche leurs salutations sans recopier la définition de la méthode.',
      question: 'À quoi sert Fiche(this.nom) ?',
      answers: [
        'À initialiser la propriété nom lors de la construction.',
        'À ouvrir automatiquement un écran Flutter.',
        'À comparer tous les noms du programme.',
      ],
      correct: 0,
      feedback:
          'Le constructeur reçoit une valeur et initialise l’instance. La méthode saluer peut ensuite utiliser sa propriété nom.',
      documentTopics: ['Classes', 'Functions', 'Variables'],
    ),
    FoundationTopic(
      id: 'dart-fonctions-callbacks',
      title: 'Transmettre une fonction pour une action future',
      language: 'Dart',
      explanation:
          r'''Un bouton doit attendre une action avant d'exécuter une instruction. Dart permet de transmettre une fonction comme une valeur : son nom sans parenthèses désigne le travail, tandis que les parenthèses déclenchent son appel. Une fonction peut aussi être écrite sans nom, directement entre les arguments ; on l'appelle fonction anonyme. Flutter utilisera ces deux formes pour les clics et les modifications d'état. Essayons d'abord leur fonctionnement dans DartPad, sans interface. La fonction declencher reçoit une autre fonction et l'appelle. Ici l'appel est immédiat pour observer le mécanisme ; plus tard, un bouton choisira quand le déclencher.''',
      example: r'''void saluer() {
  print('Bienvenue, explorateur !');
}

void declencher(void Function() action) {
  action();
}

void main() {
  declencher(saluer);
  declencher(() { print('Une étoile découverte !'); });
}''',
      walkthrough:
          r'''void Function() signifie « fonction sans paramètre et sans résultat ». action est le nom de ce paramètre et action() lance le travail reçu. declencher(saluer) transmet la fonction définie plus haut ; écrire saluer() à cet endroit l'exécuterait avant de transmettre son résultat, qui ne convient pas ici. Dans le second appel, () { ... } crée une fonction anonyme : son bloc contient le print à effectuer. Les deux messages s'affichent dans l'ordre. Les parenthèses de declencher appellent la fonction extérieure ; celles à l'intérieur décrivent l'action transmise.''',
      task:
          'Définis une fonction annoncerMission et transmets-la à declencher, puis crée une deuxième action anonyme.',
      question:
          'Quelle écriture transmet saluer sans l’exécuter au préalable ?',
      answers: [
        'declencher(saluer)',
        'declencher(saluer())',
        'declencher("saluer")',
      ],
      correct: 0,
      feedback:
          'saluer désigne une fonction compatible avec void Function(). saluer() serait un appel immédiat ; "saluer" serait une chaîne, et non une action exécutable.',
      documentTopics: [
        'dart-language-aebb2c6e30b836dc3429',
        'dart-language-b32ea30209d952963b5f',
        'Functions',
        'Handle user input',
      ],
    ),
    FoundationTopic(
      id: 'dart-listes-boucles',
      title: 'Construire une liste Dart avec if et for',
      language: 'Dart',
      explanation:
          r'''Une liste conserve plusieurs valeurs dans un ordre. List<String> annonce une liste de chaînes ; les crochets de sa valeur contiennent ses entrées et les virgules les séparent. add ajoute une entrée à la fin. final empêche de remplacer la liste par une autre, mais ne rend pas son contenu immuable. Dans une nouvelle liste, un élément if ajoute une valeur seulement lorsque son test est vrai, tandis qu'un élément for produit une valeur par entrée parcourue. Flutter utilisera ces mêmes constructions pour produire des widgets à partir des missions du carnet. Essayons d'abord ce programme sans Flutter dans DartPad, ou dans listes.dart avec dart listes.dart depuis un terminal disposant du SDK Dart.''',
      example: r'''void main() {
  final List<String> sac = ['Carte'];
  sac.add('Lampe');
  final List<String> annonces = [
    if (sac.isEmpty) 'Le sac est vide.',
    for (final objet in sac) 'Objet : $objet',
  ];
  print(sac.length);
  for (final annonce in annonces) {
    print(annonce);
  }
}''',
      walkthrough:
          r'''Le sac commence avec Carte, puis add lui ajoute Lampe : length vaut deux. isEmpty est un booléen vrai si aucune entrée n'existe. Dans les crochets d'annonces, if choisit d'inclure ou non le message ; son test est faux ici. for donne successivement Carte puis Lampe au nom objet et ajoute deux phrases. Le for placé après print n'est plus un élément de collection : ses accolades délimitent le bloc exécuté pour chaque annonce. La sortie est 2, puis « Objet : Carte » et « Objet : Lampe ». Pour le cas vide, utilise sac = [] dans la déclaration et retire la ligne sac.add : la sortie devient 0 puis « Le sac est vide. ». Remets l'exemple après l'essai.''',
      task:
          'Ajoute une boussole, prédis le nombre et les trois annonces, puis réalise le cas vide en retirant aussi add.',
      question:
          'Pourquoi retirer également sac.add quand tu veux tester le sac vide ?',
      answers: [
        'Parce que add ajouterait Lampe avant le test isEmpty, même si la liste commence vide.',
        'Parce que final interdit toujours de changer le contenu d’une liste.',
        'Parce que for efface automatiquement les listes sans add.',
      ],
      correct: 0,
      feedback:
          'Les instructions s’exécutent dans l’ordre. Une liste initialement vide devient non vide après add ; le test isEmpty lit son contenu au moment de construire annonces.',
      documentTopics: [
        'dart-language-bcf2807b89553358b771',
        'dart-language-03b7f47b30cff6c65169',
        'dart-language-4afb76faab8ba629e21a',
        'dart-language-d7fb4e88de74f500230e',
      ],
    ),
    FoundationTopic(
      id: 'premiers-widgets',
      title: 'Assembler le premier arbre de widgets',
      language: 'Dart',
      explanation:
          r'''Un widget décrit un morceau d'interface. Les widgets s'imbriquent pour former un arbre : une application contient un écran, l'écran une disposition et la disposition un texte. import récupère les classes fournies par Flutter ; runApp confie le widget racine au moteur. Remplace lib/main.dart par l'exemple complet, puis relance ou recharge l'application. MaterialApp fournit le cadre de l'application et Scaffold une structure d'écran. Center place son enfant au centre et Text affiche une chaîne. Tu retrouves des constructions de classes Dart, mais leurs propriétés décrivent maintenant une interface. Cette première page n'a aucun état variable et doit simplement afficher le message au bon endroit.''',
      example: r'''import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Bienvenue, Mina !')),
      ),
    ),
  );
}''',
      walkthrough:
          r'''L'import rend les widgets Material disponibles dans ce fichier. runApp reçoit un objet MaterialApp. home, body et child sont des paramètres nommés : leur nom précise où placer la valeur après les deux-points. Chaque parenthèse fermante correspond à un constructeur ouvert plus haut. const annonce ici une description constante dont tous les arguments sont connus. L'enfant de Center est Text et le parent de Center est Scaffold. Lis cet arbre de l'extérieur vers l'intérieur pour retrouver le rôle de chaque niveau.''',
      task:
          'Change le message et dessine l’arbre MaterialApp → Scaffold → Center → Text.',
      question:
          'Quel widget place son enfant au centre de l’espace disponible ?',
      answers: ['Text', 'Center', 'MaterialApp uniquement'],
      correct: 1,
      feedback:
          'Center est un widget de disposition. Text décrit le contenu et MaterialApp fournit le cadre général de l’application.',
      documentTopics: [
        'Create a Flutter app',
        'Widget fundamentals',
        'Layout widgets on a screen',
      ],
    ),
    FoundationTopic(
      id: 'widget-personnalise',
      title: 'Créer un widget réutilisable avec un paramètre',
      language: 'Dart',
      explanation:
          r'''Un widget personnalisé donne un nom à un morceau d'interface réutilisable. StatelessWidget convient lorsque le widget décrit son affichage à partir de données reçues, sans posséder un état local changeant. Une classe hérite de ses capacités avec extends et fournit sa méthode build. Flutter appelle build pour obtenir la description des widgets enfants. Nous allons créer Carte avec un nom obligatoire. Son constructeur reçoit ce nom et la propriété final le conserve. Le parent choisit la valeur lors de la construction. Cette organisation permet de personnaliser plusieurs cartes en gardant leur description commune dans une seule classe, exactement comme les fiches Dart déjà étudiées.''',
      example: r'''import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Scaffold(body: Center(child: Carte(nom: 'Mina'))),
  ));
}

class Carte extends StatelessWidget {
  const Carte({super.key, required this.nom});
  final String nom;

  @override
  Widget build(BuildContext context) {
    return Text('Le carnet de $nom');
  }
}''',
      walkthrough:
          r'''extends StatelessWidget ajoute le contrat commun des widgets sans état. Le constructeur utilise des paramètres nommés entre accolades ; required exige nom et this.nom initialise sa propriété. super.key transmet la clé facultative au parent, utile à l'identification des widgets. @override signale que build fournit une méthode attendue par le parent. Son résultat est de type Widget ; context décrit sa place dans l'arbre. Nous ne le lisons pas encore. Le parent construit Carte(nom: 'Mina') et build prépare le Text correspondant.''',
      task:
          'Personnalise le nom reçu par Carte et ajoute une propriété finale pour sa spécialité.',
      question: 'Pourquoi nom est-il transmis à Carte par son constructeur ?',
      answers: [
        'Pour installer un autre SDK.',
        'Pour déclencher une lecture réseau.',
        'Pour personnaliser les données utilisées par son affichage.',
      ],
      correct: 2,
      feedback:
          'Le constructeur fournit les données de cette instance. Le même widget Carte peut ainsi décrire plusieurs personnages sans recopier build.',
      documentTopics: [
        'Widget fundamentals',
        'Create a custom StatelessWidget',
        'Make widgets reusable with constructor parameters',
      ],
    ),
    FoundationTopic(
      id: 'disposition',
      title: 'Ranger des widgets en colonne et en ligne',
      language: 'Dart',
      explanation:
          r'''Une disposition choisit comment placer plusieurs widgets dans l'espace disponible. Column range ses enfants verticalement et Row horizontalement. Leur paramètre children reçoit une liste Dart, écrite entre crochets, dont chaque entrée est un widget. Padding ajoute un espace autour de son enfant et SizedBox peut réserver un écart précis. Nous allons composer une petite carte avec un titre et une ligne de détails, sans coordonnées manuelles. Les parents fixent des contraintes de taille et les enfants choisissent une taille compatible. Pour cette première carte, garde des textes courts ; tu verras plus tard comment rendre de longues listes défilables ou partager la place avec Expanded.''',
      example: r'''import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Mina, exploratrice'),
            SizedBox(height: 12),
            Row(children: [Text('Forêt'), SizedBox(width: 12), Text('3 étoiles')]),
          ],
        ),
      ),
    ),
  ));
}''',
      walkthrough:
          r'''EdgeInsets.all(24) décrit vingt-quatre pixels logiques d'espace sur chaque côté. Column reçoit une liste de trois enfants ; mainAxisSize.min lui demande de ne prendre que la hauteur nécessaire. Le SizedBox vertical sépare le titre de la ligne. Row reçoit une autre liste et son SizedBox horizontal écarte les détails. Les virgules séparent les arguments ou les entrées des listes. Les crochets appartiennent à children et les parenthèses aux constructeurs : leur indentation aide à retrouver chaque fermeture.''',
      task:
          'Ajoute un deuxième écart vertical et une dernière ligne « Mission du samedi » sous les détails.',
      question: 'Quelle différence distingue child de children ?',
      answers: [
        'child reçoit un widget et children une liste de widgets.',
        'child est toujours un nombre.',
        'children installe automatiquement une base de données.',
      ],
      correct: 0,
      feedback:
          'Un parent à un seul enfant utilise souvent child. Row et Column regroupent plusieurs enfants via une liste children.',
      documentTopics: [
        'Layout widgets on a screen',
        'Arrange widgets using Column and Row',
        'Widget fundamentals',
      ],
    ),
    FoundationTopic(
      id: 'etat',
      title: 'Faire évoluer l’écran avec StatefulWidget',
      language: 'Dart',
      explanation:
          r'''Un compteur doit conserver sa valeur entre deux descriptions de l'écran. StatefulWidget associe le widget à un objet State qui porte cette mémoire locale. Flutter appelle build sur cet état ; lorsque setState signale un changement, il lui demande de reconstruire l'interface. Nous allons augmenter les étoiles avec un TextButton. Le widget reste une description et l'objet State possède le nombre qui évolue. Ce partage explique les deux classes de l'exemple. Le compteur ne survit pas à un redémarrage complet, car aucun stockage permanent n'est prévu. Essaie d'abord une activation, puis plusieurs, pour suivre la relation entre bouton, fonction, état et texte affiché.''',
      example: r'''import 'package:flutter/material.dart';

void main() { runApp(const MaterialApp(home: Compteur())); }

class Compteur extends StatefulWidget {
  const Compteur({super.key});
  @override
  State<Compteur> createState() { return _CompteurState(); }
}

class _CompteurState extends State<Compteur> {
  int etoiles = 0;
  void ajouter() {
    setState(() { etoiles += 1; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(onPressed: ajouter, child: Text('Étoiles : $etoiles')),
      ),
    );
  }
}''',
      walkthrough:
          r'''createState crée la mémoire de Compteur et State<Compteur> précise le widget auquel elle appartient. Le préfixe _ rend _CompteurState privé à la bibliothèque Dart. etoiles commence à zéro. onPressed reçoit ajouter sans parenthèses pour attendre l'action. setState reçoit une fonction anonyme () { ... } qui modifie le nombre ; += 1 ajoute une unité. Flutter peut alors réexécuter build et actualiser le Text. Une simple affectation sans setState ne demanderait pas ce nouvel affichage.''',
      task:
          'Ajoute un bouton de remise à zéro qui utilise setState, puis vérifie les deux actions.',
      question:
          'Pourquoi la modification du compteur se fait-elle dans setState ?',
      answers: [
        'Pour installer un autre navigateur.',
        'Pour signaler à Flutter qu’il doit actualiser l’interface dépendante.',
        'Pour rendre le nombre immuable.',
      ],
      correct: 1,
      feedback:
          'setState effectue la modification locale et demande une reconstruction. Le texte peut ainsi refléter le nouvel état au prochain rendu.',
      documentTopics: [
        'Learn about stateful widgets',
        'Convert a StatelessWidget to a StatefulWidget',
        'Trigger UI updates with setState',
      ],
    ),
    FoundationTopic(
      id: 'saisie',
      title: 'Lire un nom saisi sans perdre le fil des données',
      language: 'Dart',
      explanation:
          r'''Un champ TextField émet une nouvelle valeur lorsque la personne modifie son texte. Son paramètre onChanged reçoit une fonction qui accepte cette chaîne. Nous allons la stocker dans l'état de notre écran, puis afficher une salutation. La valeur nom reste donc l'endroit où retrouver ce que l'interface utilise. Un InputDecoration fournit un libellé au champ pour expliquer quoi saisir. Cette version ne demande aucun contrôleur, car nous voulons seulement recevoir les modifications de l'utilisateur, sans changer le champ par programme. Remplace lib/main.dart par l'exemple complet et teste le champ puis son effacement. Aucune donnée n'est encore envoyée ni enregistrée hors de l'application.''',
      example: r'''import 'package:flutter/material.dart';

void main() { runApp(const MaterialApp(home: Accueil())); }

class Accueil extends StatefulWidget {
  const Accueil({super.key});
  @override
  State<Accueil> createState() { return _AccueilState(); }
}

class _AccueilState extends State<Accueil> {
  String nom = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Ton nom d’explorateur'),
            onChanged: (valeur) { setState(() { nom = valeur; }); },
          ),
          Text(nom.isEmpty ? 'Choisis ton nom.' : 'Bienvenue, $nom !'),
        ]),
      ),
    );
  }
}''',
      walkthrough:
          r'''nom est une propriété String de l'état. onChanged fournit valeur, le nouveau texte, à une fonction anonyme ; setState l'affecte à nom et demande le nouvel affichage. isEmpty teste si la chaîne est vide. La forme test ? A : B choisit ici le message initial ou la salutation. InputDecoration reçoit labelText pour nommer le champ. Contrairement aux premières cartes constantes, la colonne contient des widgets dépendants d'un état variable : elle n'est donc pas construite avec const.''',
      task:
          'Accueille un personnage inventé et vérifie que le message initial revient lorsque tu effaces son nom.',
      question: 'Que fournit onChanged à la fonction de cet exemple ?',
      answers: [
        'Le dossier complet de l’application.',
        'Un widget Text déjà construit.',
        'La nouvelle chaîne de texte saisie.',
      ],
      correct: 2,
      feedback:
          'onChanged transmet le nouveau texte. Nous le stockons dans nom avec setState pour que la salutation se mette à jour.',
      documentTopics: [
        'Handle user input',
        'Build a text input widget with TextField',
        'Learn about stateful widgets',
      ],
    ),
    FoundationTopic(
      id: 'projet-local',
      title: 'Créer un carnet Flutter avec une liste défilable',
      language: 'Dart',
      explanation:
          r'''Le carnet doit maintenant conserver plusieurs missions pendant la session et les montrer dans une petite fenêtre. Remplace lib/main.dart du projet carnet par l'exemple complet. L'état contient le texte saisi et une liste de missions. Ajouter prépare le titre avec trim, refuse un titre vide puis modifie la liste dans setState. Le widget ListView range ses enfants verticalement et permet de défiler lorsque leur hauteur dépasse la place disponible. Il reçoit ici la même liste children que Column, mais fournit ce défilement. Les éléments if et for étudiés en Dart choisissent le message vide et produisent les Text à partir des données. Le moteur Flutter externe au cours doit réellement lancer ce fichier.''',
      example: r'''import 'package:flutter/material.dart';

void main() { runApp(const MaterialApp(home: Carnet())); }

class Carnet extends StatefulWidget {
  const Carnet({super.key});
  @override
  State<Carnet> createState() { return _CarnetState(); }
}

class _CarnetState extends State<Carnet> {
  String saisie = '';
  final List<String> missions = [];

  void ajouter() {
    final titre = saisie.trim();
    if (titre.isEmpty) {
      return;
    }
    setState(() { missions.add(titre); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Le carnet des missions'),
          TextField(
            decoration: const InputDecoration(labelText: 'Nouvelle mission'),
            onChanged: (valeur) { setState(() { saisie = valeur; }); },
          ),
          TextButton(onPressed: ajouter, child: const Text('Ajouter')),
          Text('Missions : ${missions.length}'),
          if (missions.isEmpty) const Text('Aucune mission pour le moment.'),
          for (final titre in missions) Text(titre),
        ],
      ),
    );
  }
}''',
      walkthrough:
          r'''Dans ajouter, trim renvoie un texte sans espaces aux extrémités ; if exécute son bloc si isEmpty vaut true. return sans valeur termine alors cette fonction void avant l'ajout. Avec un titre, add modifie la liste et setState demande de reconstruire l'affichage. ${missions.length} insère son nombre d'entrées. Le champ garde son texte après un ajout : nous n'avons pas programmé son effacement, et un autre clic ajoute volontairement une autre entrée identique. Depuis carnet, lance flutter run -d chrome ; si une session est déjà ouverte, enregistre puis utilise R pour repartir de ce nouveau widget racine. Ajoute des missions jusqu'à dépasser la fenêtre et fais défiler ListView. Un redémarrage complet vide la liste : aucun fichier de données n'est encore écrit.''',
      task:
          'Ajoute «  Explorer le jardin  », essaie ensuite trois espaces et vérifie que le nombre ne change pas. Ajoute plusieurs titres longs, réduis la hauteur de fenêtre puis atteins le dernier par défilement. Note aussi le résultat d’un redémarrage complet.',
      question:
          'La liste contient une mission et tu appuies sur Ajouter avec une saisie de trois espaces. Que se passe-t-il ?',
      answers: [
        'Une mission vide est obligatoirement ajoutée par TextField.',
        'Le compteur passe à zéro et la liste existante est effacée.',
        'trim donne un titre vide et return termine l’action avant add ; la mission existante reste.',
      ],
      correct: 2,
      feedback:
          'Le contrôle précède la modification de la collection. Un titre vide n’est pas ajouté et les entrées déjà présentes restent inchangées ; ListView décrit ensuite les données conservées dans l’état.',
      documentTopics: [
        'flutter-manual-4a0f73ab1c35faa4cf5f',
        'flutter-manual-ed6e1ccc8d284b4a76fc',
        'dart-language-b17f96970e961dd4ec0c',
        'dart-language-03b7f47b30cff6c65169',
        'dart-language-4afb76faab8ba629e21a',
      ],
    ),
    FoundationTopic(
      id: 'tests-widget',
      title: 'Tester les saisies et l’état du carnet Flutter',
      language: 'Dart',
      explanation:
          r'''Vérifions le vrai Carnet de lib/main.dart dans sa version projet-local, sans le réécrire dans le test. Dans le projet carnet, crée test/carnet_test.dart avec cet exemple complet. Le paquet flutter_test, fourni par le projet généré, propose testWidgets et un WidgetTester. pumpWidget construit le widget avec MaterialApp ; enterText et tap envoient des actions au champ et au bouton. Chaque action asynchrone fournit un résultat à attendre : async permet d'utiliser await pour exécuter ces opérations dans l'ordre. Après la modification de l'état, pump demande une image dans l'environnement de test avant les assertions. Ces tests vérifient un arbre de widgets ; ils ne lancent pas à eux seuls Chrome ni une application sur téléphone.''',
      example: r'''import 'package:carnet/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('refuse une première mission vide', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Carnet()));
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Ajouter'));
    await tester.pump();
    expect(find.text('Missions : 0'), findsOneWidget);
    expect(find.text('Aucune mission pour le moment.'), findsOneWidget);
  });

  testWidgets('nettoie un titre et conserve la liste après un refus', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Carnet()));
    await tester.enterText(find.byType(TextField), '  Explorer le jardin  ');
    await tester.tap(find.text('Ajouter'));
    await tester.pump();
    expect(find.text('Explorer le jardin'), findsOneWidget);
    expect(find.text('Missions : 1'), findsOneWidget);
    expect(find.text('Aucune mission pour le moment.'), findsNothing);
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Ajouter'));
    await tester.pump();
    expect(find.text('Explorer le jardin'), findsOneWidget);
    expect(find.text('Missions : 1'), findsOneWidget);
  });
}''',
      walkthrough:
          r'''Depuis le dossier carnet contenant pubspec.yaml, lance flutter test test/carnet_test.dart dans le terminal. Cette commande est à exécuter dans ton environnement Flutter réel, pas dans le carnet de code de l'application de cours. Le nom package:carnet vient du name: carnet de ce projet ; adapte-le si tu avais choisi un autre nom. find.byType choisit le TextField et find.text recherche un texte exact ; expect compare le résultat à findsOneWidget ou findsNothing. Le titre de saisie contient des espaces, contrairement au titre nettoyé de la liste, ce qui distingue ces deux emplacements. Chaque test reconstruit un Carnet neuf. Le bilan attendu est deux tests réussis. Dans le second test, change seulement l'attente de compteur à deux, observe l'échec puis restaure un. Le projet généré peut aussi garder son ancien widget_test.dart de compteur ; la commande ciblée choisit uniquement ce nouveau fichier.''',
      task:
          'Exécute les deux scénarios, provoque puis corrige l’attente fausse et essaie ensuite le même refus dans Chrome. Ajoute un cas avec un titre Unicode et vérifie que sa ligne reste visible après une saisie refusée.',
      question: 'Pourquoi appeler pump après l’activation d’Ajouter ?',
      answers: [
        'Pour installer Flutter à chaque clic.',
        'Pour enregistrer automatiquement la mission sur le disque.',
        'Pour reconstruire l’affichage après le changement d’état avant de rechercher les textes attendus.',
      ],
      correct: 2,
      feedback:
          'Les actions et le rendu sont pilotés par le test. Attendre tap puis pump permet d’observer l’arbre issu du nouvel état ; vérifier le texte avant cette image peut lire l’affichage précédent.',
      documentTopics: [
        'https://docs.flutter.dev/cookbook/testing/widget/tap-drag',
      ],
    ),
  ],
  'unity': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Unity',
      explanation:
          r'''Unity est un moteur de jeu : il rassemble un éditeur de scènes, un affichage, une simulation physique et des outils de programmation. Une scène décrit un espace de jeu et les objets qui s'y trouvent. Un GameObject est un objet de cette scène ; ses composants déterminent son apparence et son comportement. Tu vas construire un petit laboratoire avec un cube qui se déplace et rencontre un sol. Ce cours reprend l'éditeur, les coordonnées et les bases C# avant de parler de réutilisation. Tu peux commencer sans autre expérience. Fais une modification à la fois, lance le jeu puis arrête-le pour comparer ce qui appartient à la scène enregistrée et ce qui arrive pendant l'essai.''',
      example: r'''Scène : Laboratoire
  Main Camera : ce que voit le joueur
  Cube : l’objet à observer
  Sol : la surface de rencontre''',
      walkthrough:
          r'''Ce schéma n'est pas du code à exécuter. Il présente trois objets que nous allons créer dans une scène. La caméra définit ce qui apparaît dans la vue Game, tandis que la vue Scene sert à travailler librement dans l'éditeur. Le cube et le sol recevront des composants : leur forme visible et leur volume de collision ne sont pas exactement le même rôle. Cette séparation deviendra utile lorsque nous ajouterons un script C# au cube.''',
      task:
          'Imagine le cube comme un petit robot et donne un nom à son laboratoire.',
      question: 'Quel rôle joue une scène Unity ?',
      answers: [
        'Décrire les objets et l’espace d’une partie du jeu.',
        'Remplacer le langage C#.',
        'Définir uniquement le mot de passe du joueur.',
      ],
      correct: 0,
      feedback:
          'Une scène rassemble les GameObjects d’un espace de jeu. Leurs composants fournissent apparence, position et comportements.',
      documentTopics: [
        'Unity 6.6 User Manual',
        'The GameObject class',
        'Create scripts',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer l’éditeur et sauvegarder sa première scène',
      explanation:
          r'''Installe Unity Hub depuis unity.com/download, puis utilise Installs > Install Editor pour ajouter une version Unity 6 LTS. Dans Hub, choisis Projects > New project et un modèle 3D simple. Nomme le projet Laboratoire et ouvre-le. Dans Unity, Hierarchy liste les objets de la scène, Inspector montre les propriétés de la sélection et Project contient les fichiers enregistrés. Enregistre la scène avec File > Save As sous Assets/Scenes/Laboratoire.unity. Le bouton Play démarre l'essai dans Game et un second clic l'arrête. Les changements faits pendant Play disparaissent généralement en quittant ce mode ; règle donc ta scène hors lecture pour conserver ton travail.''',
      example: r'''Hierarchy → sélectionner un objet
Inspector → modifier ses propriétés
Project → retrouver les fichiers Assets
Scene → travailler dans l’espace
Game → voir le résultat de la caméra''',
      walkthrough:
          r'''Chaque ligne est un repère d'interface, pas une commande de terminal. Commence par sélectionner Main Camera dans Hierarchy et retrouve son composant Transform dans Inspector. Le fichier .unity enregistré contient la scène ; le dossier Assets regroupe ses ressources. Si tu ne vois pas une fenêtre, le menu Window permet de la réafficher. Lance Play puis arrête immédiatement pour reconnaître l'état de l'éditeur. Nous ajouterons ensuite un objet visible avant tout script.''',
      task:
          'Sauvegarde la scène et retrouve son fichier dans Project, puis identifie les vues Scene et Game.',
      question:
          'Quand régler la scène pour conserver simplement tes changements ?',
      answers: [
        'Uniquement pendant Play sans sauvegarder.',
        'Hors du mode Play, puis en enregistrant la scène.',
        'Dans le nom du fichier du navigateur.',
      ],
      correct: 1,
      feedback:
          'Le mode Play sert aux essais et restaure généralement la scène à l’arrêt. Les réglages durables se font hors lecture puis se sauvegardent.',
      documentTopics: [
        'Unity Editor interface',
        'The GameObject class',
        'Create scripts',
      ],
    ),
    FoundationTopic(
      id: 'scene-coordonnees',
      title: 'Placer le cube avec les coordonnées du monde',
      explanation:
          r'''Dans Hierarchy, choisis GameObject > 3D Object > Cube, puis nomme-le Robot. Transform règle sa position, sa rotation et son échelle. En 3D, X repère la direction horizontale, Y la hauteur et Z la profondeur. Les valeurs sont des unités de scène, pas des pixels d'écran. Garde ces objets à la racine de Hierarchy : sans parent, leur position correspond au monde. Crée aussi un Plane nommé Sol à la position zéro et place Robot en (0, 1, 0). Règle Main Camera à Position (0, 4, -7) et Rotation (20, 0, 0) pour voir le cube et le sol dans Game. Enregistre la scène hors Play.''',
      example: r'''Robot / Transform
  Position : X = 0, Y = 1, Z = 0
  Rotation : X = 0, Y = 0, Z = 0
  Scale    : X = 1, Y = 1, Z = 1

Sol / Transform
  Position : X = 0, Y = 0, Z = 0

Main Camera / Transform
  Position : X = 0, Y = 4, Z = -7
  Rotation : X = 20, Y = 0, Z = 0''',
      walkthrough:
          r'''Ces valeurs se saisissent dans Inspector pour les objets sélectionnés. Position situe l'objet ; Rotation l'oriente en degrés et Scale change sa taille relative. Une échelle de un conserve la taille de base. Le cube possède notamment un composant de rendu et un Box Collider, son volume de collision. Le Plane possède aussi une collision. Ces volumes ne provoqueront pas encore une chute : il faudra ajouter un composant Rigidbody pour confier le mouvement à la physique.''',
      task:
          'Déplace Robot d’une unité vers la droite puis vers le haut et identifie le champ qui change à chaque fois.',
      question:
          'Quelle coordonnée augmente pour monter dans le monde Unity utilisé ici ?',
      answers: ['Z uniquement.', 'X uniquement.', 'Y'],
      correct: 2,
      feedback:
          'Dans ce repère 3D, Y représente la hauteur. X est horizontal et Z décrit la profondeur ; la caméra détermine ensuite leur projection à l’écran.',
      documentTopics: [
        'The GameObject class',
        'Transforms',
        'Primitive and placeholder objects',
      ],
    ),
    FoundationTopic(
      id: 'premier-script',
      title: 'Attacher un premier script C# au cube',
      language: 'C#',
      explanation:
          r'''Un script est un fichier texte qui contient des instructions. Unity utilise C# pour écrire les comportements. Dans Project, crée Assets/Scripts puis Assets > Create > Scripting > MonoBehaviour Script. Nomme le fichier Robot.cs et ouvre-le dans ton éditeur de code. Remplace son contenu par l'exemple, enregistre et attends que Unity termine la compilation. Fais glisser Robot.cs sur l'objet Robot dans Hierarchy pour lui ajouter ce composant. Lance Play et ouvre Window > General > Console : le message doit apparaître une fois. Le nom de la classe correspond ici au nom du fichier, ce qui permet à Unity de reconnaître correctement le composant.''',
      example: r'''using UnityEngine;

public class Robot : MonoBehaviour
{
    void Start()
    {
        Debug.Log("Le robot est prêt !");
    }
}''',
      walkthrough:
          r'''using UnityEngine rend les outils Unity accessibles. class définit Robot et : MonoBehaviour lui donne les capacités d'un composant de comportement. public permet à Unity de retrouver ce type. Start est une méthode que le moteur appelle au début de l'activité du composant ; void signifie qu'elle ne renvoie pas de valeur. Les accolades regroupent les instructions et le point-virgule termine Debug.Log, qui écrit dans la Console. Les guillemets délimitent le texte du message.''',
      task:
          'Personnalise le message et vérifie qu’il apparaît au lancement, sans être répété à chaque image.',
      question:
          'Pourquoi le fichier et la classe portent-ils tous deux le nom Robot ?',
      answers: [
        'Pour que Unity identifie et attache ce composant de script.',
        'Pour obliger le cube à devenir rond.',
        'Pour modifier la résolution du jeu.',
      ],
      correct: 0,
      feedback:
          'La correspondance du nom de classe et du fichier permet l’usage du script comme composant Unity. Il doit ensuite être attaché à un GameObject actif.',
      documentTopics: [
        'Create scripts',
        'Script file names and namespaces',
        'Scripts in the Inspector window',
      ],
    ),
    FoundationTopic(
      id: 'csharp-valeurs-fonctions',
      title: 'Donner une énergie au robot et appeler une méthode',
      language: 'C#',
      explanation:
          r'''Une variable donne un nom à une valeur. En C#, int représente un entier, string du texte et bool un vrai ou faux. Le signe = affecte une valeur ; + additionne des nombres ou assemble des textes. Une méthode regroupe un travail et peut recevoir un paramètre. Nous allons donner une énergie au robot et créer une méthode qui la diminue. Remplace le script Robot.cs existant par l'exemple plutôt que créer une seconde classe Robot. Start appelle la méthode une fois et affiche le résultat dans la Console. Tu apprends ainsi à lire un état de jeu avant de lui donner une action visuelle ou un lien avec la physique.''',
      example: r'''using UnityEngine;

public class Robot : MonoBehaviour
{
    int energie = 10;
    void Start()
    {
        Consommer(3);
        Debug.Log("Énergie : " + energie);
    }
    void Consommer(int quantite)
    {
        energie = energie - quantite;
    }
}''',
      walkthrough:
          r'''energie est une donnée du composant et commence à dix. Start appelle Consommer(3) ; le paramètre quantite reçoit trois. La méthode soustrait cette valeur et affecte sept à energie. Son type de retour void indique qu'aucun résultat n'est renvoyé ; elle modifie une donnée du composant. Debug.Log assemble ensuite texte et nombre. Les parenthèses de l'appel déclenchent la méthode, tandis que ses accolades contiennent le travail à effectuer. Chaque Robot attaché possède sa propre énergie.''',
      task:
          'Fais deux consommations de deux points et prédis l’énergie affichée avant Play.',
      question:
          'Quelle énergie reste après Consommer(3) depuis la valeur dix ?',
      answers: ['Treize.', 'Sept.', 'Trois seulement.'],
      correct: 1,
      feedback:
          'Le paramètre reçoit trois et l’affectation calcule 10 - 3. L’état energie du composant vaut donc sept.',
      documentTopics: [
        'Create scripts',
        'Introduction to programming in Unity',
        'Manuel C# : méthodes',
      ],
    ),
    FoundationTopic(
      id: 'mouvement-temps',
      title: 'Déplacer le robot à une vitesse régulière',
      language: 'C#',
      explanation:
          r'''Un jeu produit une succession d'images. Update est une méthode que Unity appelle à chaque image pour les comportements concernés. Pour déplacer un objet à vitesse régulière, il faut tenir compte du temps passé entre deux images. Time.deltaTime donne cette durée en secondes. Multiplier une vitesse en unités par seconde par cette durée produit une distance pour l'image courante. Le composant Transform sait appliquer ce déplacement. Remplace Robot.cs par l'exemple et teste sur le cube sans Rigidbody. Ce mouvement volontairement simple ne simule ni poussée ni chute : il sert à comprendre coordonnées, vitesse et temps avant de confier des mouvements à la physique.''',
      example: r'''using UnityEngine;

public class Robot : MonoBehaviour
{
    public float vitesse = 1f;
    void Update()
    {
        transform.Translate(Vector3.right * vitesse * Time.deltaTime, Space.World);
    }
}''',
      walkthrough:
          r'''float représente un nombre à virgule et f précise ce type dans 1f. public expose vitesse dans Inspector : modifie ce champ hors Play pour comparer un et deux. Une valeur déjà enregistrée dans Inspector peut rester prioritaire sur le défaut du fichier C#. transform désigne le Transform de cet objet. Vector3.right est la direction (1, 0, 0) ; * la multiplie par la distance. Translate applique ce déplacement selon les axes du monde grâce à Space.World. Une unité par seconde produit environ deux unités en deux secondes, même si la fréquence des images change.''',
      task:
          'Compare les vitesses un et deux, puis essaie Vector3.up pour identifier le changement d’axe.',
      question: 'Pourquoi multiplier par Time.deltaTime ?',
      answers: [
        'Pour changer le nom du cube.',
        'Pour déplacer le robot d’un nombre fixe de pixels par image.',
        'Pour transformer une vitesse par seconde en distance pour cette image.',
      ],
      correct: 2,
      feedback:
          'deltaTime mesure la durée écoulée entre les images. Le déplacement dépend ainsi du temps réel au lieu d’augmenter avec le nombre d’images.',
      documentTopics: [
        'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Transform.Translate.html',
      ],
    ),
    FoundationTopic(
      id: 'physique-contact',
      title: 'Observer une chute et recevoir un contact',
      language: 'C#',
      explanation:
          r'''La physique simule des mouvements et des contacts à partir de composants. Un Collider décrit un volume ; un Rigidbody confie un objet à la simulation. Arrête Play, remplace Robot.cs par l'exemple et place le cube en (0, 3, 0). Dans Inspector, ajoute un Rigidbody au cube, laisse Use Gravity activé et garde son Box Collider hors du mode Is Trigger. Le sol doit conserver son Collider. Lance Play : le cube tombe, rencontre le sol et le moteur appelle OnCollisionEnter. Nous affichons le nom rencontré dans la Console. Le déplacement direct de Transform a été retiré afin que cet essai soit piloté par la simulation physique.''',
      example: r'''using UnityEngine;

public class Robot : MonoBehaviour
{
    void OnCollisionEnter(Collision contact)
    {
        Debug.Log("Contact avec " + contact.gameObject.name);
    }
}''',
      walkthrough:
          r'''OnCollisionEnter est une méthode de rappel reconnue par Unity pour les collisions 3D. Son paramètre Collision fournit les informations de rencontre. contact.gameObject donne l'autre objet et .name son nom. Il faut des volumes de collision compatibles et au moins un Rigidbody impliqué pour cet essai. Garde les composants 3D : Collider2D et Rigidbody2D appartiennent à une simulation différente. Si aucun message n'arrive, vérifie que le script est attaché au cube, que le sol est sous lui et que la Console est ouverte.''',
      task:
          'Renomme le sol « Quai de départ » et retrouve ce nom dans le message produit par la chute.',
      question: 'Quel composant fait participer le cube à la chute simulée ?',
      answers: [
        'Rigidbody avec sa gravité activée.',
        'Le nom Robot seulement.',
        'Un fichier CSS.',
      ],
      correct: 0,
      feedback:
          'Rigidbody pilote ici le mouvement physique. Les Colliders décrivent les volumes qui entrent en contact avec le sol.',
      documentTopics: [
        'The GameObject class',
        'Access components',
        'Create scripts',
        'Physics',
      ],
    ),
    FoundationTopic(
      id: 'prefab',
      title: 'Réutiliser le robot avec un prefab',
      explanation:
          r'''Un prefab est une ressource qui conserve la configuration d'un GameObject et de ses composants pour la réutiliser. Maintenant que tu sais créer, placer et programmer un objet, tu peux enregistrer ce modèle de robot. Hors Play, crée Assets/Prefabs dans Project puis fais glisser Robot depuis Hierarchy vers ce dossier. Le fichier obtenu conserve notamment le Transform, le rendu, le Collider, le Rigidbody et le script attaché. Glisse ensuite deux instances dans la scène, à des positions différentes au-dessus du sol. Chaque instance possède ses propres composants pendant le jeu. Cette réutilisation évite de reconstruire manuellement la même configuration pour chaque exemplaire du laboratoire.''',
      example: r'''Assets/Prefabs/Robot.prefab → modèle enregistré

Hierarchy
  Robot A : Position (-2, 3, 0)
  Robot B : Position (2, 5, 0)
  Sol''',
      walkthrough:
          r'''Le schéma distingue la ressource prefab, conservée dans Project, et ses instances placées dans la scène. Les positions se modifient dans Inspector hors Play. Chaque instance peut rencontrer le même sol et exécuter son script. Une modification du modèle peut être répercutée sur ses instances ; une modification propre à une instance est un remplacement local. Pour ce premier essai, conserve seulement des positions distinctes et évite d'appliquer par erreur un changement de position à tout le modèle.''',
      task:
          'Place deux robots à des hauteurs différentes et prédis lequel touchera le sol en premier.',
      question: 'Que conserve un prefab dans cet exemple ?',
      answers: [
        'Uniquement la capture d’écran du cube.',
        'Une configuration réutilisable d’objet et de composants.',
        'La dernière phrase tapée dans le navigateur.',
      ],
      correct: 1,
      feedback:
          'Le prefab est un modèle de GameObject avec ses composants. Les exemplaires de la scène sont des instances que le jeu peut faire évoluer séparément.',
      documentTopics: [
        'The GameObject class',
        'Create and destroy GameObjects',
        'Prefabs',
      ],
    ),
    FoundationTopic(
      id: 'reference-cible',
      title: 'Relier une cible et diagnostiquer une référence manquante',
      language: 'C#',
      explanation:
          r'''Un composant peut recevoir la référence d'un autre objet par Inspector. Une référence désigne cet objet, plutôt qu'une copie de son nom. Hors Play dans Laboratoire, crée un nouveau Cube nommé Guide en (-2, 1, 0), sans Rigidbody, puis un objet vide Destination en (2, 1, 0). Crée Assets/Scripts/VersCible.cs et attache-le seulement à Guide. Le champ public Transform cible attend le Transform d'un objet de la scène : glisse Destination depuis Hierarchy dans ce champ. Vector3.MoveTowards calcule une position rapprochée sans dépasser la cible avec un pas positif. L'exemple vérifie les réglages avant de les utiliser afin qu'une erreur de configuration produise un diagnostic identifiable.''',
      example: r'''using UnityEngine;

public class VersCible : MonoBehaviour
{
    public Transform cible;
    public float vitesse = 1f;

    void Start()
    {
        if (vitesse < 0f)
        {
            Debug.LogError("Vitesse positive ou nulle attendue.", this);
            enabled = false;
        }
    }

    void Update()
    {
        if (cible == null)
        {
            Debug.LogError("Glisse Destination dans le champ cible de Guide.", this);
            enabled = false;
            return;
        }
        float pas = vitesse * Time.deltaTime;
        transform.position = Vector3.MoveTowards(transform.position, cible.position, pas);
    }
}''',
      walkthrough:
          r'''if choisit un bloc lorsque son test est vrai ; < compare la vitesse à zéro et == null reconnaît ici une référence Unity absente. enabled = false désactive ce composant, donc le moteur cesse ses appels Update ; Guide reste visible. return quitte l'appel courant avant de lire cible.position. Debug.LogError écrit un message rouge ; son second argument this relie le message à ce composant pour le retrouver dans l'éditeur. Avec vitesse à un et la cible assignée, Guide parcourt environ quatre unités en quatre secondes puis s'arrête en (2, 1, 0), sans oscillation. Avec zéro, il reste immobile. Pour tester le défaut, arrête Play, vide cible dans Inspector puis relance : un message utile apparaît et le script se désactive. Arrête avant de réassigner et de relancer. Une vitesse négative est refusée au démarrage, car un pas négatif éloignerait l'objet de sa cible.''',
      task:
          'Vérifie la cible assignée, la cible absente, la vitesse zéro puis -1. Après chaque défaut, corrige hors Play et relance. Note le message exact, l’objet concerné et la position finale ; conserve la scène enregistrée.',
      question:
          'Pourquoi return suit-il le diagnostic de cible absente dans Update ?',
      answers: [
        'Pour créer automatiquement Destination.',
        'Pour empêcher cet appel de continuer jusqu’à la lecture d’une référence absente.',
        'Pour supprimer tous les objets de la scène.',
      ],
      correct: 1,
      feedback:
          'Désactiver le composant évite les prochains Update, mais n’arrête pas à lui seul les lignes de l’appel courant. return empêche immédiatement la lecture de cible.position.',
      documentTopics: [
        'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Vector3.MoveTowards.html',
        'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Debug.LogError.html',
        'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Behaviour-enabled.html',
      ],
    ),
    FoundationTopic(
      id: 'entrees-actions',
      title: 'U1 · Choisir le système d’entrée et observer une action',
      language: 'C#',
      explanation:
          r'''Prolonge le laboratoire dans une copie du projet, réalisée quand l'éditeur est fermé. La cible de cette suite est Unity 6.3 LTS, branche 6000.3 ; relève le numéro complet 6000.3.xf1 réellement installé dans Hub et Help > About. Dans Window > Package Management > Package Manager, ajoute par nom com.unity.inputsystem, version 1.17.0. Un paquet est une bibliothèque livrée séparément de l'éditeur. Si cette version est refusée comme incompatible, conserve le diagnostic et revois le couple de versions avant de continuer. Dans Edit > Project Settings > Player > Other Settings, choisis Active Input Handling = Input System Package (New), puis accepte le redémarrage. Le vieux système Input Manager et le nouveau paquet possèdent des API différentes. Ici, tous les nouveaux scripts utilisent le nouveau paquet. Le manuel local Unity 6.6 reste une lecture complémentaire ; il ne certifie pas cette procédure 6.3.''',
      example: r'''// Assets/Scripts/LireCommande.cs
using UnityEngine;
using UnityEngine.InputSystem;

public class LireCommande : MonoBehaviour
{
    public InputActionReference mouvement;
    public Vector2 commande;

    void OnEnable()
    {
        if (mouvement == null || mouvement.action == null)
        {
            Debug.LogError("Choisis l'action Joueur/Move dans mouvement.", this);
            enabled = false;
            return;
        }
        mouvement.action.Enable();
    }

    void OnDisable()
    {
        if (mouvement != null && mouvement.action != null)
            mouvement.action.Disable();
        commande = Vector2.zero;
    }

    void Update()
    {
        commande = Application.isFocused
            ? mouvement.action.ReadValue<Vector2>()
            : Vector2.zero;
    }
}''',
      walkthrough:
          r'''Hors Play, désactive les anciens scripts de mouvement et garde un seul cube d'essai nommé Pilote. Crée Assets/Commandes.inputactions avec Create > Input Actions, ouvre-le et ajoute une Action Map Joueur, puis l'action Move de type Value avec Control Type Vector2. Ajoute un binding composite 2D Vector, mode Digital Normalized : Up = <Keyboard>/upArrow, Down = <Keyboard>/downArrow, Left = <Keyboard>/leftArrow, Right = <Keyboard>/rightArrow. Enregistre l'asset. Dans les réglages Input System Package, garde Update Mode = Process Events In Dynamic Update : les entrées sont traitées pour les images. Attache LireCommande à Pilote et sélectionne Joueur/Move dans son champ mouvement avec le sélecteur d'action. InputActionReference désigne cette action enregistrée ; ReadValue<Vector2>() demande sa valeur sous forme de deux nombres. OnEnable active sa lecture et OnDisable la libère : ce premier atelier donne un seul propriétaire à cette action. || signifie « ou » et && « et ». Le choix condition ? valeur_si_vrai : valeur_si_faux remet la commande à zéro lorsque l'application perd le focus. Lance Play et observe commande dans Inspector, sans déplacer encore le cube : sans touche, (0, 0) ; droite, (1, 0) ; gauche, (-1, 0). Une diagonale est normalisée pour ne pas dépasser une longueur de un. Une erreur de namespace demande de contrôler le paquet et la compilation ; une valeur toujours nulle demande de contrôler la référence, les bindings et le focus. Quitter seulement la vue Game et quitter l'application Unity sont deux essais distincts.''',
      task:
          'Note le numéro complet de l’éditeur, Input System 1.17.0 et le backend actif depuis Packages/manifest.json et les réglages. Relève absence d’appui, droite, gauche et diagonale. Maintiens une touche, clique dans Inspector puis hors de Unity, reviens dans Game et relâche-la. Note la politique de focus observée. Vide enfin mouvement hors Play, vérifie le diagnostic puis réassigne l’action.',
      question:
          'Le paquet est installé, mais mouvement est vide dans Inspector. Que faut-il relier avant de lire Move ?',
      answers: [
        'Le nom du cube écrit dans une chaîne quelconque.',
        'Une référence vers l’action Joueur/Move de Commandes.inputactions.',
        'Le fichier du manuel Unity 6.6 comme composant.',
      ],
      correct: 1,
      feedback:
          'Installer le paquet fournit l’API ; l’asset définit les actions et les bindings. Le composant doit recevoir la référence de l’action choisie puis l’activer. Le message prévu signale cette configuration manquante.',
      documentTopics: [
        'https://docs.unity3d.com/Packages/com.unity.inputsystem@1.17/manual/Installation.html',
        'https://docs.unity3d.com/Packages/com.unity.inputsystem@1.17/manual/Actions.html',
      ],
    ),
    FoundationTopic(
      id: 'mouvement-physique-entree',
      title: 'U2 · Transmettre la commande au pas de physique',
      language: 'C#',
      explanation:
          r'''Garde la cible Unity 6.3 LTS (6000.3, correctif complet à relever) et Input System 1.17.0 de U1. La commande est lue dans Update ; la simulation avance selon un pas fixe, qui peut être exécuté zéro, une ou plusieurs fois entre deux images. Nous choisissons ici un Rigidbody cinématique déplacé par MovePosition dans FixedUpdate. Cinématique signifie que notre programme décide de sa trajectoire ; il ne tombe pas sous les forces. Hors Play, ajoute un Rigidbody à Pilote, coche Is Kinematic, désactive Use Gravity et choisis Interpolate pour lisser son affichage. Retire tout autre déplacement de ce même objet, notamment Transform.Translate et VersCible. Garde LireCommande et ajoute le composant ci-dessous. Un corps dynamique poussé par AddForce constituerait un autre contrat : ce moteur cinématique n'est pas une promesse de blocage contre tous les obstacles.''',
      example: r'''// Assets/Scripts/DeplacementPhysique.cs
using UnityEngine;

public class DeplacementPhysique : MonoBehaviour
{
    public float vitesse = 2f;
    public int imagesVisees = 60;
    Rigidbody corps;
    LireCommande lecture;

    void Awake()
    {
        corps = GetComponent<Rigidbody>();
        lecture = GetComponent<LireCommande>();
        if (corps == null || lecture == null || vitesse < 0f)
        {
            Debug.LogError("Rigidbody, LireCommande et vitesse >= 0 requis.", this);
            enabled = false;
            return;
        }
        if (!corps.isKinematic)
        {
            Debug.LogError("Cet atelier attend un corps cinématique.", this);
            enabled = false;
            return;
        }
        QualitySettings.vSyncCount = 0;
        Application.targetFrameRate = imagesVisees;
    }

    void FixedUpdate()
    {
        if (!Application.isFocused) return;
        Vector2 entree = lecture.commande;
        Vector3 direction = new Vector3(entree.x, 0f, entree.y);
        direction = Vector3.ClampMagnitude(direction, 1f);
        Vector3 pas = direction * vitesse * Time.fixedDeltaTime;
        corps.MovePosition(corps.position + pas);
    }
}''',
      walkthrough:
          r'''Awake prépare les références avant les premières mises à jour ; GetComponent<T>() cherche un composant T sur le même GameObject et renvoie null s'il manque. Les champs corps et lecture gardent ces références. Le ! inverse un booléen. FixedUpdate reprend la dernière commande connue et convertit son axe vertical en profondeur Z ; Y reste constant. ClampMagnitude conserve une longueur au plus égale à un, même si les bindings évoluent. Time.fixedDeltaTime mesure le pas de simulation : vérifie Edit > Project Settings > Time > Fixed Timestep, ici 0.02 seconde, soit cinquante pas par seconde. Time.deltaTime étudié pour un mouvement sans physique concernait les images. Ne multiplie pas une seconde fois le déplacement par une durée. Sans commande, le pas est nul ; vitesse = 0 empêche aussi le mouvement, même avec une touche. imagesVisees et la désactivation de VSync servent à comparer trente et cent vingt images visées : la machine peut ne pas les atteindre et l'éditeur peut les limiter. Relève la fréquence réellement observée dans Game/Stats ou dans une construction. L'interpolation lisse le rendu sans augmenter le nombre de pas. Un mouvement qui tremble peut signaler deux scripts concurrents ou un mauvais réglage cinématique. Pour un choc solide avec poussée, il faudra concevoir et tester un moteur dynamique séparé.''',
      task:
          'Avec un départ identique et vitesse = 2, mesure le trajet pour environ deux secondes de commande à 30 puis 120 images visées : vise environ quatre unités et note la durée ainsi que la fréquence observées. Compare ensuite aucune touche et vitesse = 0. Teste une diagonale et une perte de focus ; garde Fixed Timestep à 0.02 et explique ce que chaque essai vérifie réellement.',
      question:
          'Pourquoi ce script calcule-t-il le pas avec Time.fixedDeltaTime dans FixedUpdate ?',
      answers: [
        'Parce que MovePosition reçoit ici la distance correspondant au pas de simulation.',
        'Parce que FixedUpdate est nécessairement appelé une fois par image.',
        'Pour ajouter aussi un Translate au même Rigidbody.',
      ],
      correct: 0,
      feedback:
          'La vitesse est exprimée par seconde et fixedDeltaTime donne la durée du pas physique. Le nombre de pas et le nombre d’images peuvent différer ; le corps conserve un seul pilote de mouvement.',
      documentTopics: [
        'https://docs.unity.com/en-us/engine/6000.3/script-reference/unityengine/monobehaviour/fixedupdate',
        'https://docs.unity.com/en-us/engine/6000.3/script-reference/unityengine/rigidbody/moveposition',
        'https://docs.unity.com/en-us/engine/6000.3/script-reference/unityengine/rigidbody/interpolation',
      ],
    ),
    FoundationTopic(
      id: 'regle-score',
      title: 'U3 · Tester une règle de score avant de la relier au trésor',
      language: 'C#',
      explanation:
          r'''Avec Unity 6.3 LTS (6000.3, correctif relevé) et Input System 1.17.0, retrouve Test Framework dans Package Manager et ouvre Test Runner. Dans cette édition, il appartient aux paquets du cœur : sa version suit l'éditeur. Relève la version effectivement fournie dans ton installation et les informations de Packages/manifest.json et packages-lock.json lorsqu'elles y figurent ; ne force pas une installation indépendante de 1.6.0. Les références de cette étape visent les paquets du cœur et les assemblies de tests de Unity 6000.3 ; elles ne constituent pas un relevé des paquets installés sur ton poste. Une classe C# simple peut représenter le score sans hériter de MonoBehaviour et sans dépendre de UnityEngine. Son constructeur, appelé par new, prépare un nouvel objet. Une propriété possède un accès en lecture get ; private set réserve son changement à la classe. Le contrat choisi est un retour booléen : zéro est accepté, une quantité négative ou un dépassement de int.MaxValue est refusé sans modifier le total, sans lever d'exception. Testons ce contrat avant de raccorder le contact déjà connu. Les tests .NET d'un autre outil ne remplaceraient pas la compilation par Unity.''',
      example: r'''// Assets/Collecte/Regles/RegleScore.cs
public class RegleScore
{
    public int Total { get; private set; }

    public RegleScore()
    {
        Total = 0;
    }

    public bool EssayerAjouter(int quantite)
    {
        if (quantite < 0 || quantite > int.MaxValue - Total)
            return false;
        Total += quantite;
        return true;
    }
}

// Assets/Collecte/Tests/EditMode/RegleScoreTests.cs
using NUnit.Framework;

public class RegleScoreTests
{
    [Test]
    public void CommenceAZero()
    {
        Assert.That(new RegleScore().Total, Is.EqualTo(0));
    }

    [Test]
    public void AccepteUnAjout()
    {
        RegleScore score = new RegleScore();
        Assert.That(score.EssayerAjouter(2), Is.True);
        Assert.That(score.Total, Is.EqualTo(2));
    }

    [Test]
    public void RefuseUnNegatifSansChangerLeTotal()
    {
        RegleScore score = new RegleScore();
        score.EssayerAjouter(2);
        Assert.That(score.EssayerAjouter(-1), Is.False);
        Assert.That(score.Total, Is.EqualTo(2));
    }

    [Test]
    public void AccepteZeroEtRefuseLeDepassement()
    {
        RegleScore score = new RegleScore();
        Assert.That(score.EssayerAjouter(0), Is.True);
        Assert.That(score.EssayerAjouter(int.MaxValue), Is.True);
        Assert.That(score.EssayerAjouter(1), Is.False);
        Assert.That(score.Total, Is.EqualTo(int.MaxValue));
    }
}

// Assets/Collecte/Composants/PartieCollecte.cs
using UnityEngine;

public class PartieCollecte : MonoBehaviour
{
    public RegleScore Score { get; private set; }

    void Awake()
    {
        Score = new RegleScore();
    }
}

// Assets/Collecte/Composants/RamasserTresor.cs
using UnityEngine;

public class RamasserTresor : MonoBehaviour
{
    public PartieCollecte partie;
    public Rigidbody joueur;
    public bool Disponible { get; private set; } = true;

    void OnTriggerEnter(Collider autre)
    {
        if (!Disponible || partie == null || joueur == null
            || autre.attachedRigidbody != joueur) return;
        if (partie.Score.EssayerAjouter(1))
        {
            Disponible = false;
            Debug.Log("Score : " + partie.Score.Total, this);
            gameObject.SetActive(false);
        }
    }
}''',
      walkthrough:
          r'''Les quatre blocs sont quatre fichiers séparés ; chaque using doit rester en tête du fichier qui en a besoin. Crée dans Assets/Collecte/Regles une Assembly Definition nommée Collecte.Regles avec Create > Scripting > Assembly Definition, en gardant Auto Referenced activé. Une assembly regroupe des fichiers compilés et définit leurs dépendances. Dans Window > General > Test Runner, onglet EditMode, crée un dossier d'assembly de tests sous Assets/Collecte/Tests/EditMode. Dans Inspector, donne-lui le nom Collecte.Tests.EditMode, conserve son statut de Test Assembly, limite sa plateforme à Editor et ajoute Collecte.Regles aux Assembly Definition References. Place RegleScoreTests.cs dedans. [Test] marque une méthode à découvrir ; Assert.That compare une valeur avec l'attente Is.EqualTo, Is.True ou Is.False. Exécute ces quatre tests dans Edit Mode avant de créer les composants. Si NUnit est introuvable ou les tests absents, vérifie le paquet, l'assembly de tests, sa plateforme et ses références. Crée ensuite dans Assets/Collecte/Composants une Assembly Definition Collecte.Runtime qui référence Collecte.Regles et reste Auto Referenced. Les scripts PartieCollecte et RamasserTresor vont dans ce dossier, pas dans celui des tests. Dans la scène, ajoute PartieCollecte à un objet vide Partie et RamasserTresor à un cube Trésor avec Box Collider coché Is Trigger, placé devant Pilote. Relie Partie et le Rigidbody de Pilote dans les deux champs. OnTriggerEnter reçoit un Collider, contrairement au Collision de l'ancien contact solide. attachedRigidbody identifie le corps du joueur ; SetActive(false) rend le trésor inactif après le seul ajout. Le test pur vérifie le calcul ; il ne prouve pas que ce raccordement de scène fonctionne.''',
      task:
          'Relève la sortie des quatre tests Edit Mode avec les versions éditeur/paquets. Puis essaie la scène : départ à zéro, collecte donnant un, passage au même endroit sans second ajout. Vide la référence partie hors Play, constate que le trésor ne récompense plus, puis rétablis-la. Note les différences entre refus d’une quantité et erreur de configuration.',
      question:
          'Après un total de deux, que garantit EssayerAjouter(-1) selon le contrat choisi ?',
      answers: [
        'Une exception est obligatoirement lancée.',
        'Le total devient automatiquement un.',
        'Le résultat est false et le total reste deux.',
      ],
      correct: 2,
      feedback:
          'Le contrat refuse la quantité avant l’affectation et renvoie false. Le test contrôle à la fois ce refus et la conservation du total ; la scène reste à vérifier séparément.',
      documentTopics: [
        'unity-official-original-ncnd-e6782a03930195f63a4a',
        'https://docs.unity.com/en-us/engine/6000.3/manual/packages-list/packages-all/pack-core/com-unity-test-framework',
        'https://docs.unity.com/en-us/engine/6000.3/manual/programming-environment/test-framework-introduction/getting-started/workflow-create-test-assembly',
      ],
    ),
    FoundationTopic(
      id: 'tests-regles-scene',
      title: 'U4 · Distinguer une assertion et une interaction de scène',
      language: 'C#',
      explanation:
          r'''Conserve Unity 6.3 LTS (6000.3, numéro complet relevé), Input System 1.17.0 et le Test Framework du cœur dont tu as relevé la version. Dans le test AccepteUnAjout de U3, remplace temporairement l'attente deux par quatre-vingt-dix-neuf : l'assertion doit échouer en indiquant attendu et obtenu. Restaure deux et relance tous les tests Edit Mode. Cette expérience montre qu'une attente contrôle un résultat. Un essai Play Mode peut, lui, laisser Unity exécuter Awake, les pas physiques et OnTriggerEnter sur de vrais composants. Le test ci-dessous crée ses propres objets et traverse un trigger ; il n'appelle pas directement la méthode de contact. Il reste complémentaire du test pur de refus d'un nombre négatif et d'un essai humain de clavier, caméra et rendu.''',
      example: r'''// Assets/Collecte/Tests/PlayMode/CollecteSceneTests.cs
using System.Collections;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.TestTools;

public class CollecteSceneTests
{
    GameObject racine;

    [UnityTest]
    public IEnumerator UnPassageDonneUnSeulPoint()
    {
        racine = new GameObject("EssaiCollecte");
        PartieCollecte partie = racine.AddComponent<PartieCollecte>();

        GameObject pilote = GameObject.CreatePrimitive(PrimitiveType.Cube);
        pilote.transform.SetParent(racine.transform);
        pilote.transform.position = new Vector3(0f, 1f, -2f);
        Rigidbody corps = pilote.AddComponent<Rigidbody>();
        corps.isKinematic = true;
        corps.useGravity = false;

        GameObject tresor = GameObject.CreatePrimitive(PrimitiveType.Cube);
        tresor.transform.SetParent(racine.transform);
        tresor.transform.position = new Vector3(0f, 1f, 0f);
        tresor.GetComponent<Collider>().isTrigger = true;
        RamasserTresor collecte = tresor.AddComponent<RamasserTresor>();
        collecte.partie = partie;
        collecte.joueur = corps;

        Assert.That(partie.Score.Total, Is.EqualTo(0));
        yield return new WaitForFixedUpdate();
        corps.MovePosition(new Vector3(0f, 1f, 0f));
        yield return new WaitForFixedUpdate();
        yield return new WaitForFixedUpdate();
        Assert.That(partie.Score.Total, Is.EqualTo(1));
        Assert.That(collecte.Disponible, Is.False);
        Assert.That(tresor.activeSelf, Is.False);
        yield return new WaitForFixedUpdate();
        Assert.That(partie.Score.Total, Is.EqualTo(1));
    }

    [UnityTearDown]
    public IEnumerator Nettoyer()
    {
        if (racine != null) Object.Destroy(racine);
        yield return null;
    }
}''',
      walkthrough:
          r'''Dans Test Runner, onglet PlayMode, crée une autre assembly de tests sous Assets/Collecte/Tests/PlayMode, nommée Collecte.Tests.PlayMode. Garde les références de test générées et ajoute Collecte.Runtime ainsi que Collecte.Regles. Cette assembly Play Mode ne doit pas être limitée à Editor comme celle d'Edit Mode. Avant l'essai, ouvre et enregistre une scène vide EssaiVide ; garde Time Scale à un, Fixed Timestep à 0.02 et la simulation Physics automatique en mode Fixed Update. Aucun ancien robot ne doit y interférer. [UnityTest] autorise une méthode IEnumerator dont yield return suspend l'exécution jusqu'au moment demandé. WaitForFixedUpdate laisse avancer les pas de simulation ; les deux attentes après MovePosition laissent le contact être traité avant l'assertion. Ce délai n'est pas une mesure de performance. Awake initialise PartieCollecte lors de AddComponent. [UnityTearDown] nettoie les objets même après une assertion en échec ; Destroy devient effectif avant la reprise après yield return null. Si le total reste nul, vérifie le passage réel dans le volume, les références, les layers autorisés à interagir et les réglages physiques ; n'allonge pas les attentes au hasard. Reviens ensuite à la scène jouable et teste-la au clavier. Le manuel local 6.6 reste une lecture complémentaire ; relève les menus et les résultats du Test Framework du cœur dans l'installation 6.3 utilisée.''',
      task:
          'Conserve le résultat de l’échec volontaire puis celui des quatre tests Edit Mode corrigés. Lance le test Play Mode dans EssaiVide et exporte ses résultats avec les versions et les réglages. Dans la scène jouable, vérifie ensuite collecte, retour sur place et sortie/reprise de Play : une nouvelle PartieCollecte doit repartir de zéro. Aucun de ces essais n’est déclaré exécuté par cette fiche.',
      question:
          'Le test Play Mode passe, mais une flèche ne fonctionne pas dans le jeu. Que manque-t-il encore à vérifier ?',
      answers: [
        'Rien : ce test utilise nécessairement le vrai clavier.',
        'Les bindings, le focus et le raccordement du lecteur dans la scène jouable.',
        'Le nom de l’assertion Is.EqualTo uniquement.',
      ],
      correct: 1,
      feedback:
          'Le test fait avancer un Rigidbody par programme et vérifie le trigger et le score. Il ne lit pas l’action Move de la scène livrée et ne vérifie ni clavier ni caméra ni affichage.',
      documentTopics: [
        'https://docs.unity.com/en-us/engine/6000.3/manual/programming-environment/test-framework-introduction/getting-started/edit-mode-vs-play-mode-tests',
        'https://docs.unity.com/en-us/engine/6000.3/manual/programming-environment/test-framework-introduction/running-tests/workflow-run-test',
      ],
    ),
    FoundationTopic(
      id: 'construction-jouable',
      title: 'U5 · Construire et essayer le jeu hors de l’éditeur',
      language: 'C#',
      explanation:
          r'''La cible de livraison de cet atelier est Windows x86_64 avec Unity 6.3 LTS (6000.3, correctif complet relevé), Input System 1.17.0 et le Test Framework du cœur conservés. Le Test Framework sert aux essais et n'est pas un affichage de score pour le joueur. Dans une copie enregistrée de la scène jouable, nommée CollecteLivraison, garde Pilote, son action Move, Partie, un trésor et la caméra qui les montre. Ajoute le script ci-dessous à un objet Interface et relie Partie dans Inspector. Cette petite interface immédiate affiche le résultat et propose une fermeture dans le programme construit. Une construction produit un programme pour une plateforme donnée ; le mode Play de l'éditeur ne prouve pas que ce programme démarre ni que sa bonne scène est incluse.''',
      example: r'''// Assets/Scripts/InterfaceLivraison.cs
using UnityEngine;

public class InterfaceLivraison : MonoBehaviour
{
    public PartieCollecte partie;

    void OnGUI()
    {
        string message = partie == null
            ? "Relie Partie dans Interface."
            : "Score : " + partie.Score.Total;
        GUI.Label(new Rect(12, 12, 360, 30), message);
        if (GUI.Button(new Rect(12, 50, 160, 44), "Quitter"))
            Application.Quit();
    }
}''',
      walkthrough:
          r'''OnGUI dessine ici une interface de prototype. Rect décrit sa zone en pixels ; GUI.Label montre du texte et GUI.Button renvoie vrai lorsque le bouton est activé. OnGUI peut être appelé plusieurs fois pour une image : garde les règles de score dans leurs composants, sans ajouter de points ici. Application.Quit ferme le programme construit et n'arrête pas Play dans l'éditeur. Dans Hub, vérifie les modules de plateforme de cette installation et ajoute le support demandé si Unity le signale manquant ; le support de la plateforme hôte peut être inclus. Dans File > Build Profiles, ajoute un profil Windows et active-le. Relève plateforme, architecture et backend de scripting ; utilise Mono s'il est proposé pour ce premier atelier, sinon documente le backend et ses outils requis avant de construire. Dans Scene List, ajoute CollecteLivraison avec Add Open Scenes et vérifie qu'elle est cochée en position zéro. Contrôle aussi si le profil utilise la liste globale ou une liste propre : la scène doit appartenir à la liste effectivement utilisée. Enregistre scène et profil. Construis avec Build vers un nouveau dossier Builds/Collecte-Windows-01, hors Assets. Lis les erreurs de Console jusqu'à obtenir une construction réussie ; un module absent ou une erreur C# reste un blocage à résoudre. Depuis l'Explorateur, lance ensuite le .exe de ce dossier, hors de Unity. Conserve avec lui le dossier _Data et les fichiers voisins, notamment UnityPlayer.dll : copier seulement le .exe est insuffisant. Vérifie la caméra, le score initial, les flèches avec le focus, la collecte unique et Quitter. Pour un écran noir, contrôle la scène incluse et la caméra avant de modifier le moteur. Pour les diagnostics d'un programme Windows, retrouve Player.log sous %USERPROFILE%\AppData\LocalLow\CompanyName\ProductName en reprenant les noms réels des Player Settings. Cette procédure est une production à essayer, pas un résultat de construction déjà obtenu.''',
      task:
          'Note versions, modules, profil, liste de scènes et dossier de sortie, puis conserve les résultats du lancement réel. Refais un départ, une collecte, un retour sur place, une perte de focus et une fermeture. Dans une copie du profil, mets une scène témoin en première position à la place de CollecteLivraison et construis dans un autre dossier : observe la mauvaise scène, rétablis la liste puis reconstruis. Conserve les erreurs et corrections sans écraser la première livraison.',
      question:
          'La scène fonctionne dans Play mais le programme construit ouvre une autre scène. Quel réglage contrôler ?',
      answers: [
        'Le profil actif, sa liste effective de scènes et la scène cochée à l’index zéro.',
        'Uniquement la valeur de Time.fixedDeltaTime.',
        'Le nom de la classe RegleScore, qui choisit la scène de départ.',
      ],
      correct: 0,
      feedback:
          'Le profil choisit les scènes livrées et leur ordre de démarrage. L’essai de la scène ouverte dans l’éditeur ne vérifie pas cette sélection ; il faut reconstruire puis relancer le bon programme.',
      documentTopics: [
        'https://docs.unity.com/en-us/engine/6000.3/manual/building-and-publishing/build-settings/create-build-profile',
        'https://docs.unity.com/en-us/engine/6000.3/manual/building-and-publishing/build-settings/build-profile-scene-list',
      ],
    ),
  ],
  'godot': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Godot',
      explanation:
          r'''Godot est un moteur pour construire des jeux avec un éditeur et des scripts. Un nœud représente une capacité, comme afficher une image, recevoir un bouton ou jouer un son. Une scène assemble des nœuds en arbre et peut ensuite être utilisée dans un jeu. Tu vas créer un petit personnage 2D qui se déplace et un bouton qui répond. Nous reprendrons l'éditeur, les coordonnées, les valeurs et les fonctions GDScript avant les interactions entre objets. Aucune expérience préalable n'est nécessaire. Commence par un élément visible, teste la scène puis ajoute un comportement. Cette progression permet de savoir ce qui vient du dessin, de la scène ou du programme.''',
      example: r'''Scène du personnage
  Sprite2D : affiche une image
  Script GDScript : décrit son comportement

Scène de bouton
  Button : affiche un contrôle et émet un signal''',
      walkthrough:
          r'''Ce schéma montre des rôles, pas un fichier à exécuter. Sprite2D est un type de nœud pour afficher une texture, c'est-à-dire une image utilisable par le moteur. Un script peut être attaché à ce nœud pour le faire bouger. Button est un autre type de nœud, prévu pour une action d'interface. Les scènes enregistrent ces assemblages. Nous créerons chaque élément dans l'éditeur avant de lui demander une interaction ou une communication plus complexe.''',
      task:
          'Imagine une petite icône d’explorateur et choisis le nom de sa première scène.',
      question: 'Comment une scène Godot organise-t-elle ses nœuds ?',
      answers: [
        'Uniquement dans une phrase sans structure.',
        'En arbre, avec des parents et des enfants.',
        'Dans une base de données obligatoire.',
      ],
      correct: 1,
      feedback:
          'Une scène est un arbre de nœuds. Chaque nœud apporte une fonction et peut contenir d’autres nœuds comme enfants.',
      documentTopics: [
        'Aperçu des concepts clés de Godot',
        'Nœuds et scènes',
        'Signaux',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Ouvrir Godot et enregistrer un premier résultat',
      explanation:
          r'''Télécharge Godot 4.5 standard depuis godotengine.org, puis lance l'éditeur extrait ; la version .NET n'est pas nécessaire pour GDScript. Dans le gestionnaire, choisis Créer un projet, nomme-le Explorateur et utilise un dossier vide. Le mode de rendu Compatibility convient à ce petit atelier 2D. Dans la scène vide, choisis Autre nœud, cherche Label et crée-le. Dans Inspector, sa propriété Text reçoit « Atelier prêt ». Enregistre avec Ctrl+S sous accueil.tscn et lance la scène courante avec F6. Tu dois voir le message. Le dock Scène affiche les nœuds ; FileSystem les fichiers et Inspector les propriétés de la sélection.''',
      example: r'''Projet : Explorateur
Fichier de scène : accueil.tscn
Nœud racine : Label
Propriété Text : Atelier prêt
F6 : exécuter cette scène''',
      walkthrough:
          r'''Ces repères correspondent à des actions dans l'éditeur, pas à des commandes de terminal. Le Label est la racine, donc le premier nœud de notre arbre. Le suffixe .tscn désigne une scène enregistrée. F6 teste cette scène même si le projet ne possède pas encore de scène principale ; F5 lance le projet et demande ce choix au besoin. Arrête le jeu avant les modifications durables, puis enregistre. Le premier résultat vérifie l'atelier sans encore écrire un script.''',
      task:
          'Affiche le nom de ton explorateur dans le Label et retrouve accueil.tscn dans FileSystem.',
      question: 'Quelle fenêtre montre les propriétés du nœud sélectionné ?',
      answers: [
        'Inspector',
        'Le navigateur web uniquement.',
        'Le nom du dossier du projet.',
      ],
      correct: 0,
      feedback:
          'Inspector présente les propriétés du nœud sélectionné. Le dock Scène montre l’arbre et FileSystem les fichiers enregistrés.',
      documentTopics: [
        'Premier coup d’œil à l’interface de Godot',
        'Créer votre première scène',
        'Nœuds et scènes',
      ],
    ),
    FoundationTopic(
      id: 'image-coordonnees',
      title: 'Afficher un Sprite2D et comprendre sa position',
      explanation:
          r'''Crée une nouvelle scène et choisis Sprite2D comme nœud racine. Ce nœud affiche une image ; fais glisser icon.svg depuis FileSystem dans son champ Texture dans Inspector. Enregistre sous personnage.tscn. Dans les propriétés Transform, place Position à X=200 et Y=150. En 2D, X augmente vers la droite et Y vers le bas ; le coin supérieur gauche de la vue de jeu correspond au départ du repère habituel. Une position comporte deux nombres et sera représentée en code par Vector2. Lance F6 pour voir l'icône. Tu disposes maintenant d'un objet visible et d'un repère concret avant d'ajouter le moindre mouvement programmé.''',
      example: r'''Sprite2D
  Texture : icon.svg
  Transform / Position : X = 200, Y = 150
  Transform / Rotation : 0 degré
  Transform / Scale : X = 1, Y = 1''',
      walkthrough:
          r'''L'image et la position sont deux propriétés différentes. Texture choisit ce qu'on voit, Position où le centre du Sprite2D se situe par rapport à son parent. Scale à un conserve la taille de l'image. Dans cette scène avec une racine Sprite2D, ses coordonnées correspondent au repère de départ de notre essai. Déplacer Y de 150 à 200 doit faire descendre l'icône. Une scène principale pourra ensuite placer cette scène comme enfant et lui donner un autre repère local.''',
      task:
          'Déplace l’icône de cinquante unités vers la droite puis vers le bas, en prédisant le champ à modifier.',
      question: 'Dans ce repère 2D, que fait une augmentation de Y ?',
      answers: [
        'Elle déplace l’icône vers la gauche.',
        'Elle agrandit sa texture.',
        'Elle déplace l’icône vers le bas.',
      ],
      correct: 2,
      feedback:
          'En 2D dans Godot, X augmente vers la droite et Y vers le bas. La taille dépend de Scale, pas de Position.',
      documentTopics: [
        'Création de votre premier script',
        'Configuration du projet',
        'Nœuds et scènes',
      ],
    ),
    FoundationTopic(
      id: 'script',
      title: 'Attacher un script et lire les premières instructions',
      language: 'GDScript',
      explanation:
          r'''Un script est un fichier texte contenant des instructions. Sélectionne le Sprite2D de personnage.tscn, clique sur Attacher un script et crée personnage.gd en GDScript. Remplace son contenu par l'exemple puis lance F6. Le suffixe .gd désigne ce langage, conçu pour Godot. extends Sprite2D donne au script les capacités du nœud qu'il prolonge. Godot appelle la fonction spéciale _ready lorsque le nœud entre en activité dans la scène. Le message apparaît dans le panneau Sortie de l'éditeur. Nous commençons par ce diagnostic pour vérifier l'attachement du script avant de modifier une propriété visible. Un fichier présent sur le disque ne pilote rien tant qu'il n'est pas utilisé.''',
      example: r'''extends Sprite2D

func _ready():
    print("Le personnage est prêt !")''',
      walkthrough:
          r'''func déclare une fonction et les parenthèses vides indiquent qu'elle n'attend aucun paramètre ici. Les deux-points annoncent son bloc ; la ligne indentée lui appartient. print affiche la chaîne entre guillemets dans Sortie. L'indentation est significative en GDScript : garde le même nombre d'espaces dans le bloc ou utilise l'indentation de l'éditeur. extends doit correspondre à un type compatible avec le nœud. _ready possède un nom spécial que Godot reconnaît pour l'appeler automatiquement.''',
      task:
          'Personnalise le message et vérifie son apparition une fois au démarrage de la scène.',
      question: 'Qu’est-ce qui rend ce script actif pour notre personnage ?',
      answers: [
        'Son attachement au Sprite2D utilisé dans la scène exécutée.',
        'Son nom écrit dans un fichier HTML.',
        'Le fait de fermer Inspector.',
      ],
      correct: 0,
      feedback:
          'Le moteur exécute les scripts des nœuds actifs. Le fichier doit être attaché au bon nœud dans la scène que tu lances.',
      documentTopics: [
        'Création de votre premier script',
        'Exemple de GDScript',
        'Fonctions',
      ],
    ),
    FoundationTopic(
      id: 'valeurs-fonctions',
      title: 'Stocker une vitesse et calculer une distance',
      language: 'GDScript',
      explanation:
          r'''Une variable donne un nom à une valeur pour la réutiliser. var crée ce nom ; int représente un entier, float un nombre à virgule, String du texte et bool un vrai ou faux. Une fonction peut recevoir des paramètres et renvoyer un résultat avec return. Pour préparer un déplacement, calculons une distance à partir d'une vitesse et d'une durée. Remplace personnage.gd par cet exemple : le Sprite2D reste immobile, mais la Sortie montre le calcul. Nous séparons ainsi le sens des nombres de l'animation. Le type indiqué après : précise la valeur attendue et -> annonce le type renvoyé par une fonction.''',
      example: r'''extends Sprite2D

var vitesse: float = 120.0

func distance(duree: float) -> float:
    return vitesse * duree

func _ready():
    print(distance(2.0))''',
      walkthrough:
          r'''vitesse est une propriété du script et vaut cent vingt unités par seconde. distance reçoit une durée en secondes ; * effectue la multiplication et return rend le résultat. L'appel distance(2.0) calcule donc 240.0. Les parenthèses déclenchent l'appel, tandis que les lignes indentées forment son corps. _ready appelle notre fonction personnalisée lors du démarrage. Le point dans 120.0 est le séparateur décimal du code, même si l'explication française emploie habituellement une virgule.''',
      task:
          'Calcule la distance parcourue en trois secondes à une vitesse de quatre-vingts unités par seconde.',
      question: 'Quel résultat renvoie distance(2.0) avec vitesse à 120.0 ?',
      answers: ['60.0', '240.0', 'Le texte distance'],
      correct: 1,
      feedback:
          'La fonction multiplie vitesse par duree : 120 × 2 donne 240 unités. Elle renvoie cette valeur sans encore déplacer le nœud.',
      documentTopics: [
        'godot-manual-dda6a9dc40611deeda22',
        'godot-manual-0fbeba6da0ef579167d1',
      ],
    ),
    FoundationTopic(
      id: 'mouvement',
      title: 'Déplacer l’icône avec le temps entre les images',
      language: 'GDScript',
      explanation:
          r'''Godot met le jeu à jour plusieurs fois par seconde. _process reçoit delta, la durée en secondes depuis l'image précédente. Pour une vitesse régulière, multiplie la vitesse par cette durée au lieu d'ajouter une distance fixe à chaque image. La propriété position du Sprite2D contient un Vector2, donc deux composantes x et y. Nous allons augmenter x pour avancer vers la droite. Remplace le script par l'exemple et lance la scène. Tu verras enfin le calcul de distance devenir un mouvement visible. Cette méthode convient à notre icône sans simulation physique ; un personnage avec collisions utilisera plus tard un nœud et un déplacement adaptés.''',
      example: r'''extends Sprite2D

var vitesse: float = 120.0

func _process(delta: float):
    position.x += vitesse * delta''',
      walkthrough:
          r'''_process est une fonction spéciale appelée par le moteur à chaque image. delta fournit le temps écoulé, qui varie selon la machine et la charge. position.x accède à la composante horizontale de la position. += ajoute la distance calculée à sa valeur actuelle. À cent vingt unités par seconde, l'icône parcourt environ deux cent quarante unités en deux secondes. Le script réutilise la position initiale réglée dans Inspector ; il ne la remplace pas par zéro au lancement.''',
      task:
          'Compare les vitesses soixante et cent vingt, puis essaie position.y pour observer un déplacement vertical.',
      question: 'Pourquoi la distance ajoutée utilise-t-elle delta ?',
      answers: [
        'Pour choisir le nom du nœud.',
        'Pour agrandir automatiquement la texture.',
        'Pour que le déplacement dépende du temps écoulé.',
      ],
      correct: 2,
      feedback:
          'delta transforme la vitesse par seconde en distance pour l’image courante. Le mouvement reste ainsi comparable lorsque le nombre d’images change.',
      documentTopics: [
        'Création de votre premier script',
        'Se Déplacer en appuyant sur up',
        'Fonctions',
      ],
    ),
    FoundationTopic(
      id: 'entrees',
      title: 'Donner le contrôle aux flèches du clavier',
      language: 'GDScript',
      explanation:
          r'''Un déplacement contrôlé dépend d'une entrée du joueur. Godot associe les touches à des actions nommées ; les actions ui_left et ui_right sont disponibles par défaut pour les flèches. Input permet de lire leur état. Un test if exécute un bloc si sa condition est vraie et elif teste une autre possibilité lorsque la première est fausse. Nous allons choisir une direction : moins un vers la gauche, un vers la droite et zéro sans touche. Le calcul conserve le facteur delta déjà étudié. Remplace le script et clique dans la fenêtre du jeu pour lui donner le focus avant de tester les flèches.''',
      example: r'''extends Sprite2D

var vitesse: float = 120.0

func _process(delta: float):
    var direction: float = 0.0
    if Input.is_action_pressed("ui_left"):
        direction = -1.0
    elif Input.is_action_pressed("ui_right"):
        direction = 1.0
    position.x += direction * vitesse * delta''',
      walkthrough:
          r'''direction est locale à _process et revient à zéro au début de chaque image. Input.is_action_pressed renvoie un booléen pour une action. if et elif sont suivis de deux-points et leurs instructions sont indentées. Le facteur direction rend le déplacement négatif, positif ou nul. La dernière ligne reste dans _process, au même niveau que if, pour s'exécuter dans tous les cas. Si les deux flèches sont enfoncées, cette version donne la priorité à la gauche puisque son test vient en premier.''',
      task:
          'Change la priorité des flèches en inversant les tests et explique le résultat si les deux sont pressées.',
      question:
          'Quelle direction est utilisée lorsqu’aucune flèche n’est enfoncée ?',
      answers: [
        '0.0, donc aucun déplacement horizontal.',
        'Toujours -1.0.',
        'Le nom du fichier personnage.gd.',
      ],
      correct: 0,
      feedback:
          'direction est réinitialisée à zéro à chaque image. Sans condition vraie, elle reste nulle et le produit de déplacement vaut zéro.',
      documentTopics: [
        'Écoute des entrées du joueur',
        'Input',
        'Instructions et flux de contrôle',
      ],
    ),
    FoundationTopic(
      id: 'signal-bouton',
      title: 'Recevoir le signal d’un bouton',
      language: 'GDScript',
      explanation:
          r'''Un signal prévient qu'un événement vient de se produire. Button émet pressed lorsqu'on l'active et une fonction connectée peut réagir. Crée une nouvelle scène avec Button comme racine, donne-lui le texte « Trouver un indice » et attache un script compteur.gd qui hérite de Button. Enregistre la scène sous compteur.tscn puis remplace le contenu de compteur.gd par l'exemple complet. Nous connectons le signal dans _ready et conservons un compteur. Le bouton actualise son propre texte à chaque activation. Tu connais déjà les valeurs et les fonctions ; le signal choisit maintenant le moment de l'appel. Lance cette scène avec F6 pour tester le bouton.''',
      example: r'''extends Button

var indices: int = 0

func _ready():
    pressed.connect(ajouter)

func ajouter():
    indices += 1
    text = "Indices : " + str(indices)''',
      walkthrough:
          r'''extends Button donne au script les propriétés text et pressed du bouton. pressed.connect reçoit ajouter sans parenthèses : la fonction sera appelée lorsque le signal arrivera. indices est un entier mémorisé par le nœud. += augmente sa valeur et str transforme ce nombre en chaîne pour l'assembler avec +. La propriété text modifie l'étiquette visible. Lance cette nouvelle scène avec F6 ; les flèches de l'autre scène n'ont pas de rôle ici, car les deux essais sont indépendants.''',
      task:
          'Collecte cinq indices et remplace l’étiquette par une formule qui annonce tes trouvailles.',
      question: 'Pourquoi transmettre ajouter sans parenthèses à connect ?',
      answers: [
        'Pour transformer la fonction en nombre.',
        'Pour laisser le signal déclencher l’appel plus tard.',
        'Pour supprimer le bouton de la scène.',
      ],
      correct: 1,
      feedback:
          'connect attend une fonction à appeler au moment du signal. ajouter() l’exécuterait immédiatement au lieu de transmettre ce comportement.',
      documentTopics: [
        'Utiliser les signaux',
        'Connecter un signal par du code',
        'Signaux',
      ],
    ),
    FoundationTopic(
      id: 'projet-reprise',
      title: 'Assembler les scènes et remettre le personnage au départ',
      language: 'GDScript',
      explanation:
          r'''Les scènes de personnage et de bouton étaient indépendantes ; relions maintenant deux nœuds dans une scène de jeu. Crée une nouvelle scène dont la racine est Node2D, nomme-la Monde et enregistre-la sous monde.tscn. Fais glisser personnage.tscn depuis FileSystem sur Monde pour en créer une instance enfant, puis nomme cette instance Personnage. Garde son script de flèches déjà étudié et sa texture. Ajoute aussi un Button enfant direct de Monde nommé Recommencer, avec le texte Retour au départ et une position (20, 20). Attache le nouveau fichier monde.gd à Monde avec l'exemple. Le parent garde la position de départ et réagit au signal du bouton pour restaurer cette valeur.''',
      example: r'''extends Node2D

@onready var personnage: Sprite2D = $Personnage
@onready var bouton: Button = $Recommencer
var depart: Vector2

func _ready():
    depart = personnage.position
    bouton.pressed.connect(recommencer)

func recommencer():
    personnage.position = depart''',
      walkthrough:
          r'''@onready attend que les enfants soient disponibles avant de les chercher. $Personnage est le raccourci de get_node("Personnage") : c'est le nom dans l'arbre qui compte, avec sa majuscule, pas le nom du fichier de scène ni seulement son type. Les deux annotations de type indiquent les nœuds attendus. depart reçoit un Vector2, une valeur copiée depuis la position initiale. connect reçoit la fonction sans parenthèses pour la déclencher sur pressed. Lance monde.tscn avec F6, déplace le personnage puis relâche les flèches et active Retour au départ : il doit revenir à sa position initiale et rester contrôlable. Le bouton est nouveau et ne porte pas compteur.gd de l'autre scène. F5 peut maintenant choisir monde.tscn comme scène principale du projet ; enregistre ce choix. Si un nom d'enfant change, son chemin dans le script doit suivre.''',
      task:
          'Reviens au départ depuis deux positions, teste le bouton au clavier et relance avec F5. Renomme temporairement Personnage sans modifier le script pour reconnaître l’erreur de chemin, puis corrige le nom ou le chemin et vérifie la reprise.',
      question:
          'Tu renommes le nœud Personnage en Guide, tout en gardant personnage.tscn. Quelle référence doit changer ?',
      answers: [
        'Le type Node2D de la racine, obligatoirement.',
        'Le texte du bouton seulement.',
        r'Le chemin $Personnage doit devenir $Guide, car il recherche le nom du nœud enfant.',
      ],
      correct: 2,
      feedback:
          'Le fichier de scène fournit le modèle de l’instance ; get_node recherche une place nommée dans l’arbre de la scène active. Renommer cette place modifie le chemin attendu.',
      documentTopics: [
        'godot-manual-37d053b43a2ac1b83792',
        'https://docs.godotengine.org/fr/4.5/tutorials/scripting/nodes_and_scene_instances.html',
      ],
    ),
  ],
  'gdscript': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à GDScript',
      language: 'GDScript',
      explanation:
          r'''GDScript est un langage conçu pour programmer des comportements dans Godot. Il peut modifier la position d'un personnage, choisir un message ou réagir à un bouton. Un programme est une suite d'instructions ; un script est le fichier texte qui les contient. Tu vas apprendre ce langage en créant un petit compteur de trésors dans une scène. Ce cours reprend Godot, les nœuds et les coordonnées nécessaires avant les valeurs, les fonctions et les boucles. Tu peux commencer sans Python ni autre langage : GDScript possède ses propres règles. Lis les exemples, exécute-les dans la scène indiquée et observe un résultat concret avant d'ajouter une instruction nouvelle.''',
      example: r'''extends Node

func _ready():
    print("Le coffre est ouvert !")''',
      walkthrough:
          r'''Node est un type de nœud Godot, c'est-à-dire un élément d'une scène. extends le choisit comme base du script. func annonce une fonction ; _ready est un nom que le moteur appelle au démarrage du nœud. Les deux-points ouvrent son bloc et la ligne indentée lui appartient. print affiche le texte entre guillemets dans le panneau Sortie. L'étape suivante montrera comment créer la scène et attacher ce fichier pour que ce premier message apparaisse réellement.''',
      task:
          'Choisis le nom de ton coffre et invente le message qu’il annoncera à son ouverture.',
      question: 'Qu’est-ce qu’un script dans cet atelier ?',
      answers: [
        'Une image obligatoire du personnage.',
        'Une page de navigateur à acheter.',
        'Un fichier texte contenant les instructions GDScript.',
      ],
      correct: 2,
      feedback:
          'Le script contient les instructions. Godot les utilise lorsqu’il exécute le nœud auquel ce fichier est attaché.',
      documentTopics: [
        'Référence GDScript',
        'Exemple de GDScript',
        'Création de votre premier script',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Créer la scène qui exécutera le script',
      explanation:
          r'''Télécharge Godot 4.5 standard depuis godotengine.org et lance l'éditeur. Crée un projet nommé Coffre dans un dossier vide, avec le rendu Compatibility pour cet atelier simple. Dans une scène vide, choisis Autre nœud et crée un Node, que tu peux renommer Coffre. Enregistre la scène sous coffre.tscn. Sélectionne ce nœud, utilise Attacher un script et crée coffre.gd en GDScript. Remplace son contenu par l'exemple précédent puis lance la scène courante avec F6. Le message apparaît dans Sortie. Ce parcours utilise une scène locale et ne demande ni serveur ni compte. Enregistre chaque modification du script avant de relancer pour comparer les résultats.''',
      example: r'''Fichier de scène : coffre.tscn
Nœud racine : Coffre, de type Node
Script attaché : coffre.gd
F6 : lancer la scène courante
Sortie : lire les messages print''',
      walkthrough:
          r'''Le fichier .tscn enregistre la scène et le fichier .gd ses instructions ; ils jouent des rôles différents. Le dock Scène montre les nœuds tandis que FileSystem montre les fichiers. Inspector présente les propriétés de la sélection, dont son script attaché. F6 exécute la scène ouverte ; F5 lance le projet avec sa scène principale, un choix que nous n'avons pas besoin de faire pour ce premier essai. Le message n'apparaît que si le nœud utilisé porte bien le script.''',
      task:
          'Affiche deux messages dans _ready et retrouve chacun dans le panneau Sortie après F6.',
      question: 'Quel fichier conserve les instructions GDScript ?',
      answers: [
        'coffre.gd',
        'coffre.tscn uniquement',
        'Le dossier de téléchargement de Godot seulement',
      ],
      correct: 0,
      feedback:
          '.gd contient le script ; .tscn contient la scène et ses nœuds. La scène référence le fichier attaché pour exécuter son comportement.',
      documentTopics: [
        'Premier coup d’œil à l’interface de Godot',
        'Nœuds et scènes',
        'Création de votre premier script',
      ],
    ),
    FoundationTopic(
      id: 'noeud-coordonnees',
      title: 'Relier un nœud visible à ses coordonnées',
      language: 'GDScript',
      explanation:
          r'''Un nœud Node n'affiche rien par lui-même. Pour rendre notre premier résultat visible, crée une nouvelle scène avec Sprite2D comme racine, puis donne-lui icon.svg dans le champ Texture d'Inspector. Enregistre-la sous explorateur.tscn et attache un nouveau script explorateur.gd. Sprite2D est un nœud 2D dont position contient deux coordonnées. X augmente vers la droite et Y vers le bas dans ce repère. Une valeur Vector2 rassemble ces deux nombres. L'exemple place l'icône au début de la scène, puis affiche sa position dans Sortie. Nous savons maintenant à quel objet une instruction s'applique avant de programmer des déplacements ou des échanges entre scènes.''',
      example: r'''extends Sprite2D

func _ready():
    position = Vector2(200, 150)
    print(position)''',
      walkthrough:
          r'''Ce script appartient au Sprite2D, donc extends doit être compatible avec ce type. position est une propriété fournie par ce nœud. Vector2(200, 150) construit une paire avec x égal à deux cents et y égal à cent cinquante. = remplace la position initiale par cette valeur. Les parenthèses appellent le constructeur de Vector2 puis print affiche le résultat. En F6, l'icône doit être visible près du coin supérieur gauche, avec un décalage dans les deux directions.''',
      task:
          'Place l’icône cinquante unités plus bas en changeant une seule valeur et prédis le résultat.',
      question: 'Que représente Vector2(200, 150) pour la position ?',
      answers: [
        'Une vitesse obligatoire de 350 images par seconde.',
        'Une coordonnée horizontale et une coordonnée verticale.',
        'La taille du fichier icon.svg.',
      ],
      correct: 1,
      feedback:
          'Vector2 regroupe deux composantes. Utilisé comme position, il indique ici x=200 et y=150 dans le repère du parent.',
      documentTopics: [
        'Configuration du projet',
        'Nœuds',
        'Création de votre premier script',
      ],
    ),
    FoundationTopic(
      id: 'valeurs-types',
      title: 'Nommer les valeurs du coffre avec var',
      language: 'GDScript',
      explanation:
          r'''Une variable associe un nom à une valeur pour la lire et la modifier. var déclare ce nom ; = lui affecte une valeur. Les types courants sont String pour le texte, int pour un entier, float pour un nombre à virgule et bool pour true ou false. Une annotation après : indique le type attendu. Dans FileSystem, rouvre coffre.tscn puis remplace son script coffre.gd par l'exemple pour compter les pièces. F6 exécute la scène courante : ouvrir seulement le fichier du script ne choisit pas la scène du coffre. + additionne les nombres et assemble les chaînes ; str convertit un entier en chaîne pour le joindre au texte.''',
      example: r'''extends Node

var nom: String = "Coffre des lucioles"
var pieces: int = 3
var ouvert: bool = true

func _ready():
    pieces = pieces + 2
    print(nom + " : " + str(pieces) + " pièces")''',
      walkthrough:
          r'''Les variables déclarées hors des fonctions appartiennent au script du nœud. pieces commence à trois puis reçoit cinq dans _ready. ouvert contient un booléen que nous utiliserons plus tard pour choisir une action. str(pieces) transforme le nombre en texte et les + assemblent alors plusieurs chaînes compatibles. Les guillemets entourent les textes fixes. Le type int n'autorise pas une valeur comme "bonjour" pour pieces ; l'éditeur peut signaler cette erreur avant de lancer la scène.''',
      task:
          'Commence avec sept pièces et ajoute-en quatre ; annonce le total avec le nom de ton coffre.',
      question: 'À quoi sert str(pieces) dans l’affichage ?',
      answers: [
        'À vider le coffre.',
        'À convertir le texte en vitesse.',
        'À convertir le nombre en chaîne pour l’assembler au message.',
      ],
      correct: 2,
      feedback:
          'str produit une chaîne textuelle à partir de la valeur. Elle peut ensuite être assemblée aux autres chaînes avec +.',
      documentTopics: ['godot-manual-dda6a9dc40611deeda22'],
    ),
    FoundationTopic(
      id: 'fonctions',
      title: 'Recevoir un paramètre et renvoyer un calcul',
      language: 'GDScript',
      explanation:
          r'''Une fonction permet de nommer un travail pour le répéter avec des valeurs différentes. Ses paramètres reçoivent les informations fournies à l'appel et return rend le résultat à l'appelant. Définir une fonction ne lance pas ses instructions. Godot appelle automatiquement _ready, mais c'est à nous d'appeler nos fonctions personnalisées. Nous allons calculer le total de pièces après une récompense, sans modifier une propriété cachée. Le résultat dépend seulement des deux valeurs reçues. Cette forme rend le calcul facile à comprendre et à essayer. Observe l'ordre des paramètres : la première valeur de l'appel va au premier nom et la seconde au suivant.''',
      example: r'''extends Node

func recompense(total: int, bonus: int) -> int:
    return total + bonus

func _ready():
    var nouveau_total: int = recompense(3, 2)
    print(nouveau_total)''',
      walkthrough:
          r'''func déclare recompense avec deux paramètres int. La flèche -> int annonce un résultat entier. Le bloc indenté additionne les paramètres et return rend cinq dans notre appel. nouveau_total est une variable locale à _ready ; elle reçoit ce résultat puis print l'affiche. Les deux-points après la signature commencent le corps, tandis que ceux des paramètres introduisent leurs types. Garde ces rôles distincts. Changer seulement les arguments de recompense permet de tester plusieurs trésors avec la même définition.''',
      task:
          'Calcule les récompenses de deux explorateurs avec deux appels à recompense et des valeurs différentes.',
      question: 'Que fournit return total + bonus ?',
      answers: [
        'Le résultat numérique de la fonction à l’appelant.',
        'Le nom de la scène principale.',
        'Un bouton d’interface automatiquement.',
      ],
      correct: 0,
      feedback:
          'return transmet la valeur calculée puis termine cet appel. print sert séparément à afficher le résultat dans Sortie.',
      documentTopics: ['godot-manual-0fbeba6da0ef579167d1'],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Ouvrir un passage avec une condition',
      language: 'GDScript',
      explanation:
          r'''Une condition choisit un bloc selon le résultat d'un test. Le résultat est un booléen, vrai ou faux. if exécute son bloc quand le test est vrai, elif essaie une autre possibilité et else traite ce qui reste. Nous allons annoncer si le coffre contient assez de pièces pour ouvrir un passage. >= signifie « supérieur ou égal » et == teste l'égalité ; = reste l'affectation. Les blocs sont définis par l'indentation après les deux-points. Teste plusieurs valeurs pour explorer les chemins du programme. Ce petit choix prépare les règles d'un jeu sans introduire de menus ou de système de scènes supplémentaire.''',
      example: r'''extends Node

var pieces: int = 3

func _ready():
    if pieces >= 3:
        print("Le passage est ouvert !")
    elif pieces == 0:
        print("Le coffre est vide.")
    else:
        print("Cherche encore quelques pièces.")''',
      walkthrough:
          r'''Le premier test est vrai pour trois pièces ou plus ; il affiche donc l'ouverture. Si ce test échoue, elif compare la valeur à zéro. Seul un bloc de cette chaîne est exécuté. Les trois mots if, elif et else restent au même niveau d'indentation, à l'intérieur de _ready. Leurs messages sont indentés d'un niveau supplémentaire. Avec une valeur de deux, les deux premiers tests échouent et else produit l'encouragement. Les guillemets entourent le texte, pas les nombres des comparaisons.''',
      task:
          'Teste les valeurs zéro, deux et trois puis prédis le message de chacune avant F6.',
      question: 'Quelle écriture teste que pieces vaut exactement zéro ?',
      answers: ['pieces = 0', 'pieces == 0', 'pieces + 0'],
      correct: 1,
      feedback:
          '== compare deux valeurs. = affecte une valeur à un nom et + réalise un calcul ; ces symboles n’ont pas le même rôle.',
      documentTopics: ['godot-manual-fc26dbb3c5cb59e43b0f'],
    ),
    FoundationTopic(
      id: 'tableaux-boucles',
      title: 'Parcourir un sac avec une boucle for',
      language: 'GDScript',
      explanation:
          r'''Un tableau conserve plusieurs valeurs dans un ordre. En GDScript, on l'écrit entre crochets avec des entrées séparées par des virgules. Une boucle for applique les mêmes instructions à chaque entrée, sans recopier le code pour chacune. Nous allons énumérer le sac de l'explorateur, puis lire un objet par sa position. Les indices commencent à zéro : le premier objet est à l'indice zéro et le deuxième à l'indice un. Un tableau vide ne contient aucune entrée à parcourir. Ces bases suffisent pour comprendre une collection d'objets avant d'aborder un inventaire graphique, des ressources ou une organisation globale du jeu.''',
      example: r'''extends Node

var sac: Array[String] = ["Carte", "Lampe", "Boussole"]

func _ready():
    for objet in sac:
        print("Dans le sac : " + objet)
    if not sac.is_empty():
        print("Premier objet : " + sac[0])''',
      walkthrough:
          r'''Array[String] indique un tableau de chaînes. for objet in sac donne successivement chaque chaîne au nom local objet : le premier print est répété trois fois. if revient au niveau de for pour choisir une action après la boucle. is_empty() vaut true si le tableau est vide et not inverse ce résultat. Le dernier print ne s'exécute donc que si une entrée existe ; sac[0] lit alors Carte. Avec [], for ne fait aucun tour et le if évite un accès à un indice absent.''',
      task:
          'Ajoute une gourde et compte les lignes de la boucle ; remplace ensuite le sac par [] et vérifie l’absence d’erreur d’indice.',
      question:
          'Combien de fois le print situé dans for s’exécute-t-il pour les trois objets de l’exemple ?',
      answers: [
        'Une seule fois.',
        'Zéro fois car il manque un compteur.',
        'Trois fois, une par objet.',
      ],
      correct: 2,
      feedback:
          'for parcourt chaque entrée du tableau. Le même bloc s’exécute donc trois fois ; le print situé après la boucle ne s’exécute qu’une fois.',
      documentTopics: [
        'godot-manual-6199d95f5ce63a81c924',
        'godot-manual-7641ddd61df938a94bf4',
        'godot-manual-543a0f21171d07b48d1e',
      ],
    ),
    FoundationTopic(
      id: 'mouvement-entree',
      title: 'Utiliser une fonction du moteur pour contrôler l’icône',
      language: 'GDScript',
      explanation:
          r'''Reviens à explorateur.tscn et sélectionne son Sprite2D. Hors exécution, règle Transform > Position à (200, 150) dans Inspector et enregistre : le réglage fait autrefois dans _ready disparaîtra lorsque tu remplaceras explorateur.gd par l'exemple. Godot appelle _process à chaque image avec delta, la durée depuis la précédente en secondes. Input.get_axis lit deux actions et fournit une direction négative, positive ou nulle. ui_left et ui_right existent par défaut pour les flèches. Multiplier cette direction par la vitesse et delta donne le déplacement horizontal. Lance F6 et clique dans la fenêtre de jeu pour qu'elle reçoive le clavier.''',
      example: r'''extends Sprite2D

var vitesse: float = 120.0

func _process(delta: float):
    var direction: float = Input.get_axis("ui_left", "ui_right")
    position.x += direction * vitesse * delta''',
      walkthrough:
          r'''Le script appartient de nouveau au Sprite2D, pas au Node du coffre. vitesse est un float exprimé en unités par seconde. get_axis est une fonction du moteur appelée avec deux noms d'actions. position.x lit la composante horizontale et += lui ajoute la distance calculée. Multiplier par delta adapte cette distance au temps écoulé, plutôt qu'au nombre d'images. Sans flèche, direction vaut zéro et le produit est nul. La texture et la position initiale restent celles réglées dans Inspector.''',
      task:
          'Fais traverser l’écran à ton explorateur et compare les vitesses soixante puis cent vingt.',
      question: 'Que vaut le déplacement lorsque direction est nul ?',
      answers: [
        'Zéro, puisque tout le produit vaut zéro.',
        'Toujours cent vingt.',
        'Il change automatiquement la texture.',
      ],
      correct: 0,
      feedback:
          'Une direction nulle produit une distance nulle. Le même calcul permet donc de bouger à gauche, à droite ou de rester immobile.',
      documentTopics: [
        'Écoute des entrées du joueur',
        'Création de votre premier script',
        'Variables',
      ],
    ),
    FoundationTopic(
      id: 'tests-indices',
      title: 'Contrôler un indice puis vérifier les frontières en débogage',
      language: 'GDScript',
      explanation:
          r'''Le sac sait se parcourir ; une demande par position doit aussi prévoir une entrée absente. Revenons à coffre.tscn, dont la racine est un Node, puis remplaçons coffre.gd par cet exemple. objet_a reçoit un tableau de chaînes et une position entière. Notre contrat accepte seulement les positions de zéro à size() - 1 ; une demande hors de cet intervalle renvoie ici une chaîne vide, sans lire de case. C'est un choix de cette fonction : GDScript permet aussi des indices négatifs pour compter depuis la fin, mais nous décidons explicitement de les refuser dans ce menu. Les appels dans _ready testent les deux valeurs normales et trois frontières.''',
      example: r'''extends Node

func objet_a(sac: Array[String], indice: int) -> String:
    if indice < 0 or indice >= sac.size():
        return ""
    return sac[indice]

func _ready():
    var sac: Array[String] = ["Carte", "Lampe"]
    var vide: Array[String] = []
    assert(objet_a(sac, 0) == "Carte", "Première entrée")
    assert(objet_a(sac, 1) == "Lampe", "Dernière entrée")
    assert(objet_a(sac, 2) == "", "Indice après la fin")
    assert(objet_a(sac, -1) == "", "Indice négatif refusé par notre règle")
    assert(objet_a(vide, 0) == "", "Sac vide")
    print("Fin du scénario ; assertions actives seulement en débogage.")''',
      walkthrough:
          r'''size donne le nombre d'entrées ; >= refuse donc aussi l'indice égal à cette taille. or signifie « ou » : un seul des deux tests vrais suffit à refuser. return termine la fonction avant les crochets. assert vérifie une condition dans la compilation de débogage de l'éditeur et son deuxième argument explique l'attente. Lance F6 : sans échec, Sortie atteint le message final. Remplace uniquement l'attente Carte du premier assert par Corde puis relance : le débogueur doit signaler Première entrée. Restaure Carte et retrouve la fin du scénario. Les assertions sont ignorées dans un export sans débogage, y compris leurs expressions : ne leur confie pas un ajout, une sauvegarde ou une autre action nécessaire. Le if de la fonction reste la vraie validation dans tous les modes.''',
      task:
          'Exécute les cinq cas dans l’éditeur, provoque puis corrige une attente fausse et ajoute une troisième entrée. Vérifie que l’indice deux devient alors valide et que trois devient la première position absente.',
      question:
          'La version finale du jeu désactive les assertions. Qu’est-ce qui empêche encore un indice hors bornes dans objet_a ?',
      answers: [
        'Le if et son return, qui restent dans la fonction exécutée.',
        'Le message final, qui change automatiquement la taille du sac.',
        'Le nom assert dans le fichier, même quand il est ignoré.',
      ],
      correct: 0,
      feedback:
          'La validation utile au programme repose sur le contrôle avant l’accès. Les assertions servent à constater ses résultats pendant les essais de débogage et ne doivent pas devenir la seule barrière aux entrées invalides.',
      documentTopics: [
        'https://docs.godotengine.org/fr/4.5/tutorials/scripting/gdscript/gdscript_basics.html#assert-keyword',
      ],
    ),
  ],
  'pygame': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Pygame',
      language: 'Python',
      explanation:
          r'''Pygame est une bibliothèque Python pour créer des jeux 2D. Une bibliothèque fournit des fonctions déjà écrites, ici pour ouvrir une fenêtre, dessiner, lire le clavier ou gérer le temps. Tu écris le programme qui décide quoi faire et dans quel ordre. Nous allons déplacer un petit explorateur puis détecter un trésor. Ce cours reprend les fichiers, les valeurs et les fonctions Python, ainsi que les coordonnées et la boucle de jeu. Aucune connaissance préalable n'est nécessaire. Fais fonctionner chaque résultat avant de changer un détail. Nous utiliserons d'abord des formes simples pour comprendre le mouvement sans dépendre d'images ni de fichiers audio supplémentaires.''',
      example: r'''print("Le laboratoire Pygame ouvre ses portes !")''',
      walkthrough:
          r'''print est une fonction Python qui affiche une valeur. Les parenthèses contiennent ici une chaîne textuelle, délimitée par des guillemets. Les guillemets ne font pas partie du message affiché. Ce premier programme ne crée pas encore de fenêtre : il permet de vérifier qu'une instruction est exécutée et que le texte apparaît dans le terminal. Pygame ajoutera ensuite des fonctions de fenêtre et de dessin. La prochaine étape indique où écrire ce fichier et comment le lancer.''',
      task:
          'Invente la phrase d’ouverture de ton jeu et choisis la forme de ton explorateur : cercle ou rectangle.',
      question: 'Quel rôle joue Pygame par rapport à Python ?',
      answers: [
        'Pygame fournit des outils de jeu à un programme Python.',
        'Pygame remplace toutes les instructions Python.',
        'Pygame est uniquement un format d’image.',
      ],
      correct: 0,
      feedback:
          'Python est le langage du programme et Pygame la bibliothèque qui lui apporte notamment fenêtre, dessin, entrées et temps.',
      documentTopics: [
        'Pygame Front Page',
        'Quick start',
        'Introduction to Pygame',
        'PDF Python : Introduction',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer Python et Pygame dans le même atelier',
      language: 'PowerShell',
      explanation:
          r'''Installe Python 3.12 depuis python.org et un éditeur comme VS Code. Crée un dossier jeu-pygame et ouvre-le dans l'éditeur. Enregistre le premier message dans jeu.py, puis ouvre Terminal > Nouveau terminal dans ce dossier. Un environnement virtuel conserve les bibliothèques de cet atelier ; les commandes Windows choisissent Python 3.12, créent .venv puis y installent Pygame. Sur macOS ou Linux, crée-le avec python3.12 -m venv .venv et utilise .venv/bin/python à la place du chemin Windows. Lance toujours le jeu avec ce même Python pour retrouver la bibliothèque. Le premier fichier affiche seulement un message ; la fenêtre locale viendra après les bases Python.''',
      example: r'''py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install pygame==2.6.1
.\.venv\Scripts\python.exe jeu.py''',
      walkthrough:
          r'''Saisis une commande puis Entrée et attends sa fin, sans recopier l'invite affichée avant le curseur. Le terminal doit être dans jeu-pygame ; rouvre ce dossier dans l'éditeur ou utilise cd suivi de son chemin entre guillemets. Les print et instructions pygame restent dans jeu.py. -m lance un module : venv crée l'environnement et pip installe une bibliothèque. Le chemin .venv\Scripts\python.exe retrouve ce Python sans activation. Pour reprendre plus tard, garde .venv et relance seulement la dernière commande après avoir enregistré jeu.py. Si import pygame échoue, vérifie cet exécutable. Une fenêtre de jeu doit recevoir le focus pour les touches.''',
      task:
          'Installe Pygame et lance jeu.py avec le Python de .venv pour vérifier ton message initial.',
      question: 'Pourquoi installer et lancer avec le même Python de .venv ?',
      answers: [
        'Pour dessiner automatiquement un personnage.',
        'Pour que le programme retrouve les bibliothèques de son environnement.',
        'Pour remplacer le nom jeu.py par un nombre.',
      ],
      correct: 1,
      feedback:
          'Chaque environnement Python possède ses bibliothèques. Le Python qui lance le jeu doit être celui dans lequel Pygame a été installé.',
      documentTopics: [
        'Quick start',
        'Install',
        'Import and Initialize',
        '6. Modules',
      ],
    ),
    FoundationTopic(
      id: 'python',
      title: 'Préparer des valeurs et une fonction Python',
      language: 'Python',
      explanation:
          r'''Python manipule des chaînes entre guillemets, des nombres et des booléens True ou False. Une variable donne un nom à une valeur et = l'affecte. Une fonction déclarée avec def regroupe un travail ; ses paramètres reçoivent les valeurs de l'appel et return renvoie un résultat. Les deux-points et l'indentation délimitent le bloc. import permet d'utiliser un module déjà écrit, comme math fourni avec Python ou pygame que nous venons d'installer. Essayons d'abord un calcul de distance dans jeu.py, sans fenêtre. Ces bases reviendront pour représenter le joueur et transformer une vitesse en déplacement. Le résultat du programme reste facile à contrôler dans le terminal.''',
      example: r'''from math import ceil

nom = "Mina"
vitesse = 120

def distance(secondes):
    return vitesse * secondes

print(nom, distance(2))
print(ceil(2.5))''',
      walkthrough:
          r'''from math import ceil récupère une fonction d'arrondi supérieur. vitesse contient un entier et secondes sera fourni à distance lors de l'appel. * multiplie les deux valeurs ; distance(2) renvoie donc 240. La ligne return est indentée dans la fonction, tandis que les print reviennent au niveau principal. ceil(2.5) renvoie trois. Définir une fonction ne la lance pas : ses parenthèses d'appel déclenchent le calcul. Cet exemple utilise uniquement Python et reste exécutable sans fenêtre.''',
      task:
          'Calcule le déplacement d’un joueur à quatre-vingts unités par seconde pendant trois secondes.',
      question: 'Quelle instruction fournit le résultat calculé par distance ?',
      answers: ['import', 'def uniquement', 'return vitesse * secondes'],
      correct: 2,
      feedback:
          'return transmet le résultat à l’appelant. def définit la fonction et import rend un outil disponible ; ils ne fournissent pas à eux seuls le résultat de cet appel.',
      documentTopics: [
        'PDF Python : Variables',
        'PDF Python : Définition, syntaxe des fonctions',
        '6. Modules',
      ],
    ),
    FoundationTopic(
      id: 'python-conditions',
      title: 'Choisir une action avec une condition Python',
      language: 'Python',
      explanation:
          r'''Une condition choisit quelles instructions exécuter. Un test comme vies > 0 renvoie True ou False ; if exécute son bloc seulement quand ce test est vrai et else choisit l'autre possibilité. == compare deux valeurs, alors que = affecte une valeur à un nom. Cette différence servira à reconnaître un événement de fermeture ou un contact avec un trésor. Avant la fenêtre de jeu, remplace jeu.py par ce petit programme de console et lance-le avec le Python de .venv. Observe les deux situations en ne changeant que vies. Les deux-points et l'indentation font partie de la syntaxe Python : ils ne sont pas une décoration.''',
      example: r'''vies = 2
active = vies > 0
if active:
    print("L'explorateur continue")
else:
    print("La partie est terminée")
print(active == True)''',
      walkthrough:
          r'''active contient le résultat de 2 > 0, donc True. Le print du bloc if est exécuté et celui du bloc else est ignoré. Les deux blocs sont indentés de quatre espaces, tandis que if et else restent au bord gauche. Le dernier print n'appartient à aucun des deux blocs : il s'exécute dans les deux situations et affiche le résultat d'une comparaison. Avec vies à zéro, active vaut False et le message de fin remplace le message de poursuite.''',
      task:
          'Teste vies à deux puis zéro et prédis les deux lignes affichées dans chaque cas.',
      question: 'Quelle instruction donne une nouvelle valeur à active ?',
      answers: ['active == False', 'active = False', 'if active:'],
      correct: 1,
      feedback:
          '= affecte False au nom active. == ne fait qu’une comparaison ; if lit une valeur pour choisir un bloc sans la modifier.',
      documentTopics: [
        'python-manual-489975bd25fc5229e0c3',
        'python-2022/conditions',
        'Quick start',
      ],
    ),
    FoundationTopic(
      id: 'python-boucles',
      title: 'Répéter puis arrêter un bloc avant la boucle de jeu',
      language: 'Python',
      explanation:
          r'''Une boucle répète un bloc d'instructions. for parcourt les valeurs d'une collection et while recommence tant que son test est vrai. Une liste Python range des valeurs entre crochets ; les virgules les séparent. Nous allons d'abord afficher deux annonces avec for, puis compter trois tours avec while. Aucun affichage graphique n'est encore nécessaire : lance ce code dans jeu.py et lis le terminal. Il faut prévoir comment la condition de while peut devenir fausse, sinon la boucle ne se termine pas. Dans le futur jeu, un événement de fermeture changera ce même booléen. Ctrl+C dans le terminal permet d'interrompre un essai qui tourne sans fin.''',
      example: r'''annonces = ["Préparer le sac", "Explorer la forêt"]
for annonce in annonces:
    print(annonce)

active = True
tours = 0
while active:
    tours = tours + 1
    print(tours)
    if tours == 3:
        active = False
print("Fin de la boucle")''',
      walkthrough:
          r'''for donne successivement chaque chaîne au nom annonce : son print s'exécute deux fois. while teste active avant chaque tour. tours augmente jusqu'à trois ; le if intérieur affecte alors False à active. Ce bloc est indenté d'un niveau supplémentaire, car il appartient à la boucle. Au test suivant, while s'arrête et le dernier print s'exécute. Avec une liste vide, for ne fait aucun tour. Si active commence à False, while ne fait aucun tour non plus.''',
      task:
          'Fais terminer while après cinq tours, puis essaie active = False avant la boucle et observe ce qui reste affiché.',
      question:
          'Pourquoi while s’arrête-t-il après le troisième tour de cet exemple ?',
      answers: [
        'Toute boucle Python se termine après trois tours.',
        'print arrête automatiquement le programme.',
        'Le if affecte False à active ; le test suivant de while échoue.',
      ],
      correct: 2,
      feedback:
          'La boucle n’a aucune limite automatique. Notre condition passe explicitement active à False quand tours vaut trois ; c’est cette valeur qui arrête la répétition.',
      documentTopics: [
        'python-manual-1cc9d0394fc5f9c25941',
        'python-2022/boucles',
        'Quick start',
      ],
    ),
    FoundationTopic(
      id: 'fenetre-boucle',
      title: 'Ouvrir une fenêtre qui continue de répondre',
      language: 'Python',
      explanation:
          r'''Un jeu répète les mêmes grandes actions : lire les événements, mettre à jour son état et dessiner une image. Cette répétition s'appelle la boucle de jeu. Remplace jeu.py par l'exemple et lance-le avec le Python de .venv. pygame.init prépare les modules, set_mode ouvre la fenêtre et while répète son bloc tant que active vaut True. La croix de fermeture arrive sous forme d'événement QUIT : nous la lisons pour quitter proprement la boucle. La fenêtre reste donc réactive. fill efface l'image précédente et flip présente le nouveau dessin. Clock limite la fréquence pour ne pas faire tourner cette boucle inutilement à pleine vitesse.''',
      example: r'''import pygame

pygame.init()
ecran = pygame.display.set_mode((640, 360))
horloge = pygame.time.Clock()
active = True

while active:
    for evenement in pygame.event.get():
        if evenement.type == pygame.QUIT:
            active = False
    ecran.fill("navy")
    pygame.display.flip()
    horloge.tick(60)

pygame.quit()''',
      walkthrough:
          r'''Le point accède aux fonctions des modules pygame. (640, 360) est un tuple de deux nombres : largeur puis hauteur. for parcourt les événements en attente et if choisit le cas QUIT. == compare deux valeurs, tandis que = affecte False à active. L'indentation sépare le corps de for, celui de if et le reste de while. tick(60) vise au maximum soixante images par seconde. pygame.quit se trouve après la boucle et libère les outils quand elle se termine.''',
      task:
          'Ouvre une fenêtre de couleur purple et ferme-la avec sa croix pour vérifier que le programme se termine.',
      question: 'Pourquoi lire pygame.event.get() à chaque tour ?',
      answers: [
        'Pour recevoir notamment la demande de fermeture et les actions en attente.',
        'Pour réinstaller la bibliothèque.',
        'Pour modifier le nom du fichier.',
      ],
      correct: 0,
      feedback:
          'La file d’événements contient les actions de la fenêtre et des entrées. La parcourir permet au jeu de répondre et de fermer proprement.',
      documentTopics: [
        'Quick start',
        'Pygame Front Page',
        'pygame.event',
        'pygame.display',
      ],
    ),
    FoundationTopic(
      id: 'coordonnees-dessin',
      title: 'Dessiner un explorateur dans le repère de la fenêtre',
      language: 'Python',
      explanation:
          r'''La fenêtre utilise un repère 2D en pixels : l'origine est en haut à gauche, X augmente vers la droite et Y vers le bas. Pour dessiner un cercle, il faut une surface de destination, une couleur, un centre et un rayon. Le centre (120, 180) se trouve cent vingt pixels à droite et cent quatre-vingts vers le bas depuis l'origine. Ajoute le dessin après fill et avant flip pour qu'il soit visible. Si tu effaçais après le dessin, le cercle disparaîtrait avant la présentation. L'exemple complet reprend la boucle et place un petit explorateur doré dans cet espace. Aucun fichier image ni système de scènes n'est nécessaire.''',
      example: r'''import pygame

pygame.init()
ecran = pygame.display.set_mode((640, 360))
horloge = pygame.time.Clock()
active = True

while active:
    for evenement in pygame.event.get():
        if evenement.type == pygame.QUIT:
            active = False
    ecran.fill("navy")
    pygame.draw.circle(ecran, "gold", (120, 180), 16)
    pygame.display.flip()
    horloge.tick(60)

pygame.quit()''',
      walkthrough:
          r'''pygame.draw.circle dessine sur ecran. gold est une couleur reconnue, le tuple (120, 180) indique le centre et 16 le rayon en pixels. Le remplissage de fond précède ce dessin à chaque image pour effacer la précédente. flip présente ensuite le résultat. Le cercle reste immobile car son centre est constant. Pour le déplacer à la main, change d'abord un seul nombre du tuple et observe la direction. Cette expérience donne un sens aux coordonnées avant d'en faire des variables.''',
      task:
          'Place l’explorateur au centre de la fenêtre, puis fais-le descendre de cinquante pixels en changeant Y.',
      question:
          'Que devient la position si le centre passe de (120, 180) à (170, 180) ?',
      answers: [
        'Le cercle descend de cinquante pixels.',
        'Le cercle va cinquante pixels vers la droite.',
        'Son rayon devient cent soixante-dix.',
      ],
      correct: 1,
      feedback:
          'Seule la coordonnée X augmente de cinquante. Le centre se déplace donc vers la droite, sans changement de hauteur ni de rayon.',
      documentTopics: ['Quick start', 'pygame.draw', 'How do I move an Image?'],
    ),
    FoundationTopic(
      id: 'temps-mouvement',
      title: 'Transformer une vitesse en mouvement visible',
      language: 'Python',
      explanation:
          r'''Pour animer le cercle, son centre doit devenir une donnée qui change. Vector2 conserve deux composantes x et y. Clock.tick renvoie le temps écoulé en millisecondes ; en divisant par mille, nous obtenons des secondes. Ce temps, appelé delta, permet de calculer la distance à parcourir pendant l'image courante : vitesse multipliée par durée. Le cercle avancera ici de cent vingt pixels par seconde. Cette méthode garde une vitesse comparable même si l'ordinateur produit moins d'images. Le fond doit toujours être effacé avant de dessiner à la nouvelle position ; sinon chaque image laisserait une trace. Remplace le programme par cet exemple complet pour observer le mouvement.''',
      example: r'''import pygame

pygame.init()
ecran = pygame.display.set_mode((640, 360))
horloge = pygame.time.Clock()
position = pygame.Vector2(80, 180)
active = True

while active:
    delta = horloge.tick(60) / 1000
    for evenement in pygame.event.get():
        if evenement.type == pygame.QUIT:
            active = False
    position.x += 120 * delta
    ecran.fill("navy")
    pygame.draw.circle(ecran, "gold", position, 16)
    pygame.display.flip()

pygame.quit()''',
      walkthrough:
          r'''position est créée une fois avant la boucle et garde sa valeur entre deux images. La propriété x change dans la boucle avec +=, qui ajoute la distance calculée à la valeur courante. y reste à cent quatre-vingts. delta varie selon le temps réellement écoulé. Le tick a été déplacé au début de chaque tour pour fournir cette durée et limiter la fréquence en un seul appel. Le cercle finit par sortir de la fenêtre : aucune règle de bord n'est encore définie.''',
      task:
          'Compare les vitesses soixante et cent vingt et prédis la distance parcourue en deux secondes.',
      question: 'Pourquoi diviser le résultat de tick par 1000 ?',
      answers: [
        'Pour convertir des millisecondes en secondes.',
        'Pour créer mille fenêtres.',
        'Pour réduire le nombre de couleurs.',
      ],
      correct: 0,
      feedback:
          'tick fournit des millisecondes. La vitesse étant exprimée par seconde, nous utilisons une durée en secondes dans le calcul du déplacement.',
      documentTopics: ['Quick start', 'pygame.time', 'How do I move an Image?'],
    ),
    FoundationTopic(
      id: 'clavier',
      title: 'Piloter un rectangle avec les flèches',
      language: 'Python',
      explanation:
          r'''Le clavier permet au joueur de décider du déplacement. pygame.key.get_pressed renvoie l'état courant des touches et une constante comme K_RIGHT identifie une flèche. Un test if peut ajouter ou retirer une distance seulement lorsque cette touche est pressée. Nous utiliserons un rectangle Rect pour représenter la position et la taille du joueur ; il sera aussi utile pour les collisions. Sa largeur est de trente pixels et sa hauteur de trente. Le calcul de déplacement reste fondé sur delta et la vitesse. Clique dans la fenêtre avant de tester : les flèches doivent être reçues par le jeu. Nous limitons ensuite le rectangle aux bords de l'écran.''',
      example: r'''import pygame

pygame.init()
ecran = pygame.display.set_mode((640, 360))
horloge = pygame.time.Clock()
joueur = pygame.Rect(80, 160, 30, 30)
position = pygame.Vector2(joueur.topleft)
active = True

while active:
    delta = horloge.tick(60) / 1000
    for evenement in pygame.event.get():
        if evenement.type == pygame.QUIT:
            active = False
    touches = pygame.key.get_pressed()
    if touches[pygame.K_RIGHT]:
        position.x += 180 * delta
    if touches[pygame.K_LEFT]:
        position.x -= 180 * delta
    position.x = max(0, min(position.x, ecran.get_width() - joueur.width))
    joueur.topleft = (round(position.x), round(position.y))
    ecran.fill("navy")
    pygame.draw.rect(ecran, "gold", joueur)
    pygame.display.flip()

pygame.quit()''',
      walkthrough:
          r'''Rect reçoit x, y, largeur et hauteur. Les crochets de touches[...] lisent l'état d'une touche. -= retire une distance pour aller à gauche. Vector2 conserve les fractions de pixels du calcul ; round convertit la position pour le rectangle entier. topleft désigne son coin supérieur gauche. min limite X à la largeur de l'écran moins celle du joueur ; max l'empêche de devenir négatif. Cette limite garde le rectangle dans la fenêtre tout en conservant la précision des déplacements intermédiaires.''',
      task:
          'Atteins chaque bord sans disparaître, puis double la vitesse et observe le même contrôle des limites.',
      question: 'Pourquoi conserver aussi une position Vector2 ?',
      answers: [
        'Pour ouvrir un navigateur.',
        'Pour stocker les fractions de déplacement avant leur conversion en pixels entiers.',
        'Pour remplacer la boucle de jeu.',
      ],
      correct: 1,
      feedback:
          'Rect utilise des coordonnées entières. Vector2 conserve la précision du déplacement calculé avec delta, avant l’arrondi utilisé pour le dessin et les limites.',
      documentTopics: [
        'Quick start',
        'pygame.key',
        'pygame.Rect',
        'pygame.draw',
      ],
    ),
    FoundationTopic(
      id: 'collision',
      title: 'Ramasser un trésor une seule fois',
      language: 'Python',
      explanation:
          r'''Une collision simple peut comparer deux rectangles. colliderect renvoie True si leurs surfaces se recouvrent. Nous allons placer un trésor sur le trajet du joueur et mémoriser s'il est encore disponible avec un booléen. Une condition vérifie à la fois sa disponibilité et le contact. Dès la collecte, le booléen devient False, le trésor n'est plus dessiné et le message n'est affiché qu'une seule fois. Cette petite mémoire est essentielle : sans elle, le contact pourrait produire une récompense à chaque image. Le programme complet garde les flèches et les limites, puis ajoute seulement les données et les règles nécessaires à cette première collecte.''',
      example: r'''import pygame

pygame.init()
ecran = pygame.display.set_mode((640, 360))
horloge = pygame.time.Clock()
joueur = pygame.Rect(80, 160, 30, 30)
position = pygame.Vector2(joueur.topleft)
tresor = pygame.Rect(500, 160, 24, 24)
disponible = True
active = True

while active:
    delta = horloge.tick(60) / 1000
    for evenement in pygame.event.get():
        if evenement.type == pygame.QUIT:
            active = False
    touches = pygame.key.get_pressed()
    if touches[pygame.K_RIGHT]:
        position.x += 180 * delta
    if touches[pygame.K_LEFT]:
        position.x -= 180 * delta
    position.x = max(0, min(position.x, ecran.get_width() - joueur.width))
    joueur.topleft = (round(position.x), round(position.y))
    if disponible and joueur.colliderect(tresor):
        disponible = False
        print("Trésor trouvé !")
    ecran.fill("navy")
    pygame.draw.rect(ecran, "gold", joueur)
    if disponible:
        pygame.draw.rect(ecran, "lime", tresor)
    pygame.display.flip()

pygame.quit()''',
      walkthrough:
          r'''tresor est un Rect distinct et disponible commence à True. and exige que les deux conditions soient vraies : le trésor existe encore et le joueur le recouvre. Lorsque disponible passe à False, le bloc de collecte ne peut plus se répéter. Le dernier if utilise ce même état pour décider du dessin. Le volume testé est le rectangle, pas une forme au pixel près. Le message dans le terminal prouve la collecte ; un futur affichage de score pourra lire cette même donnée.''',
      task:
          'Collecte le trésor, traverse encore sa position et vérifie qu’un seul message a été produit.',
      question:
          'Qu’est-ce qui empêche de compter la collecte à chaque image de contact ?',
      answers: [
        'La couleur lime seule.',
        'L’existence du terminal.',
        'Le passage de disponible à False après la première collecte.',
      ],
      correct: 2,
      feedback:
          'Le booléen mémorise la collecte. La condition exige disponible, donc les images suivantes ne peuvent plus récompenser le même trésor.',
      documentTopics: [
        'pygame.Rect',
        'Quick start',
        'pygame.draw',
        'PDF Python : booléens et conditions',
      ],
    ),
    FoundationTopic(
      id: 'tests-collision',
      title: 'Isoler et tester la règle de collecte sans ouvrir une fenêtre',
      language: 'Python',
      explanation:
          r'''Une boucle graphique ne doit pas être nécessaire pour vérifier une règle de collision. Crée regles.py dans jeu-pygame avec ce programme. La fonction peut_collecter reçoit la disponibilité et les deux rectangles, sans lire le clavier ni modifier un état caché. Dans jeu.py de l'atelier collision, ajoute from regles import peut_collecter après import pygame et remplace seulement le test disponible and joueur.colliderect(tresor) par peut_collecter(disponible, joueur, tresor). Garde le passage à False, le dessin et la boucle existants. Le jeu et les tests utilisent ainsi la même fonction. unittest est fourni avec Python ; les rectangles proviennent du vrai Pygame installé dans .venv.''',
      example: r'''# regles.py
import unittest
import pygame

def peut_collecter(disponible, joueur, tresor):
    return disponible and joueur.colliderect(tresor)

class CollecteTests(unittest.TestCase):
    def test_recouvrement(self):
        joueur = pygame.Rect(0, 0, 10, 10)
        self.assertTrue(peut_collecter(True, joueur, pygame.Rect(9, 0, 10, 10)))

    def test_bord_sans_recouvrement(self):
        joueur = pygame.Rect(0, 0, 10, 10)
        self.assertFalse(peut_collecter(True, joueur, pygame.Rect(10, 0, 10, 10)))

    def test_objets_separes(self):
        joueur = pygame.Rect(0, 0, 10, 10)
        self.assertFalse(peut_collecter(True, joueur, pygame.Rect(30, 0, 10, 10)))

    def test_deja_collecte(self):
        joueur = pygame.Rect(0, 0, 10, 10)
        self.assertFalse(peut_collecter(False, joueur, pygame.Rect(0, 0, 10, 10)))''',
      walkthrough:
          r'''class regroupe ici les scénarios ; hériter de unittest.TestCase leur donne les méthodes de vérification. self désigne l'instance de test et les noms test_ sont découverts par unittest. assertTrue exige True et assertFalse exige False. Depuis jeu-pygame, lance .\.venv\Scripts\python.exe -m unittest regles -v, ou .venv/bin/python -m unittest regles -v sur macOS ou Linux. Tu dois lire quatre tests et OK ; aucun pygame.init ni display.set_mode n'est nécessaire pour des Rect. Le bord droit du premier rectangle est exclu de sa surface : un trésor commençant à x=10 touche seulement son bord et ne le recouvre pas. À x=9, une colonne de pixels se recouvre. Change assertFalse en assertTrue dans le test du bord, constate l'échec puis restaure-le. Relance ensuite jeu.py pour vérifier l'intégration dans la boucle réelle.''',
      task:
          'Exécute les quatre tests, provoque puis corrige l’attente erronée du bord. Ajoute le même contrôle sur le bord inférieur, puis collecte le trésor dans le jeu et vérifie que le message reste unique.',
      question:
          'Deux rectangles de largeur dix sont placés à x=0 et x=10, avec le même y. Quel résultat attend colliderect ?',
      answers: [
        'True, parce qu’un simple bord commun compte comme un recouvrement.',
        'False, parce que leurs surfaces ne se recouvrent pas.',
        'Une ouverture automatique de la fenêtre de jeu.',
      ],
      correct: 1,
      feedback:
          'La surface d’un Rect exclut son bord droit et son bord inférieur. Toucher seulement ce bord ne suffit pas à colliderect ; le test à x=9 vérifie séparément un vrai recouvrement.',
      documentTopics: [
        'https://www.pygame.org/docs/ref/rect.html#pygame.Rect.colliderect',
        'https://docs.python.org/fr/3.12/library/unittest.html#basic-example',
      ],
    ),
    FoundationTopic(
      id: 'action-ponctuelle',
      title: 'P1 · Déclencher une action une fois par appui',
      language: 'Python',
      explanation:
          r'''Reprends jeu.py après tests-collision, avec son import de peut_collecter : les flèches, la position flottante et les contacts restent acquis. Pour ces six suites, la cible est Python 3.12 et le paquet Pygame 2.6.1. Depuis jeu-pygame, installe cette version avec .\.venv\Scripts\python.exe -m pip install pygame==2.6.1, puis relève sys.version, pygame.version.ver et la commande utilisée. Sur macOS ou Linux, utilise .venv/bin/python. La documentation en ligne consultée s'annonce 2.6.0 ; elle ne prouve pas la version installée. Une action ponctuelle, comme compter un signal avec Espace, doit réagir à un appui reçu. L'état get_pressed convient au mouvement continu déjà connu ; KEYDOWN représente un événement d'appui. Une répétition clavier activée peut produire plusieurs KEYDOWN pour une touche maintenue. Nous choisissons donc de la désactiver explicitement pour cet atelier.''',
      example: r'''# Ajouter avec les imports de jeu.py.
import sys
import pygame

# Après set_mode, avant la boucle existante.
print("Python :", sys.version)
print("Pygame :", pygame.version.ver)
pygame.key.set_repeat()  # Sans délai : répétition désactivée.
actions = 0

# Remplacer seulement le parcours des événements dans while.
for evenement in pygame.event.get():
    if evenement.type == pygame.QUIT:
        active = False
    elif evenement.type == pygame.KEYDOWN:
        if evenement.key == pygame.K_SPACE:
            actions += 1
            print("Signaux :", actions)''',
      walkthrough:
          r'''Ces extraits se placent aux emplacements indiqués dans le jeu existant ; ils ne forment pas un second programme. actions est initialisé une seule fois avant while. elif, pour « sinon si », ne teste KEYDOWN que lorsque le même événement n'est pas QUIT. evenement.key n'est lu que dans cette branche, car un événement de fenêtre ne possède pas nécessairement cet attribut. K_SPACE identifie Espace. += ajoute un au compteur, puis le terminal montre sa nouvelle valeur. Garde en dehors de ce bloc la lecture continue des flèches et tout le reste du jeu. Avec la répétition désactivée, trois appuis séparés doivent afficher un, deux puis trois ; une touche maintenue depuis un compteur nul doit produire seulement un signal. Le compteur mesure les événements reçus, pas une garantie de capture d'appuis pendant que la fenêtre n'a pas le focus. La croix doit continuer à terminer la partie. Si les valeurs montent à chaque image, cherche une lecture de get_pressed utilisée par erreur pour cette action ou une autre activation de set_repeat.''',
      task:
          'Note les versions affichées et la commande d’installation. Essaie trois appuis séparés, Espace maintenu deux secondes depuis un nouveau départ et la fermeture pendant un maintien. Relève les sorties du terminal, puis explique pourquoi les flèches et Espace n’utilisent pas la même lecture.',
      question:
          'Pourquoi désactiver explicitement la répétition avant de compter les KEYDOWN d’Espace ?',
      answers: [
        'Pour empêcher get_pressed de lire les flèches.',
        'Parce qu’une répétition activée pourrait produire plusieurs événements pendant un seul maintien.',
        'Pour convertir automatiquement tous les événements en collisions.',
      ],
      correct: 1,
      feedback:
          'KEYDOWN distingue un événement de l’état continu d’une touche, mais sa répétition peut être configurée. La politique choisie ici demande un nouvel appui pour chaque signal.',
      documentTopics: [
        'pygame-tutorial-open-a1209cc2db6b1bbcf90e',
        'https://www.pygame.org/docs/ref/event.html',
        'https://www.pygame.org/docs/ref/key.html#pygame.key.set_repeat',
      ],
    ),
    FoundationTopic(
      id: 'pause-reprise',
      title: 'P2 · Suspendre les règles tout en gardant la fenêtre active',
      language: 'Python',
      explanation:
          r'''Dans le même atelier Python 3.12/Pygame 2.6.1, un booléen en_pause mémorise un état de partie. La touche P inverse cet état ; perdre le focus impose la pause et le retour du focus ne la retire pas automatiquement. La décision de jeu est distincte du traitement des événements : une pause doit arrêter mouvement et collecte, tout en laissant lire P et la croix. La file d'événements a une capacité limitée ; arrêter sa lecture peut perdre des événements et rendre la fenêtre non réactive. Nous introduisons aussi score, initialisé à zéro, qui augmente de un sur la collecte déjà protégée par disponible. Il reste mémorisé pendant une pause. Les extraits complètent P1 et réutilisent son compteur de signaux sans recompter les contacts.''',
      example: r'''# Le fichier jeu.py conserve son import de Pygame.
import pygame

# Avant while, en plus d'actions = 0.
en_pause = False
score = 0

# Remplacer le parcours des événements de P1.
for evenement in pygame.event.get():
    if evenement.type == pygame.QUIT:
        active = False
    elif evenement.type == pygame.WINDOWFOCUSLOST:
        en_pause = True
    elif evenement.type == pygame.KEYDOWN:
        if evenement.key == pygame.K_p:
            en_pause = not en_pause
        elif evenement.key == pygame.K_SPACE and not en_pause:
            actions += 1
            print("Signaux :", actions)

# Dans la branche de collecte existante, après disponible = False.
score += 1
print("Score :", score)

# À chaque image, avant flip, hors du bloc de mise à jour.
pygame.display.set_caption(
    f"Score : {score} | Pause : {en_pause} | P : pause/reprise"
)''',
      walkthrough:
          r'''Ajoute if not en_pause: dans while juste après le parcours des événements, puis indente d'un niveau tout le bloc existant qui va de touches = pygame.key.get_pressed() jusqu'à la fin de la collecte. L'indentation place ainsi mouvement, limites, synchronisation de joueur et peut_collecter sous la même garde. Dans cette collecte seulement, conserve disponible = False et ajoute score += 1. Le remplissage, les dessins du joueur et du trésor disponible, le titre et flip restent hors de cette garde pour montrer l'état même en pause. Garde aussi le tick au début de chaque tour : une durée doit être mesurée en pause afin que la reprise ne cumule pas tout le temps arrêté. not inverse True et False ; la f-string insère les valeurs entre accolades dans le titre. La répétition désactivée en P1 évite des bascules répétées sur un maintien de P. WINDOWFOCUSLOST signale la perte de focus. Pour reprendre après avoir changé de fenêtre, reviens au jeu puis appuie sur P. Maintenir une flèche à la reprise autorise le mouvement selon son état courant ; cela fait partie de la politique choisie. Fermer en pause doit toujours quitter. Si le score change en pause ou le joueur saute à la reprise, contrôle d'abord la portée du if et l'emplacement de tick.''',
      task:
          'Compare la position avant et après deux secondes en pause avec une flèche tenue. Reprends, collecte et vérifie que le score est conservé pendant une nouvelle pause. Essaie la perte de focus, le retour sans reprise automatique puis P ; termine par une fermeture en pause. Note les valeurs et comportements observés.',
      question: 'Quel travail doit continuer lorsque en_pause vaut True ?',
      answers: [
        'Le déplacement et les récompenses, à chaque image.',
        'Une nouvelle initialisation du score à zéro.',
        'La lecture des événements, la mesure du temps et le dessin de l’état courant.',
      ],
      correct: 2,
      feedback:
          'La pause suspend la mise à jour des règles. La fenêtre doit encore recevoir fermeture et reprise ; mesurer chaque tour évite aussi de transformer le temps arrêté en grand déplacement.',
      documentTopics: [
        'pygame-tutorial-open-a1209cc2db6b1bbcf90e',
        'python-manual-489975bd25fc5229e0c3',
        'https://www.pygame.org/docs/ref/event.html',
      ],
    ),
    FoundationTopic(
      id: 'image-chemin-stable',
      title: 'P3 · Charger une image depuis le dossier du programme',
      language: 'Python',
      explanation:
          r'''Garde Python 3.12 et Pygame 2.6.1. Dans jeu-pygame, crée assets et dessine toi-même une image PNG de trente pixels sur trente, nommée joueur.png, avec un éditeur d'image. Note son auteur et l'autorisation de réutilisation choisie dans assets/NOTICE.txt ; aucun média du tutoriel historique n'est nécessaire. Un chemin relatif comme assets/joueur.png part du dossier courant du terminal. Nous voulons partir du fichier jeu.py, même si la commande est lancée depuis son parent. __file__ contient le chemin du module et Path fournit des opérations de chemin indépendantes des séparateurs du système. Une Surface chargée se convertit avec convert_alpha après l'ouverture du mode vidéo, une seule fois. Nous remplaçons le dessin du rectangle par cette image, en gardant son rectangle pour les règles et sa position flottante pour les déplacements.''',
      example: r'''# Ajouter avec les imports.
from pathlib import Path
import pygame

# Après set_mode ; remplacer la création de joueur et position.
dossier_jeu = Path(__file__).resolve().parent
fichier_image = dossier_jeu / "assets" / "joueur.png"
try:
    image_joueur = pygame.image.load(str(fichier_image)).convert_alpha()
except (OSError, pygame.error) as erreur:
    print(f"Image indisponible : {fichier_image} ; {erreur}")
    image_joueur = pygame.Surface((30, 30), pygame.SRCALPHA)
    image_joueur.fill("gold")

joueur = image_joueur.get_rect(topleft=(80, 160))
position = pygame.Vector2(joueur.topleft)

# Dans le dessin, remplacer pygame.draw.rect(ecran, "gold", joueur).
ecran.blit(image_joueur, joueur)''',
      walkthrough:
          r'''from pathlib import Path rend le type Path accessible. resolve obtient un chemin absolu et parent son dossier ; / assemble ici des segments de chemin au lieu de diviser des nombres. str fournit à image.load une chaîne de chemin. try essaie le chargement et except traite les erreurs ciblées : OSError comprend notamment un fichier absent ou inaccessible, pygame.error une erreur du chargement ou de conversion. Le message conserve chemin et détail ; le carré de repli garde le jeu utilisable. SRCALPHA autorise un canal de transparence. get_rect fabrique un rectangle aux dimensions de la Surface et le place au départ ; blit copie ses pixels à l'emplacement du rectangle courant. Ne rappelle ni load ni convert_alpha à chaque image et ne recrée pas joueur à sa position de départ pendant le dessin. Garde les calculs sur position, puis leur arrondi pour joueur. Depuis jeu-pygame, lance .\.venv\Scripts\python.exe jeu.py. Depuis son parent, lance .\jeu-pygame\.venv\Scripts\python.exe .\jeu-pygame\jeu.py : l'image doit être la même. Les chemins macOS/Linux utilisent le Python .venv/bin/python correspondant. Renommer joueur.png doit produire le diagnostic et le carré de repli, puis restaurer le nom doit rétablir l'image au prochain lancement. Une image mal dimensionnée change aussi le volume rectangulaire de collecte ; la transparence n'offre pas une collision au pixel près. Un futur exécutable empaqueté demandera une autre vérification de l'emplacement des assets.''',
      task:
          'Conserve le PNG original et sa notice. Lance depuis le dossier du jeu puis son parent et compare image, mouvement et collecte. Renomme ensuite l’image, relève le chemin signalé et le repli, puis restaure-la. Essaie aussi un fichier présent mais illisible comme image, sans écraser ton original.',
      question:
          'Pourquoi construire fichier_image à partir de Path(__file__).resolve().parent ?',
      answers: [
        'Pour chercher l’image à côté du programme, indépendamment du dossier courant du terminal.',
        'Pour rendre tout fichier automatiquement libre de droits.',
        'Pour faire bouger le rectangle sans modifier sa position.',
      ],
      correct: 0,
      feedback:
          'Le dossier du module sert de point de départ stable pour cet atelier exécuté comme script. Un fichier absent ou illisible reste une erreur à diagnostiquer ; le chemin ne remplace ni les médias ni leur autorisation.',
      documentTopics: [
        'pygame-tutorial-open-490e46d21d3cb99ba086',
        'python-manual-219eabbc17ad39700081',
        'python-manual-3e8ef1fd3c0c5fd9bba9',
        'https://www.pygame.org/docs/ref/surface.html#pygame.Surface.convert_alpha',
        'https://www.pygame.org/docs/ref/surface.html#pygame.Surface.get_rect',
        'https://www.pygame.org/docs/ref/surface.html#pygame.Surface.blit',
      ],
    ),
    FoundationTopic(
      id: 'son-facultatif',
      title: 'P4 · Jouer un son de collecte avec un repli muet',
      language: 'Python',
      explanation:
          r'''Avec Python 3.12/Pygame 2.6.1, une ressource audio peut être facultative : son absence ne doit pas empêcher la partie. Crée un son court original ou autorisé, enregistre-le sous assets/collecte.wav et complète NOTICE.txt avec auteur et droits. Le mixer doit être initialisé avant Sound ; pygame.init peut avoir échoué à initialiser l'audio tout en permettant la fenêtre. get_init permet de le constater. None représente l'absence de son utilisable et le programme teste cette valeur avant play. Charge une fois la ressource puis réutilise-la lors de la transition déjà connue disponible → collecté. Ne place pas play dans le dessin ni dans un contact répété sans contrôle d'état. Un mode MUET explicite permet aussi de jouer sans demander de fichier audio.''',
      example: r'''# Le fichier jeu.py conserve son import de Pygame.
import pygame

# Avant while, après la définition de dossier_jeu de P3.
MUET = False
son_collecte = None
if not MUET:
    try:
        if pygame.mixer.get_init() is None:
            pygame.mixer.init()
        son_collecte = pygame.mixer.Sound(
            str(dossier_jeu / "assets" / "collecte.wav")
        )
        son_collecte.set_volume(0.5)
    except (OSError, pygame.error) as erreur:
        print(f"Audio indisponible, partie en mode muet : {erreur}")
        son_collecte = None

# Dans la seule branche de collecte, après le changement d'état.
if son_collecte is not None:
    try:
        son_collecte.play()
    except pygame.error as erreur:
        print(f"Lecture audio arrêtée, partie en mode muet : {erreur}")
        son_collecte = None''',
      walkthrough:
          r'''Le premier bloc reste hors de la boucle et le second appartient à la branche de collecte de P2, elle-même sous if not en_pause. is None et is not None vérifient l'absence ou la présence d'une ressource, sans confondre ce cas avec un score nul. set_volume(0.5) choisit la moitié du volume de ce Sound ; la valeur attendue est entre zéro et un. Une panne d'initialisation, un fichier absent ou un format refusé produit un diagnostic et laisse son_collecte à None. Avec MUET = True, aucun Sound n'est chargé et les règles sont les mêmes. Le repli prévu concerne cette ressource facultative ; attraper toutes les exceptions cacherait des fautes de programme. Un son doit être demandé une seule fois à la collecte ; retraverser l'emplacement et dessiner le trésor ne doivent pas le rejouer. play peut ne pas disposer d'un canal libre et un volume système muet peut empêcher l'écoute : l'absence de son audible ne démontre pas à elle seule une erreur de collecte. Si aucun périphérique audio n'est disponible sur le poste, essaie cette situation réelle et conserve le message ; un pilote audio factice ne prouve pas une écoute. pygame.quit déjà présent libère aussi le mixer à la fermeture.''',
      task:
          'Essaie une collecte avec audio et un retour au même endroit : un seul son est attendu. Compare MUET = True, un fichier renommé puis restauré et, si le poste le permet, l’absence réelle de périphérique audio. Le score, la pause et la fermeture doivent rester utilisables ; note les situations réellement essayées et les messages obtenus.',
      question:
          'Le chargement du son échoue et son_collecte vaut None. Quel comportement conserve le contrat de cet atelier ?',
      answers: [
        'Arrêter obligatoirement la fenêtre avant toute collecte.',
        'Réessayer de charger le fichier à chaque dessin.',
        'Continuer la partie, afficher un diagnostic et ne pas appeler play sur None.',
      ],
      correct: 2,
      feedback:
          'Le son est facultatif. La vérification de présence protège son utilisation ; l’état de disponibilité et le score continuent de fonctionner sans ressource audio.',
      documentTopics: [
        'https://www.pygame.org/docs/ref/mixer.html#pygame.mixer.get_init',
        'https://www.pygame.org/docs/ref/mixer.html#pygame.mixer.init',
        'https://www.pygame.org/docs/ref/mixer.html#pygame.mixer.Sound',
      ],
    ),
    FoundationTopic(
      id: 'record-json',
      title: 'P5 · Sauvegarder un record et distinguer les erreurs de fichier',
      language: 'Python',
      explanation:
          r'''Dans l'environnement Python 3.12/Pygame 2.6.1, commençons sans fenêtre : crée sauvegarde.py à côté de jeu.py. JSON décrit des données dans un fichier texte ; un dictionnaire Python associe une clé comme "record" à une valeur et json assure la sérialisation, c'est-à-dire sa conversion vers ce texte. with ouvre le fichier pour un bloc et le ferme même si une erreur survient. Le contrat accepte un entier positif ou nul, refuse texte, booléen et nombre négatif. Un fichier absent commence à zéro et peut être créé ; un fichier invalide ou inaccessible donne un diagnostic et bloque son remplacement automatique. Avant de provoquer une erreur, garde une copie manuelle d'une sauvegarde valide en record.json.bak. Pour récupérer, conserve d'abord le fichier invalide sous un autre nom, puis restaure une copie valide ou choisis explicitement un nouveau départ. Ce choix protège les données que le programme ne comprend pas.''',
      example: r'''# sauvegarde.py
import json
from pathlib import Path

def lire_record(chemin):
    try:
        with chemin.open("r", encoding="utf-8") as fichier:
            donnees = json.load(fichier)
    except FileNotFoundError:
        print("Aucune sauvegarde : départ à zéro.")
        return 0, True
    except json.JSONDecodeError as erreur:
        print(f"JSON invalide dans {chemin} : {erreur}")
        return 0, False
    except (OSError, UnicodeError) as erreur:
        print(f"Lecture impossible de {chemin} : {erreur}")
        return 0, False
    if type(donnees) is not dict:
        print("Objet JSON attendu ; fichier conservé.")
        return 0, False
    valeur = donnees.get("record")
    if type(valeur) is not int or valeur < 0:
        print("record doit être un entier positif ou nul ; fichier conservé.")
        return 0, False
    return valeur, True

def enregistrer_record(chemin, record):
    if type(record) is not int or record < 0:
        print("Record refusé avant écriture.")
        return False
    temporaire = chemin.with_name(chemin.name + ".tmp")
    try:
        with temporaire.open("w", encoding="utf-8") as fichier:
            json.dump({"record": record}, fichier)
        temporaire.replace(chemin)
    except OSError as erreur:
        print(f"Écriture impossible de {chemin} : {erreur}")
        return False
    return True

if __name__ == "__main__":
    chemin = Path(__file__).resolve().parent / "record.json"
    record, autorisee = lire_record(chemin)
    print("Record lu :", record, "; écriture autorisée :", autorisee)
    if autorisee:
        print("Enregistrement :", enregistrer_record(chemin, max(record, 3)))
        print("Record relu :", lire_record(chemin)[0])''',
      walkthrough:
          r'''Lance .\.venv\Scripts\python.exe sauvegarde.py depuis jeu-pygame. Sans fichier, le premier résultat est zéro avec écriture autorisée ; l'essai enregistre au moins trois puis doit le relire. lire_record renvoie un tuple : record, autorisee récupère ses deux valeurs. get("record") renvoie None si la clé manque ; ce n'est pas un record nul. Le contrôle type(valeur) is int refuse aussi true, décodé en bool Python, alors qu'un simple contrôle de sous-type pourrait l'accepter. Les except ciblés distinguent absence, JSON mal formé, problème d'accès ou texte non UTF-8 ; un document JSON valide peut encore contenir un mauvais type. L'écriture commence dans un fichier temporaire, puis replace remplace la destination une fois le texte fermé. Cela limite la troncature du record précédent lors de l'écriture initiale ; ce n'est ni une garantie contre une coupure matérielle ni un mécanisme pour plusieurs jeux écrivant simultanément. Une erreur peut laisser le .tmp à examiner. Ne suppose pas que record.json.bak est créé par ce code : cette copie est manuelle. Dans jeu.py, importe lire_record et enregistrer_record, définis chemin_record depuis dossier_jeu, puis appelle record, sauvegarde_autorisee = lire_record(chemin_record) une seule fois avant while. Après la boucle, appelle enregistrer_record(chemin_record, score) seulement si sauvegarde_autorisee and score > record. La fermeture termine ici la session ; aucune écriture n'a lieu à chaque image ni pendant une pause. Le garde __name__ == "__main__" empêche l'essai console d'écrire lorsque le jeu importe le module. Affiche record dans le titre si tu souhaites le voir ; cette valeur n'est pas le score de la nouvelle session.''',
      task:
          'Dans une copie de travail, essaie fichier absent, {"record": 8}, JSON coupé, {"record": "8"}, {"record": true} et un record négatif. Relève résultat et autorisation, puis compare le fichier avant/après les refus. Essaie aussi une destination non accessible en écriture si possible, sans modifier les droits d’autres dossiers. Restaure une sauvegarde valide, branche la fin de session et vérifie le record après un second lancement.',
      question:
          'Le JSON est bien formé mais contient {"record": "8"}. Pourquoi l’écriture automatique reste-t-elle bloquée ?',
      answers: [
        'Le contrat attend un entier ; le texte "8" est une donnée invalide à conserver pour diagnostic.',
        'Tout JSON valide doit forcément contenir une fenêtre Pygame.',
        'json.load convertit obligatoirement ce texte en entier et augmente le score.',
      ],
      correct: 0,
      feedback:
          'Lire la syntaxe JSON ne valide pas les données du jeu. Le type et la valeur doivent respecter le contrat ; bloquer le remplacement préserve un fichier dont la récupération doit être choisie explicitement.',
      documentTopics: [
        'python-manual-91766f3e010b0af632f9',
        'python-manual-905f81887fb09e44773c',
        'python-manual-3e8ef1fd3c0c5fd9bba9',
        'python-manual-943680ccd4c981244049',
      ],
    ),
    FoundationTopic(
      id: 'regles-partie-tests',
      title: 'P6 · Organiser les transitions et vérifier la vraie fenêtre',
      language: 'Python',
      explanation:
          r'''Garde Python 3.12/Pygame 2.6.1 et les quatre tests de regles.py existants. Ajoutons des fonctions de partie sans import de Pygame, donc sans ouverture de fenêtre ni initialisation audio. etat_partie.py stocke seulement une position flottante, un score et deux booléens dans un dictionnaire. Chaque fonction reçoit son état et renvoie le suivant ; dict(etat) copie le dictionnaire avant de changer une valeur. Cette copie est suffisante ici parce que les valeurs sont des nombres et booléens, pas des collections imbriquées à partager. Une nouvelle partie fabrique un état neuf. Le clavier, les rectangles, l'image, le son et la sauvegarde restent dans leurs modules adaptés. Aucune nouvelle classe de joueur n'est nécessaire : les fonctions et leurs résultats rendent déjà les transitions vérifiables.''',
      example: r'''# etat_partie.py
def nouvelle_partie():
    return {"x": 80.0, "score": 0, "disponible": True, "en_pause": False}

def basculer_pause(etat):
    suivant = dict(etat)
    suivant["en_pause"] = not etat["en_pause"]
    return suivant

def deplacer(etat, distance, limite):
    suivant = dict(etat)
    if not etat["en_pause"]:
        suivant["x"] = max(0.0, min(etat["x"] + distance, limite))
    return suivant

def collecter(etat, contact):
    suivant = dict(etat)
    if not etat["en_pause"] and etat["disponible"] and contact:
        suivant["disponible"] = False
        suivant["score"] += 1
    return suivant

# test_partie.py : un second fichier.
import unittest
from etat_partie import nouvelle_partie, basculer_pause, deplacer, collecter

class PartieTests(unittest.TestCase):
    def test_collecte_unique(self):
        etat = collecter(nouvelle_partie(), True)
        etat = collecter(etat, True)
        self.assertEqual(etat["score"], 1)
        self.assertFalse(etat["disponible"])

    def test_pause_sans_mouvement_ni_collecte(self):
        etat = basculer_pause(nouvelle_partie())
        etat = deplacer(etat, 30.0, 610.0)
        etat = collecter(etat, True)
        self.assertEqual(etat["x"], 80.0)
        self.assertEqual(etat["score"], 0)
        self.assertTrue(etat["disponible"])

    def test_reprise_conserve_le_score(self):
        etat = collecter(nouvelle_partie(), True)
        etat = basculer_pause(etat)
        etat = basculer_pause(etat)
        etat = deplacer(etat, 30.0, 610.0)
        self.assertEqual(etat["x"], 110.0)
        self.assertEqual(etat["score"], 1)

    def test_nouvelle_partie_independante(self):
        ancienne = collecter(nouvelle_partie(), True)
        nouvelle = nouvelle_partie()
        self.assertEqual(ancienne["score"], 1)
        self.assertEqual(nouvelle["score"], 0)
        self.assertEqual(nouvelle["x"], 80.0)
        self.assertTrue(nouvelle["disponible"])
        self.assertFalse(nouvelle["en_pause"])

    def test_fractions_conservees(self):
        etat = nouvelle_partie()
        for tour in range(10):
            etat = deplacer(etat, 0.25, 610.0)
        self.assertEqual(etat["x"], 82.5)''',
      walkthrough:
          r'''Enregistre séparément les deux fichiers indiqués. Depuis jeu-pygame, lance .\.venv\Scripts\python.exe -m unittest regles test_partie -v : le socle doit découvrir quatre tests de collision et cinq nouveaux tests de partie, plus les variantes que tu as ajoutées auparavant. Ce nombre est une attente, pas une exécution attestée par la fiche. assertEqual vérifie une valeur précise ; range(10) fournit dix tours numérotés de zéro à neuf. Importe ensuite les quatre fonctions dans jeu.py et crée etat = nouvelle_partie() avant la boucle. Remplace les variables séparées score, disponible et en_pause par les clés de cet état, y compris dans le titre et la sauvegarde : évite deux copies concurrentes du même état. Sur P, affecte etat = basculer_pause(etat) ; à la perte de focus, impose etat["en_pause"] = True. À chaque image, calcule direction en partant de zéro, en ajoutant un pour droite et en retirant un pour gauche ; les deux flèches ensemble s'annulent. Calcule distance = direction * 180 * delta, puis appelle etat = deplacer(etat, distance, ecran.get_width() - joueur.width). etat["x"] devient la source flottante : affecte position.x depuis cette valeur puis arrondis seulement vers joueur.topleft. Calcule contact avec peut_collecter(etat["disponible"], joueur, tresor), garde avant = etat["score"], puis affecte etat = collecter(etat, contact). Demande le son seulement si le nouveau score dépasse avant ; le dessin lit etat["disponible"]. Les fonctions gèrent la pause même si elles sont appelées ; événements, tick et dessin restent actifs. Pour une nouvelle session dans la même fenêtre, termine d'abord la précédente : si sauvegarde_autorisee and etat["score"] > record, tente l'enregistrement et actualise record seulement si son retour vaut True. Affecte ensuite etat = nouvelle_partie() et resynchronise position et joueur ; le record sauvegardé reste indépendant du score remis à zéro. Enfin, place la préparation et la boucle de jeu dans main(), appelée seulement sous if __name__ == "__main__": main(). Importer etat_partie ou le jeu doit ainsi éviter d'ouvrir une fenêtre. Les tests sans fenêtre ne vérifient ni focus, ni événements réels, ni rendu, ni écoute : relance impérativement jeu.py pour ces essais.''',
      task:
          'Conserve les sorties des tests après avoir provoqué puis corrigé une attente de score erronée. Vérifie ensuite dans la vraie fenêtre : collecte unique avec son facultatif, pause sans déplacement, reprise conservant le score et nouvelle session remise à zéro. Essaie fermeture en pause, perte de focus, image absente et mode muet. Relève les versions, cas réellement exécutés et limites restantes ; aucune simulation ne remplace ces essais graphiques.',
      question:
          'Les tests de partie passent sans fenêtre. Que reste-t-il nécessaire avant de déclarer le petit jeu utilisable ?',
      answers: [
        'Supprimer la file d’événements puisqu’elle est devenue inutile.',
        'Essayer la fenêtre réelle, ses entrées, son rendu et les replis de ressources.',
        'Arrondir définitivement la position après chaque petit déplacement.',
      ],
      correct: 1,
      feedback:
          'Les fonctions vérifient des transitions et des valeurs. Les entrées du système, le focus, la fermeture et les ressources graphiques ou audio exigent encore des observations dans l’environnement réel.',
      documentTopics: [
        'python-manual-036f972dd2f881ad354c',
        'python-manual-e67912673c7aee424341',
        'python-manual-d685bce8d43537f793db',
      ],
    ),
  ],
  'roblox': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Roblox',
      language: 'Luau',
      explanation:
          r'''Roblox Studio est l'éditeur qui permet de construire une expérience Roblox. Un lieu contient des objets dans un espace 3D ; des scripts décrivent leurs comportements avec le langage Luau. Nous allons créer une balise de trésor qui change de couleur et réagit au joueur. Ce cours reprend l'éditeur, les coordonnées, les valeurs et les fonctions avant les événements. Tu peux commencer sans Lua ni autre cours terminé. Pour chaque étape, construis un petit résultat, lance Play puis arrête l'essai avant de modifier durablement le lieu. Nous travaillerons localement dans Studio : aucune publication n'est nécessaire pour apprendre à placer un objet et faire fonctionner son premier script.''',
      example: r'''print("Le laboratoire des trésors est prêt !")''',
      walkthrough:
          r'''print est une fonction Luau qui écrit un message dans la fenêtre Output de Studio. Les parenthèses contiennent une chaîne textuelle délimitée par des guillemets. Le message n'est pas encore une interface visible par le joueur : c'est un diagnostic pour la personne qui développe. Le prochain atelier créera un Script qui exécutera cette instruction. Luau n'exige pas de point-virgule en fin de ligne et nous garderons des exemples courts pour reconnaître chaque symbole progressivement.''',
      task:
          'Invente le nom de ton lieu et la phrase que son premier script annoncera.',
      question: 'Quel outil sert à construire et tester notre lieu ?',
      answers: [
        'Roblox Studio',
        'Uniquement le lecteur de vidéos.',
        'Un fichier HTML ouvert seul.',
      ],
      correct: 0,
      feedback:
          'Roblox Studio est l’éditeur du lieu et de ses scripts Luau. Son mode Play permet les premiers essais sans publier l’expérience.',
      documentTopics: [
        'Coding fundamentals',
        'Variables and objects',
        'Core curriculum',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Ouvrir Studio et lancer un premier Script',
      language: 'Luau',
      explanation:
          r'''Installe Roblox Studio depuis create.roblox.com et connecte-toi avec ton compte. Crée un projet Baseplate, qui fournit un sol plat. Ouvre Explorer et Properties depuis le menu Window ou View selon la version, puis la fenêtre Output pour voir les messages. Dans Explorer, sélectionne ServerScriptService, utilise son bouton + et ajoute un Script. Nomme-le Demarrage et remplace son contenu par l'exemple. Clique sur Play : le message doit apparaître dans Output. Stop termine la simulation. Enregistre ton lieu dans un fichier local avec File > Save to File. Le script est un objet du projet dont le texte contient les instructions à exécuter.''',
      example: r'''print("Mon premier lieu fonctionne !")''',
      walkthrough:
          r'''ServerScriptService est un service où ranger les scripts exécutés par le serveur de l'expérience. Studio simule ce serveur pendant l'essai ; le message apparaît donc dans Output côté serveur. Le nom Demarrage sert à retrouver le Script dans Explorer. Play démarre un test avec un personnage et Stop revient à l'édition. Si le message n'apparaît pas, vérifie que tu as créé un Script ordinaire, qu'il est actif et qu'Output n'est pas filtré sur une autre catégorie.''',
      task:
          'Personnalise le message, lance Play puis retrouve le Script Demarrage dans Explorer après Stop.',
      question: 'Dans quelle fenêtre lit-on le résultat de print ?',
      answers: [
        'Uniquement Properties.',
        'Output',
        'La barre d’adresse du navigateur.',
      ],
      correct: 1,
      feedback:
          'Output reçoit les messages de diagnostic et les erreurs. Explorer présente les objets ; Properties leurs réglages.',
      documentTopics: [
        'Create a project',
        'Coding fundamentals',
        'Variables and objects',
      ],
    ),
    FoundationTopic(
      id: 'espace-objets',
      title: 'Placer une balise dans le monde 3D',
      explanation:
          r'''Une Part est un objet physique simple, par exemple un bloc. Hors Play, ajoute une Part depuis l'onglet Home et nomme-la Balise dans Explorer. Dans Properties, règle Size à (4, 1, 4) et Position à (0, 3, 0). Les coordonnées X, Y et Z décrivent sa position dans le monde ; Y est la hauteur et les dimensions utilisent les unités Roblox appelées studs. Active Anchored pour que la balise reste à sa place au lieu de tomber. Garde CanCollide actif pour que le personnage puisse la toucher. Lance Play pour voir le lien entre ta construction et l'espace dans lequel le joueur se déplace.''',
      example: r'''Workspace
  Baseplate
  Balise
    Position : X = 0, Y = 3, Z = 0
    Size : X = 4, Y = 1, Z = 4
    Anchored : true''',
      walkthrough:
          r'''Le schéma est un relevé de propriétés, pas du Luau à coller dans un Script. Workspace contient les objets du monde visible. Position place le centre du bloc et Size donne ses dimensions. Anchored est un booléen : true verrouille sa participation au mouvement physique, sans le rendre invisible. Laisse de l'espace autour du point de départ pour atteindre la balise. Les changements faits pendant Play sont destinés au test ; applique tes réglages durables après Stop puis enregistre.''',
      task:
          'Déplace la balise de six studs sur X et vérifie qu’elle reste à la même hauteur.',
      question:
          'Quelle propriété empêche la balise de tomber pendant le test ?',
      answers: [
        'Son nom seulement.',
        'Size = 4 sur tous les axes.',
        'Anchored activé.',
      ],
      correct: 2,
      feedback:
          'Anchored maintient la pièce en place face à la simulation physique. Position règle son emplacement et Size ses dimensions.',
      documentTopics: [
        'BasePart : Anchored',
        'BasePart : Position',
        'BasePart : Size',
        'Create a project',
      ],
    ),
    FoundationTopic(
      id: 'valeurs',
      title: 'Compter des trésors avec les valeurs Luau',
      language: 'Luau',
      explanation:
          r'''Luau manipule des chaînes textuelles, des nombres et des booléens true ou false. local crée une variable disponible dans son contexte ; = affecte la valeur de droite au nom de gauche. Le signe + additionne des nombres. Pour assembler du texte, Luau utilise deux points successifs, .., et tostring permet de transformer explicitement un nombre en chaîne. Essaie l'exemple dans le Script Demarrage de ServerScriptService. Nous travaillons encore dans Output pour comprendre les données sans ajouter d'objet. Le même compteur pourra ensuite être conservé par le script de la balise et actualisé lors d'un événement. Aucun score de joueur permanent n'est encore créé.''',
      example: r'''local nom = "Mina"
local tresors = 2
local missionOuverte = true
tresors = tresors + 1
print(nom .. " possède " .. tostring(tresors) .. " trésors.")
print(missionOuverte)''',
      walkthrough:
          r'''nom reçoit une chaîne, tresors le nombre deux et missionOuverte un booléen. La réaffectation de tresors calcule trois. local n'est écrit que lors de la création de la variable ; la modifier utilise ensuite son nom. .. réunit les morceaux de la phrase et tostring(tresors) fournit le texte du nombre. Le second print affiche true. Contrairement au HTML ou aux coordonnées de Properties, ces lignes sont du code à placer dans un Script Luau.''',
      task:
          'Crée un aventurier avec cinq trésors, ajoute-en deux et prédis la phrase dans Output.',
      question: 'Quel opérateur assemble les textes en Luau dans cet exemple ?',
      answers: ['..', '+ dans tous les cas', '=='],
      correct: 0,
      feedback:
          '.. assemble les chaînes. + est utilisé pour les nombres et == permet de comparer deux valeurs.',
      documentTopics: [
        'Variables and objects',
        'Luau syntax by example',
        'Coding fundamentals',
      ],
    ),
    FoundationTopic(
      id: 'script-parent',
      title: 'Modifier les propriétés de l’objet qui porte le script',
      language: 'Luau',
      explanation:
          r'''Un Script peut lire son parent dans l'arbre d'Explorer. Cette relation est pratique pour programmer directement une Part : le script retrouve l'objet auquel il appartient sans chercher un nom dans tout le monde. Hors Play, ajoute un Script comme enfant de Balise avec son bouton +. Nomme-le Comportement et utilise l'exemple. Au lancement, script.Parent désignera la balise. Le point accède à ses propriétés, comme Anchored, Color et Position. Vector3 regroupe trois nombres et Color3 une couleur. Nous allons modifier ces propriétés par programme après les avoir réglées à la main. Tu peux ainsi comparer les deux façons de décrire le même résultat.''',
      example: r'''local balise = script.Parent
balise.Anchored = true
balise.Position = Vector3.new(0, 3, 0)
balise.Color = Color3.fromRGB(255, 210, 40)''',
      walkthrough:
          r'''script est l'objet Script actuellement exécuté et Parent sa propriété de parent. La variable balise conserve cette référence. Vector3.new construit une position x, y, z et fromRGB reçoit trois composantes de couleur entre zéro et deux cent cinquante-cinq : rouge, vert et bleu. Leurs parenthèses sont des appels de fonctions. Les majuscules des propriétés comptent. Place bien Comportement sous la Part Balise ; dans ServerScriptService, script.Parent désignerait le service et n'aurait pas ces propriétés de pièce.''',
      task:
          'Fais apparaître la balise à une autre position et choisis une couleur avec Color3.fromRGB.',
      question:
          'Que désigne script.Parent lorsque Comportement est enfant de Balise ?',
      answers: [
        'Toujours le joueur actuel.',
        'La Part Balise dans laquelle le Script est placé.',
        'Le dossier d’installation de Studio.',
      ],
      correct: 1,
      feedback:
          'Parent suit l’arbre d’objets. Placer le Script sous Balise permet donc de retrouver cette Part directement.',
      documentTopics: [
        'Variables and objects',
        'Parents and children',
        'BasePart : Color',
        'BasePart : Position',
      ],
    ),
    FoundationTopic(
      id: 'fonctions',
      title: 'Réutiliser une fonction pour changer la balise',
      language: 'Luau',
      explanation:
          r'''Une fonction donne un nom à des instructions qu'on veut réutiliser. local function définit une fonction locale ; les paramètres reçoivent les valeurs de l'appel et end ferme son corps. Définir cette fonction ne lance pas son travail. Nous allons écrire allumer(couleur) pour appliquer une couleur à la balise, puis faire deux appels séparés par une attente courte. task.wait laisse du temps passer sans bloquer toute l'expérience. Ce délai rend le changement observable, mais ne doit pas être remplacé par une boucle vide. Le prochain événement de clic pourra appeler la même idée de fonction au moment choisi par le joueur plutôt qu'à un moment fixe du programme.''',
      example: r'''local balise = script.Parent

local function allumer(couleur)
    balise.Color = couleur
end

allumer(Color3.fromRGB(255, 210, 40))
task.wait(1)
allumer(Color3.fromRGB(40, 180, 255))''',
      walkthrough:
          r'''allumer reçoit un objet Color3 dans son paramètre couleur. Le bloc affecte cette valeur à la propriété Color de la Part. end termine la définition ; les appels se trouvent après ce mot. Le premier choisit une teinte dorée, task.wait(1) attend environ une seconde puis le second choisit une teinte bleue. L'indentation aide à voir le corps de la fonction, même si les mots de fermeture portent sa structure en Luau. Teste avec Play en gardant la balise visible.''',
      task:
          'Ajoute un troisième changement après une seconde et prédis l’ordre des couleurs.',
      question: 'Quand les instructions de allumer sont-elles exécutées ?',
      answers: [
        'Uniquement quand on écrit le mot local.',
        'À chaque déplacement de souris, sans événement.',
        'Lors des appels allumer(...).',
      ],
      correct: 2,
      feedback:
          'Définir la fonction ne l’exécute pas. Chaque appel fournit une couleur puis lance les instructions du corps.',
      documentTopics: [
        'Functions and events',
        'Code a function',
        'Multiple parameters and arguments',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Autoriser une action avec un test et une sortie anticipée',
      language: 'Luau',
      explanation:
          r'''Un test produit un booléen true ou false. if exécute un bloc lorsque ce test est vrai ; then annonce ce bloc et end le ferme. return renvoie un résultat et termine immédiatement l'appel de la fonction. Nous allons autoriser une mission à partir de trois trésors : refuser tout de suite les nombres insuffisants rend la règle facile à lire. Remplace le Script Demarrage de ServerScriptService par l'exemple et regarde Output après Play. Nous testons encore une règle sans contact physique pour comprendre le choix avant de recevoir des événements. < signifie « inférieur à » ; == testerait une égalité et = reste une affectation.''',
      example: r'''local function peutExplorer(tresors)
    if tresors < 3 then
        return false
    end
    return true
end

print(peutExplorer(2))
print(peutExplorer(3))
print(not peutExplorer(2))''',
      walkthrough:
          r'''Avec deux trésors, le test est vrai : return false termine la fonction avant le dernier return. Avec trois, le bloc if est ignoré et return true est atteint. not inverse un booléen, donc le troisième affichage vaut true. Les mots then et end portent la structure du bloc ; l'indentation t'aide à la retrouver. Un return sans valeur sert aussi à quitter une fonction qui n'a aucun résultat à transmettre. Dans Roblox, une recherche d'objet peut renvoyer nil, c'est-à-dire une absence ; if not objet permet alors de traiter ce cas avant de lire ses propriétés.''',
      task:
          'Teste zéro, deux, trois et cinq trésors, puis explique pourquoi le seuil trois est accepté.',
      question: 'Que devient le dernier return true lors de peutExplorer(2) ?',
      answers: [
        'Il s’exécute avant le test.',
        'Il n’est pas atteint, car return false a déjà terminé l’appel.',
        'Il transforme automatiquement le nombre deux en trois.',
      ],
      correct: 1,
      feedback:
          '2 < 3 est vrai. Le premier return renvoie false et termine immédiatement cet appel ; le code situé après lui n’est pas exécuté.',
      documentTopics: [
        'Conditionals',
        'Functions and events',
        'Luau syntax by example',
      ],
    ),
    FoundationTopic(
      id: 'clic-evenement',
      title: 'Compter les clics sur la balise avec un événement',
      language: 'Luau',
      explanation:
          r'''Un événement prévient qu'une action s'est produite. Un ClickDetector placé dans une Part détecte l'activation de cette pièce et émet MouseClick. Hors Play, ajoute un ClickDetector sous Balise puis remplace son Script Comportement par l'exemple. WaitForChild retrouve cet enfant et attend sa présence au besoin. Connect relie une fonction à l'événement ; la fonction sera appelée au moment de l'action. Nous gardons un compteur dans le script serveur et affichons ses changements dans Output. Ce compteur est partagé par les activations de cette balise pendant l'essai ; il ne représente pas encore un inventaire personnel conservé entre les parties. Tu peux ainsi comprendre l'événement avant la gestion de données de joueurs.''',
      example: r'''local balise = script.Parent
local detecteur = balise:WaitForChild("ClickDetector")
local clics = 0

local function compter(joueur)
    clics = clics + 1
    print(joueur.Name .. " a activé la balise : " .. tostring(clics))
end

detecteur.MouseClick:Connect(compter)''',
      walkthrough:
          r'''Les deux-points de :WaitForChild et :Connect appellent des méthodes sur l'objet placé à gauche. MouseClick fournit le Player qui a activé la pièce ; son nom est lu avec joueur.Name. compter est transmis sans parenthèses pour être appelé plus tard. clics reste une variable du script et augmente à chaque activation. Dans Play, approche ton personnage de la balise avant de cliquer : le détecteur possède une distance maximale d'activation. Le message indique l'auteur et le nombre total de cet essai.''',
      task:
          'Active trois fois la balise et vérifie les nombres un, deux puis trois dans Output.',
      question: 'Pourquoi écrire Connect(compter) sans appeler compter() ?',
      answers: [
        'Pour fournir la fonction que l’événement appellera ensuite.',
        'Pour cacher la balise.',
        'Pour rendre clics constant.',
      ],
      correct: 0,
      feedback:
          'Connect attend une fonction de réaction. MouseClick déclenchera son appel et lui fournira le joueur au bon moment.',
      documentTopics: [
        'Functions and events',
        'Use parameters and events',
        'BasePart : Anchored code sample',
      ],
    ),
    FoundationTopic(
      id: 'contact-unique',
      title: 'Détecter un personnage et éviter les récompenses répétées',
      language: 'Luau',
      explanation:
          r'''La Part émet aussi Touched lorsqu'un contact physique se produit. Un personnage possède plusieurs pièces, donc un même passage peut produire plusieurs événements. Nous allons mémoriser si le trésor est déjà pris et ignorer les contacts qui ne viennent pas d'un personnage. Remplace Comportement par l'exemple, garde CanTouch activé et teste en marchant sur la balise dans Play. FindFirstChildOfClass cherche ici un Humanoid, le composant qui caractérise notre personnage. Un booléen suffit pour rendre cette première collecte unique dans l'essai. Cette règle est gérée dans le Script serveur ; nous ne dépendons pas d'un message de score demandé librement par un client.''',
      example: r'''local balise = script.Parent
local pris = false

local function toucher(autrePiece)
    if pris then return end
    local modele = autrePiece.Parent
    if not modele then return end
    local humain = modele:FindFirstChildOfClass("Humanoid")
    if not humain then return end
    pris = true
    balise.Color = Color3.fromRGB(80, 220, 100)
    print("Trésor collecté !")
end

balise.Touched:Connect(toucher)''',
      walkthrough:
          r'''Touched fournit l'autre pièce rencontrée. if ... then ... end choisit une action selon un test et return quitte immédiatement la fonction. not inverse le test : l'absence de modèle ou de Humanoid provoque une sortie. pris passe à true avant le changement visuel, donc les contacts suivants sont ignorés. Le point-virgule n'est pas requis. Le test reste volontairement simple pour les personnages standards ; nous n'affirmons pas traiter tous les objets ou accessoires possibles d'un jeu complet.''',
      task:
          'Collecte la balise, reviens dessus puis vérifie qu’un seul message de collecte a été produit.',
      question:
          'Quel mécanisme évite de récompenser chaque contact des différentes pièces du personnage ?',
      answers: [
        'Le choix de la couleur verte seul.',
        'Le booléen pris vérifié puis activé lors de la première collecte.',
        'La présence du fichier local sur le disque.',
      ],
      correct: 1,
      feedback:
          'Le script mémorise la première collecte avec pris. Les appels suivants quittent immédiatement la fonction et ne répètent pas la récompense.',
      documentTopics: [
        'BasePart : Touched',
        'BasePart : CanCollide code sample Fade Door',
        'Functions and events',
        'Conditionals',
      ],
    ),
    FoundationTopic(
      id: 'attente-bornee',
      title: 'Arrêter une attente et diagnostiquer un objet mal configuré',
      language: 'Luau',
      explanation:
          r'''Un événement ne peut être connecté que si son objet existe et possède le bon type. Dans le lieu Baseplate, reprends la Part Balise avec un Script Comportement et un enfant ClickDetector. Remplace uniquement Comportement par cet exemple puis lance Play. WaitForChild peut attendre indéfiniment si le nom est faux ; son second argument limite ici l'attente à deux secondes et peut fournir nil si aucun enfant n'arrive. Le script distingue donc un parent mal placé, un enfant absent et un objet du mauvais type. warn écrit un diagnostic dans Output et return arrête le script avant de lire une propriété inexistante. Un nom semblable ne transforme pas un Folder en ClickDetector.''',
      example: r'''local balise = script.Parent
if not balise:IsA("BasePart") then
    warn("Place Comportement dans la Part Balise.")
    return
end

local detecteur = balise:WaitForChild("ClickDetector", 2)
if not detecteur then
    warn("ClickDetector absent après deux secondes dans Balise.")
    return
end
if not detecteur:IsA("ClickDetector") then
    warn("L'enfant ClickDetector doit être un vrai ClickDetector.")
    return
end

local clics = 0
detecteur.MouseClick:Connect(function(joueur)
    clics = clics + 1
    print(joueur.Name .. " : " .. tostring(clics) .. " clics")
end)''',
      walkthrough:
          r'''IsA vérifie une classe compatible, pas le nom donné à l'objet. Le premier test évite de chercher un détecteur dans ServerScriptService si le Script y a été rangé par erreur. Le deuxième traite nil et le troisième garantit l'événement MouseClick. function(joueur) ... end définit ici une fonction sans nom transmise à Connect ; elle n'est appelée qu'à l'activation et reçoit le Player. Avec le bon montage, trois clics proches de la balise affichent les comptes un, deux puis trois. Après Stop, renomme le détecteur en Detecteur puis relance : le diagnostic d'absence doit arriver après l'attente. Pour le mauvais type, déplace le vrai détecteur ailleurs et place sous Balise un Folder nommé ClickDetector ; le message de type doit apparaître. Restaure ensuite l'objet correct, sans doublon de nom, et relance le test.''',
      task:
          'Vérifie les cas correct, absent, mal typé et Script sous le mauvais parent. Pour chacun, note le message réellement lu dans Output puis corrige hors Play et retrouve un compteur fonctionnel.',
      question:
          'WaitForChild trouve un Folder nommé ClickDetector. Quel contrôle permet d’éviter de lire son événement MouseClick inexistant ?',
      answers: [
        'Le nom ClickDetector suffit toujours.',
        'Le délai de deux secondes change automatiquement sa classe.',
        'Le test IsA("ClickDetector") refuse cet objet avant la connexion.',
      ],
      correct: 2,
      feedback:
          'Le délai contrôle une absence, alors que IsA contrôle le type de l’objet trouvé. Les deux vérifications traitent des défauts différents et rendent leur diagnostic explicite.',
      documentTopics: [
        'https://create.roblox.com/docs/reference/engine/classes/Instance#WaitForChild',
        'https://raw.githubusercontent.com/Roblox/creator-docs/main/content/en-us/reference/engine/classes/Instance.yaml',
      ],
    ),
  ],
  'arduino': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Arduino',
      explanation:
          r'''Arduino associe des cartes électroniques et des outils pour programmer leur comportement. Une carte exécute des instructions de manière répétée et peut lire des entrées, comme un bouton, puis agir sur des sorties, comme une LED. Tu vas allumer la LED intégrée, observer des messages et ajouter un bouton. Ce cours reprend le rôle du programme, les valeurs et les fonctions utilisées dans les sketches Arduino, écrits en C++. Aucune expérience électronique ou programmation n'est nécessaire. Commence avec la LED déjà sur la carte pour obtenir un résultat sans circuit compliqué. Observe un changement à la fois et garde le lien entre la ligne de code, la broche et le résultat physique.''',
      example: r'''Ordinateur → écrit et téléverse le programme
Carte Arduino → exécute les instructions
Bouton → entrée lue par la carte
LED intégrée → sortie commandée par la carte''',
      walkthrough:
          r'''Le schéma présente des rôles et n'est pas du code à exécuter. Téléverser signifie transférer le programme dans la mémoire de la carte. Une fois alimentée, elle peut le relancer sans que l'éditeur reste ouvert. Une broche est un point de connexion dont le programme peut lire ou commander l'état. La LED intégrée évite un premier montage externe. Le prochain atelier choisira une carte précise, son port USB et la méthode pour lui envoyer un petit programme.''',
      task:
          'Imagine un signal lumineux pour annoncer une mission : une lumière fixe ou un clignotement bien reconnaissable.',
      question: 'Où le sketch téléversé s’exécute-t-il ?',
      answers: [
        'Uniquement dans le navigateur.',
        'Dans le câble sans carte.',
        'Sur la carte Arduino alimentée.',
      ],
      correct: 2,
      feedback:
          'L’ordinateur prépare et envoie le programme. La carte l’exécute ensuite lorsqu’elle est alimentée.',
      documentTopics: [
        'Blink',
        'Hardware Required',
        'Code',
        'Input Pullup Serial',
      ],
    ),
    FoundationTopic(
      id: 'environnement',
      title: 'Installer Arduino IDE et téléverser sur une Uno',
      language: 'C++',
      explanation:
          r'''Pour cet atelier, prends une Arduino Uno R3 et un câble USB capable de transporter des données. Installe Arduino IDE 2 depuis arduino.cc et branche la carte. Dans le sélecteur de carte ou Tools > Board, choisis Arduino AVR Boards > Arduino Uno ; installe ce paquet avec Boards Manager s'il manque. Sélectionne aussi le port apparu au branchement dans Tools > Port. Crée un nouveau sketch, remplace son contenu par l'exemple et enregistre-le sous Balise. Verify compile le code et Upload l'envoie à la carte. La LED marquée L doit rester allumée. Le prochain chapitre expliquera chaque fonction ; ce premier résultat confirme le bon choix de carte et de port.''',
      example: r'''void setup() {
  pinMode(LED_BUILTIN, OUTPUT);
  digitalWrite(LED_BUILTIN, HIGH);
}

void loop() {
}''',
      walkthrough:
          r'''setup est appelé une fois au démarrage ; loop sera répété ensuite, même vide. pinMode choisit le rôle de la broche : OUTPUT signifie sortie. LED_BUILTIN est un nom fourni pour la LED de la carte et évite de recopier son numéro. digitalWrite lui donne HIGH, l'état logique haut qui allume ici la LED. Les accolades regroupent les instructions et les points-virgules les terminent. Une erreur de port empêche le téléversement même si la compilation a réussi.''',
      task:
          'Téléverse le programme, repère la LED L et distingue les boutons Verify et Upload dans l’IDE.',
      question:
          'Quel bouton envoie réellement le programme compilé sur la carte ?',
      answers: [
        'Upload',
        'Verify uniquement',
        'Le nom du sketch dans l’onglet',
      ],
      correct: 0,
      feedback:
          'Verify vérifie la compilation. Upload compile au besoin puis transfère le programme vers la carte sélectionnée sur le port choisi.',
      documentTopics: [
        'Blink',
        'Hardware Required',
        'Code',
        'Premiers programmes Arduino',
      ],
    ),
    FoundationTopic(
      id: 'cycle-fonctions',
      title: 'Comprendre setup, loop et les blocs d’instructions',
      language: 'C++',
      explanation:
          r'''Un sketch Arduino possède deux fonctions de départ. setup s'exécute une fois après un démarrage ou une réinitialisation ; loop est ensuite appelée encore et encore. Une fonction regroupe des instructions sous un nom et void annonce qu'elle ne renvoie pas de résultat. Les parenthèses contiennent ses paramètres ou arguments et les accolades délimitent son corps. Nous allons préparer une sortie une fois, puis lui demander un état de façon répétée. Le fait d'écrire HIGH à chaque passage n'ajoute pas de lumière supplémentaire : cela maintient l'état demandé. Cette séparation entre préparation et travail répété aide à comprendre le futur clignotement ainsi que les lectures de boutons.''',
      example: r'''void setup() {
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  digitalWrite(LED_BUILTIN, HIGH);
}''',
      walkthrough:
          r'''pinMode reçoit deux arguments séparés par une virgule : la broche et son mode. digitalWrite reçoit la broche et l'état à lui donner. Ces outils sont fournis par l'environnement Arduino ; nous n'avons pas à les redéfinir. LED_BUILTIN et OUTPUT sont des constantes aux significations prévues. La préparation reste hors de la répétition, dans setup. Le programme revient automatiquement à loop après sa fin ; il ne faut pas appeler loop depuis elle-même pour répéter les instructions.''',
      task:
          'Remplace HIGH par LOW et vérifie l’état de la LED après un nouveau téléversement.',
      question:
          'Quelle fonction Arduino est exécutée de façon répétée après la préparation ?',
      answers: ['setup uniquement.', 'loop', 'pinMode sous forme de fichier.'],
      correct: 1,
      feedback:
          'setup prépare une seule fois le fonctionnement. L’environnement Arduino rappelle ensuite loop en continu.',
      documentTopics: ['Blink : Code', 'Input Pullup Serial : Code'],
    ),
    FoundationTopic(
      id: 'clignotement',
      title: 'Créer un clignotement avec une durée visible',
      language: 'C++',
      explanation:
          r'''Pour voir une alternance, il faut laisser du temps entre l'allumage et l'extinction. delay suspend la progression du sketch pendant un nombre de millisecondes ; mille millisecondes correspondent à une seconde. Nous allons allumer la LED pendant une demi-seconde puis l'éteindre pendant une demi-seconde. loop recommence ensuite cette séquence. Le cycle complet dure donc environ une seconde. Ce résultat simple relie une succession d'instructions à un phénomène physique observable. Le délai bloque notre suite d'instructions, ce qui convient à ce premier essai ; plus tard, nous apprendrons à surveiller le temps avec millis pour continuer à lire des entrées pendant l'attente.''',
      example: r'''void setup() {
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  digitalWrite(LED_BUILTIN, HIGH);
  delay(500);
  digitalWrite(LED_BUILTIN, LOW);
  delay(500);
}''',
      walkthrough:
          r'''La carte exécute les lignes dans l'ordre. HIGH allume la LED puis delay(500) conserve cette situation une demi-seconde. LOW l'éteint et le second délai rend aussi l'extinction visible. Les parenthèses fournissent la durée à delay. À la fin de loop, le système recommence au premier digitalWrite. Si tu retires le délai d'extinction, la LED restera presque toujours allumée parce que LOW sera immédiatement suivi d'un nouveau HIGH.''',
      task:
          'Crée un signal avec un éclair de cent millisecondes suivi de neuf cents millisecondes d’extinction.',
      question:
          'Combien dure approximativement un cycle avec deux delay(500) ?',
      answers: [
        'Une demi-milliseconde.',
        'Cinq cents secondes.',
        'Une seconde.',
      ],
      correct: 2,
      feedback:
          'Les deux attentes s’additionnent : cinq cents millisecondes plus cinq cents font mille millisecondes, donc une seconde.',
      documentTopics: ['Blink', 'Code', 'BlinkWithoutDelay'],
    ),
    FoundationTopic(
      id: 'variables-fonction',
      title: 'Nommer une durée et réutiliser un signal',
      language: 'C++',
      explanation:
          r'''Une variable donne un nom à une valeur. int représente un entier et const indique que cette valeur ne sera pas réaffectée. Une fonction personnalisée évite de recopier une même suite d'instructions ; ses paramètres reçoivent les valeurs de chaque appel. Nous allons créer signaler pour produire un éclair de durée choisie, puis l'appeler deux fois avec des durées différentes. Définir la fonction ne lance pas son travail : l'appel avec des parenthèses le déclenche. Les nombres représentent ici des millisecondes. Donner un nom à la durée courte rend le code plus clair et permet de modifier le rythme du signal à un seul endroit.''',
      example: r'''const int dureeCourte = 150;

void signaler(int duree) {
  digitalWrite(LED_BUILTIN, HIGH);
  delay(duree);
  digitalWrite(LED_BUILTIN, LOW);
  delay(300);
}

void setup() {
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  signaler(dureeCourte);
  signaler(600);
  delay(1000);
}''',
      walkthrough:
          r'''dureeCourte vaut cent cinquante et reste constante. signaler reçoit un entier dans son paramètre duree ; delay utilise cette valeur pour l'allumage. Le premier appel transmet dureeCourte et le second six cents. La fonction revient à loop après son travail car son résultat est void. L'attente de trois cents millisecondes à l'intérieur rend les deux éclairs distincts, puis la pause finale sépare les groupes. Les accolades et l'indentation montrent quelles instructions appartiennent à chaque fonction.''',
      task:
          'Compose ton signal avec deux éclairs courts puis un long, en réutilisant signaler trois fois.',
      question: 'Quel rôle joue duree dans void signaler(int duree) ?',
      answers: [
        'Un paramètre qui reçoit la durée fournie à l’appel.',
        'Le nom du port USB.',
        'Un état logique toujours égal à HIGH.',
      ],
      correct: 0,
      feedback:
          'duree est un paramètre entier local à l’appel. La même fonction peut donc produire des éclairs de longueurs différentes.',
      documentTopics: [
        'Blink : Code',
        'Règles du langage Arduino : fonctions et variables',
        'Input Pullup Serial : int datatype',
      ],
    ),
    FoundationTopic(
      id: 'serie',
      title: 'Observer un compteur avec le moniteur série',
      language: 'C++',
      explanation:
          r'''Un résultat n'est pas toujours visible sur une LED. La communication série permet à la carte d'envoyer du texte à l'ordinateur par USB. Serial.begin prépare cette communication avec une vitesse donnée et Serial.println écrit une valeur suivie d'un retour à la ligne. Nous allons afficher le nombre de passages d'une boucle ralentie à une seconde. Téléverse le programme puis ouvre Serial Monitor dans l'IDE et choisis 9600 bauds, la même valeur que dans le code. Tu obtiens un outil d'observation pour les prochains boutons et capteurs. Un moniteur mal réglé peut afficher des caractères incompréhensibles ; commence donc par vérifier cette vitesse commune.''',
      example: r'''int passages = 0;

void setup() {
  Serial.begin(9600);
}

void loop() {
  passages = passages + 1;
  Serial.println(passages);
  delay(1000);
}''',
      walkthrough:
          r'''passages est créé avant setup et conserve sa valeur entre les appels de loop. + ajoute une unité et = remplace le compteur par ce résultat. Serial est l'objet de communication et le point accède à ses méthodes. begin fixe la vitesse à neuf mille six cents bauds ; println affiche ici un entier que l'outil transforme en texte. La pause rend les lignes faciles à lire. Ce petit compteur d'essai utilise int et n'est pas conçu pour compter indéfiniment sans dépasser sa capacité.''',
      task:
          'Observe cinq lignes, puis appuie sur Reset sur la carte et retrouve le redémarrage du compteur.',
      question:
          'Quel réglage du moniteur doit correspondre à Serial.begin(9600) ?',
      answers: [
        'La couleur du fond.',
        'La vitesse de 9600 bauds.',
        'Le nom du sketch uniquement.',
      ],
      correct: 1,
      feedback:
          'La carte et le moniteur doivent utiliser une vitesse compatible. Le code choisit ici 9600, donc le moniteur doit être réglé sur cette même valeur.',
      documentTopics: [
        'Input Pullup Serial',
        'serial communication',
        'Serial.begin',
        'Serial.println',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Lire un booléen et choisir un bloc C++',
      language: 'C++',
      explanation:
          r'''Avant de relier une condition à un bouton, essayons-la avec une valeur connue. bool représente vrai ou faux, écrits true et false. Une comparaison comme points >= 3 produit un booléen ; >= signifie « supérieur ou égal ». if exécute son bloc si le test est vrai et else choisit l'autre bloc sinon. Le signe = affecte une valeur, alors que == comparerait deux valeurs. Téléverse cet exemple puis ouvre le moniteur série à 9600 bauds. Le choix se fait une seule fois dans setup ; loop reste vide. Ce résultat permet de comprendre le test indépendamment du câblage que nous ajouterons à l'étape suivante.''',
      example: r'''void setup() {
  Serial.begin(9600);
  int points = 3;
  bool autorise = points >= 3;
  if (autorise) {
    Serial.println("Mission ouverte");
  } else {
    Serial.println("Cherche encore un indice");
  }
}

void loop() {
}''',
      walkthrough:
          r'''points vaut trois et le test 3 >= 3 est vrai. autorise contient donc true et seul le message « Mission ouverte » est envoyé. Les parenthèses entourent le test de if et les accolades regroupent les instructions du bloc. Les guillemets délimitent le texte ; les points-virgules terminent les instructions simples. Modifie points à deux et téléverse à nouveau pour obtenir l'autre message. Si le moniteur a été ouvert après l'envoi de la ligne, appuie sur Reset pour relancer setup tout en le gardant ouvert.''',
      task:
          'Observe le résultat avec deux puis trois points et explique pourquoi exactement un message est envoyé à chaque démarrage.',
      question: 'Que contient autorise lorsque points vaut exactement trois ?',
      answers: [
        'false, car le seuil serait exclu.',
        'Le texte Mission ouverte.',
        'true, car >= inclut le seuil trois.',
      ],
      correct: 2,
      feedback:
          'Le test 3 >= 3 est vrai. autorise reçoit un booléen, pas le texte du message ; if choisit ensuite le bloc qui envoie la phrase au moniteur série.',
      documentTopics: [
        'Input Pullup Serial : Code',
        'Règles du langage Arduino : if',
        'Règles du langage Arduino : boolean',
      ],
    ),
    FoundationTopic(
      id: 'bouton',
      title: 'Lire un bouton avec la résistance interne',
      language: 'C++',
      explanation:
          r'''Une entrée numérique lit un état HIGH ou LOW. Sur notre Uno R3, HIGH correspond à un niveau proche de 5 V, LOW à un niveau proche de 0 V et GND est la référence commune de 0 V. Utilise un bouton qui relie la broche 2 à GND lorsqu'on l'enfonce. Débranche l'USB pendant le câblage et relie deux contacts ouverts au repos, fermés à l'appui ; certaines pattes d'un bouton à quatre pattes sont déjà reliées. INPUT_PULLUP active une résistance interne qui maintient HIGH au repos. L'appui vers GND donne LOW. Nous allons allumer la LED intégrée pendant cet appui et afficher l'état reçu, avec le if déjà étudié.''',
      example: r'''const int bouton = 2;

void setup() {
  pinMode(bouton, INPUT_PULLUP);
  pinMode(LED_BUILTIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int etat = digitalRead(bouton);
  if (etat == LOW) {
    digitalWrite(LED_BUILTIN, HIGH);
  } else {
    digitalWrite(LED_BUILTIN, LOW);
  }
  Serial.println(etat);
  delay(50);
}''',
      walkthrough:
          r'''digitalRead reçoit le numéro de broche et renvoie son état logique. == compare cet état à LOW ; ce symbole est différent de l'affectation =. if exécute le bloc d'allumage lorsque le bouton est enfoncé et else le bloc d'extinction sinon. La résistance interne évite une entrée laissée sans état défini au repos. Les valeurs de diagnostic apparaissent toutes les cinquante millisecondes. Cet essai suit un état maintenu ; compter des appuis demanderait ensuite de reconnaître les changements et de traiter les rebonds du bouton.''',
      task:
          'Maintiens le bouton enfoncé, observe la LED et compare la valeur du moniteur avec celle du repos.',
      question:
          'Quel état lit la broche 2 lorsque le bouton la relie à GND dans ce montage ?',
      answers: ['Toujours HIGH.', 'Un texte égal à bouton.', 'LOW'],
      correct: 2,
      feedback:
          'Avec INPUT_PULLUP, le repos est HIGH et l’appui vers GND donne LOW. La condition compare donc explicitement etat à LOW pour reconnaître l’appui.',
      documentTopics: ['Input Pullup Serial', 'Circuit', 'Code', 'digitalRead'],
    ),
    FoundationTopic(
      id: 'temps-sans-blocage',
      title: 'Clignoter en surveillant le temps avec millis',
      language: 'C++',
      explanation:
          r'''delay est simple, mais il suspend le travail de notre loop pendant l'attente. millis donne le temps écoulé depuis le démarrage en millisecondes et permet de décider si une durée est passée sans attendre sur place. Nous allons mémoriser le dernier changement puis inverser l'état de la LED chaque demi-seconde. Entre ces changements, loop peut continuer d'autres tâches, comme lire un bouton. Le type unsigned long convient au compteur de temps fourni par millis. Comparer la différence entre deux instants est la forme habituelle pour cet usage, y compris lorsque le compteur revient à zéro après sa longue durée de fonctionnement. Aucun délai bloquant n'est nécessaire dans cette version.''',
      example: r'''const unsigned long intervalle = 500;
unsigned long precedent = 0;
bool allumee = false;

void setup() {
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  unsigned long maintenant = millis();
  if (maintenant - precedent >= intervalle) {
    precedent = maintenant;
    allumee = !allumee;
    digitalWrite(LED_BUILTIN, allumee ? HIGH : LOW);
  }
}''',
      walkthrough:
          r'''maintenant reçoit l'instant courant ; precedent conserve celui du dernier changement. Leur différence représente le temps écoulé et >= teste si l'intervalle est atteint. bool stocke vrai ou faux et ! inverse cette valeur. La forme test ? A : B choisit HIGH quand allumee est vrai et LOW sinon. Le corps de loop termine rapidement puis recommence. intervalle et precedent utilisent le même type non signé pour calculer correctement leur différence dans cette technique de mesure.''',
      task:
          'Remplace l’intervalle par mille millisecondes et explique pourquoi loop reste disponible entre les changements.',
      question: 'Qu’est-ce qui remplace ici l’attente de delay ?',
      answers: [
        'Un test du temps écoulé depuis le dernier changement.',
        'Une boucle vide qui ne termine jamais.',
        'Le nom du fichier du sketch.',
      ],
      correct: 0,
      feedback:
          'Le programme consulte millis et compare une durée. Il n’attend pas sur place ; loop peut donc continuer à traiter d’autres tâches entre deux changements de LED.',
      documentTopics: [
        'BlinkWithoutDelay',
        'Blink : See Also',
        'Règles du langage Arduino : millis',
      ],
    ),
    FoundationTopic(
      id: 'appui-stable',
      title: 'Compter un appui stable sans compter le maintien ni les rebonds',
      language: 'C++',
      explanation:
          r'''Lire LOW à chaque passage de loop ne compte pas des appuis : un maintien produit des milliers de lectures. Un bouton mécanique peut aussi rebondir et changer plusieurs fois très vite au cours d'un appui. Reprends la Uno R3 et le montage appris : bouton entre la broche 2 et GND, avec INPUT_PULLUP. Débranche l'USB pour toute modification du câblage. Remplace Balise/Balise.ino par ce sketch complet puis utilise Verify et Upload dans Arduino IDE. Nous attendons cinquante millisecondes sans changement avant de retenir un nouvel état, et nous comptons seulement sa transition vers LOW. millis permet ce délai de stabilité sans bloquer loop avec delay.''',
      example: r'''const int bouton = 2;
const unsigned long stabilite = 50;
int dernierLu = HIGH;
int etatStable = HIGH;
unsigned long dernierChangement = 0;
unsigned long appuis = 0;

void setup() {
  pinMode(bouton, INPUT_PULLUP);
  pinMode(LED_BUILTIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int lu = digitalRead(bouton);
  unsigned long maintenant = millis();
  if (lu != dernierLu) {
    dernierChangement = maintenant;
  }
  if (maintenant - dernierChangement >= stabilite && lu != etatStable) {
    etatStable = lu;
    if (etatStable == LOW) {
      appuis = appuis + 1;
      Serial.println(appuis);
    }
  }
  digitalWrite(LED_BUILTIN, etatStable == LOW ? HIGH : LOW);
  dernierLu = lu;
}''',
      walkthrough:
          r'''dernierLu conserve la lecture brute précédente, et etatStable la valeur déjà acceptée : ce sont deux mémoires différentes. != signifie « différent » ; chaque changement brut remet le chronomètre de stabilité à l'instant courant. && exige à la fois le délai atteint et un état différent de celui déjà retenu. Une fois ce nouvel état accepté, seul LOW augmente appuis : maintenir le bouton ne change plus etatStable et ne recompte rien. Le relâchement stable revient à HIGH sans incrémenter. Le ternaire de digitalWrite suit l'état accepté, donc la LED peut réagir avec environ cinquante millisecondes de retard. Ouvre le moniteur série à 9600 bauds. Avec le bouton relâché au démarrage, un appui maintenu donne une ligne 1, puis un relâchement et un autre appui donnent 2. Une impulsion plus courte que le seuil peut volontairement être ignorée.''',
      task:
          'Maintiens un appui deux secondes : une seule ligne doit apparaître. Relâche plus de cinquante millisecondes puis appuie trois fois lentement et vérifie les nombres suivants. Compare ensuite des pressions très courtes et note la limite de ce filtre, sans prétendre mesurer tous les rebonds au moniteur.',
      question:
          'Pourquoi un bouton maintenu à LOW ne fait-il pas augmenter appuis à chaque tour ?',
      answers: [
        'Parce qu’après l’acceptation, lu et etatStable sont égaux et la condition de transition devient fausse.',
        'Parce que millis arrête automatiquement loop pendant deux secondes.',
        'Parce que INPUT_PULLUP transforme tous les LOW en HIGH.',
      ],
      correct: 0,
      feedback:
          'Le programme compte un changement stable vers LOW, pas toutes les lectures LOW. Le suivi séparé de la lecture brute et de l’état accepté filtre aussi les changements trop rapprochés ; ce seuil reste un compromis à essayer avec le bouton réel.',
      documentTopics: [
        'https://raw.githubusercontent.com/arduino/arduino-examples/main/examples/02.Digital/Debounce/Debounce.ino',
      ],
    ),
  ],
};
