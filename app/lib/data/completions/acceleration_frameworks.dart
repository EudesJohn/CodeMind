part of '../catalog.dart';

const _frameworkLessons = <String, List<Lesson>>{
  'angular': [
    Lesson(
      id: 'angular-deep-v4-json-unknown-contract',
      title: 'Vérifier une réponse JSON avant de l’afficher',
      chapter: '06 · HTTP et flux asynchrones',
      body:
          r'''HTTP est un échange : le client envoie méthode et adresse, puis reçoit un statut et un corps. JSON est un format de transport, pas une garantie de forme TypeScript. Le paramètre générique de HttpClient décrit ce que le programme suppose ; il ne valide pas les octets reçus. unknown représente une valeur externe dont la forme n’est pas garantie. La fonction de référence contrôle d’abord le tableau puis chaque objet non nul. Elle vérifie id, titre et places avant de copier ces trois champs. typeof null vaut historiquement object, donc null est refusé séparément. La présence d’un champ avec in ne prouve pas le type de sa valeur : le typeof suivant est nécessaire. Un id répété est refusé pour conserver une identité stable dans le rendu. Une collection entière échoue dès le premier élément invalide plutôt que de masquer une ligne perdue. Ce préliminaire local ne demande pas de runtime Angular et ne vérifie ni les droits ni la fraîcheur des données.''',
      example:
          r'''// Runtime validation is explicit. No framework import, no assertion "as Atelier[]".
export type Atelier = { id: string; titre: string; places: number };

export function lireCatalogue(valeur: unknown): Atelier[] {
  if (!Array.isArray(valeur)) throw new Error('Tableau attendu');
  const elements: unknown[] = valeur;
  const resultat: Atelier[] = [];
  const ids = new Set<string>();
  for (const element of elements) {
    if (typeof element !== 'object' || element === null ||
        !('id' in element) || typeof element.id !== 'string' ||
        !/^[a-z][a-z0-9-]{0,39}$/.test(element.id) ||
        !('titre' in element) || typeof element.titre !== 'string' ||
        element.titre.trim() === '' || element.titre.length > 120 ||
        !('places' in element) || typeof element.places !== 'number' ||
        !Number.isSafeInteger(element.places) || element.places < 0 || element.places > 20) {
      throw new Error('Atelier invalide');
    }
    if (ids.has(element.id)) throw new Error('Identifiant répété');
    ids.add(element.id);
    resultat.push({ id: element.id, titre: element.titre, places: element.places });
  }
  return resultat;
}
''',
      task:
          'Dans une copie de travail du projet catalogue, écris un garde pour les champs id, titre et places du README. Prédis puis vérifie : liste normale avec 4 places, liste vide, places=0, places texte, id répété et titre vide. Suis LIRE-MOI.md pour rejoindre catalogue. Avec Node 24, prépare au besoin le compilateur verrouillé : dans angular/, lance `npm ci --ignore-scripts --no-audit --no-fund --registry=https://registry.npmjs.org`, puis reviens dans catalogue/ et lance `node ./verify_contract.mjs ./angular/node_modules/typescript/lib/typescript.js`. Un TypeScript déjà présent peut aussi être fourni par argument, CATALOGUE_TYPESCRIPT ou paquet local. Après le contrôle strict et la génération de shared/catalogue.mjs, lance `node --test ./shared/contract.test.mjs`. Garde source, version et résultats ; les essais de la référence ne valident pas automatiquement ton propre garde. Ces contrôles de langage n’exécutent pas Angular.',
      question:
          'Que garantit `http.get<Atelier[]>(url)` à propos des valeurs réellement envoyées par le serveur ?',
      answers: [
        'Il valide automatiquement chaque champ du JSON.',
        'Il configure une assertion de type pour TypeScript ; une validation à l’exécution reste nécessaire.',
        'Il vérifie les droits du compte serveur.',
      ],
      correct: 1,
      explanation:
          'Le type générique aide au contrôle statique du code mais le manuel Angular précise qu’il ne contrôle pas la réponse reçue. Le parseur prend donc `unknown` et valide réellement chaque champ.',
      independentPractice:
          'Ajoute un champ facultatif et une règle de taille qui respecte le principe de copie : aucune propriété externe non autorisée ne traverse le parseur. Fournis une entrée valide, une propriété manquante, un type incorrect et une borne, puis sépare contrôle statique et essai runtime.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'https://angular.dev/guide/http/making-requests#fetching-json-data',
        'https://www.typescriptlang.org/docs/handbook/2/functions.html#unknown',
        'https://www.typescriptlang.org/docs/handbook/2/narrowing.html#the-in-operator-narrowing',
      ],
      objectives: [
        r'''Distinguer annotation TypeScript et validation des valeurs reçues''',
        r'''Refuser mauvais types, bornes et identités répétées sans conversion silencieuse''',
      ],
      requiresPractice: true,
      estimatedMinutes: 35,
      sections: [
        LessonSection(
          r'''Prérequis local TypeScript''',
          r'''Un type objet décrit ses propriétés et Atelier[] un tableau de ces objets. type nomme cette description ; les annotations disparaissent à la compilation. unknown accepte une valeur extérieure sans lui donner de propriété garantie. typeof renseigne le type primitif, in teste un nom de propriété, && signifie et, || signifie ou et ! inverse le test. Le || s’arrête dès qu’un contrôle échoue et évite de lire une propriété sans l’avoir vérifiée. throw new Error signale le refus ; le code appelant l’intercepte avant affichage.''',
        ),
        LessonSection(
          r'''Tableau, identité et copie''',
          r'''Array.isArray teste le conteneur. for...of parcourt chaque élément et const lui donne un nom pour ce tour. Set garde une seule occurrence de chaque id : has détecte un id rencontré et add le mémorise. push ajoute à resultat une copie explicite des trois champs acceptés. La RegExp /^[a-z][a-z0-9-]{0,39}$/ demande une lettre minuscule puis au plus 39 lettres, chiffres ou tirets, de début ^ à fin $. trim retire les espaces aux bords ; Number.isSafeInteger refuse fractions et nombres non représentables sûrement. Zéro reste accepté et les bornes 0/20 sont des choix de ce projet.''',
        ),
        LessonSection(
          r'''Résultat attendu''',
          r'''Le parseur partagé accepte [] et les objets métier valides ; 0 et 20 sont valides, une chaîne "4", un titre vide et deux id égaux sont refusés. Il n’applique pas de conversion silencieuse et le résultat ne garde pas les propriétés surprises. Une validation de forme ne donne ni autorisation serveur ni preuve de fraîcheur des données.''',
        ),
        LessonSection(
          r'''Mesure de la preuve''',
          r'''verify_contract.mjs contrôle shared/catalogue.ts et shared/typechecks.ts avec strict, noUncheckedIndexedAccess et exactOptionalPropertyTypes, dont trois assertions négatives @ts-expect-error. Un échec laisse le JavaScript précédent intact ; une réussite régénère shared/catalogue.mjs et affiche version et SHA. Les contrats Node importent ce fichier produit. Conserve les trois cas négatifs et relance la génération après toute modification du source. Aucun compilateur Angular, HttpClient, template ou démontage n’est vérifié par ces commandes.''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          'Pourquoi tester `valeur !== null` après `typeof valeur === "object"` ?',
          [
            'Parce que `typeof null` vaut aussi "object".',
            'Parce que JSON interdit les objets.',
            'Parce que `in` crée une requête HTTP.',
          ],
          0,
          'La valeur null est classée object par typeof en JavaScript, mais elle ne possède pas de champ à tester.',
        ),
      ],
    ),
    Lesson(
      id: 'angular-project-v4-http-catalogue-states',
      title: 'Assembler un catalogue HTTP aux états explicites',
      chapter: '13 · Projets complets et contrats vérifiables',
      body:
          r'''Ce projet assemble la lecture HTTP avec un composant standalone Angular et le parseur déjà enseigné. Le clic retire son ancien abonnement, incrémente une génération et démarre une lecture explicite. Seule la génération encore courante peut modifier données, attente et message. HttpClient.get<unknown> garde visible la frontière externe, puis le parseur valide le JSON dans try/catch. Une liste vide valide ne devient pas une erreur. Le refus HTTP, le refus de forme et l’annulation ont leurs messages propres. Le composant parent retire l’enfant avec @if, ce qui appelle ngOnDestroy pour nettoyer l’abonnement. L’annulation HttpClient peut arrêter le travail client en cours sans prouver le rollback d’un travail déjà accepté côté serveur. Ce projet sans debounce annonce « dernier chargement déclenché par le bouton » ; changer la sélection seule ne remplace pas la lecture. Les opérateurs RxJS v3 gardent leur propre enseignement. La preuve Node du parseur ne compile pas Angular.''',
      example:
          r'''import { Component, inject, signal, type OnDestroy } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Subscription } from 'rxjs';
import { lireCatalogue, type Atelier } from '../../shared/catalogue';

@Component({
  selector: 'atelier-catalogue', standalone: true,
  template: `<section aria-labelledby="catalogue" [attr.aria-busy]="attente()">
    <h2 id="catalogue">Lecture du catalogue</h2>
    <label for="scenario">Scénario de la fixture</label>
    <select id="scenario" #choix>
      <option value="normal">Normal</option><option value="vide">Vide</option>
      <option value="invalide">Forme invalide</option><option value="indisponible">HTTP 503</option><option value="lent">Lent</option>
    </select>
    <button type="button" (click)="charger(choix.value)">Charger</button>
    <button type="button" (click)="annuler()">Annuler</button>
    <p role="status">{{ message() }}</p>
    @if (donnees(); as ateliers) {
      @if (ateliers.length === 0) { <p>Aucun atelier.</p> }
      @else { <ul>@for (atelier of ateliers; track atelier.id) { <li>{{ atelier.titre }} — {{ atelier.places }} place(s)</li> }</ul> }
    }
  </section>`,
})
export class Catalogue implements OnDestroy {
  private http = inject(HttpClient);
  private requete: Subscription | undefined;
  private generation = 0;
  attente = signal(false);
  message = signal('Prêt');
  donnees = signal<Atelier[] | null>(null);
  private invalider() { this.generation += 1; this.requete?.unsubscribe(); this.requete = undefined; }
  charger(mode: string) {
    this.invalider();
    const courant = this.generation;
    this.attente.set(true); this.message.set('Chargement…'); this.donnees.set(null);
    this.requete = this.http.get<unknown>('/api/catalogue', { params: { mode } }).subscribe({
      next: brut => {
        if (courant !== this.generation) return;
        try {
          this.donnees.set(lireCatalogue(brut)); this.message.set('Lecture terminée.');
        } catch { this.message.set('Réponse de forme invalide.'); }
        this.attente.set(false);
      },
      error: () => { if (courant === this.generation) { this.attente.set(false); this.message.set('Lecture refusée.'); } },
    });
  }
  annuler() { this.invalider(); this.attente.set(false); this.donnees.set(null); this.message.set('Lecture annulée.'); }
  ngOnDestroy() { this.invalider(); }
}
''',
      task:
          'Depuis catalogue/angular/ et avec Node 24, prépare les dépendances du verrou par `npm ci --ignore-scripts --no-audit --no-fund --registry=https://registry.npmjs.org`, puis lance `npm run build` et `npm test`. Lis le README avant la référence. Pour les essais manuels, démarre `node ./shared/server.mjs` depuis catalogue/ et `npm run dev` depuis angular/ dans un second terminal. Vérifie GET normal, vide, corps invalide, 503, répétition d’un clic lent puis normal, annulation et retrait/remontage. Observe chaque réponse dans Réseau, puis appelle la route directe. Au remontage, Angular revient à Normal/Prêt et attend un clic Charger. Note séparément statut HTTP, affichage, forme JSON et console. Arrête les deux serveurs avec Ctrl+C. Le banc browser/ du README complète les essais manuels dans un vrai Chromium ; les tests TestBed utilisent jsdom.',
      question:
          'La sélection du mode change pendant une attente, sans clic sur Charger. Quelle attente le projet fait-il ?',
      answers: [
        'La lecture est remplacée immédiatement parce que tout changement de select relance fetch.',
        'Aucune nouvelle lecture : seul le bouton déclenche le contrat choisi.',
        'Le serveur annule une mutation déjà effectuée.',
      ],
      correct: 1,
      explanation:
          'Le composant Angular reçoit explicitement la valeur au clic. Le contraste empêche de confondre choix d’interface et émission d’une demande réseau.',
      independentPractice:
          'Remplace le catalogue témoin par une liste de ressources à toi. Dessine le cycle idle/loading/ready/error et ajoute la récupération après erreur sans perdre une liste acceptée si cela respecte ton contrat. Provoque une réponse ancienne qui arrive après une nouvelle et explique ce que garantit et ne garantit pas le client.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'https://angular.dev/guide/http/making-requests',
        'https://angular.dev/guide/components/lifecycle#ngondestroy',
        'https://rxjs.dev/api/index/class/Subscription',
      ],
      objectives: [
        r'''Assembler chargement, vide, succès, refus et annulation''',
        r'''Conserver la responsabilité de nettoyage au composant propriétaire''',
      ],
      requiresPractice: true,
      estimatedMinutes: 90,
      sections: [
        LessonSection(
          'Prérequis et ordre',
          'Avant cette étape, faire les premiers pas Angular, le préliminaire local `angular-deep-v4-json-unknown-contract`, puis `angular-deep-v2-http-subscription`. Le local TypeScript/HTTP précède ainsi la première lecture réseau qui suppose une forme de réponse. La séquence v3 sur Observable et les opérateurs reste antérieure au cours HTTP approfondi ; ce projet n’emploie pas de nouvel opérateur RxJS.',
        ),
        LessonSection(
          'Génération et publication',
          'Une génération est ici un numéro local, sans rapport avec un nombre de requêtes exécutées par le serveur. invalider augmente ce numéro et désabonne la demande ancienne ; courant le capture avant la souscription. next et error comparent courant au numéro encore actif avant de changer les signaux. Les champs null et tableau vide sont distingués : null signifie aucune liste à afficher, [] signifie résultat vide accepté. Les boutons restent activables pendant la lecture pour pouvoir la remplacer ou l’annuler. Le nettoyage avant chaque nouvelle demande et dans ngOnDestroy ne garantit pas un rollback serveur.',
        ),
        LessonSection(
          'Fichiers et exécution prévue',
          'Référence complète : catalogue/angular/, package-lock.json et serveur catalogue/shared/server.mjs. Versions fixées : Angular/CLI/build 21.0.0, RxJS 7.8.2, TypeScript 5.9.3, Vitest 4.1.12 et jsdom 27.2.0 pour les tests. Node 24 convient à la compatibilité Angular 21 ; Node 26 et TypeScript 6 ne conviennent pas à cette ligne. npm ci prépare les dépendances locales officielles sans installation globale ; npm run build compile, npm test exécute une seule fois, npm run dev démarre le développement. provideHttpClient() reste explicite dans la référence. Garder tout catalogue/ pour les imports partagés.',
        ),
        LessonSection(
          'État de preuve',
          'Séparer trois preuves : TypeScript strict et neuf contrats Node pour le code partagé ; sept tests TestBed/HttpTestingController avec vrais templates Angular sous jsdom ; scénarios sur le build Angular dans Chromium pour le DOM, les clics, l’annulation et le retrait/remontage. Six tests TestScheduler supplémentaires vérifient les chronologies RxJS, dont completion qui émet immédiatement la valeur en attente de debounce et erreur qui ne l’émet pas. Le backend HTTP de test est fourni après provideHttpClient(). Une requête annulée ne peut plus être flushée : ce cas prouve le désabonnement, sans simuler une réponse livrée après annulation. Aucun de ces essais de lecture ne valide une réservation persistante.',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          'Le compteur places vaut zéro. Le garde doit-il le refuser ?',
          [
            'Oui, zéro signifie JSON mal formé.',
            'Non, c’est une valeur entière de domaine acceptée par le contrat.',
            'Seulement si Angular compile en production.',
          ],
          1,
          'Une borne métier valide ne devient pas absente : vide et zéro restent des résultats différents du refus.',
        ),
      ],
    ),
  ],
  'vue': [
    Lesson(
      id: 'vue-local-v4-http-promises',
      title: r'''Comprendre une lecture HTTP et ses deux attentes''',
      chapter: r'''04 · Préliminaires asynchrones locaux''',
      body:
          r'''Une requête HTTP envoie une méthode et une adresse puis reçoit un statut, des en-têtes et un corps. GET consulte ici des données sans créer de réservation. JSON est du texte de transport : un corps décodable peut encore avoir la mauvaise forme. Une Promise représente un résultat futur réussi ou rejeté. Une fonction async retourne une Promise ; await suspend sa continuation jusqu’à la résolution sans bloquer la saisie du navigateur. Fetch résout aussi pour un 404 ou 503 : teste response.ok ou status avant de traiter un succès. response.json() lit ensuite le corps une fois et retourne lui aussi une Promise ; un JSON tronqué peut donc échouer après une réponse HTTP réussie. Le petit lecteur retourne un titre seulement après contrôle de l’objet non nul, de la propriété et du type textuel. Un try/catch chez l’appelant traite le refus. Le projet ultérieur reprendra ces deux attentes avant d’ajouter watch, nettoyage et génération de requête. Une liste vide et une erreur auront des états distincts.''',
      example:
          r'''// First HTTP/Promise exercise, before any framework hook or lifecycle API.
export async function lireTitre(url, transporter = fetch) {
  const reponse = await transporter(url);
  if (!reponse.ok) throw new Error(`HTTP ${reponse.status}`);
  const brut = await reponse.json();
  if (typeof brut !== 'object' || brut === null ||
      !('titre' in brut) || typeof brut.titre !== 'string' || brut.titre.trim() === '') {
    throw new Error('Titre invalide');
  }
  return brut.titre;
}
''',
      task:
          r'''Décompresse le projet et ouvre un terminal dans le dossier catalogue. Avec Node 24, lance `node --test --test-name-pattern="first HTTP lesson" shared/contract.test.mjs`. Le test appelle le lecteur avec un titre valide, un statut 503, une erreur de décodage et plusieurs valeurs invalides. Pour chaque appel, prédis si le lecteur demande le corps de la réponse et note ce qu’il renvoie ou rejette. Essaie ensuite le petit programme ci-dessous sans lancer de serveur.''',
      question:
          r'''Le statut est 200 mais response.json() reçoit un JSON tronqué. Que devient la lecture ?''',
      answers: [
        'Elle réussit forcément grâce à 200.',
        'La lecture du corps peut rejeter ; le catch publie une erreur distincte du catalogue vide.',
        'Vue répare le JSON côté navigateur.',
      ],
      correct: 1,
      explanation:
          r'''Le statut HTTP et le décodage du corps sont deux étapes. Fetch peut réussir puis json() rejeter ; une liste vide valide donne ready avec [], pas error.''',
      independentPractice:
          r'''Construis une lecture de titres avec les trois formes : chargement, succès vide, échec. Donne une prédiction avant chaque appel et une panne inédite puis sa reprise. Explique pourquoi async ne déplace pas un calcul synchrone lourd dans un autre thread.''',
      codeLanguage: r'''JavaScript''',
      documentTopics: [
        'mdn-js-guide-f6dd9112161a36b99efd',
        'mdn-js-guide-cb83298678e6d89619fe',
        'mdn-js-guide-fff8197cda1b54d7955d',
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch',
      ],
      objectives: [
        r'''Expliquer les deux attentes fetch et json''',
        r'''Distinguer statut HTTP, syntaxe JSON et forme métier''',
      ],
      requiresPractice: true,
      estimatedMinutes: 65,
      sections: [
        LessonSection(
          r'''Module et fonctions''',
          r'''Un fichier .mjs est un module JavaScript : export rend une fonction réutilisable et import la récupère. url est son paramètre d’adresse. transporter est une fonction reçue en paramètre ; si elle est absente, = fetch choisit la fonction standard. Un test peut ainsi fournir un transport témoin sans navigateur. async transforme le retour en Promise. await récupère sa valeur, ou interrompt la fonction si la Promise rejette. Le test appelant capture ce rejet avec assert.rejects ; l’application utilise try/catch.''',
        ),
        LessonSection(
          r'''Contrôle des valeurs''',
          r'''Un objet réunit des propriétés nommées, lues par point. typeof renvoie le type primitif ; null demande son test distinct car typeof null vaut object. in teste si un nom de propriété existe. || signifie ou et s’arrête au premier contrôle qui échoue ; ! inverse la condition. trim produit le texte sans espaces aux extrémités. throw new Error rejette le trajet courant ; return transmet le titre accepté. Les chevrons restent du texte : le parseur ne crée aucun HTML.''',
        ),
        LessonSection(
          r'''Deux attentes et des refus séparés''',
          r'''await transporter reçoit d’abord une réponse HTTP. ok demande un statut de réussite ; un 503 peut donc donner une Response puis notre throw. await reponse.json lit ensuite son corps : un JSON tronqué peut rejeter ici. Un objet {titre:4} est JSON valide mais son champ n’est pas textuel et le garde le refuse. Un appelant qui affiche une liste doit encore distinguer [] accepté et une erreur. async n’envoie pas un calcul synchrone lourd dans un autre thread.''',
        ),
        LessonSection(
          'Observer les deux attentes sans réseau',
          'Crée essai.mjs dans catalogue, à côté du dossier shared, puis lance `node essai.mjs`. La fonction témoin fournit la réponse à la place de fetch. Avec le statut 200, attends « Corps lu » puis « Bois ». Remplace 200 par 503 et relance. Seul « HTTP 503 » apparaît. Rétablis 200 puis remplace le titre par le nombre 4. La lecture du corps a lieu, puis le contrôle du titre échoue. Ces essais isolent le lecteur JavaScript avant son utilisation dans Vue.',
          code: r'''import { lireTitre } from './shared/lire-titre.mjs';

const statut = 200;
const temoin = async () => ({
  ok: statut >= 200 && statut < 300,
  status: statut,
  json: async () => {
    console.log('Corps lu');
    return { titre: 'Bois' };
  },
});
try {
  console.log(await lireTitre('/atelier', temoin));
} catch (erreur) {
  console.log(erreur.message);
}''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          'Le serveur répond avec le statut 503 et un corps contenant un titre valide. Que fait lireTitre ?',
          [
            'Il lit le titre puisque le JSON est valide.',
            'Il signale HTTP 503 avant de demander le corps.',
            'Il renvoie une liste vide.',
          ],
          1,
          'Le premier await fournit une réponse dont ok vaut false. Le throw interrompt la fonction avant l’appel à json().',
        ),
      ],
    ),
    Lesson(
      id: 'vue-project-v4-http-catalogue',
      title: 'Livrer un catalogue Vue avec erreurs distinctes',
      chapter: '13 · Projets complets et contrats vérifiables',
      body:
          'Le composant complet sépare sélection, état de requête et contenu rendu. `ref` rend visible la valeur dans le template ; watch relance la lecture quand la sélection change. Une liste vide est un succès qui a son propre message. `fetch` résout également quand le serveur répond 503 : le lecteur vérifie `ok` avant de lire le corps. `response.json()` est lui-même asynchrone et peut échouer ; puis le parseur traite sa sortie comme `unknown`. L’état error ne remplace jamais un état prêt parce qu’une réponse plus ancienne arrive en retard. Les titres réseau sont interpolés comme texte du template Vue, pas comme HTML injecté. Le bouton Retirer le catalogue détruit le composant ; une lecture active est annulée et invalidée avant remonter une instance neuve. Ce projet illustre la lecture, pas la création ou la gestion d’une réservation persistante.',
      example: r'''<script setup>
import { ref, watch, onUnmounted } from 'vue';
import { creerLecteur } from '../../shared/lecture.mjs';
const mode = ref('normal');
const etat = ref({ kind: 'idle' });
const lecteur = creerLecteur(nouveau => { etat.value = nouveau; });
watch(mode, (valeur, ancien, onCleanup) => {
  onCleanup(() => lecteur.annuler());
  void lecteur.charger('/api/catalogue?mode=' + encodeURIComponent(valeur));
}, { immediate: true, flush: 'sync' });
onUnmounted(() => lecteur.fermer());
function reprendre() { void lecteur.charger('/api/catalogue?mode=' + encodeURIComponent(mode.value)); }
</script>
<template>
  <section aria-labelledby="catalogue" :aria-busy="etat.kind === 'loading'">
    <h2 id="catalogue">Choisir une lecture</h2>
    <label for="mode">Scénario de la fixture</label>
    <select id="mode" v-model="mode">
      <option value="normal">Normal</option><option value="vide">Vide</option>
      <option value="invalide">Forme invalide</option><option value="indisponible">HTTP 503</option><option value="lent">Lent</option>
    </select>
    <button type="button" @click="reprendre">Relancer la lecture</button>
    <button type="button" @click="lecteur.annuler()">Annuler</button>
    <p role="status">{{ etat.kind === 'loading' ? 'Chargement…' : etat.kind === 'ready' ? 'Lecture terminée.' : etat.kind === 'idle' ? 'Lecture annulée.' : 'Lecture refusée.' }}</p>
    <p v-if="etat.kind === 'error'">{{ etat.message }}</p>
    <template v-if="etat.kind === 'ready'">
      <p v-if="etat.donnees.length === 0">Aucun atelier.</p>
      <ul v-else><li v-for="atelier in etat.donnees" :key="atelier.id">{{ atelier.titre }} — {{ atelier.places }} place(s)</li></ul>
    </template>
  </section>
</template>
''',
      task:
          'Dans catalogue/vue/ et avec Node 24, lance `npm ci --ignore-scripts --no-audit --no-fund --registry=https://registry.npmjs.org` puis `npm run build`. Travaille depuis les consignes README avant la référence. Pour les essais manuels, démarre le serveur shared/server.mjs depuis catalogue/ et npm run dev depuis vue/. Passe par normal/vide/invalide/503/lent ; Annuler garde l’enfant et son choix, Relancer reprend. Retire pendant une lecture lente, puis remonte : Normal et une nouvelle lecture reviennent. Au clavier, atteins le sélecteur, la reprise et le retrait. Le banc browser/ teste aussi un ancien succès/refus et un json() tardif avec le vrai watch Vue. Garde ces observations distinctes du script Node et arrête les serveurs avec Ctrl+C.',
      question:
          'Le fetch reçoit un 503. Quel fait est vrai avant le traitement du corps ?',
      answers: [
        'La promesse fetch rejette toujours pour tout statut 4xx/5xx.',
        'Fetch peut fournir une Response ; le programme contrôle `ok` pour traiter un statut non réussi comme erreur applicative.',
        'La réponse doit être un tableau TypeScript valide par défaut.',
      ],
      correct: 1,
      explanation:
          'Fetch rejette certains échecs de transport, pas simplement parce que le statut HTTP n’est pas dans la famille 2xx. Le projet garde ainsi HTTP refusé distinct d’une erreur de décodage JSON.',
      independentPractice:
          'Fais évoluer l’application en trois vues (catalogue, détail et favoris locaux) sans déplacer chaque état local dans un magasin global. Teste une ressource absente, une liste vide, une réponse JSON incorrecte et un retry. Décris la persistance absente et l’autorisation qui devrait encore vivre côté serveur.',
      codeLanguage: 'Vue',
      documentTopics: [
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch',
        'vue-manual-8b6c362965d8519f4f0c',
        'vue-manual-d17d17d50d681c1afb42',
      ],
      objectives: [
        r'''Construire une vue Vue à états explicites''',
        r'''Invalider succès et refus obsolètes à chaque changement ou démontage''',
      ],
      requiresPractice: true,
      estimatedMinutes: 100,
      sections: [
        LessonSection(
          r'''Fichiers et version''',
          r'''catalogue/vue/ fournit package.json, package-lock.json, vite.config.mjs, index.html, main.js, App.vue et Catalogue.vue, avec versions directes Vue 3.5.13/Vite 6.1.0/plugin 5.2.1. npm ci prépare les dépendances officielles locales du verrou ; npm run build compile les vrais SFC et npm run dev utilise le proxy /api vers le serveur fourni. Conserver tout catalogue/ car les imports mènent au lecteur partagé. Sans réseau ni cache préparé, garder le refus d’environnement au lieu d’inventer une réussite.''',
        ),
        LessonSection(
          r'''Préalables locaux et nettoyage''',
          r'''Lire vue-local-v4-http-promises, puis vue-pro-6-1 pour watch et onCleanup. Le premier développe HTTP/Promise/JSON sans dépendre d’un autre cours ; le second enseigne la synchronisation et le nettoyage. immediate:true démarre une première lecture. flush:sync est réservé ici à une chaîne simple ; les watchers synchrones ne sont pas mis en lot. onCleanup annule au changement ; onUnmounted ferme le lecteur. Un watcher créé synchroniquement en setup s’arrête automatiquement au démontage. v-if retire le composant enfant ; l’ancienne instance n’est pas réutilisée au remontage.''',
        ),
        LessonSection(
          r'''Lecteur et portée''',
          r'''Le fichier partagé lecture.mjs garde generation, controle et ferme dans la portée de creerLecteur : chaque composant en reçoit une instance. Chaque charger invalide l’ancien numéro puis capture courant ; autorise compare le numéro et le booléen ferme avant de publier ready ou error. AbortController peut arrêter un transport coopératif ; la génération protège aussi contre ceux qui ignorent abort et contre un décodage de corps déjà lancé. finally ne nettoie que le contrôle encore courant. fermer rend l’instance inutilisable ; annuler permet un nouvel essai. Ce contrat ne garantit pas l’annulation d’une mutation serveur.''',
        ),
        LessonSection(
          r'''Contre-exemple debounce retenu''',
          r'''Un ancien résultat peut arriver pendant le délai de silence lorsque debounce précède la sélection de la nouvelle lecture. t=100 nouvelle frappe, t=150 ancienne réponse, t≈350 seulement nouvelle émission : ce contre-exemple ne viole pas le contrat v3, qui porte sur les valeurs déjà émises après debounce. Le projet Vue nouveau n’a pas de debounce : le changement de mode simple invalide immédiatement l’ancienne tentative.''',
        ),
        LessonSection(
          r'''Preuve''',
          r'''Les contrats Node vérifient le lecteur et le parseur sans Vue. Le build Vite compile les vrais SFC. Le banc Chromium charge ce build, exécute watch, onCleanup et onUnmounted, puis vérifie normal/vide/invalide/503/reprise, annulation et retrait/remontage. Un fetch contrôlé ignore volontairement abort pour livrer un ancien succès/refus ou terminer json() après annulation/retrait ; la vue courante doit rester intacte. Les statuts HTTP ordinaires sont testés séparément sur le vrai serveur local. Ce banc navigateur est distinct d’un DOM simulé et ne prouve ni persistance ni mutation serveur.''',
        ),
      ],
    ),
  ],
  'nextjs': [
    Lesson(
      id: 'nextjs-deep-v4-query-parameters-repeat',
      title: 'Valider les paramètres d’URL répétés',
      chapter: '07 · Route Handlers et HTTP',
      body:
          'Un Route Handler s’exécute dans `app/` et reçoit une requête Web. Une query string transporte des valeurs textuelles dans l’URL ; elle n’est ni un objet TypeScript, ni une autorisation. Une lecture simple `get("mode")` fournit la première valeur et masque la possibilité qu’une clé apparaisse plusieurs fois. `getAll("mode")` retourne toutes les valeurs : le contrat de ce service refuse les doublons au lieu de laisser un client et un journal d’audit interpréter différemment la même adresse. Le handler valide aussi une valeur absente ou inconnue et renvoie un statut HTTP explicite. `Cache-Control: no-store` est posé dans cette réponse pédagogique pour ne pas réutiliser une fixture par scénario. Les règles de cache propres à la version du framework sont distinctes des en-têtes HTTP ; cette ligne n’est pas une démonstration de toute politique Next.js.',
      example: r'''import { lireCatalogue } from './catalogue.mjs';

export const MODES = ['normal', 'vide', 'invalide', 'indisponible', 'lent'];
const catalogue = [
  { id: 'bois', titre: 'Bois <débutant>', places: 4 },
  { id: 'papier', titre: 'Papier', places: 0 },
];

export function preparerReponse(url) {
  const adresse = new URL(url);
  const modes = adresse.searchParams.getAll('mode');
  // Exactly one value when supplied: get() alone would hide repetitions.
  const mode = modes.length === 0 ? 'normal' : modes[0];
  if (modes.length > 1 || !MODES.includes(mode)) {
    return { status: 400, body: { erreur: 'Un mode connu, fourni une seule fois, est attendu.' }, delay: 0 };
  }
  if (mode === 'indisponible') return { status: 503, body: { erreur: 'Catalogue indisponible.' }, delay: 0 };
  if (mode === 'invalide') return { status: 200, body: [{ id: 'bois', titre: 'Bois', places: '4' }], delay: 0 };
  const body = mode === 'vide' ? [] : catalogue;
  // Producer and consumer enforce the same shape except the deliberate bad fixture.
  return { status: 200, body: lireCatalogue(body), delay: mode === 'lent' ? 600 : 0 };
}

export async function repondreCatalogue(requete) {
  if (requete.method !== 'GET') return Response.json({ erreur: 'Méthode refusée.' }, { status: 405, headers: { Allow: 'GET' } });
  const plan = preparerReponse(requete.url);
  if (plan.delay) await new Promise(resolve => setTimeout(resolve, plan.delay));
  return Response.json(plan.body, { status: plan.status, headers: { 'Cache-Control': 'no-store' } });
}
''',
      task:
          'Lis la section Next.js URL Query Parameters et le contrat de `URLSearchParams.getAll()`. Utilise l’API de la fixture : mode absent, vide, invalide, 503, inconnu et mode répété. Pour chacun note le statut, les en-têtes et le JSON. Ajoute un paramètre `tag` répété, puis documente explicitement si ton nouveau contrat accepte plusieurs valeurs ordonnées ou les refuse.',
      question:
          'Pourquoi le handler utilise-t-il getAll() puis vérifie la cardinalité ?',
      answers: [
        'Parce que URLSearchParams interdit get().',
        'Parce qu’un paramètre répété doit être détecté au lieu de choisir silencieusement sa première occurrence.',
        'Pour exécuter automatiquement la validation TypeScript du corps.',
      ],
      correct: 1,
      explanation:
          'La query string est une liste de couples potentiellement répétés. La décision de refus est une politique explicite de ce projet, distincte des valeurs qu’un autre contrat pourrait accepter comme tableau.',
      independentPractice:
          'Conçois un endpoint de filtre à plusieurs tags. Choisis et documente la sémantique de répétition, l’ordre, la valeur vide et le dépassement de limite. Fais des requêtes HTTP directes, incluant une clé répétée, et distingue refus syntaxique, ressource absente et erreur de dépendance.',
      codeLanguage: 'JavaScript',
      documentTopics: [
        'https://nextjs.org/docs/app/api-reference/file-conventions/route#url-query-parameters',
        'https://developer.mozilla.org/en-US/docs/Web/API/URLSearchParams/getAll',
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch',
      ],
      objectives: [
        r'''Définir le contrat des valeurs répétées dans une query string''',
        r'''Vérifier méthode, statut, corps et en-tête séparément''',
      ],
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Prérequis locaux',
          'Lire localement la forme URL absolue, les méthodes HTTP, un objet JavaScript, `Response.json` et les Promesses. Le projet ne réclame ni TypeScript ni la leçon préalable Next sur `params` dynamiques. Il complète plutôt `nextjs-zero-route-json`/`nextjs-zero-tests-api` avec la frontière de cardinalité des paramètres répétés.',
        ),
        LessonSection(
          'Ordre et insertion',
          'Après les premiers pas sur page/layout et nextjs-zero-tests-api, avant le projet catalogue. Lire d’abord une URL, les méthodes HTTP et les deux attentes fetch/json. La répétition d’un paramètre est une règle de contrat locale, pas une autorisation ni une garantie de cache.',
        ),
        LessonSection(
          'Résultat standard',
          'Contrat attendu : absent 200 normal ; vide 200 [] ; invalide 200 forme incorrecte volontaire ; indisponible 503 ; vide de paramètre, inconnu et doublon 400 ; POST 405. Les tests Node appellent le handler partagé. Le banc navigateur appelle aussi l’API du serveur Next construit, puis vérifie statut, JSON et no-store ; le 405 y provient de la méthode non exportée par la route Next. Conserver ces deux reçus distincts.',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          'Quand le corps est JSON mais que le serveur répond 503, quel test faut-il faire avant `response.json()` ?',
          [
            'response.ok et status selon le contrat HTTP.',
            'typeof response === "array".',
            'Lire deux fois le corps puis comparer.',
          ],
          0,
          'Fetch résout sur une réponse HTTP avec erreur ; le code doit inspecter le statut avant de traiter les données.',
        ),
      ],
    ),
    Lesson(
      id: 'nextjs-project-v4-routed-catalogue-contract',
      title: 'Relier une page Next à un Route Handler testable',
      chapter: '13 · Projets complets et contrats vérifiables',
      body:
          'La page App Router montre le catalogue et le composant client demande ses données au même chemin que la route `app/api/catalogue/route.js`. Le Route Handler adapte seulement la requête à l’objet Request/Response standard et partage le même contrat pur que les essais Node. `GET` est exporté ; la route standard traite le code métier et les entêtes. Un paramètre de mode existe uniquement pour tester les états et ne serait pas un paramètre de production à exposer. Le composant cliente conserve attente, succès et erreur ; le serveur demeure l’autorité pour une future mutation et l’identité. L’application affiche les chaînes interpolées par React comme texte. La réponse demande `no-store`, mais Next, un CDN, le navigateur ou une couche proxy peuvent avoir leurs règles propres : la preuve doit inspecter les requêtes réelles. L’exécution Node du handler partagé n’établit ni importabilité par Next, ni hydratation, ni navigation de production.',
      example:
          r'''import { repondreCatalogue } from '../../../../shared/api.mjs';
export async function GET(requete) { return repondreCatalogue(requete); }
''',
      task:
          'Depuis catalogue/ et avec Node 24, rejoins next/ puis lance `npm ci --ignore-scripts --no-audit --no-fund --registry=https://registry.npmjs.org`, `npm run build` et `npm start`. Ouvre `/`, puis `/api/catalogue?mode=normal`, une valeur inconnue et deux valeurs mode répétées. Vérifie Réseau, cache, en-tête, statut et rendu ; un POST direct doit recevoir 405. Sur la page, choisis Lent, clique Charger et vérifie la requête en attente. Retirer sur le parent fait disparaître les contrôles de l’enfant. Monter revient à Normal et démarre une nouvelle lecture ; l’ancienne réponse ne doit pas modifier cette instance. Recommence séparément avec Annuler : l’enfant et son choix Lent restent montés. Conserve les observations et la console ; si la réponse était déjà arrivée avant le retrait, recommence. Arrête le serveur avec Ctrl+C. Le README explique aussi npm run dev et le banc browser/ qui livre des réponses tardives contrôlées.',
      question:
          'Quel résultat l’essai Node du handler standard prouve-t-il à lui seul ?',
      answers: [
        'Que Next a découvert et compilé `app/api/catalogue/route.js`.',
        'Que le gestionnaire partagé Web renvoie les statuts/corps testés dans Node.',
        'Que le navigateur a hydraté le composant client.',
      ],
      correct: 1,
      explanation:
          'Le test importe directement l’adaptateur standard, pas le framework. Routage, compilation, cache et rendu sont des preuves distinctes.',
      independentPractice:
          'Ajoute une page de détail avec un identifiant inconnu, un état absent et un lien rechargeable directement. Trace les frontières serveur/client et garde toute vérification de session côté serveur. Pour une mutation, ne traite jamais un appel POST disponible comme automatiquement autorisé.',
      codeLanguage: r'''JavaScript''',
      documentTopics: [
        'https://nextjs.org/docs/app/getting-started/route-handlers',
        'https://nextjs.org/docs/app/api-reference/file-conventions/route#url-query-parameters',
        'https://nextjs.org/docs/app/getting-started/caching',
      ],
      objectives: [
        r'''Relier page App Router et Route Handler complet''',
        r'''Séparer preuve standard et preuve de routage/rendu Next''',
      ],
      requiresPractice: true,
      estimatedMinutes: 105,
      sections: [
        LessonSection(
          'Fichiers et environnement',
          'catalogue/next/ fournit package et verrou npm, page serveur, parent client CataloguePanel.js, enfant Catalogue.js, layout et route. La page importe le parent ; use client autorise useState et le clic local. Versions fixées : Next 16.0.10 et React/React DOM 19.2.3. next.config.mjs donne la racine commune à Turbopack et au traçage pour les imports de shared/. Garder tout catalogue/ ; npm run build produit le build de production et npm start le sert localement. Le serveur Node séparé n’est pas nécessaire pour Next.',
        ),
        LessonSection(
          'Annuler ou démonter',
          'Le parent garde visible et rend conditionnellement Catalogue. Retirer met visible à false : React retire l’enfant, détruit son état local et appelle le nettoyage de useEffect, qui ferme son lecteur. Monter crée une nouvelle instance avec le mode Normal et son propre lecteur. Annuler appelle seulement annuler sur le lecteur courant : le composant et son sélecteur restent montés, puis Charger permet une reprise. Le délai Lent de 600 ms est un témoin ; vérifie la requête en attente plutôt que supposer sa durée. Strict Mode peut ajouter un cycle setup/nettoyage en développement. Ces actions de lecture ne promettent aucun rollback de mutation serveur.',
        ),
        LessonSection(
          'Prérequis ordonnés',
          'Avoir lu les premiers pas App Router, page/layout, composant client, HTTP/JSON/Promise et leçon API locale précédente. Pour un usage réel de compte : session serveur, authorization par ressource et mutation transactionnelle sont requis ; cette fixture ne l’implémente pas.',
        ),
        LessonSection(
          'Preuve et cache',
          'Les neuf contrats standards vérifient le handler et le lecteur partagés sans Next. Le build Next/Turbopack compile la page et découvre la route ; le banc Chromium utilise ensuite next start, appelle l’API réelle et exerce les hooks React hydratés, les boutons et le nettoyage. Les anciens succès/refus et décodages contrôlés qui ignorent abort ne doivent pas écraser la vue. Le reçu vérifie aussi no-store sur les réponses GET. Cette page préconstruite et cette route ne démontrent pas tout le SSR, la navigation, une politique de cache CDN ou une persistance de compte.',
        ),
      ],
    ),
  ],
  'tailwindcss': [
    Lesson(
      id: 'tailwindcss-deep-v2-theme-source',
      title: r'''Relier un thème aux classes complètes réellement détectées''',
      chapter: '09 · Thème, détection et variantes',
      body:
          r'''Cette leçon enrichit la leçon v2 existante et conserve son identifiant. Tailwind examine les sources comme du texte et ne calcule pas les interpolations JavaScript. Les noms de classes doivent apparaître entièrement dans les sources prises en compte. Avec source(none), la détection automatique est désactivée ; @source désigne les fichiers HTML par rapport à la feuille. @theme définit des variables alimentant des familles d’utilitaires : la référence v2 crée --color-mission et --breakpoint-large, contrairement à une simple variable :root. La galerie réutilise le thème par défaut pour isoler détection et rôles HTML. Une table de variantes contient des chaînes complètes plutôt que bg-${couleur}-600. Les deux CSS fournis ont été réellement compilés avec Tailwind/CLI 4.1.0 ; toute modification des sources exige une nouvelle compilation. Aucune classe ajoutée au DOM après construction ne provoque sa génération. Ni détection source ni couleur ne valident un état métier ou une autorisation serveur.''',
      example: r'''/* styles.css */
@import "tailwindcss" source(none);
@source "./site.html";

@theme {
  --color-mission: #12436b;
  --breakpoint-large: 60rem;
}

:root { --largeur-lecture: 65ch; }

<!-- site.html, fichier séparé -->
<!doctype html><html lang="fr"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Classes complètes</title><link rel="stylesheet" href="sortie.css">
</head><body>
<main class="mx-auto max-w-3xl p-6">
  <h1 class="text-2xl font-bold">Choisir une mission</h1>
  <section class="grid gap-4 large:grid-cols-2" aria-label="Missions">
    <article class="rounded-lg border p-4"><h2 class="font-bold">Papier</h2><p>Deux places</p>
      <button type="button" class="bg-mission px-4 py-2 text-white hover:bg-blue-900 focus-visible:outline-2 focus-visible:outline-offset-2">Préparer</button>
    </article>
    <article class="rounded-lg border p-4"><h2 class="font-bold">Bois</h2><p>Complet</p>
      <button type="button" disabled class="bg-gray-200 px-4 py-2 text-gray-800">Indisponible</button>
    </article>
  </section>
</main></body></html>
''',
      task:
          'Dans catalogue/tailwind/, avant de consulter le modèle, écris trois états explicitement complets. Les CSS de référence sont fournis pour une consultation hors ligne. Pour compiler ta modification avec Node 24, prépare le CLI local du verrou par `npm ci --ignore-scripts --no-audit --no-fund --registry=https://registry.npmjs.org`, puis lance `npm run css` et `npm run theme`. Cherche dans sortie.css chaque token complet, retire temporairement un @source, compare la règle absente, puis restaure. Sans réseau ni cache préparé, conserve le refus d’environnement. Ne confonds pas une chaîne présente dans un fichier CSS avec une source de classes scannée.',
      question:
          r'''Pourquoi la chaîne `bg-${couleur}-600` peut-elle ne pas produire les deux règles voulues ?''',
      answers: [
        'Tailwind évalue toujours le code JS et trouve automatiquement la valeur de couleur en runtime.',
        'Le scan source statique cherche les tokens complets et ne reconstruit pas cette expression dynamique.',
        'Le navigateur n’accepte aucune classe de couleur.',
      ],
      correct: 1,
      explanation:
          'Le scan Tailwind 4 lit les sources comme texte plutôt qu’en exécutant les programmes ; des chaînes complètes ou un enregistrement explicite des sources rendent la sortie déterminable au build.',
      independentPractice:
          'Conçois une table de composants avec variante ton, focus, disabled et mode sombre. Remets le tableau des classes complètes, la liste des sources scannées, le CSS généré et un cas extrême qui montre que le rôle HTML reste correct si la classe manque.',
      codeLanguage: 'CSS',
      documentTopics: [
        'https://tailwindcss.com/docs/detecting-classes-in-source-files',
        'https://tailwindcss.com/docs/theme',
      ],
      objectives: [
        r'''Relier thème, sources et classes complètes sans dupliquer la leçon v2''',
        r'''Préparer une galerie autonome avec état de compilation explicite''',
      ],
      requiresPractice: true,
      estimatedMinutes: 55,
      sections: [
        LessonSection(
          r'''Une leçon existante enrichie''',
          r'''Conserver le même id et les sauvegardes de tailwindcss-deep-v2-theme-source. La section thème v2 reste son apprentissage de départ : @theme crée --color-mission et --breakpoint-large. Le delta ajoute la galerie de deux pages statiques et son registre de sources. Aucune deuxième leçon obligatoire de détection n’est insérée.''',
        ),
        LessonSection(
          r'''Table de variantes complète''',
          r'''Une table JavaScript pourrait associer succes à "border-green-800 bg-green-50 text-green-950", erreur à "border-red-800 bg-red-50 text-red-950" et attente à "border-blue-800 bg-blue-50 text-blue-950". Ces chaînes complètes sont détectables ; construire bg-${couleur}-600 par concaténation ne l’est pas forcément. La galerie fournie écrit directement toutes les classes dans son HTML et n’exige donc pas JavaScript.''',
        ),
        LessonSection(
          r'''Conserver le thème v2''',
          r'''La feuille de galerie est autonome avec le thème par défaut. theme-v2/styles.css conserve @theme avec --color-mission: #12436b et --breakpoint-large: 60rem, et son site.html reste séparé. Les mesures Chromium déjà acquises sur ces sources exactes ont trouvé rgb(18, 67, 107), une colonne à 959 px et deux à 960 px avec une racine de 16 px. Ces résultats sont réutilisés par identité des sources et CSS ; ils ne prouvent pas retrait de @source, @theme inline/static ou une autre version.''',
        ),
        LessonSection(
          r'''Fichiers et état de preuve''',
          r'''Référence : catalogue/tailwind/ avec package direct 4.1.0, verrou transitif, entree.css, index.html, detail.html et les deux sortie.css réellement compilés. Le README distingue les sept mesures Chromium déjà obtenues des exercices encore à faire. La présence d’une règle CSS ou une capture ne vaut pas audit de clavier, zoom, mode sombre, contraste ou lecteur écran.''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          'Un `@source` permet au compilateur de détecter un fichier. Quelle garantie n’apporte-t-il pas ?',
          [
            'La vérification du rôle HTML, de l’autorisation métier et du comportement accessible du composant.',
            'L’existence de caractères dans le fichier source.',
            'La présence d’un chemin enregistré dans la directive.',
          ],
          0,
          'La détection de classes est une tâche de build CSS ; elle n’établit pas les contrats du DOM, du serveur ou de la conception accessible.',
        ),
      ],
    ),
    Lesson(
      id: 'tailwindcss-project-v4-stateful-catalogue-gallery',
      title: 'Composer une galerie HTML de composants et de refus lisibles',
      chapter: '13 · Projets complets et contrats vérifiables',
      body:
          'La galerie fixe un rôle HTML avant d’appliquer des utilitaires : liens naviguent, bouton indisponible est disabled, labels nomment les champs et le texte explique les erreurs. Ses classes statiques et sa détection explicite rendent le build prévisible. La page illustre des cartes normale et complète ainsi que des exemples visuels d’attente, d’erreur et de confirmation. Ces états restent statiques : leur texte ne signifie pas qu’une requête ou confirmation métier existe. Le formulaire natif GET ouvre un aperçu sans mutation. Les deux CSS de référence ont été compilés avec Tailwind/CLI 4.1.0 et la galerie a été mesurée dans Chromium à 320/640/960 px. Vérifie toi-même largeur étroite, longues chaînes, focus et taille de texte ; ces mesures limitées ne constituent pas un audit de contraste ou d’accessibilité complet.',
      example: r'''<!doctype html>
<html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Ateliers — catalogue et états</title><link rel="stylesheet" href="sortie.css"></head>
<body class="bg-white text-slate-950 dark:bg-slate-950 dark:text-slate-50">
  <a href="#contenu" class="inline-block p-3 underline focus-visible:outline-2 focus-visible:outline-offset-2">Aller au contenu</a>
  <header class="mx-auto max-w-5xl p-4"><nav aria-label="Principale" class="flex flex-wrap gap-3"><a href="index.html" aria-current="page" class="p-3 underline">Catalogue</a><a href="detail.html" class="p-3 underline">Détail Bois</a></nav></header>
  <main id="contenu" tabindex="-1" class="mx-auto min-w-0 max-w-5xl space-y-8 p-4">
    <h1 class="text-3xl font-bold">Choisir un atelier</h1>
    <p class="max-w-prose">Cette galerie expose séparément des états d’interface. Aucun bouton ne déclenche une réservation serveur.</p>
    <ul class="grid grid-cols-1 gap-4 md:grid-cols-2">
      <li class="min-w-0 rounded border border-slate-500 p-4"><h2 class="text-xl font-semibold">Bois &lt;débutant&gt;</h2><p>4 places disponibles.</p><a href="detail.html" class="mt-4 inline-block min-h-11 rounded bg-blue-800 px-4 py-3 text-white underline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-700">Consulter Bois</a></li>
      <li class="min-w-0 rounded border border-slate-500 p-4"><h2 class="wrap-anywhere text-xl font-semibold">Papier — AtelierAvecUnNomSansEspacesVraimentTrèsLongPourVérifierLaLargeur</h2><p class="wrap-anywhere">Complet : aucune place disponible.</p><button type="button" disabled class="mt-4 min-h-11 rounded border border-slate-500 bg-slate-100 px-4 py-3 text-slate-800 disabled:cursor-not-allowed">Réserver Papier — complet</button></li>
    </ul>
    <section aria-labelledby="erreur" class="rounded border-2 border-red-800 bg-red-50 p-4 text-red-950">
      <h2 id="erreur" class="text-xl font-semibold">Exemple : quantité à corriger</h2>
      <p><a href="#quantite" class="underline focus-visible:outline-2">La quantité doit être un entier entre 1 et 4.</a></p>
      <form action="detail.html" method="get" class="mt-4 grid max-w-md gap-3">
        <label for="quantite" class="font-semibold">Nombre de places</label>
        <p id="aide">De 1 à 4 places. Ce formulaire ouvre un aperçu sans créer de réservation.</p>
        <input id="quantite" name="quantite" type="number" min="1" max="4" step="1" required value="0" aria-invalid="true" aria-describedby="aide refus" class="min-w-0 rounded border-2 border-red-800 bg-white p-3 text-slate-950 focus-visible:outline-2 focus-visible:outline-offset-2">
        <p id="refus">0 est inférieur au minimum. Corrige la quantité avant de préparer l’aperçu.</p>
        <button type="submit" class="min-h-11 rounded bg-blue-800 px-4 py-3 text-white focus-visible:outline-2 focus-visible:outline-offset-2">Préparer l’aperçu</button>
      </form>
      <p class="mt-3">Le message de cette galerie est statique : la page suivante décrit l’aperçu. Une application réelle doit retirer aria-invalid après validation et traiter les refus du serveur.</p>
    </section>
    <section aria-labelledby="attente" class="rounded border border-blue-800 bg-blue-50 p-4 text-blue-950"><h2 id="attente" class="font-semibold">Exemple : attente</h2><p>Lecture en cours — patientez.</p><button type="button" disabled class="mt-3 min-h-11 rounded border border-blue-800 px-4 py-3">Lecture en cours</button><p>Aucune animation ne porte une information indispensable.</p></section>
    <section aria-labelledby="confirmation" class="rounded border border-green-800 bg-green-50 p-4 text-green-950"><h2 id="confirmation" class="font-semibold">Exemple : confirmation</h2><p>Demande enregistrée : 2 places à Bois. Il s’agit du texte témoin de la galerie.</p></section>
  </main>
</body></html>
''',
      task:
          'Construis ta galerie dans catalogue/tailwind/ depuis les exigences du README. Fournis catalogue et détail rechargeables, deux lignes, grand nom sans espace, focus visible et formulaire GET sans mutation. Les CSS de référence permettent une consultation hors ligne ; après modification, prépare le CLI 4.1.0 du verrou par npm ci puis lance npm run css et npm run theme. Inspecte les classes produites et les styles calculés à 320/640/960 px, zoom/texte, mode sombre et focus clavier. Conserve commande, version, erreurs et valeurs mesurées ; sans dépendances ni cache/réseau préparé, garde le refus d’environnement.',
      question:
          'Pourquoi la page précise-t-elle que sa confirmation visuelle n’est pas une vraie réservation ?',
      answers: [
        'Parce qu’un état CSS de confirmation n’exécute pas une mutation serveur ni une persistance.',
        'Parce qu’une couleur verte empêche le HTML.',
        'Parce que Tailwind ne produit que des images.',
      ],
      correct: 0,
      explanation:
          'Une galerie statique sert à étudier les classes et l’HTML. Elle ne fait aucune demande POST et ne doit pas simuler une réussite métier.',
      independentPractice:
          'Livre un tableau de bord de bibliothèque de composants avec un élément réel pour chaque action, élément de navigation et message d’état. Ajoute un cas d’erreur contrôlé par toi, un contenu extrême, un document imprimable et une justification du point de rupture responsive. Joins le CSS produit et vérifie qu’aucune classe dynamique ne manque.',
      codeLanguage: 'HTML',
      documentTopics: [
        'https://tailwindcss.com/docs/installation/tailwind-cli',
        'https://tailwindcss.com/docs/detecting-classes-in-source-files',
        'https://tailwindcss.com/docs/hover-focus-and-other-states',
      ],
      objectives: [
        r'''Composer navigation, formulaires et états sans fausse mutation''',
        r'''Obtenir une feuille CSS et vérifier ses comportements réels dans un navigateur''',
      ],
      requiresPractice: true,
      estimatedMinutes: 120,
      sections: [
        LessonSection(
          'Préalables et insertion',
          'Après la structure responsive et le module `tailwindcss-deep-v2-theme-source`. Les premiers pas reprennent `label`, formulaire GET, navigation et HTML sémantique ; les états illustrés restent explicitement visuels, aucune logique JavaScript/Flowbite implicite.',
        ),
        LessonSection(
          'Projet complet',
          'Fichiers dans catalogue/tailwind/ : package, verrou npm, entree.css, index.html, detail.html, sortie.css et theme-v2/ avec son CSS compilé. La page utilise seulement des classes statiques ; le serveur Node n’est pas sa dépendance. Le README explique l’ouverture hors ligne et la reconstruction locale après modification, sans installation globale.',
        ),
        LessonSection(
          'Attentes vs résultats',
          'Déjà observés sur les sources exactes : deux compilations Tailwind/CLI 4.1.0, feuilles chargées par HTTP local, galerie à 320/640/960 px sans débordement horizontal, bouton complet disabled et minimum 1 du champ. Les sept mesures incluent le thème mission et le seuil 60rem. Restent à éprouver : détail, aperçu GET, retrait/restauration de source, variantes inline/static, contrastes exhaustifs, zoom natif, mode sombre, impression et lecteur écran. Distinguer ces résultats de la validation de ta production autonome.',
        ),
      ],
    ),
  ],
};
