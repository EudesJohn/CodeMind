part of '../catalog.dart';

const _webBackendAccelerationLessons = <String, List<Lesson>>{
  'php': [
    Lesson(
      id: r'''php-accel-orders-owner-transaction''',
      title: r'''Commander avec une identité de session et une clé de rejeu''',
      body:
          r'''Une commande privée respecte trois contrats différents : la session identifie le compte, le contrôle du propriétaire choisit les objets accessibles et la transaction protège les écritures liées. Le projet reprend terminal, formulaire HTML, chaînes reçues par POST, tableaux PHP et SQL paramétré ; aucun autre cours terminé n'est demandé. Dans le terminal, php fichier.php appelle l'interpréteur ; dans le fichier, <?php commence le programme. PDO ouvre la base dont le DSN indique le pilote ; sqlite: nomme un fichier local et exige pdo_sqlite. prepare choisit la requête et execute lie les valeurs sans construire du SQL à partir du texte utilisateur. Une quantité POST reste une chaîne : le routeur accepte seulement 1 à 8, puis convertit. Une clé de rejeu distingue une nouvelle commande d'une nouvelle transmission de la même demande. Même compte, clé et quantité retrouvent la commande ; changer la quantité sous cette clé donne un conflit. Le compte vient de la session, jamais du corps. Le service ouvre une transaction et écrit d'abord sur stock pour sérialiser les écrivains SQLite, puis lit la clé et débite sous condition de stock suffisant. Débit et insertion sont validés ensemble ; une exception entraîne rollBack. La lecture d'un reçu filtre id et owner dans la même requête. Le schéma est préparé séparément des transactions métier. La session est fermée avant SQL pour que son verrou ne masque pas les courses. Le banc distingue le contrat sur fichier SQLite, deux processus CLI et le parcours HTTP session/CSRF. Un refus, un rejeu ou une panne se vérifient en relisant ensemble commandes et stock.''',
      question:
          r'''Bob ajoute owner=alice au corps. Quelle identité reçoit le service ?''',
      answers: [
        r'''Alice parce que le champ est présent.''',
        r'''Bob, établi par sa session ; le champ ne lui donne aucun droit.''',
        r'''Le premier propriétaire stocké.''',
      ],
      correct: 1,
      explanation:
          r'''L'authentification établit l'identité ; la permission sur la ressource et la validation des champs sont des décisions distinctes.''',
      starter: r'''<?php
declare(strict_types=1);
// Construis le contrat dans une copie de php-orders avant la référence.
''',
      solution: r'''''',
      task:
          r'''Extrais le projet complet et ouvre un terminal dans evidence/course-finish-20261209/acceleration/web-backend/projects/php-orders/. Lis README.md puis lance python -B verify_prepared.py --php CHEMIN_ABSOLU_PHP --output DOSSIER_NEUF avec un PHP autorisé et pdo_sqlite actif ; --php-ini INI_LOCAL sélectionne si nécessaire sa configuration pour les seuls processus du banc. Inspecte reçus et bases : commande, rejeu sans débit, clé contradictoire, panne après débit annulée, deux processus sur la dernière place, session renouvelée, ancien cookie refusé, CSRF absent et tiers refusés. Le banc conserve les versions et ferme son serveur. Un blocage système reste un résultat à conserver, jamais à contourner.''',
      example:
          r'''// Extrait de readOrder dans le projet complet, après les notions PDO.
$query = $db->prepare('SELECT id,quantity FROM orders WHERE id=? AND owner=?');
$query->execute([$id, $owner]);
$row = $query->fetch(PDO::FETCH_ASSOC);
if ($row === false) throw new Refusal(404, 'Order unavailable');
return ['id' => (int)$row['id'], 'quantity' => (int)$row['quantity']];''',
      rules: [],
      exercise: null,
      challenge: null,
      chapter: r'''14 · Projets backend et erreurs vérifiables''',
      objectives: [
        r'''Relier session, permission sur objet et transaction''',
        r'''Conserver le stock après refus, rejeu ou erreur''',
      ],
      sections: [
        LessonSection(
          r'''Préalables locaux''',
          r'''Le README reprend terminal/PHP, formulaire, POST, chaînes/tableaux, PDO, paramètres SQL et transactions avant leurs appels. init.php, orders.php, public/router.php, contract.php, worker.php et verify_prepared.py sont livrés ensemble. Vérifie que PDO annonce sqlite avant les scénarios.''',
          code: r'''''',
        ),
        LessonSection(
          r'''CSRF et session''',
          r'''Le formulaire porte un token de session ; verifyCsrf contrôle le type puis hash_equals. Ce token ne remplace pas owner dans SQL. À la connexion, l'ancienne session est marquée obsolète, conservée sans suppression immédiate, puis la nouvelle reçoit un autre identifiant et token. Le banc conserve les statuts de connexion et teste séparément le cookie ancien, CSRF et la propriété.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Garantie et limite''',
          r'''Le banc utilise des fichiers SQLite relus après fermeture, deux processus CLI distincts et HTTP loopback avec cookies de session. Le serveur intégré PHP est mono-thread sous Windows : sa séquence HTTP ne démontre pas la concurrence SQL. Les deux processus constituent cet essai séparé. Les autres moteurs et la production restent à éprouver. rowCount est utilisé sur UPDATE, pas pour compter un SELECT portable.''',
          code: r'''''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          r'''Une erreur suit le débit et précède commit. Quel état exiger ?''',
          [
            r'''Débit sans commande.''',
            r'''Stock initial et aucune nouvelle commande.''',
            r'''Deux commandes de compensation.''',
          ],
          1,
          r'''La transaction regroupe débit et insertion ; le banc doit inspecter les deux après rollback.''',
        ),
      ],
      independentPractice:
          r'''Construis un gestionnaire d'emprunt depuis ton propre contrat. Fournis états avant/après : normal, même clé, clé contradictoire, tiers et panne. Ajoute tes propres essais HTTP CSRF/session et deux processus sur la dernière place ; justifie la portée de chaque résultat. Composer, bibliothèques, restauration et exploitation restent ouverts.''',
      estimatedMinutes: 120,
      typeChecks: r'''''',
      requiresPractice: true,
      browserExercise: null,
      codeLanguage: r'''PHP''',
      documentTopics: [
        r'''php-manual-4294e01f482574e112ae''',
        r'''php-manual-00e870061f52f894a867''',
        r'''php-manual-87ed352a9bd8fc8f7af4''',
        r'''php-manual-b184a37dde585d126117''',
      ],
      supplementaryPractice: false,
    ),
  ],
  'nodejs': [
    Lesson(
      id: r'''nodejs-accel-private-stream-revision''',
      title: r'''Publier un import privé après sa lecture complète''',
      body:
          r'''Le catalogue NDJSON contient un objet JSON par ligne. PUT remplace l'instantané complet d'un document privé. Le projet reprend terminal, imports .mjs, objet/liste, async/await, méthode HTTP, en-têtes et base SQLite avant l'import. Un Bearer reconnu établit le compte ; un champ owner ne le peut pas. Le service vérifie le droit avant de consommer le corps et dans l'écriture finale. Les octets d'un caractère UTF-8 peuvent traverser deux paquets : TextDecoder avec stream:true conserve la séquence incomplète, fatal:true refuse les octets incorrects et le dernier decode() détecte une fin tronquée. La préparation borne le corps à 4096 octets, la ligne à 256 octets hors CR/LF et la liste à 64 objets. C'est une mémoire applicative bornée, sans promesse sur tous les buffers réseau. Un CR final provisoire peut attendre le LF suivant sans changer le verdict selon les paquets ; le contrôle strict reste effectué à LF et à EOF. Une liste vide remplace par zéro objet. Une erreur tardive ne publie rien. Après validation complète, une transaction SQLite change la révision si id, propriétaire et ancienne révision concordent, remplace les lignes et commit. If-Match transporte l'ETag entre guillemets ; une précondition périmée donne 412. DatabaseSync bloque la boucle pendant SQL. L'annulation observée avant commit empêche la publication ; après commit, elle ne retire pas les données. Un délai HTTP ne promet donc pas un rollback. À l'arrêt, le serveur cesse d'accepter, laisse une grâce bornée, interrompt les requêtes restantes et ferme la base après leurs gestionnaires. Ce laboratoire utilise les API de Node 24, dont node:sqlite ; relève la version de ton runtime avant les essais.''',
      question:
          r'''La publication SQL est validée, puis le client perd sa réponse. Que peut-on promettre ?''',
      answers: [
        r'''Le délai HTTP annule toujours les données.''',
        r'''Le résultat peut être publié ; il faut le relire pour résoudre cette incertitude.''',
        r'''Aucun serveur ne peut conserver de données.''',
      ],
      correct: 1,
      explanation:
          r'''Le commit et la livraison HTTP sont deux événements différents. Une annulation ne retire pas automatiquement un effet déjà validé.''',
      starter:
          r'''// Reconstruis importItems depuis le cahier des charges de node-import.
''',
      solution: r'''''',
      task:
          r'''Extrais le projet complet, puis ouvre le terminal dans evidence/course-finish-20261209/acceleration/web-backend/projects/node-import/. Relève node --version et lance node demo.mjs. Le LIRE-MOI.md à la racine explique comment donner à BACKEND_NODE_OUTPUT un dossier neuf avant chaque node --test service.test.mjs ; aucune commande du dépôt auteur n'est nécessaire. Inspecte les états conservés : ancien résultat après erreur tardive ; tiers refusé ; un gagnant de révision ; annulation de part et d'autre du commit ; base rouverte après requête incomplète. Compare toutes les découpes autour des 256 octets CRLF et le refus à 257.''',
      example:
          r'''// Point de publication dans importItems ; le projet fournit ses dépendances.
if (beforeCommit) await beforeCommit();
signal.throwIfAborted();
const result = store.publish(id, owner, expected, rows);
if (afterCommit) afterCommit();
// Aucun await dans publish : UPDATE, remplacement et COMMIT SQLite.
// Une annulation après COMMIT ne retire pas l'état déjà publié.
return result;''',
      rules: [],
      exercise: null,
      challenge: null,
      chapter: r'''14 · Projets backend et erreurs vérifiables''',
      objectives: [
        r'''Décoder et valider un flux borné avant publication''',
        r'''Contrôler permission et révision au point d’écriture''',
        r'''Définir arrêt et limite de l’annulation''',
      ],
      sections: [
        LessonSection(
          r'''Préparer et lancer''',
          r'''node fichier.mjs appelle Node ; import reçoit les outils node: du runtime. Service, banc et démonstration sont livrés sans paquet. Le README explique HTTP, NDJSON, If-Match et les identités inventées.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Unités et frontières''',
          r'''title est borné en unités UTF-16, les lignes en octets UTF-8 ; ces unités ne sont pas des graphèmes. Les lignes256 CRLF passent à toutes les découpes essayées ; 257 est refusé sans mutation. La liste de préparation est en mémoire : aucun temporaire fichier à nettoyer.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Fermer les ressources''',
          r'''Chaque serveur lie 127.0.0.1:0 et se ferme en finally. server.close cesse d'accepter, closeAllConnections intervient après la grâce, puis la base ferme. Les hooks de synchronisation sont réservés au banc et ne viennent pas du corps HTTP.''',
          code: r'''''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          r'''Deux imports ont lu la même révision. Quelle condition protège la publication ?''',
          [
            r'''Une variable affichée au client.''',
            r'''UPDATE avec propriétaire et révision attendue, nombre de lignes et transaction complète.''',
            r'''Une réponse200 avant lecture.''',
          ],
          1,
          r'''La précondition doit être revérifiée à l'écriture, après toutes les attentes.''',
        ),
      ],
      independentPractice:
          r'''Construis un import privé depuis un contrat neuf. Fournis état avant/après pour limite exacte, erreur tardive, tiers et réponse perdue. Défends la préparation bornée et le point de commit. Expiration/rotation, débit, restauration, workers et portabilité des autres projets du parcours restent à éprouver séparément.''',
      estimatedMinutes: 150,
      typeChecks: r'''''',
      requiresPractice: true,
      browserExercise: null,
      codeLanguage: r'''JavaScript''',
      documentTopics: [
        r'''nodejs-manual-788c523fcdba66d12399-75''',
        r'''nodejs-manual-dd061ac19188e7189705-63''',
        r'''nodejs-manual-91a41de4e44996b86521-2''',
        r'''nodejs-manual-17e8224c37a26c84fb73-66''',
        r'''nodejs-manual-17e8224c37a26c84fb73-67''',
      ],
      supplementaryPractice: false,
    ),
  ],
  'django': [
    Lesson(
      id: r'''django-accel-owner-cancel-outbox''',
      title: r'''Annuler sa réservation et reprendre une tâche après erreur''',
      body:
          r'''Annuler une réservation rend ses places une seule fois. Le projet reprend fonction, décorateur, exception, modèle, relation, requête HTTP, session et transaction avant leur assemblage. Une classe modèle décrit une table et ForeignKey la relie à une autre ; filter construit une condition et update l'exécute. Le premier UPDATE exige id, propriétaire courant et état active, passe à cancelled et retourne combien de lignes correspondent. Seule cette transition restitue quantity à Workshop.available avec F, calculé sur la valeur actuelle en base. État, places et ligne Outbox appartiennent à la même transaction atomic ; une erreur après restitution annule les trois. Un tiers est filtré en écriture et lecture : connaître l'identifiant ne donne aucun droit. Le propriétaire vient de request.user établi par la session, jamais du formulaire. CSRF protège le contexte de soumission avant la vue et reste distinct de la permission. Une réussite redirige en303 vers GET ; rejouer POST n'augmente pas les places. SQLite ne fournit pas SELECT FOR UPDATE : le projet repose sur UPDATE conditionnel, contraintes et transaction, éprouvés sur une base fichier avec deux connexions. Un verrou indisponible peut donner503 et demande reprise sans confirmation fictive. Outbox stocke la tâche avec la transition ; drain_one réalise un effet SQL local et son marqueur done dans une transaction. Une erreur annule reçu et marqueur, puis la reprise ne crée pas de doublon. Cet effet est un vrai reçu SQL, pas un courriel simulé. Un destinataire distant ne partage pas cette transaction et exige sa déduplication propre.''',
      question:
          r'''Pourquoi login_required et un jeton CSRF ne suffisent-ils pas à autoriser une annulation ?''',
      answers: [
        r'''Ils ne prouvent pas que la réservation appartient au compte.''',
        r'''CSRF remplace automatiquement l’ORM.''',
        r'''Tous les comptes partagent forcément les réservations.''',
      ],
      correct: 0,
      explanation:
          r'''La session identifie et CSRF protège le contexte ; owner contrôle la ligne précise. Le banc exige objet et stock inchangés après le refus du tiers.''',
      starter:
          r'''# Reconstruis le service dans une copie de django-cancellation depuis le contrat.
''',
      solution: r'''''',
      task:
          r'''Extrais le projet complet, puis ouvre le terminal dans evidence/course-finish-20261209/acceleration/web-backend/projects/django-cancellation/ avec un Python où Django 5.2 est disponible. Suis LIRE-MOI.md à la racine pour créer le secret et choisir des chemins neufs de base de test et d'états, puis lance python -B manage.py test bookings --noinput --verbosity 2. Relis chaque snapshot avant/après : normal, rejeu, tiers avec CSRF valide, absence de CSRF, panne entre stock et outbox, deux connexions, verrou réel et erreur de tâche locale. Les sept tests traversent aussi des vues et middlewares ; aucun serveur réseau ne démarre.''',
      example:
          r'''# Extrait de cancel_booking, dans @transaction.atomic après les imports.
changed = Booking.objects.filter(pk=pk, owner=owner, state='active').update(state='cancelled')
try:
    booking = Booking.objects.get(pk=pk, owner=owner)
except Booking.DoesNotExist:
    raise Http404('Booking unavailable')
if changed == 0:
    return booking, True
Workshop.objects.filter(pk=booking.workshop_id).update(available=F('available') + booking.quantity)''',
      rules: [],
      exercise: null,
      challenge: null,
      chapter: r'''14 · Projets backend et erreurs vérifiables''',
      objectives: [
        r'''Coupler transition conditionnelle, stock et tâche persistante''',
        r'''Vérifier la permission en lecture et écriture''',
        r'''Distinguer transaction locale et livraison distante''',
      ],
      sections: [
        LessonSection(
          r'''Préparer localement''',
          r'''Le README reprend terminal, environnement virtuel, variables de configuration et migrations. Configuration, URL, modèles, migration, vues, templates et banc sont livrés. Le runner choisit secret et base propres à chaque essai sans installation.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Erreur fréquente''',
          r'''Lire active en Python puis enregistrer cancelled laisse deux appels agir depuis un état périmé. L'UPDATE conditionnel est ici la première requête de la transaction. update ne lance ni save ni ses signaux ; les effets sont explicites.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Relire les garanties''',
          r'''PUT sans CSRF reçoit403 avant la vue ; avec token valide, la méthode reçoit405. on_commit évite une annonce avant validation mais ne persiste pas une livraison. La table Outbox rend la tâche relisible sans inventer un exactement-une-fois distant.''',
          code: r'''''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          r'''Une panne suit la création du reçu local dans drain_one. Que doit montrer la reprise ?''',
          [
            r'''done vrai sans reçu.''',
            r'''done faux et aucun reçu après rollback, puis un seul reçu après reprise.''',
            r'''Un courriel garanti envoyé une fois.''',
          ],
          1,
          r'''Marqueur et effet SQL sont dans une transaction locale ; aucun effet distant ne s’en déduit.''',
        ),
      ],
      independentPractice:
          r'''Implémente une annulation d’emprunt depuis ton contrat, puis injecte une panne inédite et inspecte objet, stock et tâche. Explique pourquoi SQLite ne valide pas les verrous des autres moteurs. Administration, ASGI, cache/i18n/fichiers, production et restauration restent ouverts dans la matrice générale.''',
      estimatedMinutes: 150,
      typeChecks: r'''''',
      requiresPractice: true,
      browserExercise: null,
      codeLanguage: r'''Python''',
      documentTopics: [
        r'''django-manual-4933d106630cf7b5359e''',
        r'''django-manual-2b7447288df01e5db3e4''',
        r'''django-manual-05ecc2ff670342387c2b''',
        r'''django-manual-a4a654e1c56aca306e68''',
      ],
      supplementaryPractice: false,
    ),
  ],
  'aspnet-core': [
    Lesson(
      id: r'''aspnet-core-accel-resource-owner-revision''',
      title:
          r'''Autoriser l’objet chargé et vérifier la révision à l’écriture''',
      body:
          r'''L'authentification produit une identité, l'autorisation décide ce qu'elle peut faire sur une ressource. Le projet reprend .csproj/SDK/runtime, record, Dictionary, interface, claim, async/await, CancellationToken et lock. RequireAuthorization refuse l'anonyme ; il ne prouve pas la propriété d'une commande. Le gestionnaire charge l'objet et appelle AuthorizeAsync avec l'utilisateur et cet objet ; OwnerHandler compare la claim NameIdentifier au propriétaire. Le JSON doit contenir revision comme entier ; JsonRequired interdit qu'un champ absent devienne silencieusement zéro et JsonNumberHandling.Strict refuse une chaîne numérique. Le dépôt répète propriétaire et révision sous un verrou avant mutation : une décision antérieure n'autorise pas une écriture périmée. Deux appels de même révision donnent un gagnant et un conflit. Le token d'annulation est contrôlé avant et dans la section critique ; après mutation, perdre une réponse ne restaure pas l'état. Le stock est restitué une seule fois, le rejeu à la révision actuelle retrouve l'annulation. lock concerne les threads de ce processus. Ce dépôt mémoire perd les données au redémarrage : il ne prouve ni EF Core, ni migrations, ni transaction persistante, ni concurrence entre instances. Le cours conserve ces objectifs ouverts. Le SDK .NET10 compile le projet et NuGet.Config désactive les sources externes. Une compilation réussie ne remplace pas les résultats distincts du dépôt et du pipeline HTTP ; tout refus d'exécution reste visible.''',
      question:
          r'''Un dépôt mémoire protège ses écritures par lock. Quelle portée a cette protection ?''',
      answers: [
        r'''Toutes les bases et tous les serveurs.''',
        r'''Les threads partageant ce verrou dans ce processus ; aucune persistance prouvée.''',
        r'''La compilation et les tests HTTP.''',
      ],
      correct: 1,
      explanation:
          r'''La portée de la synchronisation doit être nommée. Persistance et concurrence entre instances exigent un stockage et leurs propres preuves.''',
      starter:
          r'''// Recrée la règle de propriété depuis le cahier des charges aspnet-orders.
''',
      solution: r'''''',
      task:
          r'''Extrais le projet complet puis ouvre le terminal dans evidence/course-finish-20261209/acceleration/web-backend/projects/aspnet-orders/. Lis README.md et construis le contrat sans réduire les objectifs persistants. Avec Python et un SDK.NET10 autorisé, lance python -B verify.py --dotnet CHEMIN_ABSOLU_DOTNET --output DOSSIER_NEUF_HORS_PROJET. Il restaure, compile puis demande --contract, --http-contract et --http-contract-after. Le premier contrôle le dépôt ; les deux autres démarrent chacun Kestrel sur un port loopback éphémère. Relis statuts, objets et stock : anonyme, tiers, révision absente, conflit et annulation avant/après mutation. Conserve un éventuel refus du contrôle système sans le contourner ; --compile-only conserve explicitement les contrats non exécutés.''',
      example: r'''// Gestionnaire GET du projet ASP.NET Core préparé.
var item = store.Read(id);
if (item is null || !(await auth.AuthorizeAsync(user, item, new OwnOrder())).Succeeded)
    return (IResult)Results.NotFound();
return Results.Ok(item);''',
      rules: [],
      exercise: null,
      challenge: null,
      chapter: r'''14 · Projets backend et erreurs vérifiables''',
      objectives: [
        r'''Relier authentification et règle sur la ressource exacte''',
        r'''Vérifier propriétaire, révision et annulation à la mutation''',
        r'''Déclarer limites du dépôt et de l’environnement''',
      ],
      sections: [
        LessonSection(
          r'''Préparer le projet''',
          r'''Le SDK compile ; un runtime seul ne suffit pas. Le csproj vise net10.0 avec nullable et warnings-as-errors. Aucun PackageReference ; la restauration n'a aucune source réseau. Program.cs, HttpContract.cs, verify.py et NuGet.Config sont livrés. La compilation ne garantit pas qu'un contrôle système autorise ensuite l'assembly.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Comprendre la portée''',
          r'''record transporte des valeurs et with crée une version. Dictionary associe id et commande ; lock protège cette collection locale. IAuthorizationService appelle le handler enregistré. Les tokens sans expiration/rotation sont un mécanisme de laboratoire.''',
          code: r'''''',
        ),
        LessonSection(
          r'''Attendus à vérifier''',
          r'''Le banc HTTP demande anonyme401, tiers404 et état inchangé, champs invalides400/422, annulation avant mutation sans effet, un gagnant200 et conflit409, stock deux et rejeu sans restitution. Un hôte neuf demande ensuite une réponse perdue après mutation avec état conservé. Les synchronisations sont internes au banc, jamais choisies par un champ HTTP. Ces contrats restent à exécuter là où le système autorise l'assembly ; un fournisseur SQL réel et sa restauration constituent les étapes suivantes.''',
          code: r'''''',
        ),
      ],
      additionalQuestions: [
        QuizQuestion(
          r'''RequireAuthorization a validé le compte. Quelle décision reste nécessaire ?''',
          [
            r'''Autoriser la commande chargée puis recontrôler le contrat au dépôt.''',
            r'''Croire owner dans le corps.''',
            r'''Déduire une transaction EF du mot async.''',
          ],
          0,
          r'''L’identité n’accorde pas automatiquement les droits sur chaque objet.''',
        ),
      ],
      independentPractice:
          r'''Implémente un dossier privé à version concurrente. Distingue preuves de dépôt et pipeline HTTP. Prépare fournisseur SQL, migrations et transaction persistante sans supprimer ces objectifs du périmètre ; ils restent ouverts jusqu’à exécution et revue.''',
      estimatedMinutes: 120,
      typeChecks: r'''''',
      requiresPractice: true,
      browserExercise: null,
      codeLanguage: r'''C#''',
      documentTopics: [
        r'''aspnet-manual-10474e7de6f97f097d75''',
        r'''aspnet-manual-72486922fd2b7fba94c3''',
        r'''aspnet-manual-569964cbc036d1ea96b0''',
        r'''aspnet-manual-4bbdcba35f493dffe146''',
      ],
      supplementaryPractice: false,
    ),
  ],
};
