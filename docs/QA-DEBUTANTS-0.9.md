# QA indépendante des premiers pas — 0.9

État au 6 décembre 2026 : banc préparé pour la prochaine build web. **L’application remaniée n’a pas encore été exécutée dans cette campagne.** La session parente construit `app/build/web` et déclenche ensuite le banc. Aucune réussite d’une ancienne campagne n’est reprise ici.

Les seuls fichiers sources de cette mission sont `tools/web_validation/check_beginner_app.mjs` et ce document. Les preuves générées vont par défaut dans un nouveau dossier de `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode`, pour ne pas modifier les fichiers possédés par les autres agents. Le script ne construit rien, n’installe aucun navigateur et ne fait aucun commit.

## Exécuter après la build de la session parente

Depuis `D:\Coddy-Rebuild` :

```powershell
node tools/web_validation/check_beginner_app.mjs --existing-build --runtime required
```

Le script charge `playwright-core` depuis le paquet existant `tools/web_validation`. Il choisit Chrome ou Edge installé, puis le cache Playwright existant. `BROWSER_EXECUTABLE` permet de sélectionner explicitement un exécutable déjà présent. Aucun téléchargement n’est déclenché.

Pour choisir le dossier de preuves, utiliser un dossier nouveau ou vide :

```powershell
node tools/web_validation/check_beginner_app.mjs --existing-build --runtime required --evidence 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\qa-debutants-0.9-build-finale'
```

Pour diagnostiquer un parcours après un échec :

```powershell
node tools/web_validation/check_beginner_app.mjs --existing-build --suite beginners --viewports 320x640 --headed
node tools/web_validation/check_beginner_app.mjs --existing-build --suite editors --viewports 390x844 --runtime required --headed
```

`--target http://127.0.0.1:PORT` permet d’utiliser un serveur local déjà démarré. Dans ce mode, le rapport précise que la correspondance entre les fichiers locaux et les octets servis n’est pas établie. Sans cette option, le script sert lui-même le répertoire enregistré dans le rapport, sur un port aléatoire de `127.0.0.1`.

Le navigateur utilise une connexion directe, avec proxy désactivé. Les requêtes vers une autre origine sont bloquées et consignées ; elles provoquent un échec du contrôle réseau. Les service workers sont désactivés pour empêcher un ancien cache de masquer la build courante. Aucune page originale de documentation ni aucun site externe n’est ouvert. Les exemples de programme n’utilisent pas le réseau.

## Matrice prévue

Le lancement complet ouvre 15 contextes navigateur pour le socle et six autres pour les documents JavaScript page 18 et Python page 8. Chaque parcours dispose d’un stockage vide. Les tailles effectives sont vérifiées dans le navigateur.

| Parcours | 320 × 640 | 390 × 844 | 1280 × 900 |
| --- | --- | --- | --- |
| Django depuis le catalogue | Prévu | Prévu | Prévu |
| PHP depuis le catalogue | Prévu | Prévu | Prévu |
| Python depuis le catalogue | Prévu | Prévu | Prévu |
| Éditeur Python historique `py-variable` | Prévu | Prévu | Prévu |
| Premier JavaScript `javascript-zero-introduction` | Prévu | Prévu | Prévu |
| Document JavaScript page 18, contrôle distinct | Prévu si assets présents | Prévu si assets présents | Prévu si assets présents |
| Document Python page 8 et calcul indenté | Prévu si assets présents | Prévu si assets présents | Prévu si assets présents |

Pour Django, PHP et Python, le banc sélectionne réellement le cours dans le catalogue et vérifie son identifiant sauvegardé. « Commencer le cours » doit ouvrir son introduction. Un cours neuf possède une seule action de départ ; le rappel d’introduction apparaît lorsque la reprise vise une autre étape. Les onglets Cours, Quiz, Code et Exemples doivent être présents et utilisables. Le banc ouvre aussi l’introduction depuis le programme, atteint la carte Documentation en descendant jusqu’à la fin, puis ouvre la page locale des ressources et atteint « Manuels et parcours pas à pas ». Aucun nombre de cours, de documents ou de caractères restants provenant des anciens smoke tests n’est utilisé.

L’identité de l’introduction est observée par son titre et le cours sélectionné. La clé Dart `${courseId}-zero-introduction` n’est pas un attribut DOM ; le banc ne prétend pas l’avoir lue dans le navigateur. L’association titre/identifiant est visible dans les données locales `course_foundations.dart` et les fichiers de fondations. L’éditeur historique utilise en plus la clé de brouillon `py-variable`, vérifiée dans le stockage réel.

Les deux éditeurs sont testés sans valider de quiz : saisie avec accents, accent combiné, emoji, caractères japonais, tabulation, retours à la ligne et une longue ligne ; indentation au début du texte ; passage Quiz/Code ; enregistrement explicite ; copie exacte dans le presse-papiers ; rechargement navigateur et réouverture ; dernière modification sauvegardée par la fermeture interne. Le texte relu dans le champ et le brouillon sauvegardé doivent être strictement identiques. Les points et les leçons terminées doivent rester à zéro.

