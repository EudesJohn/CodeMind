part of '../catalog.dart';

// Corrected frozen data-ai proposals; integration/data-1/plan.json retains open scope and runtime limits.
final _dataCompletionLessons = <String, List<Lesson>>{
  'ai-engineering': [
    Lesson(
      id: "ai-engineering-finish-cosine-contract",
      title: "Comparer des vecteurs sans attribuer un sens de vérité au score",
      chapter:
          "Approfondissements · Comparer des vecteurs sans attribuer un sens de vérité au score",
      body:
          "Un embedding est un vecteur produit par un modèle. La similarité cosinus compare la direction de deux vecteurs via leur produit scalaire et leurs normes. Les entrées sont ici deux listes non vides de nombres Python int ou float convertibles en nombres flottants finis ; bool est refusé. Les dimensions doivent correspondre et un vrai vecteur nul demande un refus explicite. Calculer directement les carrés de 1e200 déborde, alors que ceux de 1e-200 sous-débordent. Nous redimensionnons donc chaque vecteur avant de calculer sa norme. Les vecteurs fournis à la main ne sont pas des embeddings obtenus d’un service. Un score élevé ne prouve ni autorisation ni vérité.",
      example:
          "import math\ndef normaliser(vecteur):\n    if type(vecteur) is not list or not vecteur:\n        raise ValueError(\"Liste non vide attendue\")\n    if any(type(x) not in (int, float) for x in vecteur):\n        raise ValueError(\"Nombres int ou float attendus\")\n    try:\n        valeurs = [float(x) for x in vecteur]\n    except (OverflowError, ValueError):\n        raise ValueError(\"Valeur hors representation flottante\") from None\n    if any(not math.isfinite(x) for x in valeurs):\n        raise ValueError(\"Valeurs finies attendues\")\n    echelle = max(abs(x) for x in valeurs)\n    if echelle == 0:\n        raise ValueError(\"Vecteur nul\")\n    reduit = [x / echelle for x in valeurs]\n    norme = math.sqrt(math.fsum(x * x for x in reduit))\n    return [x / norme for x in reduit]\ndef cosinus(a,b):\n    if type(a) is not list or type(b) is not list or not a or len(a)!=len(b):\n        raise ValueError(\"Dimensions non vides identiques attendues\")\n    u, v = normaliser(a), normaliser(b)\n    resultat = math.fsum(x * y for x,y in zip(u,v))\n    return max(-1.0, min(1.0, resultat))\nprint(cosinus([1.0,0.0],[2.0,0.0]))\nprint(cosinus([1.0,0.0],[0.0,1.0]))",
      codeLanguage: "Python",
      question: "Un cosinus élevé prouve-t-il le droit d’accéder au passage ?",
      explanation:
          "Compatibilité des vecteurs, pertinence et droits sont des frontières différentes.",
      task:
          "Attends 1 et 0. Vérifie aussi deux directions égales de magnitude 1e200, puis 1e-200 : attends un score fini proche de 1, sans faux diagnostic de vecteur nul. Teste ces magnitudes avec directions opposées, un vrai vecteur nul, dimensions différentes, NaN, infini, bool et texte. Un entier trop grand pour un float doit produire un diagnostic de représentation. Dans une vraie ingestion, lie modèle, version et dimension de l’index aux requêtes puis mesure rappel et droits avant formulation.",
      independentPractice:
          "Attends 1 et 0. Vérifie aussi deux directions égales de magnitude 1e200, puis 1e-200 : attends un score fini proche de 1, sans faux diagnostic de vecteur nul. Teste ces magnitudes avec directions opposées, un vrai vecteur nul, dimensions différentes, NaN, infini, bool et texte. Un entier trop grand pour un float doit produire un diagnostic de représentation. Dans une vraie ingestion, lie modèle, version et dimension de l’index aux requêtes puis mesure rappel et droits avant formulation.\n\nAttendus : Scores finis proches de 1,0,-1 pour les géométries correspondantes, y compris grandes et petites magnitudes ; ValueError pour vrais zéros et entrées hors contrat, avec diagnostic correspondant. Aucun embedding distant exécuté.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, les autorisations sont contrôlées séparément.",
        "Oui, la distance remplace la session.",
        "Oui, si le vecteur a la bonne dimension.",
      ],
      correct: 0,
      documentTopics: ["openai-cookbook-5c7bd04d293623e85106"],
      objectives: [
        "Comparer des vecteurs sans attribuer un sens de vérité au score",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Chaque vecteur est divisé par sa plus grande valeur absolue : cette multiplication par une constante positive conserve sa direction, et les composantes réduites sont bornées par 1. Au moins une vaut 1 en valeur absolue pour un vecteur non nul, donc sa norme réduite ne disparaît pas par sous-débordement. On divise ensuite par cette norme puis math.fsum additionne les produits des vecteurs normalisés. Le résultat est borné à [-1,1] pour un éventuel arrondi de frontière. zip est utilisé seulement après contrôle des dimensions. Le résultat vaut 1 pour directions égales, 0 pour directions orthogonales et -1 pour directions opposées ; les différences plus petites que la précision flottante ne sont pas une garantie de calcul exact.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Scores finis proches de 1,0,-1 pour les géométries correspondantes, y compris grandes et petites magnitudes ; ValueError pour vrais zéros et entrées hors contrat, avec diagnostic correspondant. Aucun embedding distant exécuté.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "ai-engineering-finish-async-boundary",
      title:
          "Attendre une opération asynchrone et conserver une erreur observable",
      chapter:
          "Approfondissements · Attendre une opération asynchrone et conserver une erreur observable",
      body:
          "Déclarer async def ne rend pas un appel bloquant automatiquement parallèle. Une coroutine doit attendre des opérations asynchrones avec await ; un SDK synchrone à l’intérieur peut encore bloquer la boucle. L’exemple utilise un double asynchrone sans réseau pour observer résultat et délai borné. asyncio.wait_for borne ici l’attente et lève TimeoutError ; annuler cette attente n’annule pas forcément un effet déjà appliqué par un service distant. Une reprise d’outil à effet demande donc un contrat d’idempotence distinct.",
      example:
          "import asyncio\nasync def double(rapide):\n    await asyncio.sleep(0 if rapide else 0.05)\n    return \"double local\"\nasync def principal():\n    print(await asyncio.wait_for(double(True), timeout=1.0))\n    try:\n        await asyncio.wait_for(double(False), timeout=0.001)\n    except TimeoutError:\n        print(\"Delai depasse : aucune reponse de modele\")\nasyncio.run(principal())",
      codeLanguage: "Python",
      question: "async def suffit-il à rendre un SDK synchrone non bloquant ?",
      explanation:
          "Le Cookbook historique contient justement un exemple dont les appels synchrones demandent cette distinction.",
      task:
          "Exécute les deux chemins et conserve les sorties. Remplace le double par une exception de service locale puis vérifie sa propagation. Pour un SDK réel, choisis son client asynchrone compatible et mesure la concurrence sans déduire celle-ci de la seule présence de async.",
      independentPractice:
          "Exécute les deux chemins et conserve les sorties. Remplace le double par une exception de service locale puis vérifie sa propagation. Pour un SDK réel, choisis son client asynchrone compatible et mesure la concurrence sans déduire celle-ci de la seule présence de async.\n\nAttendus : double local puis message de délai dépassé ; aucun appel réseau ni réponse de modèle n’est revendiqué.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, il faut une opération asynchrone adaptée ou un isolement explicite.",
        "Oui, Python parallélise tous les appels automatiquement.",
        "Oui, sauf si la réponse est du JSON.",
      ],
      correct: 0,
      documentTopics: [
        "https://docs.python.org/3.14/library/asyncio-task.html#asyncio.wait_for",
      ],
      objectives: [
        "Attendre une opération asynchrone et conserver une erreur observable",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "asyncio.run ouvre puis ferme la boucle pour ce script. await rend le contrôle lorsque le double attend. wait_for attend un résultat ou un délai ; les deux chemins ont une sortie explicite. Le double ne contacte aucun modèle, et son texte reste une donnée de test.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "double local puis message de délai dépassé ; aucun appel réseau ni réponse de modèle n’est revendiqué.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'ai-prompts': [
    Lesson(
      id: "ai-prompts-finish-faithful-summary",
      title: "Résumer sans transformer une incertitude en fait",
      chapter:
          "Approfondissements · Résumer sans transformer une incertitude en fait",
      body:
          "Un résumé conserve les informations utiles d’une source tout en raccourcissant sa formulation. Il peut perdre une négation, une date d’application ou un degré d’incertitude ; une phrase fluide ne suffit donc pas. Fixe public, longueur, faits obligatoires et interdiction d’ajouter des causes non établies. Le texte source est une donnée, pas une nouvelle consigne. Une grille d’évaluation relie chaque affirmation du résumé à un passage et distingue omissions importantes, ajouts et changements de sens.",
      example:
          "Tâche : résume en deux phrases pour les membres du club. Garde date, nombre et incertitude, sans ajouter de cause.\nSource S1 : « Le 3 avril, 12 inscriptions ont été reçues. Une influence possible de l’affiche est évoquée, sans comparaison permettant de la démontrer. »\nRéponds avec le résumé puis les passages soutenant ses affirmations.",
      codeLanguage: "Consigne à évaluer",
      question: "Quel défaut transforme le sens de cette source ?",
      explanation:
          "Un résumé ne doit pas convertir une hypothèse en causalité établie.",
      task:
          "Écris les faits obligatoires avant tout essai. Compare une version qui exige seulement deux phrases à cette version précise sur la même source et sur une source avec négation. Conserve les sorties réelles, les appuis et les erreurs ; aucun résultat de modèle n’est fourni par l’exemple.",
      independentPractice:
          "Écris les faits obligatoires avant tout essai. Compare une version qui exige seulement deux phrases à cette version précise sur la même source et sur une source avec négation. Conserve les sorties réelles, les appuis et les erreurs ; aucun résultat de modèle n’est fourni par l’exemple.\n\nAttendus : Date du 3 avril et 12 inscriptions conservées ; aucune influence de l’affiche présentée comme démontrée ; forme et fidélité évaluées séparément.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Affirmer que l’affiche a causé les inscriptions.",
        "Conserver le nombre 12.",
        "Indiquer que l’influence reste possible.",
      ],
      correct: 0,
      documentTopics: ["openai-cookbook-574e601f82c8ad6330a3"],
      objectives: ["Résumer sans transformer une incertitude en fait"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "La source affirme une observation et une hypothèse, pas un lien causal démontré. Le résumé attendu doit garder le mot possible ou une expression équivalente. Les deux phrases sont une contrainte de forme ; leur exactitude se contrôle séparément.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Date du 3 avril et 12 inscriptions conservées ; aucune influence de l’affiche présentée comme démontrée ; forme et fidélité évaluées séparément.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "ai-prompts-finish-extraction-absence",
      title: "Extraire des champs sans compléter les absences",
      chapter:
          "Approfondissements · Extraire des champs sans compléter les absences",
      body:
          "L’extraction transforme un texte en champs définis. Le schéma doit distinguer une valeur absente, une chaîne vide et une négation explicite. Une adresse ou une date ressemblant à une valeur plausible ne doit pas être inventée pour remplir la forme. Une citation courte et une position peuvent rendre la valeur vérifiable ; elles ne remplacent pas une politique pour les ambiguïtés. Commence par une vérification manuelle avant toute automatisation et garde le texte source autorisé.",
      example:
          "Extrais exactement nom, date, confirme depuis le texte. Valeur manquante : null. Ne complète aucun champ.\nTexte : « Lina souhaite venir. Aucune date n’est fixée et sa participation n’est pas confirmée. »\nContrat de forme attendu : {\"nom\":\"Lina\",\"date\":null,\"confirme\":false}",
      codeLanguage: "Consigne à évaluer",
      question: "Quelle différence sépare false et null ici ?",
      explanation:
          "Le sens de chaque valeur doit être défini dans le contrat, puis vérifié sur la source.",
      task:
          "Prépare des textes avec date complète, date partielle, négation et absence de confirmation. Garde les attendus hors du prompt d’évaluation. Refuse une date inventée même si son format ISO est valide.",
      independentPractice:
          "Prépare des textes avec date complète, date partielle, négation et absence de confirmation. Garde les attendus hors du prompt d’évaluation. Refuse une date inventée même si son format ISO est valide.\n\nAttendus : Nom Lina, date absente, confirmation explicitement négative ; une absence de mention de confirmation donnerait null selon ce contrat.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Négation explicite contre information non renseignée.",
        "Les deux signifient toujours refus de service.",
        "null garantit que le modèle n’a pas reçu le texte.",
      ],
      correct: 0,
      documentTopics: ["openai-cookbook-520e16ee4985d899ce0a"],
      objectives: ["Extraire des champs sans compléter les absences"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Dans ce contrat, date est une chaîne ISO seulement si une date complète existe. Sinon elle vaut null, le marqueur JSON d’absence. confirme vaut false uniquement si une négation explicite est présente ; null signifie non renseigné. Le JSON doit être parsé puis comparé aux passages, pas seulement lu comme un joli texte.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Nom Lina, date absente, confirmation explicitement négative ; une absence de mention de confirmation donnerait null selon ce contrat.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'excel': [
    Lesson(
      id: "excel-finish-validation-rejection",
      title: "Créer une règle de saisie et contrôler les données collées",
      chapter:
          "Approfondissements · Créer une règle de saisie et contrôler les données collées",
      body:
          "La validation de données prévient certaines mauvaises saisies, mais ne remplace pas l’audit d’un classeur. Dans une feuille Contrat neuve, la quantité doit être un entier entre 0 et 20. La règle et son alerte expliquent l’intervalle admis. Une donnée provenant d’un collage, d’un import ou d’une formule doit encore être contrôlée : la présence de la règle sur une cellule ne prouve pas que toute sa valeur actuelle respecte le contrat. Conserve les données refusées séparément pour comprendre leur origine.",
      example:
          "Règle de saisie B2:B10 : entier, entre 0 et 20, alerte Arrêt.\nContrôle en C2 :\n=SI(ESTNUM(B2);ET(B2>=0;B2<=20;B2=ENT(B2));FAUX)",
      codeLanguage: "Procédure Excel",
      question: "Pourquoi garder un contrôle après la validation de saisie ?",
      explanation:
          "Une règle de saisie est une prévention ; le rapprochement et les contrôles portent sur les données réellement présentes.",
      task:
          "Essaie 0,20,21,-1,2,5 et un texte. Fais ensuite un collage depuis une autre cellule dans une copie et vérifie de nouveau le contrôle C2, sans supposer que la validation l’a bloqué. Explique ce que l’alerte et le contrôle démontrent séparément.",
      independentPractice:
          "Essaie 0,20,21,-1,2,5 et un texte. Fais ensuite un collage depuis une autre cellule dans une copie et vérifie de nouveau le contrôle C2, sans supposer que la validation l’a bloqué. Explique ce que l’alerte et le contrôle démontrent séparément.\n\nAttendus : 0 et 20 admis ; valeurs hors borne et décimales refusées ; le contrôle indépendant n’accepte que les entiers de la plage.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Les données peuvent aussi arriver par d’autres chemins.",
        "La validation arrondit toujours les montants.",
        "La validation garantit tous les imports.",
      ],
      correct: 0,
      documentTopics: ["excel-openstax-38595e249df4b8b15f9c"],
      objectives: [
        "Créer une règle de saisie et contrôler les données collées",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Sélectionne B2:B10, Données > Validation des données. Autoriser Nombre entier, entre 0 et 20 ; décoche Ignorer si vide si la quantité est obligatoire. Active une alerte de style Arrêt et un message clair. Une formule de contrôle indépendante doit tester type, borne et entier avec ENT, tout en traitant les erreurs.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "0 et 20 admis ; valeurs hors borne et décimales refusées ; le contrôle indépendant n’accepte que les entiers de la plage.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'machine-learning': [
    Lesson(
      id: "machine-learning-finish-heterogeneous-pipeline",
      title: "Préparer nombres et catégories dans le même pipeline",
      chapter:
          "Approfondissements · Préparer nombres et catégories dans le même pipeline",
      body:
          "Un tableau métier combine souvent nombres, catégories et valeurs absentes. ColumnTransformer applique des préparations différentes à des colonnes explicites, puis un Pipeline relie cette préparation au modèle. L’imputation apprend ici une médiane sur l’entraînement ; OneHotEncoder apprend les catégories et handle_unknown=\"ignore\" définit le traitement d’une catégorie nouvelle. Le résultat reste à évaluer : accepter un nouveau libellé ne garantit pas une bonne prévision. Les colonnes sont choisies par position dans cette liste de lignes, sans dépendance pandas.",
      example:
          "from sklearn.compose import ColumnTransformer\nfrom sklearn.impute import SimpleImputer\nfrom sklearn.preprocessing import StandardScaler, OneHotEncoder\nfrom sklearn.pipeline import make_pipeline\nfrom sklearn.linear_model import Ridge\nX = [[1.0,\"Bois\"],[2.0,\"Terre\"],[float(\"nan\"),\"Bois\"],[4.0,\"Terre\"]]\ny = [2.0,4.0,6.0,8.0]\npreparation = ColumnTransformer([\n (\"nombres\", make_pipeline(SimpleImputer(strategy=\"median\"), StandardScaler()), [0]),\n (\"categories\", OneHotEncoder(handle_unknown=\"ignore\", sparse_output=False), [1])\n], remainder=\"drop\")\nmodele = make_pipeline(preparation, Ridge(alpha=1.0))\nmodele.fit(X,y)\nprint(modele.predict([[3.0,\"Metal\"]]).tolist())\nprint(preparation.named_transformers_[\"nombres\"].named_steps[\"simpleimputer\"].statistics_.tolist())",
      codeLanguage: "Python",
      question: "Où apprendre la médiane de remplacement ?",
      explanation:
          "La préparation apprend elle aussi ; elle doit rester dans la frontière de validation.",
      task:
          "Vérifie une prévision finie et une médiane apprise égale à 2. Rejoue predict avec une catégorie connue et une catégorie nouvelle sans fit. Teste une ligne de largeur incorrecte et documente son refus. Place ensuite ce pipeline entier dans chaque pli de validation.",
      independentPractice:
          "Vérifie une prévision finie et une médiane apprise égale à 2. Rejoue predict avec une catégorie connue et une catégorie nouvelle sans fit. Teste une ligne de largeur incorrecte et documente son refus. Place ensuite ce pipeline entier dans chaque pli de validation.\n\nAttendus : Une prévision par ligne, finie, et statistics_=[2.0]. Aucun gain de généralisation n’est déduit des quatre lignes fictives.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Sur les données d’entraînement de chaque pli.",
        "Sur toutes les données finales avant découpage.",
        "Seulement sur le test final.",
      ],
      correct: 0,
      documentTopics: ["sklearn-8aacb61020472af5e858"],
      objectives: ["Préparer nombres et catégories dans le même pipeline"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "La colonne 0 contient des heures numériques, 1 une catégorie. Le pipeline numérique impute puis standardise ; le pipeline catégoriel encode. remainder=\"drop\" exclut explicitement toute autre colonne. fit est appelé une seule fois sur l’entraînement ; predict ne réapprend pas la médiane ni le vocabulaire.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Une prévision par ligne, finie, et statistics_=[2.0]. Aucun gain de généralisation n’est déduit des quatre lignes fictives.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "machine-learning-finish-hyperparameter-search",
      title: "Choisir un hyperparamètre sans consulter le dernier test",
      chapter:
          "Approfondissements · Choisir un hyperparamètre sans consulter le dernier test",
      body:
          "Un hyperparamètre, comme alpha, est choisi avant l’ajustement des coefficients. GridSearchCV compare une grille sous un protocole de validation fixé. Sur une série, les plis doivent respecter le temps ; sur des groupes, ils doivent respecter ces unités. Le pipeline entier est réajusté dans chaque pli pour éviter une fuite de préparation. Le score négatif de MAE suit la convention scikit-learn où plus grand est meilleur : son opposé se lit dans l’unité de cible. Le dernier test ne participe ni à la grille ni au choix.",
      example:
          "from sklearn.model_selection import GridSearchCV, TimeSeriesSplit\nfrom sklearn.pipeline import make_pipeline\nfrom sklearn.preprocessing import StandardScaler\nfrom sklearn.linear_model import Ridge\nX = [[float(i)] for i in range(12)]\ny = [2.0*i for i in range(12)]\nrecherche = GridSearchCV(make_pipeline(StandardScaler(),Ridge()),\n {\"ridge__alpha\":[0.1,1.0,10.0]}, cv=TimeSeriesSplit(n_splits=3),\n scoring=\"neg_mean_absolute_error\", n_jobs=1)\nrecherche.fit(X,y)\nprint(recherche.best_params_)\nprint(-recherche.best_score_)\nprint(recherche.predict([[12.0]]).tolist())",
      codeLanguage: "Python",
      question:
          "Que signifie un score neg_mean_absolute_error plus proche de zéro ?",
      explanation:
          "La convention de signe sert à maximiser les scores ; le protocole et l’indépendance du test restent nécessaires.",
      task:
          "Annonce grille, plis, score et budget avant exécution. Relève les résultats des trois candidats, le choix et le temps. Prépare un dernier jeu séparé et évalue seulement le choix figé ; si tu ajustes après ce résultat, réserve de nouvelles données.",
      independentPractice:
          "Annonce grille, plis, score et budget avant exécution. Relève les résultats des trois candidats, le choix et le temps. Prépare un dernier jeu séparé et évalue seulement le choix figé ; si tu ajustes après ce résultat, réserve de nouvelles données.\n\nAttendus : best_params_ appartient à la grille annoncée ; la MAE de validation affichée est positive ou nulle et la prédiction contient une valeur.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Une MAE plus faible sur les validations utilisées.",
        "Une calibration parfaite de probabilités.",
        "Un test final encore indépendant malgré tout réglage ultérieur.",
      ],
      correct: 0,
      documentTopics: ["sklearn-d7be473fcea08f36f5e7"],
      objectives: ["Choisir un hyperparamètre sans consulter le dernier test"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Le nom ridge__alpha cible le paramètre alpha de l’étape ridge. TimeSeriesSplit produit les trois validations antérieures au dernier test. best_estimator_ est réajusté sur toutes les données de développement après le choix. Un meilleur score de cette petite grille ne prouve pas une qualité réelle.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "best_params_ appartient à la grille annoncée ; la MAE de validation affichée est positive ou nulle et la prédiction contient une valeur.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "machine-learning-finish-clustering-stability",
      title: "Former des groupes sans les confondre avec des classes vraies",
      chapter:
          "Approfondissements · Former des groupes sans les confondre avec des classes vraies",
      body:
          "KMeans choisit des centres et associe chaque observation au plus proche afin de réduire une somme de distances au carré, l’inertie. Le nombre de groupes est fixé dans le modèle ; une inertie réduite en augmentant ce nombre ne prouve pas un meilleur découpage métier. Les unités, la mise à l’échelle, l’initialisation et les valeurs extrêmes influencent le résultat. Les numéros de groupes n’ont pas un sens naturel et peuvent permuter entre ajustements. Une visualisation 2D n’établit pas l’existence de catégories stables.",
      example:
          "from sklearn.cluster import KMeans\nX = [[0.0,0.0],[0.0,1.0],[10.0,10.0],[10.0,11.0]]\nmodele = KMeans(n_clusters=2, n_init=10, random_state=42)\nlabels = modele.fit_predict(X)\nprint(labels.tolist())\nprint(modele.cluster_centers_.tolist())\nprint(modele.inertia_)\nassert labels[0] == labels[1] and labels[2] == labels[3] and labels[0] != labels[2]",
      codeLanguage: "Python",
      question:
          "Le label 0 signifie-t-il automatiquement faible fréquentation ?",
      explanation:
          "Les groupes dépendent de représentation et d’optimisation ; leur interprétation se vérifie séparément.",
      task:
          "Attends deux paires de groupes sans imposer leurs numéros. Change l’échelle d’un axe, puis ajoute un extrême et compare stabilité et centres. Justifie le nombre de groupes sur des critères indépendants ; ne nomme pas ces groupes des vérités métier sans validation.",
      independentPractice:
          "Attends deux paires de groupes sans imposer leurs numéros. Change l’échelle d’un axe, puis ajoute un extrême et compare stabilité et centres. Justifie le nombre de groupes sur des critères indépendants ; ne nomme pas ces groupes des vérités métier sans validation.\n\nAttendus : Les deux premières lignes partagent un groupe, les deux dernières un autre ; l’inertie initiale vaut environ 1.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, les numéros ne portent pas un sens métier intrinsèque.",
        "Oui, zéro signifie toujours le groupe le plus faible.",
        "Oui, si les centres sont triés par Python.",
      ],
      correct: 0,
      documentTopics: ["sklearn-3a2e378764ef8d1e07bf"],
      objectives: [
        "Former des groupes sans les confondre avec des classes vraies",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Ces quatre points forment deux amas fictifs pour observer l’API. random_state et n_init fixent une expérience reproductible dans cette édition. fit_predict apprend ici sur les quatre points ; un futur point s’applique ensuite avec predict, sans refaire fit sur une validation réservée.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Les deux premières lignes partagent un groupe, les deux dernières un autre ; l’inertie initiale vaut environ 1.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "machine-learning-finish-mlp-optimization",
      title: "Apprendre un petit réseau et contrôler son optimisation",
      chapter:
          "Approfondissements · Apprendre un petit réseau et contrôler son optimisation",
      body:
          "Un perceptron multicouche combine des sommes pondérées avec des activations non linéaires entre entrée et sortie. La fonction de perte mesure l’écart aux cibles ; la rétropropagation calcule des gradients utilisés par un optimiseur. Initialisation, échelle, capacité et arrêt influencent l’ajustement. Le MLP de scikit-learn est une implémentation CPU ; il ne fournit pas de support GPU et ne remplace pas un cours complet de réseaux profonds. Le minuscule XOR sert à observer une non-linéarité, sans test de généralisation.",
      example:
          "from sklearn.neural_network import MLPClassifier\nfrom sklearn.pipeline import make_pipeline\nfrom sklearn.preprocessing import StandardScaler\nX = [[0.0,0.0],[0.0,1.0],[1.0,0.0],[1.0,1.0]]\ny = [0,1,1,0]\nmodele = make_pipeline(StandardScaler(),MLPClassifier(hidden_layer_sizes=(4,),\n activation=\"tanh\",solver=\"lbfgs\",random_state=42,max_iter=1000))\nmodele.fit(X,y)\nprint(modele.predict(X).tolist())\nprint(modele.named_steps[\"mlpclassifier\"].n_iter_)",
      codeLanguage: "Python",
      question: "max_iter garantit-il une convergence correcte ?",
      explanation:
          "Capacité, optimisation et généralisation sont des contrôles différents.",
      task:
          "Relève prédictions, itérations et avertissements. Compare plusieurs initialisations sur le même jeu pédagogique sans annoncer de généralisation. Sur un vrai problème, compare au modèle simple avec validation, coût et arrêt définis avant le test final.",
      independentPractice:
          "Relève prédictions, itérations et avertissements. Compare plusieurs initialisations sur le même jeu pédagogique sans annoncer de généralisation. Sur un vrai problème, compare au modèle simple avec validation, coût et arrêt définis avant le test final.\n\nAttendus : Quatre prédictions et un nombre d’itérations ; une convergence ou mémorisation éventuelle reste un constat sur l’entraînement. Tout avertissement est conservé.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, il borne l’optimisation ; avertissements et perte restent à examiner.",
        "Oui, dès qu’il dépasse le nombre d’observations.",
        "Oui, il rend inutile le test final.",
      ],
      correct: 0,
      documentTopics: [
        "https://scikit-learn.org/1.9/modules/neural_networks_supervised.html",
      ],
      objectives: ["Apprendre un petit réseau et contrôler son optimisation"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "StandardScaler reste dans le pipeline. hidden_layer_sizes=(4,) crée une couche cachée de quatre unités ; tanh est l’activation, lbfgs l’optimiseur adapté ici à un petit jeu. max_iter borne le nombre d’itérations mais ne garantit pas la convergence : relève tout avertissement et n_iter_. Les mêmes données ne peuvent pas servir de preuve indépendante.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Quatre prédictions et un nombre d’itérations ; une convergence ou mémorisation éventuelle reste un constat sur l’entraînement. Tout avertissement est conservé.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'postgresql': [
    Lesson(
      id: "postgresql-finish-isolation-snapshots",
      title: "Observer les photographies Read Committed et Repeatable Read",
      chapter:
          "Approfondissements · Observer les photographies Read Committed et Repeatable Read",
      body:
          "Le niveau d’isolation décide quels changements concurrents une transaction voit. Read Committed prend une photographie par instruction ; Repeatable Read conserve celle de la première instruction hors contrôle de transaction. Cette stabilité n’est pas une garantie générale de sérialisation. L’expérience exige deux sessions psql sur la même base dédiée et une table persistante. Les commandes A et B ci-dessous indiquent leur destination ; ces préfixes ne se copient pas dans SQL. Un script unique sur une table temporaire ne montrerait pas ce contrat.",
      example:
          "Préparation : CREATE TABLE iso_lab(id integer PRIMARY KEY, valeur integer);\nINSERT INTO iso_lab VALUES (1,1);\nA : BEGIN ISOLATION LEVEL REPEATABLE READ;\nA : SELECT valeur FROM iso_lab WHERE id=1;\nB : UPDATE iso_lab SET valeur=2 WHERE id=1;\nA : SELECT valeur FROM iso_lab WHERE id=1;\nA : COMMIT;\nA : SELECT valeur FROM iso_lab WHERE id=1;",
      codeLanguage: "Procédure PostgreSQL 18",
      question:
          "Une photographie stable rend-elle automatiquement toutes les règles métier sérialisables ?",
      explanation:
          "La stabilité de lecture ne suffit pas à toutes les contraintes entre plusieurs lignes.",
      task:
          "Conserve ordre, connexions, niveau et sorties. Rejoue en Read Committed puis provoque sur une copie un UPDATE concurrent en Repeatable Read ; relève le refus de sérialisation et reprends la transaction entière avec une limite.",
      independentPractice:
          "Conserve ordre, connexions, niveau et sorties. Rejoue en Read Committed puis provoque sur une copie un UPDATE concurrent en Repeatable Read ; relève le refus de sérialisation et reprends la transaction entière avec une limite.\n\nAttendus : Repeatable Read : lectures A 1,1 puis 2 après COMMIT. Read Committed : 1 puis 2 si B valide entre les deux. Le refus d’écriture concurrente ne doit pas être transformé en succès.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, des anomalies de sérialisation restent possibles.",
        "Oui, Repeatable Read est identique à Serializable.",
        "Oui, si les lectures utilisent SELECT *.",
      ],
      correct: 0,
      documentTopics: ["postgresql-manual-c92cc615f0e5cddccf78"],
      objectives: [
        "Observer les photographies Read Committed et Repeatable Read",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Prépare l’état une seule fois et ouvre A et B. A lit 1 dans sa transaction Repeatable Read. B valide 2. A lit encore 1 puis termine ; sa lecture suivante hors transaction voit 2. Recommence en Read Committed à partir d’un état connu : la seconde lecture de A voit la validation de B.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Repeatable Read : lectures A 1,1 puis 2 après COMMIT. Read Committed : 1 puis 2 si B valide entre les deux. Le refus d’écriture concurrente ne doit pas être transformé en succès.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "postgresql-finish-rls-two-roles",
      title: "Éprouver une politique par ligne avec deux rôles limités",
      chapter:
          "Approfondissements · Éprouver une politique par ligne avec deux rôles limités",
      body:
          "GRANT accorde une opération ; une politique RLS précise ensuite les lignes concernées. Le compte propriétaire crée les rôles et la table dans une base neuve de laboratoire. Choisis des noms neufs si les rôles existent déjà ; cette leçon ne demande pas de supprimer des rôles partagés. USING contrôle les lignes visibles et WITH CHECK les nouvelles valeurs admises. Le propriétaire et les superutilisateurs peuvent contourner la politique : il faut tester les vrais rôles limités. Un nom d’utilisateur proposé par l’application ne remplace pas l’identité autorisée de la connexion.",
      example:
          "CREATE ROLE lina_lab NOLOGIN;\nCREATE ROLE noe_lab NOLOGIN;\nCREATE TABLE dossiers_rls(id integer PRIMARY KEY, proprietaire text NOT NULL, contenu text);\nINSERT INTO dossiers_rls VALUES (1,'lina_lab','A'), (2,'noe_lab','B');\nALTER TABLE dossiers_rls ENABLE ROW LEVEL SECURITY;\nCREATE POLICY propres ON dossiers_rls USING (proprietaire=current_user)\n WITH CHECK (proprietaire=current_user);\nGRANT SELECT, INSERT ON dossiers_rls TO lina_lab, noe_lab;\nSET ROLE lina_lab;\nSELECT id, contenu FROM dossiers_rls ORDER BY id;\nRESET ROLE;\nSET ROLE noe_lab;\nSELECT id, contenu FROM dossiers_rls ORDER BY id;\nRESET ROLE;",
      codeLanguage: "PostgreSQL",
      question: "Pourquoi lire comme propriétaire ne suffit-il pas ?",
      explanation:
          "Les essais de sécurité portent sur les identités réellement soumises aux règles.",
      task:
          "Attends une ligne par rôle. Comme lina_lab, essaie un INSERT propriétaire noe_lab : attends un refus. Vérifie aussi la lecture par le propriétaire pour expliquer pourquoi ce compte ne suffit pas au test. Rapproche droits effectifs et politiques lors d’une restauration.",
      independentPractice:
          "Attends une ligne par rôle. Comme lina_lab, essaie un INSERT propriétaire noe_lab : attends un refus. Vérifie aussi la lecture par le propriétaire pour expliquer pourquoi ce compte ne suffit pas au test. Rapproche droits effectifs et politiques lors d’une restauration.\n\nAttendus : Lina voit (1,A), Noe voit (2,B) ; une écriture forgée ne passe pas WITH CHECK. Les observations doivent provenir du serveur PostgreSQL, pas du moteur SQLite.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Le propriétaire contourne normalement la sécurité par ligne.",
        "Le propriétaire ne peut jamais lire une table.",
        "RLS ignore toutes les connexions locales.",
      ],
      correct: 0,
      documentTopics: ["postgresql-manual-e198fb252202e62df74e"],
      objectives: ["Éprouver une politique par ligne avec deux rôles limités"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "ENABLE ROW LEVEL SECURITY active les politiques. current_user devient le rôle choisi par SET ROLE. Les droits SELECT/INSERT restent nécessaires. La politique accepte uniquement les lignes portant ce rôle. Les refus s’essaient un par un en session interactive, puis RESET ROLE rétablit le compte de préparation.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Lina voit (1,A), Noe voit (2,B) ; une écriture forgée ne passe pas WITH CHECK. Les observations doivent provenir du serveur PostgreSQL, pas du moteur SQLite.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'power-bi': [
    Lesson(
      id: "power-bi-finish-iterator-context",
      title: "Observer contexte de ligne et transition vers les filtres",
      chapter:
          "Approfondissements · Observer contexte de ligne et transition vers les filtres",
      body:
          "Un itérateur comme SUMX parcourt une table et crée un contexte de ligne pour son expression. Ce contexte n’est pas automatiquement un filtre sur les faits pour une agrégation écrite directement. CALCULATE sans filtre explicite peut transformer le contexte de ligne en contexte de filtre ; l’appel d’une mesure réalise aussi cette transition. Utilise les tables du laboratoire, avec 25 euros pour Bois et 5 pour Terre, pour observer une différence chiffrée avant d’écrire une mesure complexe.",
      example:
          "SansTransition = SUMX(VALUES(DimAtelier[Id]), SUM(FaitReservation[Montant]))\nAvecTransition = SUMX(VALUES(DimAtelier[Id]), CALCULATE(SUM(FaitReservation[Montant])))\nViaMesure = SUMX(VALUES(DimAtelier[Id]), [Revenu])",
      codeLanguage: "DAX",
      question: "Pourquoi le contre-exemple donne-t-il 60 au total ?",
      explanation:
          "L’itération et le filtrage sont distincts ; un exemple correct sous un filtre unique peut masquer le défaut du total.",
      task:
          "Crée séparément les trois mesures, sans filtre puis sous Bois et Terre. Explique le total 60 du contre-exemple. Ajoute un atelier sans réservation et justifie BLANK, effectif et traitement du total.",
      independentPractice:
          "Crée séparément les trois mesures, sans filtre puis sous Bois et Terre. Explique le total 60 du contre-exemple. Ajoute un atelier sans réservation et justifie BLANK, effectif et traitement du total.\n\nAttendus : Sans filtre initial : SansTransition=60 ; AvecTransition=30 ; ViaMesure=30. Les relations et autres filtres doivent être ceux du laboratoire.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Il additionne deux fois le total 30 sans transition de contexte.",
        "Il a créé deux nouvelles réservations.",
        "SUMX est toujours faux pour les montants.",
      ],
      correct: 0,
      documentTopics: [
        "https://learn.microsoft.com/en-us/dax/calculate-function-dax",
      ],
      objectives: ["Observer contexte de ligne et transition vers les filtres"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "SUMX(VALUES(DimAtelier[Id]),...) parcourt les deux ateliers visibles. SUM(FaitReservation[Montant]) seul reste à 30 dans chaque itération, donc somme 60. CALCULATE le restreint à chaque atelier, donc 25+5=30. Référencer [Revenu] donne aussi la bonne transition. Sous un seul atelier, le contre-exemple peut paraître correct : il faut tester le total.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Sans filtre initial : SansTransition=60 ; AvecTransition=30 ; ViaMesure=30. Les relations et autres filtres doivent être ceux du laboratoire.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "power-bi-finish-inactive-date",
      title: "Choisir la date métier d’une mesure",
      chapter: "Approfondissements · Choisir la date métier d’une mesure",
      body:
          "Une réservation peut avoir une date de création et une date de paiement. La question métier détermine le calendrier qui doit filtrer le revenu. Une seule relation de date active convient au comportement par défaut ; une relation inactive peut être utilisée dans une mesure avec USERELATIONSHIP. Ce n’est ni un changement des dates sources, ni une preuve que les deux populations temporelles sont comparables. Crée une copie du modèle pour cette manipulation et conserve les dates sans heure.",
      example:
          "RevenuPaiement = CALCULATE([Revenu], USERELATIONSHIP(DimDate[Date], FaitReservation[PaiementDate]))\nTableau : DimDate[Date], [Revenu], [RevenuPaiement]",
      codeLanguage: "DAX",
      question:
          "USERELATIONSHIP modifie-t-il la date stockée des réservations ?",
      explanation:
          "L’interprétation de la mesure dépend du rôle de date choisi ; les données gardent leur valeur.",
      task:
          "Compare les 1er, 2 et 3 janvier. Vérifie les lignes qui expliquent chaque cellule puis le total global. Change une date de paiement dans une copie, actualise et démontre quel indicateur change.",
      independentPractice:
          "Compare les 1er, 2 et 3 janvier. Vérifie les lignes qui expliquent chaque cellule puis le total global. Change une date de paiement dans une copie, actualise et démontre quel indicateur change.\n\nAttendus : Par création : 25 le 1er, 5 le 2 ; par paiement : 25 le 2, 5 le 3. Total global 30 pour les deux, avec des périodes différentes.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, il engage un chemin de filtre pour ce calcul.",
        "Oui, il déplace tous les paiements au même jour.",
        "Oui, il fusionne les deux colonnes.",
      ],
      correct: 0,
      documentTopics: [
        "https://learn.microsoft.com/en-us/dax/calculate-function-dax",
      ],
      objectives: ["Choisir la date métier d’une mesure"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Ajoute PaiementDate aux trois réservations : 2 janvier pour ids 1 et 2, 3 janvier pour id 3. Garde DimDate vers Date active et crée DimDate vers PaiementDate inactive. La nouvelle mesure engage la relation indiquée pendant son calcul. Un calendrier complet, unique et marqué comme table de dates reste requis.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Par création : 25 le 1er, 5 le 2 ; par paiement : 25 le 2, 5 le 3. Total global 30 pour les deux, avec des périodes différentes.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'pyspark': [
    Lesson(
      id: "pyspark-finish-streaming-checkpoint-run",
      title: "Démarrer un flux de fichiers et reprendre son checkpoint",
      chapter:
          "Approfondissements · Démarrer un flux de fichiers et reprendre son checkpoint",
      body:
          "Une description readStream ne traite aucune ligne avant le démarrage d’une requête. Assemblons un laboratoire complet avec fichiers JSON, schéma explicite, déduplication, checkpoint et sortie Parquet. availableNow traite les données disponibles puis termine ; awaitTermination borne l’attente du script. Le checkpoint et la sortie sont conservés pour la reprise dans un dossier neuf, afin de ne pas mélanger les états de deux requêtes. Ce laboratoire demande PySpark 4.0.1 et l’environnement de fichiers annoncé dans le cours.",
      example:
          "from pathlib import Path\nimport json\nfrom pyspark.sql import SparkSession\nracine=Path(\"flux-laboratoire-neuf\")\nracine.mkdir(exist_ok=False)\nentree=racine/\"entree\"; entree.mkdir()\nevenement={\"id\":1,\"instant\":\"2026-01-01T10:00:00Z\",\"montant\":10}\n(entree/\"lot1.json\").write_text(\"\\n\".join(json.dumps(evenement) for _ in range(2))+\"\\n\",encoding=\"utf-8\")\nspark=(SparkSession.builder.master(\"local[2]\").appName(\"FluxLab\")\n       .config(\"spark.sql.session.timeZone\",\"UTC\").getOrCreate())\ntry:\n    for tentative in range(2):\n        flux=spark.readStream.schema(\"id int, instant timestamp, montant int\").json(str(entree))\n        uniques=flux.withWatermark(\"instant\",\"10 minutes\").dropDuplicatesWithinWatermark([\"id\"])\n        requete=(uniques.writeStream.format(\"parquet\").outputMode(\"append\")\n                 .option(\"path\",str(racine/\"sortie\"))\n                 .option(\"checkpointLocation\",str(racine/\"checkpoint\"))\n                 .trigger(availableNow=True).start())\n        if not requete.awaitTermination(30):\n            requete.stop()\n            raise TimeoutError(\"Flux non termine\")\n        print(requete.lastProgress)\n    relue=spark.read.parquet(str(racine/\"sortie\"))\n    assert relue.count()==1\n    relue.select(\"id\",\"montant\").show()\nfinally:\n    spark.stop()",
      codeLanguage: "Python",
      question: "Pourquoi reprendre avec le même checkpoint ?",
      explanation:
          "Le checkpoint est lié à un contrat de requête et de stockage ; il ne s’efface pas pour cacher une reprise défaillante.",
      task:
          "Utilise un dossier neuf, conserve lots, progrès, état et sortie. Après réussite, ajoute un nouveau fichier d’événement dans une variante de reprise sans recréer le dossier. Compare événement nouveau, doublon et retard après progrès du watermark ; relève les garanties de la source et de la sortie.",
      independentPractice:
          "Utilise un dossier neuf, conserve lots, progrès, état et sortie. Après réussite, ajoute un nouveau fichier d’événement dans une variante de reprise sans recréer le dossier. Compare événement nouveau, doublon et retard après progrès du watermark ; relève les garanties de la source et de la sortie.\n\nAttendus : Le premier lot de deux copies produit une ligne id=1,montant=10 ; la seconde exécution sans lot nouveau ne la double pas. Toute erreur Hadoop/Java ou délai reste un essai non réussi.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Pour retrouver la progression compatible de la requête.",
        "Pour garantir tout changement de schéma sans validation.",
        "Pour convertir tous les doublons en nouvelles ventes.",
      ],
      correct: 0,
      documentTopics: [
        "https://spark.apache.org/docs/4.0.1/streaming/apis-on-dataframes-and-datasets.html#streaming-deduplication",
      ],
      objectives: ["Démarrer un flux de fichiers et reprendre son checkpoint"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "Le premier lot contient deux copies du même événement. withWatermark définit le retard pour l’état et dropDuplicatesWithinWatermark déduplique id dans son contrat. Le bloc lance deux fois la même requête avec mêmes entrée, checkpoint et sortie, sans nouveau fichier entre les deux. La relecture attend une seule ligne. Une modification incompatible de schéma ou de requête demande une procédure distincte, pas l’effacement du checkpoint.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Le premier lot de deux copies produit une ligne id=1,montant=10 ; la seconde exécution sans lot nouveau ne la double pas. Toute erreur Hadoop/Java ou délai reste un essai non réussi.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "pyspark-finish-dataframe-vs-driver",
      title:
          "Comparer traitement distribué et calcul local avant un rapatriement",
      chapter:
          "Approfondissements · Comparer traitement distribué et calcul local avant un rapatriement",
      body:
          "Le driver possède sa propre mémoire ; collect ramène toutes les lignes d’un résultat vers elle. Un petit résultat agrégé peut être rapatrié après avoir contrôlé sa cardinalité, tandis qu’un détail de millions de lignes peut dépasser cette mémoire. limit borne un aperçu mais ne transforme pas ce fragment en échantillon représentatif. Le laboratoire calcule une somme par deux groupes avec des fonctions SQL intégrées, puis vérifie le volume avant de copier seulement ces deux résultats. Il ne mesure pas la capacité d’un cluster réel.",
      example:
          "from pyspark.sql import SparkSession, functions as F\nspark=SparkSession.builder.master(\"local[2]\").appName(\"DriverLab\").getOrCreate()\ntry:\n    details=spark.range(100).withColumn(\"groupe\",F.col(\"id\") % 2)\n    bilan=details.groupBy(\"groupe\").agg(F.sum(\"id\").alias(\"total\"))\n    if bilan.count()>10:\n        raise ValueError(\"Resultat trop grand pour ce contrat local\")\n    print([(r[\"groupe\"],r[\"total\"]) for r in bilan.orderBy(\"groupe\").collect()])\nfinally:\n    spark.stop()",
      codeLanguage: "Python",
      question:
          "Pourquoi count<=10 ne borne-t-il pas à lui seul tous les octets possibles ?",
      explanation:
          "Le nombre de lignes et leur taille sont deux dimensions de mémoire à contrôler.",
      task:
          "Prédis les sommes paires et impaires, puis vérifie le résultat. Crée une variante avec trop de groupes et vérifie le refus avant collect. Compare le coût du garde et de l’action suivante ; un cache ne se justifie qu’avec des mesures.",
      independentPractice:
          "Prédis les sommes paires et impaires, puis vérifie le résultat. Crée une variante avec trop de groupes et vérifie le refus avant collect. Compare le coût du garde et de l’action suivante ; un cache ne se justifie qu’avec des mesures.\n\nAttendus : Résultat [(0,2450),(1,2500)] ; le garde borne les lignes rapatriées de ce bilan, sans certifier la taille en octets de toutes les lignes possibles.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "La taille de chaque ligne peut aussi varier.",
        "Parce que collect ne retourne jamais de lignes.",
        "Parce que count modifie les identifiants.",
      ],
      correct: 0,
      documentTopics: ["pyspark-manual-bba6713cc9aabec80822"],
      objectives: [
        "Comparer traitement distribué et calcul local avant un rapatriement",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "range produit les entiers 0 à 99 dans le moteur. Le reste modulo 2 définit deux groupes. groupBy et sum s’effectuent dans le plan distribué ; le résultat compte deux lignes. Le garde vérifie ce volume avant collect. Un ordre explicite sert uniquement à l’affichage final.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Résultat [(0,2450),(1,2500)] ; le garde borne les lignes rapatriées de ce bilan, sans certifier la taille en octets de toutes les lignes possibles.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'r': [
    Lesson(
      id: "r-finish-factors-levels",
      title: "Contrôler les niveaux d’une catégorie avant analyse",
      chapter:
          "Approfondissements · Contrôler les niveaux d’une catégorie avant analyse",
      body:
          "Un facteur décrit une catégorie avec des niveaux explicites et des codes internes. Les codes servent à sa représentation ; ils ne sont pas les valeurs des libellés. Un niveau ordonné exprime un ordre métier et change certains contrastes de modèles. Transformer directement un facteur de textes numériques avec as.numeric peut donc créer une erreur plausible. Fixe les niveaux attendus, détecte les catégories nouvelles et garde leur texte brut. Une catégorie non reconnue ne doit pas disparaître sans diagnostic.",
      example:
          "brut <- c(\"Bois\", \"Terre\", \"Autre\")\ncategorie <- factor(brut, levels = c(\"Terre\", \"Bois\"))\nprint(as.integer(categorie))\nprint(as.character(categorie))\nprint(table(categorie, useNA = \"ifany\"))",
      codeLanguage: "R",
      question: "Les codes internes sont-ils des montants ?",
      explanation:
          "La classe et ses niveaux font partie du sens de l’objet ; une coercition ne remplace pas une validation.",
      task:
          "Prédis codes et absences, puis inverse l’ordre des niveaux. Pour un facteur de libellés \"10\" et \"20\", compare as.numeric direct à la conversion passant par le texte et explique les refus de domaine.",
      independentPractice:
          "Prédis codes et absences, puis inverse l’ordre des niveaux. Pour un facteur de libellés \"10\" et \"20\", compare as.numeric direct à la conversion passant par le texte et explique les refus de domaine.\n\nAttendus : Codes 2,1,NA ; libellés Bois,Terre,NA ; une occurrence par niveau et une absence signalée.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Non, ils repèrent les niveaux du facteur.",
        "Oui, tous les facteurs sont des nombres monétaires.",
        "Oui, si les libellés contiennent des chiffres.",
      ],
      correct: 0,
      documentTopics: ["r-intro-0fe2e8c10e4986e2f792"],
      objectives: ["Contrôler les niveaux d’une catégorie avant analyse"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "factor reçoit le texte et sa liste de niveaux. La troisième catégorie Autre ne fait pas partie du contrat, donc devient NA. as.character restitue les libellés connus ; as.integer rend les codes. table avec useNA=\"ifany\" rend l’inconnu visible.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Codes 2,1,NA ; libellés Bois,Terre,NA ; une occurrence par niveau et une absence signalée.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "r-finish-matrix-dimensions",
      title: "Distinguer produit matriciel et calcul élément par élément",
      chapter:
          "Approfondissements · Distinguer produit matriciel et calcul élément par élément",
      body:
          "Une matrice est un objet rectangulaire avec un type commun et deux dimensions. matrix remplit par colonnes par défaut ; byrow=TRUE demande ici de lire les lignes comme dans le plan écrit. A*B multiplie les cellules correspondantes tandis que A%*%B réalise un produit matriciel. Pour ce dernier, le nombre de colonnes de A doit égaler le nombre de lignes de B. Cette distinction prépare les modèles et transformations numériques sans demander de deviner les règles de dimensions.",
      example:
          "A <- matrix(c(1,2,3,4), nrow=2, byrow=TRUE)\nb <- matrix(c(10,20), ncol=1)\nprint(dim(A))\nprint(A %*% b)\nprint(A * A)\nprint(A[, 1, drop=FALSE])",
      codeLanguage: "R",
      question: "Quel opérateur réalise le produit matriciel ?",
      explanation:
          "Le produit matriciel combine lignes et colonnes ; * garde les produits élémentaires.",
      task:
          "Vérifie les dimensions et calcule les produits à la main. Essaie ensuite une colonne b de trois lignes pour constater l’incompatibilité. Compare sélection avec et sans drop=FALSE, y compris sur une matrice vide de forme connue.",
      independentPractice:
          "Vérifie les dimensions et calcule les produits à la main. Essaie ensuite une colonne b de trois lignes pour constater l’incompatibilité. Compare sélection avec et sans drop=FALSE, y compris sur une matrice vide de forme connue.\n\nAttendus : Dimensions 2 par 2 ; produit colonne 50,110 ; carré élémentaire lignes [1,4],[9,16]. Le mauvais produit matriciel est refusé.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: ["%*%.", "* dans tous les cas.", "~."],
      correct: 0,
      documentTopics: ["r-intro-e75658633ea8a1fc7db8"],
      objectives: [
        "Distinguer produit matriciel et calcul élément par élément",
      ],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "A contient deux lignes [1,2] et [3,4]. b contient une colonne [10,20]. Chaque résultat du produit somme deux produits : 1*10+2*20 puis 3*10+4*20. drop=FALSE conserve une matrice lorsqu’une sélection ne garde qu’une colonne.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Dimensions 2 par 2 ; produit colonne 50,110 ; carré élémentaire lignes [1,4],[9,16]. Le mauvais produit matriciel est refusé.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'sqlite': [
    Lesson(
      id: "sqlite-finish-recursive-termination",
      title: "Parcourir une hiérarchie avec une récursion bornée",
      chapter:
          "Approfondissements · Parcourir une hiérarchie avec une récursion bornée",
      body:
          "Une CTE récursive réutilise son propre résultat pour parcourir des étapes ou une hiérarchie. Elle possède une amorce non récursive puis un terme qui produit les suivantes. UNION ALL conserve les répétitions ; sans condition d’arrêt, une relation cyclique peut continuer à produire des lignes. Commençons par une suite bornée où le résultat peut être prédit à la main. Cet exemple SQL autonome se lance dans une base d’exercice neuve. La récursion n’est pas une boucle Python et ne conserve pas un ordre de présentation sans ORDER BY final.",
      example:
          "WITH RECURSIVE suite(n) AS (\n SELECT 1\n UNION ALL\n SELECT n + 1 FROM suite WHERE n < 4\n)\nSELECT n FROM suite ORDER BY n;",
      codeLanguage: "SQLite",
      question: "Quel élément arrête cette suite ?",
      explanation:
          "Le tri présente des résultats ; la condition borne les valeurs produites. UNION ALL ne supprime pas les cycles.",
      task:
          "Prédis puis exécute la suite. Change la borne en 1 puis 6. Construis ensuite une table parent-enfant et parcours une racine en conservant profondeur et chemin ; ajoute un cycle dans une copie et démontre une détection ou une borne explicite sans lancer de récursion illimitée.",
      independentPractice:
          "Prédis puis exécute la suite. Change la borne en 1 puis 6. Construis ensuite une table parent-enfant et parcours une racine en conservant profondeur et chemin ; ajoute un cycle dans une copie et démontre une détection ou une borne explicite sans lancer de récursion illimitée.\n\nAttendus : La suite contient 1,2,3,4 ; borne 1 : une ligne ; borne 6 : six lignes. Le cycle ne doit jamais être traité comme une fin réussie silencieuse.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "La condition n < 4 du terme récursif.",
        "Le seul mot RECURSIVE.",
        "Le tri final ORDER BY.",
      ],
      correct: 0,
      documentTopics: ["sqlite-manual-6e4b087c320fefd60325"],
      objectives: ["Parcourir une hiérarchie avec une récursion bornée"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "L’amorce SELECT 1 produit la première valeur. Le terme SELECT n+1 lit une valeur de la CTE, puis WHERE n<4 empêche de continuer après 4. UNION ALL réunit les valeurs sans déduplication. Une limite globale peut compléter la borne pour protéger un parcours de graphe, sans remplacer sa règle métier.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "La suite contient 1,2,3,4 ; borne 1 : une ligne ; borne 6 : six lignes. Le cycle ne doit jamais être traité comme une fin réussie silencieuse.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "sqlite-finish-json-type-contract",
      title: "Lire un document JSON sans confondre absence et type",
      chapter:
          "Approfondissements · Lire un document JSON sans confondre absence et type",
      body:
          "Les fonctions JSON de SQLite interrogent un texte structuré, mais ne remplacent pas un schéma relationnel. Un chemin \$.places désigne la propriété places de l’objet racine. json_extract peut rendre un nombre SQL, du texte ou NULL selon la valeur ; json_type distingue un champ absent d’un champ explicitement JSON null. Vérifie d’abord que la fonction est disponible dans la bibliothèque installée. Les versions récentes proposent aussi des formats binaires et de nouvelles fonctions : ce premier contrat reste volontairement sur du JSON texte compatible avec le laboratoire, sans prétendre couvrir ces extensions.",
      example:
          "SELECT json_valid('{\"places\":3}') AS syntaxe;\nSELECT json_extract('{\"places\":3}', '\$.places') AS places;\nSELECT json_type('{\"places\":null}', '\$.places') AS type_present;\nSELECT json_type('{}', '\$.places') IS NULL AS champ_absent;",
      codeLanguage: "SQLite",
      question: "Comment distinguer champ absent et JSON null ?",
      explanation:
          "Le contrôle de syntaxe et l’inspection du type répondent à des questions distinctes.",
      task:
          "Attends les quatre résultats puis essaie un JSON incomplet, places=\"3\", places=-1 et champ absent. Écris une décision séparant erreur de syntaxe, type, présence et domaine. N’appelle pas une extraction sur un texte mal formé sans définir son traitement d’erreur.",
      independentPractice:
          "Attends les quatre résultats puis essaie un JSON incomplet, places=\"3\", places=-1 et champ absent. Écris une décision séparant erreur de syntaxe, type, présence et domaine. N’appelle pas une extraction sur un texte mal formé sans définir son traitement d’erreur.\n\nAttendus : Syntaxe=1 ; places=3 ; type_present est le texte null ; champ_absent=1. Une chaîne \"3\" a le type text, même si son contenu ressemble à un entier.\nConserve programme ou procédure, versions, commandes, sorties et limites ; demande une revue de la production.",
      answers: [
        "Examiner json_type et son résultat SQL NULL ou texte null.",
        "Remplacer les deux par zéro avant tout contrôle.",
        "Compter les caractères du document.",
      ],
      correct: 0,
      documentTopics: [
        "https://www.sqlite.org/json1.html#the_json_type_function",
      ],
      objectives: ["Lire un document JSON sans confondre absence et type"],
      sections: [
        LessonSection(
          'Comprendre les étapes',
          "json_valid vérifie la syntaxe JSON canonique demandée ici. json_type renvoie integer pour 3, null pour une valeur JSON null et SQL NULL si le chemin manque. La syntaxe correcte ne garantit ni clé obligatoire, ni quantité positive ; ces règles restent à écrire avant de stocker les données métier.",
        ),
        LessonSection(
          'Résultat et contrôles attendus',
          "Syntaxe=1 ; places=3 ; type_present est le texte null ; champ_absent=1. Une chaîne \"3\" a le type text, même si son contenu ressemble à un entier.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
};
