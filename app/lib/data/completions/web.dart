part of '../catalog.dart';

// Captured author lessons; provenance: integration/web-languages-1/capture.json.
const _webCompletionLessons = <String, List<Lesson>>{
  'html': [
    Lesson(
      id: 'html-final-dialog-modal-focus',
      independentPractice:
          'Crée deux boutons qui ouvrent le même dialogue. Ouvre-le depuis le second bouton au clavier, ferme-le avec Échap puis recommence avec le bouton de fermeture. Note où revient le focus dans chaque cas et compare avec une ouverture depuis le premier bouton.',
      title: 'Ouvrir une boîte modale et retrouver son point de départ',
      chapter: '05 · Régions et composants natifs',
      body:
          'L’attribut open montre une boîte non modale. La méthode showModal() ouvre dialog dans la couche supérieure et rend le reste du document inerte. Son nom accessible vient du titre relié. Le navigateur choisit un premier contrôle ; autofocus indique ici le bouton de fermeture. Nous introduisons juste le JavaScript nécessaire à cette liaison : const nomme une valeur, document.querySelector cherche un élément et addEventListener fournit une fonction à appeler lorsque l’événement arrive. La flèche () => définit cette fonction sans l’exécuter immédiatement. Le programme se place après les éléments pour qu’ils existent déjà.',
      example: r'''<!doctype html>
<html lang="fr"><head><meta charset="utf-8"><title>Confirmer la lecture</title></head>
<body>
  <button id="ouvrir" type="button">Lire la confirmation</button>
  <a href="#suite">Continuer la page</a>
  <dialog id="confirmation" aria-labelledby="titre">
    <h2 id="titre">Lecture de la consigne</h2>
    <p>Tu peux revenir à la page après lecture.</p>
    <form method="dialog"><button autofocus value="lu">J’ai lu</button></form>
  </dialog>
  <p id="suite">La suite du document reste en place.</p>
  <script>
    const bouton = document.querySelector('#ouvrir');
    const dialogue = document.querySelector('#confirmation');
    bouton.addEventListener('click', () => dialogue.showModal());
  </script>
</body></html>''',
      task:
          'Enregistre modal.html et ouvre-le dans le navigateur. Atteins le bouton avec Tab puis Entrée. Le dialogue doit être ouvert, son bouton actif et le lien de la page hors du parcours modal. Ferme avec J’ai lu, puis avec Échap lors d’un second essai. Vérifie le retour du focus au bouton d’ouverture. Remplace showModal par show et explique le changement de modalité.',
      question:
          'Pourquoi le même dialog ne devient-il pas modal par la seule présence de open ?',
      answers: [
        'open et showModal ont exactement le même effet sur les autres contrôles.',
        'La modalité et la couche supérieure viennent de showModal ; open indique seulement la présentation.',
        'Un z-index élevé remplace toujours showModal.',
      ],
      correct: 1,
      explanation:
          'showModal fournit le comportement modal natif. L’affichage d’une boîte ouverte ou un placement CSS ne rendent pas automatiquement le reste de la page inerte.',
      documentTopics: [
        'mdn-html-1f968e5f7fc22560e8c5',
        'mdn-html-69db129c6e478b67736a',
      ],
      codeLanguage: 'HTML',
      requiresPractice: true,
      estimatedMinutes: 30,
    ),
  ],
  'css': [
    Lesson(
      id: 'css-final-var-invalid-computed',
      independentPractice:
          'Crée trois titres dans un parent vert. Donne-leur color: var(--accent, red). Laisse --accent absent sur le premier, fixe-le à navy sur le deuxième et à 12px sur le troisième. Compare tes prédictions aux couleurs calculées et explique pourquoi seul le premier utilise le rouge.',
      title: 'Diagnostiquer une variable présente mais incompatible',
      chapter: '10 · Architecture CSS et livraison',
      body:
          'var remplace une propriété personnalisée avant le calcul final de la propriété qui l’utilise. Son second argument sert lorsque la variable n’a pas de valeur utilisable ; il ne valide pas toute substitution pour la propriété finale. Dans cet exemple, --accent existe et contient 12px. Cette longueur n’est pas une couleur : color devient invalide au calcul et suit son comportement d’héritage. Le rouge du repli n’est pas choisi et le bleu d’une déclaration précédente n’est pas restauré. L’inspecteur permet de distinguer source déclarée, variable substituée et couleur réellement calculée.',
      example:
          r'''<!doctype html><html lang="fr"><head><meta charset="utf-8"><title>Variable incompatible</title>
<style>
  body { color: rgb(0, 100, 0); }
  .notice { color: blue; color: var(--accent, red); }
  .incompatible { --accent: 12px; }
</style></head><body>
<p class="notice incompatible">Variable présente et mauvaise unité</p>
<p class="notice">Variable absente</p>
</body></html>''',
      task:
          'Prédis puis relève getComputedStyle sur les deux paragraphes : vert hérité pour la variable incompatible, rouge pour la variable absente. Remplace 12px par une couleur valide puis par initial. Compare le résultat avec la suppression de toute la déclaration color: var(...), qui laisse cette fois le bleu précédent.',
      question:
          'Pourquoi le premier paragraphe n’utilise-t-il pas le repli rouge ?',
      answers: [
        'La variable existe ; sa valeur est substituée, puis refusée comme couleur au calcul.',
        'Le repli de var est toujours ignoré par les navigateurs.',
        'Les propriétés personnalisées convertissent 12px automatiquement en vert.',
      ],
      correct: 0,
      explanation:
          'La disponibilité de la variable et la validité de sa valeur pour color sont deux étapes différentes. Le repli ne constitue pas une validation de type générale.',
      documentTopics: [
        'mdn-css-4aab99dd1edf003c9821',
        'mdn-css-1f3e6311229cba70e202',
      ],
      codeLanguage: 'HTML',
      requiresPractice: true,
      estimatedMinutes: 25,
    ),
  ],
  'react': [
    Lesson(
      id: 'react-final-hydration-contract',
      independentPractice:
          'Construis un compteur qui commence à 5 sur le serveur et dans le premier rendu client. Vérifie que deux clics donnent 7. Modifie seulement la valeur initiale du client, relève le diagnostic en développement puis rétablis une valeur commune. Conserve le HTML initial et les résultats des deux essais.',
      title: 'Rendre du HTML sur le serveur puis hydrater la même interface',
      chapter: '11 · Rendu serveur et contrats du navigateur',
      body:
          'createRoot démarre une interface dont React doit créer le contenu. hydrateRoot relie React à du HTML déjà rendu sur le serveur. Les deux côtés doivent décrire le même contenu au premier rendu. La date, le hasard ou une condition dépendant de window peuvent créer un écart avant le premier clic. Le rendu serveur décrit du contenu, mais ses gestionnaires ne sont pas envoyés comme fonctions exécutables : le navigateur doit charger le programme client. renderToString permet cet essai simple, sans fournir les possibilités de streaming d’un serveur React complet.',
      example: r'''// App.jsx, partagé par le serveur et le client
import { useState } from 'react';
export default function App({ depart }) {
  const [nombre, setNombre] = useState(depart);
  return <button onClick={() => setNombre(n => n + 1)}>Places : {nombre}</button>;
}

// serveur.jsx : à transformer en module Node avec l’outil du projet
import { renderToString } from 'react-dom/server';
import App from './App.jsx';
const html = renderToString(<App depart={2} />);
// Insérer html dans #root et charger le bundle client depuis la page servie.

// client.jsx, point d’entrée navigateur transformé par le projet
import { hydrateRoot } from 'react-dom/client';
import App from './App.jsx';
hydrateRoot(document.getElementById('root'), <App depart={2} />);''',
      task:
          'Crée les trois fichiers indiqués dans un projet React 18.3.1 avec son outil de transformation. Sers une page dont #root contient le HTML serveur et qui charge client.jsx transformé. Vérifie le texte avant JavaScript puis le clic après hydratation. Passe volontairement depart à 3 côté client seulement : capture l’avertissement, puis corrige la donnée initiale commune. Conserve commandes, HTML servi et console.',
      question:
          'Le serveur affiche deux places mais le premier rendu client en affiche trois. Quelle correction convient ?',
      answers: [
        'Masquer systématiquement tous les avertissements.',
        'Utiliser la même donnée initiale des deux côtés, puis effectuer les changements après hydratation.',
        'Appeler root.render avant la fin de l’hydratation pour conserver le DOM serveur.',
      ],
      correct: 1,
      explanation:
          'Un écart initial est un défaut de cohérence. Appeler render trop tôt peut faire remplacer le HTML serveur ; supprimer l’avertissement ne rétablit pas le contrat.',
      documentTopics: [
        'react-learn-e7fad5938201989252d2',
        'react-learn-c12ae966ba446341bae2',
        'react-learn-6ba5a726e2110b4ea63f',
      ],
      codeLanguage: 'React',
      requiresPractice: true,
      estimatedMinutes: 60,
    ),
  ],
  'angular': [
    Lesson(
      id: 'angular-final-reactive-form-owner',
      independentPractice:
          'Crée un FormControl non nullable initialisé à Paris. Saisis Lyon, applique setValue("Nice") puis reset() sans argument. Vérifie après chaque action le champ et la valeur du contrôle. Note pourquoi la dernière ville doit être Paris et comment reproduire la saisie dans un test.',
      title: 'Relier un FormControl au champ dans les deux sens',
      chapter: '05 · Formulaires et validation',
      body:
          'Les premiers pas ont utilisé ngModel. Un formulaire réactif place son modèle explicitement dans la classe. FormControl conserve valeur et statut ; ReactiveFormsModule fournit la directive [formControl] au template standalone. nonNullable garde une chaîne lors du reset au lieu d’introduire null. setValue change le modèle et le champ le reflète ; une saisie du champ change le même contrôle. Cette liaison utilise les événements et le value accessor Angular. Un test du modèle seul et un test du trajet DOM répondent à des questions distinctes.',
      example: r'''import { Component } from '@angular/core';
import { FormControl, ReactiveFormsModule } from '@angular/forms';

@Component({
  selector: 'app-root', standalone: true, imports: [ReactiveFormsModule],
  template: `
    <label for="nom">Nom</label><input id="nom" [formControl]="nom">
    <p>{{ nom.value }}</p>
    <button type="button" (click)="nom.setValue('Mina')">Choisir Mina</button>
    <button type="button" (click)="nom.reset()">Réinitialiser</button>
  `,
})
export class App { nom = new FormControl('', { nonNullable: true }); }''',
      task:
          'Dans le projet Angular versionné des premiers pas, remplace son App par cet exemple. Écris Léo : le champ et le paragraphe doivent le montrer. Active Choisir Mina puis Réinitialiser : le modèle et le champ reviennent ensemble à leurs valeurs attendues. Dans TestBed, vérifie aussi input + dispatchEvent puis setValue. Si Angular n’est pas installé, conserve la procédure et marque explicitement l’exécution en attente.',
      question:
          'setValue change le FormControl mais aucune directive ne relie le champ. Quelle relation manque ?',
      answers: [
        'Un name identique au nom de la classe suffit toujours.',
        'La liaison [formControl] et ReactiveFormsModule dans imports du composant.',
        'Une modification de tous les composants en singleton.',
      ],
      correct: 1,
      explanation:
          'Le contrôle fournit le modèle ; la directive assure le trajet modèle/champ. Importer le symbole TypeScript sans l’import de template ne fournit pas cette liaison.',
      documentTopics: [
        'angular-manual-6912972c850fef6d55c6',
        'angular-manual-ac8f6ec1b4f281e0201a',
        'angular-manual-4bff407ec3f22e9ad57b',
      ],
      codeLanguage: 'TypeScript',
      requiresPractice: true,
      estimatedMinutes: 35,
    ),
  ],
  'vue': [
    Lesson(
      id: 'vue-final-slot-scope',
      independentPractice:
          'Crée un composant qui expose au slot le total de trois articles à 400 centimes. Dans le parent, affiche ce total avec un libellé local. Change le libellé seul puis passe la quantité à zéro. Note quelles valeurs changent et quel composant fournit chacune.',
      title:
          'Transmettre des données à un slot sans déplacer leur propriétaire',
      chapter: '03 · Props, événements et slots',
      body:
          'Le contenu d’un slot s’écrit dans la portée du parent. Il n’accède pas automatiquement aux variables privées de l’enfant. Un slot avec portée reçoit les données explicitement fournies par l’enfant à son emplacement slot. v-slot nomme cet objet reçu ; il ressemble à un paramètre de fonction. Le parent choisit alors le balisage, tandis que l’enfant garde le calcul dont il est responsable. Cette technique diffère d’une prop ordinaire, qui circule du parent vers l’enfant.',
      example: r'''<!-- Resume.vue -->
<script setup>
const props = defineProps({ quantite: { type: Number, required: true } });
</script>
<template><slot :total="props.quantite * 1200"></slot></template>

<!-- App.vue -->
<script setup>
import Resume from './Resume.vue';
</script>
<template>
  <h1>Coût du panier</h1>
  <Resume :quantite="2" v-slot="resume"><output>{{ resume.total }} centimes</output></Resume>
</template>''',
      task:
          'Crée les deux fichiers dans le projet Vue 3 des premiers pas. Prédis 2400 centimes, puis passe à une quantité de trois. Change seulement le balisage du slot parent en un paragraphe et vérifie le même calcul. Essaie ensuite de lire total hors du slot pour diagnostiquer la différence de portée. Documente séparément le domaine de quantite : un type Number n’impose pas un entier positif.',
      question: 'Où resume.total est-il disponible dans App.vue ?',
      answers: [
        'Dans tout le module JavaScript, car le slot crée une variable globale.',
        'Dans le contenu du slot qui reçoit cet objet, comme un paramètre local.',
        'Uniquement dans les styles CSS de Resume.',
      ],
      correct: 1,
      explanation:
          'v-slot définit une portée locale pour les props fournies au slot. Les autres parties du parent n’obtiennent pas cette donnée implicitement.',
      documentTopics: [
        'vue-manual-fce106877c0791f41678',
        'vue-manual-f22de2977d369c79d317',
      ],
      codeLanguage: 'Vue',
      requiresPractice: true,
      estimatedMinutes: 35,
    ),
  ],
  'nodejs': [
    Lesson(
      id: 'nodejs-final-stream-pipeline-cancellation',
      independentPractice:
          'Dans un dossier temporaire, compresse un fichier vide puis un texte accentué vers deux sorties neuves. Compare chaque original aux octets décompressés. Rejoue vers une sortie existante avec le drapeau wx. Note le code d’erreur et vérifie que la première archive est intacte.',
      title: 'Relier des flux et distinguer fichier partiel et résultat publié',
      chapter: '03 · Fichiers et flux',
      body:
          'Un Buffer contient des octets ; du texte exige un décodage adapté et ne se découpe pas toujours sur une frontière de caractère. Un stream fournit des morceaux sans charger tout le fichier. Le consommateur peut ralentir le producteur : c’est la contre-pression. pipeline relie les flux, attend leur fin et propage leurs erreurs. Son signal demande l’annulation aux flux. L’échec peut laisser un fichier partiel nouvellement créé : il ne doit pas être annoncé comme un résultat valide ni écraser un ancien fichier. Le drapeau wx refuse ici une destination existante.',
      example: r'''// compresser.mjs, Node 24 ; lancer : node compresser.mjs
import { pipeline } from 'node:stream/promises';
import { createReadStream, createWriteStream } from 'node:fs';
import { createGzip } from 'node:zlib';

try {
  await pipeline(
    createReadStream('entree.txt'),
    createGzip(),
    createWriteStream('sortie.gz', { flags: 'wx' }),
    { signal: AbortSignal.timeout(5000) },
  );
  console.log('Compression terminée');
} catch (erreur) {
  console.error('Compression refusée :', erreur.code ?? erreur.name);
  process.exitCode = 1;
}''',
      task:
          'Dans un dossier d’essai, crée un texte UTF-8 accentué et compresse-le. Décompresse ensuite avec createGunzip et compare les octets. Essaie un fichier source absent et une sortie déjà présente : relève le refus, le code du processus et la sortie conservée. Déclenche une annulation sur un fichier assez grand ; identifie le fichier partiel et conçois une publication par temporaire distincte, sans effacer un ancien résultat par erreur.',
      question:
          'pipeline rejette après avoir écrit une partie du fichier. Que peut-on conclure ?',
      answers: [
        'Que le fichier de destination est automatiquement un résultat complet.',
        'Que la fermeture des flux prouve aussi un rollback du système de fichiers.',
        'Que l’opération a échoué et qu’un résultat partiel peut devoir être traité séparément.',
      ],
      correct: 2,
      explanation:
          'La propagation d’erreur et le nettoyage des flux ne constituent pas une transaction de fichiers. Publication, conservation d’un ancien résultat et traitement des temporaires ont leur propre contrat.',
      documentTopics: [
        'nodejs-manual-788c523fcdba66d12399-5',
        'nodejs-manual-3e905888eb155e6c1334-16',
      ],
      codeLanguage: 'JavaScript',
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
};