Le champ réel Flutter n’est lu qu’après activation et initialisation de sa `textarea`. Une simple valeur vide dans un élément DOM non activé ne sert donc pas de résultat de contrôle. Le banc réactive les semantics via `flt-semantics-placeholder` après chaque chargement, comme le smoke existant.

## Exécution des programmes

Si le bouton Exécuter est disponible, les essais passent exclusivement par ce bouton : `print` Python ou `console.log` JavaScript, erreur volontaire à l’exécution, erreur de syntaxe, boucle infinie arrêtée avec Arrêter, puis nouvelle exécution réussie. La boucle ne produit aucune sortie et le moteur applicatif conserve sa propre limite de temps.

Le marqueur de sortie attendu est construit par concaténation : il n’apparaît jamais en entier dans le programme saisi. Le banc attend également « Exécution terminée ». Lire le texte de l’éditeur ne peut ainsi pas satisfaire le contrôle de sortie. Les erreurs doivent apparaître dans la console de l’application, avec le statut « Erreur d’exécution » et un diagnostic attendu. Le scénario d’arrêt attend d’abord « Exécution en cours… », puis clique réellement sur Arrêter ; la présence d’un délai maximal ne remplace pas ce contrôle.

`--runtime required` rend l’absence du bouton bloquante. Le mode par défaut `auto` enregistre les essais manquants comme ignorés et termine avec un résultat **incomplet**, jamais « réussi ». Un moteur annoncé par un bouton, mais incapable de charger ses assets ou de produire le résultat demandé, échoue dans tous les modes. `--runtime off` permet un diagnostic d’éditeur sans moteur, mais conserve le statut incomplet pour ces essais.

## Document JavaScript fourni, page 18

Ce parcours utilise exclusivement les fichiers de la build, leur index et leurs empreintes. Il ouvre JavaScript depuis le catalogue, descend à Documentation, ouvre « Cours complet JavaScript — Introduction au JavaScript », puis le chapitre « Où écrire le code JavaScript », qui commence à la page 16 dans l’index observé. Il utilise ensuite « J’ai lu, page suivante » pour atteindre la page 18. Les numéros et le nombre de pages sont lus dans l’index de la build, sans reprendre de compteur d’une campagne précédente.

Si le rendu est présent, le banc attend l’image accessible « Page 18, texte et illustrations du document », vérifie son empreinte, la place dans la fenêtre et capture `javascript-page18-render.png`. Il effectue ensuite un geste de zoom à la souris sur l’image et capture `javascript-page18-code-zoom.png`. Ces captures demandent une confirmation visuelle de la lisibilité du code ; le nom accessible de l’image ne constitue pas une reconnaissance automatique des caractères dessinés.

Le contrôle est distinct des essais de runtime. Le mode `--documents auto` marque une illustration non encore fournie comme un contrôle incomplet, avec un motif explicite ; un fichier annoncé mais en erreur reste signalé dans les journaux. `coreStatus` rapporte le résultat des parcours débutants/éditeurs indépendamment de ce complément. Pour vérifier d’abord les 15 parcours du socle pendant la génération des images :

```powershell
node tools/web_validation/check_beginner_app.mjs --existing-build --runtime required --documents off --evidence 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\qa-debutants-0.9-socle'
```

Puis, après l’intégration des rendus :

```powershell
node tools/web_validation/check_beginner_app.mjs --existing-build --suite documents --documents required --evidence 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\qa-debutants-0.9-pdf'
```

Constat source précis pendant la préparation : `app/assets/documentary/course_documents/javascript-2020-001.json`, page 18, contient un paragraphe commençant par « On va pouvoir placer notre élément script… » et une zone d’image allant approximativement de `(70.85, 189.86)` à `(524.15, 643.16)` sur une page de `595 × 842`. Le texte extrait ne contient pas le code de l’exemple, qui se trouve dans cette image. Le champ `render` n’était pas encore présent au moment de la lecture ; sa génération était annoncée en cours. Une capture du seul texte extrait ne pourrait donc pas prouver que l’exemple de code est visible.

## Preuves et interprétation

Le contrôle documentaire couvre aussi Python page physique 8. Il ouvre le chapitre Variables depuis la Documentation du cours, contrôle le rendu pleine page et ses empreintes dans les assets compilés, puis ouvre « Expérimenter cette page ». Le texte de départ doit conserver les quatre espaces de la boucle. Le bouton Exécuter doit réellement produire 55 dans la console, avec le statut « Exécution terminée » et sans XP. Ces essais complètent le contrôle JavaScript ; ils ne transforment pas un rendu de page en transcription automatique.

