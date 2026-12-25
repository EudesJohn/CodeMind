part of '../catalog.dart';

const _webBrowserAccelerationLessons = <String, List<Lesson>>{
  'html': [
    Lesson(
      id: r'''html-deep-accel-responsive-selection''',
      title: r'''Distinguer le cadrage demandé de la résolution observée''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''Une image a une ressource, des dimensions en pixels et une taille affichée. Les pixels CSS mesurent sa place dans la page ; la densité DPR indique combien de pixels du dispositif correspondent à une unité CSS. picture choisit ici un cadrage : à 600 pixels de viewport ou moins, la source portrait est la première condition vraie ; à 601 pixels, le img final fournit paysage. alt reste sur img et décrit l’information commune. Les trois variantes vue montrent la même scène : srcset donne leur largeur réelle avec w, sans unité px, et sizes annonce la largeur prévue de l’emplacement, ici 280 ou 480 pixels CSS. La règle CSS fixe effectivement cette largeur ; sizes seul ne met pas l’image en page. Le navigateur choisit la résolution selon son environnement, notamment densité et ressources disponibles. Ce choix se constate avec currentSrc et Réseau ; la présence de srcset dans le DOM ne prouve pas qu’un fichier existe ou a été chargé. Un changement de fenêtre peut conserver une image déjà en cache. Nous ouvrons donc un contexte neuf pour chaque largeur et densité et relevons les réponses HTTP. La sélection d’un candidat précis est une observation de ce navigateur, pas une garantie générale de tous les navigateurs. Les images de référence ont des dimensions réelles et une alternative commune même quand la ressource est bloquée.''',
      example: r'''<!doctype html>
<html lang="fr"><head>
  <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Choisir les images — laboratoire HTML</title><link rel="stylesheet" href="/base.css">
  <style>.resolution { width: 280px; max-width: 100%; height: auto; } .art { width: min(100%,480px); height:auto; } @media (min-width:601px) { .resolution { width:480px; } }</style>
</head><body><main>
  <h1>Même information, plusieurs ressources</h1>
  <figure>
    <picture>
      <source media="(max-width: 600px)" srcset="/assets/portrait.png">
      <img class="art" id="art" src="/assets/paysage.png" width="640" height="360" alt="Une tour rouge entre deux arbres verts">
    </picture>
    <figcaption>Le cadrage étroit garde la tour au centre ; il change la composition.</figcaption>
  </figure>
  <figure>
    <img class="resolution" id="resolution" src="/assets/vue-640.png"
      srcset="/assets/vue-320.png 320w, /assets/vue-640.png 640w, /assets/vue-960.png 960w"
      sizes="(max-width: 600px) 280px, 480px" width="640" height="360"
      alt="Une tour rouge entre deux arbres verts">
    <figcaption>Ces trois fichiers montrent la même composition ; leur quantité de pixels change.</figcaption>
  </figure>
  <p><a href="/">Retour aux expériences</a></p>
</main></body></html>
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /images.html avec des contextes neufs à 600 puis 601 pixels, densité 1. Relève le cadrage, currentSrc, largeur affichée et statut HTTP de chaque image. Recommence à 400 pixels, densité 2, puis compare les variantes de résolution avec le même essai à densité 1. Bloque une URL dans Réseau et actualise : relève l’échec et retrouve le texte alternatif. Ne change aucun descripteur w pour faire croire à une image plus grande. Garde un tableau de ce qui est imposé par media et de ce qui est observé pour srcset.''',
      question:
          r'''sizes="480px" impose-t-il à lui seul une largeur affichée de 480 pixels ?''',
      explanation:
          r'''La place annoncée au sélecteur de ressources doit correspondre au CSS. picture choisit le cadrage suivant media ; srcset propose des résolutions dont on mesure le choix réel.''',
      independentPractice:
          r'''Crée une fiche de lieu avec tes propres cadrages et trois fichiers de tailles connues. Écris d’abord l’information que chaque cadrage doit conserver. Remets les fichiers, la table largeur/DPR/currentSrc/statut et un diagnostic de ressource absente, sans présenter le résultat d’un autre navigateur comme observé.''',
      typeChecks: r'''''',
      codeLanguage: r'''HTML''',
      answers: [
        r'''Oui, cet attribut remplace la mise en page CSS.''',
        r'''Non : il décrit l’emplacement pour le choix de ressource, dont la taille affichée dépend de la mise en page.''',
        r'''Non : il supprime toujours les images.''',
      ],
      objectives: [
        r'''Distinguer le cadrage demandé de la résolution observée''',
      ],
      documentTopics: [
        r'''mdn-html-77cb7e3db709a05742a8''',
        r'''mdn-html-cead6dc377e706f22113''',
        r'''mdn-html-3e507f10608cee3e7052''',
      ],
      correct: 1,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''Un attribut est un couple nom/valeur dans une balise. src contient une URL ; un chemin commençant par / vise la racine du serveur. img porte l’alternative, picture enveloppe les source puis img. La condition max-width compare la largeur de la zone d’affichage, pas celle du fichier. Un fichier 640w a réellement 640 pixels de largeur. width/height indiquent des dimensions de référence ; la feuille adapte la taille affichée. currentSrc est la propriété de l’image qui donne son URL choisie ; naturalWidth nul après erreur indique que le décodage n’a pas fourni d’image.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''À 600 pixels, cadrage portrait ; à 601 pixels, paysage. Largeur affichée de la seconde image 280 puis 480 pixels. Les candidats réellement chargés appartiennent au srcset déclaré et répondent 200 ; fichier bloqué : naturalWidth 0 et alt conservé. Le nom du candidat selon DPR est à relever, sans seuil universel inventé. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''html-deep-accel-defer-module-order''',
      title:
          r'''Observer le DOM et les dépendances avant le premier script utile''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''Le navigateur analyse le texte HTML pour construire un arbre d’éléments, le DOM. Un script classique externe sans async ni defer peut interrompre cette analyse pour être récupéré et exécuté. defer permet la récupération pendant l’analyse et reporte l’exécution après celle-ci ; plusieurs scripts classiques defer s’exécutent dans l’ordre du document. DOMContentLoaded attend leur chargement et leur évaluation, mais n’est pas un signal de fin de toutes les images. Dans la référence, premier.js est retardé de 180 ms par le support : second.js peut être disponible plus tôt, mais il lit quand même la valeur 42 préparée par le premier. Le paragraphe écrit après les scripts existe déjà au moment où ils s’exécutent. async autorise une exécution dès disponibilité et ne fournit pas cet ordre de dépendance : le combiner à defer ne conserve pas les deux contrats. defer sur un script classique sans src n’a pas cet effet. Une autre page charge un module : import désigne explicitement la valeur exportée par valeur.js ; les déclarations du module restent dans sa portée et ne deviennent pas des propriétés de window. Les modules sans async sont différés par défaut. On sert leurs fichiers par HTTP avec un type JavaScript ; les URL, erreurs de chargement et règles d’origine gardent leur rôle. Le petit journal fourni observe ces contrats ; apprendre à implémenter un serveur n’est pas demandé au cours HTML.''',
      example: r'''<!doctype html>
<html lang="fr"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Ordre des scripts différés</title><link rel="stylesheet" href="/base.css">
<script src="/scripts/journal.js"></script>
<script defer src="/scripts/premier.js?delay=180"></script>
<script defer src="/scripts/second.js"></script>
</head><body><main><h1>Observer le DOM et les dépendances</h1>
<p id="cible">Ce paragraphe est écrit après les balises script.</p>
<ol id="journal"></ol><p><a href="/">Retour aux expériences</a></p></main></body></html>
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /defer.html. Prédis le journal avant de le lire : premier voit-il #cible ? second trouve-t-il 42 ? DOMContentLoaded est-il avant ou après ? Dans Réseau, relève que premier est retardé sans inverser l’ordre d’exécution. Ouvre /module.html, vérifie module:42:DOM=true puis DOMContentLoaded ; dans Console, typeof window.valeurPrivee donne undefined. Conserve les fichiers séparés. Dans une copie, compare un script classique placé dans head sans defer ; note que la présence future du DOM n’est plus garantie.''',
      question:
          r'''second.js dépend du premier. Quel contrat des scripts classiques defer rend cet exemple correct ?''',
      explanation:
          r'''L’ordre de récupération et l’ordre d’exécution sont distincts. Le retard du premier fichier ne retire pas la dépendance ; l’ordre defer la respecte.''',
      independentPractice:
          r'''Construis une page avec deux scripts : le premier prépare un intitulé, le second le place dans un paragraphe situé plus bas. Remets une chronologie prévue puis observée et une version module utilisant un export/import explicite. Relève séparément un fichier absent sans transformer cet échec en sortie normale.''',
      typeChecks: r'''''',
      codeLanguage: r'''HTML''',
      answers: [
        r'''Leur ordre dans le document est préservé et ils s’exécutent après l’analyse HTML.''',
        r'''Le fichier le plus petit gagne toujours.''',
        r'''DOMContentLoaded attend obligatoirement toutes les images de la page.''',
      ],
      objectives: [
        r'''Observer le DOM et les dépendances avant le premier script utile''',
      ],
      documentTopics: [
        r'''mdn-html-24654b490b9e474172fe''',
        r'''mdn-html-37c8dea06bdb2cac3f61''',
      ],
      correct: 0,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''JavaScript relie ici de petites observations au document. const nomme une valeur ; function définit une action ; document.getElementById recherche un élément par son id ; Boolean indique si cet élément existe. Un tableau garde plusieurs textes et push ajoute une entrée. addEventListener reçoit une fonction à appeler quand l’événement arrive. export rend une valeur disponible au module importeur ; import { nombre } la reçoit par son nom. window désigne l’objet global de la page ; la propriété window.nombreFourni est volontairement partagée entre les deux scripts classiques. Le journal fourni construit des li et écrit textContent, sans interpréter le texte comme du HTML.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''Journal defer exact : premier:DOM=true, second:42, DOMContentLoaded. Journal module exact : module:42:DOM=true, DOMContentLoaded ; typeof window.valeurPrivee vaut undefined. La variante async n’a aucun ordre garanti et n’est pas déclarée exécutée par ces deux essais. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fichier complémentaire : journal.js''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r''''use strict';
window.experiences = [];
window.noter = function (text) {
  window.experiences.push(text);
  const journal = document.getElementById('journal');
  if (journal) {
    journal.replaceChildren(...window.experiences.map(value => {
      const item = document.createElement('li'); item.textContent = value; return item;
    }));
  }
};
document.addEventListener('DOMContentLoaded', () => window.noter('DOMContentLoaded'));
''',
        ),
        LessonSection(
          r'''Fichier complémentaire : premier.js''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''window.nombreFourni = 42;
window.noter('premier:DOM=' + Boolean(document.getElementById('cible')));
''',
        ),
        LessonSection(
          r'''Fichier complémentaire : second.js''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''window.noter('second:' + String(window.nombreFourni));
''',
        ),
        LessonSection(
          r'''Fichier complémentaire : module.html''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''<!doctype html>
<html lang="fr"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Module et dépendance</title><link rel="stylesheet" href="/base.css">
<script src="/scripts/journal.js"></script>
<script type="module" src="/scripts/module.js"></script>
</head><body><main><h1>Importer une valeur explicitement</h1>
<p id="cible">Le module attend que le document soit analysé.</p>
<ol id="journal"></ol><p><a href="/">Retour aux expériences</a></p></main></body></html>
''',
        ),
        LessonSection(
          r'''Fichier complémentaire : module.js''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''import { nombre } from './valeur.js';
const valeurPrivee = nombre;
window.noter('module:' + valeurPrivee + ':DOM=' + Boolean(document.getElementById('cible')));
''',
        ),
        LessonSection(
          r'''Fichier complémentaire : valeur.js''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''export const nombre = 42;
''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 50,
    ),
  ],
  'css': [
    Lesson(
      id: r'''css-deep-accel-grid-minimum-content''',
      title:
          r'''Séparer la largeur d’une piste du débordement de son contenu''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''Une grille calcule ses pistes puis place le contenu des éléments. Ces deux niveaux peuvent produire un débordement. Dans grid-template-columns:1fr 80px, fr partage l’espace restant mais le minimum automatique de la première piste peut retenir la taille minimale du contenu. Une référence sans espaces n’offre presque aucune coupure : la première piste devient plus large que la zone. minmax(0,1fr) remplace ce minimum de piste par zéro ; min-inline-size:0 autorise l’article à se rétrécir dans l’axe horizontal de cet exemple. Le texte peut encore peindre au-delà de sa boîte : la deuxième zone a une piste étroite mais le même mot trop long. overflow-wrap:anywhere crée les possibilités de coupure qui rendent la troisième zone lisible. Il faut aussi contrôler les autres contenus : lors de notre premier essai à police ×2, le libellé 80px de la colonne fixe dépassait. La référence corrigée lui autorise également le retour et un minimum nul. Cacher overflow ou réduire le texte masquerait le symptôme sans conserver tout le contenu. scrollWidth et clientWidth sont des indices ; on vérifie aussi les rectangles du texte et du dernier lien, son focus et sa destination. Les chiffres exacts dépendent des polices : les relations piste/contenu et les actions disponibles forment le contrat.''',
      example:
          r'''.grid { display: grid; grid-template-columns: 1fr 80px; gap: 16px; width: 320px; max-width: 100%; border: 1px solid; margin-block: 1rem; }
.grid article { padding: 8px; }
.grid aside { background: #e5eef4; min-inline-size: 0; overflow-wrap: anywhere; }
/* Neutraliser le retour défini dans base.css pour isoler les trois étapes. */
.grid .token { overflow-wrap: normal; }
.track, .fixed { grid-template-columns: minmax(0, 1fr) 80px; }
.track article, .fixed article { min-inline-size: 0; }
.fixed .token { overflow-wrap: anywhere; }
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /grid.html et compare les trois zones. Dans Éléments > Calculé, relève les pistes et mesure la largeur de l’article, scrollWidth et clientWidth. La zone 2 a-t-elle réparé le texte ou seulement la piste ? À 320 pixels, double la police puis applique des espacements plus grands : vérifie la dernière ligne et active le dernier lien avec Tab puis Entrée. Conserve un état défectueux avant de modifier la piste, puis un second avant de modifier le retour de texte. Vérifie aussi le libellé de la colonne fixe.''',
      question:
          r'''Après minmax(0,1fr), la piste est étroite mais un mot dépasse. Que faut-il diagnostiquer ensuite ?''',
      explanation:
          r'''La piste peut être correctement dimensionnée alors que son contenu peint encore en dehors. Une correction doit conserver le texte et les actions, y compris les autres colonnes agrandies.''',
      independentPractice:
          r'''Construis une liste de rapports avec un identifiant long, une date et un lien final. Choisis tes propres noms de classes. Remets deux reproductions minimales (piste trop grande, texte trop large), les mesures avant/après et une activation clavier. Ajoute une donnée multilingue et agrandis le texte ; note les observations sans annoncer un audit complet.''',
      typeChecks: r'''''',
      codeLanguage: r'''CSS''',
      answers: [
        r'''Le retour à la ligne du contenu, qui est distinct du minimum de piste.''',
        r'''La suppression du dernier lien.''',
        r'''Une augmentation automatique du z-index.''',
      ],
      objectives: [
        r'''Séparer la largeur d’une piste du débordement de son contenu''',
      ],
      documentTopics: [
        r'''mdn-css-566099c951ae235ff5ab''',
        r'''mdn-css-9b5c3c6ea7742f49e8bc''',
      ],
      correct: 0,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''HTML : section regroupe une expérience, article son contenu principal, aside l’information latérale et a un vrai lien vers un id. CSS : .grid sélectionne une classe ; display:grid crée la grille ; gap espace les pistes ; border et padding prennent de la place avec box-sizing:border-box. 1fr est une part de l’espace restant. minmax(minimum,maximum) borne une piste. inline suit l’axe d’écriture ; ici le texte horizontal fait correspondre inline à la largeur. Le viewport est la largeur offerte à la page, pas nécessairement la largeur d’une carte.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''Zone 1 : article plus large que le conteneur ; zone 2 : article contenu mais texte débordant ; zone 3 : largeur défilable contenue, texte et lien dans l’article. À 320 pixels sous police ×2 et espacements du banc, dernier lien présent, rectangle dans l’article et destination #resultat atteinte au clavier. Cela ne vaut pas essai de zoom natif. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fichier complémentaire : grid.html''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''<!doctype html>
<html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Piste et contenu — laboratoire CSS</title><link rel="stylesheet" href="/base.css"><link rel="stylesheet" href="/grid.css">
</head><body><main><h1>Retrouver ce qui impose la largeur</h1>
<p>Les trois zones ont le même contenu. Compare la piste, le texte et le dernier lien.</p>
<h2>1. Minimum automatique</h2>
<section class="grid broken" id="broken" aria-label="Minimum automatique"><article><h3>Rapport</h3><p class="token">ReferenceSansAucunEspace0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ</p><p>Un paragraphe court.</p><a href="#resultat">Lire la dernière ligne</a></article><aside>80px</aside></section>
<h2>2. Piste corrigée, contenu encore trop large</h2>
<section class="grid track" id="track" aria-label="Piste bornée"><article><h3>Rapport</h3><p class="token">ReferenceSansAucunEspace0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ</p><p>Un paragraphe court.</p><a href="#resultat">Lire la dernière ligne</a></article><aside>80px</aside></section>
<h2>3. Piste et texte corrigés</h2>
<section class="grid fixed" id="fixed" aria-label="Piste et texte"><article><h3>Rapport</h3><p class="token">ReferenceSansAucunEspace0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ</p><p>Un paragraphe court.</p><a href="#resultat">Lire la dernière ligne</a></article><aside>80px</aside></section>
<p id="resultat" tabindex="-1">Destination du lien final.</p><a href="/">Retour aux expériences</a></main></body></html>
''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''css-deep-accel-scope-boundary-inheritance''',
      title: r'''Limiter les sélecteurs sans confondre portée et héritage''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''@scope (.fiche) to (.autonome) borne l’endroit où ses sélecteurs peuvent cibler des éléments. La racine .fiche est incluse ; la limite .autonome et son sous-arbre sont exclus de ces sélections. :scope désigne la racine dans le bloc. La règle p ajoute donc un fond au paragraphe intérieur, sans cibler le paragraphe exclu ni le paragraphe extérieur. Cette borne n’arrête pas l’héritage : color donné à la racine passe par les parents jusqu’au texte exclu qui n’a pas sa propre couleur. La portée n’est ni un Shadow DOM ni une remise à zéro des styles. Dans les thèmes imbriqués, deux règles p de même origine, importance, couche et spécificité peuvent s’appliquer ; la proximité de leur racine de portée départage alors avant l’ordre de source. Le thème clair intérieur gagne ainsi sur la règle sombre écrite plus tard. Chaque thème définit ici couleur et fond pour éviter du texte noir sur le fond sombre. La règle .sombre .prioritaire possède une spécificité supérieure : elle gagne avant de comparer la proximité. On lit donc la cascade dans l’ordre de ses critères, sans considérer la règle la plus proche comme prioritaire dans tous les cas. Le préambule @scope n’ajoute pas sa spécificité aux règles p ; :scope employé explicitement est en revanche une pseudo-classe qui compte.''',
      example: r'''.fiche { border: 1px solid; padding: 1rem; }
@scope (.fiche) to (.autonome) {
  :scope { color: rgb(120, 0, 80); }
  p { background-color: rgb(255, 245, 180); }
}
@scope (.clair) { p { color: rgb(0, 0, 0); background: rgb(245, 245, 245); } }
@scope (.sombre) { p { color: rgb(255, 255, 255); background: rgb(30, 30, 30); } }
/* Même origine/importance/couche : spécificité avant proximité. */
.sombre .prioritaire { color: rgb(0, 80, 160); }
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /scope.html. Prédis fond et couleur de #inside, #excluded et #outside avant de relever leur style calculé. Explique pourquoi le paragraphe exclu est encore violet. Compare #dark puis #nested : le plus proche scope clair gagne malgré le bloc sombre plus tardif. Compare enfin #specific et indique quel critère plus prioritaire change le résultat. Dans une copie, retire la règle :scope de couleur pour isoler l’héritage, puis restaure-la ; conserve les sorties et les règles gagnantes.''',
      question:
          r'''Une limite de @scope empêche sa règle p de cibler un enfant. Cet enfant peut-il encore hériter de color de sa racine ?''',
      explanation:
          r'''La limite concerne les sélecteurs du bloc. Une valeur héritée arrive depuis le parent même si aucune règle du bloc ne cible directement cet élément.''',
      independentPractice:
          r'''Crée une fiche avec un encart autonome et deux thèmes imbriqués. Écris un tableau ciblé/hérité avant le CSS. Ajoute un conflit de spécificité, justifie le gagnant puis corrige sans important. Conserve une couleur et un fond compatibles dans chaque thème et relève le comportement dans le navigateur réellement disponible.''',
      typeChecks: r'''''',
      codeLanguage: r'''CSS''',
      answers: [
        r'''Non, @scope bloque toute transmission de style.''',
        r'''Oui, la sélection bornée et l’héritage sont deux mécanismes distincts.''',
        r'''Seulement si son id est identique à celui de la racine.''',
      ],
      objectives: [
        r'''Limiter les sélecteurs sans confondre portée et héritage''',
      ],
      documentTopics: [
        r'''mdn-css-d6c8185775dfc86ac88c''',
        r'''mdn-css-56640198f456a8fee849''',
        r'''mdn-css-523eba483de5d92c6651''',
        r'''mdn-css-0d8990aeb98be62b8ba1''',
      ],
      correct: 1,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''Un sélecteur p vise les paragraphes ; .fiche et .autonome visent des classes. Un descendant vit dans l’arbre sous son parent. Certaines propriétés, dont color, sont héritées en l’absence de déclaration propre ; background-color ne l’est pas. La spécificité compare notamment classes/pseudo-classes puis types dans une même priorité de cascade. @scope fournit une racine et éventuellement une limite. On utilise ici des règles ordinaires de la même origine auteur, sans animation ni important pour isoler le raisonnement.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''inside : fond rgb(255,245,180) et couleur rgb(120,0,80) ; excluded : fond transparent, même couleur héritée ; outside : couleur de base rgb(23,50,74). nested : noir sur fond rgb(245,245,245) ; dark : blanc ; specific : rgb(0,80,160) par spécificité supérieure. Résultats sous Chromium consigné, pas compatibilité universelle. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fichier complémentaire : scope.html''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code: r'''<!doctype html>
<html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Portée, proximité et héritage</title><link rel="stylesheet" href="/base.css"><link rel="stylesheet" href="/scope.css">
</head><body><main><h1>Porter les règles sans arrêter l’héritage</h1>
<article class="fiche" id="root-scope"><h2>Carte</h2><p id="inside">Paragraphe ciblé : fond jaune et couleur héritée.</p>
<section class="autonome" id="limit"><h3>Sous-ensemble exclu</h3><p id="excluded">La règle p ne me cible pas, mais la couleur de mon parent est héritée.</p></section></article>
<p id="outside">Paragraphe extérieur.</p>
<section class="clair"><h2>Thèmes imbriqués</h2><p id="light">Clair</p>
<div class="sombre"><p id="dark">Sombre</p><div class="clair"><p id="nested">Clair de nouveau, malgré la règle sombre plus tardive.</p><p id="specific" class="prioritaire">La spécificité peut gagner sur la proximité.</p></div></div></section>
<a href="/">Retour aux expériences</a></main></body></html>
''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 55,
    ),
  ],
  'react': [
    Lesson(
      id: r'''react-deep-accel-identity-reorder''',
      title: r'''Garder chaque brouillon avec son objet pendant un tri''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''React associe un état local à la position et à l’identité du composant dans l’arbre. Dans une liste réordonnée, la clé métier précise quelle ligne est encore la même. L’exemple donne à Bois id=a et à Papier id=b ; chacun porte son propre champ contrôlé et son état draft. L’inversion copie d’abord le tableau avec [...v] puis reverse cette copie, sans muter l’état précédent. Avec key=item.id, la ligne Bois et son nœud input sont conservés en changeant de position ; sa note gants reste au bon objet. La seconde liste est un contre-exemple volontaire : key=index attache l’identité à la position, de sorte que gants se retrouve sous Papier après le tri. Un affichage initial correct ne détecte pas ce défaut ; il faut saisir avant de changer l’ordre. Une clé doit rester stable parmi les frères et distinguer leurs objets, elle ne sert pas de label HTML. useId produit ici un id de champ pour l’association label/input ; il ne remplace pas la clé issue des données. Masquer dans cet exercice retire vraiment les composants de l’arbre : leurs états locaux sont perdus, même si les mêmes clés reviennent. Pour conserver un brouillon pendant une absence, il faudrait le remonter dans le parent ou définir un stockage adapté, dont on éprouverait la durée de vie séparément. Ces essais utilisent React 18.3.1 sans JSX, avec createElement.''',
      example: r''''use strict';
const { createElement: h, useState, useId } = React;
const seed = [{ id: 'a', title: 'Bois' }, { id: 'b', title: 'Papier' }];
function Row({ item }) {
  const [draft, setDraft] = useState('');
  const inputId = useId();
  return h('li', { 'data-item': item.id },
    h('label', { htmlFor: inputId }, 'Note pour ' + item.title),
    h('input', { id: inputId, value: draft, onChange: e => setDraft(e.target.value) }),
    h('output', null, item.title + ' : ' + draft));
}
function App() {
  const [items, setItems] = useState(seed);
  const [visible, setVisible] = useState(true);
  return h(React.Fragment, null,
    h('div', { className: 'actions' },
      h('button', { onClick: () => setItems(v => [...v].reverse()) }, 'Inverser'),
      h('button', { onClick: () => setVisible(v => !v) }, 'Masquer ou remonter')),
    visible && h(React.Fragment, null,
      h('section', { id: 'stable', className: 'panel', 'aria-labelledby': 'stable-title' },
        h('h2', { id: 'stable-title' }, 'Clés métier'),
        h('ul', null, items.map(item => h(Row, { item, key: item.id })))),
      h('section', { id: 'index', className: 'panel', 'aria-labelledby': 'index-title' },
        h('h2', { id: 'index-title' }, 'Contre-exemple : clés de position'),
        h('ul', null, items.map((item, index) => h(Row, { item, key: index }))))));
}
ReactDOM.createRoot(document.getElementById('root')).render(h(App));
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /identity.html. Dans chacune des deux sections, saisis gants pour Bois. Active Inverser puis relève quelle ligne possède le brouillon dans chaque section. Compare le nœud DOM de Bois avant/après dans Éléments. Inverse à nouveau, puis active deux fois Masquer ou remonter : explique pourquoi même la version à clé métier revient vide. Ne corrige pas le défaut en recopiant à chaque rendu la note du voisin. Garde tes observations avant d’écrire la variante autonome.''',
      question:
          r'''La clé a est réutilisée après un démontage complet. React conserve-t-il automatiquement son ancien état local ?''',
      explanation:
          r'''L’identité de réconciliation n’est pas une sauvegarde. Un tri préserve une ligne restée montée ; un retrait complet lui retire son état local.''',
      independentPractice:
          r'''Réalise une liste d’emprunts avec notes par identifiant, tri alphabétique et suppression d’un autre élément. Préserve une première version à clés d’index qui attribue mal la note, puis prouve sa correction après tri et retrait d’un voisin. Décide explicitement si une ligne retirée doit perdre son brouillon ; si elle doit le garder, change son propriétaire d’état et teste ce nouveau contrat.''',
      typeChecks: r'''''',
      codeLanguage: r'''JavaScript''',
      answers: [
        r'''Oui, toute clé est un stockage durable.''',
        r'''Non : la clé distingue les composants rendus, mais le démontage détruit cet état local.''',
        r'''Oui, si le champ possède un label.''',
      ],
      objectives: [
        r'''Garder chaque brouillon avec son objet pendant un tri''',
      ],
      documentTopics: [
        r'''react-learn-c53765cd818b22a4649c''',
        r'''react-learn-4b8f01b324a898e4052f''',
      ],
      correct: 1,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''Un objet contient id et title ; un tableau réunit ces objets. map crée une ligne par objet. useState renvoie une valeur et une fonction de mise à jour ; le champ reçoit value et onChange écrit la nouvelle chaîne dans cet état. Le composant Row est déclaré hors App pour garder son type stable. h est React.createElement : premier argument type/balise, deuxième propriétés, suivants enfants ; h(Row,{item,key:item.id}) est l’équivalent de l’élément JSX correspondant. Une flèche est une fonction ; [...v] copie le tableau et reverse inverse la copie. useId donne un identifiant d’association de document pour htmlFor/id.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''Après inversion, clés métier : Bois=gants et même input DOM ; clés de position : Papier=gants, Bois vide. Après retrait/remontage, Bois vide dans la liste à clés métier aussi. L’ordre des objets change sans que la copie initiale soit mutée. Les preuves de la référence ne valident pas les brouillons futurs des apprenants. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fichier complémentaire : identity.html''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code:
              r'''<!doctype html><html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Identité des brouillons React</title><link rel="stylesheet" href="/base.css">
<script defer src="/vendor/react.js"></script><script defer src="/vendor/react-dom.js"></script><script defer src="/identity.js"></script>
</head><body><main><h1>Deux listes, un seul tri</h1><div id="root"></div><p><a href="/">Retour aux expériences</a></p></main></body></html>
''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 50,
    ),
    Lesson(
      id: r'''react-deep-accel-boundary-recovery''',
      title: r'''Récupérer une panne de rendu après correction de sa cause''',
      chapter: r'''14 · Contrats du navigateur et diagnostic''',
      body:
          r'''Une erreur pendant le rendu d’un descendant peut être remplacée par une interface de secours fournie par une frontière. Boundary est une classe qui hérite de React.Component : sa propriété state garde failed, static getDerivedStateFromError renvoie l’état de repli et render choisit le message ou ses enfants. Ce cas d’API de classe ne demande pas de remplacer les composants fonctionnels de la page. Le composant App est hors de la frontière : ses commandes restent disponibles lorsque Panel échoue. Le bouton de panne modifie broken ; au rendu suivant Panel lève une erreur. Changer key de la frontière crée une nouvelle tentative et remet failed à son état initial, mais ne corrige pas broken. Réarmer sans corriger ramène donc au même repli. Corriger puis remonter change la cause et l’identité dans la même action ; le panneau revient, avec son état local neuf et son brouillon vide. Le compteur placé hors panneau reste à un, car son propriétaire n’a pas été démonté. Un refus dans une action suit un autre chemin : try/catch l’intercepte dans le gestionnaire et affiche un statut local, sans déclencher le repli de rendu. Une frontière n’est pas une récupération générale de toutes les promesses, gestionnaires ou pannes serveur. En développement React peut aussi propager une erreur de rendu interceptée jusqu’à window ; le banc garde ces messages attendus au lieu de les masquer comme si aucune erreur n’avait été provoquée. Les annonces de lecteur écran et le focus humain ne sont pas déduits de la seule présence de role=alert.''',
      example: r''''use strict';
const { createElement: h, useState } = React;
class Boundary extends React.Component {
  state = { failed: false };
  static getDerivedStateFromError() { return { failed: true }; }
  render() {
    if (this.state.failed) return h('p', { role: 'alert' }, 'Panne de rendu : le panneau est remplacé.');
    return this.props.children;
  }
}
function Panel({ broken }) {
  const [note, setNote] = useState('');
  const [failure, setFailure] = useState('');
  if (broken) throw new Error('Défaut volontaire du panneau');
  function action() {
    try { throw new Error('Action refusée'); }
    catch (error) { setFailure(error.message); }
  }
  return h('section', null, h('h2', null, 'Panneau disponible'),
    h('label', { htmlFor: 'note' }, 'Brouillon du panneau'),
    h('input', { id: 'note', value: note, onChange: e => setNote(e.target.value) }),
    h('button', { onClick: action }, 'Échouer dans une action'),
    h('p', { role: 'status' }, failure));
}
function App() {
  const [broken, setBroken] = useState(false);
  const [attempt, setAttempt] = useState(0);
  const [outside, setOutside] = useState(0);
  return h(React.Fragment, null,
    h('p', null, 'Tentative : ' + attempt),
    h('div', { className: 'actions' },
      h('button', { onClick: () => setBroken(true) }, 'Provoquer le défaut de rendu'),
      h('button', { onClick: () => setAttempt(v => v + 1) }, 'Réarmer sans corriger'),
      h('button', { onClick: () => { setBroken(false); setAttempt(v => v + 1); } }, 'Corriger puis remonter'),
      h('button', { onClick: () => setOutside(v => v + 1) }, 'Compter hors du panneau')),
    h('output', { id: 'outside' }, 'Hors panneau : ' + outside),
    h(Boundary, { key: attempt }, h(Panel, { broken })));
}
ReactDOM.createRoot(document.getElementById('root')).render(h(App));
''',
      starter: r'''''',
      solution: r'''''',
      task:
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Ouvre /boundary.html et saisis un brouillon. Active Échouer dans une action : relève Action refusée et le panneau encore utilisable. Incrémente le compteur hors panneau puis provoque le défaut de rendu. Active Réarmer sans corriger : relève Tentative 1 et le repli encore présent. Active Corriger puis remonter : retrouve le panneau, le brouillon vide et le compteur hors panneau à 1. Conserve la console de développement et identifie précisément les erreurs volontaires. N’annonce pas une reprise tant que la cause n’a pas été retirée.''',
      question:
          r'''Changer la clé de la frontière alors que le composant lève encore la même erreur garantit-il une récupération ?''',
      explanation:
          r'''Le remontage remet l’état de la frontière à zéro ; il n’enlève pas le défaut. La récupération combine une cause corrigée et une nouvelle tentative, avec des effets de démontage explicites.''',
      independentPractice:
          r'''Construis un tableau de suivi dont un panneau peut recevoir une donnée de forme invalide. Garde la navigation disponible, distingue validation d’entrée et frontière de dernier recours. Remets les observations pour panne, réarmement inchangé et correction réelle, puis explique où conserver un brouillon qui doit survivre à ce retrait.''',
      typeChecks: r'''''',
      codeLanguage: r'''JavaScript''',
      answers: [
        r'''Oui, une nouvelle clé corrige les données.''',
        r'''Non, le nouvel essai peut échouer de nouveau tant que la cause existe.''',
        r'''Oui, car les erreurs de clic et de rendu sont identiques.''',
      ],
      objectives: [
        r'''Récupérer une panne de rendu après correction de sa cause''',
      ],
      documentTopics: [
        r'''react-learn-3f89a5f4d021db92b141''',
        r'''react-learn-599ea855b38b8c0977a2''',
        r'''react-learn-bc62187b1d291be6c860''',
        r'''react-learn-9fd44d403383e495a5e3''',
      ],
      correct: 1,
      sections: [
        LessonSection(
          r'''Préliminaires locaux''',
          r'''Une classe regroupe ici état et méthodes d’un composant ; extends reçoit le comportement de React.Component. static indique une méthode appelée sur la classe ; getDerivedStateFromError renvoie un nouvel objet d’état, sans effet de bord. this.props.children désigne les descendants donnés par le parent et this.state.failed lit son état. throw produit une erreur ; try exécute une action et catch traite son refus. Un gestionnaire est une fonction appelée par le clic, contrairement à render qui décrit l’écran. key/identité et perte d’état lors du démontage ont été observés dans la leçon précédente.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Ouvrir, modifier et conserver''',
          r'''Depuis la racine du projet, ouvre un terminal et lance node evidence/course-finish-20261209/acceleration/web-browser/lab/server.mjs. Ouvre l’adresse locale affichée ; garde le terminal ouvert puis arrête avec Ctrl+C. Les fichiers et dépendances sont fournis, sans installation. Un éditeur ouvre le fichier indiqué ; enregistre, actualise et conserve une copie avant correction. F12 > Réseau montre URL et statut, Éléments le DOM et Console les erreurs. Le serveur est un support fourni : son écriture ne fait pas partie du préalable de cette leçon.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Résultat attendu et limites du correcteur''',
          r'''Refus du gestionnaire : statut local et aucun repli. Panne de rendu : panneau remplacé. Réarmement avec broken inchangé : nouveau repli. Correction et remontage : panneau utilisable, brouillon vide, compteur hors panneau conservé à 1. Les erreurs de développement volontaires sont conservées, aucune autre pageerror inattendue dans le banc. Le quiz vérifie une lecture du contrat ; le carnet et le banc de référence ne valident pas automatiquement une production autonome.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fichier complémentaire : boundary.html''',
          r'''Conserver ce fichier séparément au chemin indiqué dans le laboratoire.''',
          code:
              r'''<!doctype html><html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Repli et récupération React</title><link rel="stylesheet" href="/base.css">
<script defer src="/vendor/react.js"></script><script defer src="/vendor/react-dom.js"></script><script defer src="/boundary.js"></script>
</head><body><main><h1>Réarmer après avoir compris la cause</h1><div id="root"></div><p><a href="/">Retour aux expériences</a></p></main></body></html>
''',
        ),
      ],
      rules: [],
      exercise: null,
      challenge: null,
      additionalQuestions: [],
      browserExercise: null,
      requiresPractice: true,
      supplementaryPractice: false,
      estimatedMinutes: 55,
    ),
  ],
};
