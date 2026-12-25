part of 'catalog.dart';

// Documentary anchors are internal metadata, separate from the learner's text.
const languageFoundationTopics = <String, List<FoundationTopic>>{
  'python': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Python',
      language: 'Python',
      explanation:
          'Python est un langage de programmation : une manière précise de décrire des actions à un ordinateur. Un programme est un texte contenant ces instructions. Python sert notamment à automatiser des tâches, analyser des données et fabriquer des jeux. Par exemple, il peut calculer le prix de plusieurs billets et afficher le résultat. Tu écris le texte dans un fichier ; un logiciel appelé interpréteur le lit pour réaliser les actions demandées. Nous commencerons par afficher un message, puis nous apprendrons à conserver des informations et à effectuer des calculs. Aucune connaissance de programmation n’est nécessaire. Lis l’exemple et son explication, prédis la sortie puis change une seule chose pour relever le défi. Après l’installation expliquée à l’étape suivante, compare le résultat à ta prédiction. Le quiz aide à expliquer ce que tu as observé.',
      example: r'''print("Bonjour, explorateur !")''',
      walkthrough:
          'Lis cette ligne de gauche à droite. print est le nom de l’action qui affiche une information. Les parenthèses entourent ce que nous lui transmettons. Les guillemets indiquent que Bonjour, explorateur ! est du texte à afficher exactement. Ils ne font pas partie du message final. Le point d’exclamation appartient simplement à la phrase. Au lancement, une ligne apparaît à l’écran ; aucun fichier n’est modifié.',
      task:
          'Invente le message d’accueil d’un robot et remplace uniquement le texte entre guillemets.',
      question:
          'Quel logiciel réalise les instructions de notre programme Python ?',
      answers: [
        'Un lecteur de photos',
        'L’interpréteur Python',
        'Le nom du fichier',
      ],
      correct: 1,
      feedback:
          'L’interpréteur lit et exécute le programme. Le fichier contient les instructions, mais son nom ne les exécute pas.',
      documentTopics: [
        'python-manual-977c8a4c068ef699613a',
        'python-manual-58a08a433f99e89c752d',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Python et lancer un fichier',
      explanation:
          'Installe Python 3 depuis python.org/downloads ; sous Windows, le gestionnaire d’installation officiel propose la commande python. Rouvre ensuite un terminal : une fenêtre où tu écris des commandes destinées à ton ordinateur. Vérifie la version avec python --version ; sur macOS ou Linux, utilise généralement python3 --version. Dans un éditeur de texte, crée bonjour.py avec la ligne précédente. Enregistre-le en UTF-8 dans un dossier atelier, puis ouvre un terminal dans ce dossier. Python 3 lit cet encodage par défaut et accepte directement les accents sans en-tête obligatoire. L’extension .py identifie du code Python. Les commandes ci-dessous vont dans le terminal, pas dans le fichier.',
      example: r'''python --version
python bonjour.py
# macOS/Linux : python3 --version puis python3 bonjour.py''',
      walkthrough:
          'La première commande doit annoncer Python 3 suivi d’un numéro. La deuxième demande à Python de lire bonjour.py dans le dossier courant, c’est-à-dire le dossier ouvert dans le terminal. Le résultat attendu est ton message. La ligne commençant par # est une indication pour les autres systèmes ; tu peux saisir leurs commandes séparément. Si le fichier est introuvable, vérifie le dossier et évite un nom terminé par .py.txt.',
      task:
          'Lance ton robot deux fois, change son message dans le fichier, enregistre puis relance-le. Vérifie que le message affiché correspond bien au texte enregistré.',
      question: 'Où saisir python bonjour.py ?',
      answers: [
        'Dans le terminal ouvert dans atelier',
        'Entre les guillemets de print',
        'Dans le nom du dossier',
      ],
      correct: 0,
      feedback:
          'Cette commande appartient au terminal. Le fichier .py contient les instructions Python, comme print, que la commande lancera.',
      documentTopics: [
        'python-manual-58562f333c54043bb380',
        'python-manual-01873c31c6a403bdfd8f',
        'python-manual-e6cffa734b30e59e43c0',
        'python-2022/introduction',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Afficher des nombres et du texte',
      language: 'Python',
      explanation:
          'Une valeur est une information manipulée par le programme. Python distingue notamment les nombres entiers, comme 7, les nombres à virgule, écrits avec un point comme 2.5, et les chaînes de caractères, qui représentent du texte entre guillemets. Une expression est un petit calcul qui produit une valeur. Les signes +, - et * permettent addition, soustraction et multiplication. Les parenthèses peuvent regrouper des calculs. print affiche le résultat d’une expression. Observe la différence entre 3 + 4 et "3" + "4" : les guillemets changent la nature des informations, donc le sens de l’opération.',
      example: r'''print(3 + 4)
print("3" + "4")
print((3 + 4) * 2)''',
      walkthrough:
          'La première ligne additionne deux nombres et affiche 7. À la deuxième, les guillemets forment deux chaînes ; + les assemble et affiche 34. Ce rapprochement de textes s’appelle une concaténation. La troisième ligne calcule d’abord 3 + 4 entre les parenthèses intérieures, puis multiplie 7 par 2 ; elle affiche 14. Chaque appel à print termine ici sa sortie par un retour à la ligne.',
      task:
          'Calcule le prix de trois tickets à 4 euros, puis affiche une pancarte construite avec deux morceaux de texte.',
      question: 'Que produit print("2" + "5") ?',
      answers: ['7', '10', '25'],
      correct: 2,
      feedback:
          'Les deux valeurs sont des chaînes. + les assemble : le texte obtenu est 25. Sans guillemets, 2 + 5 donnerait le nombre 7.',
      documentTopics: [
        'python-manual-2c5abd9b12929fdeecef',
        'python-manual-58a08a433f99e89c752d',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Donner un nom à une valeur',
      language: 'Python',
      explanation:
          'Une variable est un nom qui permet de retrouver une valeur. L’instruction points = 3 associe le nom points au nombre 3. Le signe = signifie ici « reçoit », pas « est égal à » comme dans une équation. Python calcule d’abord ce qui se trouve à droite, puis associe le résultat au nom de gauche. Une nouvelle affectation peut remplacer cette association. Les lignes se suivent dans l’ordre : un calcul déjà réalisé ne se recalcule pas tout seul quand une autre variable change. Choisis des noms qui racontent le rôle des informations, comme prix, quantite ou total.',
      example: r'''prix = 4
quantite = 3
total = prix * quantite
quantite = 5
print(total)''',
      walkthrough:
          'prix reçoit 4 et quantite reçoit 3. La troisième ligne lit ces deux valeurs, calcule 12 et donne ce résultat à total. Ensuite quantite devient 5. total garde pourtant 12 : il désigne le résultat précédent, pas une formule gardée en attente. print(total) affiche donc 12 sans guillemets. Écrire print("total") afficherait les lettres du mot total au lieu de consulter la variable.',
      task:
          'Transforme la commande de billets en commande de cinq billets en recalculant total après le changement de quantité.',
      question: 'Quelle valeur est affichée dans cet exemple ?',
      answers: ['12', '20', 'Le mot total'],
      correct: 0,
      feedback:
          'total reçoit 12 avant le changement de quantite. Pour obtenir 20, il faut refaire le calcul avec la nouvelle quantité.',
      documentTopics: [
        'python-manual-2c5abd9b12929fdeecef',
        'python-manual-bb541ddb4b96c802c800',
        'python-2022/variables',
      ],
    ),
    FoundationTopic(
      id: 'debugging',
      title: 'Enquêter sur une erreur sans tout réécrire',
      language: 'Python',
      explanation:
          'Une erreur est une information pour retrouver une instruction à corriger. Une erreur de syntaxe signifie que Python ne peut pas lire la forme du programme, par exemple une parenthèse oubliée. Une erreur pendant l’exécution peut apparaître quand la forme est correcte mais qu’un nom n’existe pas. Le diagnostic indique le fichier, une ligne et le nom du problème. Lis sa dernière ligne puis regarde l’instruction indiquée et celle qui la précède. Commence par le petit programme correct ci-dessous : nous provoquerons un défaut à la fois pour reconnaître les indices sans mélanger plusieurs problèmes.',
      example: r'''points = 3
print(points + 2)''',
      walkthrough:
          'Le programme correct affiche 5. Remplace uniquement points par point dans le print : ce nom n’a pas été défini et Python signale NameError. Les deux orthographes doivent correspondre. Rétablis points, puis retire la parenthèse fermante : Python signale alors SyntaxError avant de réaliser les instructions. Le libellé précis et l’endroit souligné peuvent varier selon la version. Corrige et relance après chaque modification ; une sortie correcte ne se déduit pas de la seule disparition du soulignement dans l’éditeur.',
      task:
          'Joue au détective : provoque chaque erreur séparément, relève son nom et sa ligne, puis rétablis le résultat 5.',
      question:
          'Que vérifier d’abord si le diagnostic annonce que point n’est pas défini ?',
      answers: [
        'Le nombre de couleurs de l’éditeur',
        'L’orthographe du nom et sa définition avant son utilisation',
        'La taille de la fenêtre uniquement',
      ],
      correct: 1,
      feedback:
          'Un nom doit avoir été défini avant sa lecture. points et point sont deux noms différents ; le diagnostic permet de retrouver cette différence.',
      documentTopics: [
        'python-manual-a3711a028bea8d4d847d',
        'python-manual-bb23d18ba8329bd50e89',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un chemin avec if',
      language: 'Python',
      explanation:
          'Une condition est une question dont la réponse peut être vraie ou fausse. La comparaison points >= 5 demande si points vaut au moins 5. Le résultat est une valeur booléenne, True ou False. L’instruction if exécute un groupe de lignes seulement si sa condition est vraie ; else propose le chemin contraire. En Python, les deux-points annoncent un bloc et les espaces au début des lignes indiquent quelles instructions lui appartiennent. Utilise quatre espaces de manière régulière. Pour tester l’égalité, écris == ; le signe = seul reste réservé à l’affectation.',
      example: r'''points = 5
if points >= 5:
    print("Porte ouverte")
else:
    print("Encore un effort")
print("Fin du tour")''',
      walkthrough:
          'La valeur initiale est 5. >= inclut l’égalité, donc la condition est vraie. Python exécute le premier print indenté et saute la branche else. Le dernier print commence au même niveau que if : il appartient à la suite du programme et s’exécute dans les deux cas. La sortie contient Porte ouverte puis Fin du tour. L’indentation organise ainsi l’exécution ; elle ne sert pas seulement à rendre le fichier joli.',
      task:
          'Teste la porte avec 4, 5 puis 6 points et prédis le message avant chaque lancement.',
      question: 'Que signifie points >= 5 ?',
      answers: [
        'Remplacer points par 5',
        'Vérifier que points vaut au moins 5',
        'Ajouter 5 à points',
      ],
      correct: 1,
      feedback:
          '>= compare deux valeurs et inclut l’égalité. Cette comparaison ne modifie pas points.',
      documentTopics: [
        'python-manual-489975bd25fc5229e0c3',
        'python-manual-bb541ddb4b96c802c800',
      ],
    ),
    FoundationTopic(
      id: 'lists',
      title: 'Préparer un inventaire avant de le parcourir',
      language: 'Python',
      explanation:
          'Une liste rassemble plusieurs valeurs dans un ordre. Les crochets entourent ses éléments et les virgules les séparent. Un indice est le numéro d’une position : le premier vaut 0. len donne le nombre d’éléments, ce qui ne désigne pas la dernière position. Une liste peut changer : append ajoute une valeur à sa fin et une affectation à un indice remplace un élément présent. Le point choisit une opération de cette liste ; les parenthèses transmettent la valeur à ajouter. Nous lirons d’abord un inventaire directement, sans boucle ni fonction à définir.',
      example: r'''objets = ["cle", "carte"]
print(objets[0])
objets.append("lampe")
objets[1] = "boussole"
print(len(objets))
print(objets)''',
      walkthrough:
          'objets[0] affiche cle. append ajoute lampe à la troisième position. objets[1] remplace la deuxième valeur, carte, par boussole. len(objets) vaut désormais 3 ; les indices présents sont pourtant 0, 1 et 2. Le dernier print montre une représentation de toute la liste avec ses crochets et ses textes. objets[3] demanderait une quatrième valeur absente et déclencherait IndexError. La liste vide s’écrit [] et sa longueur vaut 0 : elle ne possède aucun premier élément à lire.',
      task:
          'Ajoute une corde puis remplace la lampe par une gourde. Prédis la longueur et l’inventaire final avant de lancer le programme.',
      question:
          'Quels indices sont présents dans une liste de trois éléments ?',
      answers: ['0, 1 et 2', '1, 2 et 3', '0, 1, 2 et 3'],
      correct: 0,
      feedback:
          'La longueur est 3, mais les positions commencent à zéro : la dernière vaut 2. Une liste vide n’a aucune position valide.',
      documentTopics: [
        'python-manual-abac0cf1cf91b799d9b4',
        'python-manual-fc65af036bee1fbb50c6',
      ],
    ),
    FoundationTopic(
      id: 'lists-loops',
      title: 'Parcourir une petite liste',
      language: 'Python',
      explanation:
          'Une liste rassemble plusieurs valeurs dans un ordre précis. Les crochets entourent ses éléments, séparés par des virgules. On peut lire un élément avec son indice, c’est-à-dire sa position numérique ; la première position porte le numéro 0. Pour effectuer une action sur chaque élément, une boucle for évite de recopier plusieurs fois les mêmes lignes. Elle donne successivement à un nom temporaire la valeur de chaque élément, puis exécute son bloc. La liste peut contenir du texte ou des nombres. Commence avec quelques valeurs connues pour pouvoir vérifier le parcours à la main.',
      example: r'''tresors = ["cle", "carte", "diamant"]
print(tresors[0])
for tresor in tresors:
    print(tresor)''',
      walkthrough:
          'La première ligne crée une liste de trois chaînes. tresors[0] lit la première, cle. La boucle for se lit « pour chaque tresor dans tresors ». À son premier passage, tresor vaut cle, puis carte et enfin diamant. Le print indenté est donc exécuté trois fois. Le nom au singulier désigne l’élément courant ; celui au pluriel désigne toute la liste. L’exemple affiche cle une première fois avant le parcours, puis les trois trésors.',
      task:
          'Ajoute une quatrième trouvaille à la liste et fais afficher son nom par la boucle.',
      question: 'Quel indice désigne la première valeur d’une liste Python ?',
      answers: ['1', 'La longueur de la liste', '0'],
      correct: 2,
      feedback:
          'Les indices commencent à 0. Une liste de trois éléments possède les indices 0, 1 et 2.',
      documentTopics: [
        'python-manual-abac0cf1cf91b799d9b4',
        'python-manual-1cc9d0394fc5f9c25941',
      ],
    ),
    FoundationTopic(
      id: 'counting',
      title: 'Compter des tours et construire une somme',
      language: 'Python',
      explanation:
          'Pour répéter une action un nombre connu de fois, range fournit une suite d’entiers utilisable par for. range(3) donne 0, 1 et 2 ; avec deux valeurs, range(1, 4) commence à 1 et s’arrête avant 4. Cette borne finale est exclue. Un accumulateur est une variable qui conserve un résultat au fil des tours. On l’initialise avant la boucle, puis chaque passage utilise la valeur précédente pour produire la suivante. Tu peux ainsi calculer la somme de plusieurs récompenses avec les seules variables et boucles déjà rencontrées, sans définir une fonction.',
      example: r'''total = 0
for tour in range(1, 4):
    total = total + tour
    print(tour, total)
print("Fin", total)''',
      walkthrough:
          'range(1, 4) fournit 1, 2 puis 3. total commence à zéro et devient successivement 1, 3 puis 6. Le print indenté montre chaque tour et son total ; une virgule permet de transmettre plusieurs valeurs à print. Le dernier affichage est hors du bloc et montre Fin 6 une seule fois. Remettre total à zéro dans la boucle effacerait la somme précédente à chaque passage. Avec range(1, 1), il n’y aurait aucun tour et le total initial resterait 0.',
      task:
          'Additionne les récompenses de 1 à 5 en changeant seulement la borne finale. Vérifie ensuite un parcours sans tour avec range(1, 1).',
      question: 'Quelles valeurs fournit range(1, 4) ?',
      answers: ['1, 2, 3 et 4', '0, 1, 2 et 3', '1, 2 et 3'],
      correct: 2,
      feedback:
          'Le départ 1 est inclus et la borne finale 4 est exclue. Pour inclure 5, on choisirait une borne finale égale à 6.',
      documentTopics: [
        'python-manual-9ae4f9480b7dee2d5a48',
        'python-2022-p0008',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Fabriquer une fonction qui rend un résultat',
      language: 'Python',
      explanation:
          'Une fonction regroupe des instructions sous un nom pour pouvoir les réutiliser. Sa définition commence par def. Les paramètres sont les noms des informations qu’elle recevra ; lors d’un appel, les valeurs transmises s’appellent des arguments. Définir une fonction prépare son comportement, mais ne lance pas encore son bloc. return fournit un résultat au code appelant et termine l’appel en cours. Ce résultat peut être conservé dans une variable, utilisé dans un calcul ou affiché. Distingue cette transmission de print, qui écrit seulement à l’écran. Cette séparation permet de vérifier un calcul sans dépendre de son affichage.',
      example: r'''def prix_billets(prix, quantite):
    total = prix * quantite
    return total

commande = prix_billets(4, 3)
print(commande)''',
      walkthrough:
          'def crée la fonction prix_billets avec deux paramètres séparés par une virgule. Les deux-points et l’indentation délimitent son corps. L’appel prix_billets(4, 3) donne 4 à prix et 3 à quantite. Le produit vaut 12 ; return le transmet, puis commande reçoit cette valeur. Le dernier print affiche 12. Les paramètres sont des noms locaux à l’appel : ils rendent la même recette utilisable pour une autre commande.',
      task:
          'Ajoute une commande de deux billets à 7 euros, puis affiche la somme des deux commandes.',
      question: 'Quel mot transmet le résultat d’une fonction à son appelant ?',
      answers: ['return', 'print', 'def'],
      correct: 0,
      feedback:
          'return rend le résultat. def définit la fonction et print affiche une valeur ; ces trois rôles sont distincts.',
      documentTopics: ['python-manual-f513b16ff4378443c0d7'],
    ),
    FoundationTopic(
      id: 'dictionaries',
      title: 'Retrouver une quantité par son nom',
      language: 'Python',
      explanation:
          'Une liste repère ses éléments par leur position ; un dictionnaire associe une clé à une valeur. Une clé est ici un nom de produit, comme "pomme", et sa valeur est une quantité. Les accolades contiennent les paires clé: valeur, séparées par des virgules. Chaque clé est unique : affecter une nouvelle quantité à la même clé remplace la précédente. Les crochets lisent une clé qui doit exister. get permet de prévoir une valeur de remplacement lorsqu’une clé manque ; lire cette valeur de remplacement ne crée aucune entrée. Le test in demande si une clé est présente, même lorsque sa quantité est zéro.',
      example: r'''stock = {"pomme": 3, "poire": 0}
stock["pomme"] = stock["pomme"] + 2
print(stock["pomme"])
print(stock.get("prune", 0))
print("poire" in stock)
print("prune" in stock)
for produit in stock:
    print(produit, stock[produit])''',
      walkthrough:
          'Les sorties commencent par 5, 0, True et False. poire existe avec zéro ; prune n’existe pas, même après get. La boucle parcourt les clés dans leur ordre d’insertion et affiche pomme 5 puis poire 0. stock["prune"] provoquerait KeyError : le programme demanderait une entrée absente sans prévoir ce cas. {} crée un dictionnaire vide, dont le parcours ne réalise aucun tour. Les clés de cet exemple sont des chaînes ; elles ne désignent pas des indices numériques.',
      task:
          'Dans bonjour.py, ajoute stock["prune"] = 4 avant les affichages, enregistre et lance le fichier. Prédis les quatre premières sorties puis le nouveau parcours. Pour un essai séparé du cas vide, repars du modèle, remplace la création de stock par {}, retire toutes les affectations à une clé et retire print(stock["pomme"]) : il lirait une clé absente. Garde get, les tests de présence et la boucle ; attends 0, False et False, sans ligne de parcours.',
      question: 'Que prouve stock.get("prune", 0) lorsqu’il renvoie 0 ?',
      answers: [
        'Que prune a été ajouté au dictionnaire',
        'Que prune existe forcément avec une quantité nulle',
        'Que la valeur est nulle ou que la clé manque ; in distingue ces cas',
      ],
      correct: 2,
      feedback:
          'La valeur de remplacement peut être identique à une vraie quantité. get ne crée pas de clé ; le test "prune" in stock vérifie sa présence.',
      documentTopics: ['python-manual-75c8b92b7f81cad1a32d'],
    ),
    FoundationTopic(
      id: 'input-conversion',
      title: 'Recevoir une saisie et convertir son texte',
      language: 'Python',
      explanation:
          'input affiche une question dans le terminal, attend une ligne saisie au clavier puis renvoie une chaîne sans le retour à la ligne final. Même si tu saisis des chiffres, ce résultat reste du texte. int tente de transformer ce texte en entier pour permettre un calcul. Une conversion peut échouer : "trois" ou "2.5" ne représentent pas un entier accepté par cet appel. Nous observerons ce diagnostic avant d’apprendre à le traiter à l’étape suivante. Cet exercice interactif se lance avec Python dans le terminal préparé au début du cours ; un écran qui ne propose pas de saisie ne remplace pas cet environnement.',
      example: r'''texte = input("Combien de billets ? ")
quantite = int(texte)
print("Prix", quantite * 4)''',
      walkthrough:
          'Enregistre dans bonjour.py et lance python bonjour.py, ou python3 bonjour.py selon ton système. Le programme attend après la question. Saisis 3 puis Entrée : input renvoie "3", int produit le nombre 3 et le dernier print affiche Prix 12. Saisir 0 donne Prix 0. Saisir trois provoque ValueError à la conversion ; le calcul suivant n’est pas exécuté. Cette erreur diffère d’une quantité négative : int("-1") réussit, même si une billetterie devrait ensuite refuser cette quantité avec une condition métier.',
      task:
          'Lance séparément les saisies 3, 0 et trois. Relève le résultat ou le nom de l’erreur pour chacune. Ajoute ensuite un if quantite < 0 avant le calcul pour afficher Quantite refusee dans ce cas et place le calcul dans else.',
      question:
          'Quel est le type de la valeur directement renvoyée par input ?',
      answers: ['Une chaîne de caractères', 'Toujours un entier', 'Un booléen'],
      correct: 0,
      feedback:
          'input renvoie le texte saisi. int effectue une opération distincte, susceptible de lever ValueError si ce texte ne décrit pas un entier.',
      documentTopics: ['python-manual-3e8ef1fd3c0c5fd9bba9'],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Traiter une conversion refusée sans masquer les autres erreurs',
      language: 'Python',
      explanation:
          'Une exception interrompt les instructions en cours et transporte une information d’échec. try délimite les instructions surveillées ; except ValueError traite une erreur de valeur de ce type. Si int réussit, le gestionnaire est ignoré. S’il échoue, la suite du bloc try est sautée et le gestionnaire s’exécute. La clause else placée après except contient les instructions à réaliser uniquement en l’absence d’exception dans try. Cibler ValueError permet de ne pas masquer une faute de nom ou une autre panne inattendue. Un gestionnaire ne répare pas automatiquement l’entrée et ne relance pas le bloc.',
      example: r'''for texte in ["3", "0", "dragon"]:
    try:
        quantite = int(texte)
    except ValueError:
        print("Entier attendu")
    else:
        print("Prix", quantite * 4)
print("Fin des essais")''',
      walkthrough:
          'Les deux premières conversions réussissent et affichent Prix 12 puis Prix 0. Avec dragon, int lève ValueError ; except affiche Entier attendu et le else n’est pas exécuté. Le programme continue ensuite et affiche Fin des essais. Il ne réutilise donc pas la quantité du tour précédent pour facturer l’entrée invalide. Le test de quantité négative reste une décision supplémentaire, puisque convertir -1 ne déclenche pas cette exception.',
      task:
          'Remplace les entrées par ["-1", "2.5", ""] puis relance bonjour.py. Prédis Prix -4 pour la conversion valide et Entier attendu deux fois. Ajoute dans else un refus des quantités négatives ; conserve except ValueError précis.',
      question: 'Que fait else après ce try/except ?',
      answers: [
        'Il réessaie automatiquement la conversion',
        'Il s’exécute seulement si le bloc try a réussi',
        'Il traite toutes les erreurs de programmation',
      ],
      correct: 1,
      feedback:
          'else réserve le calcul au chemin réussi. except ValueError traite la conversion refusée ; une autre exception continue à être signalée.',
      documentTopics: ['python-manual-3e8ef1fd3c0c5fd9bba9'],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Écrire puis relire un fichier fermé correctement',
      language: 'Python',
      explanation:
          'Un fichier conserve du texte après la fin du programme. Son chemin indique où le trouver : "notes-atelier.txt" désigne ici un fichier dans le dossier courant du terminal. open ouvre un accès à ce fichier. Le mode "w" crée le fichier ou remplace entièrement son contenu ; utilise donc un dossier d’essai. "r" demande une lecture. encoding="utf-8" est un argument nommé qui choisit la manière de représenter les caractères. with ... as fichier donne un nom à l’accès ouvert et assure sa fermeture à la sortie du bloc, même en cas d’exception. write écrit du texte, read le lit. OSError représente une panne d’accès au fichier.',
      example: r'''try:
    with open("notes-atelier.txt", "w", encoding="utf-8") as fichier:
        fichier.write("Carte trouvee\n")
    with open("notes-atelier.txt", "r", encoding="utf-8") as fichier:
        contenu = fichier.read()
except OSError:
    print("Acces au fichier impossible")
else:
    print(contenu, end="")''',
      walkthrough:
          'Lance ce programme depuis ton dossier d’atelier. Le premier with écrit une ligne puis ferme l’accès. Le second rouvre le fichier pour lire son contenu avant de le fermer. \n représente un retour à la ligne dans le texte ; end="" évite que print en ajoute un second. La sortie attendue est Carte trouvee sur une ligne et le fichier subsiste. Si ouvrir ou écrire échoue, le calcul ne passe pas dans else. read charge ici tout le petit fichier : ce choix ne convient pas à un fichier sans limite de taille.',
      task:
          'Ouvre le fichier produit dans ton éditeur pour contrôler sa présence. Relance avec un autre message et constate le remplacement. Pour observer un fichier absent, remets le modèle puis change seulement le nom dans le second open en absent-atelier.txt, un nom qui n’existe pas dans ce dossier : attends le message d’échec.',
      question: 'Quel effet a le mode "w" sur un fichier déjà présent ?',
      answers: [
        'Il garde le texte et ajoute toujours à la fin',
        'Il lit sans rien modifier',
        'Il remplace son contenu lors de l’ouverture',
      ],
      correct: 2,
      feedback:
          'Le mode w tronque le fichier existant. Le mode a sert à ajouter ; with assure la fermeture mais ne transforme pas une écriture en sauvegarde sans perte.',
      documentTopics: [
        'python-manual-905f81887fb09e44773c',
        'python-manual-fd492e3536cebd87016e',
      ],
    ),
    FoundationTopic(
      id: 'local-modules',
      title: 'Séparer une recette et le programme qui l’utilise',
      language: 'Python',
      explanation:
          'Un module est un fichier Python dont un autre fichier peut utiliser les définitions. import tarifs charge le fichier tarifs.py et rend son nom disponible dans le programme appelant. Le point dans tarifs.prix choisit la fonction prix définie dans ce module. Les deux fichiers ci-dessous sont voisins dans le même dossier ; les lignes de commentaire indiquent où les séparer. Le fichier de recettes définit une fonction sans lancer d’affichage. Un module peut aussi contenir des instructions exécutées lors de son premier import dans un processus : garder ici seulement les définitions évite une sortie imprévue.',
      example: r'''# Fichier tarifs.py
def prix(quantite):
    return quantite * 4

# Fichier bonjour.py
import tarifs

print(tarifs.prix(3))
print(tarifs.prix(0))''',
      walkthrough:
          'Crée réellement les deux fichiers indiqués, puis lance seulement bonjour.py depuis leur dossier. Python trouve tarifs.py, prépare prix et calcule 12 puis 0 pour les deux appels. Écrire prix(3) sans le préfixe ne fonctionnerait pas avec ce seul import : le nom introduit ici est tarifs. Ne nomme pas un de tes fichiers comme un module standard que tu souhaites importer. Après une modification de tarifs.py, relance le programme depuis le terminal pour repartir d’un nouveau processus et recharger son contenu.',
      task:
          'Change le tarif en 5 dans tarifs.py puis relance bonjour.py pour obtenir 15 et 0. Ajoute dans bonjour.py un troisième appel pour deux billets, sans recopier la fonction et sans mélanger les deux fichiers.',
      question: 'Que rend disponible import tarifs dans bonjour.py ?',
      answers: [
        'Le nom tarifs, par lequel on peut appeler tarifs.prix',
        'Toutes les fonctions sous des noms sans préfixe',
        'Uniquement le texte du nom de fichier',
      ],
      correct: 0,
      feedback:
          'Cette forme d’import lie le nom du module. Le point permet d’accéder à ses définitions ; elle ne copie pas chaque nom directement dans bonjour.py.',
      documentTopics: ['python-manual-c552e6bf55f91d542ed5'],
    ),
    FoundationTopic(
      id: 'regression-assertions',
      title: 'Vérifier un résultat et voir un test échouer',
      language: 'Python',
      explanation:
          'Un test exécute une recette et compare son résultat à une attente choisie à l’avance. assert condition, "message" ne fait rien si la condition est vraie ; sinon, il lève AssertionError et arrête ce petit programme avec un diagnostic. Nous testons un cas courant, zéro et une autre quantité, plutôt que de nous contenter d’imprimer des nombres. Ces assertions vérifient notre propre calcul dans un lancement normal de Python. L’option d’optimisation -O peut les supprimer : elles ne doivent donc pas remplacer les conditions et exceptions nécessaires pour contrôler des données extérieures.',
      example: r'''def prix(quantite):
    return quantite * 4

assert prix(3) == 12, "Trois billets"
assert prix(0) == 0, "Aucun billet"
assert prix(1) == 4, "Un billet"
print("3 cas verifies")''',
      walkthrough:
          'Ce fichier est autonome : remplace entièrement bonjour.py, puis lance-le normalement, sans -O. Les trois égalités sont vraies et la sortie attendue est 3 cas verifies. Change uniquement * 4 en + 4 dans la fonction : le premier assert devient faux et signale AssertionError: Trois billets ; le message final n’est pas atteint. Un test réussi affirme seulement ces attentes pour ces entrées. Il ne démontre pas que toutes les quantités et toutes les règles métier ont été couvertes.',
      task:
          'Observe la réussite, puis la panne provoquée par + 4. Rétablis la multiplication et ajoute assert prix(2) == 8, "Deux billets" ; adapte le message final au nombre de cas. Garde une capture du diagnostic et de la réussite après correction.',
      question:
          'Que signifie le message final quand ces assertions sont actives ?',
      answers: [
        'Tous les programmes de billetterie sont corrects',
        'Les trois comparaisons exécutées ont réussi',
        'Aucun calcul n’a eu besoin d’être exécuté',
      ],
      correct: 1,
      feedback:
          'Le programme a exécuté ces trois cas et leurs comparaisons. D’autres entrées et d’autres règles demandent des tests supplémentaires.',
      documentTopics: ['python-manual-1719c87d0ccb3b09b1bf'],
    ),
    FoundationTopic(
      id: 'json-notebook',
      title: 'Sauvegarder un carnet JSON sans effacer un document refusé',
      language: 'Python',
      explanation:
          'Objectif : prolonger les fichiers et dictionnaires connus avec un carnet de visites conservé en JSON. JSON est un format de texte qui représente notamment objets, listes, nombres et booléens. json.load reconstruit une valeur Python ; réussir cette lecture ne prouve pas que les champs attendus existent. Notre contrat exige un dictionnaire avec visites entier positif ou nul. type donne le type exact : ce choix exclut True, qui est un booléen même si Python le traite aussi comme un entier dans certains calculs. Path décrit un chemin ; __file__ est le fichier du programme. with_name choisit un voisin de ce fichier, indépendamment du dossier du terminal. Une absence commence un nouveau carnet ; un fichier présent mais invalide arrête la modification. La copie .bak garde la version précédente avant son remplacement.',
      example: r'''import json
import shutil
from pathlib import Path

def valider(document):
    if type(document) is not dict:
        raise ValueError("Objet attendu")
    visites = document.get("visites")
    if type(visites) is not int or visites < 0:
        raise ValueError("visites : entier positif ou nul attendu")
    return {"visites": visites}

def charger(chemin):
    try:
        with chemin.open("r", encoding="utf-8") as fichier:
            document = json.load(fichier)
    except FileNotFoundError:
        return {"visites": 0}
    return valider(document)

def sauvegarder(chemin, document):
    texte = json.dumps(valider(document), ensure_ascii=False, indent=2)
    copie = chemin.with_suffix(".json.bak")
    temporaire = chemin.with_suffix(".json.tmp")
    if chemin.exists():
        shutil.copy2(chemin, copie)
    temporaire.write_text(texte, encoding="utf-8")
    temporaire.replace(chemin)

chemin = Path(__file__).with_name("carnet-atelier.json")
try:
    carnet = charger(chemin)
    carnet["visites"] += 1
    sauvegarder(chemin, carnet)
except json.JSONDecodeError:
    print("JSON mal forme : fichier conserve")
except UnicodeError:
    print("Texte UTF-8 attendu : fichier conserve")
except ValueError as erreur:
    print("Contenu refuse :", erreur)
except OSError as erreur:
    print("Acces impossible :", erreur)
else:
    print("Visites sauvegardees :", carnet["visites"])''',
      walkthrough:
          'Enregistre le programme complet dans carnet.py et lance-le avec Python 3.12 ou ultérieur depuis un dossier d’essai. raise crée le refus ; as erreur permet de lire son message. Les fonctions utilisent les préliminaires déjà appris. La première lecture absente prépare zéro, puis le programme ajoute une visite. json.dumps fabrique le texte avant toute écriture. copy2 conserve le fichier existant ; write_text ferme le petit fichier temporaire et replace remplace la destination. Le message de succès n’est atteint qu’après ces opérations. Cette méthode ne constitue pas une transaction durable face à une coupure de courant et ne gère pas deux programmes écrivant ensemble. Un échec d’écriture demande d’examiner .json, .bak et .tmp avant une reprise ; ne présente pas la valeur en mémoire comme déjà sauvée.',
      task:
          'À exécuter dans un nouveau dossier : lance deux fois et vérifie les compteurs 1 puis 2 ainsi que la copie précédente. Remplace ensuite le contenu du JSON successivement par {, {"visites":"2"} et {"visites":true} : chacun doit être refusé sans réécriture. Avant chaque essai, garde une copie valide hors de ces trois noms. Pour récupérer, arrête le programme, examine la .bak, copie son contenu valide dans le .json puis relance. Consigne les résultats réels et un éventuel diagnostic d’accès ; ces cas ne sont pas déclarés exécutés ici.',
      question: 'Pourquoi valider les champs après json.load ?',
      answers: [
        'Un JSON lisible peut avoir une forme ou un type de valeur incorrect',
        'json.load écrit automatiquement dans le fichier',
        'Une copie .bak valide tous les futurs documents',
      ],
      correct: 0,
      feedback:
          'La syntaxe JSON et le contrat du carnet sont deux contrôles distincts. Le programme refuse le contenu incorrect avant sauvegarde et n’annonce le succès qu’après le remplacement.',
      solution: r'''# Correction des documents d'essai :
# 1. Un document valide est {"visites": 2}.
# 2. { provoque JSONDecodeError ; ne pas le remplacer par zero.
# 3. "2" et true ne sont pas des entiers du contrat.
# Recuperation manuelle, programme arrete : examiner carnet-atelier.json.bak,
# en copier le contenu valide dans carnet-atelier.json, puis relancer carnet.py.
# Ne pas remplacer le fichier avant d'avoir conserve le document a diagnostiquer.
# Apres reprise, comparer la visite affichee au contenu effectivement ecrit.''',
      documentTopics: [
        'python-manual-91766f3e010b0af632f9',
        'python-manual-b42215ce3090dc6aed61',
        'https://docs.python.org/fr/3.12/library/json.html#json.load',
        'https://docs.python.org/fr/3.12/library/pathlib.html#pathlib.Path.replace',
        'https://docs.python.org/fr/3.12/library/shutil.html#shutil.copy2',
      ],
    ),
    FoundationTopic(
      id: 'unittest-discovery',
      title: 'Découvrir des tests de contrat avec unittest',
      language: 'Python',
      explanation:
          'Objectif : obtenir un rapport de tests du contrat JSON, au-delà des assert déjà connus. unittest est inclus dans Python. Une classe regroupe ici des tests ; class TestCarnet(unittest.TestCase) crée un type spécialisé à partir du type fourni par unittest. self désigne le test en cours. Une méthode est une fonction de cette classe ; son nom test_ permet sa découverte. assertEqual compare attendu et obtenu ; assertRaises attend précisément une exception. Le bloc with surveille l’appel qui doit échouer. Ces méthodes restent des vérifications de test même quand les assert du langage sont désactivés. Pour que l’import soit sans écriture, le module carnet_contrat.py ci-dessous ne contient que la règle à vérifier.',
      example: r'''# carnet_contrat.py
def visites(document):
    if type(document) is not dict:
        raise ValueError("Objet attendu")
    valeur = document.get("visites")
    if type(valeur) is not int or valeur < 0:
        raise ValueError("Compteur invalide")
    return valeur

# test_carnet.py
import unittest
from carnet_contrat import visites

class TestCarnet(unittest.TestCase):
    def test_compteur(self):
        self.assertEqual(visites({"visites": 2}), 2)

    def test_zero(self):
        self.assertEqual(visites({"visites": 0}), 0)

    def test_champ_refuse(self):
        with self.assertRaises(ValueError):
            visites({"visites": "2"})''',
      walkthrough:
          'Sépare réellement les deux fichiers, puis, dans leur dossier, lance python -m unittest discover -s . -p "test_*.py" -v (python3 si nécessaire). -m lance le module, discover recherche les fichiers et -v nomme les tests. Le rapport doit compter trois tests et annoncer leur issue ; conserve le vrai rapport et la version Python, sans recopier un temps inventé. La troisième vérification réussit seulement si le refus attendu est produit. Importer carnet.py de la leçon précédente aurait déclenché son programme principal : le module de contrat évite cet effet. Ces tests portent sur la validation, pas encore sur une panne du disque.',
      task:
          'Ajoute un test du champ manquant, un de True et un de -1. Fais ensuite une régression contrôlée : remplace la vérification du type par une conversion int(valeur). Le texte "2" doit alors être détecté comme accepté à tort. Rétablis le contrat puis relance la découverte. Les commandes sont des consignes d’atelier, non des tests lancés par ce lot.',
      question: 'Quand assertRaises(ValueError) considère-t-il le cas réussi ?',
      answers: [
        'Quand aucun appel n’est effectué',
        'Quand l’appel du bloc lève ValueError',
        'Quand toutes les erreurs sont ignorées',
      ],
      correct: 1,
      feedback:
          'Un refus prévu appartient au contrat. Son absence ou une autre exception produit un résultat de test différent ; le framework ne masque pas simplement les problèmes.',
      solution: r'''# A ajouter dans la classe TestCarnet :
    def test_absent(self):
        with self.assertRaises(ValueError):
            visites({})

    def test_booleen(self):
        with self.assertRaises(ValueError):
            visites({"visites": True})

    def test_negatif(self):
        with self.assertRaises(ValueError):
            visites({"visites": -1})
# Conserver le test du type exact dans carnet_contrat.py.
# Relancer la decouverte : six tests sont des attentes a verifier.''',
      documentTopics: [
        'python-manual-92b362045053e7a5f7e4',
        'python-manual-ec6ff8db572adc1c69e7',
      ],
    ),
  ],
  'javascript': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à JavaScript',
      language: 'JavaScript',
      explanation:
          'JavaScript est un langage qui permet de donner des instructions à un ordinateur. Dans un navigateur, il peut réagir à un clic, vérifier une réponse ou mettre à jour le score d’un jeu. Un navigateur est le logiciel qui affiche les sites ; il possède aussi un moteur capable d’exécuter du JavaScript. Le même langage peut fonctionner ailleurs, par exemple avec Node.js, mais nous commencerons dans le navigateur. Un programme est un texte composé d’instructions précises. Tu apprendras d’abord à obtenir une sortie visible dans une console, puis à manipuler les informations qui feront vivre tes programmes.',
      example: r'''console.log("Mon aventure commence");''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis change un seul élément pour relever le défi. L’étape suivante montre où exécuter le code et où lire sa sortie. Compare ton essai à ta prédiction puis explique le résultat avec le quiz. '
          'console désigne l’outil de messages du navigateur. Le point permet de choisir son action log. Les parenthèses contiennent l’information à afficher ; ici les guillemets entourent une chaîne de caractères, c’est-à-dire du texte. Le point-virgule marque la fin de l’instruction. Cette ligne produit Mon aventure commence dans la console. Elle ne dessine pas encore un texte dans la page web : nous utilisons la sortie de travail du programme.',
      task:
          'Choisis le titre de ton aventure et transforme la ligne pour l’afficher.',
      question: 'Quel rôle joue console.log dans notre premier programme ?',
      answers: [
        'Installer le navigateur',
        'Créer un fichier image',
        'Afficher un message dans la console',
      ],
      correct: 2,
      feedback:
          'console.log écrit une information dans la console. C’est un premier moyen d’observer ce que fait le programme.',
      documentTopics: [
        'mdn-js-guide-8c9cf15085f28b5b58e0',
        'mdn-js-guide-01811ae3074cebe93bb1',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Ouvrir la console et tester une instruction',
      language: 'JavaScript',
      explanation:
          'Pour ces premiers essais, installe un navigateur récent comme Firefox, Chrome ou Edge. Ouvre un onglet vide, puis les outils de développement depuis le menu du navigateur. Dans ces outils, sélectionne Console : cette zone accepte du code et affiche ses résultats. Sur Windows ou Linux, Ctrl+Maj+J ouvre généralement la console ; les raccourcis et l’emplacement varient selon le navigateur. Saisis toi-même l’instruction ci-dessous, puis valide avec Entrée. Les outils peuvent limiter le collage pour éviter les commandes incomprises. Une fois le message visible, tu disposes déjà d’un environnement pour tous les exemples JavaScript de cette introduction.',
      example: r'''console.log("Atelier pret");
2 + 3''',
      walkthrough:
          'Saisis la première ligne dans la zone de commande puis appuie sur Entrée : Atelier pret doit apparaître. Le navigateur peut également afficher undefined, car log ne renvoie pas de résultat utile ; ce n’est pas une erreur. Saisis ensuite 2 + 3 pour obtenir 5. La console évalue cette expression et montre sa valeur. Pour les prochains exemples de plusieurs lignes, Maj+Entrée insère un retour à la ligne sans lancer le code : saisis ainsi tout le bloc avant de valider avec Entrée. Si un let ou un const a déjà été déclaré, recharge l’onglet puis relance le bloc entier. Effacer les messages de la console ne supprime pas ses variables ; ne change pas seulement la ligne de déclaration dans le même contexte.',
      task:
          'Fais annoncer trois noms de planètes avec trois appels à console.log.',
      question: 'Quel résultat vérifie que le calcul 2 + 3 a été exécuté ?',
      answers: [
        'Le nombre 5',
        'Le nom du navigateur',
        'Le texte 2 + 3 recopié dans un fichier',
      ],
      correct: 0,
      feedback:
          'La valeur 5 est le résultat de l’expression. La console peut montrer simultanément la commande saisie et sa valeur calculée.',
      documentTopics: [
        'mdn-js-guide-d215f3b8de31c679ea2c',
        'mdn-js-guide-01811ae3074cebe93bb1',
        'mdn-js-guide-bc99b14d1125576dc132',
      ],
    ),
    FoundationTopic(
      id: 'web-files',
      title: 'Créer une page et lui relier un fichier JavaScript',
      language: 'HTML',
      explanation:
          'Un éditeur de texte, comme VS Code, permet d’enregistrer du code dans des fichiers. Crée un dossier atelier-web et enregistre cet exemple en index.html, sans extension .txt supplémentaire. HTML décrit le contenu : ses balises entre < et > nomment un titre, un paragraphe ou la page. CSS décrit sa présentation : la petite règle color choisit ici la couleur du titre. JavaScript décrit les actions. Ouvre index.html dans le navigateur pour voir la page, puis sa console pour observer le message du script. Après ce premier essai autonome, tu sépareras le JavaScript dans atelier.js, un fichier voisin chargé par la page.',
      example: r'''<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <title>Mon atelier</title>
  <style>h1 { color: teal; }</style>
</head>
<body>
  <h1>Mon aventure</h1>
  <p>La console montre les actions du programme.</p>
  <script>
    console.log("Fichier charge");
  </script>
</body>
</html>''',
      walkthrough:
          'doctype annonce HTML, head contient les réglages et body le contenu visible. h1 marque le titre principal, p un paragraphe ; les balises avec / ferment leur contenu. Le script affiche Fichier charge dans la console. Pour le séparer, crée atelier.js contenant seulement console.log("Fichier charge"); puis remplace le bloc script par <script src="atelier.js" defer></script>. src indique le fichier voisin et defer attend la lecture du HTML. Enregistre les deux fichiers et recharge la page pour vérifier le même message.',
      task:
          'Sépare le script dans atelier.js, change son message puis recharge index.html pour vérifier le lien entre les deux fichiers.',
      question:
          'Quel attribut de script indique le fichier JavaScript à charger ?',
      answers: ['color', 'src', 'lang'],
      correct: 1,
      feedback:
          'src donne l’adresse du fichier JavaScript. Ici atelier.js est cherché dans le même dossier qu’index.html ; defer reporte son exécution après la lecture du HTML.',
      documentTopics: [
        'javascript-2020/environnement',
        'javascript-2020/ecrire',
        'html-css-2020/balises',
        'html-css-2020/structure',
        'html-css-2020/enregistrer',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Distinguer calcul, texte et décision',
      language: 'JavaScript',
      explanation:
          'JavaScript manipule différentes sortes de valeurs. number représente notamment 7 et 2.5 ; string représente du texte comme "carte" ; boolean représente true ou false, soit vrai ou faux. Un point sert de séparateur décimal dans le code. Une expression produit une valeur : 2 + 3 calcule un nombre. Avec deux chaînes, + assemble les textes. Si un texte participe à + avec un nombre, une conversion peut produire une concaténation inattendue. Pour commencer, garde les nombres sans guillemets et les messages entre guillemets. Tu pourras ainsi prévoir ce que chaque opération doit donner.',
      example: r'''console.log(2 + 3);
console.log("2" + "3");
console.log(7 / 2);
console.log(true);''',
      walkthrough:
          'La première sortie est 5, car les deux valeurs sont numériques. La deuxième est le texte 23 : les guillemets empêchent une addition numérique. / réalise ici une division qui donne 3.5, même avec deux nombres écrits sans décimales. La dernière ligne affiche le booléen true, écrit sans guillemets. L’ordre des quatre instructions détermine l’ordre des sorties. console.log permet de voir les valeurs, sans changer leur type.',
      task: 'Prédis puis compare les résultats de 4 + 1, "4" + "1" et "4" + 1.',
      question: 'Quelle valeur est un booléen JavaScript ?',
      answers: ['"false"', 'false', '2.5'],
      correct: 1,
      feedback:
          'false sans guillemets est un booléen. "false" est une chaîne de caractères, même si son contenu évoque une décision.',
      documentTopics: [
        'mdn-js-guide-ea0058605651d97d32dc',
        'mdn-js-guide-169029c7a773e96f5040',
        'mdn-js-guide-28adb90e82191577c6dd',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Conserver une valeur avec const et let',
      language: 'JavaScript',
      explanation:
          'Une variable donne un nom à une valeur afin de la retrouver dans les instructions suivantes. const déclare un nom que l’on ne pourra pas réaffecter ; let autorise le remplacement de sa valeur. Le signe = associe au nom de gauche la valeur calculée à droite. Il ne pose pas une équation. L’instruction points = points + 2 lit l’ancienne valeur, ajoute 2 puis conserve le nouveau résultat. Utilise const pour une information stable et let pour un compteur qui évolue. Respecte les majuscules : points et Points désignent des noms différents dans JavaScript.',
      example: r'''const joueur = "Mina";
let points = 3;
const avant = points;
points = points + 2;
console.log(joueur, avant, points);''',
      walkthrough:
          'joueur conserve le texte Mina. points reçoit d’abord 3 ; avant reçoit la valeur numérique 3 à cet instant. La quatrième ligne calcule 3 + 2 et réaffecte points à 5. avant garde 3 : il n’est pas relié au futur de points. Les virgules de console.log transmettent plusieurs informations à afficher sur une même ligne. Tu observes Mina, 3 et 5. Réaffecter joueur serait refusé, car sa déclaration utilise const.',
      task:
          'Fais gagner encore quatre points au joueur et ajoute une sortie qui permet de suivre son score.',
      question: 'Quel mot-clé convient à un compteur qui doit être réaffecté ?',
      answers: ['let', 'const', 'console'],
      correct: 0,
      feedback:
          'let autorise la réaffectation. const conserve la même liaison ; console est l’outil de sortie et ne déclare pas de variable.',
      documentTopics: [
        'mdn-js-guide-45e49cf02cacc0e7a12d',
        'mdn-js-guide-c2b3342e9eb6588552bd',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Prendre une décision dans un bloc',
      language: 'JavaScript',
      explanation:
          'Une comparaison produit une réponse true ou false. >= teste « supérieur ou égal », < teste « inférieur » et === compare strictement des valeurs, sans convertir le texte en nombre. if choisit un bloc lorsque sa condition est vraie ; else choisit l’autre bloc. Les parenthèses entourent la condition et les accolades regroupent les instructions du chemin choisi. L’indentation aide à les lire, même si ce sont les accolades qui délimitent réellement le bloc. Pour vérifier un score, commence par des cas juste avant, exactement sur et juste après le seuil : cela rend les erreurs de comparaison faciles à repérer.',
      example: r'''const points = 5;
if (points >= 5) {
  console.log("Niveau suivant");
} else {
  console.log("Recommence");
}
console.log(5 === "5");''',
      walkthrough:
          'points vaut 5 et le test >= inclut cette valeur. Le programme affiche donc Niveau suivant et ignore Recommence. L’accolade fermante termine chaque bloc. La dernière ligne est indépendante de if ; elle compare le nombre 5 à la chaîne "5" et affiche false. Le signe = des déclarations attribue une valeur, tandis que === pose une question d’égalité stricte. Mélanger ces rôles change le comportement du programme.',
      task:
          'Règle le seuil d’un passage secret à 8 points, puis teste les scores 7, 8 et 9.',
      question: 'Que vaut 5 === "5" ?',
      answers: ['true', 'Le nombre 10', 'false'],
      correct: 2,
      feedback:
          'L’égalité stricte distingue le nombre 5 de la chaîne "5". Aucun des deux n’est converti pour les rendre égaux.',
      documentTopics: [
        'mdn-js-guide-baffc09e23652b5497e9',
        'mdn-js-guide-a13eccfd624ab02d6027',
      ],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Lire et agrandir un tableau de trouvailles',
      language: 'JavaScript',
      explanation:
          'Un tableau regroupe plusieurs valeurs dans un ordre. Les crochets entourent les éléments, séparés par des virgules. Pour lire une position, ajoute son indice entre crochets après le nom : la première position vaut 0. La propriété length donne le nombre d’éléments et push ajoute une valeur à la fin. Le point choisit cette propriété ou cette opération ; les parenthèses servent à appeler push avec la valeur à ajouter. const empêche de remplacer la liaison du tableau, mais ce tableau garde un contenu modifiable. Préparons cet inventaire avant de lui associer une boucle ou un profil.',
      example: r'''const trouvailles = ["cle", "carte"];
console.log(trouvailles[0]);
trouvailles.push("lampe");
console.log(trouvailles.length);
console.log(trouvailles[2]);''',
      walkthrough:
          'La première lecture affiche cle. push ajoute lampe après carte, donc length devient 3 et la dernière lecture affiche lampe à l’indice 2. La longueur ne donne pas un indice présent : trouvailles[3] est absent et sa lecture produirait undefined. [] est un tableau vide, de longueur 0. Modifie cet exemple dans son ensemble puis relance-le dans un contexte neuf, afin de ne pas redéclarer le même const dans la console.',
      task:
          'Ajoute une corde avec push, puis prédis la longueur et l’indice de cette nouvelle trouvaille.',
      question: 'Quel indice contient lampe après cet ajout ?',
      answers: ['3', '2', '1'],
      correct: 1,
      feedback:
          'Les positions sont 0 pour cle, 1 pour carte et 2 pour lampe. length vaut 3, mais ce nombre n’est pas le dernier indice présent.',
      documentTopics: [
        'mdn-js-guide-f17258f68b83f164bffb',
        'mdn-js-guide-26c43770a847d95f39af',
        'mdn-js-guide-2512711ece52d05f12bd',
        'mdn-js-guide-a1839651ba00cdebe0ef',
        'mdn-js-guide-386e7e1aebcbd2a617b7',
      ],
    ),
    FoundationTopic(
      id: 'iteration',
      title: 'Lire chaque récompense et additionner ses points',
      language: 'JavaScript',
      explanation:
          'Une boucle répète un bloc d’instructions. for...of prend les valeurs d’un tableau une par une, dans leur ordre, et donne un nom à la valeur courante. Les accolades délimitent les instructions à répéter. Pour additionner des points, un total doit être initialisé avant la boucle ; chaque tour ajoute ensuite la récompense courante au total précédent. let convient à ce total qui évolue. Le const de la boucle représente au contraire une nouvelle liaison pour chaque passage. Avec un tableau vide, il n’y a aucun passage et le total reste à sa valeur initiale.',
      example: r'''const recompenses = [2, 4, 6];
let total = 0;
for (const recompense of recompenses) {
  total = total + recompense;
  console.log(recompense, total);
}
console.log("Total", total);''',
      walkthrough:
          'recompense vaut successivement 2, 4 puis 6. total part de 0 et devient 2, 6 puis 12. L’affichage placé dans les accolades permet de suivre ces trois étapes ; celui situé après la fermeture affiche Total 12 une seule fois. recompense est un nom local au bloc et ne désigne pas un indice. Si tu remettais total à 0 dans ce bloc, la somme recommencerait à chaque tour. Le tableau source est simplement lu, sans être modifié.',
      task:
          'Ajoute une récompense de 8, prédis la somme, puis remplace le tableau par [] pour vérifier le cas sans récompense.',
      question: 'Combien de tours for...of effectue-t-il avec [] ?',
      answers: ['Aucun', 'Un tour avec 0', 'Un nombre de tours sans limite'],
      correct: 0,
      feedback:
          'Un tableau vide ne fournit aucune valeur. Le corps n’est pas exécuté et un total initialisé à zéro reste zéro.',
      documentTopics: [
        'mdn-js-guide-1f41a5f49f72d1165a27',
        'mdn-js-guide-6a7d4fdfce0265fd4e7d',
      ],
    ),
    FoundationTopic(
      id: 'collections',
      title: 'Organiser un inventaire et un profil',
      language: 'JavaScript',
      explanation:
          'Un tableau conserve plusieurs valeurs dans un ordre ; les crochets entourent ses éléments et les virgules les séparent. Son premier indice est 0. Un objet regroupe plutôt des informations sous des noms appelés propriétés : nom et points peuvent décrire un joueur. Les accolades d’un objet contiennent des paires propriété: valeur. Un point permet ensuite de lire une propriété. La boucle for...of visite chaque valeur d’un tableau. Une déclaration const empêche de remplacer la référence du tableau ou de l’objet, mais n’interdit pas de modifier leur contenu. Cette distinction explique les premières manipulations de profils et de scores.',
      example: r'''const objets = ["cle", "carte"];
const profil = { nom: "Mina", points: 3 };
profil.points = 4;
console.log(objets[0], profil.points);
for (const objet of objets) {
  console.log(objet);
}''',
      walkthrough:
          'objets[0] lit cle. Dans profil, le deux-points associe le nom points au nombre 3. L’affectation profil.points = 4 modifie cette propriété sans remplacer profil. Le premier affichage montre cle et 4. La boucle crée ensuite un nom objet pour la valeur courante et affiche cle puis carte. Ses accolades sont un bloc d’instructions ; celles de profil ont construit un objet. Leur sens dépend de leur emplacement dans le code.',
      task:
          'Ajoute une boussole à l’inventaire et une propriété ville au profil, puis affiche ces nouveautés.',
      question: 'Que permet const profil = { points: 3 } ?',
      answers: [
        'Remplacer profil par un autre objet',
        'Modifier profil.points',
        'Traiter points comme une variable indépendante',
      ],
      correct: 1,
      feedback:
          'La propriété peut évoluer. const protège la liaison profil contre une réaffectation ; il ne rend pas les propriétés immuables.',
      documentTopics: [
        'mdn-js-guide-1938ea39e351b5d23635',
        'mdn-js-guide-c2b3342e9eb6588552bd',
        'mdn-js-guide-f17258f68b83f164bffb',
        'mdn-js-guide-1f41a5f49f72d1165a27',
        'mdn-js-guide-6a7d4fdfce0265fd4e7d',
      ],
    ),
    FoundationTopic(
      id: 'function-values',
      title: 'Appeler une fonction qui renvoie un nombre',
      language: 'JavaScript',
      explanation:
          'Une fonction nomme une recette que l’on veut réutiliser. function commence sa définition. Le paramètre entre parenthèses nomme l’information reçue ; l’appel transmet une valeur concrète, appelée argument. return fournit le résultat au code appelant et termine cet appel. Définir la fonction prépare ses instructions, sans les exécuter. L’appel utilise son nom suivi de parenthèses avec l’argument. Commence par un simple résultat numérique : tu pourras le conserver dans une variable, l’ajouter à un autre résultat ou l’afficher séparément. La prochaine étape réunira cette recette et les objets déjà rencontrés.',
      example: r'''function doubler(nombre) {
  return nombre * 2;
}
const premier = doubler(4);
const second = doubler(3);
console.log(premier + second);''',
      walkthrough:
          'Le premier appel donne 4 au paramètre nombre et reçoit 8. Le second donne 3 et reçoit 6. premier et second conservent ces résultats ; le dernier calcul additionne 8 et 6 puis affiche 14. nombre est local à chaque appel : ce n’est pas une variable à définir avant la fonction. Remplacer return par console.log afficherait les produits, mais les appels ne fourniraient plus les nombres attendus pour l’addition finale.',
      task:
          'Crée tripler à partir de doubler et combine les résultats de tripler(2) et tripler(5) dans une seule addition.',
      question: 'Quelle valeur reçoit premier dans cet exemple ?',
      answers: ['4', 'Le texte nombre', '8'],
      correct: 2,
      feedback:
          'doubler(4) calcule 4 × 2 et return transmet 8 à la déclaration de premier. Aucun affichage n’a lieu dans cette fonction.',
      documentTopics: ['mdn-js-guide-3d9d5baccbdfc1f5ca9a'],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Créer une fonction et utiliser son retour',
      language: 'JavaScript',
      explanation:
          'Une fonction est un groupe d’instructions auquel on donne un nom pour le réutiliser. function annonce sa définition ; les paramètres entre parenthèses nomment les informations reçues. Un appel transmet des valeurs, appelées arguments, dans le même ordre. return fournit un résultat à l’appelant et termine cet appel. Définir la fonction ne l’exécute pas : il faut utiliser son nom suivi de parenthèses. Le résultat peut être un nombre, un texte ou un objet. Une variable créée dans la fonction reste locale à son bloc. Séparer calcul et affichage rend une recette utilisable à plusieurs endroits du programme.',
      example: r'''function evoluer(depart, gain) {
  const apres = depart + gain;
  return { avant: depart, apres: apres };
}
const bilan = evoluer(3, 2);
console.log(bilan.avant, bilan.apres);''',
      walkthrough:
          'L’appel evoluer(3, 2) donne 3 à depart et 2 à gain. Le corps calcule 5, puis construit un objet dont avant vaut 3 et apres vaut 5. return remet cet objet à l’appelant ; bilan le conserve. Le dernier appel à console.log consulte ses deux propriétés. Le nom apres existe dans la fonction et comme propriété de l’objet, mais ce sont deux rôles distincts que les deux-points relient explicitement.',
      task:
          'Appelle la recette avec un score de 10 et un gain de -3, puis prédis le bilan avant de l’afficher.',
      question: 'Que contient bilan.apres dans cet exemple ?',
      answers: ['5', '2', 'Le texte depart + gain'],
      correct: 0,
      feedback:
          'La fonction calcule 3 + 2 avant de construire l’objet. La propriété apres contient donc le résultat numérique 5.',
      documentTopics: [
        'mdn-js-guide-3d9d5baccbdfc1f5ca9a',
        'mdn-js-guide-1938ea39e351b5d23635',
      ],
    ),
    FoundationTopic(
      id: 'keyed-maps',
      title: 'Distinguer une clé absente avec Map',
      language: 'JavaScript',
      explanation:
          'Un objet décrit un profil avec des propriétés connues. Une Map sert à associer des clés à des valeurs pendant le programme. new Map() crée cette collection vide. set(clé, valeur) ajoute une association ou remplace sa valeur ; get(clé) lit une valeur et renvoie undefined si la clé manque. has(clé) répond séparément à la question de présence. Cette distinction compte quand une quantité présente vaut zéro. size donne le nombre de clés, sans parenthèses. Les textes qui servent de clés sont sensibles aux majuscules ; ils ne désignent pas des positions comme les indices d’un tableau.',
      example: r'''const stock = new Map();
stock.set("pomme", 3);
stock.set("poire", 0);
stock.set("pomme", 5);
console.log(stock.size);
console.log(stock.get("pomme"));
console.log(stock.get("prune"));
console.log(stock.has("poire"), stock.has("prune"));''',
      walkthrough:
          'Dans une console neuve, lance tout le bloc. Les sorties attendues sont 2, 5, undefined puis true false sur la dernière ligne : poire existe, prune manque. Modifier pomme ne crée pas une troisième clé. Lire prune ne l’ajoute pas. La collection conserve des associations jusqu’à sa modification ou la fin de ce programme ; ce stockage en mémoire ne crée pas de fichier.',
      task:
          'Ajoute stock.set("prune", 0) avant les lectures : prédis size, get("prune") et has("prune"). Recommence avec new Map() en retirant les quatre set : attends zéro clé et des lectures absentes.',
      question: 'Comment distinguer poire à zéro d’une clé qui manque ?',
      answers: [
        'Comparer uniquement les quantités à zéro',
        'Appeler has avec la clé recherchée',
        'Lire size comme l’indice de cette clé',
      ],
      correct: 1,
      feedback:
          'has vérifie la présence indépendamment de la valeur. Une quantité nulle est une valeur présente ; get renvoie undefined pour une clé absente.',
      documentTopics: ['mdn-js-guide-7643cd28b5621c3969c9'],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Signaler un refus et choisir où le traiter',
      language: 'JavaScript',
      explanation:
          'Une exception interrompt les instructions en cours. throw signale cet échec ; new Error("message") construit un objet décrivant le problème. try entoure les instructions surveillées et catch reçoit l’erreur si elles échouent. Le reste du try est alors sauté, puis le programme poursuit après catch. Notre recette refuse une quantité négative avant de calculer. Cette règle s’exécute réellement : le fait de nommer une variable quantite ne valide pas son contenu. Le gestionnaire affichera ici un message de refus ; il ne transforme pas une quantité invalide en commande réussie.',
      example: r'''function prix(quantite) {
  if (quantite < 0) {
    throw new Error("Quantite negative");
  }
  return quantite * 4;
}
for (const quantite of [3, 0, -1]) {
  try {
    console.log("Prix", prix(quantite));
  } catch (erreur) {
    console.log("Commande refusee");
  }
}
console.log("Fin");''',
      walkthrough:
          'Dans la console ou dans atelier.js relié à la page, le modèle affiche Prix 12, Prix 0, Commande refusee puis Fin. Pour -1, l’appel lève l’erreur avant return ; console.log("Prix", ...) n’est donc pas exécuté. catch reçoit ici toute erreur du try, y compris une faute de programmation : dans une application, son traitement doit distinguer les refus prévus des pannes à diagnostiquer. Ce modèle accepte seulement les petits nombres fournis ; il ne valide pas tous les types d’entrées possibles.',
      task:
          'Teste [1, -2, 0], puis remplace volontairement * 4 par + 4. La conversion en refus ne détecte pas cette mauvaise formule : relève ce besoin de tests avant de restaurer la multiplication.',
      question: 'Que devient le reste du try quand prix lève une erreur ?',
      answers: [
        'Il est ignoré au profit de catch',
        'Il est relancé automatiquement une fois',
        'Il calcule avec la dernière commande réussie',
      ],
      correct: 0,
      feedback:
          'L’exception quitte le calcul en cours et rejoint catch. Aucune valeur de prix n’est fournie pour cette commande et aucune relance n’est implicite.',
      documentTopics: [
        'mdn-js-guide-3fd436a24d6806820234',
        'mdn-js-guide-a521ca8aab15515e0548',
      ],
    ),
    FoundationTopic(
      id: 'regression-checks',
      title: 'Faire échouer un contrôle de résultat',
      language: 'JavaScript',
      explanation:
          'Un test compare une exécution à un résultat attendu fixé avant l’essai. Une fonction de contrôle peut lever une erreur lorsque les valeurs diffèrent : le programme s’arrête alors au premier défaut au lieu d’annoncer une réussite. !== signifie « différent strictement », sans conversion. Nous utilisons notre propre fonction verifier pour rendre ce mécanisme visible. Contrairement à un simple affichage ou à console.assert, ce contrôle lève explicitement une exception. Il ne remplace pas un outil complet de tests mais prépare le raisonnement : choisir des cas, provoquer une panne, puis vérifier la réparation.',
      example: r'''function prix(quantite) {
  return quantite * 4;
}
function verifier(obtenu, attendu) {
  if (obtenu !== attendu) {
    throw new Error("Resultat incorrect");
  }
}
verifier(prix(3), 12);
verifier(prix(0), 0);
verifier(prix(1), 4);
console.log("3 cas verifies");''',
      walkthrough:
          'Lance le fichier ou tout le bloc dans une console neuve. Les trois comparaisons réussissent : seule la ligne 3 cas verifies est affichée. Remplacer * par + donne 7 pour trois billets ; la première comparaison lève Resultat incorrect et le message final n’est pas atteint. Il faut lire le diagnostic et la ligne correspondante, puis restaurer la formule. Trois cas réussis ne prouvent pas une règle valable pour toutes les données.',
      task:
          'Observe réussite, échec avec +, puis réussite après correction. Ajoute le cas de deux billets attendu à 8 et adapte le message final. Garde le résultat attendu indépendant de la formule testée.',
      question: 'Pourquoi comparer à 12 plutôt qu’à prix(3) une seconde fois ?',
      answers: [
        'Le nombre 12 empêche toute exécution',
        'Deux appels suffisent à trouver toutes les erreurs',
        'Une attente indépendante peut révéler une formule fausse',
      ],
      correct: 2,
      feedback:
          'Comparer deux résultats de la même recette peut accepter deux fois la même erreur. L’attente vient du contrat calculé séparément.',
      documentTopics: ['mdn-js-guide-c2fbf160b273796b9dfc'],
    ),
    FoundationTopic(
      id: 'async-results',
      title: 'Attendre une promesse et traiter son rejet',
      language: 'JavaScript',
      explanation:
          'Une promesse représente un résultat qui sera disponible plus tard ou un échec. async fait renvoyer une promesse à une fonction, même quand son corps calcule immédiatement. Dans une fonction async, await suspend la suite de cet appel jusqu’au résultat ; il ne bloque pas tout le navigateur. Si la promesse est rejetée, await signale une exception que try/catch peut traiter. Le mot throw dans une fonction async produit ce rejet. Notre exemple ne contacte aucun serveur : il isole le mécanisme avec un calcul local avant d’apprendre les opérations réseau.',
      example: r'''async function lireScore(accepte) {
  if (accepte === false) {
    throw new Error("Score indisponible");
  }
  return 7;
}
async function demarrer() {
  for (const accepte of [true, false]) {
    try {
      const score = await lireScore(accepte);
      console.log("Score", score);
    } catch (erreur) {
      console.log("Lecture refusee");
    }
  }
  console.log("Fin");
}
demarrer();''',
      walkthrough:
          'Dans atelier.js ou une console neuve, les messages du programme sont Score 7, Lecture refusee puis Fin. La console peut aussi montrer la promesse rendue par demarrer : ce n’est pas une sortie ajoutée par console.log. La boucle attend chaque appel avant le suivant. Sans await, score contiendrait la promesse plutôt que 7 et le catch ne traiterait pas ainsi son rejet futur. Ce programme n’introduit ni délai garanti ni travail parallèle.',
      task:
          'Remplace [true, false] par [false, true, true] et prédis l’ordre des messages. Puis teste [] : aucun score n’est demandé et seul Fin apparaît.',
      question: 'Quelle valeur obtient score après un await réussi ici ?',
      answers: ['Le nombre 7', 'Toujours une promesse', 'Le nom lireScore'],
      correct: 0,
      feedback:
          'await fournit la valeur de réussite de la promesse. Un rejet prend le chemin catch au lieu de donner un score.',
      documentTopics: [
        'mdn-js-guide-cb83298678e6d89619fe',
        'mdn-js-guide-fff8197cda1b54d7955d',
        'mdn-js-guide-3409c4c0e68be7da5ac9',
      ],
    ),
    FoundationTopic(
      id: 'browser-modules',
      title: 'Relier deux modules dans un vrai navigateur',
      language: 'HTML',
      explanation:
          'Un module est un fichier JavaScript dont certaines définitions sont exportées pour être importées ailleurs. export rend ici une fonction disponible ; import { prix } choisit cette exportation nommée. Le chemin ./tarifs.js part du fichier qui importe et garde son extension. Dans HTML, type="module" demande ce mode de chargement. Ces fichiers doivent être servis par HTTP : ouvrir directement index.html par double-clic peut être refusé par les règles du navigateur. Un serveur local est un programme qui transmet les fichiers de ton dossier à ton navigateur ; il ne calcule pas notre prix à sa place.',
      example: r'''<!-- Fichier index.html -->
<!doctype html>
<html lang="fr">
<meta charset="utf-8">
<title>Modules de tarifs</title>
<p>Ouvre la console pour lire les prix.</p>
<script type="module" src="atelier.js"></script>
</html>

<!-- Fichier tarifs.js : seulement le JavaScript suivant -->
export function prix(quantite) {
  return quantite * 4;
}

<!-- Fichier atelier.js : seulement le JavaScript suivant -->
import { prix } from "./tarifs.js";
console.log(prix(3));
console.log(prix(0));''',
      walkthrough:
          'Sépare les trois fichiers dans un nouveau dossier ; les repères <!-- Fichier ... --> ne vont pas dans les fichiers .js. Un terminal est une fenêtre où saisir une commande destinée à l’ordinateur. Son dossier courant est celui où cette commande travaille : ouvre ce dossier dans ton éditeur, puis son menu Terminal > Nouveau terminal, et vérifie que l’invite montre ce dossier. Pour servir ces fichiers, installe Python 3 depuis python.org si nécessaire, vérifie python --version dans ce terminal puis lance python -m http.server 8000 ; sur macOS/Linux utilise python3. Cette commande sert les fichiers, sans demander de programmer en Python et ne va pas dans un fichier .js. Garde le terminal ouvert, visite http://localhost:8000 et ouvre la console du navigateur : attends 12 puis 0. Ctrl+C dans le terminal arrête le serveur. L’import n’appelle pas prix : les deux appels du fichier atelier le font.',
      task:
          'Change seulement le tarif dans tarifs.js, enregistre puis recharge la page pour obtenir 15 et 0 avec un tarif de 5. Provoque ensuite un nom de fichier erroné dans import, relève l’erreur réseau ou de module puis rétablis le chemin.',
      question: 'Quel attribut annonce le chargement de modules dans HTML ?',
      answers: ['defer="prix"', 'type="module"', 'charset="module"'],
      correct: 1,
      feedback:
          'type="module" active les imports et exports de ce script. Un serveur HTTP et des chemins corrects restent nécessaires au chargement.',
      documentTopics: [
        'mdn-js-guide-476df703c739418c3fc0',
        'mdn-js-guide-4885737984af0abcff37',
        'mdn-js-guide-720c540fbf7905f10992',
        'mdn-js-guide-ebd5cc256627caf4eac3',
      ],
    ),
    FoundationTopic(
      id: 'dom-fetch-status',
      title: 'Afficher le résultat de fetch après un clic',
      language: 'HTML',
      explanation:
          'Objectif : relier les promesses connues à une vraie page et distinguer chargement, succès et échecs. Le DOM est la représentation de la page que JavaScript peut lire et modifier. querySelector retrouve un élément par son id, noté # ; textContent remplace son texte. addEventListener associe une fonction à l’événement click. fetch demande une ressource HTTP et fournit une promesse de réponse. Une réponse HTTP 404 peut satisfaire cette promesse : il faut contrôler response.ok avant de lire le contenu. response.json() est une seconde opération asynchrone qui décode le texte JSON en valeur JavaScript. La forme de cette valeur demande encore un contrôle. Le bouton disabled empêche ici deux chargements simultanés.',
      example: r'''<!-- index.html -->
<!doctype html>
<html lang="fr">
<meta charset="utf-8">
<title>Carnet distant</title>
<button id="charger">Charger</button>
<p id="etat" role="status">Pret</p>
<script type="module">
const bouton = document.querySelector("#charger");
const etat = document.querySelector("#etat");

async function charger() {
  bouton.disabled = true;
  etat.textContent = "Chargement";
  try {
    const response = await fetch("./carnet.json");
    if (!response.ok) {
      throw new Error("HTTP " + response.status);
    }
    const carnet = await response.json();
    if (carnet === null || typeof carnet !== "object" ||
        Array.isArray(carnet) || typeof carnet.titre !== "string") {
      throw new Error("Champ titre attendu");
    }
    etat.textContent = "Titre : " + carnet.titre;
  } catch (erreur) {
    etat.textContent = "Erreur : " + erreur.message;
  } finally {
    bouton.disabled = false;
  }
}
bouton.addEventListener("click", charger);
</script>
</html>''',
      walkthrough:
          'Enregistre ce document dans index.html et crée à côté un fichier carnet.json contenant uniquement {"titre":"Mon expedition"}. Place ces deux fichiers dans le dossier HTTP déjà préparé et visite localhost:8000 après avoir lancé le serveur de l’étape modules. Au clic, Chargement précède le résultat ; avec un serveur local rapide cet état peut être très bref. Le premier await reçoit la réponse, le second son contenu décodé. null et les tableaux sont exclus avant la lecture du champ. Array.isArray reconnaît un tableau ; || signifie « ou » et arrête les vérifications dès qu’un refus est établi. throw transmet le diagnostic au catch et finally réactive le bouton. textContent affiche du texte sans l’interpréter comme du HTML. La page doit rester servie par HTTP, pas ouverte par double-clic.',
      task:
          'Dans un navigateur réel, vérifie successivement le document valide, un nom absent pour obtenir HTTP 404, un fichier contenant { pour provoquer une erreur JSON, puis {"titre":12} pour refuser le champ. Recharge après chaque modification et note le message réellement observé ; le libellé de l’erreur de syntaxe dépend du navigateur. Rétablis le fichier valide. Aucun de ces essais réseau n’a été lancé par ce lot.',
      question: 'Pourquoi vérifier response.ok même après await fetch ?',
      answers: [
        'Parce que JSON interdit le texte',
        'Parce que fetch ne rejette pas automatiquement les statuts HTTP d’erreur',
        'Parce que response.ok installe le serveur',
      ],
      correct: 1,
      feedback:
          'Un échange HTTP peut aboutir à une réponse 404. response.ok vérifie un statut de succès ; json() puis le contrôle du champ vérifient d’autres contrats.',
      solution:
          r'''// Garder le programme complet et modifier un cas a la fois :
// succes : carnet.json contient {"titre":"Mon expedition"}.
// HTTP : fetch("./absent-atelier.json") si ce fichier est bien absent.
// syntaxe JSON : remettre carnet.json comme URL, puis y enregistrer {.
// schema : enregistrer {"titre":12} ; attendre Champ titre attendu.
// Apres chaque cas : controler le message et la reactivation du bouton.
// Restauration : {"titre":"Mon expedition"}, URL ./carnet.json.''',
      documentTopics: [
        'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch#checking_response_status',
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch#reading_the_response_body',
        'https://developer.mozilla.org/en-US/docs/Web/API/EventTarget/addEventListener',
      ],
    ),
    FoundationTopic(
      id: 'fetch-cancellation',
      title: 'Annuler une requête et écarter une ancienne réponse',
      language: 'HTML',
      explanation:
          'Objectif : donner un cycle de vie au chargement précédent. AbortController crée un contrôleur d’annulation ; son signal est transmis à fetch et abort() demande l’arrêt de cette opération. Ce mécanisme ne rembobine pas une action déjà réalisée par un serveur. Notre requête ne fait qu’une lecture. Une annulation peut aussi interrompre la lecture du corps. Une variable conserve le contrôleur courant. Chaque appel garde son propre contrôleur local : comparer les deux empêche un ancien appel d’écraser le texte ou l’état d’un chargement plus récent. Cette comparaison porte sur l’identité des objets, pas sur leur contenu.',
      example: r'''<!doctype html>
<html lang="fr">
<meta charset="utf-8">
<title>Chargement annulable</title>
<button id="charger">Charger ou recommencer</button>
<button id="annuler" disabled>Annuler</button>
<p id="etat" role="status">Pret</p>
<script type="module">
const etat = document.querySelector("#etat");
const annuler = document.querySelector("#annuler");
let courant = null;

async function charger() {
  if (courant !== null) courant.abort();
  const controleur = new AbortController();
  courant = controleur;
  annuler.disabled = false;
  etat.textContent = "Chargement";
  try {
    const reponse = await fetch("./carnet.json", {
      signal: controleur.signal
    });
    if (!reponse.ok) throw new Error("HTTP " + reponse.status);
    const carnet = await reponse.json();
    if (carnet === null || typeof carnet !== "object" ||
        Array.isArray(carnet) || typeof carnet.titre !== "string") {
      throw new Error("Champ titre attendu");
    }
    if (courant === controleur) etat.textContent = carnet.titre;
  } catch (erreur) {
    if (courant === controleur) {
      etat.textContent = controleur.signal.aborted
        ? "Annule" : "Erreur : " + erreur.message;
    }
  } finally {
    if (courant === controleur) {
      courant = null;
      annuler.disabled = true;
    }
  }
}
document.querySelector("#charger").addEventListener("click", charger);
annuler.addEventListener("click", function () {
  if (courant !== null) courant.abort();
});
</script>
</html>''',
      walkthrough:
          'Réutilise le fichier carnet.json valide et le serveur de la leçon précédente. L’objet passé en second argument de fetch contient l’option signal. Le gestionnaire Annuler demande l’arrêt ; le catch de l’appel courant doit alors afficher Annule. L’expression condition ? valeur1 : valeur2 choisit le texte selon le booléen. Un nouvel appel annule le précédent avant de devenir courant. Même si une ancienne promesse se termine plus tard, ses comparaisons d’identité l’empêchent de modifier la nouvelle interface. Annuler après la fin ne fait rien : le bouton est déjà désactivé.',
      task:
          'Dans les outils Réseau du navigateur, ralentis les transferts et désactive le cache pour rendre la requête observable. Essaie succès sans annulation, annulation pendant le transfert et deux chargements rapprochés. Vérifie qu’Annule ne remplace pas un succès plus récent, puis enlève le ralentissement. Si la réponse finit avant ton clic, note ce fait et recommence avec une ressource locale plus grande ; ne déclare pas avoir observé une annulation dans ce cas.',
      question: 'Quel rôle a courant === controleur dans les gestionnaires ?',
      answers: [
        'Réserver les modifications à l’appel encore courant',
        'Garantir que le serveur a annulé toutes ses actions',
        'Convertir une réponse en JSON',
      ],
      correct: 0,
      feedback:
          'abort demande l’arrêt d’une opération ; l’identité du contrôleur protège séparément l’interface contre les terminaisons d’appels précédents.',
      solution:
          r'''// Correction de la variante : garder les trois gardes d'identite.
// 1. Dans try, publier le titre seulement si courant === controleur.
// 2. Dans catch, afficher l'annulation seulement pour ce meme appel.
// 3. Dans finally, desactiver Annuler seulement pour ce meme appel.
// Retirer seulement la garde de finally serait un defaut : une ancienne
// requete pourrait desactiver Annuler pendant la nouvelle requete.
// Ralentir le reseau est une condition d'observation, pas une preuve deja acquise.''',
      documentTopics: [
        'https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch#canceling_a_request',
      ],
    ),
  ],
  'typescript': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à TypeScript',
      language: 'TypeScript',
      explanation:
          'TypeScript est un langage fondé sur JavaScript qui ajoute des descriptions de données appelées types. Un programme est un texte d’instructions qui décrit les actions à réaliser. Un type indique par exemple qu’une information doit être un nombre ou un texte. Un outil vérifie ces descriptions avant le lancement pour signaler certaines incohérences, puis produit du JavaScript exécutable. TypeScript sert notamment à construire et entretenir des applications web. Nous reprendrons ici les bases utiles de JavaScript : afficher, calculer, nommer des valeurs, choisir un chemin, répéter des actions et appeler des fonctions. Tu n’as donc pas besoin d’avoir suivi un autre cours. Les types aideront ensuite à rendre les attentes de ces programmes plus explicites.',
      example: r'''console.log("Bonjour TypeScript");''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis sa sortie puis réalise le petit défi. L’étape suivante prépare les outils pour vérifier les types, compiler et exécuter ; ce sont des actions distinctes. Observe les diagnostics avant de lancer un résultat accepté, puis utilise le quiz pour expliquer ton essai. '
          'Cette instruction est valable en JavaScript comme en TypeScript. console.log demande un affichage ; le point choisit l’action log de console. Le texte à afficher se trouve entre guillemets, à l’intérieur des parenthèses. Le point-virgule termine l’instruction. Aucun type n’est écrit pour l’instant : TypeScript sait déjà reconnaître cette chaîne de caractères. L’étape suivante permettra de vérifier le fichier et de lancer le JavaScript qui en est produit.',
      task:
          'Imagine un message d’accueil pour une application de bibliothèque et remplace le texte de l’exemple.',
      question:
          'Quel code produit normalement le compilateur TypeScript pour l’exécution ?',
      answers: ['Du SQL', 'Du JavaScript', 'Une image'],
      correct: 1,
      feedback:
          'TypeScript produit du JavaScript. Ses annotations de types servent à la vérification et disparaissent de ce code produit.',
      documentTopics: [
        'typescript-handbook-d2a71742b1a5c4db341d',
        'typescript-handbook-fd60585d73022a3d139f',
        'typescript-2021/transpilation',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer les outils et vérifier un fichier',
      explanation:
          'Installe la version LTS de Node.js depuis nodejs.org ; elle fournit node pour exécuter JavaScript et npm pour installer des outils. Un terminal est une fenêtre de commandes. Ouvre-le dans un nouveau dossier atelier-ts et exécute les commandes de préparation ci-dessous. npm init -y crée un fichier décrivant le projet ; l’option -y accepte les valeurs proposées. TypeScript est installé dans ce projet, puis npx lance son compilateur tsc. Crée bonjour.ts dans l’éditeur avec le message précédent et enregistre-le avant les deux dernières commandes. La vérification stricte signale davantage d’incohérences dès le départ.',
      example: r'''node --version
npm --version
npm init -y
npm install --save-dev typescript
npx tsc --strict --noEmitOnError bonjour.ts
node bonjour.js''',
      walkthrough:
          'Les deux premières commandes doivent afficher des numéros de version. L’installation ajoute le compilateur aux outils du projet. tsc lit bonjour.ts ; --strict active les contrôles stricts et --noEmitOnError empêche de produire le JavaScript en présence d’une erreur. Lance node bonjour.js seulement si cette compilation réussit. Une erreur peut laisser un ancien bonjour.js sur le disque : l’exécuter montrerait une ancienne version du programme. Pour chaque prochain exemple, remplace tout le contenu de bonjour.ts, enregistre, compile puis lance le résultat accepté. Dans l’application, une exécution TypeScript ne remplace pas cette vérification complète des types par tsc.',
      task:
          'Change le message de bonjour.ts, recompile et vérifie que node bonjour.js affiche la nouvelle version.',
      question: 'Quelle commande vérifie le TypeScript dans cette procédure ?',
      answers: [
        'node --version',
        'npm --version',
        'npx tsc --strict --noEmitOnError bonjour.ts',
      ],
      correct: 2,
      feedback:
          'tsc est le compilateur et vérificateur TypeScript. node exécute ensuite le JavaScript obtenu ; afficher une version ne vérifie pas le programme.',
      documentTopics: [
        'typescript-handbook-49ee68dc975c891e7429',
        'typescript-handbook-6c6dc7e00adab58a1a00',
        'typescript-2021/installation',
      ],
    ),
    FoundationTopic(
      id: 'javascript-values',
      title: 'Reprendre les valeurs de JavaScript',
      language: 'TypeScript',
      explanation:
          'Avant de décrire les types, apprenons les valeurs qu’ils décrivent. Un nombre comme 3 ou 2.5 s’écrit sans guillemets ; une chaîne comme "livre" est du texte entre guillemets. Un booléen représente une décision : true ou false. Les expressions combinent des valeurs pour produire un résultat. + additionne deux nombres, mais assemble deux chaînes. / effectue une division numérique ; * effectue une multiplication. Les parenthèses imposent un regroupement de calculs. Toutes ces opérations sont déjà celles de JavaScript : le contrôle de TypeScript ne change pas le sens d’une addition ou la nature d’un texte.',
      example: r'''console.log(3 + 4);
console.log("3" + "4");
console.log((3 + 4) * 2);
console.log(true);''',
      walkthrough:
          'Colle ces lignes dans bonjour.ts, puis compile et lance le fichier comme précédemment. Les sorties sont 7, 34, 14 et true. La deuxième sortie est un texte formé par concaténation. Dans la troisième expression, les parenthèses intérieures imposent l’addition avant la multiplication. console.log affiche chaque résultat dans l’ordre. TypeScript reconnaît déjà les types de ces valeurs sans que nous écrivions d’annotation après leur nom.',
      task:
          'Prépare une facture de deux livres à 6 euros et une étiquette textuelle en deux morceaux.',
      question: 'Quelle expression calcule le nombre 12 ?',
      answers: ['6 * 2', '"6" + "2"', '"12"'],
      correct: 0,
      feedback:
          '6 * 2 est une multiplication numérique. Les deux autres expressions produisent du texte, même quand ce texte contient des chiffres.',
      documentTopics: [
        'typescript-handbook-4181e2e5cde14e3295c8',
        'mdn-js-guide-169029c7a773e96f5040',
        'mdn-js-guide-28adb90e82191577c6dd',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Nommer et faire évoluer une valeur',
      language: 'TypeScript',
      explanation:
          'Une variable associe un nom à une valeur. const déclare une liaison qui ne sera pas réaffectée ; let autorise un changement de valeur. = signifie « reçoit » : le calcul de droite est réalisé avant que son résultat soit associé au nom de gauche. TypeScript déduit généralement le type à partir de la première valeur ; cela s’appelle l’inférence. Si let stock = 3 commence avec un nombre, une affectation de texte sera signalée comme incohérente. Cette vérification complète les règles JavaScript sans les remplacer. Un nom clair, comme stock ou prix, explique aussi l’usage de l’information.',
      example: r'''const titre = "Atlas";
let stock = 3;
const avant = stock;
stock = stock + 2;
console.log(titre, avant, stock);''',
      walkthrough:
          'titre reçoit une chaîne et stock reçoit un nombre. avant mémorise 3 avant la modification. La quatrième ligne ajoute 2 à l’ancienne valeur de stock et lui donne 5. La sortie présente Atlas, 3 et 5. const ne signifie pas que le résultat était connu à l’avance : avant est calculé au moment de cette ligne. La différence avec let concerne ici la possibilité de réaffecter le nom après sa création.',
      task:
          'Fais partir un exemplaire de l’Atlas en retirant 1 au stock, puis affiche le nouveau nombre disponible.',
      question: 'Quel type TypeScript déduit-il pour let stock = 3 ?',
      answers: ['string', 'number', 'boolean'],
      correct: 1,
      feedback:
          '3 est une valeur numérique. stock est donc de type number et le vérificateur signalera une réaffectation à une chaîne.',
      documentTopics: [
        'typescript-handbook-fb0185468cb194bc2814',
        'mdn-js-guide-45e49cf02cacc0e7a12d',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Écrire une décision JavaScript',
      language: 'TypeScript',
      explanation:
          'Un programme peut choisir des instructions selon une comparaison. stock > 0 produit un booléen indiquant si des livres sont disponibles. if exécute son bloc lorsque la condition est vraie ; else propose le chemin contraire. Les parenthèses entourent le test et les accolades regroupent les instructions. === vérifie une égalité stricte ; = donne une valeur à un nom. Le résultat d’un test est disponible au moment où le programme atteint cette ligne. TypeScript conserve cette logique JavaScript et utilise parfois les conditions pour mieux connaître le type d’une valeur dans le chemin choisi.',
      example: r'''const stock = 0;
if (stock > 0) {
  console.log("Disponible");
} else {
  console.log("A commander");
}''',
      walkthrough:
          'stock vaut 0, donc stock > 0 est faux. Le programme saute le premier bloc puis affiche A commander dans le second. L’accolade qui suit else ouvre ce second groupe d’instructions. Les espaces rendent les deux chemins visibles, mais les accolades délimitent effectivement les blocs. Si stock devient 1, le premier chemin sera pris. Tester 0 et 1 permet de vérifier que le seuil correspond à la règle de disponibilité.',
      task:
          'Ajoute le cas d’un stock de 2, puis modifie le test pour annoncer un stock bas lorsqu’il reste moins de 3 livres.',
      question: 'Quel bloc s’exécute lorsque stock > 0 est faux ?',
      answers: ['Les deux blocs', 'Aucun bloc même avec else', 'Le bloc else'],
      correct: 2,
      feedback:
          'else est le chemin choisi quand le test de if est faux. Dans cet exemple une seule des deux annonces est exécutée.',
      documentTopics: [
        'mdn-js-guide-baffc09e23652b5497e9',
        'mdn-js-guide-a13eccfd624ab02d6027',
      ],
    ),
    FoundationTopic(
      id: 'annotations',
      title: 'Décrire les données avec des types',
      language: 'TypeScript',
      explanation:
          'Une annotation de type décrit explicitement les valeurs autorisées pour un nom. Elle s’écrit après le nom avec deux-points : number pour un nombre, string pour une chaîne et boolean pour vrai ou faux. L’annotation aide le compilateur à repérer certaines erreurs avant le lancement. Elle ne transforme pas une valeur : "3" reste du texte même si une variable attend number. Les types disparaissent du JavaScript produit. Les données provenant d’un fichier, d’un formulaire ou du réseau devront donc être vérifiées à l’exécution ; le type écrit dans le programme ne valide pas automatiquement leur contenu.',
      example: r'''let stock: number = 3;
const titre: string = "Atlas";
const disponible: boolean = stock > 0;
console.log(titre, disponible);''',
      walkthrough:
          'Après stock, : number décrit un nombre autorisé. Le = suivant initialise cette variable à 3 ; ce sont deux informations différentes. titre attend une chaîne et disponible un booléen. La comparaison stock > 0 fournit justement true. Si tu remplaces 3 par "3", tsc signale une incompatibilité au lieu de convertir le texte. Observe aussi bonjour.js après compilation : les descriptions : number, : string et : boolean ont disparu.',
      task:
          'Provoque une seule erreur en remplaçant le stock numérique par du texte, lis le diagnostic puis corrige-la.',
      question: 'Que fait l’annotation : number ?',
      answers: [
        'Elle décrit les valeurs numériques attendues',
        'Elle convertit tout texte en nombre',
        'Elle affiche la variable',
      ],
      correct: 0,
      feedback:
          'L’annotation sert à la vérification statique. Elle n’effectue ni conversion à l’exécution ni affichage.',
      documentTopics: [
        'typescript-handbook-f3a75fd76a75a0895fc7',
        'typescript-handbook-6c6dc7e00adab58a1a00',
        'typescript-handbook-4181e2e5cde14e3295c8',
      ],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Rassembler plusieurs prix dans un tableau typé',
      language: 'TypeScript',
      explanation:
          'Un tableau regroupe plusieurs valeurs dans un ordre. Les crochets du tableau entourent ses éléments, séparés par des virgules ; les crochets après un nom permettent de lire une position. Le premier indice est 0. L’annotation number[] décrit un tableau de nombres. La propriété length donne sa longueur et push ajoute un élément compatible. const interdit de réaffecter le nom à un autre tableau, sans rendre ce contenu immuable. TypeScript vérifie ici le type d’un élément ajouté, mais cette annotation ne garantit pas qu’une position demandée existe : la longueur et les limites demandent aussi de l’attention.',
      example: r'''const prix: number[] = [6, 4];
prix.push(2);
console.log(prix.length);
console.log(prix[0]);''',
      walkthrough:
          'Le tableau commence avec deux nombres puis push ajoute 2. Sa longueur vaut 3 et prix[0] lit 6. Les positions présentes sont 0, 1 et 2. prix.push("2") serait signalé par tsc, car "2" est du texte. Avec les options de notre atelier, une lecture à l’indice 3 ne serait pourtant pas systématiquement rejetée à la compilation et donnerait undefined à l’exécution. [] représente un tableau vide, sans premier élément. Nous apprendrons à parcourir les valeurs présentes pour ne pas inventer d’indice.',
      task:
          'Ajoute un prix de 8, prédis la longueur puis provoque et corrige une erreur avec push("8") avant toute exécution.',
      question: 'Que décrit number[] ?',
      answers: [
        'Un tableau dont les éléments sont numériques',
        'Un tableau contenant toujours un seul nombre',
        'La conversion de tous les textes en nombres',
      ],
      correct: 0,
      feedback:
          'number[] décrit le type des éléments. Il ne fixe ni une longueur ni une conversion automatique des valeurs.',
      documentTopics: ['typescript-handbook-bba0297a21c171d2af03'],
    ),
    FoundationTopic(
      id: 'loops',
      title: 'Faire la somme des prix avec for...of',
      language: 'TypeScript',
      explanation:
          'Une boucle for...of visite les valeurs d’un tableau dans leur ordre. Pour chaque élément, elle prépare un nom local et exécute le bloc entre accolades. Tu n’as pas besoin de calculer un indice. Un total commence avant la boucle, puis augmente avec chaque prix : c’est un accumulateur. let autorise la réaffectation de ce total, tandis que const peut nommer la valeur courante d’un tour. TypeScript déduit le type de cette valeur à partir du tableau. Cette boucle appartient à JavaScript ; les annotations TypeScript aident à vérifier les données manipulées sans changer l’ordre des opérations.',
      example: r'''const prix: number[] = [6, 4, 2];
let total = 0;
for (const montant of prix) {
  total = total + montant;
}
console.log(total);''',
      walkthrough:
          'montant est successivement 6, 4 puis 2, donc son type déduit est number. total passe de 0 à 6, puis à 10 et enfin à 12. Le seul affichage est après les accolades de la boucle : il montre 12 une fois. Le total ne doit pas être remis à zéro dans le bloc répété. Avec const prix: number[] = [], aucun tour n’aurait lieu et l’affichage final montrerait 0. Tu peux déjà réaliser cette somme sans créer ta propre fonction.',
      task:
          'Ajoute un montant de 8 puis teste un tableau vide. Prédis chaque somme avant de compiler et de lancer le fichier.',
      question: 'Quelle valeur la boucle place-t-elle dans montant ?',
      answers: [
        'Le tableau entier à chaque tour',
        'Toujours l’indice du dernier élément',
        'La valeur du prix courant',
      ],
      correct: 2,
      feedback:
          'for...of fournit les valeurs présentes : 6, 4 puis 2. Il ne fournit pas leurs indices, et ne passe jamais dans le bloc pour un tableau vide.',
      documentTopics: [
        'typescript-handbook-bba0297a21c171d2af03',
        'mdn-js-guide-1f41a5f49f72d1165a27',
        'mdn-js-guide-6a7d4fdfce0265fd4e7d',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Décrire les entrées et la sortie d’une fonction',
      language: 'TypeScript',
      explanation:
          'Une fonction regroupe une recette réutilisable sous un nom. function ouvre sa définition ; les paramètres entre parenthèses nomment ses entrées. Un appel leur transmet des arguments, c’est-à-dire des valeurs concrètes. return remet le résultat au code qui a appelé la fonction. TypeScript permet d’annoter chaque paramètre et le type du résultat après la parenthèse fermante. Le bloc entre accolades contient les instructions de la recette. Il ne s’exécute qu’au moment d’un appel. En séparant la multiplication de console.log, tu pourras employer le total dans un autre calcul ou dans un futur affichage.',
      example: r'''function total(prix: number, quantite: number): number {
  return prix * quantite;
}
const commande = total(6, 2);
console.log(commande);''',
      walkthrough:
          'prix et quantite sont deux paramètres de type number. Le : number après les parenthèses décrit le résultat attendu. total(6, 2) associe 6 à prix et 2 à quantite. La multiplication produit 12 et return transmet 12 ; commande conserve cette valeur. Le dernier appel l’affiche. total(6, "2") serait refusé par le vérificateur, car le deuxième argument est une chaîne. Aucun type ne remplace cependant la règle métier sur les quantités autorisées.',
      task:
          'Crée une deuxième commande de quatre livres à 3 euros puis additionne les deux résultats.',
      question:
          'Quelle information décrit : number après les parenthèses de total ?',
      answers: [
        'Le nom du fichier',
        'Le type du résultat renvoyé',
        'Le nombre d’appels autorisés',
      ],
      correct: 1,
      feedback:
          'Cette annotation décrit le retour de la fonction. Les annotations à l’intérieur des parenthèses décrivent ses paramètres.',
      documentTopics: [
        'typescript-handbook-67efa52decfa03b58f65',
        'typescript-handbook-6945c5d3af18cfa715f3',
        'typescript-handbook-7a356d83a0ed41ca0610',
      ],
    ),
    FoundationTopic(
      id: 'javascript-objects',
      title: 'Construire un objet avant de décrire son interface',
      language: 'TypeScript',
      explanation:
          'Un objet regroupe des informations sous des noms appelés propriétés. Il ne classe pas seulement ses éléments par position comme un tableau : un livre peut avoir un titre et un nombre de pages. Les accolades construisent sa valeur et chaque paire nom: valeur lui donne une propriété. Le point lit ou modifie une propriété existante. Ici les deux-points fournissent des valeurs dans un objet JavaScript ; ce ne sont pas des annotations de types. TypeScript déduit néanmoins la forme de cet objet à partir de ses valeurs initiales. Nous pourrons ensuite donner un nom à cette forme avec une interface.',
      example: r'''const livre = { titre: "Atlas", pages: 48 };
livre.pages = livre.pages + 2;
console.log(livre.titre, livre.pages);''',
      walkthrough:
          'livre possède une propriété titre contenant du texte et une propriété pages contenant un nombre. livre.pages lit 48, ajoute 2 puis remplace cette propriété par 50. Le dernier affichage montre Atlas et 50. const conserve la liaison vers le même objet, tout en autorisant cette modification. tsc déduit pages: number et signalerait livre.pages = "cinquante". L’objet concret existe à l’exécution ; la prochaine interface décrira une forme attendue sans fabriquer de livre.',
      task:
          'Ajoute une propriété auteur textuelle et affiche-la. Essaie ensuite de donner du texte à pages, lis le diagnostic puis corrige-le.',
      question: 'Que fait pages: 48 à l’intérieur de cet objet ?',
      answers: [
        'Il crée une annotation de retour de fonction',
        'Il associe la propriété pages à la valeur 48',
        'Il crée un tableau de 48 pages',
      ],
      correct: 1,
      feedback:
          'Dans un objet, les deux-points associent un nom de propriété à une valeur. Une interface utilisera ce même symbole pour décrire un type.',
      documentTopics: ['mdn-js-guide-1938ea39e351b5d23635'],
    ),
    FoundationTopic(
      id: 'objects',
      title: 'Regrouper des propriétés dans un objet',
      language: 'TypeScript',
      explanation:
          'Un objet regroupe plusieurs informations sous des noms appelés propriétés. Les accolades construisent l’objet ; chaque paire propriété: valeur lui donne une information. Un point permet de lire cette propriété. Une interface donne un nom à la forme attendue de tels objets : elle décrit les propriétés et leurs types. Le signe ? après un nom rend cette propriété facultative. Une interface est utilisée par le vérificateur ; elle ne fabrique pas l’objet et ne vérifie pas les données arrivées de l’extérieur. Le programme doit toujours construire une valeur qui correspond à la description annoncée.',
      example: r'''interface Livre {
  titre: string;
  pages?: number;
}
const livre: Livre = { titre: "Atlas" };
console.log(livre.titre);''',
      walkthrough:
          'interface Livre déclare une description de forme. titre doit être présent et contenir du texte ; pages peut être absent à cause du ?. Dans la valeur { titre: "Atlas" }, le deux-points associe une propriété à sa valeur ; dans l’interface, il associait un nom à un type. livre est annoté Livre, donc tsc vérifie cette correspondance. livre.titre lit Atlas. La propriété facultative ne reçoit pas automatiquement un nombre lorsque tu l’omets.',
      task:
          'Ajoute pages: 48 à l’objet, puis essaie pages: "48" pour observer et corriger le diagnostic.',
      question: 'Pourquoi l’objet sans pages est-il accepté ?',
      answers: [
        'Toutes les interfaces acceptent tout',
        'titre est automatiquement un nombre',
        'pages porte le marqueur facultatif ?',
      ],
      correct: 2,
      feedback:
          'pages? autorise l’absence de cette propriété. titre reste obligatoire et doit toujours contenir une chaîne.',
      documentTopics: [
        'typescript-handbook-a5c649e8717417cd22d4',
        'typescript-handbook-79058f0a869947c1bf66',
        'typescript-handbook-c37512388dfb2f7126e2',
      ],
    ),
    FoundationTopic(
      id: 'unions',
      title: 'Reconnaître un cas avant de l’utiliser',
      language: 'TypeScript',
      explanation:
          'Une union de types autorise plusieurs possibilités pour une valeur. string | number signifie qu’une donnée peut être une chaîne ou un nombre. Avant d’employer une opération réservée à l’une des possibilités, le programme doit reconnaître le cas présent. typeof est un opérateur JavaScript qui donne un nom de type sous forme de texte. Dans une condition, typeof valeur === "string" permet à TypeScript de savoir que la branche traite une chaîne ; cette précision s’appelle une réduction de type. La propriété length peut alors compter les unités de texte de la chaîne. Les tableaux ou les objets demanderont d’autres vérifications adaptées.',
      example: r'''function tailleOuNombre(valeur: string | number): number {
  if (typeof valeur === "string") {
    return valeur.length;
  }
  return valeur;
}
console.log(tailleOuNombre("chat"));''',
      walkthrough:
          'La barre | sépare les deux types autorisés du paramètre. L’appel transmet la chaîne chat. typeof valeur produit "string", donc la comparaison stricte est vraie. Le premier return fournit valeur.length, soit 4 dans cet exemple simple. Ce return termine l’appel : le dernier return n’est pas exécuté. Si l’argument était 12, le test serait faux et le chemin final renverrait ce nombre. Les deux chemins respectent le résultat number annoncé.',
      task:
          'Appelle la fonction avec "dragon" puis avec 12 et annonce les résultats avant la compilation.',
      question: 'Que renvoie tailleOuNombre("chat") ?',
      answers: ['4', '"chat"', '0'],
      correct: 0,
      feedback:
          'Le test reconnaît une chaîne, donc la fonction renvoie sa propriété length, qui vaut ici 4.',
      documentTopics: [
        'typescript-handbook-b1c375e74519032c9d7e',
        'typescript-handbook-4eb070c070a2b8445061',
      ],
    ),
    FoundationTopic(
      id: 'unknown-validation',
      title: 'Examiner une valeur inconnue avant le calcul',
      language: 'TypeScript',
      explanation:
          'unknown décrit une valeur dont le programme ne connaît pas encore la forme. Il peut la recevoir, mais ne peut pas lui appliquer arbitrairement une opération numérique. Un test typeof réduit les possibilités dans le chemin reconnu. Notre fonction accepte seulement les nombres positifs ou nuls ; les autres entrées donnent undefined, une absence de résultat. Le type number | undefined décrit ces deux issues, sans confondre zéro avec l’échec. Ces conditions sont du vrai JavaScript exécuté après compilation : une annotation seule ne vérifie pas une entrée provenant d’un formulaire ou d’un fichier.',
      example: r'''function prix(valeur: unknown): number | undefined {
  if (typeof valeur === "number") {
    if (valeur >= 0) {
      return valeur * 4;
    }
  }
  return undefined;
}
console.log(prix(3));
console.log(prix(0));
console.log(prix("3"));
console.log(prix(-1));''',
      walkthrough:
          'Remplace bonjour.ts, compile avec --strict --noEmitOnError puis lance seulement la compilation réussie. Les sorties sont 12, 0, undefined et undefined. "3" n’est pas converti ; le nombre -1 est reconnu mais refusé par la règle. TypeScript autorise la multiplication seulement dans la branche qui connaît number. Le contrat reste limité : les nombres spéciaux comme Infinity demanderaient un contrôle supplémentaire avant une facturation réelle.',
      task:
          'Teste null, true et 2.5 : attends deux absences puis 10, car le contrat accepte encore les fractions positives. Provoque un diagnostic en déplaçant la multiplication avant typeof, puis restaure le contrôle avant de lancer.',
      question: 'Que prouve une annotation unknown sur une entrée ?',
      answers: [
        'Que son contenu a déjà été validé',
        'Que la valeur est forcément du texte',
        'Qu’il faut reconnaître sa forme avant les opérations spécifiques',
      ],
      correct: 2,
      feedback:
          'unknown empêche de présumer une forme. Les tests exécutés reconnaissent ensuite le type et les règles autorisées.',
      documentTopics: ['typescript-handbook-291b65736284bdb9cdb7'],
    ),
    FoundationTopic(
      id: 'discriminated-results',
      title: 'Associer chaque état aux données qui lui appartiennent',
      language: 'TypeScript',
      explanation:
          'Un alias type donne un nom à une description de données. Une union peut réunir deux formes d’objets qui portent une propriété commune avec des valeurs précises. Ici etat vaut soit "pret", soit "absent" : ce sont des types littéraux, limités à ces textes. La forme "pret" possède obligatoirement prix ; l’autre possède raison. Tester etat permet donc de connaître aussi les propriétés présentes. Cette union discriminée évite de rendre toutes les propriétés facultatives et d’oublier le lien entre état et données. Elle organise nos propres valeurs ; des données extérieures exigent toujours une validation.',
      example: r'''type Resultat =
  | { etat: "pret"; prix: number }
  | { etat: "absent"; raison: string };
function presenter(resultat: Resultat): string {
  if (resultat.etat === "pret") {
    return "Prix " + resultat.prix;
  }
  return resultat.raison;
}
console.log(presenter({ etat: "pret", prix: 0 }));
console.log(presenter({ etat: "absent", raison: "Stock vide" }));''',
      walkthrough:
          'Après compilation stricte réussie, les sorties sont Prix 0 et Stock vide. Le premier état exige un prix, même quand il vaut zéro. Le deuxième chemin connaît raison, sans inventer un prix. L’écriture presenter({ etat: "pret" }) serait refusée parce que le champ obligatoire manque. Lire resultat.prix avant le test serait également refusé : toutes les variantes ne le possèdent pas.',
      task:
          'Provoque séparément ces deux refus de compilation puis restaure le modèle. Ajoute un résultat prêt avec prix: 12 et prédis son texte sans supprimer le chemin absent.',
      question:
          'Pourquoi prix est-il accessible dans la branche etat === "pret" ?',
      answers: [
        'Le test sélectionne la variante qui exige prix',
        'Toutes les propriétés manquantes deviennent zéro',
        'Un alias fabrique automatiquement un objet',
      ],
      correct: 0,
      feedback:
          'Le discriminant relie cette valeur d’état à une forme précise. Le type ne crée ni propriété ni objet pendant l’exécution.',
      documentTopics: ['typescript-handbook-464342e76a2c413dd538'],
    ),
    FoundationTopic(
      id: 'generic-first',
      title: 'Relier le type d’une collection à celui du résultat',
      language: 'TypeScript',
      explanation:
          'Un paramètre de type est un nom temporaire pour le type utilisé par un appel. function premier<T> introduit T ; T[] décrit un tableau de ces éléments et T | undefined décrit son premier élément, ou l’absence si le tableau est vide. Cette fonction générique conserve le lien entre entrée et résultat pour des nombres comme pour du texte. Elle n’utilise pas any, qui ferait perdre ce contrôle. undefined reste nécessaire : le type d’un élément ne garantit pas qu’un premier élément existe. Les chevrons décrivent un type ; les parenthèses transmettent les valeurs à la fonction.',
      example: r'''function premier<T>(valeurs: T[]): T | undefined {
  return valeurs[0];
}
const titre = premier(["Atlas", "Contes"]);
const montant = premier([4, 6]);
const absent = premier<number>([]);
console.log(titre, montant, absent);''',
      walkthrough:
          'Compile aussi avec --noUncheckedIndexedAccess pour expliciter les lectures possiblement absentes. La sortie est Atlas 4 undefined. Les deux premiers appels déduisent T à partir du tableau ; le dernier choisit number explicitement pour le cas vide. Une affectation const prix: number = montant serait refusée en mode strict, puisque le résultat peut manquer. Il faut un test montant !== undefined avant une opération qui exige sa présence.',
      task:
          'Ajoute ce test puis affiche montant * 3 dans son bloc. Recommence avec premier<number>([]) : aucune multiplication ne doit avoir lieu. Essaie d’annoncer un retour T seul, lis le diagnostic avec --noUncheckedIndexedAccess puis rétablis l’union.',
      question: 'Pourquoi le résultat autorise-t-il undefined ?',
      answers: [
        'Une fonction générique ne peut renvoyer aucun nombre',
        'Un tableau vide ne fournit pas de premier élément',
        'Les chevrons effacent la valeur du tableau',
      ],
      correct: 1,
      feedback:
          'T conserve le type des éléments. L’union ajoute la possibilité réelle d’une collection vide sans fabriquer de valeur par défaut.',
      documentTopics: ['typescript-handbook-2f99a3883fe1168a04f3'],
    ),
    FoundationTopic(
      id: 'external-object-contract',
      title: 'Valider tous les champs d’un objet externe',
      language: 'TypeScript',
      explanation:
          'Objectif : étendre unknown à un véritable objet reçu de l’extérieur. Notre produit possède nom non vide et quantite entière positive ou nulle. Une annotation ne vérifie rien pendant l’exécution ; écrire as Produit ferait seulement une promesse au compilateur. Après le refus de null et des non-objets, l’opérateur in vérifie qu’un champ est accessible. Les contrôles typeof puis Number.isInteger et les bornes établissent son contrat. trim retire les espaces aux extrémités d’un texte. Nous construisons ensuite un nouvel objet avec les seuls champs validés. Les éventuels champs supplémentaires de l’entrée ne sont pas conservés.',
      example: r'''type Produit = { nom: string; quantite: number };

function lireProduit(entree: unknown): Produit | undefined {
  if (entree === null || typeof entree !== "object") return undefined;
  if (!('nom' in entree) || !('quantite' in entree)) return undefined;
  const nom = entree.nom;
  const quantite = entree.quantite;
  if (typeof nom !== "string" || nom.trim() === "") return undefined;
  if (typeof quantite !== "number" || !Number.isInteger(quantite) ||
      quantite < 0) return undefined;
  return { nom: nom.trim(), quantite };
}

const entrees: unknown[] = [
  { nom: " pomme ", quantite: 3 },
  { nom: "pomme" },
  { nom: "pomme", quantite: "3" }
];
for (const entree of entrees) {
  const produit = lireProduit(entree);
  console.log(produit === undefined ? "Refuse" : produit.nom);
}''',
      walkthrough:
          'Enregistre atelier.ts dans le projet contenant le compilateur TypeScript local installé à l’étape environnement. Avec TypeScript 4.9 ou ultérieur, relève npx tsc --version puis compile npx tsc --strict --noEmitOnError --noUncheckedIndexedAccess --target ES2020 --module commonjs atelier.ts et lance node atelier.js seulement après réussite. Cette version minimale sert au raffinement d’une propriété inconnue par in ; la date du manuel ne fixe pas ton compilateur. La première entrée doit produire pomme ; les deux suivantes Refuse. ! inverse le résultat booléen. Les const intermédiaires évitent de relire une propriété avant chaque contrôle. Le contrat accepte des champs supplémentaires et examine des objets JavaScript ordinaires ; il ne prétend pas isoler des objets hostiles dotés de getters.',
      task:
          'Ajoute null, {nom:" ", quantite:0}, {nom:"poire", quantite:0}, une quantité -1 et une quantité 1.5. Prédis le refus ou l’objet pour chaque entrée puis compile et exécute. Ajoute ensuite un champ actif obligatoire de type boolean : le valider avant de construire le produit. Conserve les diagnostics et sorties réellement obtenus.',
      question: 'Pourquoi éviter entree as Produit comme validation ?',
      answers: [
        'Parce que as copie les données sur disque',
        'Parce que cette assertion n’effectue aucun contrôle des champs à l’exécution',
        'Parce que les objets ne peuvent contenir aucun nombre',
      ],
      correct: 1,
      feedback:
          'Le contrat externe demande des conditions exécutées. L’annotation seule ne crée ni les champs manquants ni leurs valeurs valides.',
      solution:
          r'''type Produit = { nom: string; quantite: number; actif: boolean };
function lireProduit(entree: unknown): Produit | undefined {
  if (entree === null || typeof entree !== "object") return undefined;
  if (!('nom' in entree) || !('quantite' in entree) ||
      !('actif' in entree)) return undefined;
  const nom = entree.nom;
  const quantite = entree.quantite;
  const actif = entree.actif;
  if (typeof nom !== "string" || nom.trim() === "") return undefined;
  if (typeof quantite !== "number" || !Number.isInteger(quantite) ||
      quantite < 0 || typeof actif !== "boolean") return undefined;
  return { nom: nom.trim(), quantite, actif };
}
console.log(lireProduit({nom: "poire", quantite: 0, actif: false}));
console.log(lireProduit({nom: "poire", quantite: 0}));
console.log(lireProduit({nom: "poire", quantite: 0, actif: "oui"}));''',
      documentTopics: [
        'typescript-handbook-155ed64cf51794e4dddc',
        'typescript-handbook-291b65736284bdb9cdb7',
      ],
    ),
    FoundationTopic(
      id: 'exhaustive-never',
      title: 'Faire signaler une variante oubliée avec never',
      language: 'TypeScript',
      explanation:
          'Objectif : prolonger l’union discriminée connue quand une troisième variante apparaît. Chaque état possède le champ commun genre, dont la valeur littérale permet au switch de raffiner son type. never désigne ici une situation devenue impossible après le traitement de toutes les variantes. Associer l’état restant à une variable de type never exige cette exhaustivité. Si une variante est ajoutée sans branche correspondante, le compilateur refuse l’affectation. Ce contrôle concerne une union typée dans notre code ; une donnée externe demande toujours la validation de la leçon précédente.',
      example: r'''type Etat =
  | { genre: "pret"; total: number }
  | { genre: "absent" }
  | { genre: "refuse"; raison: string };

function message(etat: Etat): string {
  switch (etat.genre) {
    case "pret": return "Total " + etat.total;
    case "absent": return "Aucun produit";
    case "refuse": return "Refus : " + etat.raison;
    default: {
      const impossible: never = etat;
      return impossible;
    }
  }
}
console.log(message({ genre: "pret", total: 12 }));
console.log(message({ genre: "absent" }));
console.log(message({ genre: "refuse", raison: "Quantite negative" }));''',
      walkthrough:
          'Compile avec les options strictes de l’atelier précédent. Les trois appels exercent les trois branches ; prédis leurs textes. Le default n’a aucune variante légale à recevoir, d’où never. Supprime seulement case "refuse" : etat reste de cette variante dans default et n’est plus assignable à never. Le diagnostic indique donc le traitement manquant avant le lancement. Ne contourne pas le refus par as never et ne lance pas un ancien atelier.js après une compilation ratée.',
      task:
          'Provoque puis corrige l’oubli de refuse. Ajoute ensuite {genre:"chargement"} à l’union, observe le nouveau diagnostic et écris son message. Compile avec --noEmitOnError pour empêcher une nouvelle émission JavaScript en cas de refus, puis essaie les quatre variantes après correction. Ces observations restent à réaliser.',
      question: 'Que vérifie const impossible: never = etat ?',
      answers: [
        'Que toutes les variantes de l’union ont déjà été traitées',
        'Que le réseau est accessible',
        'Que chaque objet externe possède les bons champs',
      ],
      correct: 0,
      feedback:
          'Une variante encore possible empêche cette affectation. Ce contrôle statique rend visible l’oubli, sans remplacer la validation des entrées à l’exécution.',
      solution: r'''type Etat =
  | { genre: "pret"; total: number }
  | { genre: "absent" }
  | { genre: "refuse"; raison: string }
  | { genre: "chargement" };
function message(etat: Etat): string {
  switch (etat.genre) {
    case "pret": return "Total " + etat.total;
    case "absent": return "Aucun produit";
    case "refuse": return "Refus : " + etat.raison;
    case "chargement": return "Chargement";
    default: {
      const impossible: never = etat;
      return impossible;
    }
  }
}
console.log(message({genre: "chargement"}));''',
      documentTopics: [
        'typescript-handbook-c687ebefcf7b5b0e2233',
        'typescript-handbook-d3865605792580fe655d',
      ],
    ),
  ],
  'java': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Java',
      language: 'Java',
      explanation:
          'Java est un langage qui permet de décrire les actions d’un programme, par exemple calculer un stock de livres ou gérer des réservations. Un programme est du texte que des outils transforment en instructions exécutables. Le compilateur Java traduit le texte en bytecode ; une machine virtuelle, la JVM, exécute ensuite ce résultat sur l’ordinateur. Java est employé dans des applications de bureau, des services et des outils professionnels. Nous commencerons dans une console, la zone de texte où apparaît la sortie du programme. Tu apprendras les mots du langage progressivement, sans devoir connaître un autre langage.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    System.out.println("Bonjour Java");
  }
}''',
      walkthrough:
          'Mode d’emploi : lis le programme et prédis son affichage, puis réalise le défi en ne changeant que le message. L’étape suivante montre comment enregistrer, compiler et lancer le fichier. Compare la sortie à ta prédiction et utilise le quiz pour expliquer ce que tu as observé. '
          'Bonjour nomme le contenant du programme, appelé classe. Les accolades extérieures délimitent ce contenant. La ligne main désigne le point de départ ; garde cette forme pour nos premiers essais. Les accolades intérieures entourent les actions du départ. System.out.println affiche le texte entre guillemets et passe à la ligne. Les parenthèses transmettent ce texte, et le point-virgule termine l’action. Les mots de la structure seront détaillés au fil des étapes.',
      task:
          'Donne un nom à ton atelier et remplace le message pour annoncer son ouverture.',
      question: 'Quel outil exécute le bytecode produit pour Java ?',
      answers: ['La JVM', 'Le nom de la classe', 'Un fichier image'],
      correct: 0,
      feedback:
          'La machine virtuelle Java exécute le bytecode. Le compilateur prépare ce bytecode à partir du fichier source.',
      documentTopics: [
        'Java Tutorials: Hello World! for Microsoft Windows — Create a Source File; Compile; Run',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer un JDK et compiler Bonjour',
      explanation:
          'Installe un JDK 21 ou plus récent depuis une distribution comme Eclipse Temurin. JDK signifie kit de développement Java : il contient le compilateur javac et le lanceur java. Rouvre un terminal, une fenêtre de commandes, puis vérifie les deux versions. Dans un dossier atelier, enregistre le programme précédent en texte brut sous Bonjour.java : le nom doit correspondre exactement à la classe publique Bonjour. Ouvre un terminal dans ce dossier. La compilation crée Bonjour.class ; l’exécution utilise le nom de la classe sans extension. Les exemples suivants conserveront cette structure et pourront remplacer le contenu du même fichier.',
      example: r'''java -version
javac -version
javac Bonjour.java
java -cp . Bonjour''',
      walkthrough:
          'Les premières lignes confirment que le JDK est accessible. javac Bonjour.java traduit le fichier ; il peut ne rien afficher lorsque tout va bien. java démarre ensuite la classe Bonjour. -cp précise où chercher les classes et le point représente le dossier courant. Tu dois voir Bonjour Java. Pour chaque prochain exemple complet, remplace tout Bonjour.java, enregistre puis compile. Lance java seulement si cette compilation réussit : un ancien Bonjour.class peut rester après un échec et montrer un ancien message. Si java fonctionne mais pas javac, vérifie que tu as installé le JDK et que son dossier bin est accessible.',
      task:
          'Compile un message personnalisé, puis modifie-le et constate qu’une nouvelle compilation met la sortie à jour.',
      question: 'Quel nom utilise le lanceur dans java -cp . Bonjour ?',
      answers: ['Bonjour.java', 'Bonjour.class', 'Bonjour'],
      correct: 2,
      feedback:
          'Le lanceur reçoit le nom de la classe, Bonjour. Le compilateur, lui, reçoit le nom du fichier source Bonjour.java.',
      documentTopics: [
        'Java Tutorials: Hello World! for Microsoft Windows — A Checklist; Compile the Source File; Run the Program',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Lire des nombres, des chaînes et des booléens',
      language: 'Java',
      explanation:
          'Une valeur est une information utilisée par le programme. Java distingue notamment les entiers, les nombres à virgule, le texte et les booléens. Un entier comme 7 peut avoir le type int ; 2.5 est ici un double. String désigne une chaîne de caractères, écrite entre guillemets doubles. boolean contient true ou false, soit vrai ou faux. Le signe + additionne des nombres, mais assemble du texte lorsqu’une chaîne participe à l’expression. Une division entre entiers enlève la partie fractionnaire : 7 / 2 donne 3. Avec 7.0, la division peut produire une fraction.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    System.out.println(7 / 2);
    System.out.println(7.0 / 2);
    System.out.println("Points : " + (3 + 4));
    System.out.println(true);
  }
}''',
      walkthrough:
          'Les deux divisions affichent 3 puis 3.5 : la présence de 7.0 change le calcul numérique. Le point est le séparateur décimal du code. Dans la troisième sortie, les parenthèses calculent d’abord 3 + 4, puis + assemble le résultat au message pour afficher Points : 7. La dernière ligne affiche le booléen true. Chaque point-virgule termine une instruction à l’intérieur du bloc main ; les accolades gardent le même rôle que précédemment.',
      task:
          'Compare 9 / 2 et 9.0 / 2, puis affiche une étiquette donnant le prix de deux livres à 6 euros.',
      question: 'Que produit 7 / 2 avec ces deux entiers Java ?',
      answers: ['3.5', '3', '4'],
      correct: 1,
      feedback:
          'La division entière tronque la partie fractionnaire. Pour obtenir 3.5, l’un des opérandes doit être flottant, comme 7.0.',
      documentTopics: [
        'Java Tutorials: Variables',
        'Java Tutorials: Primitive Data Types — int, double, boolean, String',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer des variables avec leur type',
      language: 'Java',
      explanation:
          'Une variable est une information nommée que le programme peut retrouver. En Java, une déclaration indique généralement le type, puis le nom, puis la valeur initiale après =. int disponibles = 7 prépare ainsi un entier nommé disponibles. Une affectation ultérieure remplace sa valeur, tout en gardant le même type. Le signe = se lit « reçoit » ; il ne demande pas une comparaison. La partie droite est calculée avant le remplacement. Les variables déclarées dans main appartiennent à ce bloc : on les appelle locales. Initialise-les avant de les lire pour que leur première valeur soit explicite.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    String livre = "Atlas";
    int disponibles = 7;
    disponibles = disponibles - 2;
    boolean enStock = disponibles > 0;
    System.out.println(livre + " : " + disponibles);
    System.out.println(enStock);
  }
}''',
      walkthrough:
          'livre contient du texte et disponibles commence à 7. La soustraction lit 7 et 2, produit 5 puis remplace disponibles. La comparaison > demande si 5 est strictement supérieur à zéro ; elle produit true, conservé dans enStock. L’affichage utilise les noms sans guillemets pour lire leurs valeurs. Le texte " : " fournit le séparateur visible. Remplacer ensuite disponibles par "cinq" serait incompatible avec son type int.',
      task:
          'Simule le retour de trois livres en ajoutant 3 au stock puis recalcule enStock.',
      question: 'Quel rôle joue int dans int disponibles = 7 ?',
      answers: [
        'Il décrit le type entier attendu',
        'Il affiche la variable',
        'Il compare disponibles à 7',
      ],
      correct: 0,
      feedback:
          'int est le type de la variable. disponibles est son nom et = 7 fournit sa valeur initiale.',
      documentTopics: [
        'Java Tutorials: Variables — Local Variables; Naming',
        'Java Tutorials: Primitive Data Types — Default Values and local initialization',
      ],
    ),
    FoundationTopic(
      id: 'compiler-diagnostics',
      title: 'Corriger une erreur avant de lancer la classe',
      language: 'Java',
      explanation:
          'Un diagnostic de compilation indique pourquoi javac ne peut pas traduire ton fichier. Il contient généralement le nom du fichier, un numéro de ligne et une description. Une faute dans un nom peut donner cannot find symbol ; un point-virgule manquant peut donner ; expected. Le vocabulaire exact dépend de la version et de la langue des outils. Commence par le premier diagnostic et regarde aussi la ligne précédente : une ponctuation oubliée peut déplacer l’endroit où le compilateur remarque le problème. Corrige une seule cause puis recompile. Un fichier .class déjà présent n’atteste pas la réussite de cette nouvelle compilation.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    int points = 3;
    System.out.println(points + 2);
  }
}''',
      walkthrough:
          'Enregistre ce programme dans Bonjour.java, saisis javac Bonjour.java puis, seulement en cas de réussite, java -cp . Bonjour : la sortie attendue est 5. Remplace uniquement points par point dans println et recompile : ce nom absent doit être signalé. Rétablis points, puis retire le point-virgule après int points = 3 et recompile pour observer un autre diagnostic. Ne lance pas la classe pendant ces essais refusés. Rétablis ensuite le point-virgule, recompile et retrouve 5. Une erreur de compilation et une sortie produite par une ancienne classe sont ainsi deux observations différentes.',
      task:
          'Provoque les deux erreurs séparément, note la ligne et la cause de chaque diagnostic, puis retrouve une compilation réussie et la sortie 5.',
      question:
          'javac refuse le fichier alors qu’un ancien Bonjour.class existe. Que faire ensuite ?',
      answers: [
        'Lancer la classe existante pour vérifier la correction du nouveau texte',
        'Corriger le source puis obtenir une compilation réussie avant de lancer',
        'Renommer le fichier .class en .java',
      ],
      correct: 1,
      feedback:
          'Le diagnostic concerne le source courant. L’ancienne classe peut encore s’exécuter, mais elle ne prouverait pas que ce source a été corrigé et compilé.',
      documentTopics: [
        'https://docs.oracle.com/javase/tutorial/getStarted/problems/index.html',
      ],
    ),
    FoundationTopic(
      id: 'numeric-conditions',
      title: 'Choisir avec un nombre avant de comparer des chaînes',
      language: 'Java',
      explanation:
          'Une condition pose une question dont la réponse est un boolean, true ou false. stock > 0 demande s’il reste un livre ; >= inclut un seuil et == teste l’égalité de deux entiers. if choisit le bloc dont la condition est vraie ; else propose le chemin contraire. Les parenthèses entourent le test et les accolades regroupent les instructions. Une seule branche sera suivie, puis le programme continuera après ces deux blocs. Pour commencer, comparons seulement de petits entiers : nous aborderons ensuite la comparaison du contenu de deux textes, qui utilise une autre opération.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    int stock = 0;
    if (stock > 0) {
      System.out.println("Disponible");
    } else {
      System.out.println("A commander");
    }
    System.out.println("Controle termine");
  }
}''',
      walkthrough:
          'Zéro n’est pas strictement supérieur à zéro : le test est faux. Le bloc else affiche A commander. Le dernier affichage est placé après la décision et montre Controle termine dans les deux cas. Le signe = de la déclaration a donné la première valeur au stock ; il n’a pas effectué une comparaison. Avec un stock de 1, seul le premier message de branche changerait. Aucun objet supplémentaire ni appel à equals n’est nécessaire pour cette décision numérique.',
      task:
          'Teste le stock à 0 puis à 1. Invente ensuite un seuil de stock bas à 3 et prédis le résultat avec 2 et avec 3 livres.',
      question: 'Quelle comparaison demande si stock vaut exactement 3 ?',
      answers: ['stock = 3', 'stock > 3', 'stock == 3'],
      correct: 2,
      feedback:
          '== compare deux entiers. = affecte une valeur et > demanderait un stock strictement supérieur à 3.',
      documentTopics: [
        'Java Tutorials: The if-then and if-then-else Statements',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir une branche et comparer du texte',
      language: 'Java',
      explanation:
          'Une condition Java doit produire un boolean, vrai ou faux. if exécute son bloc lorsque le test est vrai ; else désigne le chemin contraire. Les parenthèses entourent la condition et les accolades délimitent chaque groupe d’instructions. >= inclut l’égalité et == compare des valeurs primitives comme deux int. Une String est un objet ; la variable permet d’y accéder par une référence. Pour comparer le contenu de deux String, utilise equals : == sur leurs références demande si elles désignent le même objet. Appeler "Atlas".equals(livre) compare leurs caractères. Une référence absente s’écrit null : ce n’est ni un texte vide ni le mot "null". Dans cette forme, equals est appelé sur "Atlas", qui existe, et renvoie false si livre vaut null.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    String livre = "Atlas";
    if ("Atlas".equals(livre)) {
      System.out.println("Rayon des voyages");
    } else {
      System.out.println("Autre rayon");
    }
  }
}''',
      walkthrough:
          'Le point choisit l’opération equals de la chaîne "Atlas". Le texte contenu dans livre est également Atlas : le test vaut true. Le premier bloc affiche Rayon des voyages, puis l’exécution reprend après les deux branches. Autre rayon est ignoré. Remplacer livre par "Roman" rend le test faux. Les guillemets délimitent les textes et les points-virgules terminent les affichages ; une accolade fermante termine seulement le bloc auquel elle correspond.',
      task:
          'Essaie deux titres puis transforme la décision en annonce de disponibilité fondée sur un entier stock.',
      question: 'Quelle opération compare le contenu de deux chaînes Java ?',
      answers: ['println', 'Une affectation avec =', 'equals'],
      correct: 2,
      feedback:
          'String.equals compare le contenu textuel. println affiche et = affecte une valeur ; == sur des références n’exprime pas cette comparaison de contenu.',
      documentTopics: [
        'Java Tutorials: The if-then and if-then-else Statements',
        'https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/String.html#equals(java.lang.Object)',
      ],
    ),
    FoundationTopic(
      id: 'array-basics',
      title: 'Lire et modifier un tableau avant son parcours',
      language: 'Java',
      explanation:
          'Un tableau rassemble un nombre fixé de valeurs du même type. String[] décrit un tableau de chaînes et les accolades de son initialisation donnent les éléments, séparés par des virgules. Les crochets après le nom lisent ou modifient une position : le premier indice vaut 0. La propriété length donne le nombre d’éléments, sans parenthèses. Remplacer une valeur existante ne change pas cette longueur ; écrire à l’indice length n’ajoute pas un élément. Un tableau vide ne possède aucun indice valide. Nous pouvons tester sa longueur avant une lecture, avec le if déjà appris, sans introduire de boucle.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    String[] livres = {"Atlas", "Contes"};
    livres[1] = "Poemes";
    System.out.println(livres.length);
    if (livres.length > 0) {
      System.out.println(livres[0]);
    }
    System.out.println(livres[1]);
  }
}''',
      walkthrough:
          'Compile puis lance Bonjour comme précédemment. Le tableau commence avec deux chaînes. livres[1] remplace Contes par Poemes, à la deuxième position. Les sorties sont 2, Atlas puis Poemes : le remplacement garde la longueur 2. L’indice 2 serait déjà hors limites. Pour essayer String[] livres = {}, retire aussi le remplacement livres[1] et le dernier affichage : ce sont des accès à des positions qui n’existent plus. Le programme adapté affiche alors seulement 0 ; le if empêche la lecture du premier élément. String[] args dans le cadre de main est aussi un tableau de chaînes, fourni par le lanceur.',
      task:
          'Ajoute un troisième titre dans l’initialisation et affiche-le avec l’indice 2 : la longueur attendue devient 3. Puis réalise la variante vide décrite pour obtenir seulement 0.',
      question: 'Que se passe-t-il lorsque livres[1] reçoit "Poemes" ?',
      answers: [
        'Un troisième élément est ajouté à la fin',
        'La longueur du tableau devient 1',
        'Le deuxième élément est remplacé, la longueur reste 2',
      ],
      correct: 2,
      feedback:
          'L’indice 1 désigne la deuxième case existante. L’affectation change cette case ; la taille du tableau a été fixée lors de sa création.',
      documentTopics: [
        'https://docs.oracle.com/javase/tutorial/java/nutsandbolts/arrays.html',
      ],
    ),
    FoundationTopic(
      id: 'arrays-loops',
      title: 'Parcourir un tableau de livres',
      language: 'Java',
      explanation:
          'Un tableau regroupe un nombre fixé d’éléments du même type. String[] signifie « tableau de chaînes ». Les accolades de son initialisation contiennent les valeurs séparées par des virgules. Pour lire un élément, place son indice entre crochets après le nom ; le premier indice vaut 0. Une boucle for enrichie permet de traiter chaque valeur sans gérer toi-même les indices. Dans for (String titre : livres), titre reçoit successivement chaque chaîne du tableau. Le bloc de la boucle est répété pour ces éléments. Le tableau conserve son ordre, ce qui rend les sorties faciles à suivre.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    String[] livres = {"Atlas", "Contes", "Poemes"};
    System.out.println(livres[0]);
    for (String titre : livres) {
      System.out.println(titre);
    }
  }
}''',
      walkthrough:
          'Le tableau contient trois chaînes. livres[0] affiche Atlas une première fois. Dans la boucle, le deux-points sépare la variable courante titre du tableau parcouru livres. Le bloc affiche ensuite Atlas, Contes et Poemes. titre est locale à la boucle. Les indices valides de ce tableau seraient 0, 1 et 2 ; livres[3] demanderait un quatrième élément absent et provoquerait une erreur d’accès. Le parcours enrichi évite ici ce calcul d’indice.',
      task:
          'Ajoute un quatrième titre dans l’initialisation et vérifie qu’il apparaît automatiquement dans le parcours.',
      question: 'Quelle valeur lit livres[0] ?',
      answers: ['Poemes', 'Atlas', 'Le nombre de livres'],
      correct: 1,
      feedback:
          'Le premier indice est 0. La première valeur du tableau est donc Atlas.',
      documentTopics: [
        'Java Tutorials: Arrays — Creating, Initializing, and Accessing an Array',
        'Java Tutorials: The for Statement — enhanced for',
      ],
    ),
    FoundationTopic(
      id: 'methods',
      title: 'Écrire une méthode qui calcule un résultat',
      language: 'Java',
      explanation:
          'Une méthode est une recette nommée définie dans une classe. Elle reçoit éventuellement des paramètres et peut rendre un résultat. static permet ici d’appeler notre méthode depuis main sans construire d’objet. Le type int avant le nom annonce un résultat entier ; chaque paramètre précise également son type. return termine l’appel et transmet la valeur calculée. La définition de la méthode se place dans la classe Bonjour, à côté de main, et non à l’intérieur de main. Cette structure prépare les premiers exercices de calcul tout en séparant le résultat du choix de son affichage.',
      example: r'''public class Bonjour {
  static int doubler(int nombre) {
    return nombre * 2;
  }
  public static void main(String[] args) {
    int resultat = doubler(6);
    System.out.println(resultat);
  }
}''',
      walkthrough:
          'Java démarre dans main. L’appel doubler(6) transmet 6 au paramètre nombre. Le calcul produit 12 et return le rend ; resultat reçoit 12, ensuite affiché. Les accolades de doubler définissent son propre bloc, fermé avant le début de main. Le mot void de main indique qu’il ne rend pas de résultat au même sens qu’une méthode int. Le paramètre nombre est local à un appel de doubler ; chaque nouvel appel reçoit sa propre valeur.',
      task:
          'Écris une méthode tripler en adaptant cette recette, puis affiche tripler(4) et tripler(7).',
      question: 'Que fournit return nombre * 2 quand nombre vaut 6 ?',
      answers: [
        'Le résultat entier 12',
        'Un affichage automatique de 6',
        'Le texte nombre * 2',
      ],
      correct: 0,
      feedback:
          'return transmet le résultat numérique 12 à l’appelant. L’affichage dépend du println exécuté ensuite.',
      documentTopics: [
        'Java Tutorials: Defining Methods — return type, parameters and method body',
      ],
    ),
    FoundationTopic(
      id: 'instances',
      title: 'Créer deux objets dont les états restent distincts',
      language: 'Java',
      explanation:
          'Une classe décrit une sorte d’objet ; une instance est un objet concret créé à partir de cette description. Un champ conserve une information de chaque instance, alors qu’une variable locale appartient à l’appel d’une méthode. new construit une instance et appelle son constructeur. Ce constructeur porte le nom de la classe, sans type de retour, et prépare les champs avec ses paramètres. Une méthode sans static agit ici sur l’instance choisie par le point. Nous plaçons une petite classe Compteur à côté de la classe publique Bonjour dans le même fichier : seule Bonjour doit porter public et imposer le nom Bonjour.java.',
      example: r'''class Compteur {
  int points;
  Compteur(int depart) {
    points = depart;
  }
  void ajouter() {
    points = points + 1;
  }
}
public class Bonjour {
  public static void main(String[] args) {
    Compteur premier = new Compteur(3);
    Compteur second = new Compteur(3);
    premier.ajouter();
    System.out.println(premier.points);
    System.out.println(second.points);
  }
}''',
      walkthrough:
          'Remplace tout Bonjour.java, compile avec javac Bonjour.java puis lance java -cp . Bonjour. Chaque new Compteur(3) crée un objet distinct et son constructeur place 3 dans son propre champ points. premier.ajouter() appelle la méthode sur le premier objet : son champ devient 4. Le second reste à 3, d’où les sorties 4 puis 3. void annonce que ajouter ne fournit pas de résultat à conserver ; elle modifie cet état. Les champs sont accessibles ici depuis l’autre classe du même environnement de paquet, celui du dossier sans déclaration package. Nous aborderons ensuite l’encapsulation qui limite ces accès.',
      task:
          'Appelle second.ajouter() deux fois avant les affichages. Prédis puis vérifie 4 pour premier et 5 pour second ; garde les deux créations avec new.',
      question: 'Pourquoi second.points reste-t-il à 3 dans le modèle ?',
      answers: [
        'Les deux new ont créé deux instances, seule la première a été modifiée',
        'void interdit toute modification de champ',
        'Tous les champs Java sont des constantes',
      ],
      correct: 0,
      feedback:
          'Chaque instance possède son propre champ points. L’appel par premier choisit le premier objet ; void décrit l’absence de valeur de retour, pas l’absence de modification.',
      documentTopics: [
        'https://docs.oracle.com/javase/tutorial/java/javaOO/objects.html',
        'https://docs.oracle.com/javase/tutorial/java/javaOO/constructors.html',
      ],
    ),
    FoundationTopic(
      id: 'encapsulation',
      title: 'Protéger un état derrière des méthodes',
      language: 'Java',
      explanation:
          'L’encapsulation consiste à choisir les opérations autorisées sur un objet plutôt qu’à laisser modifier tous ses champs. private réserve ici le champ stock au code de sa classe. public rend ses méthodes accessibles aux appelants. Notre méthode emprunter vérifie le stock avant de le diminuer et renvoie un boolean pour annoncer la réussite. Un état qui doit toujours rester vrai s’appelle un invariant : ici, le stock ne devient jamais négatif par les opérations proposées. Ces droits organisent le code ; ils ne chiffrent pas les données et ne constituent pas un système d’autorisation pour des utilisateurs.',
      example: r'''class Rayon {
  private int stock = 1;
  public boolean emprunter() {
    if (stock == 0) {
      return false;
    }
    stock = stock - 1;
    return true;
  }
  public int disponible() {
    return stock;
  }
}
public class Bonjour {
  public static void main(String[] args) {
    Rayon rayon = new Rayon();
    System.out.println(rayon.emprunter());
    System.out.println(rayon.emprunter());
    System.out.println(rayon.disponible());
  }
}''',
      walkthrough:
          'Remplace Bonjour.java, compile puis lance la classe après réussite. new Rayon() crée un objet dont le champ commence à 1 ; sans constructeur écrit, Java fournit ici la création sans argument. Le premier appel retire le livre et renvoie true. Le second rencontre zéro, renvoie false immédiatement et ne soustrait rien. Le lecteur disponible renvoie 0. Les sorties attendues sont donc true, false et 0. Une écriture rayon.stock = -5 depuis Bonjour serait refusée à la compilation, car ce champ est privé.',
      task:
          'Ajoute un troisième emprunt : attends encore false et un stock final nul. Essaie séparément l’écriture directe rayon.stock = -5 dans main, constate le refus de compilation puis retire-la avant de retrouver une compilation réussie.',
      question: 'Quel rôle joue private sur stock ?',
      answers: [
        'Il empêche aussi les méthodes de Rayon de modifier stock',
        'Il réserve l’accès direct à l’intérieur de Rayon',
        'Il rend la valeur secrète sur le disque',
      ],
      correct: 1,
      feedback:
          'Les méthodes de Rayon accèdent au champ ; Bonjour passe par les opérations publiques. Cette limite permet de concentrer la règle du stock dans sa classe.',
      documentTopics: [
        'https://docs.oracle.com/javase/tutorial/java/javaOO/accesscontrol.html',
      ],
    ),
    FoundationTopic(
      id: 'growable-lists',
      title: 'Agrandir une collection avec ArrayList',
      language: 'Java',
      explanation:
          'Un tableau garde sa longueur ; ArrayList permet d’ajouter des éléments. import rend le nom de cette classe de bibliothèque disponible. ArrayList<String> précise que ses éléments seront des chaînes : ce paramètre de type se place entre chevrons. new ArrayList<>() crée une liste vide ; les chevrons vides reprennent le type annoncé à gauche. add ajoute un élément, get lit une position et set remplace une position existante. size() renvoie le nombre d’éléments. Ces appels utilisent des parenthèses, contrairement au champ length d’un tableau. La boucle for enrichie peut également parcourir cette liste.',
      example: r'''import java.util.ArrayList;
public class Bonjour {
  public static void main(String[] args) {
    ArrayList<String> livres = new ArrayList<>();
    livres.add("Atlas");
    livres.add("Contes");
    livres.set(1, "Poemes");
    System.out.println(livres.size());
    System.out.println(livres.get(0));
    for (String titre : livres) {
      System.out.println(titre);
    }
  }
}''',
      walkthrough:
          'Compile ce fichier Bonjour.java complet. Les ajouts portent la taille à 2 ; set change Contes sans agrandir la liste. Les sorties attendues sont 2, Atlas, Atlas et Poemes. get(2) serait hors limites : size vaut 2 mais les positions sont 0 et 1. Une liste vide a une taille nulle et son parcours n’exécute aucun tour. add(7) serait incompatible avec le type String annoncé, même si la collection peut changer de taille.',
      task:
          'Ajoute un troisième livre et affiche get(2). Puis teste la liste vide en retirant les deux add, le set et l’affichage get(0) : attends seulement 0, suivi d’aucune ligne de parcours.',
      question: 'Quelle opération agrandit la liste dans cet exemple ?',
      answers: ['set(1, "Poemes")', 'size()', 'add("Atlas")'],
      correct: 2,
      feedback:
          'add ajoute une entrée. set remplace une position existante et size consulte le nombre d’entrées sans modifier la liste.',
      documentTopics: [
        'https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/ArrayList.html',
      ],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Reconnaître un échec et reprendre après catch',
      language: 'Java',
      explanation:
          'Une exception transporte un échec survenu pendant l’exécution. Une conversion de texte peut par exemple échouer même si le programme a compilé. Integer.parseInt tente de produire un int ; NumberFormatException décrit ici un texte non convertible ou hors de la capacité de int. try entoure les instructions surveillées. catch indique le type d’exception pris en charge et donne un nom à l’objet reçu. Lorsqu’un échec correspond, la suite du try est sautée et le catch s’exécute. Le programme continue ensuite après ce couple de blocs. Le gestionnaire ne corrige pas la chaîne et ne recommence pas automatiquement.',
      example: r'''public class Bonjour {
  public static void main(String[] args) {
    String[] saisies = {"12", "0", "dragon"};
    for (String texte : saisies) {
      try {
        int nombre = Integer.parseInt(texte);
        System.out.println(nombre + 1);
      } catch (NumberFormatException erreur) {
        System.out.println("Entier attendu");
      }
    }
    System.out.println("Fin");
  }
}''',
      walkthrough:
          'Le premier tour convertit 12 et affiche 13 ; le deuxième convertit zéro et affiche 1. Au troisième tour, la conversion lève NumberFormatException : l’addition est sautée et le gestionnaire affiche Entier attendu. Enfin, Fin apparaît. nombre est déclaré dans try et ne peut pas être utilisé dans catch : aucune valeur réussie n’est présumée sur le chemin d’échec. Une faute de syntaxe reste un refus du compilateur, que ce catch ne peut pas transformer en exécution.',
      task:
          'Compile puis lance le modèle. Remplace les textes par "-1", "2.5" et "2147483648" : attends 0 puis deux messages de refus. Corrige ensuite chaque texte pour retrouver trois conversions réussies.',
      question: 'Quelle instruction est sautée si parseInt échoue ?',
      answers: [
        'Le println(nombre + 1) restant dans try',
        'Toujours tous les tours suivants de la boucle',
        'La compilation, qui a déjà accepté ce texte',
      ],
      correct: 0,
      feedback:
          'L’exception quitte le try courant et rejoint le catch compatible. Le parcours peut ensuite continuer avec l’entrée suivante.',
      documentTopics: [
        'https://docs.oracle.com/javase/tutorial/essential/exceptions/catch.html',
        'https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Integer.html#parseInt(java.lang.String)',
      ],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Conserver un petit texte et traiter une panne de fichier',
      language: 'Java',
      explanation:
          'Un chemin désigne l’emplacement d’un fichier. Path.of("notes-atelier.txt") décrit ici un nom relatif au dossier courant du terminal. Files.writeString crée ou remplace le contenu du fichier avec du texte ; Files.readString relit tout ce petit contenu. Ces opérations utilisent UTF-8 par défaut. Les import donnent accès aux classes Path, Files et IOException. Une IOException signale une panne d’entrée ou de sortie, par exemple un fichier absent. Java exige que ce type d’échec soit traité ou annoncé : notre programme le traite dans catch. Les deux opérations ouvrent et ferment elles-mêmes leur accès au fichier.',
      example: r'''import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
public class Bonjour {
  public static void main(String[] args) {
    Path chemin = Path.of("notes-atelier.txt");
    try {
      Files.writeString(chemin, "Carte trouvee");
      String contenu = Files.readString(chemin);
      System.out.println(contenu);
    } catch (IOException erreur) {
      System.out.println("Acces au fichier impossible");
    }
  }
}''',
      walkthrough:
          'Exécute depuis un dossier d’essai : l’écriture remplace un éventuel fichier de ce nom. Après compilation réussie et lancement, la sortie attendue est Carte trouvee et le fichier conserve ce texte. Le chemin n’est pas automatiquement relatif à Bonjour.java si tu lances depuis un autre dossier. Pour un fichier immense, lire tout en mémoire demanderait une autre stratégie. Le catch présenté prend en charge les IOException ; il ne prétend pas couvrir toutes les exceptions possibles, notamment un refus de sécurité distinct.',
      task:
          'Change le texte puis relance et ouvre le fichier dans l’éditeur. Pour observer l’absence, retire uniquement Files.writeString et change le nom en absent-atelier.txt après avoir vérifié qu’il n’existe pas : attends Acces au fichier impossible. Reviens ensuite au modèle complet.',
      question: 'Où ce chemin relatif est-il recherché ?',
      answers: [
        'Toujours à côté du fichier source, quelle que soit la commande',
        'Dans le dossier courant du processus lancé par le terminal',
        'Sur Internet',
      ],
      correct: 1,
      feedback:
          'Le dossier courant donne la base du chemin relatif. Compiler le source dans un dossier ne fixe pas le dossier de travail de tous les futurs lancements.',
      documentTopics: [
        'java-learn-e5f3d77f1edffc6f5bc2',
        'java-learn-d4a43868b2e9e319b57c',
      ],
    ),
    FoundationTopic(
      id: 'interface-polymorphism',
      title: 'Employer deux objets derrière un même contrat',
      language: 'Java',
      explanation:
          'Objectif : choisir une règle de tarif sans changer son appelant. Une interface annonce des méthodes disponibles ; implements engage une classe à les fournir. Notre interface Tarif exige prix(int). Les deux classes réalisent cette opération différemment. Une variable Tarif peut désigner l’un ou l’autre objet : l’appel choisit la méthode de l’objet réel, ce qui est le polymorphisme. @Override demande au compilateur de contrôler la correspondance avec le contrat. Les classes de l’exemple sont imbriquées dans Bonjour et static permet de les créer sans objet Bonjour extérieur. Elles utilisent les instances et méthodes déjà connues.',
      example: r'''public class Bonjour {
  interface Tarif { int prix(int quantite); }
  static class Standard implements Tarif {
    @Override public int prix(int quantite) { return quantite * 4; }
  }
  static class Solidaire implements Tarif {
    @Override public int prix(int quantite) { return quantite * 2; }
  }
  static int facture(Tarif tarif, int quantite) {
    if (quantite < 0) throw new IllegalArgumentException("Quantite negative");
    return tarif.prix(quantite);
  }
  public static void main(String[] args) {
    Tarif[] tarifs = { new Standard(), new Solidaire() };
    for (Tarif tarif : tarifs) {
      System.out.println(facture(tarif, 3));
      System.out.println(facture(tarif, 0));
    }
  }
}''',
      walkthrough:
          'Enregistre Bonjour.java ; avec le JDK 21, compile javac Bonjour.java puis lance java Bonjour après réussite. Le premier objet doit calculer 12 puis 0 ; le second 6 puis 0. facture connaît seulement la capacité annoncée par Tarif. Les méthodes d’implémentation sont public car les méthodes de ce contrat sont publiques. L’interface ne vérifie pas à elle seule la formule : une implémentation qui ajoute au lieu de multiplier pourrait encore compiler. La règle de refus commune précède l’appel ; elle porte sur facture, pas sur tous les appels directs possibles aux objets.',
      task:
          'Ajoute un tarif Gratuit qui renvoie toujours zéro et place-le dans le tableau sans modifier facture. Essaie ensuite facture avec -1 dans un try/catch et vérifie le refus déjà appris. Retire prix d’une implémentation pour lire le diagnostic de compilation, puis rétablis-la. Releve le JDK réellement utilisé.',
      question: 'Quel objet détermine la méthode exécutée par tarif.prix(3) ?',
      answers: [
        'L’objet réellement référencé par tarif',
        'Toujours le premier objet créé',
        'Le nom du fichier texte',
      ],
      correct: 0,
      feedback:
          'Le type interface décrit les appels autorisés ; l’objet concret fournit leur comportement. Les tests doivent encore vérifier ce comportement.',
      solution: r'''// A inserer dans Bonjour avant main :
static class Gratuit implements Tarif {
  @Override public int prix(int quantite) { return 0; }
}
// Remplacer l'initialisation du tableau dans main :
// Tarif[] tarifs = { new Standard(), new Solidaire(), new Gratuit() };
// Les deux sorties supplementaires attendues sont 0 et 0.
// Ajouter ensuite dans main :
// try { facture(new Gratuit(), -1); }
// catch (IllegalArgumentException erreur) { System.out.println(erreur.getMessage()); }''',
      documentTopics: [
        'https://docs.oracle.com/javase/specs/jls/se21/html/jls-9.html#jls-9.1',
        'https://docs.oracle.com/javase/specs/jls/se21/html/jls-15.html#jls-15.12.4.4',
      ],
    ),
    FoundationTopic(
      id: 'junit-contracts',
      title: 'Détecter une régression avec JUnit Jupiter',
      language: 'Java',
      explanation:
          'Objectif : automatiser les attentes du contrat précédent. JUnit est une bibliothèque de tests extérieure au JDK. Pour cet atelier, utilise JDK 21 et JUnit Jupiter 5.11.4, distribué avec junit-platform-console-standalone-1.11.4.jar. Télécharge ce JAR depuis la publication Maven officielle de JUnit et garde-le dans le dossier d’essai. Le classpath indique au compilateur où chercher les classes supplémentaires. @Test marque une méthode à lancer ; assertEquals compare attendu puis obtenu. assertThrows vérifie un refus. () -> appel est une petite fonction sans argument : elle retarde cet appel pour que JUnit surveille son exception.',
      example: r'''import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class BonjourTest {
  interface Tarif { int prix(int quantite); }
  static class Standard implements Tarif {
    public int prix(int quantite) { return quantite * 4; }
  }
  static class Solidaire implements Tarif {
    public int prix(int quantite) { return quantite * 2; }
  }
  static int facture(Tarif tarif, int quantite) {
    if (quantite < 0) throw new IllegalArgumentException("Quantite negative");
    return tarif.prix(quantite);
  }
  @Test void deuxRegles() {
    assertEquals(12, facture(new Standard(), 3));
    assertEquals(6, facture(new Solidaire(), 3));
  }
  @Test void zero() {
    assertEquals(0, facture(new Standard(), 0));
  }
  @Test void refus() {
    assertThrows(IllegalArgumentException.class,
        () -> facture(new Standard(), -1));
  }
}''',
      walkthrough:
          'Ce fichier autonome se nomme BonjourTest.java ; il n’a pas de main car le lanceur JUnit découvre les méthodes. Dans son dossier : javac -cp junit-platform-console-standalone-1.11.4.jar BonjourTest.java, puis java -jar junit-platform-console-standalone-1.11.4.jar execute --class-path . --scan-class-path --fail-if-no-tests. Cette dernière option fait échouer le lancement si aucun test n’est trouvé. Le rapport doit trouver trois tests ; il peut aussi afficher d’autres conteneurs internes. La lecture d’un rapport vide ne vaut pas réussite du contrat. Le code de règle est local à cette petite démonstration ; dans un projet, les tests importeraient la classe de production au lieu d’en recopier la formule.',
      task:
          'Lance les trois tests, puis remplace * 4 par + 4 dans Standard. Relance compilation et tests : deuxRegles et zero doivent détecter le défaut. Rétablis la multiplication et ajoute le cas zéro de Solidaire. Conserve le rapport réel, les versions et la commande ; aucune réussite JUnit n’est revendiquée ici.',
      question: 'Que vérifie assertThrows dans refus ?',
      answers: [
        'Que le calcul renvoie toujours zéro',
        'Que la compilation suffit',
        'Que l’appel lève une exception du type attendu',
      ],
      correct: 2,
      feedback:
          'Un échec prévu se teste comme un résultat prévu. Si l’appel ne lève rien, le test échoue au lieu de considérer le refus comme couvert.',
      solution: r'''// Dans Standard, retablir :
public int prix(int quantite) { return quantite * 4; }
// Dans le test zero(), ajouter :
// assertEquals(0, facture(new Solidaire(), 0));
// Recompiler BonjourTest.java puis relancer le JAR.
// Verifier trois tests decouverts et leurs issues dans le vrai rapport.''',
      documentTopics: [
        'https://docs.junit.org/5.11.4/user-guide/#writing-tests-assertions',
        'https://docs.junit.org/5.11.4/user-guide/#writing-tests-exceptions-expected',
        'https://docs.junit.org/5.11.4/user-guide/#running-tests-console-launcher',
      ],
    ),
  ],
  'csharp': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à C#',
      language: 'C#',
      explanation:
          'C#, prononcé « ci sharp », est un langage de programmation utilisé pour des applications, des services web, des outils et des jeux. Un programme est un texte donnant des instructions précises à l’ordinateur. Les outils .NET permettent de le compiler puis de l’exécuter. .NET fournit aussi une bibliothèque, c’est-à-dire un ensemble d’opérations déjà préparées pour afficher du texte, lire des fichiers ou organiser des données. Nous commencerons par une application console : ses résultats apparaissent sous forme de lignes de texte. Cette petite base suffit pour apprendre le langage avant de construire une interface ou un jeu.',
      example: r'''using System;
Console.WriteLine("Bonjour C#");''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis la sortie puis personnalise le message pour relever le défi. L’étape suivante prépare le projet console et son lancement. Après chaque changement enregistré, compare le résultat à ta prédiction puis explique-le avec le quiz. '
          'using System rend accessibles les noms de ce groupe d’outils, dont Console. Le point choisit l’action WriteLine de Console. Les parenthèses contiennent le texte transmis et les guillemets en indiquent les limites. Le point-virgule termine chaque instruction. Avec un projet console .NET moderne, ces lignes peuvent être écrites directement dans Program.cs : l’outil prépare le point de départ du programme. WriteLine affiche le message puis passe à la ligne suivante.',
      task: 'Fais annoncer le nom d’un petit jeu de ton invention.',
      question: 'À quoi sert Console.WriteLine ici ?',
      answers: [
        'À nommer le dossier',
        'À afficher une ligne de texte',
        'À installer .NET',
      ],
      correct: 1,
      feedback:
          'Console.WriteLine affiche la valeur reçue dans la console et termine la ligne. L’installation des outils se fait séparément.',
      documentTopics: [
        'csharp-manual: Hello World',
        'csharp-manual: Exécuter votre premier programme',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Créer et lancer un projet console .NET',
      explanation:
          'Installe le SDK .NET depuis dotnet.microsoft.com/download : le SDK contient les outils de création et de compilation, alors qu’un simple runtime sert surtout à exécuter des applications. Rouvre un terminal, la fenêtre de commandes, puis vérifie dotnet --version. Dans le dossier où tu ranges tes essais, dotnet new console crée un petit projet nommé Atelier. Le projet est un ensemble de fichiers décrivant un programme et ses réglages. Entre dans son dossier avec cd, ouvre Program.cs dans un éditeur et remplace son contenu par le premier exemple. Enregistre, puis utilise dotnet run pour compiler et lancer.',
      example: r'''dotnet --version
dotnet new console -n Atelier
cd Atelier
dotnet run''',
      walkthrough:
          'La première commande annonce la version du SDK. new console choisit le modèle d’application et -n Atelier lui donne son nom. cd change le dossier courant du terminal. dotnet run doit ensuite afficher le message écrit dans Program.cs ; cette commande recompile si nécessaire. Pour chaque prochain exemple, remplace tout le contenu de Program.cs, enregistre et relance dotnet run depuis Atelier. Tu n’as pas à saisir les commandes dans Program.cs. Si dotnet n’est pas reconnu, rouvre le terminal après l’installation. Si dotnet --list-sdks ne montre aucun SDK, installe bien le SDK et pas seulement le runtime.',
      task:
          'Lance le projet, personnalise le message dans Program.cs puis relance dotnet run.',
      question: 'Quel fichier modifier pour changer notre message ?',
      answers: ['Le texte de la commande cd', 'Un fichier image', 'Program.cs'],
      correct: 2,
      feedback:
          'Program.cs contient le code C#. Le terminal sert à créer, compiler et lancer ce code.',
      documentTopics: [
        'csharp-manual: Instructions d’installation',
        'csharp-manual: Exécuter votre premier programme',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Reconnaître nombres, texte et booléens',
      language: 'C#',
      explanation:
          'C# utilise des types pour distinguer les sortes de données. int représente des entiers comme 7, double des nombres à virgule comme 2.5, string du texte et bool les valeurs true ou false. Un point remplace la virgule dans les nombres du code. Les chaînes utilisent des guillemets doubles. Les opérateurs +, -, * et / effectuent des calculs ; + peut également assembler du texte. Deux entiers divisés produisent un résultat entier, donc 7 / 2 vaut 3. Une valeur décimale dans la division permet ici d’obtenir 3.5. Ces distinctions évitent de confondre quantité et étiquette.',
      example: r'''using System;
Console.WriteLine(7 / 2);
Console.WriteLine(7.0 / 2);
Console.WriteLine("Total : " + (3 + 4));
Console.WriteLine(false);''',
      walkthrough:
          'La première ligne utile affiche 3 et la suivante une valeur égale à 3.5. Selon les réglages régionaux de .NET, cette fraction peut être affichée 3,5 ; dans le code, le nombre garde toujours un point. Les parenthèses autour de 3 + 4 font calculer 7 avant l’assemblage au texte Total : . La sortie est donc Total : 7. false est un booléen sans guillemets ; son affichage .NET apparaît comme False. Les guillemets ne sont pas copiés dans la sortie. Chaque WriteLine reçoit une expression, c’est-à-dire un calcul ou une valeur dont il peut afficher le résultat.',
      task:
          'Compare 9 / 4 et 9.0 / 4, puis affiche le prix de trois objets à 5 euros.',
      question: 'Quel type convient au texte "Bonjour" ?',
      answers: ['string', 'int', 'bool'],
      correct: 0,
      feedback:
          'string représente le texte. Les guillemets délimitent une chaîne ; int représente un entier et bool une décision.',
      documentTopics: [
        'csharp-manual: Nombres en C#',
        'csharp-manual: Exécuter votre premier programme',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Nommer une valeur et comprendre var',
      language: 'C#',
      explanation:
          'Une variable est un nom associé à une valeur que le programme pourra lire. Une déclaration comme int points = 3 donne le type, le nom et la valeur initiale. Le signe = se lit « reçoit ». C# propose aussi var pour demander au compilateur de déduire le type depuis la première valeur ; c’est l’inférence de type. var ne signifie pas que la variable accepte ensuite n’importe quoi. Après var points = 3, points reste un entier. Une affectation remplace sa valeur par un autre entier. Les lignes se suivent dans l’ordre et un résultat précédent ne se recalcule pas automatiquement.',
      example: r'''using System;
var points = 3;
int avant = points;
points = points + 2;
string joueur = "Mina";
Console.WriteLine(joueur + " : " + points);
Console.WriteLine(avant);''',
      walkthrough:
          'Le compilateur déduit int pour points à partir de 3. avant reçoit alors 3. La quatrième ligne ajoute 2 à points, qui devient 5 ; avant reste 3. joueur reçoit une chaîne et le premier affichage montre Mina : 5. Le second affiche 3. Si tu essayais points = "cinq", la compilation signalerait une incompatibilité, même si la première déclaration utilisait var plutôt que le mot int.',
      task:
          'Ajoute une pénalité de 1 point et conserve la valeur avant la pénalité pour afficher les deux scores.',
      question: 'Quel type est déduit pour var points = 3 ?',
      answers: ['string', 'int', 'Un type qui change à chaque ligne'],
      correct: 1,
      feedback:
          'Le littéral 3 conduit au type int. L’inférence choisit un type statique ; elle ne l’abandonne pas après la déclaration.',
      documentTopics: [
        'csharp-manual: Variables locales implicitement typées (Guide de programmation C#)',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Ouvrir une porte avec une condition',
      language: 'C#',
      explanation:
          'Une condition C# est une expression booléenne : elle produit true ou false. >= demande si un nombre est supérieur ou égal à un autre ; == teste une égalité. if exécute un bloc lorsque le test est vrai, et else propose le chemin contraire. Les parenthèses entourent la condition et les accolades délimitent les instructions de chaque bloc. L’indentation permet de repérer leur organisation. Une variable déclarée à l’intérieur d’un bloc reste limitée à ce contexte. Vérifie les limites de tes décisions en essayant le nombre juste en dessous du seuil, le seuil lui-même et le nombre suivant.',
      example: r'''using System;
int points = 5;
if (points >= 5) {
  Console.WriteLine("Porte ouverte");
} else {
  Console.WriteLine("Il manque des points");
}
Console.WriteLine("Tour termine");''',
      walkthrough:
          'points commence à 5. Le signe >= inclut l’égalité : le test est donc vrai et le premier bloc affiche Porte ouverte. Le bloc else est sauté. Le dernier affichage se trouve après les deux blocs ; il écrit Tour termine dans tous les cas. Les points-virgules terminent les actions d’affichage et la déclaration, tandis que les accolades regroupent les chemins. = dans la déclaration attribue 5 ; il ne teste pas une égalité.',
      task:
          'Programme une porte qui exige 8 points et teste les valeurs 7, 8 et 9.',
      question: 'Avec points = 5, quel message de branche est affiché ?',
      answers: [
        'Il manque des points',
        'Les deux messages de branche',
        'Porte ouverte',
      ],
      correct: 2,
      feedback:
          '5 satisfait points >= 5. Une seule branche est exécutée ; le message final apparaît ensuite quel que soit le choix.',
      documentTopics: ['csharp-manual: Branches et boucles'],
    ),
    FoundationTopic(
      id: 'list-basics',
      title: 'Lire, ajouter et remplacer dans une liste',
      language: 'C#',
      explanation:
          'Une List regroupe des éléments dans un ordre et peut s’agrandir. List<string> décrit une liste de chaînes : les chevrons choisissent le type des éléments. using System.Collections.Generic rend ce nom disponible et new crée la liste. Les accolades qui suivent donnent son contenu initial. Le point choisit une propriété comme Count, qui donne le nombre d’éléments, ou une méthode comme Add, une opération appelée avec des parenthèses. Les crochets lisent ou remplacent une position ; le premier indice vaut 0. Ajouter une case et remplacer le contenu d’une case existante sont deux actions différentes. Nous les observerons avant le premier foreach.',
      example: r'''using System;
using System.Collections.Generic;
var objets = new List<string> { "cle", "carte" };
objets.Add("lampe");
objets[1] = "boussole";
Console.WriteLine(objets.Count);
Console.WriteLine(objets[1]);
Console.WriteLine(objets[2]);''',
      walkthrough:
          'Remplace Program.cs puis lance dotnet run. Les deux premières chaînes occupent les indices 0 et 1. Add ajoute lampe à l’indice 2 ; l’affectation à objets[1] remplace carte par boussole. Les sorties attendues sont 3, boussole puis lampe. Count vaut 3 mais cet indice n’existe pas : il serait au-delà de la dernière case. Pour créer une liste vide, utilise new List<string>() ; () appelle ici la création sans contenu initial. Une telle liste a Count égal à 0 et ne possède aucun premier élément. Son type string interdit aussi Add(7), qui propose un entier.',
      task:
          'Ajoute une corde avec Add et affiche objets[3] : Count doit devenir 4. Puis teste une liste vide en ne conservant que sa création et l’affichage de Count, attendu à 0.',
      question: 'Quel effet produit objets[1] = "boussole" ?',
      answers: [
        'Le remplacement du deuxième élément',
        'L’ajout d’une nouvelle case à la fin',
        'La transformation de Count en chaîne',
      ],
      correct: 0,
      feedback:
          'L’indice 1 désigne une case déjà présente. Sa valeur change et Count reste 3 ; c’est Add qui agrandit la liste dans cet exemple.',
      documentTopics: [
        'csharp-manual-4792fa1b50a7ed041582',
        'csharp-manual-509a1572d5f2119547e1',
      ],
    ),
    FoundationTopic(
      id: 'lists',
      title: 'Construire et parcourir une liste typée',
      language: 'C#',
      explanation:
          'Une liste contient plusieurs éléments dans un ordre et peut s’agrandir. List<string> annonce une liste dont les éléments sont des chaînes ; les chevrons précisent ce type d’élément. new crée la liste et les accolades donnent ses premières valeurs. Add ajoute un élément, Count donne leur nombre et les crochets lisent une position à partir de l’indice 0. Une boucle foreach traite chaque élément à tour de rôle. Le groupe System.Collections.Generic fournit List. Cette structure convient par exemple à un inventaire dont le contenu évolue, sans préparer un nom de variable séparé pour chaque objet.',
      example: r'''using System;
using System.Collections.Generic;
var objets = new List<string> { "cle", "carte" };
objets.Add("boussole");
Console.WriteLine(objets.Count);
Console.WriteLine(objets[0]);
foreach (string objet in objets) {
  Console.WriteLine(objet);
}''',
      walkthrough:
          'Les deux using rendent accessibles les outils de sortie et de collection. La liste contient d’abord deux chaînes ; Add en ajoute une troisième. Count affiche donc 3 et objets[0] affiche cle. foreach donne successivement à objet les valeurs cle, carte puis boussole ; son bloc affiche chacune sur une ligne. L’indice 3 serait déjà hors des limites de cette liste de trois éléments. Le type List<string> interdit ici d’ajouter un entier comme élément.',
      task:
          'Ajoute une lampe à l’inventaire et vérifie le nouveau Count avant de parcourir la liste.',
      question: 'Quelle propriété donne le nombre d’éléments de cette List ?',
      answers: ['Count', 'Add', 'using'],
      correct: 0,
      feedback:
          'Count est le nombre d’éléments présents. Add est une opération d’ajout et using rend un groupe de noms accessible.',
      documentTopics: [
        'csharp-manual: Tutoriel : Apprendre à gérer des collections de données à l’aide de List<T> dans C#',
        'csharp-manual: Tableaux unidimensionnels',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Réutiliser un calcul avec une fonction',
      language: 'C#',
      explanation:
          'Une fonction regroupe un calcul sous un nom, reçoit des paramètres et peut rendre un résultat. Dans notre fichier console, on peut écrire une fonction locale avec un type de retour avant son nom. Les paramètres indiquent aussi leur type. L’appel transmet des valeurs concrètes, appelées arguments, puis return rend le résultat au code appelant. Ici static précise que cette fonction ne dépend pas de variables locales extérieures : tout ce dont elle a besoin arrive par son paramètre. Cette petite recette peut être appelée plusieurs fois. Console.WriteLine reste séparé pour pouvoir utiliser le résultat sans imposer son affichage.',
      example: r'''using System;
static int Doubler(int nombre) {
  return nombre * 2;
}
int resultat = Doubler(6);
Console.WriteLine(resultat);''',
      walkthrough:
          'int avant Doubler annonce un retour entier. int nombre décrit le paramètre. L’appel Doubler(6) donne 6 à nombre et exécute le corps entre accolades. Le produit vaut 12 ; return le transmet et resultat reçoit 12. Le dernier affichage l’écrit dans la console. La définition de la fonction prépare la recette ; l’appel avec les parenthèses la déclenche. Une autre valeur passée à Doubler utiliserait les mêmes instructions avec une nouvelle entrée.',
      task:
          'Crée Tripler à partir de Doubler et vérifie ses résultats pour 4 puis pour 0.',
      question: 'Quel est le résultat de Doubler(6) ?',
      answers: ['6', '12', 'Le texte nombre'],
      correct: 1,
      feedback:
          'nombre reçoit 6 et le produit 6 × 2 vaut 12. return transmet ce nombre ; l’affichage a lieu après l’appel.',
      documentTopics: [
        'csharp-manual: 13.6.4 Déclarations de fonction locale',
        'professional_languages: Méthodes et contrôle de flux',
      ],
    ),
    FoundationTopic(
      id: 'classes',
      title: 'Donner une forme à un profil avec une classe',
      language: 'C#',
      explanation:
          'Une classe décrit une sorte d’objet avec ses informations et, plus tard, ses comportements. Un objet est un exemplaire concret de cette description, appelé instance. new Profil crée une instance de Profil. Une propriété expose une information nommée : Nom contient ici du texte. public autorise son accès depuis le code utilisateur, get permet sa lecture et set son écriture. La valeur initiale vide assure que la propriété possède déjà une chaîne. Pour un fichier utilisant les instructions de premier niveau, place les déclarations de classes après ces instructions. Tu peux ainsi préparer un profil sans apprendre tout le système objet d’un coup.',
      example: r'''using System;
var joueur = new Profil { Nom = "Mina" };
Console.WriteLine(joueur.Nom);

class Profil {
  public string Nom { get; set; } = "";
}''',
      walkthrough:
          'new Profil construit un objet et { Nom = "Mina" } lui donne une valeur de propriété lors de sa création. joueur conserve l’accès à cette instance. Le point de joueur.Nom lit sa propriété et l’affichage produit Mina. Dans la déclaration située plus bas, string indique du texte, get et set autorisent lecture et écriture. Les accolades de l’initialiseur donnent des valeurs ; celles de class entourent la description du type.',
      task:
          'Ajoute une propriété int Points initialisée à 0 puis crée un profil avec 7 points.',
      question: 'Que représente new Profil dans cet exemple ?',
      answers: [
        'Une comparaison de textes',
        'Le nom d’un fichier',
        'La création d’une instance',
      ],
      correct: 2,
      feedback:
          'new construit un objet de la classe Profil. L’initialiseur lui donne ensuite le nom Mina.',
      documentTopics: [
        'foundation_courses: Donner un état à un objet',
        'csharp-manual: Tutoriel : Créer des types en C#',
      ],
    ),
    FoundationTopic(
      id: 'shared-instance',
      title: 'Reconnaître deux noms pour un même objet',
      language: 'C#',
      explanation:
          'Une variable dont le type est une classe contient une référence : un accès à une instance. Affecter cette variable à une autre copie cet accès, sans fabriquer un deuxième objet. Une modification de propriété par l’un des noms devient donc visible par l’autre. Cette situation diffère de la copie des entiers déjà observée. Une nouvelle expression new crée, elle, une autre instance. Distingue trois gestes : donner un deuxième nom au même objet, modifier cet objet et construire un nouvel objet. Dans notre petit fichier, la classe Profil reste déclarée après les instructions de premier niveau, comme dans l’étape précédente.',
      example: r'''using System;
var joueur = new Profil { Points = 3 };
var alias = joueur;
var autre = new Profil { Points = 3 };
alias.Points = alias.Points + 2;
Console.WriteLine(joueur.Points);
Console.WriteLine(autre.Points);

class Profil {
  public int Points { get; set; } = 0;
}''',
      walkthrough:
          'Le premier new crée un profil à 3 points. alias = joueur copie la référence à ce profil. Le deuxième new crée un autre profil, lui aussi à 3 points au départ. La mise à jour par alias porte sur l’objet partagé avec joueur : la première sortie vaut donc 5. autre conserve son instance et affiche 3. get et set permettent toujours la lecture et l’écriture de la propriété. Modifier une propriété ne remplace pas la référence. Si tu remplaces var alias = joueur par var alias = new Profil { Points = 3 }, les deux sorties deviennent 3 et 3 : alias modifie désormais un troisième profil.',
      task:
          'Vérifie les sorties 5 puis 3 avec l’alias, puis 3 puis 3 avec la nouvelle instance décrite. Dessine les noms et les objets pour expliquer ces deux résultats.',
      question: 'Combien de profils existent juste après var alias = joueur ?',
      answers: [
        'Deux, car toute affectation copie l’objet complet',
        'Aucun, car var ne crée pas de référence',
        'Un seul, accessible par les deux noms',
      ],
      correct: 2,
      feedback:
          'Une classe est un type référence. Cette affectation copie la référence ; seul le premier new a construit un profil à cet instant.',
      documentTopics: ['csharp-manual-ebfd0b7aa7314ffe9c5b'],
    ),
    FoundationTopic(
      id: 'dictionaries',
      title: 'Chercher une quantité avec une clé explicite',
      language: 'C#',
      explanation:
          'Dictionary<string, int> associe chaque clé textuelle à une quantité entière. Les deux types entre chevrons décrivent respectivement les clés et les valeurs. Les crochets permettent d’ajouter ou de remplacer une entrée nommée. Une lecture avec les crochets exige que la clé existe ; TryGetValue est prévu pour une recherche incertaine. Cette méthode fournit deux informations : son booléen indique la présence, et out int quantite déclare une variable dans laquelle elle écrit la valeur trouvée, ou zéro en cas d’absence. Il faut donc lire le booléen pour distinguer une quantité nulle d’une clé manquante.',
      example: r'''using System;
using System.Collections.Generic;
var stock = new Dictionary<string, int>();
stock["pomme"] = 3;
stock["poire"] = 0;
string produit = "poire";
if (stock.TryGetValue(produit, out int quantite)) {
  Console.WriteLine("Quantite : " + quantite);
} else {
  Console.WriteLine("Produit absent");
}
Console.WriteLine(stock.Count);''',
      walkthrough:
          'Remplace Program.cs puis lance dotnet run. La recherche de poire réussit même avec une quantité de zéro ; les sorties attendues sont Quantite : 0 puis 2. Avec prune, TryGetValue renvoie false, sa variable de sortie vaut zéro et seul Produit absent est affiché avant le compte 2. La recherche n’a ajouté aucune clé. Count donne le nombre de produits distincts, pas la somme de leurs quantités. Une nouvelle affectation stock["pomme"] = 5 remplace la valeur sans créer un troisième produit.',
      task:
          'Teste pomme, poire et prune dans trois lancements. Puis retire les deux affectations pour obtenir un dictionnaire vide : toute recherche suit else et Count vaut 0. Conserve TryGetValue pour éviter une lecture directe absente.',
      question:
          'Comment distinguer une quantité égale à zéro d’une clé absente ?',
      answers: [
        'Tester seulement quantite == 0',
        'Utiliser le booléen renvoyé par TryGetValue',
        'Supposer que Count donne la quantité cherchée',
      ],
      correct: 1,
      feedback:
          'Le booléen décrit la présence de cette clé. La valeur de sortie peut être zéro aussi bien pour une vraie quantité nulle que pour une recherche manquée.',
      documentTopics: ['csharp-manual-127830691d1a259117c9'],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Traiter un échec précis avec try et catch',
      language: 'C#',
      explanation:
          'Une exception est un objet qui signale qu’une opération n’a pas pu suivre son chemin normal. try entoure l’opération qui peut échouer et catch indique quel type d’échec traiter. int.Parse transforme un texte en entier ; un texte non numérique provoque FormatException et un entier trop grand provoque OverflowException. Chaque gestionnaire ci-dessous répond à un de ces cas. Une exception saute les instructions restantes du try, sans revenir automatiquement au début. Après le catch correspondant, le programme poursuit son parcours. Évite un catch général qui masquerait des défauts sans savoir comment les traiter.',
      example: r'''using System;
string[] saisies = { "12", "dragon", "2147483648" };
foreach (string texte in saisies) {
  try {
    int nombre = int.Parse(texte);
    Console.WriteLine(nombre);
  } catch (FormatException) {
    Console.WriteLine("Entier attendu");
  } catch (OverflowException) {
    Console.WriteLine("Entier hors capacite");
  }
}
Console.WriteLine("Fin");''',
      walkthrough:
          'Le premier texte produit 12. dragon n’a pas le bon format : le premier catch affiche Entier attendu. Le dernier texte dépasse la valeur maximale de int : le second affiche Entier hors capacite. Fin est ensuite affiché une fois. Ces types proviennent de System, importé en tête. Aucun nombre issu d’un essai précédent n’est utilisé en cas de refus. Pour une saisie ordinaire, TryParse peut proposer une réponse sans exception ; ce petit programme isole ici le fonctionnement de try et de catch.',
      task:
          'Lance le modèle avec dotnet run. Remplace les textes par "0", "-1" et "" : attends 0, -1, Entier attendu puis Fin. Note pourquoi une valeur négative convertible demanderait une condition supplémentaire si le métier l’interdit.',
      question:
          'Quel bloc traite un entier écrit correctement mais trop grand ?',
      answers: [
        'catch (FormatException)',
        'Le premier bloc quel que soit le type',
        'catch (OverflowException)',
      ],
      correct: 2,
      feedback:
          'Le format peut être valide alors que la valeur dépasse int. Le type d’exception permet de distinguer ces deux échecs.',
      documentTopics: [
        'csharp-manual-1f1cb3731ea1225a97ae',
        'https://learn.microsoft.com/en-us/dotnet/api/system.int32.parse?view=net-8.0',
      ],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Relire un fichier créé dans le dossier d’atelier',
      language: 'C#',
      explanation:
          'System.IO regroupe des outils d’entrée et de sortie. File.WriteAllText crée un fichier texte ou remplace entièrement son contenu ; File.ReadAllText ouvre le fichier, charge tout son texte puis ferme l’accès. Un chemin relatif comme "notes-atelier.txt" part du dossier courant du programme. Encoding.UTF8 choisit explicitement la représentation des caractères. Ces opérations peuvent lever des exceptions : IOException représente les pannes d’entrée ou de sortie et UnauthorizedAccessException un accès refusé. Elles sont traitées séparément. Ce modèle charge un petit fichier entier en mémoire ; il ne suppose pas que tous les fichiers ont une taille raisonnable.',
      example: r'''using System;
using System.IO;
using System.Text;
try {
  File.WriteAllText("notes-atelier.txt", "Carte trouvee", Encoding.UTF8);
  string contenu = File.ReadAllText("notes-atelier.txt", Encoding.UTF8);
  Console.WriteLine(contenu);
} catch (IOException) {
  Console.WriteLine("Lecture ou ecriture impossible");
} catch (UnauthorizedAccessException) {
  Console.WriteLine("Acces refuse");
}''',
      walkthrough:
          'Remplace Program.cs et lance dotnet run depuis le dossier de ton projet d’essai. Le résultat attendu est Carte trouvee ; un fichier de ce nom est créé ou remplacé dans le dossier courant. Le texte reste sur disque après l’arrêt. Les accès ouverts par ces méthodes sont fermés sans appel supplémentaire de ta part. Une panne pendant l’écriture empêche la lecture placée après elle ; le catch ne transforme pas cette panne en succès.',
      task:
          'Observe le fichier avec ton éditeur, puis change le texte et relance. Pour essayer un fichier absent, retire l’appel WriteAllText et change seulement le nom lu en absent-atelier.txt après avoir vérifié son absence : attends Lecture ou ecriture impossible. Rétablis ensuite le modèle.',
      question: 'Que fait WriteAllText si ce fichier existe déjà ?',
      answers: [
        'Il remplace son contenu',
        'Il ajoute toujours à la fin sans rien effacer',
        'Il ne peut jamais modifier un fichier existant',
      ],
      correct: 0,
      feedback:
          'WriteAllText remplace le contenu. L’exercice utilise un fichier d’essai nommé explicitement ; l’ajout à la fin relève d’une autre opération.',
      documentTopics: [
        'https://learn.microsoft.com/en-us/dotnet/api/system.io.file.readalltext?view=net-8.0',
      ],
    ),
    FoundationTopic(
      id: 'nullable-profile',
      title: 'Annoncer et traiter un profil absent',
      language: 'C#',
      explanation:
          'Objectif : rendre l’absence explicite dans le type d’une référence. Avec #nullable enable, Profil indique une référence censée être présente et Profil? autorise aussi null. Ce sont des annotations analysées par le compilateur, pas deux classes différentes. Après if (profil is null) et une sortie de la fonction, l’analyse sait que le chemin restant dispose d’un objet. Le point d’exclamation profil! ne vérifierait rien : il ferait seulement taire un avertissement. Cet atelier reprend les classes connues et choisit une politique lisible pour le profil absent.',
      example: r'''#nullable enable
using System;

class Profil {
  public string Nom { get; }
  public Profil(string nom) { Nom = nom; }
}
class Program {
  static Profil? Chercher(bool existe) {
    if (!existe) return null;
    return new Profil("Mina");
  }
  static void Afficher(Profil? profil) {
    if (profil is null) {
      Console.WriteLine("Profil absent");
      return;
    }
    Console.WriteLine(profil.Nom);
  }
  static void Main() {
    Afficher(Chercher(true));
    Afficher(Chercher(false));
    Afficher(new Profil(""));
  }
}''',
      walkthrough:
          'Dans le projet console .NET 8 du cours, remplace Program.cs puis lance dotnet build et dotnet run après réussite. Les critères sont Mina, Profil absent puis une ligne vide. Un nom vide est une chaîne présente, ce que l’annotation ne valide pas. Essaie de lire profil.Nom avant le test : l’analyse doit avertir d’une référence possiblement nulle. La sévérité dépend du projet ; un avertissement n’est pas forcément une erreur bloquante. #nullable choisit ici le contexte de ce fichier sans supposer un réglage implicite du projet.',
      task:
          'Transforme un nom vide ou composé d’espaces en message Nom manquant, après le test de null. Essaie profil présent, profil absent et nom vide. Provoque puis retire une lecture placée avant le contrôle et note le diagnostic réellement reçu. N’utilise pas ! pour contourner le problème.',
      question: 'Que garantit profil! pendant l’exécution ?',
      answers: [
        'Un contrôle automatique de null',
        'Aucun contrôle supplémentaire',
        'Une recherche dans un fichier',
      ],
      correct: 1,
      feedback:
          'L’opérateur supprime un avertissement d’analyse. Un test de présence suivi d’un chemin explicite traite réellement l’absence.',
      solution:
          r'''// Dans Afficher, apres le bloc profil is null et avant l'affichage :
if (string.IsNullOrWhiteSpace(profil.Nom)) {
  Console.WriteLine("Nom manquant");
  return;
}
// Les trois cas de Main doivent alors distinguer Mina,
// Profil absent et Nom manquant. A verifier sur le poste.''',
      documentTopics: [
        'csharp-manual-b5bc98890a6c00f6c07c',
        'https://learn.microsoft.com/en-us/dotnet/csharp/nullable-references',
      ],
    ),
    FoundationTopic(
      id: 'async-profile',
      title: 'Attendre un profil et distinguer absence et tâche en échec',
      language: 'C#',
      explanation:
          'Objectif : composer une valeur nullable avec Task<T>. Une Task représente une opération qui se terminera ; Task<Profil?> peut réussir avec un profil, réussir avec null ou échouer par exception. async autorise await dans le corps. await attend la fin sans exiger un blocage par Result et réémet l’exception de l’opération en échec. async ne signifie pas automatiquement nouveau thread ni travail en parallèle. Le délai ci-dessous est une simulation locale explicitement choisie pour apprendre ce contrat ; aucune requête réseau n’est réalisée.',
      example: r'''#nullable enable
using System;
using System.Threading.Tasks;

class Profil {
  public string Nom { get; }
  public Profil(string nom) { Nom = nom; }
}
class Program {
  static async Task<Profil?> Charger(string choix) {
    await Task.Delay(20);
    if (choix == "panne") throw new InvalidOperationException("Service indisponible");
    if (choix == "absent") return null;
    return new Profil("Mina");
  }
  static async Task Main() {
    foreach (string choix in new[] { "present", "absent", "panne" }) {
      try {
        Profil? profil = await Charger(choix);
        Console.WriteLine(profil is null ? "Profil absent" : profil.Nom);
      } catch (InvalidOperationException erreur) {
        Console.WriteLine(erreur.Message);
      }
    }
  }
}''',
      walkthrough:
          'Remplace Program.cs dans le projet .NET 8 puis compile et lance. Les critères sont Mina, Profil absent et Service indisponible. Main renvoie Task pour que l’hôte attende son achèvement. La boucle attend chaque appel avant de commencer le suivant ; aucune concurrence n’est nécessaire ici. La tâche en échec n’est pas une absence : catch donne le message et le chemin normal n’affiche pas de profil. Une opération non attendue pourrait laisser son résultat ou son erreur sans traitement.',
      task:
          'Ajoute un affichage Debut avant chaque await puis Fin apres le résultat dans try. Prédis quelles lignes manquent pour panne et compare les trois cas après lancement. Ajoute finally pour afficher Tentative terminee à chaque tour, sans transformer l’échec en succès. Les sorties restent à vérifier.',
      question: 'Que signifie une Task<Profil?> réussie contenant null ?',
      answers: [
        'Une exception obligatoire',
        'Une opération réussie dont le résultat exprime une absence',
        'Une opération jamais lancée',
      ],
      correct: 1,
      feedback:
          'Le succès de la tâche et la présence du résultat sont deux questions distinctes. Une exception emprunte le catch ; null emprunte le chemin réussi.',
      solution:
          r'''// Corps de la boucle foreach, avec Charger et Profil conserves :
try {
  Console.WriteLine("Debut");
  Profil? profil = await Charger(choix);
  Console.WriteLine(profil is null ? "Profil absent" : profil.Nom);
  Console.WriteLine("Fin");
} catch (InvalidOperationException erreur) {
  Console.WriteLine(erreur.Message);
} finally {
  Console.WriteLine("Tentative terminee");
}
// Pour panne, Fin ne doit pas etre imprime ; finally doit l'etre.''',
      documentTopics: [
        'csharp-manual-d3720e9bc1846e6260ab',
        'csharp-manual-860e6ef572ce9bc1d7f0',
      ],
    ),
  ],
  'go': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Go',
      language: 'Go',
      explanation:
          'Go est un langage de programmation conçu pour écrire des outils, des services et des programmes réseau. Un programme est un texte d’instructions ; le compilateur Go le transforme en programme exécutable. La bibliothèque standard fournit des opérations prêtes à l’emploi, par exemple pour afficher une ligne ou lire un fichier. Nous commencerons avec une sortie dans le terminal avant d’aborder les données et les décisions. Le fichier possède un point de départ nommé main : c’est là que les actions commencent. Cette structure initiale sert de cadre que tu pourras conserver pendant tes premiers essais.',
      example: r'''package main

import "fmt"

func main() {
    fmt.Println("Bonjour Go")
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis la sortie puis change une seule chose pour réaliser le défi. L’étape suivante prépare les fichiers et les commandes de lancement. Compare le résultat à ta prédiction et explique avec le quiz ce que fait chaque partie. '
          'package main annonce un programme que l’on peut lancer. import rend disponible fmt, un groupe d’outils pour formater et afficher des informations. func main() définit l’action de départ, dont les accolades entourent le corps. fmt.Println choisit une opération de fmt et affiche le texte entre guillemets, puis passe à la ligne. Les parenthèses contiennent ce que l’on transmet. Go insère ici les séparations nécessaires sans demander de point-virgule à chaque ligne.',
      task: 'Fais annoncer le nom d’un petit service de livraison inventé.',
      question: 'Où commencent les actions de ce programme Go ?',
      answers: [
        'Dans la fonction main',
        'Dans les guillemets de import',
        'Dans le nom du dossier uniquement',
      ],
      correct: 0,
      feedback:
          'La fonction main du package main est le point de départ du programme. import rend seulement les outils de fmt accessibles.',
      documentTopics: ['go-tutorials: Write some code'],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Go et préparer son premier module',
      explanation:
          'Installe Go depuis go.dev/dl avec le programme adapté à ton système, puis rouvre un terminal, une fenêtre où saisir des commandes. go version doit afficher la version installée. Crée un dossier atelier-go et ouvre le terminal à cet endroit. Un module est le projet dans lequel Go suit les fichiers et leurs dépendances ; go mod init crée son fichier de description go.mod. Enregistre le programme précédent dans main.go avec un éditeur de texte. go run . compile puis lance les fichiers du dossier courant. go fmt . ajuste leur présentation. Les commandes restent dans le terminal ; package, import et func restent dans le fichier.',
      example: r'''go version
go mod init example.com/atelier
go fmt .
go run .''',
      walkthrough:
          'La première commande doit annoncer Go. mod init donne au projet l’identifiant example.com/atelier ; aucune publication n’est nécessaire pour cet exercice local. Le point de go fmt . et de go run . signifie « ce dossier ». La sortie attendue est Bonjour Go. fmt ajuste la présentation, mais ne corrige pas le sens du programme. Pour chaque prochain exemple, remplace tout main.go, enregistre puis relance go fmt . et go run . depuis ce dossier. Garde un seul exemple à la fois : ajouter un deuxième fichier avec une autre fonction main ferait entrer les deux définitions en conflit.',
      task:
          'Change le message de main.go, lance go fmt . puis go run . et vérifie la sortie.',
      question: 'À quoi sert go run . dans cet atelier ?',
      answers: [
        'À ouvrir un site web',
        'À installer automatiquement un éditeur',
        'À compiler puis lancer le programme du dossier',
      ],
      correct: 2,
      feedback:
          'go run . prépare et exécute le programme du module courant. Les dépendances et le code sont décrits par les fichiers du projet.',
      documentTopics: [
        'go-tutorials: Install Go',
        'go-tutorials: Write some code',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Calculer et afficher les valeurs Go',
      language: 'Go',
      explanation:
          'Go distingue les types de données pour savoir quelles opérations sont possibles. int représente un entier ; float64 permet des valeurs à virgule ; string représente du texte et bool les décisions true ou false. Les nombres du code utilisent un point décimal et les chaînes des guillemets doubles. + additionne des nombres ou assemble deux chaînes compatibles ; il ne mélange pas automatiquement un nombre et une chaîne. Println peut recevoir plusieurs valeurs séparées par des virgules pour les afficher ensemble. La division de deux entiers donne un entier ; choisir explicitement un flottant permet ici de conserver la fraction.',
      example: r'''package main
import "fmt"
func main() {
    fmt.Println(7 / 2)
    fmt.Println(float64(7) / 2)
    fmt.Println("Objet : " + "carte")
    fmt.Println("Actif :", true)
}''',
      walkthrough:
          'La première division affiche 3. float64(7) convertit explicitement 7 en valeur flottante ; la seconde affiche donc 3.5. Le + suivant assemble deux chaînes et produit Objet : carte. À la dernière ligne, la virgule transmet deux valeurs distinctes à Println ; l’outil les affiche avec un espace. Les parenthèses de float64 servent ici à une conversion, tandis que celles de Println servent à appeler une opération de sortie.',
      task:
          'Calcule le partage de 9 objets entre 4 personnes avec puis sans fraction et affiche un titre au-dessus des résultats.',
      question: 'Quelle expression produit ici une division flottante ?',
      answers: ['7 / 2', 'float64(7) / 2', '"7" + "2"'],
      correct: 1,
      feedback:
          'La conversion float64(7) rend l’opération flottante. Deux entiers se divisent avec un résultat entier ; deux chaînes se concatènent.',
      documentTopics: [
        'go-tutorials: Numeric types',
        'go-tutorials: String types',
        'go-tutorials: Write some code',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer avec var ou :=',
      language: 'Go',
      explanation:
          'Une variable donne un nom à une valeur. var permet de déclarer ce nom avec un type explicite. Dans une fonction, := déclare et initialise aussi une variable en laissant Go déduire le type. Après cette première déclaration, utilise = pour remplacer la valeur ; := n’est pas un synonyme général de =. Une variable locale déclarée doit être utilisée, sinon le compilateur la signale. += ajoute une quantité à la valeur précédente et conserve le résultat. Les noms sont limités à leur portée, c’est-à-dire la zone de code où ils sont visibles ; nos premiers noms vivent dans main.',
      example: r'''package main
import "fmt"
func main() {
    var stock int = 3
    livraison := 2
    stock += livraison
    fmt.Println(stock)
}''',
      walkthrough:
          'var stock int = 3 crée un entier stock initialisé à 3. livraison := 2 crée un autre entier par inférence. stock += livraison signifie stock = stock + livraison et donne 5. Println utilise les deux déclarations indirectement et affiche le résultat. La forme courte := est autorisée ici parce que la déclaration se trouve dans une fonction. Pour refaire simplement un stock de 8, écris stock = 8 plutôt que de le redéclarer.',
      task:
          'Ajoute une variable retrait de valeur 1, utilise-la pour diminuer stock puis affiche le résultat.',
      question:
          'Quelle instruction modifie stock déjà déclaré pour lui donner 8 ?',
      answers: [
        'stock = 8',
        'stock := 8 dans le même bloc sans nouveau nom',
        'int stock 8',
      ],
      correct: 0,
      feedback:
          '= réaffecte une variable existante. Une déclaration courte dans le même bloc doit notamment introduire au moins un nouveau nom non vide.',
      documentTopics: [
        'go-tutorials: Short variable declarations',
        'go-tutorials: Unused imports and variables',
      ],
    ),
    FoundationTopic(
      id: 'unused-diagnostics',
      title: 'Comprendre un nom déclaré mais inutilisé',
      language: 'Go',
      explanation:
          'Go refuse une variable locale déclarée mais jamais utilisée, ainsi qu’un package importé sans utilisation. Le diagnostic donne le fichier et la ligne concernés. Cela permet de repérer un calcul préparé puis oublié ou un import qui ne sert plus. Le formatage avec go fmt . organise le texte ; il ne résout pas ces erreurs de compilation. Commence avec ce programme correct puis provoque un défaut à la fois. Pour corriger, relie le nom à l’action voulue ou enlève la déclaration devenue inutile. Ne supprime pas plusieurs lignes au hasard et ne remplace pas systématiquement leurs noms par _ pour faire disparaître le message.',
      example: r'''package main
import "fmt"
func main() {
    stock := 3
    fmt.Println(stock)
}''',
      walkthrough:
          'Enregistre ce code dans main.go, lance go fmt . puis go run . : la sortie attendue est 3. Remplace stock par "Stock" seulement dans Println. La variable n’est plus lue et go run . doit signaler son inutilisation avant tout lancement ; rétablis la lecture. Pour un second essai, conserve import "fmt" et remplace tout le corps de main par un bloc vide : fmt n’est plus utilisé et la compilation doit le signaler. Rétablis ensuite le programme complet. Un message contenant declared and not used ou imported and not used est une piste à rapprocher du nom indiqué, pas un résultat du programme.',
      task:
          'Observe les deux diagnostics séparément, puis ajoute une livraison de 2 effectivement utilisée dans le calcul du stock. La version corrigée doit afficher 5.',
      question: 'Que signifie un diagnostic declared and not used pour stock ?',
      answers: [
        'Go a exécuté le programme et trouvé un stock nul',
        'Le code déclare cette variable locale sans l’utiliser',
        'Le formatage a automatiquement supprimé sa valeur',
      ],
      correct: 1,
      feedback:
          'La compilation refuse ici une déclaration locale inutilisée. Il faut examiner l’usage prévu du stock ; go fmt ne change pas cette règle.',
      documentTopics: ['go-tutorials-3e677c16bf4cf56a41d8'],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un bloc avec un booléen',
      language: 'Go',
      explanation:
          'Une comparaison pose une question et produit un booléen. stock > 0 demande s’il reste des objets ; == vérifie une égalité et != une différence. if exécute son bloc seulement lorsque le test vaut true. else choisit l’autre chemin. En Go, les accolades sont obligatoires pour ces blocs et l’accolade ouvrante se place sur la ligne de if. La condition n’a pas besoin de parenthèses. Go attend un booléen : écrire if stock ne signifie pas automatiquement « si le stock est positif ». L’outil de formatage aide à garder une disposition régulière sans changer la règle de décision.',
      example: r'''package main
import "fmt"
func main() {
    stock := 0
    if stock > 0 {
        fmt.Println("Disponible")
    } else {
        fmt.Println("Epuise")
    }
}''',
      walkthrough:
          'stock reçoit zéro. Le test stock > 0 produit false, donc le premier bloc est ignoré. Le programme suit else et affiche Epuise. La ligne } else { ferme un bloc puis ouvre l’autre ; garde cette disposition avec les règles de séparation de Go. Si stock devient 1, Disponible est affiché. La comparaison lit stock sans le modifier. Le signe = appartient aux affectations, tandis que == compare deux valeurs.',
      task:
          'Annonce un stock bas sous 3 objets et teste zéro, deux puis trois objets.',
      question: 'Quel type de valeur doit produire la condition de if en Go ?',
      answers: ['Un texte quelconque', 'Un entier non nul', 'Un booléen'],
      correct: 2,
      feedback:
          'La condition doit être booléenne. Une comparaison comme stock > 0 produit précisément true ou false.',
      documentTopics: ['go-tutorials: If statements'],
    ),
    FoundationTopic(
      id: 'slice-basics',
      title: 'Lire et agrandir une slice avant sa boucle',
      language: 'Go',
      explanation:
          'Une slice permet d’accéder à une suite d’éléments de même type. []int choisit ici des entiers et les accolades donnent les premières valeurs. len indique combien de positions sont accessibles ; les indices vont de 0 à la longueur moins un. Une affectation à un indice remplace une valeur existante. append ajoute une valeur et renvoie la slice à conserver après l’ajout : écris donc nombres = append(nombres, 6). La slice décrit un accès à un stockage ; elle n’est pas une copie indépendante de tous ses éléments. Nous commencerons par ses positions et sa longueur avant de la parcourir puis d’étudier ce partage.',
      example: r'''package main
import "fmt"
func main() {
    nombres := []int{2, 4}
    nombres[0] = 3
    nombres = append(nombres, 6)
    fmt.Println(len(nombres))
    fmt.Println(nombres[0], nombres[2])
    vide := []int{}
    fmt.Println(len(vide))
}''',
      walkthrough:
          'go run . doit afficher 3, puis 3 6, puis 0. Le remplacement de 2 par 3 n’ajoute aucune case ; append ajoute 6 à l’indice 2 et fait passer la longueur à 3. []int{} crée une slice vide d’entiers, de longueur zéro. Elle ne possède pas de premier élément : évite vide[0], qui arrêterait le programme avec une erreur d’indice à l’exécution, appelée panic. La longueur est un compte d’éléments, pas une position présente. Les virgules dans Println séparent plusieurs valeurs à afficher ; celles dans les accolades séparent le contenu initial.',
      task:
          'Ajoute 8 avec append, affiche nombres[3] puis len(nombres) : les valeurs attendues sont 8 et 4. Ajoute aussi 5 à la slice vide et vérifie sa longueur 1.',
      question: 'Quel est l’effet de nombres[0] = 3 ?',
      answers: [
        'Remplacer le premier élément sans changer la longueur',
        'Ajouter trois éléments',
        'Créer une nouvelle slice de longueur zéro',
      ],
      correct: 0,
      feedback:
          'Une affectation à un indice présent modifie cet élément. append sert à l’ajout et son résultat doit être conservé.',
      documentTopics: [
        'go-tutorials-d439db92ba129fb83890',
        'go-tutorials-ea8090c7f7494966222b',
        'go-tutorials-432bfd3520b67fed6530',
      ],
    ),
    FoundationTopic(
      id: 'slices',
      title: 'Agrandir et parcourir une slice',
      language: 'Go',
      explanation:
          'Une slice donne accès à une séquence d’éléments du même type. []int annonce ici une séquence d’entiers et les accolades en donnent les valeurs initiales. Son premier indice est 0 et len fournit le nombre d’éléments accessibles. append ajoute des valeurs et renvoie la slice à conserver après cet ajout : il faut donc garder son résultat. La boucle for avec range visite la séquence et fournit un indice ainsi qu’une valeur à chaque passage. Le nom spécial _ permet d’ignorer l’information qui ne nous sert pas. Nous commencerons avec une petite séquence pour vérifier les calculs facilement.',
      example: r'''package main
import "fmt"
func main() {
    nombres := []int{2, 4}
    nombres = append(nombres, 6)
    total := 0
    for _, nombre := range nombres {
        total += nombre
    }
    fmt.Println(len(nombres), total)
}''',
      walkthrough:
          'nombres contient d’abord 2 et 4. append renvoie la séquence agrandie avec 6 ; l’affectation garde cette nouvelle slice. total commence à 0. La boucle ignore l’indice avec _ et donne successivement 2, 4 puis 6 à nombre. total passe à 2, puis 6 puis 12. len(nombres) vaut 3. Le dernier affichage montre donc 3 et 12 : longueur et somme sont deux informations différentes.',
      task:
          'Ajoute 8 à la slice puis prédis sa longueur et son total avant le lancement.',
      question: 'Pourquoi écrire nombres = append(nombres, 6) ?',
      answers: [
        'Pour transformer les entiers en texte',
        'Pour conserver la slice renvoyée après l’ajout',
        'Pour supprimer le premier élément',
      ],
      correct: 1,
      feedback:
          'append renvoie une valeur de slice mise à jour. Conserver ce résultat permet d’utiliser la séquence agrandie, y compris si son stockage a changé.',
      documentTopics: [
        'go-tutorials: Slice types',
        'go-tutorials: Appending to and copying slices',
        'go-tutorials: For statements with range clause',
      ],
    ),
    FoundationTopic(
      id: 'slice-sharing',
      title: 'Distinguer une slice partagée d’une copie des éléments',
      language: 'Go',
      explanation:
          'Affecter une slice à une autre variable copie sa description d’accès, mais les deux slices continuent de désigner le même tableau sous-jacent, le stockage des éléments. Modifier une case par l’une devient visible par l’autre. Pour obtenir des éléments indépendants, make crée ici une nouvelle slice avec une longueur choisie, puis copy y copie les éléments depuis la source. copy renvoie le nombre d’éléments réellement copiés ; il est limité par les longueurs de la source et de la destination. Une destination de longueur zéro ne recevrait donc aucune case. Nous utilisons des entiers pour observer une copie indépendante sans objets imbriqués.',
      example: r'''package main
import "fmt"
func main() {
    source := []int{2, 4}
    alias := source
    copie := make([]int, len(source))
    nombreCopies := copy(copie, source)
    alias[0] = 9
    fmt.Println(source[0], alias[0], copie[0])
    fmt.Println(nombreCopies)
}''',
      walkthrough:
          'La sortie attendue de go run . est 9 9 2, puis 2. alias et source partagent les mêmes cases. make([]int, len(source)) prépare au contraire deux nouvelles cases ; copy(copie, source) y copie 2 et 4, et renvoie 2. L’affectation alias[0] = 9 change ensuite la case partagée avec source, sans toucher à copie. L’ordre est décisif : une copie réalisée après cette modification contiendrait déjà 9. append peut parfois réutiliser le stockage et parfois en obtenir un autre ; il ne constitue pas une règle de copie indépendante à employer à la place de make puis copy.',
      task:
          'Déplace alias[0] = 9 avant copy et prédis 9 9 9. Puis rétablis l’ordre et change uniquement copie[1] : source[1] doit rester à 4.',
      question: 'Pourquoi copie[0] reste-t-il à 2 dans le modèle ?',
      answers: [
        'Parce que := rend toutes les slices immuables',
        'Parce que toute affectation de slice copie ses éléments',
        'Parce que make a préparé un autre stockage, rempli avant la modification',
      ],
      correct: 2,
      feedback:
          'make crée la destination indépendante et copy remplit ses cases. alias := source seul conserve au contraire le partage des éléments.',
      documentTopics: [
        'go-tutorials-d439db92ba129fb83890',
        'go-tutorials-ea8090c7f7494966222b',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Définir une fonction avec un résultat',
      language: 'Go',
      explanation:
          'Une fonction est une recette nommée qui peut recevoir des données et rendre un résultat. func commence sa définition, puis viennent le nom et les paramètres entre parenthèses. Le type écrit après la parenthèse indique le résultat attendu. return termine l’appel et transmet ce résultat. Une définition prépare la recette ; un appel avec des arguments concrets l’exécute. Dans notre fichier, la fonction doubler se place à côté de main, et non à l’intérieur. Elle ne dépend que de son paramètre, ce qui facilite les vérifications. Le programme appelant choisit ensuite quoi faire du nombre obtenu.',
      example: r'''package main
import "fmt"
func doubler(nombre int) int {
    return nombre * 2
}
func main() {
    resultat := doubler(6)
    fmt.Println(resultat)
}''',
      walkthrough:
          'nombre int annonce un paramètre entier et le deuxième int annonce un retour entier. L’exécution démarre dans main. doubler(6) transmet 6, calcule 12 et rend cette valeur avec return. resultat reçoit donc 12 puis Println l’affiche. Les accolades de doubler entourent sa recette indépendante. Une autre fonction Go pourrait renvoyer plusieurs valeurs ; commence par cette forme simple pour bien distinguer les entrées, le calcul et la sortie.',
      task:
          'Ajoute une fonction addition(a int, b int) int et utilise-la pour additionner deux résultats de doubler.',
      question: 'Quel élément annonce le type du résultat de doubler ?',
      answers: [
        'Le int après les parenthèses',
        'Le nom fmt',
        'Le nombre 6 de l’appel',
      ],
      correct: 0,
      feedback:
          'Le type qui suit les paramètres décrit le résultat attendu. Le int à l’intérieur des parenthèses décrit le paramètre nombre.',
      documentTopics: ['go-tutorials: Function declarations'],
    ),
    FoundationTopic(
      id: 'errors',
      title: 'Lire un résultat accompagné d’une erreur',
      language: 'Go',
      explanation:
          'Certaines opérations peuvent échouer, comme convertir un texte en nombre. Go utilise souvent deux résultats : une valeur utile et une erreur. Une erreur absente vaut nil ; une erreur différente de nil signale un échec à traiter avant d’utiliser la valeur. La déclaration nombre, err := reçoit les deux résultats dans l’ordre. strconv est le groupe d’outils de conversion de texte et Atoi tente une conversion vers int. Ce modèle évite de confondre une conversion ratée avec un zéro réellement demandé. Il prépare les appels de fichiers ou de réseau sans exiger de les utiliser immédiatement.',
      example: r'''package main
import (
    "fmt"
    "strconv"
)
func main() {
    nombre, err := strconv.Atoi("12")
    if err != nil {
        fmt.Println("Nombre invalide")
        return
    }
    fmt.Println(nombre + 1)
}''',
      walkthrough:
          'Le groupe import réunit les deux bibliothèques nécessaires. Atoi("12") réussit : nombre vaut 12 et err vaut nil. La comparaison != signifie « différent de », donc le bloc d’erreur est sauté et 13 est affiché. Avec "dragon", err serait non nul ; le programme afficherait Nombre invalide puis return terminerait main avant le calcul final. Le texte du nombre doit ainsi être reconnu avant d’être utilisé dans une addition.',
      task:
          'Teste "12", "0" puis "dragon" et repère quand le programme emprunte le chemin d’échec.',
      question: 'Quand faut-il traiter l’échec de cette conversion ?',
      answers: [
        'Après l’addition dans tous les cas',
        'Jamais si la chaîne est entre guillemets',
        'Quand err != nil',
      ],
      correct: 2,
      feedback:
          'Une erreur non nulle signale que la conversion n’a pas réussi. Le test doit précéder l’utilisation du nombre.',
      documentTopics: [
        'go-tutorials: Return and handle an error',
        'go-tutorials: If statements',
      ],
    ),
    FoundationTopic(
      id: 'structures',
      title: 'Décrire un profil avec une structure',
      language: 'Go',
      explanation:
          'Une structure regroupe des champs nommés, chacun avec son type. type Profil struct définit un nouveau type décrivant un nom et des points. Profil{Nom: "Mina", Points: 3} construit une valeur en donnant chaque champ explicitement ; le point permet ensuite de lire ou de modifier un champ. Contrairement au stockage partagé observé avec une slice, affecter cette structure copie ici ses champs string et int. Le second profil peut donc changer son entier indépendamment. Cette propriété ne signifie pas que toutes les structures copient profondément les données : un champ contenant une slice ou une map conserverait ses propres règles de partage.',
      example: r'''package main
import "fmt"
type Profil struct {
    Nom string
    Points int
}
func main() {
    premier := Profil{Nom: "Mina", Points: 3}
    second := premier
    second.Points = second.Points + 2
    fmt.Println(premier.Nom, premier.Points)
    fmt.Println(second.Nom, second.Points)
}''',
      walkthrough:
          'Remplace main.go, lance go fmt . puis go run . dans le projet existant. La déclaration du type se trouve à côté de main. premier reçoit une valeur de Profil et second en reçoit une copie. La modification porte sur second.Points uniquement. Les sorties attendues sont Mina 3 puis Mina 5. Les noms de champs commencent ici par une majuscule ; ils seraient ainsi accessibles depuis un autre package si ce type y était utilisé. Aucun pointeur ni méthode sur un récepteur n’est nécessaire à cet exemple.',
      task:
          'Change second.Nom en "Lina" et vérifie Mina 3 puis Lina 5. Crée ensuite vide := Profil{} et affiche ses deux champs : le nom est une chaîne vide et Points vaut zéro, les valeurs initiales de leurs types.',
      question: 'Pourquoi premier.Points reste-t-il à 3 ?',
      answers: [
        'Tous les champs de structure sont constants',
        'La modification de second est ignorée',
        'L’affectation a copié la structure contenant cet entier',
      ],
      correct: 2,
      feedback:
          'Les deux structures possèdent ici leurs propres champs entiers. Une structure qui contient une slice ne supprime pas pour autant le partage du stockage de cette slice.',
      documentTopics: ['go-tutorials-28c9af23b0053dc57cb3'],
    ),
    FoundationTopic(
      id: 'maps',
      title: 'Distinguer une clé absente d’une quantité nulle',
      language: 'Go',
      explanation:
          'Une map associe une clé unique à une valeur. map[string]int choisit des clés textuelles et des quantités entières. Les paires clé: valeur sont placées entre accolades. Une affectation avec les crochets ajoute ou remplace une quantité. Lors d’une lecture, Go renvoie zéro si une clé manque ; ce zéro ne prouve donc pas sa présence. La forme quantite, present := stock[produit] obtient aussi un booléen qui distingue les deux cas. Une map créée par ce littéral est utilisable pour les écritures. Une map déclarée sans initialisation vaut nil : elle se lit comme vide mais ne permet pas d’ajout avant sa création.',
      example: r'''package main
import "fmt"
func main() {
    stock := map[string]int{"pomme": 3, "poire": 0}
    produit := "poire"
    quantite, present := stock[produit]
    fmt.Println(quantite, present)
    stock["pomme"] = 5
    delete(stock, "poire")
    fmt.Println(len(stock))
}''',
      walkthrough:
          'La première sortie attendue est 0 true : poire existe réellement avec une quantité nulle. La mise à jour de pomme remplace 3 par 5 et delete retire poire. La longueur finale vaut 1. Avec produit égal à prune, la première ligne serait 0 false. Une lecture manquée n’ajoute rien. L’ordre de parcours d’une map n’est pas garanti ; cet exemple lit une clé précise et n’attend donc aucun ordre d’affichage entre produits.',
      task:
          'Teste les recherches pomme, poire et prune avant delete. Puis remplace la création par map[string]int{} : la recherche est absente, l’écriture de pomme fonctionne et la longueur finale vaut 1. Garde les accolades de création, même pour la map vide.',
      question: 'Que signifie 0 false renvoyé par cette recherche ?',
      answers: [
        'La clé est absente et zéro est la valeur de remplacement du type int',
        'La clé existe forcément avec zéro',
        'La map contient désormais une nouvelle clé',
      ],
      correct: 0,
      feedback:
          'Le deuxième résultat indique la présence. Le premier seul ne permet pas de distinguer absence et quantité nulle.',
      documentTopics: [
        'go-tutorials-c5055a2b3b3e84259195',
        'go-tutorials-e226b9e70a1078584a2e',
      ],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Lire un petit fichier en contrôlant son erreur',
      language: 'Go',
      explanation:
          'Le package os donne accès aux fichiers du système. os.ReadFile reçoit un chemin et renvoie deux résultats : les octets du fichier et une erreur. Un octet est une petite unité de données ; []byte décrit une slice de ces octets. Pour afficher un fichier que nous avons préparé en texte UTF-8, string(donnees) transforme ces octets en chaîne. Le chemin "notes-atelier.txt" est relatif au dossier courant. Comme pour la conversion précédente, il faut traiter err avant d’utiliser les données. ReadFile ouvre et ferme lui-même le fichier et charge tout son contenu : garde un fichier petit pour cet atelier.',
      example: r'''package main
import (
    "fmt"
    "os"
)
func main() {
    donnees, err := os.ReadFile("notes-atelier.txt")
    if err != nil {
        fmt.Println("Lecture impossible")
        return
    }
    fmt.Print(string(donnees))
}''',
      walkthrough:
          'Dans le dossier du projet, crée notes-atelier.txt avec ton éditeur en UTF-8 et écris Carte trouvee suivi d’un retour à la ligne. Remplace main.go, puis lance go fmt . et go run . : le programme doit reproduire cette ligne. Print, contrairement à Println, n’ajoute pas de retour à la ligne. Si le fichier est absent, le programme affiche Lecture impossible et return quitte main. Un fichier vide est une lecture réussie avec zéro octet : il ne produit aucun texte et ne suit pas le chemin d’erreur.',
      task:
          'Compare le fichier contenant une ligne, le même fichier vide, puis un nom absent choisi uniquement dans ReadFile. Prédis respectivement la ligne, aucune sortie et Lecture impossible. Rétablis ensuite le nom et une ligne de texte.',
      question: 'Comment reconnaître une lecture réussie d’un fichier vide ?',
      answers: [
        'err est toujours non nul si le fichier est vide',
        'err vaut nil et les données ont une longueur nulle',
        'ReadFile crée automatiquement une ligne par défaut',
      ],
      correct: 1,
      feedback:
          'Le contenu vide et l’échec d’accès sont deux résultats différents. C’est err, et non la quantité de texte, qui indique la panne.',
      documentTopics: ['https://pkg.go.dev/os#ReadFile'],
    ),
    FoundationTopic(
      id: 'unit-tests',
      title: 'Faire détecter une régression par go test',
      language: 'Go',
      explanation:
          'Un test appelle un calcul et vérifie une attente. Go reconnaît les fichiers terminés par _test.go et les fonctions Test suivies d’un nom commençant par une majuscule. Leur paramètre t *testing.T reçoit l’adresse d’un objet de suivi fourni par l’outil : * signale ce pointeur et t.Error enregistre un échec. Tu n’as pas à construire cet objet ni à appeler le test toi-même. go test compile le package et lance ses tests ; go run lance main sans réaliser cette vérification. Les deux fichiers du bloc se séparent aux commentaires et appartiennent au même package main.',
      example: r'''// Fichier main.go
package main
func prix(quantite int) int {
    return quantite * 4
}
func main() {}

// Fichier main_test.go
package main
import "testing"
func TestPrix(t *testing.T) {
    if prix(3) != 12 {
        t.Error("trois billets : 12 attendu")
    }
    if prix(0) != 0 {
        t.Error("aucun billet : 0 attendu")
    }
    if prix(1) != 4 {
        t.Error("un billet : 4 attendu")
    }
}''',
      walkthrough:
          'Dans le projet Go déjà créé, remplace main.go et crée main_test.go avec les contenus séparés. Lance go fmt . puis go test -v. Le résultat attendu signale TestPrix réussi et PASS, avec un temps et un nom de package qui dépendent du poste. Remplace * 4 par + 4 : les comparaisons deviennent fausses et le rapport doit annoncer FAIL. t.Error laisse ici le test continuer afin de relever les autres comparaisons. Ces trois attentes vérifient trois cas, sans démontrer tous les usages du calcul.',
      task:
          'Observe une réussite, provoque la régression + 4, relève les messages puis rétablis * 4. Ajoute un cas prix(2) attendu à 8 et retrouve PASS avec go test -v. Ne colle pas les deux déclarations package dans un seul fichier.',
      question: 'Quelle commande découvre et lance main_test.go ?',
      answers: ['go run .', 'go fmt .', 'go test -v'],
      correct: 2,
      feedback:
          'go test lance les fonctions de test reconnues dans les fichiers _test.go. Le formatage et le lancement de main ont d’autres rôles.',
      documentTopics: ['https://go.dev/doc/tutorial/add-a-test'],
    ),
    FoundationTopic(
      id: 'table-file-tests',
      title: 'Organiser les cas de fichier dans une table de tests',
      language: 'Go',
      explanation:
          'Objectif : étendre les tests connus aux accès extérieurs. Une table de cas est ici un slice de structures : chaque ligne nomme un essai, son contenu et ses attentes. t.Run crée un sous-test nommé. t.TempDir fournit un nouveau dossier temporaire, nettoyé par l’outil à la fin ; filepath.Join forme un chemin adapté au système. L’absence est vérifiée par os.IsNotExist, sans comparer un texte d’erreur qui dépend du poste. Nous distinguons lecture réussie avec texte, lecture réussie vide et refus pour fichier absent. t.Fatal arrête le sous-test quand sa préparation échoue : un fichier non créé ne doit pas fabriquer un faux test de lecture.',
      example: r'''// main.go
package main
import "os"
func lire(chemin string) (string, error) {
    donnees, err := os.ReadFile(chemin)
    if err != nil { return "", err }
    return string(donnees), nil
}
func main() {}

// main_test.go
package main
import (
    "os"
    "path/filepath"
    "testing"
)
func TestLireCas(t *testing.T) {
    cas := []struct {
        nom string
        creer bool
        contenu string
    }{
        {"texte", true, "Carte"},
        {"vide", true, ""},
        {"absent", false, ""},
    }
    for _, c := range cas {
        t.Run(c.nom, func(t *testing.T) {
            chemin := filepath.Join(t.TempDir(), "note.txt")
            if c.creer {
                if err := os.WriteFile(chemin, []byte(c.contenu), 0600); err != nil {
                    t.Fatal(err)
                }
            }
            obtenu, err := lire(chemin)
            if !c.creer {
                if !os.IsNotExist(err) { t.Fatalf("absence attendue, erreur=%v", err) }
                return
            }
            if err != nil { t.Fatal(err) }
            if obtenu != c.contenu { t.Errorf("obtenu=%q attendu=%q", obtenu, c.contenu) }
        })
    }
}''',
      walkthrough:
          'Sépare les deux fichiers dans le module du cours et utilise go fmt . puis go test -v. []byte transforme le texte à écrire en octets. 0600 donne des permissions de fichier au propriétaire sur les systèmes qui les appliquent ; cela ne garantit pas une panne reproductible sur Windows. %v représente une valeur et %q un texte entre guillemets dans les diagnostics. Les trois sous-tests doivent apparaître sous TestLireCas. Ils couvrent leurs trois situations ; un refus de permissions ou un disque plein demande encore un environnement propre à cette panne.',
      task:
          'Ajoute un cas UTF-8 avec "Étoile". Provoque ensuite une régression dans lire en remplaçant return "", err par return "", nil : le cas absent doit échouer. Rétablis la propagation et conserve le vrai rapport et go version. Ces tests sont fournis comme exercices et n’ont pas été lancés par ce lot.',
      question:
          'Pourquoi vérifier os.IsNotExist(err) plutôt qu’un texte précis ?',
      answers: [
        'Pour ignorer toutes les erreurs',
        'Pour reconnaître la catégorie sans dépendre du libellé du système',
        'Pour créer le fichier absent',
      ],
      correct: 1,
      feedback:
          'Le diagnostic textuel peut varier. La catégorie attendue et la réussite de préparation rendent le contrat de test explicite.',
      solution: r'''// Ajouter cette ligne a la table cas :
{"utf8", true, "Étoile"},
// Conserver dans lire :
// if err != nil { return "", err }
// Le cas vide doit reussir avec nil, le cas absent doit recevoir une erreur.
// Relancer go test -v : quatre sous-tests sont a verifier.''',
      documentTopics: [
        'https://go.dev/wiki/TableDrivenTests',
        'https://pkg.go.dev/testing#T.TempDir',
        'https://pkg.go.dev/testing#T.Run',
        'https://pkg.go.dev/os#IsNotExist',
      ],
    ),
    FoundationTopic(
      id: 'interface-method-contract',
      title: 'Satisfaire une interface par ses méthodes',
      language: 'Go',
      explanation:
          'Objectif : séparer un calcul de la règle qui fournit son prix. Une méthode ressemble à une fonction, avec un receveur placé avant son nom : (tarif Fixe) indique la valeur sur laquelle Prix est appelée. Une interface annonce les méthodes requises. En Go, aucune déclaration implements n’est nécessaire : le type satisfait implicitement l’interface si ses méthodes correspondent. Notre receveur est une valeur ; l’appel copie cette petite structure et n’a pas besoin de modifier l’original. Ce choix est distinct d’un receveur pointeur, qui sert notamment à modifier l’objet.',
      example: r'''package main
import "fmt"
type Tarif interface { Prix(int) int }
type Fixe struct { Unitaire int }
func (tarif Fixe) Prix(quantite int) int {
    return tarif.Unitaire * quantite
}
type Gratuit struct {}
func (tarif Gratuit) Prix(quantite int) int { return 0 }
func afficher(tarif Tarif, quantite int) {
    fmt.Println(tarif.Prix(quantite))
}
func main() {
    afficher(Fixe{Unitaire: 4}, 3)
    afficher(Gratuit{}, 3)
    afficher(Fixe{Unitaire: 4}, 0)
}''',
      walkthrough:
          'Remplace main.go dans un nouveau module d’essai ou retire les tests du précédent de ce nouveau dossier : ils ciblaient une autre fonction. Lance go run . ; les critères sont 12, 0 et 0. afficher accepte les deux types grâce à leur méthode Prix(int) int. La majuscule appartient au nom de la méthode : prix ne satisfait pas un contrat demandant Prix. L’interface ne prouve pas que les quantités négatives ou les débordements sont gérés ; ces règles ne sont pas ajoutées implicitement.',
      task:
          'Ajoute un second Fixe avec un tarif de 2 et essaie 3 puis 0 billets. Renomme provisoirement Prix en prix sur Gratuit et relève le diagnostic de compilation, puis corrige. Explique quelle partie de afficher a changé : aucune n’est nécessaire.',
      question: 'Quand Fixe satisfait-il Tarif ?',
      answers: [
        'Quand il possède la méthode Prix(int) int attendue',
        'Quand son nom contient Tarif',
        'Seulement après un mot-clé implements',
      ],
      correct: 0,
      feedback:
          'Le contrat est satisfait par les méthodes du type. La correspondance de signature compte ; les formules demandent leurs propres vérifications.',
      solution: r'''// Ajouter dans main :
afficher(Fixe{Unitaire: 2}, 3)
afficher(Fixe{Unitaire: 2}, 0)
// Criteres supplementaires : 6 puis 0.
// Retablir le nom exporte Prix sur Gratuit pour satisfaire l'interface.''',
      documentTopics: [
        'https://go.dev/ref/spec#Interface_types',
        'go-tutorials-ba47db2c127345ac729c',
      ],
    ),
    FoundationTopic(
      id: 'channel-results',
      title: 'Recevoir les résultats de goroutines par un canal',
      language: 'Go',
      explanation:
          'Objectif : introduire la concurrence sans partager un compteur modifié par plusieurs tâches. go lance un appel dans une goroutine, une activité que le runtime Go peut faire avancer avec les autres. Un canal transporte des valeurs typées : make(chan int) crée ici un canal non tamponné. canal <- valeur envoie ; <-canal reçoit. Un envoi attend une réception correspondante. Seul main additionne les résultats, donc aucun travailleur ne modifie total. La concurrence autorise un avancement entrelacé ; elle ne promet ni ordre de fin ni gain de vitesse pour ce calcul minuscule.',
      example: r'''package main
import "fmt"
func doubler(valeur int, resultats chan int) {
    resultats <- valeur * 2
}
func main() {
    valeurs := []int{2, 0, 3}
    resultats := make(chan int)
    for _, valeur := range valeurs {
        go doubler(valeur, resultats)
    }
    total := 0
    for range valeurs {
        resultat := <-resultats
        fmt.Println("Recu", resultat)
        total += resultat
    }
    fmt.Println("Total", total)
}''',
      walkthrough:
          'Utilise un main.go autonome et go run . Le critère est de recevoir 4, 0 et 6 dans un ordre quelconque puis Total 10. Les arguments de chaque appel sont transmis lors du lancement. main reste vivant jusqu’aux trois réceptions ; lancer les goroutines sans attendre leurs résultats pourrait laisser main terminer trop tôt. La boucle reçoit exactement autant de fois qu’il y a d’envois. Aucun close n’est nécessaire pour ce contrat compté. Parcourir resultats avec range demanderait au contraire qu’un propriétaire le ferme lorsque tous les envois sont terminés.',
      task:
          'Essaie trois entrées, une seule entrée puis []int{}. Pour le cas vide, vérifie Total 0 sans réception. Dessine l’association entre chaque envoi et une réception. N’ajoute pas une réception supplémentaire : elle attendrait une valeur qui ne sera jamais envoyée. Ne fixe pas une attente sur l’ordre des lignes Recu.',
      question: 'Pourquoi seul main modifie-t-il total ?',
      answers: [
        'Pour empêcher toute concurrence',
        'Pour centraliser l’accumulation après réception sans écriture partagée',
        'Parce que le canal trie les valeurs',
      ],
      correct: 1,
      feedback:
          'Le canal transmet les résultats ; main les additionne. Il n’ordonne pas leur arrivée et ne transforme pas automatiquement une structure partagée en structure sûre.',
      solution: r'''// Remplacer seulement la ligne valeurs pour chaque essai :
valeurs := []int{2, 0, 3} // Total 10, ordre libre.
// valeurs := []int{5}   // Total 10, un seul resultat.
// valeurs := []int{}    // Total 0, aucune reception.
// Garder une seule declaration active et conserver for range valeurs.''',
      documentTopics: [
        'go-tutorials-ed8f882769054c0b937d',
        'go-tutorials-00e94fa41074148b15fc',
      ],
    ),
  ],
  'ruby': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Ruby',
      language: 'Ruby',
      explanation:
          'Ruby est un langage de programmation qui permet de décrire des actions avec un texte relativement proche d’une recette. Ce texte d’instructions forme un programme. Il sert à automatiser des tâches, construire des outils et développer des applications web. Le logiciel Ruby lit ce texte pour exécuter les instructions. Les données du langage sont des objets : chaque nombre ou texte possède des opérations que l’on peut lui demander. Nous commencerons simplement par afficher des messages, puis par calculer des points et organiser un inventaire. Tu apprendras le vocabulaire au moment de l’utiliser ; il n’est pas nécessaire de connaître les applications web pour découvrir Ruby.',
      example: r'''puts "Bonjour Ruby"''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis personnalise-le pour relever le défi. L’étape suivante montre comment lancer Ruby et conserver un fichier. Compare ton résultat à ta prédiction avant de répondre au quiz. '
          'puts est l’opération qui écrit une valeur puis termine la ligne. Le texte entre guillemets est une chaîne de caractères : les guillemets délimitent le message sans être affichés. Ruby permet ici d’omettre les parenthèses de l’appel, ce qui explique la forme très courte. Une seule instruction suffit pour obtenir Bonjour Ruby. Les espaces séparent le nom de l’opération de l’information transmise ; ils ne deviennent pas des caractères du message.',
      task:
          'Fais prononcer une formule d’accueil à un personnage de ton invention.',
      question: 'Que fait puts dans cet exemple ?',
      answers: [
        'Il crée un dossier',
        'Il compare des nombres',
        'Il affiche une valeur puis passe à la ligne',
      ],
      correct: 2,
      feedback:
          'puts écrit le message suivi d’un retour à la ligne. Les guillemets indiquent une valeur textuelle à transmettre.',
      documentTopics: [
        'ruby-manual: Calling Methods',
        'ruby-manual: class String',
        'professional_languages: Objets et expressions',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Ruby et lancer une recette',
      explanation:
          'Installe Ruby depuis la page ruby-lang.org/fr/downloads ; sous Windows, RubyInstaller fournit une installation guidée. Rouvre un terminal, une fenêtre dans laquelle on saisit des commandes pour l’ordinateur. ruby --version confirme que l’interpréteur est accessible. Crée un dossier atelier-ruby et un fichier bonjour.rb avec un éditeur de texte. L’extension .rb indique du code Ruby ; copie le premier exemple dans ce fichier et enregistre. Ouvre le terminal dans ce dossier puis lance ruby bonjour.rb. irb ouvre en complément un dialogue interactif pour essayer des expressions une à une ; nous garderons le fichier pour les recettes de plusieurs lignes.',
      example: r'''ruby --version
ruby bonjour.rb
irb
# Dans irb : 2 + 3, puis exit pour sortir.''',
      walkthrough:
          'La première ligne doit montrer la version de Ruby et la deuxième ton message. irb démarre un autre mode : son invite attend des instructions Ruby, pas les commandes du terminal précédent. Saisis 2 + 3 pour observer 5, puis exit pour revenir au terminal. Le # introduit ici une note, pas une commande à recopier. Pour chaque prochain exemple, remplace tout bonjour.rb, enregistre puis lance ruby bonjour.rb depuis son dossier. Si le fichier est introuvable, vérifie le dossier courant et son nom exact, notamment l’absence d’une extension .txt supplémentaire.',
      task:
          'Exécute ton message depuis le fichier, puis vérifie un petit calcul dans irb.',
      question: 'Quelle commande lance le fichier bonjour.rb ?',
      answers: ['ruby bonjour.rb', 'puts ruby', 'cd --version'],
      correct: 0,
      feedback:
          'ruby suivi du nom du fichier demande à l’interpréteur de lire ce programme. puts appartient au code Ruby, pas à la commande de lancement.',
      documentTopics: [
        'ruby-intro: Découvrir Ruby — environnement IRB',
        'ruby-manual: Calling Methods',
        'professional_languages: Gems, CLI et livraison',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Distinguer les nombres et les chaînes',
      language: 'Ruby',
      explanation:
          'Ruby manipule notamment des Integer pour les entiers, des Float pour les nombres à virgule et des String pour le texte. Dans le code, 2.5 utilise un point décimal ; "2.5" est une chaîne, pas un nombre. + additionne des nombres ou assemble des chaînes, selon les objets concernés. * multiplie des nombres et / les divise. La division de deux entiers reste entière : 7 / 2 donne 3. Avec 7.0, une valeur flottante, le résultat vaut 3.5. Les valeurs true et false représentent des décisions ; nil représente une absence. Afficher chaque résultat aide à relier les symboles à leur comportement.',
      example: r'''puts 3 + 4
puts "3" + "4"
puts 7 / 2
puts 7.0 / 2''',
      walkthrough:
          'Ruby calcule l’expression donnée à chaque puts. Les deux premières lignes affichent 7 puis 34 : la seconde assemble du texte. Les divisions affichent 3 puis 3.5, car 7.0 est un flottant. Chaque appel termine une ligne. Ajouter directement une chaîne et un entier n’est pas un raccourci universel pour formater un message ; garde pour l’instant des données du même genre dans une addition ou une concaténation.',
      task:
          'Compare 9 / 4 à 9.0 / 4 et assemble deux morceaux de la devise de ton personnage.',
      question: 'Quelle expression produit la chaîne 34 ?',
      answers: ['3 + 4', '"3" + "4"', '3 * 4'],
      correct: 1,
      feedback:
          'Les guillemets construisent deux chaînes que + concatène. Sans guillemets, les opérations portent sur des nombres.',
      documentTopics: [
        'ruby-manual: class Integer',
        'ruby-manual: class Float',
        'ruby-manual: class String',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Nommer une information et la réaffecter',
      language: 'Ruby',
      explanation:
          'Une variable locale est un nom associé à une valeur dans une zone du programme. Ruby crée cette association avec =, sans demander de type écrit avant le nom. Le type appartient à l’objet désigné. Une affectation suivante peut associer une autre valeur au même nom. La partie droite est calculée avant que l’association soit remplacée ; points = points + 2 utilise donc l’ancien score pour préparer le nouveau. Les noms de variables locales commencent habituellement par une minuscule et les mots se séparent avec un soulignement. Une valeur numérique déjà copiée dans un autre nom ne suit pas automatiquement les réaffectations.',
      example: r'''points = 3
avant = points
points = points + 2
nom_joueur = "Mina"
puts nom_joueur
puts avant
puts points''',
      walkthrough:
          'points commence à 3, puis avant reçoit cette même valeur entière. Le calcul suivant produit 5 et réaffecte points. avant conserve 3. Les trois affichages montrent donc Mina, 3 puis 5. nom_joueur sans guillemets consulte la variable ; "nom_joueur" afficherait les lettres de son nom. Le caractère _ fait partie du nom et permet de séparer ses mots. Il n’a pas ici le rôle d’un espace dans le message.',
      task:
          'Ajoute une variable bonus de valeur 4, fais-la participer au score et affiche le résultat.',
      question: 'Que vaut avant après la réaffectation de points ?',
      answers: ['5', 'nil', '3'],
      correct: 2,
      feedback:
          'avant garde l’entier 3. Réaffecter points à 5 ne réaffecte pas les autres variables.',
      documentTopics: ['ruby-manual: Local Variables and Methods'],
    ),
    FoundationTopic(
      id: 'string-interpolation',
      title: 'Insérer un score dans un message',
      language: 'Ruby',
      explanation:
          'Un nombre et un texte restent des objets de sortes différentes. Pour construire un message qui contient un score, une chaîne entre guillemets doubles peut intégrer une expression avec #{...}. Cette écriture s’appelle interpolation : Ruby calcule la petite expression et insère sa représentation textuelle à cet endroit. Le signe + peut ainsi rester réservé à notre addition numérique ou à l’assemblage de deux chaînes. La chaîne obtenue mémorise le texte construit à cet instant ; elle ne reste pas une formule qui se met à jour après chaque modification des variables. Pour un message actualisé, il faut construire une nouvelle chaîne après le changement.',
      example: r'''nom = "Mina"
points = 3
message = "#{nom} : #{points} points"
points = points + 2
puts message
puts "#{nom} : #{points} points"''',
      walkthrough:
          'Remplace bonjour.rb puis lance ruby bonjour.rb. Lors de la création de message, nom vaut Mina et points vaut 3 : le premier affichage donne Mina : 3 points. Le compteur devient ensuite 5, mais message contient déjà son ancien texte. La dernière ligne construit une autre chaîne à partir des valeurs courantes et affiche Mina : 5 points. Les accolades de #{...} entourent les expressions à insérer dans cette chaîne ; elles ne forment pas ici un Hash ni un bloc transmis à une méthode. Les guillemets doubles permettent cette interpolation.',
      task:
          'Ajoute un gain de 4 avant le dernier puts : le premier message doit garder 3 et le dernier annoncer 9. Explique à quel moment chaque chaîne a été construite.',
      question: 'Pourquoi message affiche-t-il encore 3 après l’ajout de 2 ?',
      answers: [
        'L’interpolation a construit ce texte avant la modification',
        'puts remet toujours points à sa première valeur',
        'Une interpolation empêche toute réaffectation des variables',
      ],
      correct: 0,
      feedback:
          'La chaîne contient le résultat textuel de l’interpolation au moment de sa création. La variable points peut ensuite changer sans réécrire ce texte.',
      documentTopics: ['ruby-manual-e386d369f006c032a698'],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir avec if, else et end',
      language: 'Ruby',
      explanation:
          'Une comparaison comme points >= 5 pose une question et produit true ou false. if exécute les instructions qui suivent lorsque sa condition est vraie ; else décrit l’autre chemin et end termine la décision. Les espaces d’indentation rendent les blocs lisibles, mais le mot end les ferme réellement. Ruby considère seulement false et nil comme faux dans un test. Zéro et une chaîne vide sont vrais : il faut donc comparer explicitement un score au seuil voulu. == teste une égalité tandis que = affecte une valeur. Ces différences évitent qu’une porte s’ouvre simplement parce qu’un score existe.',
      example: r'''points = 0
if points >= 5
  puts "Porte ouverte"
else
  puts "Il faut cinq points"
end
puts "Tour termine"''',
      walkthrough:
          'Le test compare zéro à cinq et donne false. Ruby saute le premier affichage, exécute celui de else puis atteint end. La dernière ligne affiche Tour termine dans tous les cas. Si nous écrivions seulement if points, zéro serait considéré comme vrai en Ruby ; cela ne représenterait pas la même règle. Les guillemets délimitent les messages et >= exprime précisément le seuil, sans changer la valeur de points.',
      task:
          'Teste le score 4, 5 et 6 : attends Il faut cinq points, puis Porte ouverte pour les deux suivants. Remplace ensuite uniquement le test points >= 5 par 0 et relance le fichier : Porte ouverte confirme que zéro est vrai dans une condition Ruby.',
      question: 'Quelle valeur est considérée comme fausse dans un test Ruby ?',
      answers: ['nil', '0', 'Une chaîne vide'],
      correct: 0,
      feedback:
          'nil et false sont les deux valeurs fausses. Le nombre 0 et le texte vide restent vrais dans les conditions Ruby.',
      documentTopics: [
        'ruby-manual: if Expression',
        'professional_languages: Objets et expressions',
      ],
    ),
    FoundationTopic(
      id: 'loops',
      title: 'Répéter avec un compteur et while',
      language: 'Ruby',
      explanation:
          'Une boucle répète des instructions au lieu de les recopier. while vérifie une condition avant chaque passage ; tant qu’elle est vraie, Ruby exécute le corps terminé par end. Un compteur conserve le numéro du tour et doit progresser pour que le test devienne faux. Le signe < demande si une valeur est strictement inférieure à une autre. compteur = compteur + 1 lit la valeur actuelle puis la remplace par la suivante. Cette première répétition utilise seulement les nombres, les variables et les comparaisons déjà vus. Nous pourrons ensuite parcourir ou transformer les éléments d’un tableau.',
      example: r'''tour = 0
while tour < 3
  puts tour
  tour = tour + 1
end
puts "Fin"''',
      walkthrough:
          'tour commence à zéro. Le test 0 < 3 est vrai : le corps affiche 0 puis fait passer tour à 1. Les passages suivants affichent 1 puis 2. Avec tour égal à 3, le test devient faux avant l’affichage ; la boucle s’arrête et Fin apparaît une seule fois. Si tour commençait à 3, aucun passage n’aurait lieu. Sans l’augmentation du compteur, le test resterait vrai et la répétition ne s’arrêterait plus. Garde cette progression dans le corps pendant tes essais.',
      task:
          'Fais afficher 0 à 4 en changeant la borne, puis initialise tour à cette borne pour vérifier le cas sans passage.',
      question: 'Quelles valeurs le corps affiche-t-il dans cet exemple ?',
      answers: ['0, 1, 2 et 3', '0, 1 et 2', 'Seulement 3'],
      correct: 1,
      feedback:
          'Le test est effectué avant chaque passage et exclut 3. Le corps affiche donc 0, 1 et 2, puis le programme affiche Fin après la boucle.',
      documentTopics: ['ruby-manual-c3654e244f658a317bb9'],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Lire un tableau avant de lui transmettre un bloc',
      language: 'Ruby',
      explanation:
          'Un Array est un tableau : plusieurs valeurs regroupées dans un ordre. Les crochets entourent ses éléments et les virgules les séparent. Les crochets après le nom lisent une position dont le premier indice vaut 0. Une méthode est une opération nommée que l’on demande à un objet. length indique le nombre d’éléments et la méthode push en ajoute un à la fin. Le point choisit une méthode de cet objet et les parenthèses contiennent les valeurs transmises. p affiche une représentation du tableau avec crochets et guillemets, ce qui aide à examiner son contenu. Nous manipulerons d’abord un seul tableau ; une transformation avec un bloc viendra ensuite.',
      example: r'''objets = ["cle", "carte"]
puts objets[0]
objets.push("lampe")
puts objets.length
p objets''',
      walkthrough:
          'La première lecture affiche cle. push ajoute lampe après carte et length vaut alors 3. Le dernier p montre ["cle", "carte", "lampe"]. Les positions présentes sont 0, 1 et 2 ; la lecture objets[3] donnerait nil car il n’y a pas de quatrième élément. [] est un tableau vide dont length vaut zéro. p convient à son inspection, alors que puts appliqué au tableau afficherait les éléments sur des lignes séparées.',
      task:
          'Ajoute une corde, prédis sa position et la longueur, puis affiche le tableau entier avec p.',
      question: 'Quelle est la longueur du tableau après push("lampe") ?',
      answers: ['3', '2', '0'],
      correct: 0,
      feedback:
          'Deux éléments initiaux plus un ajout donnent trois éléments. La longueur vaut 3 et le dernier indice présent vaut 2.',
      documentTopics: ['ruby-manual-5934217770a24d50c031'],
    ),
    FoundationTopic(
      id: 'each-block',
      title: 'Réaliser une action pour chaque élément avec each',
      language: 'Ruby',
      explanation:
          'Le while utilisait un compteur pour répéter des actions. Avec un tableau, each fournit directement chaque élément à un bloc, un groupe d’instructions transmis à une méthode. Le point choisit each sur le tableau ; do ouvre le bloc et end le ferme. Les barres |...| donnent un nom à l’élément courant, sans déclarer une nouvelle méthode avec def. Une variable total créée avant le bloc conserve la somme d’un passage au suivant. Le nom nombre reçoit un élément, pas son indice. Cette première utilisation d’un bloc réalise des actions ; la prochaine étape utilisera map pour construire un tableau de résultats.',
      example: r'''recompenses = [2, 4, 6]
total = 0
recompenses.each do |nombre|
  total = total + nombre
  puts nombre
end
puts "Total : #{total}"
p recompenses''',
      walkthrough:
          'each transmet 2, 4 puis 6 au paramètre nombre. Le bloc ajoute chaque valeur à total : celui-ci devient 2, 6 puis 12. Les premiers puts montrent 2, 4 et 6 sur trois lignes. Le message placé après end annonce Total : 12 une seule fois. p montre ensuite [2, 4, 6] : le tableau n’a pas été modifié par ces lectures et par la mise à jour du total. Avec recompenses = [], le bloc ne serait jamais appelé et les deux dernières sorties seraient Total : 0 et []. L’accumulateur ne doit pas être remis à zéro dans le bloc.',
      task:
          'Ajoute une récompense de 8 : le total attendu est 20. Essaie ensuite [] et vérifie Total : 0 sans affichage d’élément.',
      question: 'Quelle valeur each transmet-il à nombre au deuxième passage ?',
      answers: ['L’indice 1', 'L’élément 4', 'Le tableau [2, 4, 6] entier'],
      correct: 1,
      feedback:
          'each transmet les éléments dans leur ordre. Au deuxième passage, nombre vaut 4 ; une méthode comme each_index transmettrait plutôt les indices.',
      documentTopics: [
        'ruby-manual-6af0138e62c6298dd6d1',
        'ruby-manual-bd43509e3f1c302041d5',
      ],
    ),
    FoundationTopic(
      id: 'arrays-blocks',
      title: 'Transformer un tableau avec un bloc',
      language: 'Ruby',
      explanation:
          'Un Array est un tableau : une collection ordonnée dont les valeurs sont entourées de crochets et séparées par des virgules. Le premier indice vaut 0. Un bloc est un petit groupe d’instructions transmis à une méthode pour qu’elle l’utilise. La méthode map crée un nouveau tableau en appliquant le bloc à chaque élément. Les accolades entourent ce bloc ; les barres verticales nomment son paramètre courant. Le point choisit une méthode de l’objet tableau. Cette forme permet par exemple de doubler une série de récompenses sans recopier une multiplication pour chaque valeur et sans modifier le tableau d’origine.',
      example: r'''recompenses = [1, 2, 3]
doubles = recompenses.map { |nombre| nombre * 2 }
p recompenses
p doubles''',
      walkthrough:
          'recompenses est un tableau de trois entiers. map transmet successivement 1, 2 puis 3 au nom nombre, écrit entre | et |. Le résultat de nombre * 2 devient chaque élément du nouveau tableau : 2, 4 et 6. p affiche une représentation lisible de l’objet, ici avec crochets et virgules, contrairement à puts sur un tableau qui affiche ses éléments séparément. recompenses garde [1, 2, 3], tandis que doubles reçoit la transformation.',
      task:
          'Transforme le bloc pour ajouter 10 à chaque récompense, puis compare les deux tableaux avec p.',
      question: 'Que contient doubles après cette transformation ?',
      answers: ['[1, 2, 3]', '[2, 4, 6]', '[6]'],
      correct: 1,
      feedback:
          'map garde un résultat par élément. Le bloc multiplie chaque entier par deux et forme [2, 4, 6].',
      documentTopics: [
        'ruby-manual: class Array',
        'ruby-manual: Block Argument',
        'ruby-manual: Methods for Iterating',
        'foundation_courses: Transformer une collection',
      ],
    ),
    FoundationTopic(
      id: 'hashes',
      title: 'Associer des clés à des valeurs',
      language: 'Ruby',
      explanation:
          'Un Hash associe des clés à des valeurs. Il convient à des informations nommées comme le nom d’un joueur et son score. Les accolades construisent le Hash ; la forme nom: "Mina" crée ici une clé symbole :nom. Un symbole est une petite valeur utilisée comme identifiant, distincte d’une chaîne de caractères. Pour lire une valeur, indique sa clé entre crochets. Il faut utiliser la clé réellement présente : :nom et "nom" ne sont pas identiques. Une affectation avec la même clé remplace sa valeur. Tu peux donc regrouper les données d’un profil tout en gardant des accès qui expliquent leur sens.',
      example: r'''profil = { nom: "Mina", points: 3 }
profil[:points] = profil[:points] + 2
puts profil[:nom]
puts profil[:points]
p profil["points"]''',
      walkthrough:
          'Le Hash contient deux clés symboles. profil[:points] lit d’abord 3 ; le calcul ajoute 2 puis remplace la valeur de cette même clé par 5. Les sorties suivantes montrent Mina et 5. La dernière recherche utilise une chaîne "points" au lieu du symbole :points. Cette clé est absente, donc la lecture produit nil, visible grâce à p. Le deux-points après un nom dans l’initialisation et avant un nom dans l’accès sont deux écritures liées aux symboles.',
      task:
          'Ajoute une clé symbole :ville, affiche sa valeur puis compare avec une recherche utilisant "ville".',
      question: 'Quelle clé lit le score réellement stocké dans ce Hash ?',
      answers: ['0', '"points"', ':points'],
      correct: 2,
      feedback:
          'L’initialisation points: 3 a créé la clé symbole :points. La chaîne "points" est une clé différente, absente ici.',
      documentTopics: [
        'ruby-manual: class Hash',
        'ruby-manual: class String',
        'professional_languages: Hash et texte',
      ],
    ),
    FoundationTopic(
      id: 'methods',
      title: 'Définir une méthode qui rend un résultat',
      language: 'Ruby',
      explanation:
          'Une méthode est une recette nommée que le programme peut appeler plusieurs fois. def commence sa définition et end ferme son corps. Les paramètres entre parenthèses nomment les données reçues ; les valeurs concrètes transmises par un appel sont ses arguments. Ruby renvoie par défaut la dernière expression évaluée dans le corps. Le mot return peut rendre ce résultat explicitement ou quitter la méthode plus tôt. Un affichage avec puts ne joue pas le même rôle : il écrit un message et renvoie nil. Pour conserver un calcul utilisable par une autre instruction, laisse la recette rendre sa valeur puis affiche-la séparément.',
      example: r'''def doubler(nombre)
  nombre * 2
end
resultat = doubler(6)
puts resultat
puts doubler(4) + 1''',
      walkthrough:
          'La définition prépare doubler sans exécuter encore la multiplication. L’appel doubler(6) donne 6 au paramètre local nombre. La dernière expression calcule 12 et devient le résultat, même sans return écrit. resultat conserve 12 puis puts l’affiche. La dernière ligne appelle de nouveau la méthode avec 4 : elle reçoit 8, ajoute 1 puis affiche 9. Le paramètre d’un appel ne remplace pas celui d’un autre ; chaque utilisation applique la même recette à son entrée.',
      task:
          'Crée une méthode tripler avec la même forme et utilise deux de ses résultats dans une addition.',
      question: 'Quel résultat rend doubler(6) dans cette définition ?',
      answers: [
        '12',
        'nil parce que return n’est pas écrit',
        'Le texte nombre * 2',
      ],
      correct: 0,
      feedback:
          'Ruby rend la dernière expression du corps. nombre * 2 vaut donc 12 ; return n’est pas obligatoire dans cette forme simple.',
      documentTopics: [
        'ruby-manual: Methods',
        'ruby-manual: Return Values',
        'ruby-manual: Arguments',
      ],
    ),
    FoundationTopic(
      id: 'instances',
      title: 'Créer des objets avec leur propre état',
      language: 'Ruby',
      explanation:
          'Une classe décrit une sorte d’objet ; une instance est un objet concret créé avec new. class Compteur définit ici cette description. Ruby appelle initialize au moment de la création et lui transmet les arguments de new. Un nom commençant par @ désigne une variable d’instance : chaque objet garde son propre @points. Les méthodes définies entre class et end agissent sur l’objet placé avant le point lors de l’appel. Nous écrivons un lecteur points pour renvoyer la quantité ; ce nom de méthode et la variable @points ont des rôles distincts.',
      example: r'''class Compteur
  def initialize(depart)
    @points = depart
  end

  def ajouter
    @points = @points + 1
  end

  def points
    @points
  end
end

premier = Compteur.new(3)
second = Compteur.new(3)
premier.ajouter
puts premier.points
puts second.points''',
      walkthrough:
          'Remplace bonjour.rb puis lance ruby bonjour.rb. Les deux new créent deux objets différents. Chaque initialize reçoit 3 pour son propre @points. premier.ajouter modifie le premier objet ; les sorties attendues sont 4 puis 3. La méthode points rend sa dernière expression, @points, comme les méthodes déjà apprises. Si tu remplaçais second = Compteur.new(3) par second = premier, les deux noms désigneraient le même objet et les deux lectures montreraient 4.',
      task:
          'Appelle second.ajouter deux fois avant les lectures : attends 4 puis 5. Essaie ensuite la variante second = premier, sans ces deux appels supplémentaires, pour observer le partage ; rétablis les deux créations à la fin.',
      question: 'Quand initialize est-elle appelée dans cet exemple ?',
      answers: [
        'À chaque lecture de points',
        'Une seule fois pour toutes les instances du programme',
        'Lors de chaque création avec Compteur.new',
      ],
      correct: 2,
      feedback:
          'new construit un nouvel objet puis appelle son initialize avec les arguments. Les deux créations initialisent donc deux états distincts.',
      documentTopics: [
        'ruby-manual-cb7d7a2ff1f58b0c66d8',
        'https://docs.ruby-lang.org/en/3.4/Class.html#method-i-new',
      ],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Annoncer un refus et le traiter avec rescue',
      language: 'Ruby',
      explanation:
          'Une exception signale qu’une opération ne peut pas se terminer normalement. raise ArgumentError, "message" annonce ici qu’un argument ne respecte pas le contrat de notre méthode. begin entoure le code surveillé ; rescue ArgumentError traite ce type d’échec. Si une exception est levée, le calcul restant dans la méthode est abandonné et l’appel rejoint le rescue correspondant. Le programme peut ensuite continuer après end. Nous refusons une quantité négative, plutôt que de la transformer silencieusement en zéro. Une quantité nulle est au contraire un cas valide dont le résultat doit rester zéro.',
      example: r'''def prix(quantite)
  if quantite < 0
    raise ArgumentError, "Quantite negative"
  end
  quantite * 4
end

[3, 0, -1].each do |quantite|
  begin
    puts prix(quantite)
  rescue ArgumentError => erreur
    puts erreur.message
  end
end
puts "Fin"''',
      walkthrough:
          'Lance ce bonjour.rb complet. Les quantités 3 et 0 donnent 12 puis 0. Avec -1, raise interrompt prix avant la multiplication ; rescue reçoit l’objet d’erreur dans erreur grâce à => et message en lit le texte. Quantite negative est affiché, puis le programme affiche Fin. Le gestionnaire ne relance pas automatiquement prix. Une autre sorte d’exception ne serait pas masquée par ce rescue ciblé.',
      task:
          'Teste [1, -2, 2] : attends 4, Quantite negative, 8 puis Fin. Déplace provisoirement puts "Apres calcul" juste après puts prix(quantite) dans begin pour voir que cette ligne est sautée uniquement au tour refusé.',
      question:
          'Quel résultat produit prix(-1) avant son traitement par rescue ?',
      answers: [
        'Une exception ArgumentError',
        'Le nombre zéro',
        'Une répétition automatique jusqu’à réussite',
      ],
      correct: 0,
      feedback:
          'La méthode lève une exception avant de calculer. rescue décide ici de montrer son message puis de laisser continuer le parcours.',
      documentTopics: [
        'ruby-manual-8015457d6474c96a906e',
        'ruby-manual-859d42c885fc15368b94',
      ],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Lire un fichier en séparant contenu et échec',
      language: 'Ruby',
      explanation:
          'File représente l’accès aux fichiers. File.read ouvre le chemin demandé, lit son contenu puis ferme cet accès. Le chemin "notes-atelier.txt" part du dossier courant du terminal. encoding: "UTF-8" est un argument nommé qui indique l’encodage du texte. La méthode renvoie une chaîne ; print l’affiche sans ajouter de retour à la ligne. Un problème du système, comme un fichier absent ou un accès refusé, lève une exception SystemCallError ou un de ses types plus précis, pris en charge par ce rescue. Cet exercice lit un petit fichier préparé avec l’éditeur ; il n’écrit pas à ta place une sauvegarde.',
      example: r'''begin
  contenu = File.read("notes-atelier.txt", encoding: "UTF-8")
  print contenu
rescue SystemCallError
  puts "Lecture impossible"
end''',
      walkthrough:
          'Crée notes-atelier.txt dans le même dossier de travail que ton lancement de ruby bonjour.rb. Écris Carte trouvee suivi d’un retour à la ligne et enregistre en UTF-8. Le résultat attendu reproduit cette ligne. Si tu lances depuis un autre dossier, le chemin relatif change de base même si bonjour.rb est ailleurs. Avec un fichier vide, la lecture fournit une chaîne vide et print n’affiche rien. Avec un nom absent, le rescue affiche Lecture impossible. read charge tout ce contenu en mémoire ; ne lui confie pas un fichier immense pour cet atelier.',
      task:
          'Compare successivement le fichier d’une ligne, le fichier vide et un nom absent choisi dans le programme. Prédis la sortie avant chaque lancement, puis rétablis la lecture du fichier d’une ligne.',
      question:
          'Pourquoi un fichier vide ne doit-il pas être confondu avec un fichier absent ?',
      answers: [
        'File.read invente une ligne si le fichier est vide',
        'La lecture vide réussit ; l’absence provoque un échec d’accès',
        'Le dossier courant ne compte que pour les fichiers vides',
      ],
      correct: 1,
      feedback:
          'Un contenu de longueur nulle est un résultat valide. Le chemin absent provoque une exception ; la quantité de texte n’est pas à elle seule un indicateur d’erreur.',
      documentTopics: [
        'ruby-manual-2bd05aa293565b50ecd4',
        'https://docs.ruby-lang.org/en/3.4/IO.html#method-c-read',
      ],
    ),
    FoundationTopic(
      id: 'nested-object-copy',
      title: 'Repérer le tableau partagé par deux objets',
      language: 'Ruby',
      explanation:
          'Objectif : vérifier concrètement la limite d’une copie superficielle. dup crée un nouvel objet, mais ne duplique pas récursivement les objets contenus dans ses variables d’instance. Un Sac copié peut donc partager son tableau avec l’original. attr_reader rend ce tableau accessible sans fournir de méthode pour remplacer la variable ; cela n’interdit pas de modifier le tableau lui-même. Nous comparons cette copie à un nouveau Sac construit avec un tableau dupliqué. Les éléments sont des chaînes : leur modification en place resterait partagée, car dupliquer le tableau ne duplique pas ses éléments.',
      example: r'''class Sac
  attr_reader :objets
  def initialize(objets)
    @objets = objets
  end
end

original = Sac.new(["cle"])
partage = original.dup
isole = Sac.new(original.objets.dup)
partage.objets << "carte"
isole.objets << "lampe"
p original.objets
p partage.objets
p isole.objets
puts original.objets.equal?(partage.objets)
puts original.objets.equal?(isole.objets)''',
      walkthrough:
          'Avec Ruby 3.4, enregistre bonjour.rb et lance ruby bonjour.rb. p affiche une représentation avec crochets. Les deux premiers tableaux doivent contenir cle et carte ; le troisième cle et lampe. equal? compare l’identité : true puis false sont les critères. << ajoute un élément au tableau ; cela ne réaffecte pas @objets. Écrire original.dup ne crée donc pas une indépendance suffisante pour ce contrat. La copie explicite convient ici aux ajouts ou remplacements d’éléments, pas à une modification en place de leurs chaînes.',
      task:
          'Remplace ensuite isole.objets[0] par "corde" et vérifie que l’original garde "cle". Dans un essai séparé, repars du modèle et applique isole.objets[0].upcase! : constate que la chaîne partagée change aussi dans l’original. Pour ces seules chaînes, fabrique enfin un tableau dont chaque chaîne est dupliquée.',
      question: 'Que copie original.dup dans cet exemple ?',
      answers: [
        'L’objet Sac avec les mêmes références internes',
        'Tout le graphe d’objets récursivement',
        'Aucun objet : original et partage sont identiques',
      ],
      correct: 0,
      feedback:
          'Le Sac est nouveau, le tableau reste partagé. La profondeur de copie doit correspondre aux mutations que le contrat autorise.',
      solution: r'''# Remplacer la construction de isole :
isole = Sac.new(original.objets.map { |objet| objet.dup })
# map fabrique un nouveau tableau avec le resultat du bloc pour chaque element.
# Les chaines de cet exemple sont maintenant distinctes.
# isole.objets[0].upcase! ne doit plus modifier original.objets[0].
# Ce code n'est pas une copie profonde universelle de structures quelconques.''',
      documentTopics: [
        'https://docs.ruby-lang.org/en/3.4/Object.html#method-i-dup',
      ],
    ),
    FoundationTopic(
      id: 'file-block-write',
      title: 'Choisir le mode d’écriture et fermer avec un bloc',
      language: 'Ruby',
      explanation:
          'Objectif : étendre File.read à une écriture choisie et à une durée d’ouverture délimitée. File.open avec un bloc transmet le fichier au paramètre fichier et ferme l’accès en sortant du bloc, y compris par exception. Le mode "w:UTF-8" crée ou tronque dès l’ouverture ; "a:UTF-8" crée ou ajoute à la fin. "r:UTF-8" lit sans écrire. Le bloc ne rend pas le mode w moins destructif : utilise uniquement notes-bloc-atelier.txt dans un dossier d’essai. Une panne d’accès reste un échec, traité par rescue SystemCallError.',
      example: r'''begin
  File.open("notes-bloc-atelier.txt", "w:UTF-8") do |fichier|
    fichier.puts "Carte trouvee"
  end
  File.open("notes-bloc-atelier.txt", "a:UTF-8") do |fichier|
    fichier.puts "Lampe trouvee"
  end
  File.open("notes-bloc-atelier.txt", "r:UTF-8") do |fichier|
    print fichier.read
  end
rescue SystemCallError => erreur
  puts "Acces impossible : #{erreur.message}"
end''',
      walkthrough:
          'Lance ce fichier avec Ruby 3.4 dans le dossier d’atelier. Le premier bloc remplace le contenu ; le second ajoute une ligne ; le troisième doit lire les deux lignes. puts écrit le retour à la ligne. Relancer le programme complet doit encore produire deux lignes, car w recommence le fichier. En revanche, ne garder que le bloc a ajouterait une ligne à chaque lancement. L’interpolation de l’erreur réutilise la syntaxe connue ; la fermeture de l’accès et la préservation des données sont deux propriétés distinctes.',
      task:
          'Vérifie le remplacement après deux lancements, puis retire le premier bloc et vérifie l’ajout. Pour l’absence, conserve uniquement la lecture et utilise un autre nom effectivement absent. Explique ce que ferait le même nom absent avec le mode a au lieu de r. Conserve le diagnostic réel.',
      question: 'Quand le mode w peut-il effacer l’ancien contenu ?',
      answers: [
        'Seulement après la fermeture',
        'Dès l’ouverture réussie',
        'Jamais dans un bloc',
      ],
      correct: 1,
      feedback:
          'Le bloc garantit une fermeture, pas une sauvegarde de l’ancienne version. Le choix du mode doit précéder l’ouverture.',
      solution: r'''# Variante d'ajout : garder seulement ce bloc pour ecrire.
File.open("notes-bloc-atelier.txt", "a:UTF-8") do |fichier|
  fichier.puts "Lampe trouvee"
end
# La lecture r d'un nom absent doit echouer.
# Le mode a du meme nom peut creer un fichier : ce serait un autre contrat.
# Pour retrouver deux lignes fixes, retablir les trois blocs de l'exemple.''',
      documentTopics: [
        'https://docs.ruby-lang.org/en/3.4/File.html#class-File-label-Access+Modes',
        'https://docs.ruby-lang.org/en/3.4/File.html#method-c-open',
      ],
    ),
    FoundationTopic(
      id: 'minitest-contracts',
      title: 'Vérifier un contrat Ruby avec Minitest',
      language: 'Ruby',
      explanation:
          'Objectif : obtenir des tests nommés et un rapport de régression. Minitest est une gem, c’est-à-dire une bibliothèque installable pour Ruby. Pour cet atelier Ruby 3.4, installe si nécessaire gem install minitest -v 5.25.4 puis relève ruby -v. require charge la bibliothèque ; gem choisit ici explicitement sa version. La classe hérite de Minitest::Test ; les méthodes test_ sont découvertes. assert_equal compare attendu et obtenu. assert_raises surveille un bloc dont l’appel doit lever l’exception annoncée. Une exception attendue est ainsi une réussite du test, et non un échec ignoré.',
      example: r'''gem "minitest", "5.25.4"
require "minitest/autorun"

def prix(quantite)
  raise ArgumentError, "Quantite negative" if quantite < 0
  quantite * 4
end

class TestPrix < Minitest::Test
  def test_courant
    assert_equal 12, prix(3)
  end
  def test_zero
    assert_equal 0, prix(0)
  end
  def test_refus
    assert_raises(ArgumentError) { prix(-1) }
  end
end''',
      walkthrough:
          'Enregistre test_prix.rb et lance ruby test_prix.rb. autorun déclenche le lanceur en fin de programme ; ne recopie pas un appel manuel à chaque test. Le rapport doit découvrir trois tests et indiquer leurs issues. L’ordre peut changer ; ne l’utilise pas pour transmettre des données entre tests. La forme if après une instruction est un contrôle conditionnel Ruby : le raise n’a lieu que pour une quantité négative. Ces essais de calcul ne couvrent pas les pannes des fichiers de la leçon précédente.',
      task:
          'Provoque une régression en remplaçant quantite * 4 par quantite + 4, relance et conserve les échecs. Corrige puis ajoute le cas prix(1) attendu à 4. Pour une autre variante, remplace temporairement le refus négatif par zéro : test_refus doit signaler l’absence d’exception. Aucun rapport réussi n’est fourni comme résultat exécuté de ce lot.',
      question: 'Que doit faire prix(-1) pour satisfaire test_refus ?',
      answers: [
        'Lever ArgumentError',
        'Renvoyer une valeur quelconque',
        'Effacer le rapport',
      ],
      correct: 0,
      feedback:
          'Le test rend explicite la politique de refus. Retourner zéro masquerait le refus et ne satisferait pas cette attente.',
      solution: r'''# Dans TestPrix, ajouter :
def test_un
  assert_equal 4, prix(1)
end
# Dans prix, retablir le raise et la multiplication de l'exemple.
# Lancer ruby test_prix.rb et verifier quatre tests dans le rapport reel.''',
      documentTopics: [
        'https://raw.githubusercontent.com/minitest/minitest/v5.25.4/README.rdoc',
        'https://raw.githubusercontent.com/minitest/minitest/v5.25.4/lib/minitest/assertions.rb',
      ],
    ),
  ],
  'kotlin': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Kotlin',
      language: 'Kotlin',
      explanation:
          'Kotlin est un langage de programmation utilisé notamment pour les applications Android, les services et les outils. Un programme est un texte qui décrit des actions précises. Nous utiliserons Kotlin avec la machine virtuelle Java, un logiciel capable d’exécuter le résultat de sa compilation ; cette utilisation s’appelle Kotlin/JVM. Connaître Java n’est pas nécessaire pour commencer. Nous préparerons un programme qui affiche une phrase, puis apprendrons à représenter un prix, un nom et une décision. Le premier cadre à retenir est une fonction main, le point où le programme commence ses actions lorsqu’on le lance.',
      example: r'''fun main() {
    println("Bonjour Kotlin")
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis la sortie puis change le message pour relever le défi. L’étape suivante donne le terrain d’essai et les outils locaux. Compare le résultat à ta prédiction et utilise le quiz pour expliquer ton essai. '
          'fun annonce une fonction, c’est-à-dire un groupe d’instructions nommé. main est ici le point de départ. Les parenthèses vides indiquent que nous ne lui donnons pas de paramètre. Les accolades entourent ses instructions. println affiche le texte reçu entre parenthèses puis passe à la ligne. Les guillemets délimitent la chaîne Bonjour Kotlin, sans être affichés. Kotlin n’exige pas de point-virgule à la fin de ces lignes ; garde simplement leur organisation.',
      task:
          'Remplace la phrase par le message d’ouverture d’une boutique imaginaire.',
      question: 'Quel nom désigne le point de départ de ce programme ?',
      answers: ['println', 'Kotlin', 'main'],
      correct: 2,
      feedback:
          'main est la fonction de départ. println réalise ensuite l’affichage demandé dans son corps.',
      documentTopics: ['kotlin-manual: Hello world'],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Préparer Kotlin/JVM et lancer un fichier',
      explanation:
          'Pour un premier essai immédiat, ouvre play.kotlinlang.org, remplace le code par notre programme et utilise Run ; la sortie doit montrer le message. Pour travailler avec des fichiers, installe un JDK 21 puis le compilateur Kotlin/JVM proposé sur kotlinlang.org ; rends son dossier bin accessible dans le PATH, la liste des dossiers de commandes. Rouvre un terminal, une fenêtre où saisir des commandes, et vérifie les versions ci-dessous. Enregistre le programme dans Bonjour.kt avec un éditeur. Depuis son dossier, kotlinc compile le texte en un fichier JAR, un paquet contenant le programme et ici les éléments Kotlin nécessaires. java lance ensuite ce paquet.',
      example: r'''java -version
kotlinc -version
kotlinc Bonjour.kt -include-runtime -d bonjour.jar
java -jar bonjour.jar''',
      walkthrough:
          'Les premières commandes doivent afficher les versions de Java et Kotlin. Bonjour.kt est le fichier source. -include-runtime ajoute les éléments Kotlin utiles à l’exécution et -d donne le nom du résultat, bonjour.jar. java -jar lance ce résultat et doit afficher Bonjour Kotlin. Pour chaque prochain exemple, remplace tout Bonjour.kt, enregistre puis recompile. Ne lance le JAR que si cette compilation réussit : un ancien bonjour.jar peut rester après un échec. Les commandes vont dans le terminal, pas dans le fichier .kt. Le bouton Run du terrain d’essai en ligne permet les mêmes petits essais sans installation locale.',
      task:
          'Teste un message dans le terrain d’essai, puis conserve son code dans Bonjour.kt pour pouvoir le relancer.',
      question: 'Quel fichier contient le code que tu modifies ?',
      answers: ['Bonjour.kt', 'Le numéro de version', 'Le bouton Run'],
      correct: 0,
      feedback:
          'Bonjour.kt est le texte source. bonjour.jar est un résultat de compilation qu’il faut recréer après une modification.',
      documentTopics: [
        'kotlin-manual: Hello world',
        'kotlin-manual: Get started with Kotlin',
        'professional_languages: Build et interopérabilité JVM',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Reconnaître les valeurs et les calculs',
      language: 'Kotlin',
      explanation:
          'Kotlin distingue plusieurs types de données : Int pour des entiers, Double pour des valeurs à virgule, String pour du texte et Boolean pour true ou false. Dans le code, un nombre décimal s’écrit avec un point ; une chaîne se trouve entre guillemets doubles. Les signes +, -, * et / expriment les calculs habituels. Une division de deux entiers reste entière, donc 7 / 2 donne 3. Avec 7.0, la division peut donner 3.5. + assemble également du texte. Les parenthèses permettent de décider quelle partie d’une expression doit être calculée en premier.',
      example: r'''fun main() {
    println(7 / 2)
    println(7.0 / 2)
    println("Total : " + (3 + 4))
    println(true)
}''',
      walkthrough:
          'Les deux premières lignes affichent 3 puis 3.5. La présence d’un Double dans la seconde division permet la fraction. Dans l’expression suivante, les parenthèses calculent 3 + 4 avant la concaténation avec le texte. La sortie est Total : 7. true est une valeur booléenne, écrite sans guillemets. Chaque expression devient un argument de println ; l’opération de sortie affiche la valeur obtenue sans transformer les instructions suivantes.',
      task:
          'Compare 11 / 4 et 11.0 / 4 puis compose l’étiquette d’un achat de quatre objets à 3 euros.',
      question: 'Que vaut 7 / 2 avec ces deux Int ?',
      answers: ['3.5', '3', '4'],
      correct: 1,
      feedback:
          'La division entre entiers écarte la fraction. Utiliser une valeur flottante comme 7.0 change ce calcul.',
      documentTopics: [
        'kotlin-manual: Numbers',
        'kotlin-manual: Integer division',
        'kotlin-manual: Strings',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Choisir val ou var',
      language: 'Kotlin',
      explanation:
          'Une variable donne un nom à une valeur pour pouvoir la retrouver. Kotlin utilise val pour une liaison non réaffectable et var lorsqu’une autre valeur pourra remplacer la première. Le signe = se lit « reçoit ». Le compilateur peut déduire le type de la valeur initiale ; cela s’appelle l’inférence. On peut aussi l’écrire après le nom avec deux-points, comme points: Int. Le type reste cohérent lors des changements : une variable entière ne devient pas une chaîne par accident. val protège la liaison, mais ne rend pas automatiquement immuable le contenu d’un objet mutable ; nous distinguerons ces deux idées avec les collections.',
      example: r'''fun main() {
    val nom = "Mina"
    var points: Int = 3
    val avant = points
    points += 2
    println(nom)
    println(avant)
    println(points)
}''',
      walkthrough:
          'nom reçoit une chaîne et ne sera pas réaffecté. points est explicitement un Int mutable. avant prend sa valeur 3 à cet instant. += 2 signifie ajouter 2 à l’ancienne valeur et conserver le résultat, donc points devient 5. Les sorties sont Mina, 3 et 5. avant ne suit pas les changements du compteur. Si tu remplaçais nom par une autre chaîne avec =, Kotlin refuserait cette réaffectation d’un val.',
      task:
          'Ajoute un retrait de 1 point puis crée un val pour mémoriser le score final.',
      question: 'Quel nom peut être réaffecté dans cet exemple ?',
      answers: ['nom', 'avant', 'points'],
      correct: 2,
      feedback:
          'points est déclaré avec var. nom et avant utilisent val, qui interdit leur réaffectation.',
      documentTopics: [
        'kotlin-manual: Variables',
        'foundation_courses: Distinguer val et var',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un résultat avec if',
      language: 'Kotlin',
      explanation:
          'Une condition Kotlin doit fournir un Boolean. Les comparaisons comme points >= 5 produisent true ou false. if peut choisir un bloc d’instructions, mais aussi être une expression qui produit une valeur. Avec un else, les deux chemins proposent ici le texte à conserver dans message. Cette forme évite de déclarer un message puis de le modifier dans plusieurs endroits. Les parenthèses entourent le test ; les accolades servent lorsque le chemin contient plusieurs instructions. == teste l’égalité de contenu adaptée aux types usuels, tandis que = affecte une valeur. Commence par des tests proches du seuil pour vérifier la règle.',
      example: r'''fun main() {
    val points = 5
    val message = if (points >= 5) {
        "Porte ouverte"
    } else {
        "Encore un effort"
    }
    println(message)
}''',
      walkthrough:
          'Le test 5 >= 5 est vrai. Le bloc de if produit donc la chaîne Porte ouverte, que message reçoit. Le bloc else n’est pas évalué ici. println affiche ensuite la valeur choisie. Remarque l’absence de println dans les deux branches : elles produisent une valeur au lieu de l’afficher elles-mêmes. Les accolades délimitent les blocs et chaque dernière expression leur donne ici leur résultat. Avec 4 points, message recevrait l’autre chaîne.',
      task:
          'Crée un tarif de 2 euros pour un enfant et de 4 euros sinon, en utilisant if comme expression.',
      question: 'Quelle valeur reçoit message avec 5 points ?',
      answers: ['Porte ouverte', 'Encore un effort', 'true'],
      correct: 0,
      feedback:
          'La condition est vraie et la branche correspondante produit la chaîne Porte ouverte. Le booléen du test n’est pas le résultat du bloc.',
      documentTopics: [
        'kotlin-manual: if expressions',
        'professional_languages: Valeurs et expressions Kotlin',
      ],
    ),
    FoundationTopic(
      id: 'list-basics',
      title: 'Distinguer liste en lecture seule et liste mutable',
      language: 'Kotlin',
      explanation:
          'Une liste conserve plusieurs éléments dans un ordre. listOf crée une List en lecture seule ; mutableListOf crée une MutableList avec des opérations de modification. Le premier indice vaut 0 et size compte les éléments. Le point choisit cette propriété ou une opération comme add, appelée avec des parenthèses pour ajouter une valeur. Les crochets lisent une position et permettent son remplacement dans une liste mutable. val interdit de réaffecter le nom à une autre liste, mais autorise ces changements de contenu pour une MutableList. Les chevrons de List<String> décrivent le type de ses éléments. Une vue en lecture seule peut aussi observer une liste modifiée ailleurs.',
      example: r'''fun main() {
    val achats = mutableListOf("pain", "lait")
    val lecture: List<String> = achats
    achats.add("pommes")
    achats[0] = "riz"
    println(achats.size)
    println(achats[0])
    println(lecture)
}''',
      walkthrough:
          'Le programme compilé et lancé comme précédemment affiche 3, riz puis [riz, lait, pommes]. achats est un val, mais son objet MutableList permet add et le remplacement par indice. lecture reçoit une vue List du même objet : elle ne propose pas add, tout en montrant ses modifications. Cette affectation ne constitue donc pas une copie indépendante du contenu. Les positions présentes après l’ajout sont 0, 1 et 2 ; achats[3] serait hors limites. Pour essayer une liste vide, mutableListOf<String>() indique le type des éléments même lorsqu’aucune valeur initiale ne permet de le déduire.',
      task:
          'Ajoute "eau" par achats et vérifie que lecture la montre aussi et que size vaut 4. Puis teste une liste vide en ne gardant que sa création et println(achats.size), attendu à 0.',
      question: 'Pourquoi lecture montre-t-elle aussi riz et pommes ?',
      answers: [
        'val copie automatiquement la liste après chaque opération',
        'List autorise add sur toute référence',
        'lecture observe le même objet à travers une interface de lecture',
      ],
      correct: 2,
      feedback:
          'List limite les opérations accessibles par lecture ; elle ne transforme pas automatiquement la liste mutable en copie indépendante. val concerne la réaffectation du nom.',
      documentTopics: [
        'kotlin-manual-8304219f9d005ec6d173',
        'kotlin-manual-d82aa3cdce52947c0d3d',
      ],
    ),
    FoundationTopic(
      id: 'lists-loops',
      title: 'Parcourir une liste de courses',
      language: 'Kotlin',
      explanation:
          'Une liste regroupe plusieurs éléments dans un ordre. listOf construit une liste que cette référence permet de lire, sans lui offrir les opérations d’ajout d’une liste mutable. Les éléments sont séparés par des virgules et le premier indice vaut 0. La propriété size donne leur nombre. Une boucle for visite chaque élément en lui donnant un nom local au bloc. Elle convient à l’affichage d’une liste de courses ou à l’addition de plusieurs prix. Une collection en lecture seule ne garantit pas que tous les objets qu’elle contient sont immuables ; pour l’instant, nos éléments sont de simples chaînes.',
      example: r'''fun main() {
    val achats = listOf("pain", "lait", "pommes")
    println(achats[0])
    println(achats.size)
    for (achat in achats) {
        println(achat)
    }
}''',
      walkthrough:
          'listOf reçoit trois chaînes. achats[0] affiche pain et achats.size affiche 3. Le for se lit « pour chaque achat dans achats ». achat vaut successivement pain, lait puis pommes et le bloc l’affiche à chaque passage. La déclaration val empêche de remplacer achats par une autre liste. Le comportement en lecture seule provient ici de l’interface renvoyée par listOf ; val à lui seul n’interdirait pas les modifications d’une collection mutable.',
      task:
          'Ajoute un quatrième aliment dans listOf et vérifie la taille ainsi que son apparition dans le parcours.',
      question: 'Quelle propriété donne le nombre d’éléments de cette liste ?',
      answers: ['Le premier indice', 'size', 'println'],
      correct: 1,
      feedback:
          'size donne le nombre d’éléments. L’indice 0 désigne seulement le premier élément et println réalise l’affichage.',
      documentTopics: [
        'kotlin-manual: For loops',
        'professional_languages: Collections et séquences',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Décrire une fonction et ses paramètres',
      language: 'Kotlin',
      explanation:
          'Une fonction regroupe une recette réutilisable. fun annonce son nom ; les paramètres entre parenthèses nomment les entrées et indiquent leur type après deux-points. Le type après la parenthèse fermante décrit le résultat. Un appel transmet des valeurs concrètes, appelées arguments. return rend le résultat au code appelant et termine cet appel. La fonction peut se placer à côté de main dans le fichier : elle n’est exécutée que lorsqu’on l’appelle. Cette séparation permet de vérifier le calcul avec plusieurs entrées. Nous conservons volontairement le calcul et son affichage dans deux endroits distincts pour pouvoir réutiliser le résultat.',
      example: r'''fun doubler(nombre: Int): Int {
    return nombre * 2
}
fun main() {
    val resultat = doubler(6)
    println(resultat)
}''',
      walkthrough:
          'La première ligne déclare un paramètre nombre de type Int et un résultat Int. main appelle doubler(6), qui associe 6 au paramètre. Le corps calcule 12 puis return transmet cette valeur. resultat la conserve et println l’affiche. Les accolades de doubler et celles de main entourent deux corps distincts. Le nom nombre est local à l’appel. Écrire seulement la définition prépare une recette ; les parenthèses de l’appel sont nécessaires pour la déclencher.',
      task:
          'Ajoute une fonction addition avec deux paramètres Int et utilise-la pour additionner deux petits achats.',
      question: 'Que renvoie doubler(6) ?',
      answers: ['Le texte nombre * 2', '6', '12'],
      correct: 2,
      feedback:
          'Le paramètre reçoit 6, puis 6 × 2 produit 12, transmis par return à l’appelant.',
      documentTopics: ['kotlin-manual: Functions — Basic syntax overview'],
    ),
    FoundationTopic(
      id: 'nullability',
      title: 'Représenter un nom qui peut manquer',
      language: 'Kotlin',
      explanation:
          'Une information peut être absente, par exemple un nom non renseigné. Kotlin représente cette absence par null. String accepte une chaîne, tandis que String? accepte une chaîne ou null : le ? fait partie du contrat du type. Une propriété de chaîne comme length donne sa longueur, mais il ne faut pas la lire sur une absence. L’opérateur ?. effectue l’accès seulement si la valeur existe. L’opérateur ?: fournit ensuite un résultat de repli lorsque la partie gauche vaut null. Une chaîne vide reste une chaîne présente, distincte de null. Cette distinction prépare des programmes qui traitent les données manquantes explicitement.',
      example: r'''fun main() {
    val nom: String? = null
    val taille = nom?.length ?: 0
    println(taille)
}''',
      walkthrough:
          'nom est déclaré nullable grâce à String? et reçoit null. nom?.length évite l’accès à une propriété sur cette absence ; son résultat vaut null. ?: remplace alors ce résultat absent par 0, conservé dans taille et affiché. Avec "Mina", length vaudrait 4 et le repli ne servirait pas. Ces deux opérateurs traitent une absence précise ; ils ne suppriment ni les espaces d’une chaîne ni les autres erreurs possibles de son contenu.',
      task:
          'Essaie successivement null, "Mina" et "" puis explique pourquoi les deux derniers sont des textes présents.',
      question: 'Que vaut taille lorsque nom vaut null ?',
      answers: ['0', '4', 'La chaîne "null"'],
      correct: 0,
      feedback:
          'L’accès sûr donne null, puis l’opérateur Elvis ?: fournit le repli numérique 0.',
      documentTopics: [
        'kotlin-manual: Nullable types and non-nullable types',
        'kotlin-manual: Elvis operator',
      ],
    ),
    FoundationTopic(
      id: 'safe-number',
      title: 'Convertir un texte sans confondre zéro et échec',
      language: 'Kotlin',
      explanation:
          'Un texte reçu n’est pas encore un nombre. toIntOrNull tente de lire un entier et fournit un Int? : soit un entier représentable, soit null si le texte ne convient pas. Ce résultat utilise la nullabilité que nous venons d’apprendre. Le test nombre != null demande si une valeur existe. Pour notre val local stable, le compilateur comprend alors que nombre est un Int dans la branche vraie : cette précision s’appelle un smart cast. Nous pouvons y ajouter 1. La branche else traite l’échec sans lui attribuer un faux zéro. Le nombre zéro est une réussite possible, distincte d’une conversion refusée.',
      example: r'''fun main() {
    val texte = "12"
    val nombre = texte.toIntOrNull()
    if (nombre != null) {
        println(nombre + 1)
    } else {
        println("Nombre invalide")
    }
}''',
      walkthrough:
          'Le point appelle toIntOrNull sur texte, sans argument. "12" correspond à un entier : nombre contient 12, le test de différence != est vrai et le programme affiche 13. Avec "0", nombre contient réellement zéro et le même chemin affiche 1. Avec "dragon" ou "", la conversion fournit null et seul Nombre invalide apparaît. Un entier trop grand pour Int, comme "1000000000000", produit aussi null. Remplacer ce contrôle par nombre ?: 0 ferait perdre la distinction entre l’échec et un zéro reçu correctement ; notre branche la garde visible.',
      task:
          'Prédis puis teste "12", "0", "dragon" et "1000000000000". Les sorties attendues sont 13, 1 puis Nombre invalide pour les deux derniers essais.',
      question: 'Que représente le résultat de "0".toIntOrNull() ?',
      answers: [
        'Une valeur présente égale à zéro',
        'null, car zéro est faux en Kotlin',
        'La chaîne "0" inchangée',
      ],
      correct: 0,
      feedback:
          'Le texte représente un entier valide. La conversion fournit donc zéro ; null est réservé ici à une conversion impossible, y compris hors capacité de Int.',
      documentTopics: [
        'kotlin-manual-08dfb13222c0e4f598e4',
        'kotlin-manual-58d65c40ed12986e9bfb',
      ],
    ),
    FoundationTopic(
      id: 'lambdas-filter',
      title: 'Transmettre une règle avec une lambda',
      language: 'Kotlin',
      explanation:
          'Une lambda est une petite fonction écrite directement entre accolades, que l’on peut transmettre à une autre opération. Son paramètre précède la flèche -> et sa dernière expression donne le résultat. La fonction filter d’une liste utilise cette recette pour poser une question à chaque élément : true conserve l’élément, false l’écarte. Le résultat est une nouvelle liste qui garde l’ordre de la source, sans la modifier. Quand une lambda n’a qu’un paramètre et que son type est compris, Kotlin permet le nom implicite it. Nous comparerons d’abord la forme nommée à ce raccourci pour comprendre les filtres des prochaines leçons.',
      example: r'''fun main() {
    val nombres = listOf(1, 4, 2, 7)
    val grands = nombres.filter { nombre -> nombre > 3 }
    val memeRegle = nombres.filter { it > 3 }
    println(grands)
    println(memeRegle)
}''',
      walkthrough:
          'filter reçoit ici une lambda après le nom de la liste et le point. nombre est successivement 1, 4, 2 puis 7. Le test > 3 n’est vrai que pour 4 et 7, donc grands contient [4, 7]. La deuxième lambda utilise it à la place d’un paramètre nommé et produit le même résultat. -> sépare les paramètres du corps, alors que > est l’opérateur de comparaison à l’intérieur de ce corps. La liste source reste inchangée.',
      task:
          'Conserve les nombres inférieurs à 4 puis écris la même règle avec un paramètre nommé et avec it.',
      question: 'Que contient grands dans cet exemple ?',
      answers: ['[1, 2]', '[4, 7]', '[7, 4]'],
      correct: 1,
      feedback:
          'Seuls 4 et 7 satisfont nombre > 3. filter conserve leur ordre d’origine dans la nouvelle liste.',
      documentTopics: [
        'kotlin-manual: Filter a list',
        'kotlin-manual: Filter collections',
        'Kotlin Documentation: Higher-order functions and lambdas — Lambda expression syntax; it: implicit name of a single parameter',
      ],
    ),
    FoundationTopic(
      id: 'data-classes',
      title: 'Définir un modèle et copier ses données simples',
      language: 'Kotlin',
      explanation:
          'Une classe décrit des objets possédant des propriétés nommées. data class annonce une classe destinée à porter des données. Les paramètres val du constructeur deviennent ici des propriétés en lecture seule pour chaque objet. Appeler Profil("Mina", 3) construit une instance sans écrire new. Kotlin prépare un affichage lisible, une comparaison des propriétés du constructeur et une méthode copy. copy(points = 5) crée un autre objet en changeant cette propriété ; points = est ici un argument nommé, pas une réaffectation de l’ancien profil. Cette copie n’est pas profonde : une propriété contenant une liste mutable conserverait le partage de cette liste.',
      example: r'''data class Profil(val nom: String, val points: Int)

fun main() {
    val premier = Profil("Mina", 3)
    val second = premier.copy(points = 5)
    println(premier)
    println(second)
    println(premier == Profil("Mina", 3))
}''',
      walkthrough:
          'Remplace Bonjour.kt et suis la compilation puis le lancement du JAR après réussite. Les sorties attendues sont Profil(nom=Mina, points=3), Profil(nom=Mina, points=5) puis true. Le premier objet conserve ses valeurs ; copy en a créé un autre. == utilise ici la comparaison préparée pour les propriétés du constructeur de cette classe de données. Écrire premier.points = 8 serait refusé puisque points a été déclaré val. val sur la variable et val sur la propriété sont deux décisions distinctes, même si elles empêchent ici les deux réaffectations.',
      task:
          'Copie premier en changeant aussi nom = "Lina" et vérifie que le premier reste Mina avec 3 points. Essaie séparément une affectation à premier.points, relève le refus puis retire-la et recompile avant tout lancement.',
      question: 'Que produit premier.copy(points = 5) ?',
      answers: [
        'La modification directe de premier',
        'Une autre instance avec les propriétés choisies',
        'Une copie profonde garantie de tous les objets imbriqués',
      ],
      correct: 1,
      feedback:
          'copy construit une nouvelle instance ; il ne modifie pas premier. Ses propriétés qui référencent d’autres objets ne sont pas copiées récursivement.',
      documentTopics: [
        'kotlin-manual-7d0899b6ea56b17683f7',
        'kotlin-manual-1a271a46a83244730d2a',
      ],
    ),
    FoundationTopic(
      id: 'when-values',
      title: 'Choisir une valeur parmi plusieurs chemins',
      language: 'Kotlin',
      explanation:
          'when compare une valeur à plusieurs cas et choisit le premier cas correspondant. Chaque flèche -> relie une condition de cas à son résultat. Utilisé comme expression, when produit une valeur que l’on peut donner à une variable ou renvoyer depuis une fonction. else couvre les valeurs restantes : cette couverture est nécessaire ici pour que tout appel de la fonction fournisse un String. Une seule branche est utilisée ; le programme ne continue pas dans les branches suivantes. Ce mécanisme permet de nommer des états simples avant d’aborder les types qui limitent eux-mêmes les états possibles.',
      example: r'''fun message(code: Int): String {
    return when (code) {
        0 -> "En attente"
        1 -> "Pret"
        else -> "Code inconnu"
    }
}

fun main() {
    for (code in listOf(0, 1, 8)) {
        println(message(code))
    }
}''',
      walkthrough:
          'Les appels avec 0, 1 et 8 renvoient respectivement En attente, Pret et Code inconnu. return transmet le texte choisi, puis println l’affiche dans main. La fonction ne réalise pas elle-même d’affichage. Supprimer else laisserait des entiers comme 8 sans résultat et ce when utilisé comme expression ne serait plus accepté. Le code -1 n’est pas un indice de collection : c’est seulement une autre valeur entière à traiter par else.',
      task:
          'Ajoute un cas 2 -> "Termine" avant else et teste la liste listOf(2, -1, 0). Prédis les trois messages. Retire provisoirement else pour observer le diagnostic, puis rétablis-le et recompile.',
      question: 'À quoi sert else dans cette expression when sur un Int ?',
      answers: [
        'À répéter le cas précédent',
        'À transformer code en chaîne automatiquement',
        'À fournir un résultat pour les autres entiers',
      ],
      correct: 2,
      feedback:
          'when doit produire un texte pour chaque entier possible. else couvre les valeurs non mentionnées, sans exécuter les autres branches.',
      documentTopics: ['kotlin-manual-d21aa06a674160db35ea'],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Signaler un argument refusé et gérer son exception',
      language: 'Kotlin',
      explanation:
          'Une exception interrompt le chemin normal d’un appel. require(condition) vérifie un prérequis d’argument ; si la condition est fausse, il lève IllegalArgumentException. Le petit bloc après require fournit le message de cet échec : son dernier texte est le résultat du bloc. try surveille l’appel et catch reçoit une exception du type annoncé. La suite du try est sautée quand l’appel échoue ; le parcours peut continuer après le gestionnaire. Cette règle métier complète toIntOrNull : convertir un texte en entier ne garantit pas que cet entier soit une quantité autorisée.',
      example: r'''fun prix(quantite: Int): Int {
    require(quantite >= 0) { "Quantite negative" }
    return quantite * 4
}

fun main() {
    for (quantite in listOf(3, 0, -1)) {
        try {
            println(prix(quantite))
        } catch (erreur: IllegalArgumentException) {
            println(erreur.message)
        }
    }
    println("Fin")
}''',
      walkthrough:
          'Compile le fichier entier puis lance le nouveau JAR. Les sorties attendues sont 12, 0, Quantite negative et Fin. Le refus a lieu dans prix avant la multiplication ; le catch affiche le message de l’exception reçue. Le type après erreur: choisit les échecs traités. Le zéro reste valide. Un nom mal écrit reste une erreur de compilation : catch ne permet pas de lancer un source refusé. Les calculs restent ici de petite taille ; cette condition de signe ne vérifie pas les débordements de toutes les multiplications possibles.',
      task:
          'Teste listOf(-2, 1, 2) : attends le refus puis 4 et 8. Ajoute dans le try, après le calcul, println("Accepte") ; vérifie que cette ligne manque seulement au tour négatif.',
      question: 'Quand require provoque-t-il IllegalArgumentException ici ?',
      answers: [
        'Quand quantite >= 0 est faux',
        'À chaque appel, même valide',
        'Seulement si le compilateur refuse le fichier',
      ],
      correct: 0,
      feedback:
          'require vérifie ce prérequis pendant l’exécution. Une condition fausse lève l’exception avant le calcul ; une condition vraie laisse continuer la fonction.',
      documentTopics: [
        'kotlin-manual-dc2058a9dfbbbd2d0cbd',
        'kotlin-manual-2d238997f196f69aa477',
      ],
    ),
  ],
  'lua': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Lua',
      language: 'Lua',
      explanation:
          'Lua est un langage léger qui permet d’écrire des programmes, des textes d’instructions décrivant des actions. Ces programmes sont enregistrés dans des fichiers appelés scripts. Lua est souvent intégré à un autre logiciel, par exemple un jeu, pour y décrire des règles ou des comportements. Le logiciel qui l’intègre s’appelle l’hôte et peut fournir ses propres opérations. Lua fonctionne aussi seul avec un interpréteur, qui lit les scripts et réalise leurs actions. Nous commencerons avec ce Lua standard afin d’apprendre le langage lui-même. Un message, un calcul de points et un petit inventaire suffiront pour découvrir ses premières constructions sans avoir besoin d’un moteur de jeu.',
      example: r'''print("Bonjour Lua")''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis personnalise-le. L’étape suivante prépare un script et son interpréteur. Après un seul changement, relance le fichier, compare sa sortie à ta prédiction puis explique-la avec le quiz. '
          'print est une opération fournie par Lua standard pour afficher des informations. Les parenthèses entourent l’argument transmis, ici la chaîne de caractères entre guillemets. Le message final est Bonjour Lua et les guillemets n’en font pas partie. Une ligne suffit pour obtenir cette sortie. Aucun nom de joueur ni objet de jeu n’est nécessaire : ces informations viendraient éventuellement d’un hôte, alors que notre exemple reste utilisable avec l’interpréteur seul.',
      task: 'Fais annoncer une mission à un petit personnage imaginaire.',
      question: 'Que désigne un hôte pour un script Lua ?',
      answers: [
        'Une variable numérique',
        'Le logiciel qui intègre et exécute Lua',
        'Le premier indice d’une table',
      ],
      correct: 1,
      feedback:
          'Un hôte embarque Lua et peut ajouter des fonctions. Le langage standard ne contient pas automatiquement les opérations spécifiques de chaque moteur.',
      documentTopics: [
        'lua-manual: 1 – Introduction',
        'lua-manual: 7 – Lua Standalone',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Lua 5.4 et lancer un script',
      explanation:
          'Utilise Lua 5.4 pour ces exemples. Sur Ubuntu, y compris dans un terminal WSL sous Windows, la commande d’installation ci-dessous fournit l’interpréteur ; WSL est un environnement Linux intégré à Windows. Sur un autre système, installe une distribution Lua 5.4 proposée depuis lua.org/start.html et vérifie son nom de commande, souvent lua ou lua5.4. Crée un fichier bonjour.lua avec le premier exemple dans un éditeur de texte. Ouvre le terminal dans son dossier puis vérifie la version et lance le fichier. Le terminal reçoit les commandes de lancement ; le fichier .lua contient les instructions du langage.',
      example: r'''# Ubuntu / WSL Ubuntu :
sudo apt install lua5.4
lua5.4 -v
lua5.4 bonjour.lua
# Si ta distribution fournit lua : lua -v puis lua bonjour.lua''',
      walkthrough:
          'Sur Ubuntu, apt installe le logiciel et peut demander la confirmation ou le mot de passe du compte. -v affiche la version, qui doit commencer par Lua 5.4. La commande suivante lit bonjour.lua et doit produire ton message. Les lignes commençant par # servent de notes dans ce bloc de terminal. Selon la distribution, lua remplace lua5.4. Ne copie pas les commandes d’installation dans ton script ; elles ne sont pas des instructions Lua.',
      task:
          'Lance un message, modifie son texte dans bonjour.lua puis relance le même fichier.',
      question: 'Quelle commande vérifie la version dans l’exemple Ubuntu ?',
      answers: ['print -v', 'bonjour.lua install', 'lua5.4 -v'],
      correct: 2,
      feedback:
          'L’option -v de l’interpréteur affiche sa version. Le nom exact de l’exécutable dépend de la distribution installée.',
      documentTopics: [
        'lua-manual: 7 – Lua Standalone',
        'professional_languages: environnement Lua 5.4',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Calculer et assembler du texte',
      language: 'Lua',
      explanation:
          'Lua distingue les nombres, les chaînes, les booléens et une valeur d’absence appelée nil. Un nombre comme 3 s’écrit sans guillemets ; "3" est du texte. + réalise une addition numérique et .. assemble du texte : ces deux points sont l’opérateur de concaténation. Les autres calculs de base utilisent -, * et /. La division / donne une division flottante ; // donne le quotient arrondi vers moins l’infini. Dans Lua 5.4, les nombres peuvent être des entiers ou des flottants. Nous utiliserons de petites valeurs pour suivre le calcul sans nous perdre dans les détails de représentation.',
      example: r'''print(3 + 4)
print("3" .. "4")
print(7 / 2)
print(7 // 2)
print(true)''',
      walkthrough:
          'L’addition affiche 7. Les deux chaînes de la deuxième ligne sont réunies avec .. et donnent 34. / affiche une valeur équivalente à 3.5 et // donne 3. La dernière ligne affiche le booléen true, sans guillemets dans le code. Chaque print termine une ligne de sortie. Les deux points de .. forment un seul opérateur : ils ne représentent ni une fin de phrase ni une lecture de propriété.',
      task:
          'Calcule la répartition de 11 pierres en groupes de 4 puis assemble le nom de deux objets avec un espace.',
      question: 'Quel opérateur assemble deux chaînes Lua ?',
      answers: ['..', '+', '=='],
      correct: 0,
      feedback:
          '.. concatène les chaînes. + sert aux additions numériques et == compare des valeurs.',
      documentTopics: [
        'lua-manual: 2.1 – Values and Types',
        'lua-manual: 3.4.1 – Arithmetic Operators',
        'lua-manual: 3.4.6 – Concatenation',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer localement les informations',
      language: 'Lua',
      explanation:
          'Une variable est un nom qui permet de retrouver une valeur. local crée ce nom dans la portée courante, c’est-à-dire la zone du programme où il est visible. Commence tes déclarations avec local pour éviter de modifier involontairement des noms globaux partagés avec d’autres scripts. = associe au nom de gauche la valeur calculée à droite. Une affectation suivante peut remplacer cette valeur ; son type appartient à la valeur, sans être écrit dans la déclaration. Lua standard utilise points = points + 2 pour augmenter un compteur. L’opérateur += rencontré en Luau ne fait pas partie de cette syntaxe Lua.',
      example: r'''local points = 3
local avant = points
points = points + 2
local nom = "Mina"
print(nom, avant, points)''',
      walkthrough:
          'Les deux premières lignes créent points et avant avec la valeur 3. La troisième calcule 5 et réaffecte points sans redéclarer le nom. avant garde 3. nom reçoit une chaîne. Les virgules de print transmettent plusieurs arguments ; tu verras Mina, 3 et 5 séparés dans la sortie. local déclare la variable au début ; il n’est pas nécessaire de le répéter pour modifier cette même variable. Les noms sont sensibles aux majuscules.',
      task:
          'Ajoute un bonus local de valeur 4, fais-le participer au score et affiche le score avant et après.',
      question: 'Pourquoi utiliser local pour une nouvelle variable ?',
      answers: [
        'Pour interdire tous les calculs',
        'Pour limiter la portée du nom',
        'Pour convertir son contenu en texte',
      ],
      correct: 1,
      feedback:
          'local garde le nom dans sa portée. Il n’impose ni une conversion ni une immutabilité de la valeur.',
      documentTopics: [
        'lua-manual: 3.3.7 – Local Declarations',
        'lua-manual: 3.2 – Variables',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Décider avec if, then et end',
      language: 'Lua',
      explanation:
          'Une condition décide si un groupe d’instructions doit être exécuté. if commence le test, then annonce le bloc vrai, else le chemin contraire et end ferme la décision. >= compare un seuil en incluant l’égalité ; == teste l’égalité et ~= la différence. Une condition peut recevoir n’importe quelle valeur, mais seules false et nil sont fausses en Lua. Zéro et une chaîne vide sont vrais. Pour vérifier un stock ou un score, écris donc une comparaison qui exprime réellement la règle. L’indentation facilite la lecture, tandis que les mots then, else et end indiquent la structure du programme.',
      example: r'''local points = 5
if points >= 5 then
    print("Porte ouverte")
else
    print("Encore un effort")
end
print("Tour termine")''',
      walkthrough:
          'Le test 5 >= 5 produit true, donc Lua affiche Porte ouverte. La branche else est ignorée puis le programme continue après end. Tour termine apparaît dans tous les cas. Les quatre espaces montrent visuellement quelles lignes appartiennent aux branches. Si le test était seulement if points then, un score de 0 ferait aussi entrer dans le chemin vrai. La comparaison explicite empêche cette confusion entre existence d’une valeur et quantité suffisante.',
      task:
          'Teste la porte avec 4 et 5 points, puis remplace le test par points == 0 pour détecter un score nul.',
      question: 'Quel couple de valeurs est faux dans les conditions Lua ?',
      answers: ['0 et ""', '1 et true', 'false et nil'],
      correct: 2,
      feedback:
          'Seules false et nil sont fausses. Le nombre zéro et une chaîne vide sont vrais dans les tests Lua.',
      documentTopics: ['lua-manual: 3.3.4 – Control Structures'],
    ),
    FoundationTopic(
      id: 'sequences',
      title: 'Lire les positions d’une première table',
      language: 'Lua',
      explanation:
          'Une table permet de regrouper plusieurs informations. Nous commencerons par une séquence de valeurs consécutives, placées entre accolades et séparées par des virgules. Sans clé écrite explicitement, le constructeur donne les indices 1, 2, 3 et ainsi de suite. Les crochets après un nom lisent ou modifient la valeur de cette position. L’opérateur # donne ici la longueur d’une séquence sans trou. Une case absente vaut nil. Nous n’utiliserons # que pour ces séquences denses : une table avec des trous ou des champs nommés demande de distinguer sa structure d’un simple nombre d’éléments.',
      example: r'''local objets = {"cle", "carte"}
print(objets[1])
objets[2] = "lampe"
objets[3] = "corde"
print(#objets)
print(objets[2], objets[3])''',
      walkthrough:
          'objets[1] affiche cle : les indices de cette séquence commencent à 1. L’affectation à la position 2 remplace carte par lampe. Celle à la position 3 ajoute corde juste après, sans créer de trou. #objets vaut alors 3 et le dernier print montre lampe puis corde. objets[4] est absent et donnerait nil. Nous pouvons déjà lire et modifier l’inventaire ; le prochain parcours visitera ces positions automatiquement avec ipairs.',
      task:
          'Ajoute une gourde à la position suivante puis prédis #objets et la valeur lue à cette position.',
      question: 'Quel indice le constructeur donne-t-il à cle ?',
      answers: ['0', '1', '3'],
      correct: 1,
      feedback:
          'Les valeurs successives du constructeur sont placées à partir de l’indice 1. Ce choix diffère des premiers indices de nombreux autres langages.',
      documentTopics: [
        'lua-manual: 3.4.9 – Table Constructors',
        'lua-manual: 3.4.7 – The Length Operator',
      ],
    ),
    FoundationTopic(
      id: 'tables',
      title: 'Créer une table et parcourir sa séquence',
      language: 'Lua',
      explanation:
          'Une table est la structure Lua qui peut servir de séquence ordonnée ou d’association entre clés et valeurs. Dans {"cle", "carte"}, les éléments successifs reçoivent les indices 1 puis 2. Lua commence conventionnellement ces séquences à 1. Dans {nom = "Mina"}, un champ nommé nom se lit avec .nom. Pour parcourir une séquence dense, sans trou, ipairs fournit les indices et les valeurs dans l’ordre jusqu’à la première absence. for reçoit ces informations, do ouvre le bloc répété et end le ferme. Cette même structure couvre ainsi un inventaire et les informations nommées d’un profil.',
      example: r'''local objets = {"cle", "carte"}
local profil = {nom = "Mina", points = 3}
print(objets[1], profil.nom)
for indice, objet in ipairs(objets) do
    print(indice, objet)
end''',
      walkthrough:
          'Les accolades construisent deux tables. objets[1] lit cle et profil.nom lit Mina. La boucle reçoit ensuite 1 avec cle, puis 2 avec carte. Les virgules séparent les deux noms courants et les arguments de print. Les champs nommés sont écrits avec = dans le constructeur ; ce ne sont pas des positions dans la séquence. Garder les indices consécutifs permet à ipairs de parcourir tous nos objets sans s’arrêter sur une case absente.',
      task:
          'Ajoute une boussole à la fin de la séquence et un champ ville au profil, puis affiche-les.',
      question: 'Quel indice contient le premier objet de cette séquence ?',
      answers: ['1', '0', '2'],
      correct: 0,
      feedback:
          'Les éléments successifs du constructeur Lua commencent à l’indice 1. Ici objets[1] contient cle.',
      documentTopics: [
        'lua-manual: 3.4.9 – Table Constructors',
        'lua-manual: 3.3.5 – For Statement',
        'lua-manual: ipairs (t)',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Créer une fonction locale qui renvoie une valeur',
      language: 'Lua',
      explanation:
          'Une fonction est une recette nommée qui reçoit des informations et peut produire des résultats. local function crée ici un nom limité à sa portée. Les paramètres entre parenthèses nomment les entrées ; les valeurs concrètes d’un appel sont les arguments. Le corps se termine par end et return remet le résultat au code appelant. Une définition prépare la fonction sans lancer son calcul. Les fonctions Lua sont également des valeurs que l’on pourra conserver ou transmettre plus tard. Pour commencer, une fonction de multiplication suffit à comprendre le passage d’une valeur vers un paramètre et le retour vers une autre instruction.',
      example: r'''local function triple(nombre)
    return nombre * 3
end
local resultat = triple(4)
print(resultat)''',
      walkthrough:
          'La première ligne définit triple et son paramètre nombre. L’appel triple(4) donne 4 à ce paramètre. La multiplication produit 12, puis return rend ce nombre ; resultat reçoit donc 12 et print l’affiche. end ferme la définition avant l’appel. nombre est un nom local à l’appel et peut recevoir une autre valeur au prochain appel. Remplacer return par print afficherait le produit, mais ne transmettrait pas le même résultat au programme appelant.',
      task:
          'Crée une fonction double à partir de triple et affiche la somme de double(4) et triple(4).',
      question: 'Que renvoie triple(4) ?',
      answers: ['4', '12', 'nil dans tous les cas'],
      correct: 1,
      feedback:
          'Le paramètre vaut 4 et return rend le produit 4 × 3, soit 12. nil serait le résultat sans valeur renvoyée explicitement.',
      documentTopics: [
        'lua-manual: 3.4.11 – Function Definitions',
        'lua-manual: 3.4.10 – Function Calls',
      ],
    ),
    FoundationTopic(
      id: 'numeric-for',
      title: 'Compter avec des bornes incluses et un pas',
      language: 'Lua',
      explanation:
          'La boucle numérique for fait évoluer un compteur sans construire de table. Après =, les expressions donnent le départ, la limite incluse et, facultativement, le pas. Le pas vaut 1 si tu l’omets ; un pas négatif permet de descendre. do ouvre le corps et end le ferme. Le compteur est local à la boucle. Lua évalue les bornes au début : changer une autre variable pendant le corps ne redéfinit pas ces bornes. Un pas nul est une erreur. Si le départ dépasse déjà la limite dans le sens du pas, la boucle ne réalise aucun tour.',
      example: r'''local total = 0
for nombre = 1, 3 do
    total = total + nombre
end
print(total)
for nombre = 3, 1, -1 do
    print(nombre)
end''',
      walkthrough:
          'Remplace bonjour.lua puis lance lua5.4 bonjour.lua, ou la commande lua de ton installation. La somme utilise 1, 2 et 3 et affiche 6. Le deuxième parcours affiche 3, 2 puis 1. Les deux bornes sont incluses si elles sont atteintes ; avec un pas de 2, une limite peut être sautée. Les deux variables nombre appartiennent à deux boucles distinctes.',
      task:
          'Remplace la première boucle par for nombre = 1, 5, 2 do : attends une somme de 9. Teste ensuite 3, 1 sans pas négatif : attends zéro tour et un total de 0.',
      question: 'Quelles valeurs fournit for nombre = 1, 5, 2 do ?',
      answers: ['1, 2, 3, 4, 5', '1, 3, 5', '1, 3 seulement'],
      correct: 1,
      feedback:
          'Le compteur part de 1 et avance de 2. Il atteint 5, borne incluse, puis le pas suivant dépasse la limite.',
      documentTopics: ['lua-manual-7cc9f401dfbee292fb6d-22'],
    ),
    FoundationTopic(
      id: 'keyed-tables',
      title: 'Parcourir les clés d’une table sans supposer leur ordre',
      language: 'Lua',
      explanation:
          'Une table peut associer des chaînes à des valeurs sans former une séquence. stock.pomme et stock["pomme"] choisissent ici le même champ. Affecter nil à une clé la retire ; stock.prune == nil détecte son absence dans cette table ordinaire. pairs fournit toutes les paires clé et valeur, alors que ipairs suit seulement les indices consécutifs à partir de 1. L’ordre de pairs n’est pas garanti. L’opérateur # ne compte pas les champs nommés ; pour les compter, il faut un compteur pendant le parcours.',
      example: r'''local stock = {pomme = 3, poire = 0}
stock.pomme = 5
local nombre = 0
local total = 0
for produit, quantite in pairs(stock) do
    nombre = nombre + 1
    total = total + quantite
end
print(nombre, total)
print(stock.poire == nil, stock.prune == nil)''',
      walkthrough:
          'Le programme affiche 2 et 5 sur sa première ligne, puis false et true. poire existe avec zéro ; prune manque. Le calcul ne dépend pas de l’ordre de visite. Le nom produit reçoit chaque clé, même si seul quantite est utilisé dans la somme. Remplacer pairs par ipairs ne trouverait aucun élément numérique et laisserait les deux compteurs à zéro.',
      task:
          'Ajoute stock.prune = 4, puis prédis trois champs et neuf unités. Retire poire avec stock.poire = nil et recommence. Pour le cas vide, repars du modèle, remplace la création par {} et retire aussi stock.pomme = 5 ainsi que tout ajout de champ de tes variantes. Garde le parcours, les compteurs et les tests d’absence : attends zéro champ, zéro unité et deux tests d’absence vrais.',
      question: 'Que garantit pairs pour notre table de stock ?',
      answers: [
        'Le parcours des paires présentes, sans ordre imposé',
        'Le tri alphabétique automatique des produits',
        'La visite des seules positions 1, 2, 3',
      ],
      correct: 0,
      feedback:
          'pairs visite les clés présentes. Un résultat dépendant du tri devrait préparer cet ordre explicitement au lieu de le présumer.',
      documentTopics: ['lua-manual-7cc9f401dfbee292fb6d-272'],
    ),
    FoundationTopic(
      id: 'protected-errors',
      title: 'Protéger un appel qui peut signaler une erreur',
      language: 'Lua',
      explanation:
          'error interrompt un appel avec une information d’échec. pcall appelle une fonction en mode protégé : son premier résultat est true si elle réussit, false si elle lève une erreur. Les résultats suivants contiennent la valeur réussie ou l’objet d’erreur. Une affectation à plusieurs noms permet de recevoir ces deux informations. Il faut tester le premier résultat avant de traiter le second comme un prix. Écris pcall(prix, quantite) pour confier l’appel à pcall ; pcall(prix(quantite)) lancerait prix trop tôt et ne protégerait pas cet appel.',
      example: r'''local function prix(quantite)
    if quantite < 0 then
        error("Quantite negative")
    end
    return quantite * 4
end
for _, quantite in ipairs({3, 0, -1}) do
    local reussi, resultat = pcall(prix, quantite)
    if reussi then
        print(resultat)
    else
        print("Commande refusee")
    end
end''',
      walkthrough:
          'Le script affiche 12, 0 puis Commande refusee. Avec zéro, reussi vaut true même si le résultat numérique est nul. Avec -1, error interrompt prix avant son return ; resultat contient alors une information d’erreur, pas une quantité. Nous affichons un message stable plutôt que le diagnostic complet dont le nom de fichier et la ligne peuvent varier. pcall intercepte aussi les autres erreurs de la fonction ; les masquer sans diagnostic rendrait le débogage difficile.',
      task:
          'Teste {-1, 2, 0}. Puis remplace pcall(prix, quantite) par pcall(prix(quantite)) pour observer l’erreur non protégée dès la première valeur ; restaure ensuite la forme correcte.',
      question: 'Pourquoi transmettre prix sans parenthèses à pcall ?',
      answers: [
        'Pour ne jamais exécuter prix',
        'Pour donner une chaîne de caractères',
        'Pour que pcall lance et protège lui-même l’appel',
      ],
      correct: 2,
      feedback:
          'pcall reçoit une fonction puis ses arguments. L’évaluation de prix(quantite) avant pcall ferait déjà sortir l’erreur de cette protection.',
      documentTopics: [
        'lua-manual-7cc9f401dfbee292fb6d-5',
        'lua-manual-7cc9f401dfbee292fb6d-273',
      ],
    ),
    FoundationTopic(
      id: 'module-checks',
      title: 'Exporter une recette et la vérifier depuis un autre fichier',
      language: 'Lua',
      explanation:
          'Un module Lua peut renvoyer une table de fonctions. require charge ce module et fournit sa valeur au programme appelant ; il réutilise le module déjà chargé lors des appels suivants du même processus. Le champ prix de notre table contient une fonction : cette fonction est elle-même une valeur. assert vérifie une condition et lève une erreur si elle est false ou nil. Nous allons ainsi séparer une recette de ses tests, avec un cas courant et le cas zéro. Le fichier tarifs.lua doit être trouvable par le chemin de recherche de Lua ; notre essai utilise le dossier courant.',
      example: r'''-- Fichier tarifs.lua
local tarifs = {}
function tarifs.prix(quantite)
    return quantite * 4
end
return tarifs

-- Fichier bonjour.lua
local tarifs = require("tarifs")
assert(tarifs.prix(3) == 12, "Trois billets")
assert(tarifs.prix(0) == 0, "Aucun billet")
print("2 cas verifies")''',
      walkthrough:
          'Crée les deux fichiers voisins en suivant les commentaires, sans conserver leurs deux contenus dans un seul script. Depuis ce dossier, lance seulement lua5.4 bonjour.lua. Avec la configuration standard qui cherche ./?.lua, require("tarifs") trouve tarifs.lua ; son return rend la table. Les deux tests réussissent et le programme affiche 2 cas verifies. Change * en + dans le module et relance dans un nouveau processus : la première assertion échoue avec Trois billets et le message final n’apparaît pas. Si require ne trouve pas le module, vérifie le dossier courant et package.path.',
      task:
          'Provoque puis répare cette régression. Ajoute le cas tarifs.prix(2) == 8 et adapte le message final. Renomme temporairement tarifs.lua pour reconnaître séparément un module introuvable.',
      question: 'Que fournit ici return tarifs à require ?',
      answers: [
        'Le nom du terminal',
        'La table contenant la fonction prix',
        'Une nouvelle facture déjà calculée pour chaque quantité',
      ],
      correct: 1,
      feedback:
          'Le module fournit sa table. Les appels tarifs.prix(...) utilisent ensuite cette fonction avec leurs propres arguments.',
      documentTopics: [
        'lua-manual-7cc9f401dfbee292fb6d-297',
        'lua-manual-7cc9f401dfbee292fb6d-262',
      ],
    ),
    FoundationTopic(
      id: 'text-files',
      title: 'Ouvrir et fermer un petit fichier en contrôlant l’échec',
      language: 'Lua',
      explanation:
          'Lua standard propose io.open pour ouvrir un fichier. Le mode "r" demande de lire un fichier existant et ne le crée pas. Un chemin relatif part du dossier courant du terminal. En cas d’échec, io.open renvoie nil et un message ; en cas de réussite, il fournit un accès au fichier. La notation fichier:read("a") appelle read avec fichier comme destinataire implicite et demande tout son petit contenu. close ferme l’accès explicitement. Un résultat de fermeture doit aussi être contrôlé ; attendre le ramasse-miettes ne garantit pas une fermeture au moment voulu.',
      example: r'''local fichier, message = io.open("notes-atelier.txt", "r")
if fichier == nil then
    print("Ouverture impossible")
else
    local contenu = fichier:read("a")
    local ferme = fichier:close()
    if contenu == nil or not ferme then
        print("Lecture ou fermeture impossible")
    else
        print(contenu)
    end
end''',
      walkthrough:
          'Crée notes-atelier.txt dans le dossier d’atelier et écris Carte dedans. Lance bonjour.lua depuis ce dossier : son contenu Carte apparaît ; print ajoute une fin de ligne à celle éventuellement enregistrée par ton éditeur. or signifie « ou » et not inverse la vérité du résultat de fermeture. Sur le chemin d’ouverture refusée, aucune méthode de fichier n’est appelée. Le mode a de read lit tout en mémoire ; il ne faut pas le confondre avec le mode a de open qui servirait à ajouter du texte.',
      task:
          'Teste le fichier avec Carte, puis vide-le dans ton éditeur : une lecture vide est une chaîne vide réussie, pas une ouverture impossible. Enfin renomme le fichier et attends Ouverture impossible. Restaure son nom pour retrouver la lecture.',
      question: 'Que signifie nil renvoyé par io.open ici ?',
      answers: [
        'L’accès n’a pas pu être ouvert',
        'Le fichier est ouvert et simplement vide',
        'Le fichier a été créé automatiquement',
      ],
      correct: 0,
      feedback:
          'L’échec d’ouverture se traite avant read. Un fichier vide peut être ouvert normalement et lu comme une chaîne vide.',
      documentTopics: [
        'lua-manual-7cc9f401dfbee292fb6d-374',
        'lua-manual-7cc9f401dfbee292fb6d-379',
        'lua-manual-7cc9f401dfbee292fb6d-386',
        'lua-manual-7cc9f401dfbee292fb6d-389',
      ],
    ),
  ],
  'luau': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Luau',
      language: 'Luau',
      explanation:
          'Luau est un langage de scripts dérivé de Lua 5.1, avec des outils supplémentaires pour décrire et vérifier les types de données. Un script est un fichier d’instructions exécuté par un logiciel. Luau est utilisé dans Roblox Studio, mais possède aussi des outils autonomes pour lancer et analyser les scripts. Apprendre Luau ne nécessite pas de connaître Lua à l’avance : nous reprendrons ici les valeurs, les variables, les conditions et les tables. Les opérations spécifiques au monde Roblox appartiennent à cet environnement et ne sont pas toutes disponibles dans l’outil autonome. Les exemples de cette introduction utilisent uniquement le langage et sa bibliothèque standard.',
      example: r'''print("Bonjour Luau")''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis sa sortie puis réalise le petit défi. L’étape suivante montre où analyser et lancer le script. Compare le diagnostic et la sortie à ce que tu attendais, puis explique ton essai avec le quiz. '
          'print affiche le texte transmis entre parenthèses. Les guillemets créent une chaîne de caractères et ne sont pas inclus dans la sortie. Cette instruction est utilisable avec l’outil Luau autonome comme dans un script Roblox. Elle n’emploie ni joueur ni objet du monde : ce sont des informations d’environnement que nous n’avons pas encore introduites. Le message Bonjour Luau permet de vérifier un premier lancement avant d’ajouter des calculs.',
      task:
          'Écris le message d’accueil d’une île imaginaire sans utiliser d’API Roblox.',
      question: 'Quel exemple appartient au Luau standard utilisé ici ?',
      answers: [
        'print("Bonjour")',
        'Une référence automatique à un joueur non déclaré',
        'Un objet de jeu créé par le seul nom du fichier',
      ],
      correct: 0,
      feedback:
          'print est fourni par la bibliothèque standard. Un joueur ou un objet de jeu nécessite les données et les API de l’hôte.',
      documentTopics: [
        'luau-manual: An introduction to Luau',
        'luau-manual: Global functions',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Lancer et analyser un script Luau',
      explanation:
          'Télécharge les outils de ligne de commande depuis les releases du dépôt officiel github.com/luau-lang/luau et extrais l’archive adaptée à ton système. Elle fournit luau pour exécuter et luau-analyze pour vérifier les scripts. Sous Windows, place bonjour.luau dans le dossier des exécutables et ouvre un terminal PowerShell à cet endroit ; utilise les commandes ci-dessous. Sur macOS ou Linux, les noms se lancent généralement avec ./luau et ./luau-analyze depuis leur dossier. Un terminal est une fenêtre de commandes. Enregistre le premier exemple dans bonjour.luau ; sa sortie doit être ton message. L’analyse et l’exécution sont deux opérations séparées.',
      example: r'''.\luau-analyze.exe bonjour.luau
.\luau.exe bonjour.luau
# macOS/Linux : ./luau-analyze bonjour.luau puis ./luau bonjour.luau''',
      walkthrough:
          r'Le préfixe .\ demande à PowerShell d’utiliser un exécutable du dossier courant. luau-analyze lit le fichier pour rechercher des problèmes ; une analyse sans diagnostic peut rester silencieuse. luau lance ensuite le script et affiche Bonjour Luau. Sur les autres systèmes, ./ remplit le rôle de chemin local. Si tu travailles dans Roblox Studio, la fenêtre de sortie montre aussi les messages d’un Script, mais le cadre autonome permet de rester concentré sur le langage.',
      task:
          'Change ton message, analyse le fichier puis exécute-le pour constater les deux étapes.',
      question: 'Quel outil effectue l’analyse statique du fichier ?',
      answers: ['Le nom bonjour', 'print', 'luau-analyze'],
      correct: 2,
      feedback:
          'luau-analyze examine le code, notamment ses types. luau exécute les instructions ; ces deux rôles se complètent.',
      documentTopics: [
        'luau-manual: An introduction to Luau',
        'luau-manual: Creating a script',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Reconnaître nombres, texte et absence',
      language: 'Luau',
      explanation:
          'Luau manipule des valeurs numériques, des chaînes de caractères, des booléens et une absence appelée nil. Les types usuels se nomment number, string et boolean. Un nombre s’écrit sans guillemets, par exemple 2.5 avec un point décimal. Les guillemets construisent du texte, même si ce texte contient des chiffres. + additionne des nombres, * les multiplie et / les divise. L’opérateur .. assemble deux morceaux de texte. true et false expriment des décisions sans guillemets. Ces valeurs viennent de la base Lua de Luau ; nous les utilisons directement avant d’ajouter les annotations de types propres à ses outils.',
      example: r'''print(3 + 4)
print("3" .. "4")
print(7 / 2)
print(false)
print(nil)''',
      walkthrough:
          'Les sorties sont 7, 34, 3.5, false et nil. La deuxième ligne concatène du texte avec deux points adjacents ; elle ne fait pas une addition. / réalise une division numérique qui conserve ici une fraction. Le dernier print montre une absence, pas la chaîne "nil" créée entre guillemets. Les parenthèses transmettent l’expression à afficher. Cet ordre de lignes te permet de vérifier chaque sorte de valeur indépendamment avant de les conserver sous des noms.',
      task:
          'Assemble le nom de ton île avec "Bienvenue sur " et compare un calcul 4 + 2 avec le texte "4" .. "2".',
      question: 'Quelle valeur représente une absence en Luau ?',
      answers: ['0', 'nil', '""'],
      correct: 1,
      feedback:
          'nil est l’absence. Zéro est une valeur numérique et "" une chaîne présente mais vide.',
      documentTopics: [
        'luau-manual: Luau syntax by example',
        'luau-manual: Type annotations',
        'lua-manual: 2.1 – Values and Types',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer local et annoter un compteur',
      language: 'Luau',
      explanation:
          'Une variable donne un nom à une valeur. local limite ce nom à la portée courante, la zone du programme où il est visible. = attribue la valeur calculée à droite au nom de gauche. Luau propose des annotations avec deux-points : local points: number = 3 décrit un compteur numérique. La directive --!strict active des vérifications plus exigeantes dans l’analyseur. Une annotation ne convertit pas les valeurs pendant l’exécution ; elle aide les outils à signaler les incohérences. Luau accepte += pour ajouter puis réaffecter en une instruction, contrairement au Lua standard. Choisis des noms qui expliquent le rôle de chaque donnée.',
      example: r'''--!strict
local nom: string = "Mina"
local points: number = 3
points += 2
print(nom, points)''',
      walkthrough:
          'La première ligne est une directive pour l’analyse des types, reconnaissable à --!strict. nom est décrit comme string et points comme number. += 2 remplace points par sa valeur précédente augmentée de 2 ; la sortie montre Mina et 5. Les deux-points décrivent un type et le signe = donne une valeur, deux rôles distincts. Si points recevait ensuite "cinq", l’analyseur strict signalerait une incohérence sans transformer ce texte en nombre.',
      task:
          'Essaie une affectation textuelle au compteur, lance l’analyse puis corrige-la par un nombre.',
      question: 'Que fait points += 2 ?',
      answers: [
        'Il ajoute 2 au compteur et conserve le résultat',
        'Il crée automatiquement un champ Roblox',
        'Il change number en string',
      ],
      correct: 0,
      feedback:
          '+= est une affectation composée Luau : elle calcule points + 2 puis remplace la valeur de points.',
      documentTopics: [
        'luau-manual: Type checking',
        'luau-manual: Annotations',
        'luau-manual: Compound assignments',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Décider avec if et fermer un bloc',
      language: 'Luau',
      explanation:
          'Une condition choisit quelles instructions exécuter. >= teste un seuil en incluant l’égalité ; == compare des valeurs et ~= exprime une différence. if commence le test, then ouvre le chemin vrai, else le chemin contraire et end ferme l’ensemble. Les espaces au début des lignes aident à lire les blocs. Comme dans sa base Lua, seules false et nil sont considérées comme fausses ; le nombre zéro et une chaîne vide sont vrais. Compare donc explicitement un score au seuil voulu. L’analyseur de types comprend également certains tests pour préciser les possibilités d’une valeur dans une branche.',
      example: r'''--!strict
local points = 5
if points >= 5 then
    print("Passage ouvert")
else
    print("Collecte encore")
end''',
      walkthrough:
          'points reçoit 5 et le test >= inclut cette valeur. Luau exécute donc le premier affichage puis saute le bloc else. end termine la décision. Avec 4, le chemin contraire afficherait Collecte encore. Les mots de structure ne sont pas des messages ; seuls les textes entre guillemets sont transmis à print. Utiliser if points then testerait la vérité de la valeur elle-même, ce qui inclurait zéro et ne vérifierait plus notre seuil.',
      task:
          'Crée une porte exigeant 8 points et teste 7, 8 puis 0 pour vérifier sa règle.',
      question:
          'Quelle comparaison autorise ici le passage avec exactement 5 points ?',
      answers: ['points > 5', 'points < 5', 'points >= 5'],
      correct: 2,
      feedback:
          '>= comprend l’égalité. > demanderait strictement plus de 5 points et < accepterait les valeurs inférieures.',
      documentTopics: [
        'luau-manual: Luau syntax by example',
        'luau-manual: Type checking',
        'lua-manual: 3.3.4 – Control Structures',
      ],
    ),
    FoundationTopic(
      id: 'tables',
      title: 'Décrire les champs d’une table',
      language: 'Luau',
      explanation:
          'Une table regroupe des informations. Pour un profil, des champs nommés comme nom et points jouent le rôle de clés permettant de retrouver les valeurs. Les accolades du constructeur contiennent des affectations nom = valeur et les virgules séparent les champs. La notation point lit ou modifie un champ. Luau permet de décrire cette forme avec un alias de type, créé par type. Les accolades de cette description contiennent alors des noms et des types séparés par deux-points. La description et la table concrète sont deux choses différentes : l’une guide la vérification, l’autre contient les informations utilisées à l’exécution.',
      example: r'''--!strict
type Profil = { nom: string, points: number }
local joueur: Profil = { nom = "Mina", points = 3 }
joueur.points += 2
print(joueur.nom, joueur.points)''',
      walkthrough:
          'type Profil nomme une forme à deux champs. nom attend du texte et points un nombre. joueur: Profil demande à l’analyseur de vérifier que la valeur construite correspond à cette forme. Dans le constructeur, = fournit les valeurs ; dans le type, : décrit leurs catégories. joueur.points += 2 fait passer le score à 5 sans remplacer toute la table. Le dernier print montre Mina et 5 grâce aux accès par point.',
      task:
          'Ajoute un champ ville: string au type puis fournis sa valeur dans la table et affiche-la.',
      question:
          'Quel symbole relie un champ à son type dans la description Profil ?',
      answers: ['=', ':', '..'],
      correct: 1,
      feedback:
          ': décrit le type attendu. Dans la table concrète, = associe un champ à sa valeur ; .. concatène des textes.',
      documentTopics: [
        'luau-manual: Type annotations',
        'luau-manual: Annotations',
      ],
    ),
    FoundationTopic(
      id: 'iteration',
      title: 'Parcourir une séquence avec ipairs',
      language: 'Luau',
      explanation:
          'Une table peut aussi représenter une séquence : les valeurs successives sont placées aux indices 1, 2, 3 et ainsi de suite. Les crochets après le nom lisent un indice précis. ipairs fournit à la boucle les indices et les valeurs d’une séquence dense, jusqu’à la première absence. for reçoit ces informations et do commence les instructions répétées. Le nom _ reçoit ici l’indice ; par convention, il indique que nous ne l’utiliserons pas. Ce nom reste une variable ordinaire en Luau. Un accumulateur est une variable qui rassemble progressivement les résultats, comme une somme. Luau propose aussi une itération généralisée, mais la forme explicite avec ipairs permet de suivre facilement notre première somme.',
      example: r'''--!strict
local nombres = {2, 4, 6}
local total = 0
for _, nombre in ipairs(nombres) do
    total += nombre
end
print(nombres[1], total)''',
      walkthrough:
          'nombres[1] est 2 car la première position de cette séquence vaut 1. total commence à zéro. La boucle reçoit successivement 2, 4 et 6 dans nombre, en ignorant leurs indices avec _. += fait passer total à 2, puis 6 puis 12. end ferme le bloc répété et le print final affiche 2 et 12. La longueur de la séquence et la somme de ses valeurs ne représentent pas la même information.',
      task:
          'Ajoute 8 à la fin de la table et prédis la nouvelle somme avant de lancer le script.',
      question: 'Quelle valeur contient total après le parcours ?',
      answers: ['12', '6', '3'],
      correct: 0,
      feedback:
          'Le total accumule 2 + 4 + 6, soit 12. Trois est le nombre d’éléments, pas leur somme.',
      documentTopics: [
        'luau-manual: Generalized iteration',
        'luau-manual: Compound assignments',
        'lua-manual: ipairs (t)',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Annoter une fonction et son retour',
      language: 'Luau',
      explanation:
          'Une fonction est une recette réutilisable qui reçoit éventuellement des données et rend un résultat. local function définit ici son nom dans la portée courante. Les paramètres entre parenthèses nomment les entrées. Luau permet d’indiquer leur type avec deux-points et le type de sortie après la parenthèse fermante. return remet la valeur calculée à l’appelant et termine cet appel. Le mot end ferme la définition, puis un appel avec des arguments concrets déclenche la recette. Les annotations sont vérifiées par l’analyseur ; elles ne valident pas automatiquement des données venant d’un joueur ou d’un service extérieur.',
      example: r'''--!strict
local function doubler(nombre: number): number
    return nombre * 2
end
local resultat = doubler(6)
print(resultat)''',
      walkthrough:
          'nombre: number décrit le paramètre numérique. Le : number après les parenthèses décrit le résultat. doubler(6) transmet 6, le corps calcule 12 puis return rend 12. resultat le conserve et print l’affiche. La définition seule n’affiche rien : elle prépare l’opération. Un appel doubler("six") serait incohérent avec le type annoncé et signalé en mode strict. Cela reste différent d’un contrôle explicite de données reçues pendant l’exécution.',
      task:
          'Crée une fonction tripler avec les mêmes annotations et vérifie les résultats pour 0 et 4.',
      question: 'Quel type est attendu pour l’argument nombre ?',
      answers: ['string', 'boolean', 'number'],
      correct: 2,
      feedback:
          'L’annotation nombre: number annonce une entrée numérique. La seconde annotation number annonce aussi une sortie numérique.',
      documentTopics: [
        'luau-manual: Annotations',
        'luau-manual: Type annotations',
        'lua-manual: 3.4.11 – Function Definitions',
      ],
    ),
    FoundationTopic(
      id: 'optional-dictionary',
      title: 'Décrire un dictionnaire dont une clé peut manquer',
      language: 'Luau',
      explanation:
          'Un dictionnaire est une table dont les clés servent à retrouver des valeurs plutôt qu’à indiquer un ordre. Le type {[string]: number?} annonce ici des clés textuelles et des résultats numériques ou nil. Le ? est le raccourci pour une union avec nil. Une clé absente ne doit pas devenir automatiquement une quantité de zéro : le test ~= nil distingue ces situations et permet à l’analyseur de reconnaître un nombre dans le chemin présent. La description de type ne crée aucune clé pendant l’exécution. Les fichiers et le chargement de modules dépendent de l’hôte : Luau standard ne fournit pas la bibliothèque io de Lua.',
      example: r'''--!strict
type Stock = {[string]: number?}
local stock: Stock = {pomme = 3, poire = 0}
local function annoncer(produit: string)
    local quantite = stock[produit]
    if quantite ~= nil then
        print(produit, quantite + 1)
    else
        print(produit, "absent")
    end
end
annoncer("poire")
annoncer("prune")''',
      walkthrough:
          'Analyse bonjour.luau avec luau-analyze puis lance-le avec luau. Les sorties sont poire et 1, puis prune et absent, séparés par une tabulation. La somme n’est réalisée que pour la valeur présente. Déplacer quantite + 1 avant le test ferait perdre la garantie d’absence de nil. Ce programme ne persiste pas le stock et n’appelle aucun service Roblox.',
      task:
          'Ajoute stock.prune = 0 avant les appels : attends maintenant prune et 1. Puis remplace la table par {} : les deux annonces indiquent absent. Fais analyser chaque variante avant l’exécution.',
      question: 'Que décrit number? dans cette table ?',
      answers: [
        'Un nombre obligatoirement positif',
        'Une conversion automatique du texte',
        'Un nombre ou nil, à distinguer avant le calcul',
      ],
      correct: 2,
      feedback:
          'Le type autorise l’absence. Le test de nil permet d’utiliser ensuite la valeur comme un nombre sans inventer de quantité.',
      documentTopics: [
        'luau-manual-a142265ba0c8bf6a4a27',
        'luau-manual-c0dad6a3f652006073ac',
      ],
    ),
    FoundationTopic(
      id: 'protected-checks',
      title: 'Tester les réussites et les refus d’une fonction',
      language: 'Luau',
      explanation:
          'error signale un échec pendant un appel. pcall reçoit la fonction puis ses arguments pour exécuter cet appel en mode protégé. Il renvoie true et le résultat en cas de réussite, ou false et l’erreur en cas d’échec. assert vérifie une attente : une condition false ou nil lève une erreur et arrête ce banc de tests. Nous pouvons tester à la fois un prix courant, zéro et le refus d’une quantité négative. Ces contrôles s’exécutent réellement avec Luau ; luau-analyze vérifie séparément les types et ne remplace pas ces essais.',
      example: r'''--!strict
local function prix(quantite: number): number
    if quantite < 0 then
        error("Quantite negative")
    end
    return quantite * 4
end
assert(prix(3) == 12, "Trois billets")
assert(prix(0) == 0, "Aucun billet")
local reussi, resultat = pcall(prix, -1)
assert(reussi == false, "Une quantite negative doit echouer")
print("3 cas verifies")''',
      walkthrough:
          'Analyse puis lance tout ce fichier autonome. Les trois attentes réussissent et la sortie est 3 cas verifies. resultat contient l’erreur au troisième cas ; nous ne lui demandons pas un calcul numérique. Sans la condition de refus dans prix, pcall réussirait et la dernière assertion échouerait. Un diagnostic de fichier ou de ligne peut varier ; le test se fonde ici sur le statut de refus. Un refus de n’importe quelle cause satisfait ce dernier contrôle : un banc plus approfondi devrait aussi vérifier la cause attendue.',
      task:
          'Provoque séparément une mauvaise formule en remplaçant * 4 par + 4, puis un refus manquant en retirant le if. Observe quelle assertion échoue à chaque fois, restaure le modèle et conserve les trois cas.',
      question: 'Pourquoi assert(reussi == false) est-il un test utile ici ?',
      answers: [
        'Il vérifie que l’appel négatif a effectivement échoué',
        'Il prouve que toutes les erreurs possibles sont traitées',
        'Il empêche la fonction prix de s’exécuter',
      ],
      correct: 0,
      feedback:
          'pcall réalise l’appel et assert vérifie son statut. Ce seul cas ne prouve ni la cause de toutes les erreurs ni l’exhaustivité du programme.',
      documentTopics: ['luau-manual-5a13aa6ab57721f1e986'],
    ),
  ],
  'c': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à C',
      language: 'C',
      explanation:
          'C est un langage qui permet de programmer des outils, des systèmes et des appareils proches du matériel. Un programme est un texte d’instructions que le compilateur transforme en fichier exécutable. C donne un contrôle précis sur les données et leur emplacement en mémoire, la zone de travail de l’ordinateur. Nous commencerons pourtant avec de petites actions visibles dans une console, sans gérer de mémoire compliquée. Tu apprendras d’abord le cadre d’un programme, puis les valeurs, les variables et les décisions. Le respect des types et des limites sera introduit avec chaque exemple afin que les premiers essais restent compréhensibles.',
      example: r'''#include <stdio.h>
int main(void) {
    puts("Bonjour C");
    return 0;
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis sa sortie puis change le message pour réaliser le défi. L’étape suivante prépare les outils pour compiler et lancer le fichier. Compare la sortie à ta prédiction et utilise le quiz pour expliquer les instructions. '
          '#include rend disponible la description des outils de stdio.h, dont puts pour écrire une ligne. main est le point de départ du programme. int indique qu’il rend un entier au système et void précise ici qu’il ne reçoit pas de paramètres. Les accolades entourent ses instructions. puts affiche la chaîne entre guillemets. return 0 termine main avec un code de réussite. Les points-virgules terminent les deux instructions du corps.',
      task:
          'Remplace le message par le nom d’un petit appareil que tu voudrais programmer.',
      question: 'Quel est le point de départ de ce programme C ?',
      answers: ['stdio.h', 'main', 'Le texte entre guillemets'],
      correct: 1,
      feedback:
          'L’exécution commence dans main. L’en-tête stdio.h décrit notamment les opérations de sortie utilisées dans son corps.',
      documentTopics: [
        'gnu-c: 2.1 Complete Program Example',
        'gnu-c: 22.6 The main Function',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Préparer GCC et compiler un fichier C',
      explanation:
          'Installe un compilateur C. Un terminal est une fenêtre où saisir des commandes pour l’ordinateur. Sous Windows, MSYS2 fournit le terminal UCRT64 : après installation depuis msys2.org, ouvre-le et installe le paquet GCC indiqué ci-dessous. Sur Ubuntu, le paquet build-essential fournit gcc ; sur macOS, les outils de développement Xcode fournissent clang, utilisable à la place. Crée bonjour.c avec notre programme dans un éditeur de texte et ouvre le terminal dans son dossier. La compilation transforme ce texte en exécutable. Les options demandent ici la version C17 du langage et des avertissements utiles. Ces commandes appartiennent au terminal, tandis que #include et main restent dans le fichier source.',
      example: r'''# Windows, terminal MSYS2 UCRT64 :
pacman -S mingw-w64-ucrt-x86_64-gcc
gcc --version
gcc -std=c17 -Wall -Wextra bonjour.c -o bonjour
./bonjour
# Ubuntu : installer build-essential ; macOS : utiliser clang au lieu de gcc.''',
      walkthrough:
          'GCC doit annoncer un numéro de version. -std=c17 choisit les règles du langage, -Wall et -Wextra activent des avertissements, puis -o nomme le programme produit. ./bonjour le lance depuis ce dossier dans le terminal indiqué ; Windows peut produire bonjour.exe. La sortie attendue est Bonjour C. Après une modification, enregistre puis recompile avant de lancer. Un avertissement mérite une lecture même lorsque l’exécutable a été produit : il peut révéler une opération mal comprise.',
      task:
          'Compile un message personnalisé puis change-le et recompile pour vérifier le nouveau résultat.',
      question: 'Quel fichier contient le texte à modifier ?',
      answers: ['bonjour.exe', 'Le résultat de --version', 'bonjour.c'],
      correct: 2,
      feedback:
          'bonjour.c est le fichier source. L’exécutable est produit à partir de ce texte et doit être recréé après une modification.',
      documentTopics: ['gnu-c: 2.4 Compiling the Example Program'],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Calculer avec des types et afficher un résultat',
      language: 'C',
      explanation:
          'Le type d’une donnée décrit sa représentation et les opérations possibles. int sert aux entiers, double aux valeurs à virgule et char à une petite unité de caractère. Une chaîne entre guillemets doubles est une suite de char terminée par un caractère nul, invisible à l’affichage. Les calculs utilisent +, -, * et /. Diviser deux int produit un entier tronqué vers zéro ; avec 7.0, la division est flottante. printf affiche des valeurs grâce à une chaîne de format : %d réserve une place pour un int et %f pour une valeur flottante. Le format doit correspondre au type transmis.',
      example: r'''#include <stdio.h>
int main(void) {
    printf("Entier : %d\n", 7 / 2);
    printf("Fraction : %.1f\n", 7.0 / 2);
    puts("Pret");
    return 0;
}''',
      walkthrough:
          r'La première sortie est Entier : 3. %d est remplacé par le résultat entier et \n provoque un retour à la ligne. Dans %.1f, .1 demande un chiffre après le point ; la deuxième sortie est Fraction : 3.5. La virgule sépare le format de la valeur à afficher. puts écrit simplement la chaîne Pret et ajoute sa fin de ligne. Les guillemets et les séquences de format appartiennent au code, pas au calcul numérique.',
      task:
          'Compare 9 / 4 et 9.0 / 4 en choisissant un format compatible avec chaque résultat.',
      question: 'Quel format correspond ici à un résultat de type int ?',
      answers: ['%d', '%s', '%.1f'],
      correct: 0,
      feedback:
          '%d attend un int. %s sert aux chaînes et %f aux valeurs flottantes reçues par printf.',
      documentTopics: [
        'gnu-c: 3 Storage and Data',
        'gnu-c: 16.3 Strings',
        'gnu-c: 2.1 Complete Program Example',
        'foundation_courses: Calculer avec des entiers',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer et initialiser une variable',
      language: 'C',
      explanation:
          'Une variable nomme un emplacement contenant une valeur d’un type donné. int stock = 7 prépare un entier stock initialisé à 7. Une variable locale doit recevoir une valeur avant d’être lue : C ne lui donne pas automatiquement zéro dans ce cas. Le signe = se lit « reçoit » ; le calcul de droite est réalisé avant la modification de gauche. stock = stock - 2 calcule donc le nouveau stock à partir de l’ancien. Le type int reste le même pendant la vie de cette variable. Choisis des valeurs petites pour tes premiers essais : les types numériques ont une capacité limitée.',
      example: r'''#include <stdio.h>
int main(void) {
    int stock = 7;
    int avant = stock;
    stock = stock - 2;
    printf("Avant : %d, apres : %d\n", avant, stock);
    return 0;
}''',
      walkthrough:
          'stock contient d’abord 7, puis avant reçoit aussi 7. La soustraction produit 5 et remplace seulement stock. Le format contient deux %d ; printf les remplace dans l’ordre par avant puis stock, donc affiche Avant : 7, apres : 5. Chaque variable a reçu une valeur avant sa lecture. Les accolades de main délimitent ici la portée et la durée de ces variables locales. Elles ne sont pas des informations permanentes conservées après l’arrêt du programme.',
      task:
          'Ajoute une livraison de trois objets au stock et affiche les trois états successifs.',
      question: 'Quelle valeur garde avant après la soustraction ?',
      answers: ['5', '7', 'Une valeur forcément nulle'],
      correct: 1,
      feedback:
          'avant a reçu 7 avant le calcul. Modifier stock ne modifie pas cet autre entier.',
      documentTopics: [
        'gnu-c: 3 Storage and Data',
        'gnu-c: 19.4 Blocks',
        'gnu-c: 2.1 Complete Program Example',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un bloc et tester une quantité',
      language: 'C',
      explanation:
          'Une condition C utilise zéro pour faux et une valeur non nulle pour vrai. Une comparaison comme stock > 0 produit précisément 0 ou 1. if exécute son instruction ou son bloc lorsque le test est vrai ; else indique l’autre chemin. Les parenthèses entourent le test et les accolades regroupent plusieurs instructions. == compare deux valeurs tandis que = affecte une valeur : confondre ces symboles peut modifier le programme pendant un test. >= inclut l’égalité et != teste une différence. Pour commencer, utilise des comparaisons explicites qui racontent ta règle au lieu de compter sur une conversion implicite.',
      example: r'''#include <stdio.h>
int main(void) {
    int stock = 0;
    if (stock > 0) {
        puts("Disponible");
    } else {
        puts("Epuise");
    }
    return 0;
}''',
      walkthrough:
          'stock vaut zéro. La comparaison stock > 0 donne donc 0, qui est faux. Le programme ignore le premier bloc et affiche Epuise depuis le second. Les accolades empêchent d’attribuer par erreur une seule ligne à un chemin qui doit en comporter plusieurs. return 0 se trouve après les branches et termine main dans les deux cas. Changer stock à 1 fera prendre le chemin Disponible, sans modifier la structure du fichier.',
      task:
          'Programme un signal de stock bas lorsque stock est inférieur à 3 et teste les valeurs 0, 2 et 3.',
      question:
          'Quel symbole compare deux entiers pour vérifier leur égalité ?',
      answers: ['=', '+=', '=='],
      correct: 2,
      feedback:
          '== effectue une comparaison. = remplace une valeur et += ajoute puis réaffecte ; leurs rôles sont différents.',
      documentTopics: ['gnu-c: 19.2 if Statement', 'gnu-c: 19.4 Blocks'],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Parcourir un tableau en respectant sa taille',
      language: 'C',
      explanation:
          'Un tableau C réserve une suite d’éléments du même type. int nombres[3] prépare trois entiers ; les valeurs initiales sont données entre accolades. Le premier indice est 0 et le dernier indice valide vaut ici 2. Le langage ne vérifie pas automatiquement chaque accès : lire ou écrire hors des limites produit un comportement indéfini, dont on ne peut pas prévoir correctement le résultat. Une boucle for rend explicites le départ, le test avant chaque passage et la progression. Pour nos petites séquences, garde la taille visible et vérifie que le test s’arrête avant le premier indice absent.',
      example: r'''#include <stdio.h>
int main(void) {
    int nombres[3] = {2, 4, 6};
    int total = 0;
    for (int i = 0; i < 3; i = i + 1) {
        total = total + nombres[i];
    }
    printf("%d\n", total);
    return 0;
}''',
      walkthrough:
          'i commence à 0. Tant que i < 3, le corps ajoute nombres[i] au total puis i augmente de 1. Les lectures portent donc sur les positions 0, 1 et 2, contenant 2, 4 et 6. Le total passe à 2, 6 puis 12. Lorsque i vaut 3, le test est faux avant toute nouvelle lecture. Les deux points-virgules dans les parenthèses de for séparent son initialisation, son test et sa progression.',
      task:
          'Prépare un tableau de quatre petites valeurs, adapte sa déclaration et la borne du parcours puis calcule sa somme.',
      question: 'Quel est le dernier indice valide de nombres ?',
      answers: ['2', '3', '6'],
      correct: 0,
      feedback:
          'Trois éléments occupent les positions 0, 1 et 2. L’indice 3 serait déjà hors du tableau.',
      documentTopics: [
        'gnu-c: 16 Arrays',
        'gnu-c: 19.6 Loop Statements',
        'foundation_courses: Rester dans les limites',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Recevoir un entier et renvoyer un calcul',
      language: 'C',
      explanation:
          'Une fonction est une recette nommée. Son type de retour indique le résultat qu’elle fournit, et ses paramètres décrivent les valeurs reçues. L’appel donne des valeurs concrètes, appelées arguments, puis return transmet le résultat à l’appelant. Définir une fonction ne lance pas son corps : l’exécution commence toujours dans main. Place notre nouvelle définition avant main pour que son nom et ses types soient connus lors de l’appel. Un paramètre int reçoit une copie de la valeur transmise ; il ne permet pas à lui seul de modifier la variable d’origine. Comprenons ce passage de valeur avant de transmettre une adresse.',
      example: r'''#include <stdio.h>
int suivant(int nombre) {
    nombre = nombre + 1;
    return nombre;
}
int main(void) {
    int stock = 3;
    int resultat = suivant(stock);
    printf("Stock : %d, resultat : %d\n", stock, resultat);
    return 0;
}''',
      walkthrough:
          'Le premier int décrit le retour de suivant et int nombre son paramètre. main crée stock avec 3 puis suivant(stock) transmet cette valeur. Le paramètre local nombre devient 4, rendu par return et conservé dans resultat. stock garde 3, car seule la copie a été modifiée. L’affichage montre Stock : 3, resultat : 4. return 0 termine ensuite main pour le système ; le return de suivant rendait, lui, une valeur au calcul appelant.',
      task:
          'Appelle suivant deux fois à partir du même stock, puis utilise le premier résultat comme argument d’un nouvel appel. Compare les résultats avec le stock d’origine.',
      question: 'Quelle valeur garde stock après suivant(stock) ?',
      answers: ['4', '0', '3'],
      correct: 2,
      feedback:
          'Le paramètre reçoit une valeur copiée. Le résultat vaut 4, mais stock n’a pas été réaffecté ; il reste 3.',
      documentTopics: [
        'gnu-c-b1e2e787c0b17e42932f',
        'gnu-c-404e8117fffad311b695',
      ],
    ),
    FoundationTopic(
      id: 'functions-pointers',
      title: 'Transmettre une adresse à une fonction',
      language: 'C',
      explanation:
          'Une fonction est une recette nommée. Ses paramètres reçoivent les valeurs transmises par l’appelant ; modifier un paramètre entier seul ne modifierait pas l’entier d’origine. Pour agir sur cet entier, on peut transmettre son adresse, l’emplacement où il existe en mémoire. Un pointeur contient une telle adresse. int *p annonce un pointeur vers un int, &stock obtient l’adresse de stock et *p permet d’accéder à l’entier désigné. Cet accès exige une adresse valide vers un objet encore vivant. L’exemple transmet directement l’adresse d’une variable locale existante et ne conserve pas ce pointeur après l’appel.',
      example: r'''#include <stdio.h>
void ajouter(int *p) {
    *p = *p + 1;
}
int main(void) {
    int stock = 3;
    ajouter(&stock);
    printf("%d\n", stock);
    return 0;
}''',
      walkthrough:
          'void indique que ajouter ne rend pas de résultat à son appelant. Son paramètre p reçoit l’adresse transmise par &stock. Dans le corps, *p lit l’entier stock, ajoute 1 puis écrit au même endroit. stock devient donc 4. Les deux * de l’instruction servent à lire puis à écrire via l’adresse ; ils ne représentent pas une multiplication ici. La variable stock existe pendant tout l’appel, ce qui rend cet accès précis valide.',
      task:
          'Adapte la recette pour ajouter 2 et vérifie le stock final en dessinant stock puis une flèche depuis p.',
      question: 'Que contient p pendant cet appel ?',
      answers: [
        'Une copie du texte stock',
        'L’adresse de stock',
        'Toujours le nombre 0',
      ],
      correct: 1,
      feedback:
          'p contient l’adresse obtenue avec &stock. L’expression *p permet alors d’accéder à cet entier vivant.',
      documentTopics: [
        'gnu-c: 14 Pointers',
        'gnu-c: 22.6 The main Function',
        'foundation_courses: Comprendre une adresse',
      ],
    ),
    FoundationTopic(
      id: 'bounded-strings',
      title: 'Réserver aussi la fin d’une chaîne de caractères',
      language: 'C',
      explanation:
          'Une chaîne C est une suite de char terminée par un octet de valeur zéro, écrit \\0 dans un caractère. char nom[] = "Mina" crée un tableau modifiable de cinq cases : quatre lettres puis ce terminateur. Les apostrophes de \'L\' désignent un caractère, les guillemets de "Mina" une chaîne. sizeof donne ici la taille du tableau en octets ; strlen, déclarée dans string.h, compte les octets avant le terminateur. Le format %zu de printf affiche ces tailles de type size_t. Une chaîne de caractères non ASCII peut employer plusieurs octets par caractère visible ; gardons ici l’ASCII pour suivre les positions.',
      example: r'''#include <stdio.h>
#include <string.h>
int main(void) {
    char nom[] = "Mina";
    nom[0] = 'L';
    printf("%s\n", nom);
    printf("%zu %zu\n", sizeof nom, strlen(nom));
    return 0;
}''',
      walkthrough:
          'Compile bonjour.c avec les options de l’environnement puis lance seulement après réussite. Les sorties attendues sont Lina puis 5 4. %s affiche les octets jusqu’au terminateur sans l’imprimer. Modifier nom[4], le terminateur, puis employer %s ou strlen pourrait lire hors du tableau : ce n’est pas une manière valide de tester une chaîne plus longue. sizeof conserve ici la capacité ; il ne mesure pas la longueur du texte après chaque modification.',
      task:
          'Place nom[2] = \'\\0\' avant les affichages : attends Li puis 5 2. Remets le modèle puis teste char nom[] = "" en retirant nom[0] = \'L\' : attends une ligne vide puis 1 0. Conserve toujours le terminateur dans la capacité réservée.',
      question:
          'Combien de cases faut-il au minimum pour la chaîne ASCII "Mina" ?',
      answers: ['4', '5, en comptant le terminateur', 'Une case par mot'],
      correct: 1,
      feedback:
          'Les quatre lettres nécessitent quatre cases et la fin de chaîne en nécessite une cinquième. La capacité ne doit pas être confondue avec strlen.',
      documentTopics: ['gnu-c-d73201bd0d7d0c7e1e42'],
    ),
    FoundationTopic(
      id: 'structures',
      title: 'Regrouper des champs et copier une valeur structurée',
      language: 'C',
      explanation:
          'struct définit un type composé de champs nommés. Notre Profil contient un tableau de char et un entier. Les accolades de l’initialisation donnent leurs valeurs dans l’ordre de déclaration. Le point lit ou modifie un champ sur une valeur ; si un pointeur désigne cette valeur, -> accède au champ à travers ce pointeur. Une affectation de structure copie ses champs, y compris le contenu d’un tableau intégré. Cette règle ne copie pas les objets désignés par d’éventuels champs pointeurs. Un point-virgule termine la définition du type, comme les déclarations de variables.',
      example: r'''#include <stdio.h>
struct Profil {
    char nom[5];
    int points;
};
int main(void) {
    struct Profil premier = {"Mina", 3};
    struct Profil second = premier;
    second.nom[0] = 'L';
    struct Profil *acces = &second;
    acces->points = 5;
    printf("%s %d\n", premier.nom, premier.points);
    printf("%s %d\n", second.nom, second.points);
    return 0;
}''',
      walkthrough:
          'Les sorties attendues sont Mina 3 puis Lina 5. Les deux structures possèdent ici leurs propres tableaux et entiers. acces reçoit l’adresse de second ; acces->points modifie donc ce second objet. Aucun stockage dynamique n’est créé par cette prise d’adresse. Les cinq char du nom suffisent aux quatre lettres et à la fin de chaîne. Cet exemple copie une structure entière ; l’écriture second.nom = premier.nom ne serait pas une affectation valide de tableaux C.',
      task:
          'Remplace l’initialisation de second par {"Mina", 0} et vérifie que seul son score est ensuite modifié à travers acces. Essaie séparément l’affectation de tableau interdite, lis le diagnostic puis retire-la avant de compiler à nouveau.',
      question: 'Quel objet acces->points modifie-t-il ici ?',
      answers: [
        'Une copie cachée de premier',
        'Les deux profils automatiquement',
        'second, dont l’adresse est dans acces',
      ],
      correct: 2,
      feedback:
          'Le pointeur conserve l’adresse de second. -> accède à son champ ; la copie initiale des structures ne les a pas liées entre elles.',
      documentTopics: [
        'gnu-c-82c2fd42e722937d7223',
        'gnu-c-4c64af4481eb9e5f6172',
      ],
    ),
    FoundationTopic(
      id: 'owned-allocation',
      title: 'Associer une allocation à sa libération',
      language: 'C',
      explanation:
          'malloc demande une zone de mémoire dont la durée de vie ne s’arrête pas simplement à la fin du bloc qui l’a demandée. stdlib.h déclare malloc et free. Le résultat est un pointeur, ou NULL si la demande échoue. sizeof *points donne la taille d’un entier sans lire le pointeur ; l’exemple réserve exactement cet espace. La mémoire obtenue n’est pas initialisée : il faut écrire une valeur avant de la lire. free libère l’allocation une fois les usages terminés. Ensuite, aucun accès à cette zone ni seconde libération ne doit utiliser l’ancien pointeur.',
      example: r'''#include <stdio.h>
#include <stdlib.h>
int main(void) {
    int *points = malloc(sizeof *points);
    if (points == NULL) {
        printf("Allocation impossible\n");
        return 1;
    }
    *points = 3;
    *points = *points + 2;
    printf("%d\n", *points);
    free(points);
    points = NULL;
    return 0;
}''',
      walkthrough:
          'Si l’allocation réussit, le programme écrit 3, ajoute 2 puis affiche 5 avant de libérer. En cas d’échec, il affiche Allocation impossible et quitte main sans déréférencer NULL. Remettre points à NULL après free aide à ne pas réutiliser cette variable ; cela ne répare pas d’autres pointeurs qui auraient conservé l’ancienne adresse. Il n’est pas nécessaire de demander une quantité gigantesque pour simuler une panne.',
      task:
          'Teste d’abord le modèle. Pour exercer seulement le gestionnaire d’échec de manière déterministe, remplace l’initialisation par int *points = NULL ; attends le message et le code de sortie 1. Cette variante injecte un échec, elle ne démontre pas une vraie panne de malloc. Restaure ensuite l’allocation.',
      question: 'Quand peut-on lire *points dans ce modèle ?',
      answers: [
        'Après la réussite de malloc et l’initialisation, avant free',
        'À tout moment, même après free',
        'Avant malloc parce que le type est int',
      ],
      correct: 0,
      feedback:
          'Il faut un pointeur valide et une valeur initialisée. La fin de l’allocation retire le droit d’accéder à son ancien contenu.',
      documentTopics: ['gnu-c-2df0ccbcda44f74be4d6'],
    ),
    FoundationTopic(
      id: 'file-status',
      title: 'Distinguer fin de fichier et erreur de lecture',
      language: 'C',
      explanation:
          'fopen ouvre un fichier et fournit un FILE*, un pointeur d’accès déclaré par stdio.h. Le mode "rb" lit les octets d’un fichier existant sans modifier leur représentation. NULL indique une ouverture refusée. fgetc lit un octet et le renvoie comme int ; il faut ce type pour distinguer tous les octets de la valeur spéciale EOF. EOF signale soit la fin, soit une panne : ferror permet de vérifier laquelle. Une boucle while répète son bloc tant que la condition est vraie. fclose ferme l’accès et son propre résultat doit être contrôlé avant d’annoncer la réussite.',
      example: r'''#include <stdio.h>
int main(void) {
    FILE *fichier = fopen("notes-atelier.txt", "rb");
    if (fichier == NULL) {
        printf("Ouverture impossible\n");
        return 1;
    }
    size_t total = 0;
    int octet = fgetc(fichier);
    while (octet != EOF) {
        total = total + 1;
        octet = fgetc(fichier);
    }
    int panne = ferror(fichier);
    int fermeture = fclose(fichier);
    if (panne != 0 || fermeture != 0) {
        printf("Lecture ou fermeture impossible\n");
        return 1;
    }
    printf("Octets=%zu\n", total);
    return 0;
}''',
      walkthrough:
          'Crée un petit fichier notes-atelier.txt contenant exactement les cinq octets ASCII Carte, sans fin de ligne, dans le dossier courant du lancement. Après compilation, attends Octets=5. Un éditeur qui ajoute une fin de ligne change ce compte ; le mode b compte aussi ces octets. Avec un fichier vide, la première lecture donne EOF mais ferror reste nul : attends Octets=0. || signifie « ou ». On consulte ferror avant fclose, car l’accès n’est plus utilisable après fermeture. Le compteur décrit des octets, pas des lettres Unicode.',
      task:
          'Compare le fichier de cinq octets, le fichier vide et un nom absent. Attends respectivement 5, 0 et Ouverture impossible. Les deux premiers cas testent la fin normale ; le troisième teste l’ouverture, pas une panne survenue au milieu d’une lecture.',
      question: 'Pourquoi conserver le résultat de fgetc dans un int ?',
      answers: [
        'Pour lire tout le fichier d’un seul coup',
        'Pour représenter les octets et la valeur spéciale EOF séparément',
        'Pour fermer automatiquement le fichier',
      ],
      correct: 1,
      feedback:
          'Un char pourrait confondre un octet valide avec EOF après conversion. ferror distingue ensuite la panne de la fin normale.',
      documentTopics: [
        'https://sourceware.org/glibc/manual/latest/html_node/Opening-Streams.html',
        'https://sourceware.org/glibc/manual/latest/html_node/Character-Input.html',
        'https://sourceware.org/glibc/manual/latest/html_node/EOF-and-Errors.html',
        'https://sourceware.org/glibc/manual/latest/html_node/Closing-Streams.html',
      ],
    ),
    FoundationTopic(
      id: 'separate-compilation',
      title: 'Partager une déclaration et tester une autre unité de code',
      language: 'C',
      explanation:
          'Un en-tête .h décrit une interface commune ; ici le prototype int prix(int quantite) annonce les types sans fournir le corps. #include "tarifs.h" insère cette déclaration dans chaque source qui l’utilise. Les deux fichiers .c sont compilés puis liés dans un même exécutable par la commande GCC ci-dessous. Le corps de prix doit être défini une seule fois. assert, déclaré par assert.h, interrompt ce banc de tests si une comparaison est fausse. Les assertions sont désactivables avec NDEBUG : nous les utilisons pour nos tests, sans en faire une validation obligatoire de données externes.',
      example: r'''/* Fichier tarifs.h */
int prix(int quantite);

/* Fichier tarifs.c */
#include "tarifs.h"
int prix(int quantite) {
    return quantite * 4;
}

/* Fichier bonjour.c */
#include <assert.h>
#include <stdio.h>
#include "tarifs.h"
int main(void) {
    assert(prix(3) == 12);
    assert(prix(0) == 0);
    assert(prix(1) == 4);
    printf("3 cas verifies\n");
    return 0;
}''',
      walkthrough:
          'Sépare les trois fichiers dans un dossier neuf. Dans le terminal, lance gcc -std=c17 -Wall -Wextra bonjour.c tarifs.c -o bonjour, sans -DNDEBUG, puis l’exécutable après compilation réussie. Sous PowerShell, nomme-le bonjour.exe et lance .\\bonjour.exe ; sous Linux/macOS, ./bonjour. Attends 3 cas verifies. Une commande qui ne donne que bonjour.c à GCC manque la définition de prix et échoue à la liaison. Inclure tarifs.c pour la recopier n’est pas la séparation proposée.',
      task:
          'Remplace * 4 par + 4 dans tarifs.c, recompile les deux sources et constate l’assertion en échec avant le message final. Rétablis le calcul et retrouve les trois cas réussis. Essaie séparément d’omettre tarifs.c de la commande pour reconnaître une erreur de liaison.',
      question: 'Quel rôle joue tarifs.h dans cet exemple ?',
      answers: [
        'Il exécute les tests à la place de main',
        'Il contient obligatoirement une copie du corps de prix',
        'Il partage la déclaration que les sources doivent respecter',
      ],
      correct: 2,
      feedback:
          'L’en-tête annonce l’interface. tarifs.c fournit la définition et la liaison réunit les objets ; assert vérifie ensuite des cas exécutés.',
      documentTopics: [
        'gnu-c-18425003de3d890a0401',
        'https://sourceware.org/glibc/manual/latest/html_node/Consistency-Checking.html',
      ],
    ),
  ],
  'cpp': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à C++',
      language: 'C++',
      explanation:
          'C++ est un langage de programmation utilisé pour des applications, des jeux, des outils et des systèmes où le contrôle des ressources compte. Un programme est un texte d’instructions décrivant des actions. Un compilateur transforme ce texte en exécutable, un fichier que l’ordinateur peut lancer. C++ possède une bibliothèque standard avec des outils pour le texte, les collections et les sorties. Nous commencerons avec ces outils pour éviter de gérer manuellement des détails de mémoire trop tôt. Tu n’as pas besoin d’avoir étudié C : nous introduirons ici la structure du programme, les données, les variables et les décisions avant les mécanismes spécifiques de C++.',
      example: r'''#include <iostream>
int main() {
    std::cout << "Bonjour C++" << '\n';
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis le message puis personnalise-le pour relever le défi. L’étape suivante explique la compilation et le lancement. Après chaque changement enregistré, compare la sortie à ta prédiction avant de répondre au quiz. '
          r'#include rend disponibles les outils de l’en-tête iostream. main est le point de départ et les accolades entourent son corps. std::cout représente la sortie standard ; std:: précise le groupe de noms de la bibliothèque. << lui transmet le message puis le caractère de fin de ligne \n. Le point-virgule termine l’instruction. Finir main ainsi équivaut à rendre le code de réussite zéro au système ; nous gardons ce cadre pour les exemples suivants.',
      task:
          'Fais annoncer le nom d’un futur outil ou jeu que tu aimerais construire.',
      question: 'Quel outil de cet exemple écrit dans la sortie standard ?',
      answers: ['main', 'std::cout', 'Le nom iostream seul'],
      correct: 1,
      feedback:
          'std::cout est l’objet de sortie. main contient les actions de départ et iostream fournit les déclarations nécessaires.',
      documentTopics: [
        'cpp-draft: [basic.start.main] main function',
        'cpp-draft: [iostream.objects.overview] Standard iostream objects',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Compiler un premier fichier C++',
      explanation:
          'Installe un compilateur C++20. Un terminal est une fenêtre où saisir des commandes pour l’ordinateur. Sous Windows, MSYS2 propose le terminal UCRT64 et le paquet GCC ci-dessous, qui fournit g++. Sur Ubuntu, installe g++ ; sur macOS, les outils Xcode fournissent clang++, utilisable avec des options similaires. Dans un éditeur de texte, crée bonjour.cpp et copie le premier programme. Ouvre le terminal dans ce dossier. g++ traduit le fichier en exécutable ; -std=c++20 choisit la version du langage et -Wall -Wextra demandent des avertissements utiles. Lance ensuite le programme obtenu. Après chaque modification, enregistre et recompile pour que l’exécutable corresponde au texte courant.',
      example: r'''# Windows, terminal MSYS2 UCRT64 :
pacman -S mingw-w64-ucrt-x86_64-gcc
g++ --version
g++ -std=c++20 -Wall -Wextra bonjour.cpp -o bonjour
./bonjour
# Sur macOS, remplacer g++ par clang++.''',
      walkthrough:
          'Le paquet contient le compilateur C et le pilote C++ g++ ; utilise bien g++ pour ce fichier. --version confirme qu’il est accessible. -o choisit le nom du programme produit. ./bonjour lance ce programme dans le terminal indiqué ; sous Windows, il peut porter l’extension .exe. La sortie attendue est Bonjour C++. Si la compilation échoue, lis le premier diagnostic et corrige le fichier avant de relancer, afin d’éviter d’exécuter une ancienne version.',
      task:
          'Compile deux versions du message et constate que la sortie change après la nouvelle compilation.',
      question: 'Quelle option choisit ici la version C++20 ?',
      answers: ['-o', '--version', '-std=c++20'],
      correct: 2,
      feedback:
          '-std=c++20 fixe les règles du langage pour la compilation. -o nomme le résultat et --version affiche les informations du compilateur.',
      documentTopics: [
        'cpp-draft: [basic.start.main] main function',
        'professional_systems: environnement C++20; Build, profilage et revue C++',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Afficher entiers, fractions et texte',
      language: 'C++',
      explanation:
          'C++ distingue plusieurs types de valeurs. int représente des entiers, double des nombres à virgule et bool une décision true ou false. std::string est l’outil standard pour conserver du texte. Un point sert de séparateur décimal dans le code ; les guillemets doubles délimitent une chaîne. Les opérateurs +, -, * et / expriment des calculs. La division de deux int donne un entier tronqué vers zéro : 7 / 2 vaut 3. Avec 7.0, le calcul flottant produit 3.5. La sortie std::cout peut recevoir plusieurs valeurs successives avec <<, sans devoir assembler manuellement tout le message.',
      example: r'''#include <iostream>
int main() {
    std::cout << "carte" << '\n';
    std::cout << 7 / 2 << '\n';
    std::cout << 7.0 / 2 << '\n';
    std::cout << "Total : " << 3 + 4 << '\n';
}''',
      walkthrough:
          r'Le premier << envoie directement le texte carte à la sortie, sans devoir d’abord lui donner un nom. Les deux divisions affichent 3 et 3.5. La dernière ligne transmet d’abord le texte Total : , puis le nombre calculé 7 et enfin la fin de ligne. Dans cette expression, l’addition est calculée avant d’envoyer son résultat au flux. Les quotes simples autour de \n décrivent un caractère, distinct d’une chaîne entre guillemets doubles. La prochaine étape montrera comment nommer une valeur dans une variable.',
      task:
          'Affiche une phrase donnant le nombre de deux types d’objets, en transmettant textes et nombres séparément à cout.',
      question: 'Que produit 7 / 2 avec deux int ?',
      answers: ['3', '3.5', '4'],
      correct: 0,
      feedback:
          'La division entière tronque la fraction. Avec 7.0, un double intervient et le résultat devient flottant.',
      documentTopics: [
        'cpp-draft: [iostream.objects.overview] Standard iostream objects',
        'cpp-draft: [basic.fundamental] Fundamental types — int, double, bool',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Initialiser avec un type, auto et const',
      language: 'C++',
      explanation:
          'Une variable nomme une valeur d’un type précis. L’initialisation entre accolades, comme int points{3}, donne sa première valeur. Une affectation avec = la remplace ensuite si la variable est modifiable. auto demande au compilateur de déduire le type depuis l’expression initiale ; il ne rend pas ce type changeant. const interdit la modification à travers ce nom. Une déclaration auto copie généralement ici un entier : le nouveau nom ne devient pas un lien vivant vers la variable d’origine. Ces distinctions entre copie, modification et référence sont essentielles en C++. Nous les observerons d’abord avec de petits entiers.',
      example: r'''#include <iostream>
int main() {
    int points{3};
    const int bonus{2};
    auto avant = points;
    points = points + bonus;
    std::cout << avant << " " << points << '\n';
}''',
      walkthrough:
          'points reçoit 3 et bonus reçoit 2 sans autoriser une nouvelle écriture sur bonus. auto avant = points déduit int et copie 3. La ligne suivante calcule 5 puis remplace points. La sortie montre 3 et 5, séparés par un espace transmis comme chaîne. avant ne suit pas la modification, car c’est une autre valeur entière. Les accolades autour des nombres initialisent des variables ; celles autour de main regroupent les instructions du programme.',
      task:
          'Ajoute un second bonus au score et conserve un nouveau relevé avant ce deuxième changement.',
      question: 'Quel type est déduit pour auto avant = points ?',
      answers: ['std::string', 'Un type qui change', 'int'],
      correct: 2,
      feedback:
          'points est un int ; auto déduit donc int pour cette copie. L’inférence ne supprime pas le type statique.',
      documentTopics: [
        'cpp-draft: [dcl.spec.auto] Placeholder type specifiers — type deduction from initializer',
        'cpp-draft: [dcl.init.ref] References — copy versus reference',
      ],
    ),
    FoundationTopic(
      id: 'string-values',
      title: 'Conserver et copier un texte avec std::string',
      language: 'C++',
      explanation:
          'Une chaîne écrite entre guillemets permet déjà un affichage. Pour conserver un texte modifiable comme une valeur de la bibliothèque standard, utilise std::string avec son en-tête <string>. Un objet est ici une valeur d’un type, possédant des données et des opérations ; notre variable texte est un objet std::string. L’initialisation entre accolades construit cette valeur. Copier un std::string dans une autre variable conserve une valeur de texte indépendante : modifier ensuite le premier ne modifie pas la copie. + permet de construire une nouvelle chaîne à partir d’un std::string et d’un autre texte. Deux textes littéraux seuls ne bénéficient pas automatiquement de cette même addition.',
      example: r'''#include <iostream>
#include <string>
int main() {
    std::string texte{"carte"};
    auto avant = texte;
    texte = texte + " !";
    std::cout << avant << '\n';
    std::cout << texte << '\n';
}''',
      walkthrough:
          'Remplace bonjour.cpp, compile puis lance le résultat après une compilation réussie. auto déduit std::string pour avant, qui reçoit une copie du texte carte. L’expression texte + " !" construit carte !, puis = remplace texte par cette valeur. Les sorties attendues sont carte puis carte !. avant reste indépendant, comme notre copie d’entier, même si une chaîne gère davantage de données. L’en-tête <string> fournit le type et ses opérations ; ne compte pas sur leur présence indirecte par un autre en-tête. Un caractère entre quotes simples, comme la fin de ligne, reste différent de cette chaîne.',
      task:
          'Construis une pancarte avec std::string texte{"Porte"} et le complément " ouverte". Conserve avant : les deux lignes attendues sont Porte puis Porte ouverte.',
      question: 'Que devient avant lorsque texte reçoit texte + " !" ?',
      answers: [
        'Il change aussi et contient carte !',
        'Il conserve sa propre valeur carte',
        'Il devient automatiquement une référence',
      ],
      correct: 1,
      feedback:
          'auto avant = texte crée ici une copie de valeur std::string. Aucune référence n’a été demandée ; l’affectation suivante modifie seulement texte.',
      documentTopics: [
        'https://eel.is/c++draft/string.syn',
        'https://eel.is/c++draft/string.cons',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir une branche avec if',
      language: 'C++',
      explanation:
          'Une comparaison pose une question au programme. points >= 5 donne un booléen vrai ou faux en incluant le seuil cinq. if exécute son bloc lorsque la condition est vraie ; else propose le chemin contraire. Les parenthèses entourent la condition et les accolades regroupent les instructions. == compare deux valeurs ; = affecte une nouvelle valeur et ne remplit pas le même rôle. Pour des std::string, == compare leur contenu textuel. Une variable déclarée dans un bloc n’est visible que dans sa portée. Commence par des comparaisons explicites et teste les valeurs de part et d’autre de ta limite.',
      example: r'''#include <iostream>
int main() {
    int points{5};
    if (points >= 5) {
        std::cout << "Porte ouverte\n";
    } else {
        std::cout << "Collecte encore\n";
    }
}''',
      walkthrough:
          r'La comparaison 5 >= 5 est vraie : le premier bloc envoie Porte ouverte à la sortie. Le second bloc est ignoré. \n dans la chaîne ajoute une fin de ligne ; il ne s’affiche pas comme deux caractères ordinaires. Les accolades expliquent exactement quelles actions appartiennent à chaque choix. Si points devient 4, le programme affiche Collecte encore. Le test ne change pas points : il ne fait que lire sa valeur pour prendre une décision.',
      task:
          'Modifie la règle pour ouvrir avec exactement 5 points, puis compare le comportement pour 4, 5 et 6.',
      question: 'Quelle comparaison teste exactement cinq points ?',
      answers: ['points = 5', 'points == 5', 'points > 5'],
      correct: 1,
      feedback:
          '== vérifie l’égalité. = affecte une valeur et > exige strictement plus de cinq.',
      documentTopics: [
        'cpp-draft: [stmt.if] The if statement — true and false substatements',
      ],
    ),
    FoundationTopic(
      id: 'vector-basics',
      title: 'Ajouter et lire les éléments d’un vecteur',
      language: 'C++',
      explanation:
          'std::vector conserve une suite ordonnée d’éléments de même type et gère leur stockage. L’en-tête <vector> fournit ce conteneur et <int> choisit ici des entiers. Les accolades donnent les valeurs initiales. Le point sélectionne une opération de l’objet, appelée méthode : push_back ajoute une valeur à la fin, size compte les éléments et at lit une position en vérifiant les limites. Les parenthèses appellent ces opérations et contiennent leur éventuel argument. Le premier indice vaut 0 ; size ne donne pas un indice présent. Comprenons ces manipulations avant la boucle de parcours de l’étape suivante.',
      example: r'''#include <iostream>
#include <vector>
int main() {
    std::vector<int> notes{4, 8};
    notes.push_back(12);
    notes.at(0) = 5;
    std::cout << notes.size() << '\n';
    std::cout << notes.at(0) << " " << notes.at(2) << '\n';
    std::vector<int> vide{};
    std::cout << vide.size() << '\n';
}''',
      walkthrough:
          'Le programme doit afficher 3, puis 5 12, puis 0. push_back ajoute 12 après 4 et 8 ; l’affectation via at(0) remplace seulement la première valeur. Le vecteur vide ne possède aucun élément à lire. Avec trois éléments, at(3) signalerait une exception std::out_of_range : une erreur qui peut être interceptée par du code adapté. Sans traitement, elle termine ce programme. at ne crée donc pas une case manquante. L’accès notes[3] ne constitue pas une variante sûre : les crochets exigent aussi un indice valide. Nos essais gardent les lectures dans les positions effectivement présentes.',
      task:
          'Ajoute 16 avec push_back puis affiche notes.at(3) et notes.size() : attends 16 et 4. Ajoute aussi 7 au vecteur vide, dont la taille doit devenir 1.',
      question: 'Quelle opération agrandit le vecteur dans ce programme ?',
      answers: ['notes.at(0) = 5', 'notes.size()', 'notes.push_back(12)'],
      correct: 2,
      feedback:
          'push_back ajoute un élément. L’affectation à at(0) remplace une valeur existante et size ne fait que lire la taille.',
      documentTopics: [
        'https://eel.is/c++draft/vector',
        'https://eel.is/c++draft/container.reqmts',
        'https://eel.is/c++draft/sequence.reqmts',
      ],
    ),
    FoundationTopic(
      id: 'vectors',
      title: 'Utiliser un vecteur qui gère son stockage',
      language: 'C++',
      explanation:
          'std::vector est un conteneur standard pour une suite ordonnée d’éléments du même type. <int> précise ici que chaque élément est un entier. Le vecteur gère son stockage et peut s’agrandir avec push_back. size donne le nombre d’éléments et les indices commencent à 0. at permet un accès contrôlé : il signale un dépassement au lieu de laisser un accès hors limites se poursuivre. Une boucle for de parcours donne successivement chaque élément à une variable locale. Cette collection évite de gérer manuellement une allocation pour les premiers inventaires et calculs, tout en gardant les notions de longueur et d’ordre visibles.',
      example: r'''#include <iostream>
#include <vector>
int main() {
    std::vector<int> notes{4, 8};
    notes.push_back(12);
    std::cout << notes.size() << " " << notes.at(1) << '\n';
    for (int note : notes) {
        std::cout << note << '\n';
    }
}''',
      walkthrough:
          'L’en-tête vector apporte la collection. notes contient 4 et 8, puis push_back ajoute 12 à la fin. size() vaut 3 et at(1) lit le deuxième élément, 8. Les parenthèses appellent ces opérations. Dans le for, le deux-points se lit « dans » : note prend 4, 8 puis 12. Le vecteur nettoie son stockage lorsqu’il sort de sa durée de vie ; tu n’as pas de libération manuelle à ajouter pour cet exemple.',
      task:
          'Ajoute 16 à la fin du vecteur et affiche sa nouvelle taille ainsi que son dernier élément avec un indice valide.',
      question: 'Quelle valeur lit notes.at(1) ?',
      answers: ['8', '4', '12'],
      correct: 0,
      feedback:
          'Les indices commencent à 0. L’indice 1 correspond au deuxième élément, qui vaut 8.',
      documentTopics: [
        'cpp-draft: [vector.overview] Class template vector — push_back, size, at; automatic storage management',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Utiliser le résultat d’une fonction avant une référence',
      language: 'C++',
      explanation:
          'Une fonction regroupe une recette sous un nom. Le type avant le nom décrit le résultat et les paramètres entre parenthèses décrivent ses entrées. L’appel transmet des valeurs concrètes, appelées arguments. return termine cet appel et rend le résultat au code appelant. Place la définition avant main pour qu’elle soit connue lorsque main l’appelle. Avec un paramètre int, la fonction manipule ici sa propre copie d’un entier. Elle ne change pas automatiquement celui de l’appelant. Ce résultat séparé permet de distinguer un calcul qui fournit une nouvelle valeur d’une action qui modifiera plus tard une référence.',
      example: r'''#include <iostream>
int suivant(int nombre) {
    nombre = nombre + 1;
    return nombre;
}
int main() {
    int score{3};
    int resultat = suivant(score);
    std::cout << score << " " << resultat << '\n';
}''',
      walkthrough:
          'main initialise score à 3 puis appelle suivant(score). Le paramètre nombre reçoit 3, devient 4 et return rend ce nouvel entier. resultat vaut donc 4, tandis que score garde 3. La sortie montre 3 puis 4. La définition de suivant a son propre bloc ; son paramètre n’est visible que dans ce bloc. Le prochain exemple introduira int& pour demander explicitement un autre mode d’accès à l’entier de l’appelant.',
      task:
          'Calcule le score suivant à partir de 7 puis compare la valeur d’origine au résultat. Affecte ensuite ce résultat à score pour rendre la modification explicite.',
      question: 'Que reçoit resultat dans cet exemple ?',
      answers: ['4', '3', 'Une référence vers score'],
      correct: 0,
      feedback:
          'suivant renvoie l’entier 4. Son paramètre est une copie de la valeur 3 et score reste indépendant de ce calcul.',
      documentTopics: [
        'https://eel.is/c++draft/dcl.fct.def.general',
        'cpp-draft: [expr.call] Function call — parameter initialization',
      ],
    ),
    FoundationTopic(
      id: 'references-functions',
      title: 'Comprendre une référence dans une fonction',
      language: 'C++',
      explanation:
          'Une fonction regroupe une recette. Ses paramètres reçoivent les informations de l’appel et son type de retour indique le résultat éventuel. Une référence, déclarée avec &, est un autre nom pour un objet existant. Dans void ajouter(int& points), points désigne donc l’entier transmis par l’appelant au lieu d’en être une copie indépendante. Modifier cette référence modifie l’original. void indique qu’aucun résultat n’est renvoyé. Une référence doit désigner un objet valide pendant son utilisation ; elle n’en devient pas propriétaire. Cette distinction prépare le choix entre copier une valeur, observer une donnée et la modifier explicitement.',
      example: r'''#include <iostream>
void ajouter(int& points) {
    points += 2;
}
int main() {
    int score{3};
    ajouter(score);
    std::cout << score << '\n';
}''',
      walkthrough:
          'main crée score avec 3. ajouter(score) fait de son paramètre points une référence vers ce même entier. += 2 est l’abréviation de points = points + 2 : elle modifie l’original, qui devient 5. L’affichage le confirme après le retour. Le & de int& fait partie du type de paramètre ; aucun & n’est nécessaire dans l’appel. Si le paramètre était simplement int points, une copie serait modifiée et score resterait 3. Ici score reste vivant pendant tout l’appel.',
      task:
          'Retire temporairement & du paramètre, compare les sorties puis rétablis la référence pour expliquer la différence.',
      question: 'Quelle valeur possède score après ajouter(score) ?',
      answers: ['3', '2', '5'],
      correct: 2,
      feedback:
          'points est une référence vers score. L’ajout de 2 porte donc sur l’entier d’origine, qui passe de 3 à 5.',
      documentTopics: [
        'cpp-draft: [dcl.init.ref] References — initialization and assignment',
        'foundation_courses: Référencer une variable',
      ],
    ),
    FoundationTopic(
      id: 'block-lifetime',
      title: 'Repérer la portée et la fin d’une variable locale',
      language: 'C++',
      explanation:
          'La portée d’un nom est la zone du code où ce nom permet d’accéder à une donnée. Un bloc entre accolades peut être placé dans main pour limiter des variables temporaires. Une variable déclarée à l’extérieur reste utilisable dans le bloc intérieur ; une variable déclarée à l’intérieur ne devient pas accessible après sa fermeture. Pour les variables locales ordinaires de cet exemple, la fin du bloc termine aussi la vie des objets créés dedans. Les objets de bibliothèque y nettoient leurs ressources automatiquement. La prochaine étape montrera un propriétaire dont le nettoyage repose sur cette même durée de vie. Nous isolons d’abord la portée avec des entiers.',
      example: r'''#include <iostream>
int main() {
    int total{1};
    {
        int bonus{2};
        total = total + bonus;
        std::cout << bonus << '\n';
    }
    std::cout << total << '\n';
}''',
      walkthrough:
          'Le bloc intérieur crée bonus, ajoute sa valeur au total extérieur et affiche 2. À son accolade fermante, bonus termine sa vie et son nom sort de portée. total existe encore dans main et le dernier affichage montre 3. Pour observer le contrôle de portée, ajoute temporairement std::cout << bonus; juste avant l’accolade finale de main : la compilation doit refuser ce nom absent à cet endroit. Rétablis ensuite le programme et recompile avant le lancement. La valeur 3 ne disparaît pas avec bonus, car le calcul l’a déjà conservée dans total.',
      task:
          'Change bonus à 4 et prédis les sorties 4 puis 5. Provoque ensuite l’erreur de portée décrite, relève son emplacement et corrige-la pour retrouver ces sorties.',
      question:
          'Pourquoi total reste-t-il utilisable après le bloc intérieur ?',
      answers: [
        'Il a été déclaré dans le bloc extérieur main, encore actif',
        'Toutes les variables C++ vivent jusqu’à la fermeture du terminal',
        'L’affichage transforme les variables en noms globaux',
      ],
      correct: 0,
      feedback:
          'La déclaration de total appartient au bloc de main. Celle de bonus appartient seulement au bloc intérieur, déjà terminé.',
      documentTopics: [
        'https://eel.is/c++draft/basic.scope.block',
        'https://eel.is/c++draft/stmt.dcl',
      ],
    ),
    FoundationTopic(
      id: 'resources',
      title: 'Lier une ressource à la vie d’un objet',
      language: 'C++',
      explanation:
          'Une ressource est quelque chose que le programme acquiert puis doit relâcher, comme un stockage mémoire ou un fichier ouvert. C++ associe souvent cette responsabilité à un objet : quand cet objet termine sa vie, son destructeur effectue le nettoyage. Cette pratique s’appelle RAII. std::unique_ptr est un propriétaire exclusif d’un objet créé dynamiquement, c’est-à-dire dans un stockage obtenu pendant l’exécution. std::make_unique crée l’objet et son propriétaire ensemble. Ce n’est pas nécessaire pour un simple entier local, mais ce petit exemple permet d’observer le mécanisme qui sera présenté dans les leçons suivantes sans disperser des libérations manuelles.',
      example: r'''#include <iostream>
#include <memory>
int main() {
    {
        auto nombre = std::make_unique<int>(42);
        std::cout << *nombre << '\n';
    }
    std::cout << "Bloc termine\n";
}''',
      walkthrough:
          'L’en-tête memory fournit make_unique et unique_ptr. <int> choisit le type de l’objet créé et (42) lui donne sa valeur initiale. auto déduit ici le type du propriétaire. *nombre accède à l’entier possédé et affiche 42 ; ce * n’est pas une multiplication. À l’accolade du bloc intérieur, nombre termine sa vie et libère l’objet possédé. Le message Bloc termine apparaît ensuite. Aucun accès à nombre n’est autorisé depuis ce second bloc extérieur.',
      task:
          'Change la valeur possédée en 7 et repère l’accolade précise qui termine la vie de son propriétaire.',
      question: 'Quand cet unique_ptr libère-t-il l’objet qu’il possède ?',
      answers: [
        'Seulement après un appel manuel à free',
        'À chaque affichage',
        'Lors de sa destruction en fin de bloc',
      ],
      correct: 2,
      feedback:
          'Le destructeur du propriétaire libère ici l’objet en fin de portée. Ce nettoyage lié à la vie de l’objet est le principe illustré par RAII.',
      documentTopics: [
        'cpp-draft: [unique.ptr.create] Creation — make_unique',
        'cpp-draft: [unique.ptr.single.observers] operator*',
        'cpp-draft: [unique.ptr.single.dtor] Destructor',
      ],
    ),
    FoundationTopic(
      id: 'structures',
      title: 'Définir un modèle composé de valeurs',
      language: 'C++',
      explanation:
          'struct définit un type qui regroupe des membres nommés, chacun avec son type. Les membres de cette structure sont publics par défaut, donc accessibles avec le point. Profil premier{"Mina", 3} construit ici une valeur en initialisant les membres dans leur ordre de déclaration. Le point-virgule après la définition de struct est nécessaire. Initialiser second depuis premier copie ses membres ; avec un std::string et un int, les deux profils peuvent ensuite évoluer indépendamment. Cette copie n’est pas une règle de copie profonde de tous les objets possibles : des membres pointeurs ou références auraient d’autres conséquences.',
      example: r'''#include <iostream>
#include <string>
struct Profil {
    std::string nom;
    int points;
};
int main() {
    Profil premier{"Mina", 3};
    Profil second = premier;
    second.nom = "Lina";
    second.points = 5;
    std::cout << premier.nom << " : " << premier.points << '\n';
    std::cout << second.nom << " : " << second.points << '\n';
}''',
      walkthrough:
          'Remplace bonjour.cpp, compile avec g++ -std=c++20 -Wall -Wextra bonjour.cpp -o bonjour puis lance le résultat seulement après réussite, comme dans l’environnement du cours. Les sorties attendues sont Mina : 3 puis Lina : 5. second possède sa chaîne et son entier après copie. À la fin de main, ces valeurs locales arrivent en fin de vie ; std::string gère ses ressources comme les objets déjà rencontrés. Une référence Profil& second = premier créerait au contraire un autre nom pour le même profil.',
      task:
          'Teste d’abord les deux valeurs indépendantes. Remplace ensuite seulement Profil second = premier par Profil& second = premier et prédis les deux lignes identiques Lina : 5. Rétablis la copie et explique quelle déclaration correspond à un profil indépendant.',
      question: 'Quel effet a Profil second = premier dans ce modèle ?',
      answers: [
        'Une copie des membres, dont la chaîne et l’entier',
        'Toujours une référence vers premier',
        'Une copie profonde garantie pour tous les types de membres futurs',
      ],
      correct: 0,
      feedback:
          'Le modèle contient ici des valeurs dont la copie donne des membres indépendants. Une référence explicite partagerait le profil ; un autre choix de types de membres demanderait sa propre analyse.',
      documentTopics: [
        'https://eel.is/c++draft/class.pre',
        'https://eel.is/c++draft/dcl.init.aggr',
      ],
    ),
    FoundationTopic(
      id: 'handled-exceptions',
      title: 'Traiter le refus d’un accès vérifié',
      language: 'C++',
      explanation:
          'Une exception signale un échec pendant l’exécution en quittant les instructions normales jusqu’à un gestionnaire compatible. La méthode at d’un vector vérifie la position demandée et lève std::out_of_range si elle est absente. try entoure l’accès surveillé ; catch précise le type d’échec pris en charge. const std::out_of_range& reçoit une référence vers l’objet d’erreur, consultable sans le modifier. L’en-tête stdexcept déclare ce type. Ce mécanisme ne rend pas tous les accès sûrs : les crochets du vector ne fournissent pas cette vérification et sortir de leurs limites n’est pas une exception que ce catch garantirait de traiter.',
      example: r'''#include <iostream>
#include <stdexcept>
#include <vector>
int main() {
    std::vector<int> points{2, 4};
    try {
        int valeur = points.at(2);
        std::cout << valeur << '\n';
    } catch (const std::out_of_range&) {
        std::cout << "Position absente\n";
    }
    std::cout << "Fin\n";
}''',
      walkthrough:
          'Compile puis lance ce fichier entier. Le vecteur possède les indices 0 et 1 ; at(2) lève donc l’exception avant l’affichage de valeur. Les sorties attendues sont Position absente puis Fin. Le catch ne nomme pas l’objet puisqu’il n’en lit pas le détail, dont le message dépendrait de la bibliothèque du compilateur. Avec at(1), la sortie devient 4 puis Fin et le gestionnaire est ignoré. Le programme ne recommence pas l’accès après un échec.',
      task:
          'Compare at(0), at(1) et at(2), puis le vecteur vide std::vector<int> points{} avec at(0). Prédis le chemin choisi. Garde at pour ces essais hors limites et ne remplace pas ces accès par des crochets.',
      question: 'Que garantit ce catch lors d’un accès hors limites ?',
      answers: [
        'Il répare automatiquement tous les accès mémoire du programme',
        'Il intercepte le std::out_of_range levé ici par at',
        'Il donne aux crochets la même vérification que at',
      ],
      correct: 1,
      feedback:
          'Le gestionnaire traite une exception du type annoncé. Il dépend du contrat de at ; un accès invalide non vérifié ne devient pas automatiquement récupérable.',
      documentTopics: [
        'https://eel.is/c++draft/except.handle',
        'https://eel.is/c++draft/sequence.reqmts',
      ],
    ),
  ],
  'rust': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Rust',
      language: 'Rust',
      explanation:
          'Rust est un langage de programmation utilisé pour des outils, des services et des systèmes où l’on souhaite contrôler les ressources avec des vérifications fortes. Un programme est du texte ; le compilateur rustc le transforme en exécutable et refuse certaines utilisations incohérentes des données avant leur lancement. Cargo est l’outil qui organise les projets et lance ces compilations. Nous commencerons avec un message et de petits calculs. La possession et les emprunts, mots importants de Rust, seront expliqués après les valeurs et les variables dont ils parlent. Il n’est pas nécessaire de connaître C ou un autre langage pour suivre ces premières étapes.',
      example: r'''fn main() {
    println!("Bonjour Rust");
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis sa sortie puis change le message pour relever le défi. L’étape suivante prépare Cargo et le fichier à modifier. Examine ses diagnostics, compare la sortie obtenue à ta prédiction et utilise le quiz pour expliquer le résultat. '
          'fn annonce une fonction, un groupe d’instructions nommé. main est la fonction de départ et les accolades en entourent le corps. println! affiche une ligne ; le point d’exclamation signale une macro, une forme d’outil Rust qui prépare du code à la compilation. Les parenthèses contiennent le texte transmis et les guillemets en indiquent les limites. Le point-virgule termine cette instruction. Le résultat visible est simplement Bonjour Rust dans la sortie du programme.',
      task: 'Remplace le message par le nom d’un outil de ton invention.',
      question: 'Quel outil organise les projets Rust et leurs compilations ?',
      answers: ['Cargo', 'Le point-virgule', 'Le texte du message'],
      correct: 0,
      feedback:
          'Cargo prépare et exécute les opérations du projet. rustc est le compilateur qu’il utilise pour traduire le code.',
      documentTopics: [
        'rust-book: Introduction',
        'rust-book: Functions',
        'rust-book: Creating a Project with Cargo',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Rust et lancer un projet Cargo',
      explanation:
          'Installe Rust avec rustup depuis rustup.rs ; cet outil prépare le compilateur et Cargo. Sous Windows, l’installation peut demander les outils de compilation Visual Studio pour la cible MSVC : suis cette étape proposée, puis rouvre un terminal. Un terminal reçoit les commandes destinées à l’ordinateur. Vérifie rustc et cargo, puis crée un projet avec cargo new. Entre dans son dossier grâce à cd et ouvre src/main.rs dans un éditeur. C’est le fichier de départ. Remplace son contenu par notre exemple et enregistre. cargo run compile le projet puis exécute le résultat ; cargo check vérifie le code sans fabriquer l’exécutable final.',
      example: r'''rustc --version
cargo --version
cargo new atelier_rust
cd atelier_rust
cargo check
cargo run''',
      walkthrough:
          'Les versions confirment que les outils sont accessibles. cargo new crée le dossier avec src/main.rs et Cargo.toml, le fichier de description du projet. cd place le terminal dans ce dossier. cargo check recherche des erreurs et cargo run lance le programme si la compilation réussit. Tu dois voir Bonjour Rust après les messages des outils. Chaque prochain exemple complet remplace src/main.rs ; enregistre puis relance cargo run pour observer tes changements.',
      task:
          'Lance le projet, change son message et confirme le résultat avec cargo check puis cargo run.',
      question: 'Quel fichier modifier pour les exemples de ce projet ?',
      answers: [
        'Le numéro de version de rustc',
        'src/main.rs',
        'Le nom de la commande cd',
      ],
      correct: 1,
      feedback:
          'src/main.rs contient notre programme. Cargo.toml décrit le projet et les commandes servent à le vérifier ou le lancer.',
      documentTopics: [
        'rust-book: Installation',
        'rust-book: Creating a Project with Cargo',
        'rust-book: Building and Running a Cargo Project',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Afficher les valeurs et leurs calculs',
      language: 'Rust',
      explanation:
          'Rust distingue les types de données. i32 représente un entier signé sur 32 bits, u32 un entier sans valeurs négatives et f64 un nombre à virgule. bool contient true ou false. Le texte entre guillemets est une chaîne ; les nombres utilisent un point comme séparateur décimal. +, -, * et / réalisent des calculs compatibles avec les types. Une division entière tronque la fraction, tandis qu’une division flottante la conserve dans cet exemple. println! utilise une chaîne de format : chaque {} réserve une place pour une valeur transmise ensuite. Cela permet d’afficher du texte et des résultats sans les confondre.',
      example: r'''fn main() {
    println!("Entier : {}", 7 / 2);
    println!("Fraction : {}", 7.0 / 2.0);
    println!("Pret : {}", true);
}''',
      walkthrough:
          'La première instruction affiche Entier : 3. Le {} est remplacé par le résultat de 7 / 2, passé après la virgule. La deuxième utilise des flottants et affiche Fraction : 3.5. La dernière affiche le booléen true dans le message. Les accolades à l’intérieur des guillemets appartiennent au format ; celles qui entourent main délimitent le bloc. println! termine chaque sortie par un retour à la ligne.',
      task:
          'Affiche le résultat de 11 / 4 puis de 11.0 / 4.0 avec une étiquette permettant de distinguer les deux.',
      question: 'À quoi sert {} dans la chaîne de println! ?',
      answers: [
        'À créer une boucle',
        'À choisir un fichier',
        'À réserver une place pour une valeur affichée',
      ],
      correct: 2,
      feedback:
          '{} est un emplacement de format. La valeur passée après la virgule y est insérée lors de l’affichage.',
      documentTopics: [
        'rust-book: Integer Types',
        'rust-book: Data Types',
        'rust-book: Functions',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Déclarer avec let et autoriser mut',
      language: 'Rust',
      explanation:
          'Une variable est un nom associé à une valeur. En Rust, let crée une liaison non modifiable par défaut ; mut autorise sa modification. Le signe = donne une valeur au nom, après avoir calculé la partie droite. Une annotation comme : i32 précise le type ; sinon le compilateur peut souvent le déduire. Une variable numérique garde son type au fil des affectations. Les petits entiers possèdent une copie simple : let avant = points conserve l’ancienne valeur indépendamment d’un changement ultérieur de points. Cette observation servira ensuite à comparer ces copies avec le déplacement de valeurs qui gèrent un stockage comme String.',
      example: r'''fn main() {
    let mut points: i32 = 3;
    let avant = points;
    points += 2;
    println!("Avant : {}, apres : {}", avant, points);
}''',
      walkthrough:
          'points est un entier signé modifiable grâce à mut. avant reçoit une copie de 3. += 2 ajoute 2 puis remplace points par 5. Les deux emplacements {} reçoivent avant et points dans cet ordre, donc la sortie montre 3 et 5. avant n’a pas mut : tu ne peux pas lui affecter ensuite une autre valeur. Retirer mut de points ferait refuser la ligne +=, ce qui révèle précisément l’autorisation de modification.',
      task:
          'Retire mut pour lire le diagnostic, puis rétablis-le et ajoute une pénalité de 1 au score.',
      question: 'Quel mot autorise la modification de points ?',
      answers: ['mut', 'println', 'i32'],
      correct: 0,
      feedback:
          'mut autorise la mutation de la liaison. i32 décrit le type et println! sert à l’affichage.',
      documentTopics: [
        'rust-book: Variables and Mutability',
        'rust-book: Integer Types',
        'rust-book: Variables and Data Interacting with Move',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir la valeur d’un bloc avec if',
      language: 'Rust',
      explanation:
          'Une condition Rust doit être un booléen. points >= 5 compare le score au seuil et produit true ou false ; écrire simplement if points ne convient pas pour un entier. if peut être une expression qui produit la valeur d’un chemin. Dans cet usage, les deux branches doivent donner des types compatibles. Les accolades délimitent les blocs et leur dernière expression, sans point-virgule, peut être leur résultat. C’est une différence importante entre une instruction terminée et une expression utilisée comme valeur. Nous choisirons ici un texte selon le score pour l’afficher ensuite avec une seule opération de sortie.',
      example: r'''fn main() {
    let points = 5;
    let message = if points >= 5 {
        "Porte ouverte"
    } else {
        "Collecte encore"
    };
    println!("{}", message);
}''',
      walkthrough:
          'Le test est vrai, donc le premier bloc fournit la chaîne Porte ouverte. La chaîne n’a pas de point-virgule dans le bloc : elle en constitue la valeur. Le point-virgule après l’accolade finale termine en revanche l’instruction let message = ... . message conserve le résultat choisi puis println! l’affiche. Avec 4 points, le second bloc fournirait une autre chaîne du même type. Les deux chemins servent à produire une donnée utilisable après la décision.',
      task:
          'Choisis un bonus entier de 3 ou de 1 avec une expression if, puis affiche le score augmenté de ce bonus.',
      question:
          'Pourquoi omettre le point-virgule après "Porte ouverte" dans ce bloc ?',
      answers: [
        'Pour arrêter le compilateur',
        'Pour que la chaîne soit la valeur du bloc',
        'Pour rendre la variable modifiable',
      ],
      correct: 1,
      feedback:
          'La dernière expression sans point-virgule fournit la valeur du bloc. Un point-virgule transformerait ici ce résultat en instruction sans cette valeur.',
      documentTopics: [
        'rust-book: if Expressions',
        'rust-book: Statements and Expressions',
      ],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Rassembler des récompenses dans un tableau',
      language: 'Rust',
      explanation:
          'Un tableau conserve un nombre fixé de valeurs du même type. Ses valeurs se placent entre crochets, séparées par des virgules. Une annotation comme [i32; 3] signifie « trois entiers i32 » ; le point-virgule sépare le type du nombre d’éléments. Les crochets après le nom permettent de lire une position et le premier indice vaut 0. len donne le nombre d’éléments. Rust vérifie les accès : un indice invalide peut être refusé dès la compilation ou arrêter le programme lors de son exécution. Lire les valeurs présentes prépare un parcours qui évitera de calculer les indices à la main.',
      example: r'''fn main() {
    let recompenses: [i32; 3] = [2, 4, 6];
    println!("Premiere : {}", recompenses[0]);
    println!("Nombre : {}", recompenses.len());
}''',
      walkthrough:
          'Le tableau contient trois entiers. recompenses[0] lit 2 et len() fournit 3. Les positions présentes sont pourtant 0, 1 et 2 : len() n’est pas un dernier indice valide. Le point choisit la méthode len et les parenthèses l’appellent sans argument. La taille 3 fait partie du type du tableau ; pour quatre éléments, il faudrait adapter la déclaration. Les tableaux de textes et les collections extensibles viendront après cette première séquence d’entiers.',
      task:
          'Ajoute une récompense de 8, adapte la taille du type et affiche cette quatrième récompense avec son indice.',
      question: 'Que signifie [i32; 3] ?',
      answers: [
        'Un entier qui vaut toujours 3',
        'Un tableau de trois entiers i32',
        'Un tableau dont le premier indice vaut 3',
      ],
      correct: 1,
      feedback:
          'i32 est le type de chaque élément et 3 leur nombre fixé. Les positions commencent toujours à zéro.',
      documentTopics: ['rust-book-a4cc497d0a927e16c9c2'],
    ),
    FoundationTopic(
      id: 'loops',
      title: 'Additionner les récompenses avec for',
      language: 'Rust',
      explanation:
          'Une boucle for visite chaque valeur d’une collection et répète son bloc entre accolades. Elle peut parcourir notre tableau sans calculer d’indices. Un accumulateur est une variable qui garde le résultat des tours précédents : total commence à zéro avant le for puis reçoit chaque récompense. let mut autorise ce total à changer et += réalise l’addition suivie de l’affectation. Le nom de l’élément courant est local au bloc. Nous travaillons ici avec de petits entiers qui se copient simplement ; la possession d’une chaîne et les emprunts demanderont des explications séparées après ces premiers calculs.',
      example: r'''fn main() {
    let recompenses = [2, 4, 6];
    let mut total = 0;
    for recompense in recompenses {
        total += recompense;
    }
    println!("Total : {}", total);
}''',
      walkthrough:
          'recompense prend successivement 2, 4 puis 6. total passe à 2, puis 6 et enfin 12. L’affichage est placé après la boucle et montre Total : 12 une seule fois. Dans ces accolades, += se termine par un point-virgule car il s’agit d’une action de mise à jour. Nous ne réinitialisons pas total dans le bloc, ce qui permet de conserver la somme d’un passage au suivant. Aucun appel de fonction à définir n’est requis pour réaliser cette répétition.',
      task:
          'Ajoute 8 au tableau, prédis le total puis affiche aussi la récompense et la somme à chaque passage.',
      question: 'Pourquoi total est-il déclaré avec mut ?',
      answers: [
        'Pour autoriser les mises à jour successives de la somme',
        'Pour changer tous les nombres en chaînes',
        'Pour transformer le tableau en une fonction',
      ],
      correct: 0,
      feedback:
          'Chaque += remplace total par la somme précédente augmentée d’une récompense. Cette modification nécessite une variable mutable.',
      documentTopics: ['rust-book-0f2e4439e1827c004a78'],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Donner des paramètres et un résultat à une fonction',
      language: 'Rust',
      explanation:
          'Une fonction est une recette nommée qui peut recevoir des données et rendre un résultat. fn commence sa définition et les paramètres indiquent leurs types après deux-points. La flèche -> annonce le type du résultat. Le corps est un bloc dont la dernière expression peut fournir la valeur, sans point-virgule. Un appel transmet des arguments concrets aux paramètres et produit le résultat calculé. Définir la fonction ne l’exécute pas : main doit l’appeler. Cette forme convient à de petits calculs indépendants de l’affichage. return existe aussi pour rendre une valeur immédiatement, mais la dernière expression suffit dans notre recette simple.',
      example: r'''fn doubler(nombre: i32) -> i32 {
    nombre * 2
}
fn main() {
    let resultat = doubler(6);
    println!("{}", resultat);
}''',
      walkthrough:
          'nombre: i32 décrit l’entrée et -> i32 annonce une sortie entière. L’appel doubler(6) donne 6 à nombre. Le produit 12 est la dernière expression du corps, donc devient le résultat. resultat reçoit 12 et println! l’affiche. Ajouter un point-virgule après nombre * 2 ferait perdre ce résultat de bloc et provoquerait une incompatibilité avec i32. Les points-virgules du corps de main terminent au contraire des instructions dont nous ne voulons pas utiliser la valeur comme retour.',
      task:
          'Crée une fonction tripler avec le même type et vérifie ses résultats pour 0, 4 puis -2.',
      question: 'Quel symbole annonce le type de sortie de la fonction ?',
      answers: [':', '!', '->'],
      correct: 2,
      feedback:
          '-> précède le type de retour. Les deux-points précèdent les types de paramètres et ! signale une macro comme println!.',
      documentTopics: [
        'rust-book: Functions',
        'rust-book: Parameters',
        'rust-book: Functions with Return Values',
      ],
    ),
    FoundationTopic(
      id: 'ownership',
      title: 'Comprendre qui possède une chaîne',
      language: 'Rust',
      explanation:
          'La possession décrit qui est responsable d’une valeur et de la fin de sa vie. Une valeur possède un propriétaire ; quand ce propriétaire sort de sa portée, les ressources correspondantes sont libérées. String est une chaîne qui gère un stockage modifiable ; String::from construit cette valeur depuis un texte. Contrairement aux petits entiers copiés précédemment, une affectation ordinaire de String déplace ici la possession vers le nouveau nom. L’ancien nom ne peut plus être utilisé comme s’il possédait encore la chaîne. Rust vérifie cette règle à la compilation pour éviter plusieurs utilisations incompatibles du même stockage.',
      example: r'''fn main() {
    let a = String::from("carte");
    let b = a;
    println!("{}", b);
}''',
      walkthrough:
          'String::from construit une chaîne dont a est d’abord propriétaire. Les deux deux-points choisissent une opération associée au type String. let b = a déplace cette possession vers b ; ce n’est pas la duplication indépendante observée avec un i32. L’affichage de b est autorisé et montre carte. Ajouter ensuite un affichage de a serait refusé, car a a été déplacé. Lorsque main se termine, b sort de portée et la chaîne possédée est libérée.',
      task:
          'Ajoute temporairement un affichage de a après le déplacement, lis le diagnostic puis remplace-le par l’affichage de b.',
      question: 'Qui possède la String après let b = a ?',
      answers: ['b', 'a et b indépendamment', 'Personne'],
      correct: 0,
      feedback:
          'La possession a été déplacée vers b. Une duplication demanderait une opération explicite, comme clone, dont le coût et l’utilité doivent être réfléchis.',
      documentTopics: [
        'rust-book: Ownership Rules',
        'rust-book: Variables and Data Interacting with Move',
      ],
    ),
    FoundationTopic(
      id: 'borrowing',
      title: 'Observer une valeur avec un emprunt',
      language: 'Rust',
      explanation:
          'Un emprunt permet de donner accès à une valeur sans déplacer sa possession. La référence partagée &nom peut être utilisée pour lire ce que nom possède, tout en laissant nom responsable de la valeur. Une référence Rust doit rester valide pendant son utilisation, ce que le compilateur vérifie. Les emprunts partagés permettent l’observation ; un emprunt mutable &mut donne un accès de modification exclusif sous des règles supplémentaires. Nous commencerons avec deux lectures compatibles. Cette différence entre possession et accès aide à comprendre pourquoi une fonction peut recevoir des données sans toujours consommer leur propriétaire et pourquoi ajouter des copies n’est pas nécessaire à chaque lecture.',
      example: r'''fn main() {
    let nom = String::from("Mina");
    let vue = &nom;
    println!("Proprietaire : {}, vue : {}", nom, vue);
}''',
      walkthrough:
          'nom possède la chaîne. Le & de &nom crée une référence partagée, conservée dans vue. La possession n’a pas été déplacée : nom reste donc utilisable. println! lit la chaîne via les deux accès et affiche Mina deux fois. vue ne possède pas une deuxième chaîne indépendante ; elle permet d’observer celle qui existe déjà. La fin de main termine les accès avant la destruction de la valeur, selon les vérifications de Rust.',
      task:
          'Compare ce code avec let vue = nom sans &, puis rétablis l’emprunt pour pouvoir afficher les deux noms.',
      question: 'Pourquoi nom reste-t-il utilisable après let vue = &nom ?',
      answers: [
        'Toute String est copiée automatiquement',
        'vue est un emprunt partagé',
        'La mémoire n’est jamais libérée en Rust',
      ],
      correct: 1,
      feedback:
          'Le & crée un emprunt partagé et ne déplace pas la possession. nom reste responsable de la chaîne.',
      documentTopics: [
        'rust-book: References and Borrowing',
        'rust-book: Ownership Rules',
      ],
    ),
    FoundationTopic(
      id: 'mutable-borrow',
      title: 'Modifier une chaîne au moyen d’un emprunt exclusif',
      language: 'Rust',
      explanation:
          'Un emprunt partagé autorisait les lectures. Pour modifier une valeur empruntée, utilise une référence mutable &mut. La variable propriétaire doit elle aussi autoriser la mutation avec let mut. Dans un paramètre, &mut String annonce un accès temporaire de modification sans transfert de possession. Pendant cet accès, une autre référence vers la même valeur ne peut pas rester utilisée en concurrence avec lui ; le compilateur vérifie les usages, notamment la dernière lecture d’un emprunt partagé. push_str ajoute du texte à une String existante. Cette méthode agit à travers la référence mutable. Une fonction sans flèche de retour ne fournit pas ici de résultat utile à conserver.',
      example: r'''fn completer(nom: &mut String) {
    nom.push_str(" !");
}
fn main() {
    let mut nom = String::from("Mina");
    completer(&mut nom);
    println!("{}", nom);
}''',
      walkthrough:
          'cargo check doit accepter cette version ; cargo run doit afficher Mina !. Le nom de main garde la possession de la chaîne. L’appel lui emprunte un accès mutable pour la durée utile de completer. Dans cette fonction, le point appelle push_str à travers cet accès et ajoute espace puis point d’exclamation. Après l’appel, main peut relire nom. Pour essayer un conflit, insère let vue = &nom; avant completer, puis affiche vue après cet appel : cargo check doit refuser la mutation pendant cet emprunt encore utilisé. Déplace cette lecture avant completer pour terminer son usage avant la modification.',
      task:
          'Provoque puis corrige le conflit d’emprunts décrit. Dans la version corrigée, attends Mina lors de la lecture de vue avant l’appel, puis Mina ! lors de la lecture finale de nom.',
      question: 'Que reçoit le paramètre &mut String de completer ?',
      answers: [
        'Une nouvelle chaîne indépendante copiée automatiquement',
        'La possession définitive de nom',
        'Un accès temporaire exclusif permettant de modifier la chaîne',
      ],
      correct: 2,
      feedback:
          '&mut permet la modification par emprunt. La possession reste à main ; les autres usages de références doivent respecter l’exclusivité pendant cet accès.',
      documentTopics: ['rust-book-2b248113855e7b91c4bb'],
    ),
    FoundationTopic(
      id: 'option-values',
      title: 'Traiter une valeur présente ou absente avec Option',
      language: 'Rust',
      explanation:
          'Option représente la présence ou l’absence d’une donnée. C’est une énumération, un type dont la valeur prend l’une de plusieurs formes appelées variantes. Option<i32> peut contenir Some avec un entier ou None sans entier. Les chevrons choisissent le type de la donnée éventuelle ; Some(0) est donc une vraie valeur présente, différente de None. match reconnaît la variante et choisit l’action correspondante. Le motif Some(nombre) donne un nom local à l’entier contenu. La flèche => relie ce motif à l’action et les virgules séparent les branches. Traiter les deux formes prépare le même raisonnement avec les réussites et erreurs de Result.',
      example: r'''fn main() {
    let recompense: Option<i32> = Some(0);
    match recompense {
        Some(nombre) => println!("Recue : {}", nombre),
        None => println!("Aucune recompense"),
    }
}''',
      walkthrough:
          'La version proposée doit afficher Recue : 0. Some(0) contient un entier et match choisit la première branche ; nombre vaut zéro dans cette action. Remplace Some(0) par None : seul Aucune recompense doit apparaître. L’annotation Option<i32> indique encore quel type serait présent, même quand None ne contient aucune valeur permettant de le déduire. Le compilateur demande de couvrir les variantes : retirer la branche None rendrait ce match incomplet. Tu ne peux pas additionner directement recompense à 1 comme un i32 ; il faut d’abord récupérer l’entier dans le chemin Some.',
      task:
          'Prédis puis teste Some(0), Some(5) et None : attends Recue : 0, Recue : 5 et Aucune recompense. Retire temporairement la branche None, lis le diagnostic de cargo check puis rétablis-la.',
      question: 'Quelle différence existe entre Some(0) et None ?',
      answers: [
        'La première forme contient zéro, la seconde ne contient aucun entier',
        'Ces deux formes signifient toujours un échec numérique',
        'None contient automatiquement le nombre zéro',
      ],
      correct: 0,
      feedback:
          'Option sépare absence et contenu. Zéro est une valeur i32 présente dans Some ; la variante None ne contient aucun i32.',
      documentTopics: [
        'rust-book-038c56a41986acb4c43a',
        'rust-book-3fbd5f9b97ffc51478f2',
      ],
    ),
    FoundationTopic(
      id: 'vectors',
      title: 'Agrandir un Vec et traiter une position absente',
      language: 'Rust',
      explanation:
          'Le tableau avait une taille fixée dans son type. Vec<i32> est une collection d’entiers dont le nombre d’éléments peut évoluer. La macro vec! construit ses premières valeurs et push ajoute une valeur à la fin ; mut autorise cette modification. len donne la longueur. La méthode get cherche un indice en renvoyant Option<&i32> : Some contient un emprunt partagé de l’élément présent et None décrit une position absente. Le & indique le même principe de lecture empruntée déjà rencontré. match permet ainsi de traiter un indice absent sans provoquer l’arrêt qu’un accès direct hors limites pourrait déclencher.',
      example: r'''fn main() {
    let mut nombres: Vec<i32> = vec![2, 4];
    nombres.push(6);
    println!("Nombre : {}", nombres.len());
    let position = 2;
    match nombres.get(position) {
        Some(nombre) => println!("Trouve : {}", nombre),
        None => println!("Position absente"),
    }
}''',
      walkthrough:
          'push ajoute 6 et le premier affichage doit montrer Nombre : 3. L’indice 2 existe et contient 6 ; get produit Some avec une référence à cet entier, puis la première branche affiche Trouve : 6. Avec position égal à 3, seule Position absente suit la longueur, car les indices présents sont 0, 1 et 2. Le vecteur reste propriétaire de ses éléments et l’emprunt sert à cette lecture. Termine l’ajout avant de garder un tel emprunt : push pourrait déplacer le stockage et Rust refuse une modification incompatible avec une référence encore utilisée.',
      task:
          'Teste les positions 0, 2 et 3 : après Nombre : 3, attends Trouve : 2, Trouve : 6 puis Position absente. Ajoute 8 avant match et vérifie que la position 3 devient présente.',
      question: 'Que renvoie nombres.get(3) dans la version à trois éléments ?',
      answers: [
        'Some contenant automatiquement zéro',
        'None, que match peut traiter',
        'La longueur du vecteur',
      ],
      correct: 1,
      feedback:
          'La position 3 serait la quatrième. get représente son absence par None ; cette recherche ne confond pas un indice absent et un élément égal à zéro.',
      documentTopics: [
        'rust-book-ad3f7b0a84b4594dfb54',
        'rust-book-94382fc49bfb3434ded1',
        'rust-book-385eabb930e384a0325e',
      ],
    ),
    FoundationTopic(
      id: 'results',
      title: 'Traiter une conversion réussie ou refusée',
      language: 'Rust',
      explanation:
          'Une conversion de texte en nombre peut réussir ou échouer. Rust représente souvent ces deux possibilités par Result : Ok contient le résultat réussi et Err l’erreur. parse::<i32>() tente ici d’obtenir un entier ; la partie ::<i32> précise le type visé par cette conversion. match examine la possibilité reçue et choisit la branche correspondante. Un motif comme Ok(nombre) récupère la valeur pour le bloc choisi ; Err(erreur) récupère l’information d’échec. Les deux cas sont traités explicitement, ce qui évite de confondre une erreur avec zéro. Le compilateur vérifie que match couvre les possibilités nécessaires avant d’accepter le programme.',
      example: r'''fn main() {
    let resultat = "12".parse::<i32>();
    match resultat {
        Ok(nombre) => println!("Suivant : {}", nombre + 1),
        Err(erreur) => println!("Nombre invalide : {}", erreur),
    }
}''',
      walkthrough:
          'La chaîne "12" est convertible en entier : resultat contient donc Ok(12). Comme avec Option, match reconnaît une variante et donne sa donnée au nom de la branche. Ici nombre vaut 12. La flèche => relie le motif à l’action, puis la virgule sépare les branches. L’affichage montre Suivant : 13. Avec "dragon", parse produirait Err et la seconde branche afficherait le diagnostic de conversion. Option décrivait une présence ou une absence ; Result conserve ici soit la réussite soit une information expliquant l’échec. Ces variantes ne sont pas des messages recherchés dans une chaîne.',
      task:
          'Teste "12", "0" puis "dragon" et repère la branche choisie avant chaque exécution.',
      question: 'Quelle branche traite une conversion réussie ?',
      answers: [
        'Ok(nombre)',
        'Err(erreur)',
        'Les deux branches à chaque appel',
      ],
      correct: 0,
      feedback:
          'Ok contient le résultat utile de la conversion. Err décrit son échec ; match choisit une seule des branches correspondantes.',
      documentTopics: [
        'rust-book: Recoverable Errors with Result',
        'rust-book: The match Control Flow Construct',
      ],
    ),
    FoundationTopic(
      id: 'structures',
      title: 'Regrouper des champs dans un type propre au programme',
      language: 'Rust',
      explanation:
          'struct définit un type dont les champs portent des noms et des types. Une instance est une valeur concrète de cette structure. Profil { nom: ..., points: ... } fournit ici les deux champs et le point les consulte. mut rend l’instance modifiable : Rust ne rend pas un champ modifiable séparément dans cette déclaration. Le champ nom contient une String possédée ; les règles de propriété déjà apprises continuent donc de s’appliquer à ce nouveau type. Regrouper des champs n’ajoute pas une copie automatique : déplacer la structure déplace aussi ses données possédées.',
      example: r'''struct Profil {
    nom: String,
    points: u32,
}
fn main() {
    let mut profil = Profil {
        nom: String::from("Mina"),
        points: 3,
    };
    profil.points = profil.points + 2;
    println!("{} : {}", profil.nom, profil.points);
    let suivant = profil;
    println!("{} : {}", suivant.nom, suivant.points);
}''',
      walkthrough:
          'Remplace src/main.rs dans le projet Cargo et lance cargo check puis cargo run après réussite. u32 est un entier non signé sur 32 bits, suffisant pour les petites quantités positives choisies ici. Le champ points devient 5 et la première ligne attendue est Mina : 5. L’affectation à suivant déplace la structure ; la seconde ligne est également Mina : 5. Le programme ne relit pas profil après le déplacement. println emprunte ici ce qu’il affiche, ce qui permet la première lecture avant le déplacement.',
      task:
          'Ajoute provisoirement println!("{}", profil.nom) après la lecture de suivant et observe le refus de cargo check pour la valeur déplacée. Retire cette ligne, puis change les points de suivant en le déclarant mut ; conserve la lecture du premier profil avant son déplacement.',
      question:
          'Que fait let suivant = profil pour cette structure avec String ?',
      answers: [
        'Une copie profonde automatique de toutes les données',
        'Un déplacement qui interdit de relire profil comme auparavant',
        'Une conversion de nom en entier',
      ],
      correct: 1,
      feedback:
          'La structure n’implémente pas Copy et contient une String possédée. Son affectation déplace la valeur ; les règles de propriété restent actives dans les modèles de données.',
      documentTopics: ['rust-book-d5223dd1e1656988db21'],
    ),
    FoundationTopic(
      id: 'file-propagation',
      title: 'Propager une erreur de fichier avec le point d’interrogation',
      language: 'Rust',
      explanation:
          'Une fonction peut rendre un Result au lieu de décider elle-même du message d’erreur. Result<String, io::Error> annonce soit un texte réussi, soit une erreur d’entrée ou de sortie. use std::fs et use std::io rendent disponibles les outils de fichiers et le nom de ce type d’erreur. fs::read_to_string ouvre, lit puis ferme le petit fichier demandé et exige un texte UTF-8 valide. Placé après son Result, ? extrait le texte en cas de Ok ; en cas de Err, il quitte immédiatement la fonction en transmettant l’erreur à son appelant. Il ne l’ignore pas et ne recommence pas la lecture.',
      example: r'''use std::fs;
use std::io;

fn lire_note() -> Result<String, io::Error> {
    let contenu = fs::read_to_string("notes-atelier.txt")?;
    Ok(contenu)
}

fn main() {
    match lire_note() {
        Ok(texte) => print!("{}", texte),
        Err(_) => println!("Lecture impossible"),
    }
}''',
      walkthrough:
          'Crée notes-atelier.txt en UTF-8 à la racine du projet, à côté de Cargo.toml, avec Carte trouvee suivi d’un retour à la ligne. Lance cargo run depuis cette racine après cargo check : la sortie attendue reproduit la ligne. print! ne rajoute pas de retour à la ligne. Si le fichier manque, ? transmet Err avant Ok(contenu) ; main choisit alors Lecture impossible. Le motif _ ignore ici le détail de l’erreur, tout en traitant son existence. Un fichier vide réussit avec une String vide. La fonction charge tout le petit fichier en mémoire.',
      task:
          'Compare un fichier d’une ligne, le fichier vide puis un nom absent choisi dans read_to_string. Prédis la ligne, aucune sortie et le message d’échec. Explique pourquoi ? peut être utilisé dans lire_note qui renvoie Result, alors que main renvoie ici ().',
      question: 'Que fait ? si read_to_string renvoie Err ?',
      answers: [
        'Il quitte lire_note en propageant l’erreur',
        'Il remplace le contenu par une chaîne vide',
        'Il transforme Err en Ok',
      ],
      correct: 0,
      feedback:
          'Le chemin d’erreur revient à l’appelant avant la dernière expression Ok. C’est ensuite match dans main qui décide de l’affichage.',
      documentTopics: [
        'rust-book-1f69ddeb3f664a853bf6',
        'rust-book-c9eb74a2b60d5390a354',
      ],
    ),
    FoundationTopic(
      id: 'unit-tests',
      title: 'Exécuter une attente avec cargo test',
      language: 'Rust',
      explanation:
          'Un test est une fonction qui appelle le code et vérifie un résultat attendu. L’attribut #[test], écrit au-dessus d’une fonction, la fait reconnaître par cargo test. assert_eq! compare deux valeurs et signale un échec avec leurs valeurs si elles diffèrent. Nous testons ici des entiers, qui possèdent déjà les opérations nécessaires à cette comparaison. cargo run lance main ; il ne lance pas les fonctions marquées comme tests. Pour ce premier exercice, les tests restent au même niveau que prix dans src/main.rs, ce qui évite d’exiger encore un module ou des imports de test.',
      example: r'''fn prix(quantite: i32) -> i32 {
    quantite * 4
}

fn main() {
    println!("{}", prix(3));
}

#[test]
fn trois_billets() {
    assert_eq!(prix(3), 12);
}

#[test]
fn aucun_billet() {
    assert_eq!(prix(0), 0);
}

#[test]
fn un_billet() {
    assert_eq!(prix(1), 4);
}''',
      walkthrough:
          'Remplace src/main.rs puis lance cargo test : le rapport attendu indique trois tests réussis. Leur ordre et les détails du compilateur peuvent varier. cargo run affiche seulement 12. Remplace * 4 par + 4 et relance cargo test : les tests doivent échouer, avec un résultat obtenu différent de l’attente. La macro de comparaison reste active dans les tests optimisés aussi. Une réussite couvre ces cas de petites quantités ; elle ne prouve pas les règles métier ni tous les débordements possibles.',
      task:
          'Observe les tests réussis puis la panne volontaire avec + 4. Rétablis la multiplication, ajoute un test deux_billets avec prix(2) attendu à 8 et retrouve quatre tests réussis. Conserve le diagnostic de la régression pour expliquer ce que chaque test détecte.',
      question: 'Qu’est-ce qui fait découvrir trois_billets par cargo test ?',
      answers: [
        'Le seul nom contenant billets',
        'La présence de main dans le fichier',
        'L’attribut #[test] placé au-dessus de la fonction',
      ],
      correct: 2,
      feedback:
          'L’attribut désigne la fonction de test. Son corps réalise l’appel et la comparaison ; main sert au lancement ordinaire, séparé de ces tests.',
      documentTopics: [
        'rust-book-3bb1c23ae17ca58945ad',
        'rust-book-84e1aed468d60b749f66',
      ],
    ),
  ],
  'assembly': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à l’assembleur',
      language: 'Assembly',
      explanation:
          'Un programme est une suite d’instructions qui décrit des actions à réaliser. L’assembleur permet d’écrire ces instructions très près de celles du processeur, la partie de l’ordinateur qui effectue les calculs. Il dépend de la famille de processeur et du système utilisé. Nous choisirons x86-64, la syntaxe NASM et Linux pour avoir un cadre précis ; ces exemples ne se lancent pas directement comme des programmes Windows ou ARM. Un registre est une petite zone de travail du processeur où placer des nombres. Notre premier programme calcule dans un registre puis termine avec ce nombre comme code de sortie, une information que le terminal peut lire. Aucun cours de C préalable n’est nécessaire.',
      example: r'''global _start
section .text
_start:
    mov edi, 4
    add edi, 3
    mov eax, 60
    syscall''',
      walkthrough:
          'Mode d’emploi : trace les valeurs après chaque instruction, prédis le code de sortie puis change un seul nombre. L’étape suivante prépare Linux, l’assemblage et la lecture de ce code. Compare le résultat observé à ta trace avant de répondre au quiz. '
          'global rend le point de départ _start visible à l’outil de liaison. section .text annonce les instructions ; _start: est une étiquette, un nom de position. mov edi, 4 place 4 dans le registre edi, puis add lui ajoute 3. La destination est à gauche de la virgule. Sur Linux x86-64, eax = 60 sélectionne la demande de fin et edi fournit son code. syscall demande cette action au système. Aucun texte n’est affiché ; le code de sortie vaut 7.',
      task:
          'Prédis le code de sortie en remplaçant 4 par 6, sans modifier l’ajout de 3.',
      question: 'Que contient edi après les deux instructions de calcul ?',
      answers: ['4', '3', '7'],
      correct: 2,
      feedback:
          'mov initialise edi à 4 et add lui ajoute 3. Le résultat est donc 7 avant la demande de fin du programme.',
      documentTopics: [
        'nasm-manual: 1.1. What Is NASM?',
        'nasm-manual: 3.1. Layout of a NASM Source Line',
        'professional_systems: Appels externes et système — Linux x86-64',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Assembler et lancer dans Linux x86-64',
      explanation:
          'Utilise un Linux x86-64, par exemple Ubuntu dans WSL sous Windows sur un ordinateur x64. Un processeur ARM nécessite un environnement x86-64 adapté pour ces exemples. Dans Ubuntu, installe nasm et binutils avec le gestionnaire apt. Un terminal est une fenêtre de commandes ; ouvre-le dans un dossier atelier-asm. Enregistre le premier programme dans bonjour.asm avec un éditeur de texte. NASM traduit les instructions en fichier objet .o ; ld, l’éditeur de liens, transforme cet objet en exécutable. Lance l’exécutable puis lis immédiatement son code de sortie. Nous utiliserons ce petit résultat numérique avant de préparer une vraie sortie textuelle.',
      example: r'''sudo apt install nasm binutils
nasm -v
nasm -f elf64 bonjour.asm -o bonjour.o
ld bonjour.o -o bonjour
./bonjour
echo $?''',
      walkthrough:
          r'nasm -v confirme la version. -f elf64 choisit le format objet Linux x86-64 et -o nomme le fichier produit. ld prépare ensuite bonjour à partir de bonjour.o. ./bonjour exécute le programme sans texte visible. Dans ce terminal Linux, echo $? affiche le code du programme précédent : 7 avec notre calcul initial. Saisis cette dernière commande immédiatement après le lancement, car une autre commande remplacerait le code mémorisé. Les commandes ne vont pas dans le fichier .asm.',
      task:
          'Obtiens le code 9 avec une modification du calcul, en répétant assemblage, liaison puis lancement.',
      question: 'Quel rôle joue ld dans cette procédure ?',
      answers: [
        'Créer l’exécutable à partir du fichier objet',
        'Afficher automatiquement les registres',
        'Modifier le code source',
      ],
      correct: 0,
      feedback:
          'ld assure la liaison pour produire l’exécutable. NASM a d’abord créé le fichier objet contenant les instructions assemblées.',
      documentTopics: [
        'nasm-manual: 2.1. NASM Command-Line Syntax',
        'nasm-manual: 2.1.2. The -f Option: Output File Format',
        'nasm-manual: 2.1.27. The -v Option: Display Version Info',
      ],
    ),
    FoundationTopic(
      id: 'bits-numbers',
      title: 'Lire bits, octets et bases numériques',
      language: 'Assembly',
      explanation:
          'Un bit est une position qui vaut 0 ou 1 ; un octet regroupe huit bits. Le processeur représente les données avec ces positions, y compris les nombres et les codes du texte. L’écriture décimale habituelle utilise dix chiffres ; l’écriture binaire utilise seulement 0 et 1. NASM reconnaît le préfixe 0b pour le binaire et 0x pour l’hexadécimal, une écriture compacte à seize symboles. Ces écritures peuvent représenter le même nombre : 5, 0b101 et 0x5 sont équivalents. Nous garderons de petits codes de sortie, car le terminal n’en expose ici que les huit bits de poids faible.',
      example: r'''global _start
section .text
_start:
    mov edi, 0b101
    add edi, 0x2
    mov eax, 60
    syscall''',
      walkthrough:
          r'0b101 représente cinq : un groupe de quatre et une unité. 0x2 représente deux. mov place donc 5 dans edi, puis add produit 7, comme avec les écritures décimales. eax = 60 reste la sélection Linux de fin du programme ; le préfixe choisi pour le calcul ne change pas l’action demandée. Après assemblage et lancement, echo $? doit montrer 7. Les préfixes appartiennent au texte source et ne sont pas des messages affichés.',
      task:
          'Remplace 0b101 par 5 puis par 0x5 et vérifie que le même résultat est conservé.',
      question: 'Quel nombre décimal est représenté par 0b101 ?',
      answers: ['101', '5', '3'],
      correct: 1,
      feedback:
          'Les positions binaires valent ici 4, 2 et 1. 101 active 4 et 1, ce qui donne 5.',
      documentTopics: [
        'nasm-manual: 3.4.1. Numeric Constants',
        'nasm-manual: 13.1. Register Names in 64-bit Mode',
      ],
    ),
    FoundationTopic(
      id: 'registers',
      title: 'Suivre les valeurs des registres',
      language: 'Assembly',
      explanation:
          'Les registres sont des zones de calcul nommées du processeur. rax et rdi ont une largeur de 64 bits ; eax et edi en désignent les parties basses de 32 bits. En mode x86-64, écrire dans un registre 32 bits remet aussi à zéro la moitié haute du registre 64 bits correspondant. mov copie la source vers la destination et n’efface pas la source. Une addition modifie sa destination. Il n’y a pas ici de déclaration de variable comme dans d’autres langages : les registres existent déjà et tu dois suivre leurs valeurs. Une petite trace après chaque instruction évite de leur attribuer un ancien résultat.',
      example: r'''global _start
section .text
_start:
    mov eax, 4
    mov edi, eax
    add edi, 3
    mov eax, 60
    syscall''',
      walkthrough:
          'Après la première instruction, eax vaut 4. mov edi, eax copie 4 dans edi sans modifier eax. add change ensuite edi en 7, alors qu’eax garde encore 4. La ligne suivante remplace eax par 60 pour sélectionner la fin Linux. Les mêmes registres ont donc des rôles différents selon le moment ; le processeur ne conserve pas leur ancien sens. Le code final transmis par edi est 7, observable après le lancement.',
      task:
          'Dessine un tableau avec une colonne eax et une colonne edi, puis remplis leurs valeurs après chaque instruction.',
      question: 'Que fait mov edi, eax quand eax contient 4 ?',
      answers: [
        'Il additionne edi et eax',
        'Il efface eax',
        'Il copie 4 vers edi',
      ],
      correct: 2,
      feedback:
          'En syntaxe Intel NASM, la destination est à gauche. mov copie la valeur de eax dans edi sans effacer la source.',
      documentTopics: [
        'nasm-manual: 13.1. Register Names in 64-bit Mode',
        'nasm-manual: 3.1. Layout of a NASM Source Line',
      ],
    ),
    FoundationTopic(
      id: 'memory-text',
      title: 'Placer du texte en mémoire et l’afficher',
      language: 'Assembly',
      explanation:
          'La mémoire conserve des suites d’octets à des adresses. Une étiquette peut nommer une position contenant des données, tandis qu’un registre transporte l’adresse de cette position. db déclare des octets initialisés ; un texte ASCII comme "OK" occupe ici deux octets et 10 représente une fin de ligne. Pour afficher ces trois octets sur Linux x86-64, la demande write utilise eax = 1, edi = 1 pour la sortie standard, rsi pour l’adresse et edx pour la longueur. lea calcule une adresse sans lire les données. Les crochets d’un chargement mov auraient au contraire demandé de lire la mémoire désignée.',
      example: r'''global _start
section .data
message: db "OK", 10
section .text
_start:
    mov eax, 1
    mov edi, 1
    lea rsi, [rel message]
    mov edx, 3
    syscall
    mov eax, 60
    mov edi, 0
    syscall''',
      walkthrough:
          'section .data place les octets du message et .text reprend les instructions. lea rsi, [rel message] calcule une adresse relative au code, sans lire le contenu. edx = 3 fournit la longueur de "OK" plus la fin de ligne. Le premier syscall demande donc l’écriture de ces octets. Le second termine avec le code zéro. La longueur est comptée en octets : les caractères non ASCII peuvent en utiliser plusieurs, donc garde ici ce texte simple pour suivre le calcul.',
      task:
          'Remplace OK par SALUT et adapte la longueur à six octets en comptant la fin de ligne.',
      question: 'Que calcule lea rsi, [rel message] ?',
      answers: [
        'L’adresse du message',
        'La longueur automatique du message',
        'La somme des caractères',
      ],
      correct: 0,
      feedback:
          'lea calcule une adresse. Elle ne lit pas les octets du texte et n’en calcule pas la longueur.',
      documentTopics: [
        'nasm-manual: 3.2.1. Dx: Declaring Initialized Data',
        'nasm-manual: 3.3. Effective Addresses',
        'professional_systems: Appels externes et système',
      ],
    ),
    FoundationTopic(
      id: 'branches',
      title: 'Comparer et choisir un saut',
      language: 'Assembly',
      explanation:
          'Le processeur choisit aussi des chemins, mais les instructions de comparaison et de saut sont séparées. cmp compare deux opérandes et met à jour des indicateurs, de petites informations décrivant le résultat. je saute vers une étiquette lorsque les valeurs comparées étaient égales. Une étiquette se termine par deux-points et désigne une position d’instruction. jmp saute sans condition. Le programme ne possède pas de bloc if implicite : il suit les instructions dans l’ordre sauf lorsqu’un saut change sa position. Commence par l’égalité ; les comparaisons d’ordre demanderont aussi de préciser si les nombres sont signés ou non signés.',
      example: r'''global _start
section .text
_start:
    mov edi, 5
    cmp edi, 5
    je egal
    mov edi, 0
    jmp fin
egal:
    mov edi, 1
fin:
    mov eax, 60
    syscall''',
      walkthrough:
          'cmp constate l’égalité entre edi et 5. je prend donc le saut vers egal et évite le chemin qui mettrait edi à zéro. À egal, edi devient 1. L’exécution continue ensuite à fin et termine avec le code 1. Si la première valeur était 4, je ne sauterait pas ; edi deviendrait 0 puis jmp éviterait le chemin egal. Les noms d’étiquettes ne réalisent pas d’action seuls : ils indiquent les destinations des sauts.',
      task:
          'Teste les valeurs de départ 4 et 5, puis change le nombre recherché dans cmp pour inventer un code secret.',
      question: 'Quand je egal prend-il le saut dans cet exemple ?',
      answers: [
        'Quand edi est forcément nul',
        'Quand la comparaison précédente constate l’égalité',
        'À chaque passage sans condition',
      ],
      correct: 1,
      feedback:
          'je utilise les indicateurs établis par cmp et saute en cas d’égalité. jmp est le saut inconditionnel.',
      documentTopics: [
        'nasm-manual: 3.1. Layout of a NASM Source Line',
        'professional_systems: Arithmétique et indicateurs',
        'foundation_courses: Suivre un saut conditionnel',
      ],
    ),
    FoundationTopic(
      id: 'loops',
      title: 'Construire une petite boucle par un saut',
      language: 'Assembly',
      explanation:
          'Une boucle répète des instructions en revenant vers une position déjà visitée. Il faut une valeur de départ, une progression et un test qui finit par arrêter le retour. Nous utiliserons edi comme compteur et cmp avant un saut jl, « jump if less », qui compare ici des entiers signés. Une boucle assembleur ne connaît pas automatiquement la taille d’un tableau ou l’intention du programme : les bornes doivent être explicites. Pour commencer, compte seulement jusqu’à trois, sans lire de mémoire. Une trace manuelle de chaque passage permet de vérifier que le compteur progresse et que le programme atteint bien sa fin.',
      example: r'''global _start
section .text
_start:
    mov edi, 0
encore:
    add edi, 1
    cmp edi, 3
    jl encore
    mov eax, 60
    syscall''',
      walkthrough:
          'edi commence à 0. Le premier passage l’augmente à 1 ; cmp constate 1 < 3 et jl revient à encore. Le passage suivant donne 2 et revient encore. Avec 3, le test signé « inférieur à » est faux, donc le saut n’est pas pris. La fin du programme utilise edi = 3 comme code de sortie. Cette forme passe au moins une fois dans le corps : elle teste après l’ajout, ce qui compte pour un éventuel cas vide.',
      task:
          'Compte jusqu’à cinq en changeant une seule borne puis trace les cinq valeurs successives de edi.',
      question: 'Quelle valeur arrête le retour vers encore ?',
      answers: ['0', '1', '3'],
      correct: 2,
      feedback:
          'Quand edi atteint 3, la condition signée edi < 3 est fausse. Le programme continue alors vers sa terminaison.',
      documentTopics: [
        'professional_systems: Branches et boucles',
        'nasm-manual: 3.1. Layout of a NASM Source Line',
      ],
    ),
    FoundationTopic(
      id: 'procedures',
      title: 'Appeler une routine puis revenir à son appelant',
      language: 'Assembly',
      explanation:
          'Une routine est un groupe d’instructions réutilisable, comparable à une fonction. Une étiquette en marque le début. call saute vers cette routine en mémorisant l’adresse de l’instruction suivante sur la pile, une zone de mémoire où la dernière information déposée est la première reprise. ret reprend cette adresse pour revenir à l’appelant. À la différence de jmp, l’appel prépare donc un retour. Il faut aussi convenir où placer les entrées et le résultat : notre petite routine reçoit un entier dans edi et fournit son double dans eax. Son corps n’utilise la pile que pour ret et n’appelle aucune autre routine.',
      example: r'''global _start
section .text
_start:
    mov edi, 4
    call doubler
    mov edi, eax
    mov eax, 60
    syscall
doubler:
    mov eax, edi
    add eax, edi
    ret''',
      walkthrough:
          r'edi reçoit 4. call doubler mémorise la position de mov edi, eax puis rejoint l’étiquette doubler. La routine copie 4 dans eax et y ajoute encore edi, ce qui donne 8. ret revient au mov qui suit call. Cette instruction place le résultat dans edi avant que eax soit réutilisé pour sélectionner la fin Linux. Le programme termine donc avec le code 8, à lire immédiatement avec echo $?. _start se termine par syscall, car il n’a pas été appelé par call. Remplacer call par jmp ne préparerait pas l’adresse dont ret a besoin.',
      task:
          'Passe 6 à doubler et prédis le code de sortie. Puis ajoute un second call doubler après mov edi, eax et conserve son résultat dans edi avant la fin Linux.',
      question: 'Où ret reprend-il l’exécution après call doubler ?',
      answers: [
        'Toujours au début de _start',
        'À l’instruction située juste après cet appel',
        'À la ligne qui déclare section .text',
      ],
      correct: 1,
      feedback:
          'call a mémorisé l’adresse de l’instruction suivante. ret l’utilise pour revenir à cet endroit ; un simple saut jmp ne prépare pas ce retour.',
      documentTopics: [
        'nasm-manual-910a889b110b5cc90c82',
        'nasm-manual-5a3cfe3ca8ef648656c6',
      ],
    ),
    FoundationTopic(
      id: 'preserve-register',
      title: 'Préserver un registre et équilibrer la pile',
      language: 'Assembly',
      explanation:
          'Une convention d’appel décrit les registres que la routine peut modifier et ceux qu’elle doit rendre intacts. Sous l’ABI Unix x86-64, rbx appartient à ce second groupe. push rbx empile sa valeur sur huit octets et déplace rsp, le pointeur de pile. pop rbx reprend le dernier élément et rétablit rsp. La routine doit retirer ses propres éléments avant ret : le sommet doit de nouveau contenir l’adresse préparée par call. Cet exemple Linux reste dans bonjour.asm et se construit avec les commandes NASM et ld déjà présentées. Il n’appelle aucune fonction C et ne prétend pas montrer toute la convention d’appel.',
      example: r'''global _start
section .text
_start:
    mov ebx, 3
    mov edi, 4
    call doubler
    add eax, ebx
    mov edi, eax
    mov eax, 60
    syscall
doubler:
    push rbx
    mov ebx, edi
    add ebx, edi
    mov eax, ebx
    pop rbx
    ret''',
      walkthrough:
          r'L’appel conserve l’adresse de retour, puis push ajoute la valeur 3 de rbx au-dessus. La routine utilise ebx pour calculer 4 + 4 et place 8 dans eax. pop rétablit rbx à 3 et libère son élément ; ret peut alors reprendre la bonne adresse. L’appelant calcule 8 + 3 et termine avec le code 11, à lire immédiatement avec echo $?. Ce code ne produit aucune ligne de texte. Un push oublié sur la pile ferait lire à ret une donnée à la place d’une adresse.',
      task:
          'Change seulement l’entrée 4 en 6 et prédis le code 15. Trace séparément la valeur de rbx et les deux éléments empilés par call puis push. Ne provoque pas un saut vers une adresse arbitraire pour tester l’équilibre.',
      question: 'Pourquoi pop rbx doit-il précéder ret dans cette routine ?',
      answers: [
        'Pour imprimer la valeur du registre',
        'Pour retrouver rbx et remettre l’adresse de retour au sommet',
        'Parce que ret calcule automatiquement le double',
      ],
      correct: 1,
      feedback:
          'push a placé une donnée devant l’adresse de retour. pop restaure la donnée et l’équilibre de la pile avant que ret ne lise cette adresse.',
      documentTopics: [
        'nasm-manual-bfbd3c2c463d068cb4e4',
        'nasm-manual-41763b0b760222ed0ac2',
      ],
    ),
  ],
  'verilog': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Verilog',
      language: 'Verilog',
      explanation:
          'Verilog est un langage de description de matériel : il décrit des circuits et les relations entre leurs signaux. Un signal représente par exemple un interrupteur à zéro ou un voyant à un. Cette description peut être simulée sur un ordinateur pour observer son comportement avant de viser du matériel. La simulation et la fabrication d’un circuit par synthèse sont deux opérations différentes. Nous commencerons par une simulation qui affiche une phrase, puis construirons une petite porte logique. Aucun composant électronique n’est nécessaire pour ces essais : le simulateur fournit un laboratoire où modifier des valeurs et observer les résultats.',
      example: r'''module bonjour;
  initial begin
    $display("Bonjour Verilog");
    $finish;
  end
endmodule''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis le message puis réalise le défi. L’étape suivante prépare le simulateur et ses commandes. Pour chaque essai, compare les signaux ou messages observés à ta prédiction ; utilise ensuite le quiz pour expliquer la simulation. '
          r'module nomme un bloc de description et endmodule le ferme. initial prépare une suite exécutée une fois au démarrage de la simulation. begin et end entourent ses instructions. $display affiche la chaîne puis termine la ligne ; $finish arrête la simulation. Le signe dollar fait partie de ces tâches système. Les points-virgules terminent les instructions. Ce premier bloc est un outil de simulation : une phrase affichée par $display ne devient pas un voyant matériel lors de la synthèse.',
      task: 'Fais afficher le nom d’un futur petit circuit de ton invention.',
      question: 'Que décrit principalement Verilog ?',
      answers: [
        'Des circuits et leurs signaux',
        'Uniquement des pages web',
        'Un système de traitement de texte',
      ],
      correct: 0,
      feedback:
          'Verilog décrit du matériel. Un simulateur permet d’essayer cette description, et le banc de test peut employer des constructions destinées seulement à la simulation.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — Hello, World',
        'iverilog-manual: Simulation Using Icarus Verilog',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Icarus et lancer une simulation',
      explanation:
          'Icarus Verilog fournit iverilog pour compiler une simulation et vvp pour l’exécuter. Sur Ubuntu, y compris dans WSL sous Windows, installe le paquet iverilog ; d’autres installations sont décrites sur steveicarus.github.io/iverilog. Un terminal est une fenêtre recevant des commandes. Dans un dossier atelier-verilog, crée bonjour.v avec le premier exemple à l’aide d’un éditeur de texte. Depuis ce dossier, compile puis lance les commandes ci-dessous. Le fichier .v est ton texte source et simulation.vvp le résultat préparé pour vvp. Pour chaque prochain exemple, remplace le contenu de bonjour.v, enregistre puis répète compilation et exécution.',
      example: r'''# Ubuntu / WSL Ubuntu :
sudo apt install iverilog
iverilog -V
iverilog -g2012 -o simulation.vvp bonjour.v
vvp simulation.vvp''',
      walkthrough:
          r'-V affiche les informations de version. -g2012 choisit les règles SystemVerilog 2012 compatibles avec nos exemples et -o nomme le résultat. iverilog lit bonjour.v puis prépare simulation.vvp. vvp exécute cette simulation et doit afficher Bonjour Verilog avant de s’arrêter grâce à $finish. Les deux outils ont donc des rôles distincts. Les commandes de ce bloc ne sont pas des instructions à mettre dans le module ; elles se saisissent dans le terminal.',
      task:
          r'Compile un message personnalisé, puis ajoute une deuxième ligne $display et observe les deux sorties.',
      question: 'Quel outil exécute simulation.vvp ?',
      answers: ['Un fichier .v directement', 'vvp', 'Le seul nom du module'],
      correct: 1,
      feedback:
          'vvp est le moteur d’exécution de la simulation préparée par iverilog. Le fichier source doit d’abord être compilé.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — compilation and vvp',
        'iverilog-manual: Simulation Using Icarus Verilog — Compilation and Elaboration',
      ],
    ),
    FoundationTopic(
      id: 'bits-vectors',
      title: 'Décrire un bit et un groupe de bits',
      language: 'Verilog',
      explanation:
          'Un bit représente une position binaire, normalement 0 ou 1. La simulation Verilog distingue aussi x, une valeur inconnue, et z, une haute impédance, utile pour certains fils partagés. Un vecteur rassemble plusieurs bits ; [3:0] désigne les positions 3, 2, 1 et 0, soit quatre bits. Un littéral comme 4\'b0101 indique sa largeur, sa base binaire et ses chiffres. Le même motif représente le nombre cinq en lecture non signée. Un texte entre guillemets sert ici aux messages du simulateur. Compter soigneusement les bits prépare les calculs où la largeur détermine les valeurs conservées.',
      example: r'''module bonjour;
  reg [3:0] code;
  initial begin
    code = 4'b0101;
    $display("Binaire=%b Decimal=%0d", code, code);
    $finish;
  end
endmodule''',
      walkthrough:
          'reg déclare une variable que notre bloc initial pourra assigner ; ce mot ne signifie pas à lui seul « registre physique fabriqué ». [3:0] lui donne quatre bits. Le littéral 4\'b0101 fournit exactement cette largeur. %b affiche les bits et %0d affiche une lecture décimale sans largeur de remplissage imposée. Les deux arguments code donnent donc 0101 puis 5. Les deux bornes du vecteur sont incluses, d’où quatre positions plutôt que trois.',
      task:
          'Essaie le motif 4\'b0011 puis 4\'b1111 et prédis leurs écritures décimales.',
      question: 'Combien de bits contient une plage [3:0] ?',
      answers: ['3', '5', '4'],
      correct: 2,
      feedback:
          'Les deux bornes sont incluses : les positions 3, 2, 1 et 0 forment quatre bits.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — counter WIDTH and vector signals',
        'foundation_courses: Compter les bits',
      ],
    ),
    FoundationTopic(
      id: 'signals',
      title: 'Faire évoluer des entrées en simulation',
      language: 'Verilog',
      explanation:
          'Dans un banc de test, on prépare des valeurs pour représenter ce qui arrive au circuit. Une variable reg peut être assignée dans un bloc procédural comme initial. Un fil wire représente une connexion pilotée par une expression ou un autre module. Le temps simulé permet de changer les entrées à plusieurs instants ; #1 attend une unité du temps de simulation. Ces délais appartiennent ici au banc de test et ne constituent pas un outil général pour fabriquer une attente matérielle. Un bloc initial suit ses instructions dans l’ordre, tandis que plusieurs blocs du modèle peuvent évoluer simultanément. Nous séparerons bientôt le circuit des actions qui le testent.',
      example: r'''module bonjour;
  reg entree;
  initial begin
    entree = 1'b0;
    $display("Debut : %b", entree);
    #1;
    entree = 1'b1;
    $display("Ensuite : %b", entree);
    $finish;
  end
endmodule''',
      walkthrough:
          'entree est une variable d’un bit. 1\'b0 lui donne zéro et le premier affichage montre ce zéro. #1 laisse avancer le temps simulé, puis la variable reçoit 1\'b1. Le second affichage montre un. Le signe = affecte immédiatement la variable dans ce bloc. \$finish met fin à la simulation. Les valeurs ne changent pas parce que les lignes sont visibles à l’écran, mais parce que le simulateur suit les événements et les instructions que nous lui avons donnés.',
      task:
          'Ajoute une troisième étape qui remet l’entrée à zéro après une unité de temps.',
      question: 'Quel rôle joue #1 dans ce banc de test ?',
      answers: [
        'Avancer d’une unité de temps simulé',
        'Créer automatiquement une horloge matérielle',
        'Déclarer un vecteur de huit bits',
      ],
      correct: 0,
      feedback:
          '#1 introduit un délai de simulation. Un circuit destiné à la synthèse nécessite un modèle de temps et d’horloge adapté au matériel.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — counter_tb initial blocks',
        'iverilog-manual: Simulation Using Icarus Verilog — test benches',
      ],
    ),
    FoundationTopic(
      id: 'logic',
      title: 'Relier deux signaux avec une porte ET',
      language: 'Verilog',
      explanation:
          'Une porte logique ET produit un bit à 1 seulement si ses deux entrées valent 1. En Verilog, l’opérateur & décrit ce ET bit à bit. assign exprime une relation continue : la sortie est recalculée lorsque les entrées changent, ce n’est pas une instruction exécutée une seule fois au démarrage. Un fil wire convient à cette sortie. Le banc de test modifie les entrées reg puis laisse le simulateur propager leurs conséquences avant de lire y. Cette distinction entre relations concurrentes et suite de tests est centrale : la description d’un circuit ne se lit pas comme une simple liste d’actions définitives.',
      example: r'''module bonjour;
  reg a, b;
  wire y;
  assign y = a & b;
  initial begin
    a = 1'b1; b = 1'b0;
    #1; $display("y=%b", y);
    b = 1'b1;
    #1; $display("y=%b", y);
    $finish;
  end
endmodule''',
      walkthrough:
          'a et b sont les entrées pilotées par le test, y le fil relié à leur ET. Avec 1 et 0, y vaut 0. Après le changement de b vers 1, assign met à jour y et le second affichage montre 1. Les #1 évitent de lire avant la propagation des événements simulés. Le & agit sur chaque position des opérandes ; nos signaux n’ont ici qu’un bit. Le signe = dans assign décrit la connexion, plutôt qu’un ordre qui cesserait d’exister après sa lecture.',
      task:
          'Essaie les quatre couples 00, 01, 10 et 11 et écris la table des sorties de la porte.',
      question: 'Que vaut a & b pour a = 1 et b = 0 ?',
      answers: ['1', '0', '2'],
      correct: 1,
      feedback:
          'Le ET exige deux entrées à 1. Avec une entrée à 0, la sortie de cette porte vaut 0.',
      documentTopics: [
        'iverilog-manual: Simulation Using Icarus Verilog — concurrent model and nets',
        'foundation_courses: Décrire de la logique',
      ],
    ),
    FoundationTopic(
      id: 'modules',
      title: 'Séparer le circuit et son banc de test',
      language: 'Verilog',
      explanation:
          'Un module décrit une sorte de composant avec des entrées, des sorties et des relations internes. Une instance est un exemplaire concret de ce module placé dans un autre. Le banc de test contient l’instance à essayer et pilote les signaux qui arrivent à ses ports. input annonce une entrée et output une sortie ; wire convient ici aux connexions combinatoires. La notation .a(a) relie le port a du composant au signal a du banc de test. Cette séparation permet de réutiliser la même porte dans plusieurs circuits et de changer les scénarios d’essai sans modifier sa description logique.',
      example: r'''module porte(input wire a, b, output wire y);
  assign y = a & b;
endmodule
module bonjour;
  reg a, b;
  wire y;
  porte essai(.a(a), .b(b), .y(y));
  initial begin
    a = 1'b1; b = 1'b1;
    #1; $display("Sortie=%b", y);
    $finish;
  end
endmodule''',
      walkthrough:
          'Le premier module décrit la porte indépendamment des valeurs testées. Dans bonjour, porte est le type du composant et essai le nom de son instance. Chaque .nom(signal) effectue une connexion nommée. Le test donne 1 aux deux entrées ; après propagation, l’affichage montre Sortie=1. Le banc de test est le module racine, car aucun autre ne l’instancie. Icarus peut compiler les deux descriptions dans ce même fichier avec les commandes déjà apprises.',
      task:
          'Change seulement les valeurs du banc de test et vérifie que la description du module porte reste utilisable.',
      question: 'Que représente essai dans porte essai(...) ?',
      answers: [
        'Une valeur décimale',
        'Le nom d’un opérateur',
        'Le nom de l’instance du composant',
      ],
      correct: 2,
      feedback:
          'porte nomme le module décrit et essai nomme son exemplaire dans le banc de test. Les ports relient cet exemplaire aux signaux extérieurs.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — counter and counter_tb',
        'iverilog-manual: Simulation Using Icarus Verilog — Compilation and Elaboration',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un chemin dans le banc de test',
      language: 'Verilog',
      explanation:
          'Dans un bloc de simulation, if permet de choisir des instructions selon une condition. Une comparaison == teste l’égalité et produit une réponse ; = sert à affecter une variable. if exécute le chemin vrai et else le chemin contraire. begin et end regroupent les instructions d’une branche. Dans cet essai, nous donnons une valeur connue 0 ou 1 au signal avant le test. Les valeurs inconnues x et z demandent une attention particulière et ne seront pas utilisées pour prendre cette première décision. Cette structure préparera le choix entre reset et donnée dans un registre commandé par une horloge.',
      example: r'''module bonjour;
  reg autorise;
  initial begin
    autorise = 1'b1;
    if (autorise == 1'b1) begin
      $display("Passage autorise");
    end else begin
      $display("Passage ferme");
    end
    $finish;
  end
endmodule''',
      walkthrough:
          'Le signal autorise reçoit le bit 1 avant la comparaison. autorise == 1\'b1 est donc vrai et le premier bloc affiche Passage autorise. else est ignoré. La simulation atteint ensuite \$finish. Avec 1\'b0, seul le second message apparaîtrait. Ce test dans initial n’est évalué qu’au passage de la simulation sur ces instructions ; il ne crée pas à lui seul une relation continue comme assign.',
      task:
          'Simule successivement l’autorisation à 0 et à 1. Prédis le message et retrouve les begin/end de chaque branche.',
      question: 'Quel symbole teste l’égalité dans cette condition ?',
      answers: ['=', '==', '&'],
      correct: 1,
      feedback:
          '== compare les valeurs. = affecte une variable dans ce bloc et & réalise un ET bit à bit.',
      documentTopics: [
        'https://steveicarus.github.io/iverilog/usage/simulation.html#input-data-at-runtime',
        'iverilog-manual: Getting Started With Icarus Verilog — counter reset if/else',
      ],
    ),
    FoundationTopic(
      id: 'clock',
      title: 'Mémoriser une donnée au front d’horloge',
      language: 'Verilog',
      explanation:
          'Certains circuits conservent une information au lieu de seulement relier leurs entrées à leurs sorties. Une horloge est un signal qui alterne entre 0 et 1 ; son front montant est le passage de 0 à 1. always @(posedge clk) exécute le bloc lors de cet événement. Pour cette logique séquentielle, <= est une affectation non bloquante : elle programme la mise à jour du registre à la phase prévue du simulateur. Ce symbole n’est donc pas ici une comparaison « inférieur ou égal ». Un reset permet de fixer un état connu. Nous utilisons un reset synchrone, observé lui aussi au front montant.',
      example: r'''module bonjour;
  reg clk = 0, reset = 1, d = 0;
  reg q;
  always #5 clk = ~clk;
  always @(posedge clk) begin
    if (reset) q <= 1'b0;
    else q <= d;
  end
  initial begin
    #6; reset = 0; d = 1;
    #10; $display("q=%b", q);
    $finish;
  end
endmodule''',
      walkthrough:
          'always #5 inverse clk toutes les cinq unités de simulation avec ~. Au premier front montant, à l’instant 5, reset vaut 1 et q reçoit zéro. À l’instant 6, le banc enlève reset et place d à 1. Au front suivant, à 15, q capture d. L’affichage arrive à 16, après la mise à jour non bloquante, et montre q=1. Changer une donnée entre deux fronts ne change pas immédiatement ce registre.',
      task:
          'Mets d à zéro à l’instant 6 et prédis q à l’affichage, puis compare avec la simulation.',
      question: 'Quand q capture-t-il d lorsque reset vaut 0 ?',
      answers: [
        'Au front montant de clk',
        'À chaque affichage',
        'Uniquement à la création du fichier',
      ],
      correct: 0,
      feedback:
          'posedge clk désigne le passage de 0 à 1. Ce front déclenche le bloc séquentiel et la mise à jour de q.',
      documentTopics: [
        'iverilog-manual: Getting Started With Icarus Verilog — counter clock and reset',
        'foundation_courses: Mémoriser au front',
      ],
    ),
    FoundationTopic(
      id: 'separate-testbench',
      title: 'Séparer le circuit et le banc de simulation',
      language: 'Verilog',
      explanation:
          'Le circuit décrit la relation matérielle ; le banc de test fournit les entrées et observe les sorties. On peut les écrire dans deux fichiers du même dossier. Une instance nommée relie les ports d’un module à des signaux du banc. L’option -s de iverilog choisit explicitement le module racine à simuler. Dans atelier-verilog, crée porte.v et banc.v avec leurs parties respectives ci-dessous. Compile les deux ensemble avec iverilog -g2012 -s banc -o simulation.vvp porte.v banc.v, puis exécute vvp simulation.vvp seulement si la compilation réussit.',
      example: r'''// porte.v
module porte(input wire entree, output wire sortie);
  assign sortie = ~entree;
endmodule

// banc.v
module banc;
  reg entree;
  wire sortie;
  porte circuit(.entree(entree), .sortie(sortie));
  initial begin
    entree = 0;
    #1; $display("entree=%b sortie=%b", entree, sortie);
    entree = 1;
    #1; $display("entree=%b sortie=%b", entree, sortie);
    $finish;
  end
endmodule''',
      walkthrough:
          r'porte contient la relation continue ~ déjà apprise. banc contient la variable d’entrée et un fil de sortie. .entree(entree) relie le port nommé à la variable du banc, sans imposer un ordre de ports. Les délais #1 laissent la relation se propager avant chaque lecture ; ce sont ici des unités de simulation, pas une promesse de secondes sur du matériel. Les lignes attendues sont entree=0 sortie=1 puis entree=1 sortie=0. Le banc contient $display et $finish ; ces opérations ne font pas partie d’une porte physique.',
      task:
          'Lance les deux fichiers puis remplace ~entree par entree dans porte.v et prédis les deux nouvelles lignes. Enregistre, recompile et relance. Retire ensuite porte.v de la commande de compilation : constate le module manquant et rétablis la commande complète.',
      question: 'Quel fichier doit fournir les valeurs successives à essayer ?',
      answers: [
        'Le banc de test',
        'Le fichier compilé .vvp édité à la main',
        'Le nom du dossier',
      ],
      correct: 0,
      feedback:
          'Le banc instancie le circuit et commande ses entrées. La compilation a besoin des deux modules ; l’ancien fichier .vvp ne prouve pas que le nouveau source a compilé.',
      documentTopics: ['iverilog-manual-6a1d41e2072d7a60f78e'],
    ),
  ],
  'solidity': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Solidity',
      language: 'Solidity',
      explanation:
          'Un programme décrit des actions au moyen d’instructions précises. Solidity est un langage qui permet d’écrire de tels programmes sous forme de contrats exécutés par une blockchain comme Ethereum. Un contrat rassemble des données conservées, appelées état, et des opérations autorisées sur ces données. Une blockchain est un registre partagé dont les changements sont organisés en transactions. Pour commencer, nous utiliserons un environnement de simulation dans le navigateur : aucun paiement ni compte réel n’est nécessaire. Le premier exemple conserve seulement un nombre. Tu apprendras les bases utiles de programmation dans ce parcours, y compris les petites notions JavaScript employées pour comprendre les échanges avec une interface, sans imposer un autre cours préalable.',
      example: r'''pragma solidity ^0.8.24;
contract Compteur {
    uint256 public valeur;
}''',
      walkthrough:
          'Mode d’emploi : lis le contrat et prédis sa valeur, puis réalise le petit défi. L’étape suivante prépare Remix VM pour compiler, déployer et appeler une instance simulée. Compare ensuite les résultats à tes prédictions et explique chaque changement avec le quiz. '
          'pragma indique les versions de compilateur acceptées : ^0.8.24 couvre ici les versions compatibles de la série 0.8 à partir de 0.8.24. contract nomme un groupe de données et d’opérations ; les accolades en délimitent le contenu. uint256 représente un entier sans valeur négative sur 256 bits ; un bit est une position valant 0 ou 1. Cette largeur fixe une capacité finie. valeur est le nom de cette donnée et public crée un accès de lecture depuis l’extérieur. La valeur initiale de cet entier est zéro. Le point-virgule termine sa déclaration.',
      task:
          'Donne un autre nom au contrat puis repère séparément son nom, le type de la donnée et le nom de cette donnée.',
      question: 'Que représente l’état d’un contrat ?',
      answers: [
        'Uniquement la couleur de l’éditeur',
        'Les données conservées entre les appels',
        'Le nom d’un navigateur',
      ],
      correct: 1,
      feedback:
          'L’état contient les données persistantes du contrat. Ici valeur est conservée dans cet état et commence à zéro.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — A Simple Smart Contract; Transactions; Storage Example',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Compiler et déployer dans une simulation Remix',
      explanation:
          'Ouvre remix.ethereum.org dans un navigateur récent. Remix est un éditeur avec compilateur et chaîne de simulation. Dans l’explorateur de fichiers, crée Compteur.sol et copie le premier exemple. Dans Solidity Compiler, choisis 0.8.24 puis clique Compile Compteur.sol. Un avertissement sur l’identifiant de licence peut apparaître dans cet exemple d’apprentissage ; distingue-le d’une erreur de compilation. Dans Deploy & Run Transactions, choisis une Remix VM, c’est-à-dire une chaîne en mémoire du navigateur avec des comptes simulés. Sélectionne Compteur et clique Deploy. Déplie le contrat créé puis clique sur valeur : le résultat doit être 0. Garde cet environnement VM pour tous les essais.',
      example: '''1. Créer Compteur.sol dans Remix.
2. Compiler avec Solidity 0.8.24.
3. Choisir Remix VM dans Deploy & Run Transactions.
4. Deploy, puis lire valeur : 0.''',
      walkthrough:
          'Compiler vérifie le texte et produit le code du contrat. Deploy installe une instance de ce contrat dans la chaîne simulée et lui donne une adresse. Déplier cette instance affiche ses opérations disponibles. Le bouton valeur est un lecteur créé par public et doit renvoyer zéro. Pour les exemples suivants, remplace tout le contenu de Compteur.sol, recompile, sélectionne le contrat nommé dans l’exemple puis déploie une nouvelle instance en Remix VM. Modifier le fichier ne modifie pas une instance déjà déployée. Un compte effectue les appels, tandis que chaque instance conserve son état propre.',
      task:
          'Déploie deux instances et lis leur valeur initiale pour constater qu’elles possèdent chacune leur état.',
      question:
          'Quel environnement choisir pour ces essais locaux dans Remix ?',
      answers: [
        'Une Remix VM',
        'Un compte bancaire',
        'Un réseau réel obligatoire',
      ],
      correct: 0,
      feedback:
          'Remix VM fournit une chaîne simulée et des comptes de démonstration, suffisants pour compiler, déployer et appeler nos exemples.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — Storage Example; open in Remix; The Ethereum Virtual Machine',
      ],
    ),
    FoundationTopic(
      id: 'javascript-bridge',
      title: 'Comprendre les petites données côté JavaScript',
      language: 'JavaScript',
      explanation:
          'Une interface web peut utiliser JavaScript pour préparer des données avant d’appeler un contrat. Reprenons ses bases sans installer une bibliothèque blockchain. Garde Remix ouvert, ouvre un nouvel onglet vide puis ses outils de développement, rubrique Console. Saisis cet exemple JavaScript en utilisant Maj+Entrée pour séparer les lignes, puis Entrée pour lancer le bloc entier. const déclare une liaison stable et let une valeur réaffectable. Un nombre comme 3 s’écrit sans guillemets ; "3" est du texte. Un objet regroupe des propriétés nommées entre accolades et le point lit une propriété. console.log affiche un résultat. Changer cet objet local ne modifie pas automatiquement l’état conservé par Solidity.',
      example: r'''const demande = { quantite: 3, libelle: "billets" };
let suivant = demande.quantite + 1;
console.log(demande.libelle, suivant);''',
      walkthrough:
          'Ce bloc va dans la console JavaScript du navigateur, pas dans Compteur.sol. quantite et libelle sont les noms de propriétés ; les deux-points leur associent 3 et la chaîne billets. demande.quantite lit 3, puis + 1 produit 4. suivant conserve ce résultat. console.log affiche billets et 4. Pour refaire tout le bloc, recharge seulement cet onglet vide : cela supprime ses déclarations précédentes avant de redéclarer const et let. Aucun contrat n’est appelé dans cette manipulation. Une interface devra préparer un appel explicite pour communiquer avec le contrat.',
      task:
          'Dans la console, saisis demande.quantite = 5 puis suivant = demande.quantite + 1 et affiche suivant. Reviens à Remix pour vérifier que la valeur du contrat reste inchangée.',
      question:
          'Changer cet objet JavaScript modifie-t-il le contrat déployé ?',
      answers: [
        'Toujours, grâce au nom demande',
        'Seulement si le texte contient des chiffres',
        'Non, il faudrait un appel explicite au contrat',
      ],
      correct: 2,
      feedback:
          'Les données de l’interface et l’état de la blockchain sont distincts. Une modification locale ne devient pas automatiquement une transaction.',
      documentTopics: [
        'mdn-js-guide-45e49cf02cacc0e7a12d',
        'mdn-js-guide-1938ea39e351b5d23635',
        'mdn-js-guide-bc99b14d1125576dc132',
        'solidity-manual: Introduction to Smart Contracts — clients and transactions',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Distinguer entiers, booléens et chaînes',
      language: 'Solidity',
      explanation:
          'Solidity donne un type à chaque donnée. uint256 représente un entier non négatif ; int256 autorise aussi des nombres négatifs. bool contient true ou false. string représente du texte. Ces types ne sont pas interchangeables : "3" reste une chaîne, même si son contenu est un chiffre. Les types entiers ont une capacité finie et Solidity 0.8 vérifie normalement les dépassements arithmétiques. Pour représenter une fraction métier, comme des centimes, on utilise souvent une unité entière explicite au lieu de supposer un type flottant ordinaire. Les variables d’état reçoivent une valeur par défaut : zéro pour un entier, false pour un booléen, texte vide pour une chaîne.',
      example: r'''pragma solidity ^0.8.24;
contract Donnees {
    uint256 public billets = 3;
    bool public ouvert = true;
    string public nom = "Atelier";
}''',
      walkthrough:
          'Chaque déclaration donne un type, la visibilité public, un nom et une valeur après =. Le point-virgule ferme la déclaration. Déploie Donnees dans Remix VM puis clique les trois boutons de lecture : ils donnent 3, true et Atelier. Les guillemets ne sont pas inclus dans la valeur textuelle. uint256 ne représente pas une quantité négative ; changer billets en -1 ne correspondrait pas au type. Les boutons existent parce que les trois données sont publiques.',
      task:
          'Ajoute un prixCentimes égal à 250 puis explique son unité sans utiliser de nombre flottant.',
      question: 'Quel type convient à un nombre de billets non négatif ?',
      answers: ['string', 'uint256', 'bool'],
      correct: 1,
      feedback:
          'uint256 représente des entiers sans signe. string convient au texte et bool à une décision vraie ou fausse.',
      documentTopics: [
        'solidity-manual: Types — Booleans; Integers; String Literals and Types; default values',
      ],
    ),
    FoundationTopic(
      id: 'state',
      title: 'Modifier une variable d’état par une fonction',
      language: 'Solidity',
      explanation:
          'Une variable déclarée dans le contrat, en dehors des fonctions, appartient à l’état persistant. Une fonction regroupe des instructions sous un nom que l’on peut appeler. function annonce la définition, les parenthèses contiennent ses paramètres et les accolades son corps. public permet ici un appel depuis Remix ou une interface. La modification d’état passe par une transaction, une demande d’appliquer un changement à la chaîne. Dans Remix VM, le traitement est simulé. += ajoute une quantité à la valeur précédente et conserve le résultat. Une fonction n’est pas exécutée simplement parce que son code est visible : il faut l’appeler.',
      example: r'''pragma solidity ^0.8.24;
contract Compteur {
    uint256 public valeur;
    function ajouter() public {
        valeur += 1;
    }
}''',
      walkthrough:
          'valeur commence à zéro dans une nouvelle instance. ajouter n’a aucun paramètre, d’où les parenthèses vides. Son corps lit la valeur courante, ajoute 1 et modifie l’état. Déploie ce contrat puis appelle ajouter deux fois : chaque bouton de transaction demande une nouvelle exécution. Lire valeur doit alors donner 2. Une nouvelle instance commencerait de nouveau à zéro ; les données sont liées à l’adresse du contrat déployé, pas seulement au nom Compteur dans le fichier.',
      task:
          'Appelle ajouter trois fois puis déploie une autre instance et compare leurs valeurs.',
      question:
          'Quel résultat attendre après deux appels réussis à ajouter sur une instance neuve ?',
      answers: ['2', '0', 'Le texte ajouter'],
      correct: 0,
      feedback:
          'Chaque appel réussi ajoute 1 à l’état persistant, qui passe de 0 à 1 puis à 2.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — Storage Example; Transactions',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Lire l’état et calculer sans le modifier',
      language: 'Solidity',
      explanation:
          'Une fonction peut recevoir des paramètres et rendre un résultat avec returns et return. Le type du paramètre décrit l’entrée attendue et returns décrit la sortie. view indique que la fonction peut lire l’état mais ne le modifie pas. pure décrit un calcul qui ne lit ni ne modifie l’état. Dans Remix, un appel local de lecture ne soumet pas de transaction de modification. Une fonction view appelée pendant une transaction peut toutefois contribuer au coût de cette transaction. Le gas est l’unité de travail comptée par l’exécution ; il ne faut donc pas confondre lecture locale et coût de tout appel imaginable.',
      example: r'''pragma solidity ^0.8.24;
contract Calcul {
    uint256 public valeur = 3;
    function lire() public view returns (uint256) {
        return valeur;
    }
    function doubler(uint256 n) public pure returns (uint256) {
        return n * 2;
    }
}''',
      walkthrough:
          'lire utilise la variable d’état valeur et renvoie 3 sans la modifier, d’où view. doubler reçoit un entier n puis calcule n * 2 sans accéder à valeur, d’où pure. Dans Remix, appelle doubler avec 4 pour obtenir 8, puis lire pour confirmer que l’état reste 3. return transmet une valeur ; il ne l’enregistre pas automatiquement dans le contrat. Les deux fonctions sont placées dans le même contrat, chacune avec son propre bloc.',
      task:
          'Appelle doubler avec 0 puis 7 et vérifie à chaque fois que lire renvoie toujours 3.',
      question: 'Quelle fonction convient à un calcul indépendant de l’état ?',
      answers: [
        'Une fonction qui modifie valeur',
        'Une déclaration public seule',
        'Une fonction pure',
      ],
      correct: 2,
      feedback:
          'pure indique un calcul sans lecture ni modification de l’état. view permet la lecture et public indique une visibilité, pas cette propriété de calcul.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — Storage Example; Gas',
        'solidity-manual: Types — Function Types, state mutability',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Vérifier une condition avant une modification',
      language: 'Solidity',
      explanation:
          'Une comparaison comme n <= 10 produit un booléen. if choisit un bloc selon cette réponse et require exige qu’une condition soit vraie pour continuer. Si require échoue, l’appel est refusé et les changements de cet appel sont annulés. Cette annulation s’appelle un revert. Le texte donné en second argument explique le refus. = affecte une valeur ; == compare une égalité ; <= inclut une borne maximale. Une variable locale déclarée dans une fonction n’existe que pour cet appel, contrairement à l’état du contrat. Vérifier une quantité avant de la conserver permet de garder la règle visible et facile à essayer.',
      example: r'''pragma solidity ^0.8.24;
contract Quantite {
    uint256 public valeur;
    function definir(uint256 n) public {
        require(n <= 10, "Maximum dix");
        valeur = n;
    }
}''',
      walkthrough:
          'n est un paramètre entier, donc une donnée locale à l’appel. definir(7) vérifie 7 <= 10, puis stocke 7 dans valeur. definir(11) échoue avec Maximum dix et la dernière valeur conservée reste 7. Les parenthèses de require contiennent la condition puis le message séparés par une virgule. Le contrôle de quantité n’est pas une autorisation d’utilisateur : avec cette fonction publique, n’importe quel compte de la simulation peut proposer une valeur autorisée.',
      task:
          'Teste les valeurs 0, 10 et 11 puis confirme la valeur persistante après le refus de 11.',
      question:
          'Que devient valeur après definir(11) si elle valait 7 avant cet appel ?',
      answers: ['11', '7', '0 obligatoirement'],
      correct: 1,
      feedback:
          'require refuse 11 car la limite est 10. L’affectation n’est pas appliquée et l’état précédent, 7, reste conservé.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — require and reverting changes',
        'solidity-manual: Types — Integers, Comparisons',
      ],
    ),
    FoundationTopic(
      id: 'loops',
      title: 'Calculer une somme avec une boucle bornée',
      language: 'Solidity',
      explanation:
          'Une boucle répète un bloc d’instructions. for prépare un compteur, vérifie une condition avant chaque passage et fait progresser le compteur après le corps. Les deux points-virgules entre parenthèses séparent ces trois parties. Un accumulateur conserve le résultat des tours précédents ; il doit commencer avant la boucle. Ici total et tour sont des variables locales : elles ne modifient pas l’état du contrat. Chaque répétition demande du travail à l’exécution. Nous limitons donc explicitement l’entrée à cinq tours avec require avant de lancer ce premier calcul. Cette petite borne permet aussi de suivre chaque addition à la main.',
      example: r'''pragma solidity ^0.8.24;
contract Somme {
    function calculer(uint256 nombreTours) public pure returns (uint256) {
        require(nombreTours <= 5, "Maximum cinq");
        uint256 total = 0;
        for (uint256 tour = 1; tour <= nombreTours; tour = tour + 1) {
            total = total + tour;
        }
        return total;
    }
}''',
      walkthrough:
          'Déploie Somme dans Remix VM puis appelle calculer avec 3. Le contrôle accepte cette entrée. total commence à 0 et tour à 1. Les trois passages ajoutent 1, 2 puis 3 ; total vaut successivement 1, 3 puis 6. Lorsque tour atteint 4, le test est faux et return fournit 6. Avec 0, le test est faux dès le départ et la fonction renvoie 0 sans passage. Avec 6, require refuse le calcul avant la boucle. Une boucle qui dépendrait d’une quantité sans limite pourrait dépasser le travail autorisé, même si la fonction est pure.',
      task:
          'Prédis puis compare calculer(0), calculer(3), calculer(5) et le refus de calculer(6) dans Remix VM.',
      question: 'Quel résultat fournit calculer(0) ?',
      answers: [
        '1, car la boucle passe toujours une fois',
        '0, sans passage',
        '5',
      ],
      correct: 1,
      feedback:
          'Le compteur commence à 1 et le test 1 <= 0 est immédiatement faux. Le total initial 0 est donc renvoyé sans entrer dans le corps.',
      documentTopics: [
        'https://docs.soliditylang.org/en/v0.8.24/control-structures.html#control-structures',
        'professional_systems: Arithmétique et coûts',
      ],
    ),
    FoundationTopic(
      id: 'caller',
      title: 'Identifier l’appelant et réserver une action',
      language: 'Solidity',
      explanation:
          'Une adresse identifie un compte ou un contrat dans la chaîne. Le type address permet de conserver cet identifiant. msg.sender fournit l’adresse de l’appelant immédiat d’une fonction. constructor est une opération spéciale exécutée une fois lors du déploiement ; elle peut mémoriser le compte qui crée notre instance. La visibilité public autorise un chemin d’appel, mais ne vérifie pas à elle seule qui possède un droit métier. require peut comparer msg.sender à l’adresse mémorisée pour réserver une action. Une adresse et une variable private ne sont pas des secrets par nature : cette règle porte sur l’autorisation de modifier, pas sur la confidentialité.',
      example: r'''pragma solidity ^0.8.24;
contract Reserve {
    address public proprietaire;
    uint256 public valeur;
    constructor() {
        proprietaire = msg.sender;
    }
    function definir(uint256 n) public {
        require(msg.sender == proprietaire, "Acces refuse");
        valeur = n;
    }
}''',
      walkthrough:
          'Au déploiement, constructor mémorise l’adresse du compte sélectionné dans Remix. definir compare ensuite l’appelant immédiat avec ce propriétaire. Avec ce compte, definir(4) réussit ; après avoir sélectionné un autre compte simulé, le même appel est refusé et valeur garde son ancien état. == compare les adresses, tandis que = réalise les écritures. public sur proprietaire donne une lecture extérieure, pas la possibilité de réaffecter directement cette variable depuis l’interface.',
      task:
          'Déploie avec un compte simulé, tente la modification avec deux comptes différents et relève celui qui est autorisé.',
      question:
          'Quelle vérification autorise la modification dans cette fonction ?',
      answers: [
        'msg.sender == proprietaire',
        'La présence du mot public seule',
        'Un nom de fichier identique',
      ],
      correct: 0,
      feedback:
          'La comparaison exige que l’appelant immédiat soit le propriétaire mémorisé. public permet l’appel mais ne remplace pas le contrôle de droit.',
      documentTopics: [
        'solidity-manual: Introduction to Smart Contracts — Subcurrency Example, constructor and msg.sender',
        'solidity-manual: Types — Address',
      ],
    ),
    FoundationTopic(
      id: 'mapping-presence',
      title: 'Distinguer une quantité nulle et une adresse non inscrite',
      language: 'Solidity',
      explanation:
          'Un mapping relie des clés à des valeurs conservées dans l’état. mapping(address => uint256) retrouve une quantité pour une adresse. Toute clé possède une valeur initiale, zéro pour uint256 : lire zéro ne permet donc pas de savoir si quelqu’un a enregistré cette clé. Un second mapping booléen conserve explicitement cette information. Un mapping n’a pas de longueur ni de liste de clés à parcourir. Dans Remix VM, crée un nouveau fichier Carnet.sol et déploie ce contrat complet sans compte ou fonds réels.',
      example: r'''pragma solidity ^0.8.24;
contract Carnet {
    mapping(address => uint256) public quantites;
    mapping(address => bool) public inscrits;

    function inscrire(uint256 quantite) public {
        quantites[msg.sender] = quantite;
        inscrits[msg.sender] = true;
    }
}''',
      walkthrough:
          'Avant le premier appel, quantites(adresse) fournit 0 et inscrits(adresse) false pour un compte simulé. inscrire(0) écrit pour l’appelant : la quantité reste 0, mais inscrits devient true. Un autre compte garde false. Les crochets choisissent une clé dans le code ; les fonctions de lecture générées par public prennent cette adresse en paramètre dans Remix. Chaque nouvelle inscription remplace la quantité de cette même adresse : les comptes ne partagent pas une seule case.',
      task:
          'Inscris zéro avec le premier compte puis 4 avec le second. Relis les deux mappings pour chacun et pour un troisième compte absent. Relance inscrire(2) avec le premier et vérifie que la quantité du second reste 4.',
      question:
          'Quel état distingue ici une inscription à zéro d’une absence ?',
      answers: [
        'Le seul résultat quantites égal à 0',
        'La longueur du mapping',
        'La valeur true du mapping inscrits',
      ],
      correct: 2,
      feedback:
          'Une valeur par défaut ne prouve pas une présence. Le contrat stocke une information booléenne séparée, avec la même adresse comme clé.',
      documentTopics: ['solidity-manual-d313d11005597b337245'],
    ),
    FoundationTopic(
      id: 'transaction-events',
      title: 'Relier une modification d’état à son événement',
      language: 'Solidity',
      explanation:
          'Un événement conserve des informations dans le journal d’une transaction. event déclare son nom et ses paramètres ; emit écrit une occurrence lors de l’appel. indexed permet de filtrer un paramètre comme l’adresse. Ce journal est destiné aux applications qui observent la chaîne ; il ne remplace pas une variable d’état que le contrat relira. Crée Journal.sol dans Remix VM et déploie une nouvelle instance du contrat ci-dessous. Aucune interface web ni connexion à une chaîne publique n’est nécessaire.',
      example: r'''pragma solidity ^0.8.24;
contract Journal {
    uint256 public valeur;
    event ValeurChangee(address indexed auteur, uint256 avant, uint256 apres);

    function definir(uint256 nouvelle) public {
        uint256 ancienne = valeur;
        valeur = nouvelle;
        emit ValeurChangee(msg.sender, ancienne, nouvelle);
    }
}''',
      walkthrough:
          'Avec definir(4), ancienne reçoit 0, l’état devient 4, et le journal contient l’adresse de l’appelant, 0 puis 4. Déplie la transaction dans la console Remix et cherche ses événements décodés. La lecture valeur renvoie l’état courant ; elle n’émet pas cet événement. Un second definir(4) produit tout de même un nouvel événement 4 vers 4 : ce contrat journalise les appels réussis même sans différence de nombre.',
      task:
          'Compare les transactions definir(4), definir(4) puis definir(7). Note auteur, avant et apres pour chacune et relis valeur après les appels. Explique pourquoi compter les événements ne compte pas forcément les changements distincts.',
      question: 'Pourquoi garder la variable valeur en plus de l’événement ?',
      answers: [
        'Le contrat doit pouvoir relire son état courant',
        'emit met automatiquement la variable à jour',
        'Un événement remplace toute donnée du contrat',
      ],
      correct: 0,
      feedback:
          'L’affectation modifie l’état et emit écrit le journal. Le contrat n’accède pas à son ancien journal comme à une variable de stockage.',
      documentTopics: ['solidity-manual-a399b9d385705e81494b'],
    ),
  ],
  'swift': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Swift',
      language: 'Swift',
      explanation:
          'Swift est un langage de programmation utilisé pour des applications Apple, mais aussi pour des outils et des services sur d’autres systèmes. Un programme est un texte qui décrit des actions précises. Le compilateur Swift vérifie ce texte et prépare son exécution. Nous commencerons avec une application console, qui affiche des lignes de texte ; les interfaces iPhone viendront dans un autre contexte. Swift possède directement les outils nécessaires pour manipuler des nombres, des chaînes et des collections. Une instruction d’affichage suffit donc pour un premier résultat. Tu découvriras ensuite comment conserver des valeurs et représenter une information qui peut manquer.',
      example: r'''print("Bonjour Swift")''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis personnalise-le pour le défi. L’étape suivante montre comment lancer le script. Après chaque modification enregistrée, compare la sortie à ta prédiction et utilise le quiz pour expliquer ton essai. '
          'print est une fonction, c’est-à-dire une opération que l’on appelle par son nom. Les parenthèses contiennent la valeur transmise. Les guillemets construisent une chaîne de caractères, ici Bonjour Swift, sans être inclus dans la sortie. print ajoute une fin de ligne. Dans un fichier de script Swift, cette instruction au niveau principal sert directement d’action de départ : nous n’avons pas besoin d’une classe ou d’une fonction main pour ce premier programme.',
      task:
          'Fais afficher le nom d’une petite application que tu aimerais créer.',
      question: 'Quel résultat produit cette ligne ?',
      answers: [
        'Une application graphique complète',
        'Le texte Bonjour Swift dans la sortie',
        'Une nouvelle variable nommée print',
      ],
      correct: 1,
      feedback:
          'print affiche la chaîne reçue. Une interface graphique et des données nommées demanderaient d’autres constructions.',
      documentTopics: [
        'swift-book: A Swift Tour',
        'swift-book: Printing Constants and Variables',
      ],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer Swift et lancer un fichier',
      explanation:
          'Installe une version stable de Swift depuis swift.org/install en choisissant ton système. Sur macOS, Xcode fournit aussi les outils Swift après son installation et sa configuration initiale. Sur Windows, suis les prérequis de la page d’installation, dont les outils de compilation demandés. Rouvre un terminal, la fenêtre de commandes, puis vérifie swift --version. Crée un dossier atelier-swift et un fichier bonjour.swift avec un éditeur de texte. Enregistre le premier programme dedans puis ouvre le terminal dans ce dossier. Sur macOS ou Linux, swift bonjour.swift permet de lancer ce petit fichier. Sous Windows, utilise la compilation explicite décrite ci-dessous. Les API d’interface Apple nécessiteront Xcode et un système Apple adapté, mais pas notre simple affichage.',
      example: r'''swift --version
swift bonjour.swift
# Compilation optionnelle : swiftc bonjour.swift -o bonjour''',
      walkthrough:
          r'La première commande doit annoncer Swift et sa cible de plateforme. Sur macOS ou Linux, la deuxième prépare puis exécute le fichier source, dont la sortie doit être Bonjour Swift. Sous Windows dans PowerShell, saisis plutôt swiftc bonjour.swift -o bonjour.exe puis, seulement si cette compilation réussit, .\bonjour.exe. swiftc compile explicitement, -o nomme le résultat et .\ demande de lancer l’exécutable du dossier courant. Sur macOS ou Linux, le résultat de la compilation optionnelle se lance avec ./bonjour. Pour chaque prochain exemple, remplace tout bonjour.swift, enregistre puis reprends la procédure de ton système. Un échec de compilation peut laisser un ancien exécutable : il ne prouverait pas la correction du nouveau texte.',
      task:
          'Affiche deux messages dans bonjour.swift et confirme leur ordre après lancement.',
      question:
          'Sur macOS ou Linux, quelle commande lance directement notre petit script ?',
      answers: ['swift bonjour.swift', 'print --version', 'cd swiftc'],
      correct: 0,
      feedback:
          'swift suivi du fichier prépare et exécute ce script. swiftc sert à produire explicitement un exécutable.',
      documentTopics: [
        'Swift.org: Install Swift — Linux, macOS, Windows',
        'swift-book: A Swift Tour',
        'https://www.swift.org/install/windows/',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Distinguer nombres, texte et booléens',
      language: 'Swift',
      explanation:
          'Swift distingue les types de valeurs : Int pour des entiers, Double pour des valeurs à virgule, String pour du texte et Bool pour true ou false. Le point remplace la virgule dans un nombre du code. Les chaînes utilisent des guillemets doubles. + additionne des nombres ou assemble deux chaînes, tandis que * multiplie et / divise. Deux entiers se divisent avec un résultat entier : 7 / 2 donne 3. Deux valeurs flottantes donnent ici 3.5. Swift ne mélange pas automatiquement tous les types : une conversion explicite peut être nécessaire. print peut recevoir plusieurs arguments séparés par des virgules pour les afficher ensemble.',
      example: r'''print(7 / 2)
print(7.0 / 2.0)
print("Bon" + "jour")
print("Pret :", true)''',
      walkthrough:
          'Les deux premières lignes affichent 3 puis 3.5. La troisième concatène deux chaînes et affiche Bonjour. Dans la dernière ligne, la virgule transmet séparément le texte et le booléen ; print ajoute par défaut un espace entre les deux. true est écrit sans guillemets parce que c’est une décision, pas un mot à afficher littéralement. Les parenthèses servent aux appels et les guillemets aux chaînes ; aucun point-virgule n’est nécessaire en fin de ligne dans ces exemples.',
      task:
          'Compare 11 / 4 et 11.0 / 4.0 puis compose une phrase avec deux chaînes.',
      question: 'Quelle valeur a le type Bool ?',
      answers: ['"true"', '3.5', 'true'],
      correct: 2,
      feedback:
          'true sans guillemets est un Bool. "true" est une String et 3.5 une valeur numérique flottante.',
      documentTopics: [
        'swift-book: Simple Values',
        'swift-book: Integers',
        'swift-book: Floating-Point Numbers',
        'swift-book: Printing Constants and Variables',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Choisir let et var avec une intention claire',
      language: 'Swift',
      explanation:
          r'Une variable donne un nom à une valeur et une constante conserve une valeur sans permettre sa réaffectation. Swift utilise let pour une constante et var pour une valeur que l’on modifiera. Privilégie let lorsque le nom n’a pas besoin de changer. Le signe = initialise ou affecte ; il se lit « reçoit ». Swift peut déduire le type de la première valeur, ou le lire après deux-points. Le type ne change pas ensuite arbitrairement. Une chaîne peut inclure une valeur avec \(expression), une écriture appelée interpolation. Elle facilite un message lisible sans convertir manuellement chaque nombre en texte.',
      example: r'''let nom = "Mina"
var points: Int = 3
let avant = points
points += 2
print("\(nom) : \(avant) puis \(points)")''',
      walkthrough:
          r'nom est une constante textuelle et points un entier modifiable. avant reçoit 3 avant l’ajout. += 2 augmente points à 5 ; avant garde sa valeur. À l’intérieur de la chaîne finale, chaque séquence \(...) évalue une expression et insère son résultat dans le message. La sortie est Mina : 3 puis 5. Les parenthèses d’interpolation ne constituent pas un nouvel appel à print ; elles désignent les parties variables de cette même chaîne.',
      task:
          'Ajoute une pénalité de 1 point et compose un message qui donne le nom et le score final.',
      question: 'Quel nom peut recevoir une nouvelle valeur dans cet exemple ?',
      answers: ['points', 'nom', 'avant'],
      correct: 0,
      feedback:
          'points utilise var. nom et avant utilisent let et ne peuvent pas être réaffectés.',
      documentTopics: [
        'swift-book: Simple Values',
        'swift-book: Constants and Variables',
        'swift-book: Printing Constants and Variables',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un chemin avec une condition booléenne',
      language: 'Swift',
      explanation:
          'Une comparaison produit un Bool, vrai ou faux. >= teste un seuil en incluant l’égalité et == teste une égalité. if choisit un bloc si la condition vaut true ; else décrit le chemin contraire. Swift exige un booléen : un entier ne signifie pas automatiquement « vrai s’il est non nul ». Les accolades sont obligatoires autour du corps, même pour une seule action. L’indentation aide à distinguer ces chemins. Une variable créée à l’intérieur d’un bloc n’est visible que dans sa portée. Pour un premier jeu, cela suffit à choisir si un score permet de franchir une porte.',
      example: r'''let points = 5
if points >= 5 {
    print("Porte ouverte")
} else {
    print("Collecte encore")
}
print("Tour termine")''',
      walkthrough:
          'Le test 5 >= 5 est vrai : le programme exécute le premier print et ignore le second. Le dernier print est placé après les blocs et s’exécute dans les deux cas. Les accolades ouvrent et ferment les groupes d’instructions, sans parenthèses obligatoires autour du test. L’expression points >= 5 lit le score sans le modifier. Remplacer >= par > changerait le traitement du cas exact de cinq points, ce qui montre l’intérêt des essais aux limites.',
      task:
          'Teste les scores 4, 5 et 6 puis modifie la règle pour exiger strictement plus de 5 points.',
      question: 'Quelle expression convient à la condition de if ?',
      answers: [
        'points tout seul quand c’est un Int',
        'points >= 5',
        'Une affectation points = 5',
      ],
      correct: 1,
      feedback:
          'points >= 5 produit un Bool. Un entier seul n’est pas une condition booléenne en Swift et = sert à l’affectation.',
      documentTopics: [
        'swift-book: Control Flow',
        'swift-book: Conditional Statements',
      ],
    ),
    FoundationTopic(
      id: 'array-basics',
      title: 'Ajouter et remplacer dans un tableau de valeurs',
      language: 'Swift',
      explanation:
          'Un Array rassemble des éléments de même type dans un ordre. Les crochets entourent les valeurs initiales et les virgules les séparent ; [String] décrit un tableau de chaînes. L’indice de la première position vaut 0. count donne le nombre d’éléments et append ajoute une valeur à la fin. Le point choisit une propriété ou une méthode, une opération appelée avec des parenthèses. Un tableau déclaré avec var autorise ces modifications, alors que let les interdit. Un tableau Swift se comporte comme une valeur : en conserver une copie avant une modification permet de retrouver l’ancien contenu. Observons ces gestes avant le for...in.',
      example: r'''var objets = ["cle", "carte"]
let avant = objets
objets.append("lampe")
objets[0] = "boussole"
print(objets.count)
print(avant[0], objets[0])''',
      walkthrough:
          'Lance le fichier selon la procédure de ton système : il doit afficher 3 puis cle boussole. append ajoute lampe à l’indice 2 ; l’affectation à l’indice 0 remplace la première valeur du tableau objets. avant conserve le contenu précédent : avant[0] vaut toujours cle. Ce comportement de valeur reste vrai même si Swift optimise la copie du stockage en interne. La longueur 3 ne désigne pas une position présente. Un tableau vide s’écrit par exemple var objets: [String] = [] ; il a count égal à zéro et ne possède aucun premier élément. Toute lecture par indice exige une position réellement présente.',
      task:
          'Ajoute "corde" avec append : objets.count doit valoir 4 et avant.count doit rester 2. Pour l’essai vide, ne garde que la création typée vide et print(objets.count), attendu à 0.',
      question: 'Pourquoi avant[0] conserve-t-il cle ?',
      answers: [
        'append remplace toujours le tableau par du texte',
        'Les tableaux ont un comportement de valeur et avant garde le contenu copié',
        'Les indices commencent à 1 en Swift',
      ],
      correct: 1,
      feedback:
          'Le tableau copié dans avant garde son ancien contenu. Modifier objets ne modifie pas cette valeur, et les indices commencent bien à zéro.',
      documentTopics: [
        'swift-book-c283df537f7422b72147',
        'swift-book-4029b3efdea1feff498f',
        'swift-book-81169db98ae592a6f268',
      ],
    ),
    FoundationTopic(
      id: 'arrays',
      title: 'Parcourir un tableau de valeurs',
      language: 'Swift',
      explanation:
          'Un Array est une collection ordonnée d’éléments du même type. Les crochets entourent ses valeurs et les virgules les séparent. Son premier indice est 0 et count donne le nombre d’éléments. Une boucle for...in visite ces éléments dans l’ordre en leur donnant un nom local. Avec un tableau déclaré par let, les valeurs de cette collection ne sont pas modifiées dans notre exemple. Pour un tableau qui doit recevoir des ajouts, var autorise ses changements. Swift vérifie les accès par indice et arrête le programme sur un indice hors limites ; prévois donc les bornes au lieu de supposer un élément présent.',
      example: r'''let objets = ["cle", "carte", "lampe"]
print(objets[0])
print(objets.count)
for objet in objets {
    print(objet)
}''',
      walkthrough:
          'Le type [String] est déduit des trois chaînes. objets[0] affiche cle et count affiche 3. La boucle donne ensuite cle, carte et lampe au nom objet, puis affiche chaque valeur. Les accolades entourent le corps répété ; les crochets servent à la collection ou à un accès par indice selon leur emplacement. Le parcours ne demande pas de calculer un indice et traite naturellement tous les éléments présents dans ce tableau.',
      task:
          'Ajoute une boussole dans la liste initiale et prédis count ainsi que les sorties du parcours.',
      question: 'Quel indice désigne le premier élément de ce tableau ?',
      answers: ['1', '3', '0'],
      correct: 2,
      feedback:
          'Les indices commencent à zéro. Trois éléments possèdent les indices 0, 1 et 2.',
      documentTopics: [
        'swift-book: Arrays',
        'swift-book: Array Type Shorthand Syntax',
        'swift-book: For-In Loops',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Définir une fonction et utiliser son résultat',
      language: 'Swift',
      explanation:
          'Une fonction est une recette réutilisable. func annonce son nom, puis les paramètres entre parenthèses nomment ses entrées et précisent leur type après deux-points. La flèche -> indique le type du résultat. return termine l’appel et transmet la valeur calculée à l’appelant. L’appel donne des valeurs concrètes, appelées arguments. Par défaut, Swift reprend le nom du paramètre comme étiquette dans cet appel. La définition seule n’exécute pas le calcul : elle prépare la recette. Nous utiliserons d’abord une fonction nommée pour bien comprendre ses entrées et sa sortie avant de transmettre une recette à map.',
      example: r'''func doubler(nombre: Int) -> Int {
    return nombre * 2
}
let premier = doubler(nombre: 4)
let second = doubler(nombre: 3)
print(premier + second)''',
      walkthrough:
          'Int après nombre décrit le paramètre entier et -> Int annonce un retour entier. doubler(nombre: 4) transmet 4 et reçoit 8 ; premier conserve ce résultat. Le deuxième appel transmet 3 et reçoit 6. Le dernier print additionne ces deux résultats et affiche 14. nombre: dans l’appel est une étiquette, tandis que nombre: Int dans la définition décrit le paramètre. Le nom nombre est local à la fonction ; aucun nom global du même nom n’est nécessaire.',
      task:
          'Crée tripler avec un paramètre nombre: Int et additionne les résultats de tripler(nombre: 2) et tripler(nombre: 5).',
      question: 'Que transmet return nombre * 2 pour un argument égal à 4 ?',
      answers: [
        'Le résultat entier 8',
        'Un affichage automatique de 4',
        'Le texte nombre',
      ],
      correct: 0,
      feedback:
          'return fournit 8 à l’appelant. L’affichage est séparé : c’est print qui écrit le résultat de l’addition finale.',
      documentTopics: ['swift-book-edd731a4e5cbbd0c97d3'],
    ),
    FoundationTopic(
      id: 'functions-closures',
      title: 'Créer une fonction puis reconnaître une closure',
      language: 'Swift',
      explanation:
          r'Une fonction est une recette réutilisable. func annonce son nom, les paramètres indiquent les entrées et leurs types après deux-points, puis -> annonce le type du résultat. return transmet ce résultat à l’appelant. Swift utilise par défaut le nom du paramètre comme étiquette dans l’appel, ce qui rend son sens visible. Une closure est aussi une recette, écrite directement entre accolades sans nom de fonction. La méthode map d’un tableau utilise une closure pour transformer chaque élément et construire un nouveau tableau. Nous écrirons son paramètre explicitement avant de rencontrer plus tard le raccourci $0.',
      example: r'''func doubler(nombre: Int) -> Int {
    return nombre * 2
}
print(doubler(nombre: 4))
let nombres = [2, 3, 4]
let doubles = nombres.map { nombre in nombre * 2 }
print(doubles)''',
      walkthrough:
          r'L’appel doubler(nombre: 4) utilise l’étiquette nombre et renvoie 8. map appelle ensuite la closure avec chaque entier du tableau. Dans { nombre in nombre * 2 }, in sépare le paramètre des instructions qui produisent son résultat. doubles contient [4, 6, 8] et nombres reste [2, 3, 4]. La closure effectue ici la même recette que la fonction nommée. Le raccourci $0 désignerait ce premier paramètre lorsqu’on n’écrit pas de nom explicite.',
      task:
          'Transforme map pour ajouter 10 à chaque entier et compare le nouveau tableau à l’original.',
      question: 'Que contient doubles après map ?',
      answers: ['[4, 6, 8]', '[2, 3, 4]', '[8]'],
      correct: 0,
      feedback:
          'map conserve un résultat par élément. La multiplication par deux produit 4, 6 et 8 dans le même ordre.',
      documentTopics: [
        'swift-book: Functions and Closures',
        'swift-book: Defining and Calling Functions',
        'swift-book: Closures',
      ],
    ),
    FoundationTopic(
      id: 'optionals',
      title: 'Prévoir un nom présent ou absent',
      language: 'Swift',
      explanation:
          'Un optionnel représente deux possibilités : une valeur existe ou elle est absente. String? décrit une chaîne optionnelle et nil représente son absence. Ce contrat ne se confond ni avec une chaîne vide ni avec le texte "nil". if let permet de récupérer une valeur présente sous un nom utilisable dans son bloc ; sinon le chemin else traite l’absence. Cette vérification évite de forcer un déballage avec !, qui arrêterait le programme si la valeur manquait. Les optionnels sont fréquents lors d’une recherche ou d’une conversion, car ne pas trouver est une situation normale que le programme doit pouvoir décrire.',
      example: r'''let nom: String? = "Mina"
if let nom = nom {
    print("Bonjour \(nom)")
} else {
    print("Bonjour invite")
}''',
      walkthrough:
          'Le nom extérieur possède le type String?, donc peut manquer. if let vérifie sa présence puis crée dans le bloc une constante du même nom contenant cette fois une String utilisable directement. La sortie est Bonjour Mina. Avec nil à la première ligne, la liaison échouerait et seul Bonjour invite apparaîtrait. La portée du nom intérieur est le bloc vrai. Une chaîne vide serait quand même présente et entrerait dans ce premier chemin, d’où la nécessité de distinguer absence et contenu.',
      task:
          'Essaie "Mina", nil puis "" et décris dans quel chemin passe chaque cas.',
      question: 'Quand le corps de if let s’exécute-t-il ?',
      answers: [
        'Uniquement lorsque nom vaut nil',
        'Lorsque l’optionnel contient une valeur',
        'Toujours, même en l’absence de valeur',
      ],
      correct: 1,
      feedback:
          'La liaison optionnelle extrait seulement une valeur présente. Si nom vaut nil, le bloc else traite l’absence.',
      documentTopics: ['swift-book: Optionals', 'swift-book: Optional Binding'],
    ),
    FoundationTopic(
      id: 'safe-number',
      title: 'Reconnaître la réussite d’une conversion en entier',
      language: 'Swift',
      explanation:
          'Le type Int propose un initialiseur qui tente de lire un nombre depuis une String. Int(texte) fournit un Int?, car certains textes ne représentent aucun entier accepté. Ce résultat optionnel contient un nombre en cas de réussite ou nil en cas d’échec. if let récupère le nombre seulement dans le chemin où il existe. Nous pouvons ensuite calculer avec lui sans forcer le déballage par !. Une entrée "0" est une réussite dont la valeur est zéro ; un texte vide ou invalide ne doit pas être assimilé à ce nombre. Les valeurs trop grandes pour la capacité de Int font également échouer cette conversion.',
      example: r'''let texte = "12"
let conversion = Int(texte)
if let nombre = conversion {
    print(nombre + 1)
} else {
    print("Nombre invalide")
}''',
      walkthrough:
          'Int(texte) tente la conversion au lancement du script ; il ne s’agit pas d’une annotation écrite après un nom. Avec "12", conversion contient 12 et if let crée nombre comme un Int utilisable dans ce bloc. La sortie attendue est 13. Avec "0", le même chemin affiche 1. Avec "dragon" ou "", conversion vaut nil et le programme affiche Nombre invalide. La variable optionnelle et la constante extraite portent ici des noms différents pour rendre leurs rôles visibles. Aucune erreur de compilation n’est attendue pour ces textes invalides : c’est leur conversion à l’exécution qui échoue normalement.',
      task:
          'Remplace le texte par "12", "0", "dragon" puis "" et relance le fichier selon la procédure de ton système. Compare aux sorties attendues 13, 1, Nombre invalide et Nombre invalide.',
      question: 'Quel type Swift déduit-il pour conversion ?',
      answers: [
        'String, car le fichier contient des guillemets',
        'Int, garanti même si le texte est invalide',
        'Int?, car la conversion peut ne fournir aucun nombre',
      ],
      correct: 2,
      feedback:
          'Le résultat est optionnel. if let distingue sa présence de son absence et fournit un Int utilisable seulement dans le chemin de réussite.',
      documentTopics: [
        'swift-book-d35e46c32087ad5b9065',
        'swift-book-4f487e9fb8f0488155a0',
      ],
    ),
    FoundationTopic(
      id: 'structures',
      title: 'Regrouper des propriétés dans une structure',
      language: 'Swift',
      explanation:
          'Une structure définit un type qui regroupe des informations nommées, appelées propriétés. struct commence sa définition et les accolades entourent les propriétés. Comme pour nos variables, let interdit de modifier une propriété et var autorise sa modification si l’instance est elle-même modifiable. Une instance est une valeur concrète de ce nouveau type. Swift prépare ici un initialiseur par propriétés : Profil(nom: "Mina", points: 3) construit une instance en donnant chaque valeur avec son étiquette. Le point lit ou modifie ensuite une propriété. Une structure est un type valeur ; sa copie conserve des propriétés indépendantes pour les simples types valeur que nous utilisons ici.',
      example: r'''struct Profil {
    let nom: String
    var points: Int
}
let depart = Profil(nom: "Mina", points: 3)
var copie = depart
copie.points += 2
print(depart.points)
print(copie.points)''',
      walkthrough:
          'Enregistre ce script complet dans bonjour.swift puis lance-le. La définition seule ne fabrique pas un profil. L’appel Profil(nom: "Mina", points: 3) crée la valeur depart. var copie reçoit sa copie, puis += 2 augmente seulement copie.points à 5. Les sorties attendues sont donc 3 puis 5. depart utilise let : même sa propriété déclarée var ne pourrait pas être modifiée à travers cette constante. copie utilise var, mais copie.nom reste une propriété let ; la réaffecter serait aussi refusé. Il faut distinguer la possibilité de modifier l’instance et celle de modifier chacune de ses propriétés.',
      task:
          'Provoque séparément une réaffectation de depart.points puis de copie.nom et lis les diagnostics. Rétablis le script et change le gain à 4 : attends les sorties 3 puis 7.',
      question: 'Pourquoi copie.points peut-il changer dans cet exemple ?',
      answers: [
        'L’instance copie et sa propriété points autorisent toutes deux la modification',
        'Toute propriété d’une structure est modifiable, même avec let',
        'Copier une structure retire tous ses types',
      ],
      correct: 0,
      feedback:
          'copie est une variable var et points est une propriété var. Ces deux autorisations permettent la modification ; depart garde sa valeur copiée et nom reste une propriété constante.',
      documentTopics: [
        'swift-book-daf62ea28499589749c0',
        'swift-book-c9ff2eb5b2bded6193c7',
        'swift-book-1a25a2b6f7dfa2e84f79',
        'swift-book-4029b3efdea1feff498f',
        'swift-book-08776862f527f1301436',
      ],
    ),
    FoundationTopic(
      id: 'enumerations',
      title: 'Nommer les seuls états possibles et tous les traiter',
      language: 'Swift',
      explanation:
          'Une énumération définit un type dont les valeurs possibles sont des cas nommés. enum Etat limite ici une livraison à attente, route ou livree. Ce ne sont ni des textes libres ni des entiers implicites. switch examine l’état et case associe chaque valeur à son action. Swift exige une couverture complète : chaque état doit avoir un chemin, directement ou par un default. Écrire les cas un par un rend visible un oubli lorsque tu ajoutes un nouvel état au type. Une branche choisie ne continue pas automatiquement dans la suivante.',
      example: r'''enum Etat {
    case attente
    case route
    case livree
}

let etat = Etat.route
switch etat {
case .attente:
    print("Preparation")
case .route:
    print("Transport")
case .livree:
    print("Reception")
}''',
      walkthrough:
          'Remplace bonjour.swift puis compile et lance selon ton système comme dans l’environnement du cours. Etat.route donne son type à etat et la sortie attendue est Transport seulement. Le point abrégé dans case .route suffit parce que switch connaît déjà le type. Supprimer le cas livree ferait refuser ce switch incomplet, même si la valeur actuelle est route. Le compilateur demande des chemins pour les valeurs possibles du type, pas seulement pour cet essai particulier.',
      task:
          'Teste les trois valeurs à tour de rôle. Ajoute ensuite case annulee à Etat : observe le diagnostic tant que le switch ne possède pas sa branche, puis ajoute cette branche avec un message et retrouve une compilation réussie.',
      question:
          'Pourquoi conserver le cas livree si etat vaut actuellement route ?',
      answers: [
        'Toutes les branches doivent toujours s’exécuter',
        'Le switch doit couvrir les valeurs possibles de Etat',
        'route et livree représentent forcément le même entier',
      ],
      correct: 1,
      feedback:
          'La couverture se vérifie pour le type Etat entier. Elle aide à détecter une nouvelle possibilité oubliée dans une décision existante.',
      documentTopics: [
        'swift-book-578e0c89e01b54f30065',
        'swift-book-8f5685f2a31021135783',
      ],
    ),
    FoundationTopic(
      id: 'dictionaries',
      title: 'Chercher une quantité avec un résultat optionnel',
      language: 'Swift',
      explanation:
          'Un dictionnaire associe chaque clé unique à une valeur. [String: Int] décrit des noms de produits liés à des quantités entières. Les crochets d’initialisation contiennent les paires clé: valeur, et stock["pomme"] = 5 ajoute ou remplace cette quantité. Une lecture par clé renvoie Int? : même avec des valeurs de type Int, la clé cherchée peut manquer. if let extrait donc la quantité seulement si elle existe. Zéro est une vraie quantité présente, différente de nil. Affecter nil à une clé retire son entrée ; count compte les entrées restantes.',
      example: r'''var stock: [String: Int] = ["pomme": 3, "poire": 0]
stock["pomme"] = 5
let produit = "poire"
if let quantite = stock[produit] {
    print("Quantite : \(quantite)")
} else {
    print("Produit absent")
}
stock["poire"] = nil
print(stock.count)''',
      walkthrough:
          'La recherche se fait avant le retrait : les sorties attendues sont Quantite : 0 puis 1. L’optionnel de poire contient bien zéro et if let entre dans la première branche. Avec prune, la première ligne devient Produit absent ; la recherche n’ajoute aucune entrée. La suppression de poire ramène le compte à un produit. Le dictionnaire ne garantit pas un ordre de parcours ; cet exemple lit une clé précise et ne dépend donc pas d’un ordre entre produits.',
      task:
          'Teste pomme, poire et prune. Remplace ensuite la création par var stock: [String: Int] = [:], retire seulement l’écriture de pomme et garde la recherche et le retrait : attends Produit absent puis 0. [:] est le dictionnaire vide, tandis que [] seul servirait au tableau vide.',
      question: 'Quel type obtient-on en lisant stock[produit] ici ?',
      answers: [
        'Toujours Int sans absence possible',
        'String',
        'Int?, car la clé peut manquer',
      ],
      correct: 2,
      feedback:
          'La recherche renvoie un optionnel même si les valeurs présentes sont des Int. if let sépare la présence d’une quantité, y compris zéro, et l’absence de clé.',
      documentTopics: [
        'swift-book-f8c847652ab26b2a4921',
        'swift-book-5e65f3590a4468cff0a5',
      ],
    ),
    FoundationTopic(
      id: 'handled-errors',
      title: 'Rendre un échec visible avec throws et do-catch',
      language: 'Swift',
      explanation:
          'Une erreur peut être représentée par une valeur d’énumération. : Error indique que notre type respecte le protocole Error : un protocole est un contrat de capacité, ici la capacité à représenter une erreur. throws annonce qu’une fonction peut échouer et throw transmet l’erreur à son appelant au lieu de rendre le résultat normal. L’appel utilise try pour rendre cette possibilité visible. do regroupe les instructions essayées ; catch choisit le traitement de l’erreur reçue. Cette démarche conserve la différence entre une quantité négative refusée et un résultat valide de zéro.',
      example: r'''enum ErreurPrix: Error {
    case quantiteNegative
}

func prix(_ quantite: Int) throws -> Int {
    if quantite < 0 {
        throw ErreurPrix.quantiteNegative
    }
    return quantite * 4
}

for quantite in [3, 0, -1] {
    do {
        let total = try prix(quantite)
        print(total)
    } catch ErreurPrix.quantiteNegative {
        print("Quantite negative")
    } catch {
        print("Autre erreur")
    }
}''',
      walkthrough:
          'La fonction utilise _ devant le paramètre pour permettre l’appel prix(3) sans étiquette, comme annoncé par sa signature. Les sorties attendues sont 12, 0 et Quantite negative. Le dernier appel quitte la fonction avant la multiplication et ne réalise pas print(total). Le premier catch reconnaît la valeur de notre énumération ; le dernier couvre les autres erreurs possibles du contrat throws non spécialisé. Retirer try serait refusé à la compilation. Le contrôle du signe ne couvre pas tous les débordements de Int et ces derniers ne deviennent pas automatiquement des erreurs rattrapables.',
      task:
          'Teste [1, -2, 2] pour obtenir 4, le refus puis 8. Retire provisoirement try, observe le refus de compilation puis rétablis-le avant de lancer. Explique pourquoi remplacer une quantité refusée par zéro cacherait une information utile à l’appelant.',
      question: 'Quel mot annonce la possibilité d’échec dans la signature ?',
      answers: ['throws', 'try', 'case'],
      correct: 0,
      feedback:
          'throws appartient au contrat de la fonction. try marque un appel susceptible d’échouer ; throw transmet une erreur et catch la traite.',
      documentTopics: [
        'swift-book-2795726a9374883138db',
        'swift-book-7548a8b7b835789710f4',
        'swift-book-943bb78e1535e7b68eda',
      ],
    ),
  ],
  'dart': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Dart',
      language: 'Dart',
      explanation:
          'Dart est un langage de programmation utilisé pour construire des applications, des outils en ligne de commande et des services. Flutter utilise Dart pour ses interfaces, mais Dart peut aussi fonctionner seul : nous commencerons par le langage avant les écrans. Un programme est un texte d’instructions que les outils Dart vérifient puis exécutent ou compilent. La bibliothèque de base contient déjà les nombres, le texte et les opérations d’affichage. Une fonction main marque le début des actions. Après un premier message, tu apprendras à nommer les valeurs, choisir un chemin et représenter une information absente sans présupposer de connaissances en Flutter.',
      example: r'''void main() {
  print('Bonjour Dart');
}''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis réalise le petit défi. L’étape suivante montre où analyser et lancer le programme. Compare la sortie à ta prédiction, change un élément à la fois et explique ce que tu as observé avec le quiz. '
          'main est le nom du point de départ. void indique que cette fonction ne rend pas de résultat utile à l’appelant. Les parenthèses vides n’annoncent aucun paramètre et les accolades entourent son corps. print affiche la chaîne entre quotes ; les quotes n’appartiennent pas au message final. Le point-virgule termine l’instruction. La sortie montre Bonjour Dart sur une ligne. Ce fichier est déjà un programme Dart complet et n’a pas besoin d’un widget Flutter.',
      task: 'Fais annoncer le nom d’une petite application de ton invention.',
      question: 'Où commencent les instructions de ce programme ?',
      answers: [
        'Dans le nom du fichier seulement',
        'Dans une interface Flutter obligatoire',
        'Dans main',
      ],
      correct: 2,
      feedback:
          'main est le point de départ Dart. Un affichage console ne nécessite pas Flutter.',
      documentTopics: ['dart-language: Hello World'],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Essayer DartPad puis lancer un fichier local',
      explanation:
          'Pour essayer immédiatement, ouvre dartpad.dev, choisis un exemple Dart, remplace son code par le premier programme puis clique Run. La console doit montrer le message. Pour travailler localement, installe le SDK stable depuis dart.dev/get-dart ; SDK signifie kit de développement, avec les outils et bibliothèques nécessaires. Flutter inclut déjà ce SDK si tu l’as installé. Sous Windows, winget peut effectuer l’installation avec la commande ci-dessous. Rouvre un terminal, vérifie dart --version puis crée bonjour.dart dans un éditeur de texte. Depuis le dossier contenant ce fichier, dart run le lance et dart analyze vérifie ses problèmes de code.',
      example: r'''# Windows, si Dart n’est pas déjà installé :
winget install --id=Google.DartSDK -e
dart --version
dart analyze bonjour.dart
dart run bonjour.dart''',
      walkthrough:
          'La commande winget est propre à l’installation Windows ; pour les autres systèmes, choisis la procédure correspondante sur la page du SDK. --version doit montrer Dart 3 ou une version compatible actuelle. analyze examine le fichier sans être son action d’affichage. run prépare puis exécute le programme et doit afficher Bonjour Dart. Les commandes sont saisies dans le terminal, pas entre les accolades de main. DartPad permet les mêmes petits essais de langage dans le navigateur.',
      task:
          'Lance ton message dans DartPad puis sauvegarde le programme dans bonjour.dart pour le relancer localement.',
      question: 'Quelle commande exécute notre fichier local ?',
      answers: [
        'dart run bonjour.dart',
        'print --version',
        'winget bonjour.dart',
      ],
      correct: 0,
      feedback:
          'dart run prépare et exécute le fichier. dart analyze l’examine et winget concerne l’installation de logiciels sous Windows.',
      documentTopics: [
        'Dart.dev: Get the Dart SDK — installation and verification',
        'dart-language: Hello World',
      ],
    ),
    FoundationTopic(
      id: 'values',
      title: 'Afficher nombres, texte et booléens',
      language: 'Dart',
      explanation:
          'Dart distingue notamment int pour des entiers, double pour des nombres à virgule, String pour du texte et bool pour true ou false. Dans le code, les décimales utilisent un point. Les chaînes se placent entre quotes simples ou guillemets doubles. Une expression calcule une valeur : + additionne des nombres, * les multiplie, / effectue une division donnant un double et ~/ donne un quotient entier tronqué vers zéro. Deux chaînes peuvent être assemblées avec +. Le choix de l’opérateur doit correspondre au type de donnée et au résultat voulu. Afficher les expressions séparément aide à observer ces différences avant de les combiner.',
      example: r'''void main() {
  print(7 / 2);
  print(7 ~/ 2);
  print('3' + '4');
  print(true);
}''',
      walkthrough:
          'La première division produit 3.5. L’opérateur ~/ de la deuxième garde le quotient entier 3. Le + de la troisième ligne concatène deux chaînes et affiche 34, sans additionner les chiffres. La dernière affiche un booléen true. Les points-virgules terminent les instructions et les parenthèses transmettent une expression à print. Les quotes autour de 3 et 4 sont donc importantes : elles changent la sorte de valeur et le sens du +.',
      task:
          'Répartis 11 objets en groupes de 4 avec / puis ~/ et affiche un titre pour distinguer les résultats.',
      question: 'Quel résultat produit 7 ~/ 2 ?',
      answers: ['3.5', '3', '4'],
      correct: 1,
      feedback:
          '~/ effectue une division entière tronquée vers zéro. / donnerait ici le double 3.5.',
      documentTopics: [
        'dart-language: Numbers',
        'dart-language: Strings',
        'dart-language: Booleans',
      ],
    ),
    FoundationTopic(
      id: 'variables',
      title: 'Comprendre var, final et const',
      language: 'Dart',
      explanation:
          'Une variable nomme une valeur. var permet au compilateur de déduire son type depuis l’initialisation et autorise une réaffectation compatible avec ce type. final permet une seule affectation du nom ; const exige en plus une valeur constante connue à la compilation. Le signe = se lit « reçoit » et la partie droite est calculée avant l’affectation. Ces mots décrivent la liaison, pas systématiquement la possibilité de modifier l’objet désigné : une liste créée normalement peut changer même si son nom est final. Nous commencerons avec des entiers et une constante simple avant d’observer les collections.',
      example: r'''void main() {
  var points = 3;
  final avant = points;
  const bonus = 2;
  points += bonus;
  print('Avant : $avant, apres : $points');
}''',
      walkthrough:
          r'points reçoit 3 et son type int est déduit. avant prend cette valeur à cet instant ; bonus vaut constamment 2. += ajoute bonus à points, qui devient 5. Dans la chaîne finale, $avant et $points insèrent les valeurs des noms : c’est une interpolation. La sortie montre Avant : 3, apres : 5. avant ne change pas après le calcul. Utiliser final pour points aurait interdit sa réaffectation par +=.',
      task:
          'Ajoute un retrait d’un point, puis conserve le score final dans un nouveau final et affiche-le.',
      question: 'Quel mot exige une valeur constante à la compilation ?',
      answers: ['var', 'final dans tous les cas', 'const'],
      correct: 2,
      feedback:
          'const impose une constante de compilation. final peut recevoir une valeur calculée à l’exécution, mais son nom ne sera affecté qu’une fois.',
      documentTopics: [
        'dart-language: Variables',
        'dart-language: Final and const',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir un bloc selon une comparaison',
      language: 'Dart',
      explanation:
          'Une comparaison pose une question et donne un booléen. points >= 5 demande si le score vaut au moins cinq ; == teste l’égalité et != une différence. Dart exige une valeur bool pour la condition de if. Un entier seul ne signifie pas automatiquement vrai ou faux. if exécute le bloc correspondant à true et else propose le chemin contraire. Les parenthèses entourent le test et les accolades regroupent les actions. L’indentation aide à suivre les blocs, mais les accolades les délimitent réellement. Un test aux valeurs juste avant, sur et après le seuil permet de vérifier que la comparaison traduit bien la règle souhaitée.',
      example: r'''void main() {
  final points = 5;
  if (points >= 5) {
    print('Porte ouverte');
  } else {
    print('Collecte encore');
  }
  print('Tour termine');
}''',
      walkthrough:
          'Le test 5 >= 5 vaut true, donc la première branche affiche Porte ouverte et la seconde est sautée. Tour termine est placé après la décision et sera affiché dans tous les cas. Les points-virgules terminent les opérations de sortie, tandis que les accolades ouvrent et ferment les chemins. La condition lit points sans modifier cette valeur final. Remplacer >= par > changerait précisément le cas où le score vaut cinq.',
      task:
          'Règle une porte à huit points, prédis les sorties pour sept, huit et neuf puis teste ces trois valeurs pour comparer.',
      question: 'Quelle expression produit une condition bool valide ?',
      answers: [
        'points >= 5',
        'points tout seul lorsqu’il est int',
        'Le nom print',
      ],
      correct: 0,
      feedback:
          'La comparaison donne true ou false. Dart n’utilise pas directement un entier comme condition de if.',
      documentTopics: [
        'dart-language: Control flow statements',
        'dart-language: If',
      ],
    ),
    FoundationTopic(
      id: 'lists',
      title: 'Modifier une liste conservée par final',
      language: 'Dart',
      explanation:
          'Une List regroupe des éléments dans un ordre. <String> précise que notre liste accepte des chaînes ; les crochets entourent ses valeurs initiales. add ajoute un élément et length donne le nombre d’éléments. L’indice du premier vaut 0. final interdit de remplacer le nom par une autre liste, mais cette liste créée normalement reste mutable : add est donc autorisé. Une boucle for...in parcourt chaque élément et donne un nom local à la valeur courante. Une liste constante aurait d’autres règles de modification. Distinguer la stabilité d’une liaison et la mutabilité du contenu prépare la première leçon historique sur final.',
      example: r'''void main() {
  final objets = <String>['cle', 'carte'];
  objets.add('lampe');
  print(objets.length);
  print(objets[0]);
  for (final objet in objets) {
    print(objet);
  }
}''',
      walkthrough:
          'Le nom objets est final et reçoit une liste mutable de deux chaînes. add lui ajoute lampe sans remplacer cette liste ; length devient 3. objets[0] lit cle. La boucle affiche ensuite cle, carte et lampe. final objet crée le nom courant pour chaque passage et ne modifie pas la collection. Les chevrons <String> décrivent les éléments autorisés ; ils ne sont pas des signes de comparaison à cet emplacement.',
      task:
          'Ajoute une boussole à la liste et vérifie que sa longueur change malgré la déclaration final.',
      question: 'Pourquoi objets.add est-il autorisé ?',
      answers: [
        'Parce que final supprime les types',
        'Parce que final interdit la réaffectation du nom, pas cet ajout',
        'Parce que la liste est constante',
      ],
      correct: 1,
      feedback:
          'La même liste mutable reste associée au nom objets. Son contenu peut évoluer même si cette liaison est final.',
      documentTopics: [
        'dart-language: Lists',
        'dart-language: Final and const',
        'dart-language: Control flow statements',
      ],
    ),
    FoundationTopic(
      id: 'functions',
      title: 'Créer une fonction qui renvoie un entier',
      language: 'Dart',
      explanation:
          'Une fonction est une recette réutilisable qui reçoit éventuellement des informations et peut rendre une valeur. Son type de résultat précède son nom ; les paramètres indiquent chacun un type et un nom. Un appel leur fournit des arguments concrets. return transmet le résultat au code appelant et termine l’appel. La définition peut se placer à côté de main dans le fichier. Définir une fonction ne lance pas son calcul : il faut l’appeler avec des parenthèses. Cette organisation permet d’utiliser un résultat dans plusieurs calculs sans mélanger la recette et son affichage, ce qui prépare aussi les fonctions qui fourniront un résultat plus tard.',
      example: r'''int doubler(int nombre) {
  return nombre * 2;
}
void main() {
  final resultat = doubler(6);
  print(resultat);
}''',
      walkthrough:
          'Le premier int décrit le retour de doubler et le second le paramètre nombre. L’exécution commence dans main, qui appelle doubler(6). nombre reçoit 6 ; la multiplication donne 12 et return le transmet. resultat conserve 12 puis print l’affiche. void main n’annonce pas de valeur de retour utile, alors que doubler promet un int. Les deux fonctions possèdent des blocs distincts et le paramètre nombre n’est visible que dans celui de doubler.',
      task:
          'Ajoute une fonction addition avec deux paramètres int et combine deux appels à doubler.',
      question: 'Que renvoie doubler(6) ?',
      answers: ['Le texte nombre', '6', '12'],
      correct: 2,
      feedback:
          'L’appel calcule 6 × 2 et return transmet l’entier 12. print réalise ensuite l’affichage du résultat.',
      documentTopics: ['dart-language: Functions'],
    ),
    FoundationTopic(
      id: 'nullability',
      title: 'Prévoir une chaîne absente avec String?',
      language: 'Dart',
      explanation:
          'Une donnée peut manquer : un nom non renseigné ou une recherche sans résultat. Dart représente cette absence par null. String désigne une chaîne présente, tandis que String? autorise une chaîne ou null. Le ? fait partie du type et oblige à prendre l’absence en compte. Une variable locale de type nullable sans initialisation explicite commence à null. L’opérateur ?? fournit une valeur de repli lorsque sa partie gauche est null ; il conserve les autres valeurs, y compris une chaîne vide. Cette distinction évite de traiter toute absence comme du texte ou d’accéder à une propriété d’une valeur qui n’existe pas.',
      example: r'''void main() {
  String? nom;
  final affichage = nom ?? 'Invite';
  print(affichage);
}''',
      walkthrough:
          'nom peut être absent grâce à String? et vaut initialement null. L’expression nom ?? "Invite" utilise donc la chaîne de droite et affichage reçoit Invite. print affiche ce repli. Si tu initialises nom à "Mina", le nom est conservé. Si tu l’initialises à une chaîne vide, le repli ne sera pas choisi : vide et absent sont deux cas différents. Aucun point d’exclamation n’est nécessaire pour forcer une présence que nous n’avons pas prouvée.',
      task:
          'Teste le nom absent, le nom Mina et le texte vide en entourant la sortie de repères pour voir la différence.',
      question: 'Quand ?? choisit-il la valeur de droite ?',
      answers: [
        'Lorsque la valeur de gauche est null',
        'Pour toute chaîne vide automatiquement',
        'À chaque appel sans condition',
      ],
      correct: 0,
      feedback:
          '?? traite précisément null. Une chaîne vide reste une valeur présente et n’active pas ce repli.',
      documentTopics: [
        'dart-language: Null safety',
        'dart-language: Default value',
        'foundation_courses: Prévoir une valeur absente',
      ],
    ),
    FoundationTopic(
      id: 'futures',
      title: 'Attendre le résultat d’une Future',
      language: 'Dart',
      explanation:
          'Certaines opérations donnent leur résultat plus tard, par exemple une lecture de fichier ou une réponse distante. Future<T> représente un résultat à venir de type T, ou une erreur. async permet à une fonction d’utiliser await ; await suspend la suite de cette fonction jusqu’au résultat attendu sans effectuer une attente active qui occuperait inutilement le programme. Nous simulerons ce délai avec Future.delayed plutôt qu’avec un vrai réseau. La fonction appelante reçoit la valeur terminée après await. Déclarer async ne déplace pas automatiquement un calcul lourd sur un autre processeur : il s’agit ici de composer un résultat différé.',
      example: r'''Future<String> saluer() async {
  await Future<void>.delayed(const Duration(milliseconds: 100));
  return 'Bonjour';
}
Future<void> main() async {
  print('Patiente');
  final message = await saluer();
  print(message);
}''',
      walkthrough:
          'saluer annonce une Future dont la valeur finale sera une String. La durée constante décrit cent millisecondes et delayed fournit l’attente simulée. Après son await, la fonction renvoie Bonjour. main est aussi async pour pouvoir attendre saluer. La sortie montre d’abord Patiente, puis Bonjour après la fin de la Future. Future<void> indique ici l’absence de résultat utile de main ; cela n’empêche pas cette fonction de coordonner des opérations différées et leurs erreurs.',
      task:
          'Change le message et le délai à 200 millisecondes, puis prédis l’ordre des deux sorties.',
      question: 'Que représente Future<String> ?',
      answers: [
        'Un texte déjà imprimé',
        'Un résultat asynchrone qui fournira une String ou une erreur',
        'Une liste de caractères obligatoire',
      ],
      correct: 1,
      feedback:
          'La Future représente l’achèvement futur d’une opération. await permet de récupérer sa valeur ou de recevoir son erreur.',
      documentTopics: [
        'dart-language: Futures',
        'dart-language: Asynchronous programming',
        'dart-language: Example: async and await with try-catch',
      ],
    ),
    FoundationTopic(
      id: 'instances',
      title: 'Construire une classe et reconnaître une référence partagée',
      language: 'Dart',
      explanation:
          'Une classe décrit des objets possédant des champs et des méthodes. Chaque appel à Profil construit une instance. Le constructeur Profil(this.nom, this.points) initialise les champs de l’objet avec les arguments reçus : this désigne l’instance en cours de création. final sur le champ nom interdit de le réaffecter après cette initialisation ; points reste modifiable. Une méthode sans static agit sur l’objet choisi avant le point. Affecter une variable contenant une instance partage sa référence, sans copier l’objet. Un autre appel du constructeur crée au contraire un objet distinct.',
      example: r'''class Profil {
  final String nom;
  int points;
  Profil(this.nom, this.points);

  void ajouter() {
    points = points + 1;
  }
}

void main() {
  final premier = Profil('Mina', 3);
  final alias = premier;
  final second = Profil('Mina', 3);
  alias.ajouter();
  print(premier.points);
  print(second.points);
}''',
      walkthrough:
          'Remplace bonjour.dart, lance dart analyze bonjour.dart puis dart run bonjour.dart. Les sorties attendues sont 4 et 3. alias désigne le même objet que premier : ajouter modifie leur champ commun. Le second constructeur a créé un autre objet. final sur premier empêche de lui affecter un autre objet, mais ne rend pas points immuable. La méthode void n’a pas de résultat à conserver ; son effet est la modification de ce champ.',
      task:
          'Appelle second.ajouter deux fois et prédis 4 puis 5. Essaie séparément premier.nom = "Lina" : l’analyse doit refuser la réaffectation du champ final. Retire cet essai avant de relancer le programme.',
      question: 'Pourquoi alias.ajouter modifie-t-il premier.points ?',
      answers: [
        'Chaque instance de la classe partage toujours ses points',
        'alias et premier référencent le même objet',
        'final recopie automatiquement les champs',
      ],
      correct: 1,
      feedback:
          'L’affectation a partagé une référence. Le second appel à Profil crée un objet indépendant ; final sur une variable ne gèle pas les champs modifiables de cet objet.',
      documentTopics: [
        'dart-language-540ad0edbd75c41f2db7',
        'dart-language-7d1f0daf0afa05957b1f',
      ],
    ),
    FoundationTopic(
      id: 'maps',
      title: 'Utiliser une clé et traiter sa valeur absente',
      language: 'Dart',
      explanation:
          'Une Map associe une clé unique à une valeur. <String, int> choisit des clés textuelles et des valeurs entières ; les accolades contiennent les paires clé: valeur. Les crochets ajoutent, remplacent ou lisent une entrée. La lecture renvoie ici int? puisque la clé peut manquer, même si les valeurs stockées sont des int. Une variable locale finale contenant ce résultat peut être testée contre null puis utilisée comme entier dans la branche où elle est présente. Zéro est une valeur valide, distincte de null. length compte les entrées et remove retire une clé sans confondre cette action avec l’affectation d’un entier.',
      example: r'''void main() {
  final stock = <String, int>{'pomme': 3, 'poire': 0};
  stock['pomme'] = 5;
  final quantite = stock['poire'];
  if (quantite != null) {
    print(quantite + 1);
  } else {
    print('Produit absent');
  }
  stock.remove('poire');
  print(stock.length);
}''',
      walkthrough:
          'La recherche trouve zéro ; le test contre null est vrai et l’addition affiche 1. Le retrait de poire laisse un produit, donc la seconde sortie est 1. Avec prune dans la recherche, la première ligne devient Produit absent. Une recherche manquée n’ajoute aucune entrée. final interdit de réaffecter stock, mais cette map reste modifiable. Pour la rendre constante, il faudrait une autre déclaration ; ce n’est pas l’objectif de cet atelier.',
      task:
          'Analyse et lance le fichier avec les recherches pomme, poire puis prune. Essaie aussi <String, int>{} en retirant l’écriture de pomme : attends Produit absent puis 0. Le test de null doit précéder tout calcul sur quantite.',
      question:
          'Pourquoi la lecture d’une Map<String, int> donne-t-elle int? ?',
      answers: [
        'La clé peut être absente',
        'Tous les int valent null',
        'Chaque lecture convertit automatiquement les nombres en texte',
      ],
      correct: 0,
      feedback:
          'Le ? représente la possibilité d’absence lors de la recherche. Il ne change pas le type des quantités réellement stockées dans la map.',
      documentTopics: ['dart-language-4bc12705346ceb5797da'],
    ),
    FoundationTopic(
      id: 'future-errors',
      title: 'Attendre une Future et traiter son chemin d’échec',
      language: 'Dart',
      explanation:
          'Une Future se termine avec une valeur ou avec une erreur. async permet à une fonction d’utiliser await et fait passer son résultat par une Future. await attend ce résultat ; si la Future échoue, l’erreur apparaît à cet endroit dans le chemin d’exécution. try doit donc entourer l’attente pour permettre son traitement. throw FormatException crée ici un échec explicite avec un message ; on FormatException catch (erreur) choisit ce type et donne accès à son objet. finally exécute le nettoyage après le chemin réussi ou traité. Cette fonction locale ne contacte aucun réseau : elle fournit un exemple reproductible d’échec asynchrone.',
      example: r'''Future<int> charger(bool valide) async {
  if (!valide) {
    throw FormatException('Donnees invalides');
  }
  return 3;
}

Future<void> main() async {
  for (final valide in [true, false]) {
    try {
      final points = await charger(valide);
      print(points + 1);
    } on FormatException catch (erreur) {
      print(erreur.message);
    } finally {
      print('Essai termine');
    }
  }
}''',
      walkthrough:
          'Analyse puis lance bonjour.dart. ! inverse le booléen : avec true, la condition de refus est fausse et charger se termine avec 3. await extrait ce résultat et le programme affiche 4 puis Essai termine. Avec false, la Future se termine en erreur, l’addition est sautée et le catch affiche Donnees invalides, suivi de Essai termine grâce à finally. Ce gestionnaire ciblé ne masque pas les autres types d’échec. main attend chaque appel avant de passer au tour suivant.',
      task:
          'Teste [false, true, false] et prédis les six lignes. Remplace ensuite throw par return 0 dans la branche de refus : observe que cette variante annonce une réussite de valeur zéro et explique pourquoi elle perd la distinction avec des données invalides. Rétablis l’exception.',
      question:
          'Où faut-il placer await charger(valide) pour traiter son erreur ici ?',
      answers: [
        'Après finally pour être certain que le nettoyage a eu lieu',
        'N’importe où, la création de Future suffit toujours à traiter son erreur',
        'Dans le bloc try dont le gestionnaire doit recevoir l’erreur',
      ],
      correct: 2,
      feedback:
          'L’attente fait remonter l’échec dans le try. Le traitement porte sur la fin de la Future ; son seul type Future<int> ne garantit pas une valeur réussie.',
      documentTopics: [
        'dart-language-b49ed98bf01f28e5ad45',
        'dart-language-af800711b03337f43722',
        'dart-language-cf1cd4de3b577cc106d5',
        'dart-language-d2c174038fdb19f93aa2',
      ],
    ),
  ],
  'cobol': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à COBOL',
      language: 'COBOL',
      explanation:
          'COBOL est un langage conçu pour traiter des données de gestion : factures, mouvements de stock, paiements et rapports. Un programme décrit les données puis les actions à effectuer sur elles, souvent avec des mots anglais complets. Un compilateur comme GnuCOBOL transforme ce texte en exécutable. Nous utiliserons un format libre, qui évite les contraintes de colonnes des anciens fichiers à format fixe. Le premier programme affiche seulement une phrase. Tu apprendras ensuite à décrire des champs de texte et de nombres, les initialiser, calculer et choisir un chemin. Aucun ordinateur central ni connaissance de son environnement d’exploitation n’est nécessaire pour ce premier atelier local.',
      example: r'''identification division.
program-id. bonjour.
procedure division.
    display "Bonjour COBOL"
    stop run.''',
      walkthrough:
          'Mode d’emploi : lis l’exemple, prédis son message puis personnalise-le pour relever le défi. L’étape suivante prépare les fichiers et la compilation en format libre. Après chaque changement enregistré, compare la sortie à ta prédiction puis explique ton essai avec le quiz. '
          'identification division annonce la partie d’identité et program-id donne le nom du programme. procedure division commence les actions. display affiche le texte entre guillemets ; stop run termine l’exécution. Les points font partie de la ponctuation COBOL et terminent ici les en-têtes ou la phrase finale. Les mots-clés ne dépendent pas des majuscules, contrairement au texte entre guillemets qui est conservé. Nous n’avons pas encore de données nommées, donc une division de données n’est pas nécessaire.',
      task: 'Fais afficher le nom d’un petit atelier de facturation inventé.',
      question: 'Quelle instruction affiche un message en COBOL ?',
      answers: ['program-id', 'stop run', 'display'],
      correct: 2,
      feedback:
          'DISPLAY écrit le message. PROGRAM-ID nomme le programme et STOP RUN le termine.',
      documentTopics: ['gnucobol-manual-9131bf5b4b426ea3999c'],
    ),
    FoundationTopic(
      id: 'environment',
      title: 'Installer GnuCOBOL et choisir le format libre',
      explanation:
          'Sur Ubuntu, y compris dans WSL sous Windows, installe GnuCOBOL avec le gestionnaire apt ; cela fournit la commande cobc. WSL est un environnement Linux utilisable dans Windows. D’autres distributions sont proposées sur gnucobol.sourceforge.io. Ouvre un terminal, la fenêtre de commandes, et vérifie cobc --version. Dans un dossier atelier-cobol, enregistre le programme précédent sous bonjour.cob avec un éditeur de texte. L’option -free choisit le format libre et -x demande un exécutable autonome plutôt qu’un module chargeable. Lance ensuite le résultat depuis ce dossier. Les exemples suivants sont des fichiers complets à compiler de la même façon.',
      example: r'''# Ubuntu / WSL Ubuntu :
sudo apt install gnucobol
cobc --version
cobc -x -free bonjour.cob -o bonjour
./bonjour''',
      walkthrough:
          'La version confirme l’installation du compilateur. cobc lit bonjour.cob ; -x choisit un programme à lancer, -free évite les règles de colonnes du format fixe et -o nomme le résultat bonjour. ./bonjour lance ce fichier dans le terminal Linux indiqué. La sortie doit être Bonjour COBOL. Après chaque modification du texte, enregistre puis recompile. Si tu oublies -free, un compilateur réglé sur le format fixe peut interpréter différemment les mêmes colonnes.',
      task:
          'Compile deux messages successifs en gardant explicitement -free dans la commande.',
      question:
          'Quelle option choisit le format source utilisé par nos exemples ?',
      answers: ['-free', '-o', '--version'],
      correct: 0,
      feedback:
          '-free indique le format libre. -o donne le nom du résultat et --version affiche les informations de l’outil.',
      documentTopics: [
        'gnucobol-manual: 1.1 Hello, world!',
        'gnucobol-manual: 2.1.2 Build target',
        'gnucobol-manual: 2.1.3 Source format',
      ],
    ),
    FoundationTopic(
      id: 'structure',
      title: 'Séparer les données et les actions',
      language: 'COBOL',
      explanation:
          'Un programme COBOL organise son texte en divisions. IDENTIFICATION DIVISION donne son identité ; DATA DIVISION décrit les données ; PROCEDURE DIVISION contient les actions. ENVIRONMENT DIVISION sera utile lorsqu’on décrira certains liens avec le système, comme des fichiers. Dans les données, WORKING-STORAGE SECTION contient ici les champs de travail. Un champ est une zone nommée qui conserve une information. Le niveau 01 annonce un champ de premier niveau et PIC décrit sa forme. Nous commencerons avec un texte de cinq caractères. Cette séparation permet de savoir où chercher la définition d’une information et où observer les instructions qui l’utilisent.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 nom pic x(5) value "Mina".
procedure division.
    display "Bonjour " nom
    stop run.''',
      walkthrough:
          'La nouvelle division de données se place avant les procédures. 01 introduit le champ nom. pic x(5) réserve cinq positions de texte et value donne sa première valeur. Mina utilise quatre positions ; l’espace restant est complété par un espace. Dans display, le texte constant et le champ nom sont écrits l’un après l’autre sans +. Le programme affiche donc Bonjour Mina avec l’éventuel remplissage du champ. Les mots qui décrivent le champ ne sont pas exécutés comme des messages.',
      task:
          'Choisis un nom de cinq caractères et prédis le résultat avec puis sans un espace à la fin du message constant.',
      question: 'Où se trouvent les actions exécutées ?',
      answers: [
        'Dans IDENTIFICATION DIVISION uniquement',
        'Dans PROCEDURE DIVISION',
        'Dans le nombre 01',
      ],
      correct: 1,
      feedback:
          'PROCEDURE DIVISION contient les instructions comme DISPLAY. DATA DIVISION décrit les champs qu’elles utilisent.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Structured-Data',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#PICTURE',
      ],
    ),
    FoundationTopic(
      id: 'pictures',
      title: 'Décrire un texte et un nombre avec PIC',
      language: 'COBOL',
      explanation:
          'PIC, abréviation de PICTURE, décrit la catégorie et la capacité d’un champ. X indique une position alphanumérique et 9 une position de chiffre. Le nombre entre parenthèses répète le symbole : PIC 9(3) prévoit trois chiffres, pour des valeurs non signées de 0 à 999. Le symbole V indique la place d’une virgule implicite sans ajouter de caractère de stockage. PIC 9(3)V99 représente donc trois chiffres entiers et deux décimales. La représentation conservée et son affichage ne sont pas la même chose : GnuCOBOL peut réinsérer le séparateur à l’écran. Nous gardons des unités et capacités faciles à vérifier.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 article pic x(6) value "stylo".
01 quantite pic 9(3) value 7.
01 prix pic 9(3)v99 value 2.50.
procedure division.
    display article
    display quantite
    display prix
    stop run.''',
      walkthrough:
          'article est un texte sur six positions, complété par des espaces. quantite contient la valeur 7 et son affichage sur trois chiffres donne 007. prix contient numériquement 2.50. Avec les réglages habituels de GnuCOBOL, DISPLAY réinsère le point et affiche 002.50 ; le champ conserve pourtant cinq chiffres, sans caractère pour V. L’option de compilation -fno-pretty-display donnerait 00250. Le point de 2.50 dans le code représente la décimale du littéral. Une future image d’édition permettra de choisir explicitement la présentation destinée au lecteur ; PIC décrit d’abord les données.',
      task:
          'Change quantite à 42 et prix à 3.75, puis explique les chiffres visibles lors de l’affichage direct.',
      question: 'Quelle capacité entière possède PIC 9(3) non signé ?',
      answers: [
        'Trois valeurs seulement',
        'Des nombres négatifs quelconques',
        'De 0 à 999',
      ],
      correct: 2,
      feedback:
          'Trois positions de chiffres permettent 000 à 999. Le nombre 3 compte les positions, pas le nombre de valeurs possibles.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#PICTURE',
        'gnucobol-manual-b5e5feb8e560dfd27042',
      ],
    ),
    FoundationTopic(
      id: 'assignment',
      title: 'Changer une valeur avec MOVE et ADD',
      language: 'COBOL',
      explanation:
          'Une déclaration VALUE prépare la valeur initiale d’un champ. Pendant les actions, MOVE remplace le contenu d’un champ par une autre valeur compatible. La forme MOVE 5 TO stock se lit « placer cinq dans stock ». ADD ajoute au contraire une quantité au contenu courant. Le champ conserve sa description PIC : il ne s’agrandit pas automatiquement si le résultat demande plus de chiffres. Cette capacité doit être choisie et les calculs plus grands vérifiés. Nous commencerons avec un stock à trois chiffres et de petites opérations pour suivre clairement l’ordre d’exécution et distinguer remplacement d’une valeur et augmentation.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 stock pic 9(3) value 3.
01 avant pic 9(3) value 0.
procedure division.
    move stock to avant
    move 5 to stock
    add 2 to stock
    display "Avant=" avant " Apres=" stock
    stop run.''',
      walkthrough:
          'stock commence à 3 et avant à zéro. MOVE stock TO avant copie la valeur 3 sans modifier sa source. MOVE 5 TO stock remplace ensuite son contenu par 5. ADD 2 TO stock fait passer ce contenu à 7. Le dernier affichage montre Avant=003 Apres=007 à cause des images sur trois chiffres. Les mots TO indiquent la destination et les instructions se suivent dans l’ordre. avant ne suit pas automatiquement les modifications ultérieures de stock.',
      task:
          'Simule une livraison supplémentaire de dix objets et conserve un nouveau relevé avant cet ajout.',
      question: 'Quelle valeur numérique contient stock à la fin ?',
      answers: ['7', '10', '3'],
      correct: 0,
      feedback:
          'MOVE donne d’abord 5 à stock, puis ADD ajoute 2. La valeur finale est 7, affichée sur trois chiffres comme 007.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Simple-MOVE',
      ],
    ),
    FoundationTopic(
      id: 'calculations',
      title: 'Calculer un total avec COMPUTE',
      language: 'COBOL',
      explanation:
          'COMPUTE exprime un calcul avec une formule, par exemple un prix multiplié par une quantité. Le champ à gauche reçoit le résultat de l’expression à droite. Les symboles +, -, * et / décrivent addition, soustraction, multiplication et division ; les parenthèses imposent un regroupement. Il faut une capacité suffisante dans le champ de résultat. ON SIZE ERROR prévoit un chemin lorsque le résultat ne tient pas ou qu’une opération comme une division par zéro échoue. END-COMPUTE ferme explicitement cette instruction. Pour ce premier total, nous travaillerons en centimes entiers afin de garder l’unité et l’affichage numérique faciles à rapprocher.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 prix-centimes pic 9(3) value 250.
01 quantite pic 9(2) value 3.
01 total-centimes pic 9(5) value 0.
procedure division.
    compute total-centimes = prix-centimes * quantite
        on size error display "Total hors capacite"
    end-compute
    display "Centimes=" total-centimes
    stop run.''',
      walkthrough:
          'Le prix est 250 centimes et la quantité 3. COMPUTE multiplie ces valeurs puis conserve 750 dans total-centimes. Son PIC à cinq chiffres permet ici l’affichage 00750. Le chemin ON SIZE ERROR ne s’exécute pas puisque le résultat tient dans le champ. Les tirets appartiennent aux noms COBOL et ne sont pas des soustractions lorsqu’ils font partie du mot. Les espaces autour de * rendent l’opération visible. Le point final après STOP RUN termine la phrase.',
      task:
          'Calcule quatre articles à 125 centimes puis vérifie le résultat à la main avant le lancement.',
      question: 'Quelle unité possède total-centimes dans cet exemple ?',
      answers: [
        'Des euros décimaux implicites',
        'Des centimes entiers',
        'Des caractères de nom',
      ],
      correct: 1,
      feedback:
          'Le prix et le total sont exprimés en centimes entiers. Le nom rappelle cette unité et 750 représente 7,50 euros.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#COMPUTE',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#ON-SIZE-ERROR-_002b-NOT-ON-SIZE-ERROR',
      ],
    ),
    FoundationTopic(
      id: 'conditions',
      title: 'Choisir une annonce avec IF et END-IF',
      language: 'COBOL',
      explanation:
          'Une condition compare des informations pour choisir une action. IF ouvre la décision, ELSE donne le chemin contraire et END-IF ferme explicitement le bloc. Une comparaison comme stock > 0 demande s’il reste au moins une unité ; = teste l’égalité dans ce contexte. Le rôle du symbole dépend donc de l’instruction : COMPUTE utilisait aussi = pour recevoir un résultat de calcul. Une phrase COBOL terminée par un point peut fermer des portées implicites ; nos exemples gardent END-IF et un seul point de fin de procédure pour rendre l’organisation claire. L’indentation aide à voir les chemins sans remplacer ces mots de structure.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 stock pic 9(3) value 0.
procedure division.
    if stock > 0
        display "Disponible"
    else
        display "Epuise"
    end-if
    display "Controle termine"
    stop run.''',
      walkthrough:
          'stock commence à zéro, donc stock > 0 est faux. Le premier DISPLAY est ignoré et ELSE affiche Epuise. END-IF termine la décision avant le message Controle termine, qui apparaît dans les deux cas. Les mots sont insensibles aux majuscules, mais il faut respecter les traits d’union de END-IF. Aucune valeur n’est modifiée par ce test : il ne fait que choisir les instructions à suivre selon l’état courant du champ.',
      task:
          'Teste stock à 0 puis 1 et ajoute une règle de stock bas avec une comparaison à 3.',
      question: 'Quel mot ferme explicitement cette décision ?',
      answers: ['MOVE', 'VALUE', 'END-IF'],
      correct: 2,
      feedback:
          'END-IF délimite la fin du choix. MOVE modifie un champ et VALUE décrit une valeur initiale.',
      documentTopics: ['https://gnucobol.sourceforge.io/HTML/gnucobpg.html#IF'],
    ),
    FoundationTopic(
      id: 'perform',
      title: 'Répéter une action avec PERFORM',
      language: 'COBOL',
      explanation:
          'Une boucle répète un groupe d’instructions selon une règle explicite. PERFORM peut exécuter un bloc plusieurs fois ; VARYING prépare et fait progresser un compteur. FROM indique son départ, BY son pas et UNTIL la condition qui arrête les répétitions lorsqu’elle devient vraie. Par défaut, le test est effectué avant chaque passage, ce qui permet de ne pas exécuter le bloc si la condition d’arrêt est déjà satisfaite. END-PERFORM ferme le corps répété. Garde visibles le compteur et sa limite pour éviter une répétition sans fin. Cette base prépare les traitements de lots, où la même règle s’applique à plusieurs enregistrements.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 indice pic 9 value 0.
01 total pic 9(3) value 0.
procedure division.
    perform varying indice from 1 by 1 until indice > 3
        add indice to total
    end-perform
    display "Total=" total
    stop run.''',
      walkthrough:
          'PERFORM donne d’abord 1 à indice. Tant que indice > 3 est faux, le corps ajoute l’indice au total puis la progression BY 1 prépare le suivant. Les passages utilisent donc 1, 2 et 3 ; le total devient 1, 3 puis 6. Avec indice égal à 4, la condition d’arrêt devient vraie avant un nouveau passage. DISPLAY montre Total=006 à cause du PIC sur trois chiffres. UNTIL exprime l’arrêt, contrairement à un test qui exprimerait la poursuite.',
      task:
          'Additionne les entiers de 1 à 5 en changeant la borne et prédis le total avant de compiler.',
      question:
          'Quelles valeurs indice prend-il dans le corps de cette boucle ?',
      answers: ['1, 2 et 3', '0, 1, 2 et 3', 'Seulement 4'],
      correct: 0,
      feedback:
          'FROM 1 donne le départ et UNTIL indice > 3 arrête avant un passage avec 4. Le corps utilise donc 1, 2 et 3.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Inline-PERFORM',
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#VARYING',
      ],
    ),
    FoundationTopic(
      id: 'paragraphs',
      title: 'Réutiliser des actions dans un paragraphe nommé',
      language: 'COBOL',
      explanation:
          'Un paragraphe regroupe des instructions sous un nom dans PROCEDURE DIVISION. Son en-tête est ce nom suivi d’un point. PERFORM suivi du nom exécute le paragraphe puis revient à l’instruction qui suit l’appel. Ce rôle diffère du PERFORM qui répétait un bloc directement entre ses mots-clés. Notre paragraphe utilisera les champs de WORKING-STORAGE déjà déclarés : il ne reçoit pas ici de paramètres locaux et ne rend pas une valeur comme une fonction mathématique. Il écrit son résultat dans un champ partagé. Place STOP RUN avant les paragraphes appelés pour terminer le trajet principal sans continuer involontairement dans leur texte.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 quantite pic 9(2) value 3.
01 total pic 9(3) value 0.
procedure division.
    perform calculer-total
    display "Total=" total
    move 5 to quantite
    perform calculer-total
    display "Total=" total
    stop run.
calculer-total.
    compute total = quantite * 2
    end-compute.''',
      walkthrough:
          'Le trajet principal commence au premier PERFORM. calculer-total lit quantite égal à 3 et calcule 6. Ce paragraphe finit ici après END-COMPUTE, à la fin du fichier. Le PERFORM revient alors au premier DISPLAY, qui montre Total=006. MOVE donne ensuite 5 à quantite. Le second appel applique la même recette avec cette nouvelle donnée et le second affichage montre Total=010. STOP RUN termine le programme avant qu’il ne continue naturellement dans le paragraphe. Les points après calculer-total et END-COMPUTE participent à la ponctuation ; un point ne réalise pas à lui seul un retour comme celui du PERFORM.',
      task:
          'Remplace 5 par 0 avant le second appel et prédis les deux sorties. Puis fais calculer un prix de 3 par article dans le seul paragraphe.',
      question: 'Où reprend le programme quand ce PERFORM se termine ?',
      answers: [
        'Au début de DATA DIVISION',
        'Il s’arrête automatiquement sans DISPLAY',
        'À l’instruction suivant le PERFORM appelant',
      ],
      correct: 2,
      feedback:
          'Le PERFORM procédural revient à son appelant après le paragraphe. STOP RUN termine le programme, tandis que le paragraphe peut être réutilisé avec les champs courants.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Procedural-PERFORM',
      ],
    ),
    FoundationTopic(
      id: 'group-record',
      title: 'Regrouper les champs d’un enregistrement',
      language: 'COBOL',
      explanation:
          'Un enregistrement rassemble plusieurs champs liés. Un niveau 01 peut nommer le groupe, puis des niveaux 05 décrivent ses enfants. Le groupe lui-même n’a pas de PIC : chaque champ élémentaire possède son format. PIC X(5) réserve cinq caractères, alors que PIC 9(3) réserve trois chiffres. Ces formats appartiennent à la donnée, pas à un tableau d’objets. Remplace bonjour.cob par ce programme en format libre et utilise la commande cobc -x -free déjà apprise.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 article.
   05 libelle pic x(5) value "Livre".
   05 stock pic 9(3) value 3.
procedure division.
    display "Article=" libelle " Stock=" stock
    add 2 to stock
    display "Article=" libelle " Stock=" stock
    stop run.''',
      walkthrough:
          'article organise libelle et stock en un groupe. La première ligne affiche Article=Livre Stock=003, puis ADD fait passer le stock à 5 et la seconde affiche Article=Livre Stock=005. Le libellé ne change pas. Une longueur fixe peut ajouter des espaces si le texte est plus court ; cela ne signifie pas que le stock a changé de valeur.',
      task:
          'Ajoute un champ prix-centimes au niveau 05, avec PIC 9(4) et valeur 250. Affiche-le avec son unité. Prédis son affichage sur quatre chiffres et vérifie que le deuxième stock reste 005.',
      question:
          'Pourquoi article ne possède-t-il pas de PIC dans cet exemple ?',
      answers: [
        'Tous les PIC sont facultatifs',
        'Il regroupe des champs dont chacun déclare son format',
        'Il n’existe qu’à l’affichage',
      ],
      correct: 1,
      feedback:
          'Les niveaux décrivent une structure. Le groupe contient ses enfants ; libelle et stock définissent chacun leur représentation élémentaire.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Structured-Data',
      ],
    ),
    FoundationTopic(
      id: 'size-error-path',
      title: 'Exercer le refus d’un résultat hors capacité',
      language: 'COBOL',
      explanation:
          'La première opération COMPUTE tenait dans son champ. Il faut aussi essayer un résultat qui ne tient pas : PIC 9(2) accepte ici les entiers de 0 à 99, tandis que 250 multiplié par 3 vaut 750. ON SIZE ERROR fournit un chemin de refus ; NOT ON SIZE ERROR contient les actions réservées à un calcul réussi. On ne présente donc pas comme nouveau total le contenu d’un champ après un refus. Ce programme complet s’exécute dans le même bonjour.cob en format libre.',
      example: r'''identification division.
program-id. bonjour.
data division.
working-storage section.
01 prix-centimes pic 9(3) value 250.
01 quantite pic 9(2) value 3.
01 total-centimes pic 9(2) value 0.
procedure division.
    compute total-centimes = prix-centimes * quantite
        on size error
            display "Calcul refuse : capacite insuffisante"
        not on size error
            display "Centimes=" total-centimes
    end-compute
    display "Controle termine"
    stop run.''',
      walkthrough:
          '750 dépasse 99 : le programme doit afficher Calcul refuse : capacite insuffisante puis Controle termine. La ligne Centimes= n’appartient qu’au chemin réussi et ne doit pas apparaître. Remplace seulement le PIC du total par 9(4) : 750 tient et la sortie attendue devient Centimes=0750 puis Controle termine. Ce contrôle porte sur la capacité de l’opération ; il ne remplace pas les règles métier sur une commande.',
      task:
          'Compare le champ sur deux chiffres et sur quatre chiffres, puis garde quatre chiffres et teste une quantité nulle. Note le chemin suivi et la représentation de zéro. Ne supprime pas ON SIZE ERROR pour conclure qu’un résultat tronqué est correct.',
      question:
          'Où afficher le nouveau total pour éviter un faux résultat après refus ?',
      answers: [
        'Après END-COMPUTE sans condition',
        'Dans NOT ON SIZE ERROR',
        'Dans le nom du fichier',
      ],
      correct: 1,
      feedback:
          'Ce bloc n’est exécuté que si l’opération a réussi. Un message final commun peut suivre, mais ne doit pas qualifier un champ de résultat valide après un refus.',
      documentTopics: [
        'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#ON-SIZE-ERROR-_002b-NOT-ON-SIZE-ERROR',
      ],
    ),
  ],
};