`report.json` indique la version et le chemin du navigateur, les empreintes SHA-256 et dates de `index.html` et `main.dart.js`, l’empreinte du fichier `lesson_screen.dart` présent au lancement, la matrice choisie, les contrôles individuels, les erreurs et les ressources bloquées. Il est écrit dès le démarrage et après chaque parcours ; une build absente génère un échec explicite sans ouvrir de navigateur.

Chaque parcours conserve les captures utiles de l’accueil, de l’introduction, du pied du programme, de la documentation ou de l’éditeur, selon son périmètre. Les exécutions conservent également la sortie, l’erreur et l’arrêt. En cas d’échec, `failure.png`, `failure-semantics.json` et, si disponible, `failure-trace.zip` permettent de distinguer un contrôle manquant, un sélecteur à adapter et un défaut d’interface. Un échec interrompt seulement le parcours concerné ; les autres contextes sont encore essayés. Les contrôles dépendants non exécutés apparaissent comme bloqués.

Codes de sortie : `0` signifie que tous les contrôles sélectionnés ont réussi ; `1` signale un échec ; `2` indique des contrôles ignorés et une couverture incomplète. `fullRequestedMatrix` précise si le lancement demande les 15 parcours prévus ; `fullMatrixExecuted` précise si ces 15 parcours ont effectivement commencé leur contrôle de démarrage. Leurs résultats individuels restent nécessaires. Un lancement ciblé réussi ne valide pas toute la matrice.

Les contrôles de layout couvrent la largeur du document, les coordonnées des boutons atteints, les diagnostics Flutter accessibles et les journaux du navigateur. **Flutter dessine sur canvas : l’absence de débordement DOM ne prouve pas l’absence de texte tronqué dans le dessin.** Les captures restent à relire visuellement, particulièrement en build release où certains diagnostics de rendu ne sont plus émis. Le banc n’est pas une certification WCAG.

## Relecture indépendante de `lesson_screen.dart`

Constats sur le code observé pendant le remaniement ; aucun de ces constats ne remplace un essai de la build finale :

- `initState` initialise le contrôleur d’édition avec le brouillon existant, puis le modèle ou l’exemple. Les changements d’onglet conservent ce contrôleur au niveau de l’écran. Cette structure évite une réinitialisation du texte à chaque reconstruction.
- `saveWorkspace` capture le texte avant l’écriture, bloque les champs avec `busy`, puis ne met à jour `lastSaved` et le message de succès qu’après la réussite de la sauvegarde. `leave` conserve également l’écran ouvert après une erreur de stockage et sauvegarde les modifications avant la fermeture interne.
- **Conservation remaniée pendant l’intégration :** l’éditeur enregistre le brouillon après 650 ms et demande aussi une sauvegarde lors du passage en arrière-plan. La frappe reste possible pendant l’autosauvegarde. Une fermeture normale attend la sauvegarde ; un arrêt brutal avant le délai ou pendant l’écriture reste susceptible de perdre la dernière modification. Le scénario navigateur conserve son contrôle indépendant après Enregistrer ; les nouveaux tests Flutter couvrent l’autosauvegarde, l’écriture lente et l’échec de stockage.
- Les actions Indenter/Réinitialiser et Enregistrer/Copier utilisent `Wrap`. L’éditeur est dans un `ListView` et sa hauteur est bornée entre 180 et 600 px. Les actions et la console doivent donc pouvoir être atteintes par défilement sur une petite hauteur. Le banc vérifie les coordonnées des contrôles réellement atteints ; le clavier logiciel mobile n’est pas couvert.
- Les onglets sont défilants horizontalement. Leur présence ne suffit pas : le banc les active et vérifie leurs limites dans la fenêtre. Les longues lignes du code sont incluses dans la saisie et dans les captures pour repérer les coupes visuelles éventuelles.

La campagne vise les accès de début de cours, la manipulation du code et la conservation des essais sélectionnés. Elle ne vérifie pas toutes les leçons, l’installation locale de Django/PHP/Python, les pages documentaires externes, la compréhension d’un débutant ou la qualité pédagogique de l’ensemble du catalogue.

## Résultats de cette campagne

En attente de la build web finale et du signal de la session parente. Les tailles et les parcours de la matrice ci-dessus sont des objectifs de contrôle, pas des résultats déjà obtenus.

Vérifications préparatoires réalisées : `node --check` réussit et `--help` fonctionne avec le paquet `playwright-core` existant. Un lancement volontairement pointé vers un répertoire de build absent termine avec le code `1`, `status: failed`, un motif explicite dans `fatal`, et zéro parcours exécuté. Sa preuve se trouve dans `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\qa-debutants-preflight-20261206-r1\report.json`. Un essai isolé sur du HTML en mémoire confirme le lancement du navigateur Chromium `158.0.8127.108`, la taille 320 × 640, les permissions de presse-papiers et le routage WebSocket avec connexion directe. Une URL cible externe est rejetée avant ouverture du navigateur. Ces contrôles de garde et d’infrastructure ne valident aucun écran de l’application.
