part of '../catalog.dart';

const _coreCompletionLessons = <String, List<Lesson>>{
  'python': [
    Lesson(
      id: 'python-finish-tuple',
      title: 'Former et décomposer un tuple',
      chapter: '01 · Valeurs, calculs et texte',
      body:
          'Un tuple regroupe plusieurs références dans un ordre fixe. La virgule forme le tuple ; les parenthèses clarifient son regroupement. Un couple comme (prix,quantite) possède deux positions, indexées à partir de zéro. La décomposition a,b=couple associe chaque position à un nom et exige exactement autant d’éléments que de noms. Le tuple ne permet pas de remplacer une de ses positions. Il peut cependant référencer un objet mutable, dont le contenu reste modifiable.',
      example:
          'def total_couple(couple):\n    prix, quantite = couple\n    return prix * quantite',
      solution:
          'def total_couple(couple):\n    prix, quantite = couple\n    return prix * quantite',
      starter: '# À construire',
      task:
          'Décompose un triplet nom/prix/quantité, puis vérifie le refus d’un couple trop court et d’un tuple trop long.',
      independentPractice:
          'Décompose un triplet nom/prix/quantité, puis vérifie le refus d’un couple trop court et d’un tuple trop long.',
      question: 'Quel symbole forme le tuple à un élément ?',
      answers: [
        'La virgule après la valeur',
        'Les seuls guillemets',
        'Le nom du paramètre',
      ],
      explanation:
          'La virgule après la valeur. Le couple est formé avant la décomposition. Le premier nom reçoit le prix et le second la quantité ; leur produit ne dépend pas du nom choisi pour le tuple.',
      codeLanguage: 'Python',
      documentTopics: ['python-manual-67b138f72b7bfe5a4943'],
      objectives: [
        'Former et décomposer un tuple',
        'Décompose un triplet nom/prix/quantité, puis vérifie le refus d’un couple trop court et d’un tuple trop long.',
      ],
      typeChecks: '',
      correct: 0,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'Le couple est formé avant la décomposition. Le premier nom reçoit le prix et le second la quantité ; leur produit ne dépend pas du nom choisi pour le tuple.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Un singleton s’écrit (valeur,) ; (valeur) seul ne crée pas un tuple.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'total_couple((4,3)) → 12\ntotal_couple((0,5)) → 0\ntotal_couple((4,)) → ValueError',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-loop-else',
      title: 'Distinguer une recherche interrompue et une recherche épuisée',
      chapter: '03 · Boucles et collections',
      body:
          'La clause else d’une boucle for est exécutée quand le parcours se termine sans break. Elle appartient à la boucle, au même niveau d’indentation que for. break arrête la boucle la plus proche ; il ne termine pas toute la fonction. return et une exception quittent aussi le chemin sans passer par cet else. Une collection vide termine normalement sans break, donc son else s’exécute.',
      example:
          'def premier_negatif(valeurs):\n    for valeur in valeurs:\n        if valeur < 0:\n            break\n    else:\n        return None\n    return valeur',
      solution:
          'def premier_negatif(valeurs):\n    for valeur in valeurs:\n        if valeur < 0:\n            break\n    else:\n        return None\n    return valeur',
      starter: '# À construire',
      task:
          'Réécris la recherche avec un return anticipé puis compare les deux versions sur liste vide, valeur négative au début et absence de négatif.',
      independentPractice:
          'Réécris la recherche avec un return anticipé puis compare les deux versions sur liste vide, valeur négative au début et absence de négatif.',
      question: 'Quand le else de for s’exécute-t-il ?',
      answers: [
        'À chaque condition if fausse',
        'Quand le parcours finit sans break',
        'Seulement si la liste contient zéro',
      ],
      explanation:
          'Quand le parcours finit sans break. La boucle cherche la première valeur négative. Si elle en trouve une, break conserve cette valeur et empêche le else. Sans négatif, le else retourne None ; le cas vide suit ce même chemin.',
      codeLanguage: 'Python',
      documentTopics: ['python-manual-d1c809bb85a153f3ae71'],
      objectives: [
        'Distinguer une recherche interrompue et une recherche épuisée',
        'Réécris la recherche avec un return anticipé puis compare les deux versions sur liste vide, valeur négative au début et absence de négatif.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'La boucle cherche la première valeur négative. Si elle en trouve une, break conserve cette valeur et empêche le else. Sans négatif, le else retourne None ; le cas vide suit ce même chemin.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Placer else sous if lui donnerait une signification différente à chaque tour du parcours.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'premier_negatif([1,-2,-3]) → -2\npremier_negatif([]) → None\npremier_negatif([0,3]) → None',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-nonlocal',
      title: 'Réaffecter un état de fermeture avec nonlocal',
      chapter: '04 · Fonctions et organisation du code',
      body:
          'Une fonction interne peut lire un nom de la fonction englobante. Mais une affectation ordinaire à ce nom crée par défaut une liaison locale à la fonction interne. nonlocal désigne explicitement une liaison déjà présente dans une fonction englobante ; il ne crée pas une variable globale. Chaque appel à la fabrique conserve son propre état. Une mutation d’objet et une réaffectation de nom restent deux opérations différentes.',
      example:
          'def suite_compteur(depart):\n    def creer():\n        compteur = depart\n        def incrementer():\n            nonlocal compteur\n            compteur += 1\n            return compteur\n        return incrementer\n    a, b = creer(), creer()\n    return a(), a(), b()',
      solution:
          'def suite_compteur(depart):\n    def creer():\n        compteur = depart\n        def incrementer():\n            nonlocal compteur\n            compteur += 1\n            return compteur\n        return incrementer\n    a, b = creer(), creer()\n    return a(), a(), b()',
      starter: '# À construire',
      task:
          'Expose la fabrique elle-même et entrelace les appels de deux compteurs. Dans une copie, retire nonlocal et conserve le diagnostic avant de restaurer.',
      independentPractice:
          'Expose la fabrique elle-même et entrelace les appels de deux compteurs. Dans une copie, retire nonlocal et conserve le diagnostic avant de restaurer.',
      question: 'Quelle liaison nonlocal permet-il de réaffecter ?',
      answers: [
        'Celle d’une fonction englobante',
        'Toutes les variables du programme',
        'Uniquement un attribut de classe',
      ],
      explanation:
          'Celle d’une fonction englobante. creer prépare un compteur. incrementer annonce nonlocal compteur puis lui affecte l’entier suivant ; deux appels à creer produisent des compteurs indépendants.',
      codeLanguage: 'Python',
      documentTopics: ['python-manual-be5a75dd3730a5ce831b'],
      objectives: [
        'Réaffecter un état de fermeture avec nonlocal',
        'Expose la fabrique elle-même et entrelace les appels de deux compteurs. Dans une copie, retire nonlocal et conserve le diagnostic avant de restaurer.',
      ],
      typeChecks: '',
      correct: 0,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'creer prépare un compteur. incrementer annonce nonlocal compteur puis lui affecte l’entier suivant ; deux appels à creer produisent des compteurs indépendants.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Sans nonlocal, compteur += 1 tenterait de lire une variable locale avant son affectation et lèverait UnboundLocalError.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'suite_compteur(0) → (1, 2, 1)\nsuite_compteur(-1) → (0, 1, 0)\nsuite_compteur(5) → (6, 7, 6)',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-numpy-shape',
      title: 'Passer des listes aux tableaux NumPy',
      chapter: '11 · Bibliothèques, données et apprentissage',
      body:
          'NumPy est une bibliothèque externe : elle n’est pas incluse dans Python. Dans un environnement de projet, relève python --version et la version de NumPy avant l’atelier ; utilise le même interpréteur pour installer et lancer. Un ndarray est un tableau homogène rectangulaire. shape décrit ses longueurs d’axes, ndim le nombre d’axes et dtype la représentation des valeurs. Pour un tableau à deux dimensions, le premier axe suit les lignes et le second les colonnes. Une somme avec axis=0 combine les lignes et laisse un résultat par colonne. Les entiers NumPy ont une taille fixe, différente des entiers Python arbitrairement grands.',
      example:
          'def totaux_colonnes(lignes):\n    import numpy as np\n    tableau = np.array(lignes, dtype=np.float64)\n    if tableau.ndim != 2 or not np.isfinite(tableau).all():\n        raise ValueError("matrice finie attendue")\n    return tableau.sum(axis=0).tolist()',
      solution:
          'def totaux_colonnes(lignes):\n    import numpy as np\n    tableau = np.array(lignes, dtype=np.float64)\n    if tableau.ndim != 2 or not np.isfinite(tableau).all():\n        raise ValueError("matrice finie attendue")\n    return tableau.sum(axis=0).tolist()',
      starter: '# À construire',
      task:
          'Crée une matrice de trois jours et deux mesures, annonce shape puis calcule les totaux par colonne et par ligne. Refuse NaN et vérifie la forme vide (0,2) créée explicitement.',
      independentPractice:
          'Crée une matrice de trois jours et deux mesures, annonce shape puis calcule les totaux par colonne et par ligne. Refuse NaN et vérifie la forme vide (0,2) créée explicitement.',
      question:
          'Que reste-t-il après une réduction axis=0 sur une matrice (3,2) ?',
      answers: [
        'Trois résultats, un par ligne',
        'Deux résultats, un par colonne',
        'Un tableau identique sans calcul',
      ],
      explanation:
          'Deux résultats, un par colonne. np.array construit le tableau depuis deux listes de même longueur. La somme réduit le premier axe ; tolist remet la sortie sous forme de valeurs Python pour la comparer.',
      codeLanguage: 'Python',
      documentTopics: [
        'numpy-3b345b65bb7ed73bab54',
        'numpy-b9c964aef266de8fab6a',
        'numpy-3d0988429fd6c51e88eb',
      ],
      objectives: [
        'Passer des listes aux tableaux NumPy',
        'Crée une matrice de trois jours et deux mesures, annonce shape puis calcule les totaux par colonne et par ligne. Refuse NaN et vérifie la forme vide (0,2) créée explicitement.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'np.array construit le tableau depuis deux listes de même longueur. La somme réduit le premier axe ; tolist remet la sortie sous forme de valeurs Python pour la comparer.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Une liste de lignes de longueurs différentes ne constitue pas une matrice rectangulaire. Vérifie la forme avant un calcul scientifique.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'totaux_colonnes([[1,2],[3,4]]) → [4.0, 6.0]\ntotaux_colonnes([[0,0]]) → [0.0, 0.0]\ntotaux_colonnes([1,2]) → ValueError',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-numpy-view',
      title: 'Isoler une mutation et comprendre le broadcasting',
      chapter: '11 · Bibliothèques, données et apprentissage',
      body:
          'Une tranche de liste crée une nouvelle liste extérieure. Une tranche NumPy peut être une vue partageant le même tampon de données ; modifier cette vue peut changer le tableau original. copy crée ici des données numériques indépendantes. Le broadcasting permet ensuite d’ajouter un décalage à chaque case sans boucle Python explicite. Pour plusieurs axes, les dimensions sont comparées depuis la droite : elles doivent être égales ou l’une doit valoir 1. Une forme compatible ne prouve pas que les unités ou le sens métier sont corrects.',
      example:
          'def decaler_numpy(valeurs, decalage):\n    import numpy as np\n    source = np.array(valeurs, dtype=np.float64)\n    copie = source.copy()\n    copie += decalage\n    return source.tolist(), copie.tolist()',
      solution:
          'def decaler_numpy(valeurs, decalage):\n    import numpy as np\n    source = np.array(valeurs, dtype=np.float64)\n    copie = source.copy()\n    copie += decalage\n    return source.tolist(), copie.tolist()',
      starter: '# À construire',
      task:
          'Compare vue=source[:2] à copie=source[:2].copy() en modifiant la première case. Puis prédis le résultat de formes (2,1) et (1,3) avant leur addition.',
      independentPractice:
          'Compare vue=source[:2] à copie=source[:2].copy() en modifiant la première case. Puis prédis le résultat de formes (2,1) et (1,3) avant leur addition.',
      question: 'Pourquoi copier avant une mutation ?',
      answers: [
        'Pour préserver les données partagées par une vue',
        'Pour rendre tous les dtype identiques',
        'Pour empêcher toute addition',
      ],
      explanation:
          'Pour préserver les données partagées par une vue. Le tableau est copié avant toute addition. Ajouter un scalaire s’applique à toutes ses cases ; la sortie montre que la source reste préservée.',
      codeLanguage: 'Python',
      documentTopics: [
        'numpy-da1e02b225c18b6a7617',
        'numpy-9d78a5189615897ed3cb',
      ],
      objectives: [
        'Isoler une mutation et comprendre le broadcasting',
        'Compare vue=source[:2] à copie=source[:2].copy() en modifiant la première case. Puis prédis le résultat de formes (2,1) et (1,3) avant leur addition.',
      ],
      typeChecks: '',
      correct: 0,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'Le tableau est copié avant toute addition. Ajouter un scalaire s’applique à toutes ses cases ; la sortie montre que la source reste préservée.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Transformer (n,) en (n,1) peut fabriquer une grille (n,n) lors d’une addition : inspecte les formes avant de conclure que le calcul est correct.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'decaler_numpy([1,2],3) → ([1.0, 2.0], [4.0, 5.0])\ndecaler_numpy([],2) → ([], [])\ndecaler_numpy([0],0) → ([0.0], [0.0])',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-autograd',
      title: 'Calculer et vérifier une dérivée avec PyTorch',
      chapter: '11 · Bibliothèques, données et apprentissage',
      body:
          'Un tenseur PyTorch représente un tableau de nombres, avec un type et un appareil CPU ou GPU. Cet atelier reste sur CPU et utilise une bibliothèque externe dont la version doit être consignée. Une dérivée mesure la variation locale d’un calcul : pour f(x)=x², elle vaut 2x. requires_grad=True demande de suivre les opérations ; backward calcule les dérivées du résultat scalaire vers les entrées suivies. Le champ grad d’une entrée feuille conserve son gradient. Ces gradients s’accumulent entre appels : ils doivent être remis à zéro avant une nouvelle étape indépendante.',
      example:
          'def derivee_carre(valeur):\n    import torch\n    x = torch.tensor(float(valeur), dtype=torch.float64, requires_grad=True)\n    perte = x * x\n    perte.backward()\n    return x.grad.item()',
      solution:
          'def derivee_carre(valeur):\n    import torch\n    x = torch.tensor(float(valeur), dtype=torch.float64, requires_grad=True)\n    perte = x * x\n    perte.backward()\n    return x.grad.item()',
      starter: '# À construire',
      task:
          'Vérifie le gradient à la main pour -2,0,3 puis compare à une différence finie centrée avec un petit pas. Explique pourquoi un second backward exige un nouveau graphe ou une conservation explicitement choisie.',
      independentPractice:
          'Vérifie le gradient à la main pour -2,0,3 puis compare à une différence finie centrée avec un petit pas. Explique pourquoi un second backward exige un nouveau graphe ou une conservation explicitement choisie.',
      question: 'Quelle dérivée est attendue pour x² en x=3 ?',
      answers: ['9, la valeur de la fonction', '6, soit 2x', 'Toujours 1'],
      explanation:
          '6, soit 2x. Le tenseur reçoit une valeur flottante. Le carré reste un calcul enregistré ; backward produit le gradient 2x. item extrait ensuite un nombre Python. Aucune donnée n’est téléchargée et aucun entraînement de réseau n’est simulé.',
      codeLanguage: 'Python',
      documentTopics: [
        'pytorch-2aaa1bd9b3d5d86a5a79',
        'pytorch-284af59081d31468be3a',
        'pytorch-99c418349723e0f1bcad',
      ],
      objectives: [
        'Calculer et vérifier une dérivée avec PyTorch',
        'Vérifie le gradient à la main pour -2,0,3 puis compare à une différence finie centrée avec un petit pas. Explique pourquoi un second backward exige un nouveau graphe ou une conservation explicitement choisie.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'Le tenseur reçoit une valeur flottante. Le carré reste un calcul enregistré ; backward produit le gradient 2x. item extrait ensuite un nombre Python. Aucune donnée n’est téléchargée et aucun entraînement de réseau n’est simulé.',
        ),
        LessonSection(
          'Erreur fréquente',
          'model.eval() change certains comportements du modèle ; torch.no_grad() arrête le suivi des gradients. Ces opérations ont des fonctions différentes.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'derivee_carre(3) → 6.0\nderivee_carre(0) → 0.0\nderivee_carre(-2) → -4.0',
        ),
      ],
    ),
    Lesson(
      id: 'python-finish-ml-split',
      title:
          'Apprendre depuis un entraînement et tester sur des données séparées',
      chapter: '11 · Bibliothèques, données et apprentissage',
      body:
          'Un apprentissage supervisé cherche une relation entre caractéristiques X et cibles y. Chaque ligne de X décrit un exemple ; chaque colonne une caractéristique, comme une surface. Une cible numérique à prédire définit une régression. fit ajuste les paramètres depuis l’entraînement ; predict applique le modèle à d’autres exemples. Évaluer les mêmes données que celles apprises donne une estimation trompeuse de la généralisation. Sépare donc entraînement et test avant tout prétraitement appris ; un Pipeline ajuste chaque transformation dans les seuls plis d’entraînement. Les données liées par personne ou par temps demandent des partitions par groupe ou chronologiques.',
      example:
          'def prediction_lineaire(valeur):\n    from sklearn.linear_model import LinearRegression\n    modele = LinearRegression().fit([[0],[1],[2],[3]], [1,3,5,7])\n    return round(float(modele.predict([[valeur]])[0]), 8)',
      solution:
          'def prediction_lineaire(valeur):\n    from sklearn.linear_model import LinearRegression\n    modele = LinearRegression().fit([[0],[1],[2],[3]], [1,3,5,7])\n    return round(float(modele.predict([[valeur]])[0]), 8)',
      starter: '# À construire',
      task:
          'Crée un tableau X/y de mesures bruitées, conserve une partition de test, calcule une erreur absolue moyenne et compare à une prédiction constante. Justifie la partition avant le choix du modèle.',
      independentPractice:
          'Crée un tableau X/y de mesures bruitées, conserve une partition de test, calcule une erreur absolue moyenne et compare à une prédiction constante. Justifie la partition avant le choix du modèle.',
      question:
          'Sur quelles données apprendre un StandardScaler utilisé avant validation croisée ?',
      answers: [
        'Sur tout le jeu avant la partition',
        'Sur les données d’entraînement de chaque pli',
        'Sur les cibles du test seulement',
      ],
      explanation:
          'Sur les données d’entraînement de chaque pli. Le petit modèle linéaire apprend la relation y=2x+1 depuis quatre exemples connus. Les prédictions sont évaluées sur des valeurs tenues à part. Ce jeu exact vérifie la mécanique, pas la performance d’un futur modèle sur des données réelles.',
      codeLanguage: 'Python',
      documentTopics: [
        'sklearn-ac1279033539be30214c',
        'sklearn-f57a5bab01b406cb4356',
        'sklearn-17086b328a118e31bd36',
      ],
      objectives: [
        'Apprendre depuis un entraînement et tester sur des données séparées',
        'Crée un tableau X/y de mesures bruitées, conserve une partition de test, calcule une erreur absolue moyenne et compare à une prédiction constante. Justifie la partition avant le choix du modèle.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'Le petit modèle linéaire apprend la relation y=2x+1 depuis quatre exemples connus. Les prédictions sont évaluées sur des valeurs tenues à part. Ce jeu exact vérifie la mécanique, pas la performance d’un futur modèle sur des données réelles.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Une bonne erreur sur ce jeu construit ne démontre ni absence de biais ni qualité sur une population réelle. Un jeu de test ne doit pas servir à choisir les hyperparamètres.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'prediction_lineaire(4) → 9.0\nprediction_lineaire(0) → 1.0\nprediction_lineaire(-1) → -1.0',
        ),
      ],
    ),
  ],
  'typescript': [
    Lesson(
      id: 'typescript-finish-void',
      title: 'Comprendre un callback de retour void',
      chapter: '04 · Fonctions génériques et relations de types',
      body:
          'Une fonction de calcul fournit un résultat à consommer. Un callback typé () => void annonce au consommateur qu’il doit ignorer son retour. Une fonction qui renvoie un nombre peut satisfaire ce contrat : le nombre existe encore en JavaScript, mais le type de l’appel ne permet pas de l’utiliser. Cette règle explique pourquoi forEach accepte un callback qui appelle push, dont le résultat est la nouvelle longueur. Elle diffère d’une définition explicitement annotée : void, qui ne peut pas écrire return 7. Aucun de ces types ne déclenche une attente de promesse.',
      example:
          'function copierDoubles(valeurs: readonly number[]): number[] {\n  const sortie: number[] = [];\n  valeurs.forEach(n => sortie.push(n * 2));\n  return sortie;\n}',
      solution:
          'function copierDoubles(valeurs: readonly number[]): number[] {\n  const sortie: number[] = [];\n  valeurs.forEach(n => sortie.push(n * 2));\n  return sortie;\n}',
      starter: '// À construire',
      task:
          'Construis une fonction executer(action:()=>void) puis fournis une action qui renvoie 7. Vérifie que le retour de executer ne devient pas ce 7 ; compare à une fonction de calcul explicitement typée.',
      independentPractice:
          'Construis une fonction executer(action:()=>void) puis fournis une action qui renvoie 7. Vérifie que le retour de executer ne devient pas ce 7 ; compare à une fonction de calcul explicitement typée.',
      question: 'Pourquoi le callback de forEach peut-il appeler push ?',
      answers: [
        'forEach additionne les longueurs retournées',
        'Le consommateur ignore le retour du callback',
        'void transforme le retour en zéro',
      ],
      explanation:
          'Le consommateur ignore le retour du callback. forEach reçoit les nombres dans l’ordre ; push ajoute chaque double. Le retour numérique de push est ignoré. La fonction extérieure retourne ensuite la vraie liste construite.',
      codeLanguage: 'TypeScript',
      documentTopics: ['typescript-handbook-786e080a15d084392c8d'],
      objectives: [
        'Comprendre un callback de retour void',
        'Construis une fonction executer(action:()=>void) puis fournis une action qui renvoie 7. Vérifie que le retour de executer ne devient pas ce 7 ; compare à une fonction de calcul explicitement typée.',
      ],
      typeChecks:
          'const action:()=>void=()=>7;\n// @ts-expect-error le consommateur ne peut pas traiter void comme number\nconst resultat:number=action();',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'forEach reçoit les nombres dans l’ordre ; push ajoute chaque double. Le retour numérique de push est ignoré. La fonction extérieure retourne ensuite la vraie liste construite.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Un callback async passé à forEach ne fournit pas à forEach une promesse de fin du groupe. Un type void ne prouve donc pas une coordination asynchrone.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'copierDoubles([2,3]) → [4,6]\ncopierDoubles([]) → []\ncopierDoubles([0,-1]) → [0,-2]',
        ),
      ],
    ),
    Lesson(
      id: 'typescript-finish-call-signature',
      title: 'Décrire une fonction qui possède une propriété',
      chapter: '04 · Fonctions génériques et relations de types',
      body:
          'Une fonction JavaScript est aussi un objet auquel on peut associer des propriétés. Le type (n:number)=>number décrit l’appel, mais ne nomme pas ces propriétés. Une signature d’appel dans un objet combine les deux : { etiquette:string; (n:number):number }. Les parenthèses décrivent l’appel et les deux-points son retour. Cette description ne fabrique pas la fonction : il faut une vraie valeur appelable, puis sa propriété.',
      example:
          'function operationEtiquetee(n:number):string {\n  type Operation={etiquette:string;(valeur:number):number};\n  function double(v:number):number {return v*2;}\n  double.etiquette="double";\n  const operation:Operation=double;\n  return operation.etiquette+":"+operation(n);\n}',
      solution:
          'function operationEtiquetee(n:number):string {\n  type Operation={etiquette:string;(valeur:number):number};\n  function double(v:number):number {return v*2;}\n  double.etiquette="double";\n  const operation:Operation=double;\n  return operation.etiquette+":"+operation(n);\n}',
      starter: '// À construire',
      task:
          'Construis un validateur appelable avec une propriété message. Refuse à la compilation un objet qui n’a que message et teste le résultat de la vraie fonction.',
      independentPractice:
          'Construis un validateur appelable avec une propriété message. Refuse à la compilation un objet qui n’a que message et teste le résultat de la vraie fonction.',
      question: 'Que garantit une signature d’appel dans un type objet ?',
      answers: [
        'La présence d’un constructeur new',
        'La possibilité d’appeler la valeur avec les paramètres décrits',
        'L’exécution automatique à l’import',
      ],
      explanation:
          'La possibilité d’appeler la valeur avec les paramètres décrits. La fonction locale reçoit son étiquette avant d’être affectée au contrat Operation. On appelle ensuite la même valeur avec 3 et on lit sa propriété textuelle.',
      codeLanguage: 'TypeScript',
      documentTopics: ['typescript-handbook-51701e0ffd2f7dcf17b1'],
      objectives: [
        'Décrire une fonction qui possède une propriété',
        'Construis un validateur appelable avec une propriété message. Refuse à la compilation un objet qui n’a que message et teste le résultat de la vraie fonction.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'La fonction locale reçoit son étiquette avant d’être affectée au contrat Operation. On appelle ensuite la même valeur avec 3 et on lit sa propriété textuelle.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Un objet qui possède uniquement etiquette n’est pas appelable. Une assertion ne lui ajoute aucun comportement.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'operationEtiquetee(3) → "double:6"\noperationEtiquetee(0) → "double:0"\noperationEtiquetee(-1) → "double:-2"',
        ),
      ],
    ),
    Lesson(
      id: 'typescript-finish-variadic-tuple',
      title: 'Transmettre un tuple d’arguments sans perdre les positions',
      chapter: '04 · Fonctions génériques et relations de types',
      body:
          'Un tableau number[] décrit zéro ou plusieurs nombres. Un tuple [string,number] garantit deux positions de types différents. Un paramètre générique Args extends unknown[] peut représenter une liste entière d’arguments. Le même Args dans le callback et dans ...arguments conserve leur relation. R est le type du résultat du callback. Le dépliage transmet les éléments comme arguments distincts sans les convertir ni inventer une position manquante.',
      example:
          'function ligneAdaptee(nom:string,score:number):string {\n  function appeler<Args extends unknown[],R>(f:(...args:Args)=>R,...args:Args):R {return f(...args);}\n  const formater=(texte:string,n:number):string=>texte+":"+n;\n  return appeler(formater,nom,score);\n}',
      solution:
          'function ligneAdaptee(nom:string,score:number):string {\n  function appeler<Args extends unknown[],R>(f:(...args:Args)=>R,...args:Args):R {return f(...args);}\n  const formater=(texte:string,n:number):string=>texte+":"+n;\n  return appeler(formater,nom,score);\n}',
      starter: '// À construire',
      task:
          'Exporte appeler dans un module. Vérifie une fonction à zéro argument et une fonction à trois arguments de types différents, puis un refus de permutation.',
      independentPractice:
          'Exporte appeler dans un module. Vérifie une fonction à zéro argument et une fonction à trois arguments de types différents, puis un refus de permutation.',
      question: 'Pourquoi employer le même Args à deux endroits ?',
      answers: [
        'Pour créer un tableau global partagé',
        'Pour relier les paramètres du callback aux valeurs transmises',
        'Pour convertir tous les arguments en unknown',
      ],
      explanation:
          'Pour relier les paramètres du callback aux valeurs transmises. L’adaptateur appeler reçoit une fonction, puis ses arguments. Pour formater, Args est [string,number] et R est string ; le texte et le score gardent leurs rôles.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'typescript-handbook-ed75a63b024f857aaf15',
        'typescript-handbook-c8a3b4b7c3e633141b13',
      ],
      objectives: [
        'Transmettre un tuple d’arguments sans perdre les positions',
        'Exporte appeler dans un module. Vérifie une fonction à zéro argument et une fonction à trois arguments de types différents, puis un refus de permutation.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'L’adaptateur appeler reçoit une fonction, puis ses arguments. Pour formater, Args est [string,number] et R est string ; le texte et le score gardent leurs rôles.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Remplacer Args par any[] permettrait d’intervertir ou d’omettre des arguments sans signaler l’erreur.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'ligneAdaptee("Ada",7) → "Ada:7"\nligneAdaptee("",0) → ":0"\nligneAdaptee("Lin",-1) → "Lin:-1"',
        ),
      ],
    ),
    Lesson(
      id: 'typescript-finish-abstract-class',
      title: 'Hériter d’un contrat abstrait et appeler super',
      chapter: '08 · Modules, classes et frontières d’application',
      body:
          'Une classe abstraite peut fournir du code commun et déclarer des membres que ses sous-classes doivent réaliser. abstract empêche sa construction directe dans le code vérifié. extends établit un héritage de classe réel ; le constructeur dérivé appelle super avant de lire this afin d’initialiser la partie de base. Une redéfinition doit rester utilisable partout où le contrat de base était accepté. implements vérifie une forme sans fournir ce code commun.',
      example:
          'function rapportAbstrait(n:number):string {\n  abstract class Rapport {\n    constructor(readonly titre:string) {}\n    abstract valeur():number;\n    ligne():string {return this.titre+":"+this.valeur();}\n  }\n  class Compteur extends Rapport {\n    constructor(private readonly n:number) {super("Total");}\n    valeur():number {return this.n;}\n  }\n  const rapport:Rapport=new Compteur(n);\n  return rapport.ligne();\n}',
      solution:
          'function rapportAbstrait(n:number):string {\n  abstract class Rapport {\n    constructor(readonly titre:string) {}\n    abstract valeur():number;\n    ligne():string {return this.titre+":"+this.valeur();}\n  }\n  class Compteur extends Rapport {\n    constructor(private readonly n:number) {super("Total");}\n    valeur():number {return this.n;}\n  }\n  const rapport:Rapport=new Compteur(n);\n  return rapport.ligne();\n}',
      starter: '// À construire',
      task:
          'Déplace les classes au niveau module, vérifie le refus de new Rapport et d’une sous-classe sans valeur, puis écris une seconde implémentation.',
      independentPractice:
          'Déplace les classes au niveau module, vérifie le refus de new Rapport et d’une sous-classe sans valeur, puis écris une seconde implémentation.',
      question: 'À quel moment appeler super dans le constructeur dérivé ?',
      answers: [
        'Après toutes les lectures de this',
        'Avant de lire ou écrire this',
        'Seulement si la base est concrète',
      ],
      explanation:
          'Avant de lire ou écrire this. La classe Rapport fournit le titre et exige valeur(). Le rapport concret reçoit un nombre, initialise son titre avec super puis implémente valeur. Le consommateur utilise le type de base.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'typescript-handbook-0342309006e409662688',
        'typescript-handbook-9cb25ccc8a030c26d65f',
        'typescript-handbook-068c353f06a86edd0501',
      ],
      objectives: [
        'Hériter d’un contrat abstrait et appeler super',
        'Déplace les classes au niveau module, vérifie le refus de new Rapport et d’une sous-classe sans valeur, puis écris une seconde implémentation.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'La classe Rapport fournit le titre et exige valeur(). Le rapport concret reçoit un nombre, initialise son titre avec super puis implémente valeur. Le consommateur utilise le type de base.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Ajouter un argument obligatoire à une méthode qui était appelable sans argument casse le contrat de substitution.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'rapportAbstrait(7) → "Total:7"\nrapportAbstrait(0) → "Total:0"\nrapportAbstrait(-1) → "Total:-1"',
        ),
      ],
    ),
    Lesson(
      id: 'typescript-finish-class-initialization',
      title: 'Prévoir l’ordre d’initialisation des champs',
      chapter: '08 · Modules, classes et frontières d’application',
      body:
          'Lorsqu’une instance dérivée est créée, les champs de base sont initialisés, puis le constructeur de base s’exécute. Les champs dérivés sont ensuite initialisés avant le reste du constructeur dérivé. Lire une propriété redéfinie depuis le constructeur de base peut donc révéler la valeur de base. Avec la cible ES2022, une déclaration de champ dérivé a aussi un effet d’initialisation ; declare sert à préciser un type sans réinitialiser la propriété héritée.',
      example:
          'function ordreChamps():string[] {\n  const journal:string[]=[];\n  class Base {nom="base";constructor(){journal.push(this.nom);}}\n  class Derive extends Base {override nom="derive";}\n  const objet=new Derive();\n  journal.push(objet.nom);\n  return journal;\n}',
      solution:
          'function ordreChamps():string[] {\n  const journal:string[]=[];\n  class Base {nom="base";constructor(){journal.push(this.nom);}}\n  class Derive extends Base {override nom="derive";}\n  const objet=new Derive();\n  journal.push(objet.nom);\n  return journal;\n}',
      starter: '// À construire',
      task:
          'Ajoute un constructeur dérivé qui journalise après super. Prédis les trois observations puis inspecte le JavaScript produit avec target ES2022.',
      independentPractice:
          'Ajoute un constructeur dérivé qui journalise après super. Prédis les trois observations puis inspecte le JavaScript produit avec target ES2022.',
      question: 'Quelle valeur voit ici le constructeur Base ?',
      answers: [
        'derive, car la classe finale est déjà connue',
        'base, car les champs dérivés ne sont pas encore initialisés',
        'undefined pour toute propriété',
      ],
      explanation:
          'base, car les champs dérivés ne sont pas encore initialisés. Le constructeur Base conserve son nom dans un journal. Le champ nom de Derive devient ensuite derive. Les deux observations appartiennent à deux instants différents de la construction.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'typescript-handbook-7350a75cfb3cfbf8f821',
        'typescript-handbook-4ae79842b2b68fdd68d8',
      ],
      objectives: [
        'Prévoir l’ordre d’initialisation des champs',
        'Ajoute un constructeur dérivé qui journalise après super. Prédis les trois observations puis inspecte le JavaScript produit avec target ES2022.',
      ],
      typeChecks: '',
      correct: 1,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'Le constructeur Base conserve son nom dans un journal. Le champ nom de Derive devient ensuite derive. Les deux observations appartiennent à deux instants différents de la construction.',
        ),
        LessonSection(
          'Erreur fréquente',
          'Ne fais pas dépendre un constructeur de base d’une méthode redéfinie exigeant un champ dérivé encore non initialisé.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'ordreChamps() → ["base","derive"]\nordreChamps()[0] → "base"\nordreChamps().length → 2',
        ),
      ],
    ),
    Lesson(
      id: 'typescript-finish-noinfer',
      title: 'Choisir la source d’inférence avec NoInfer',
      chapter: '04 · Fonctions génériques et relations de types',
      body:
          'Quand plusieurs paramètres mentionnent T, TypeScript peut chercher des candidats à partir de plusieurs arguments. NoInfer<T>, disponible depuis 5.4, bloque les nouveaux candidats depuis la position entourée. Il ne change pas les valeurs ni leur vérification runtime. Pour un choix par défaut, on peut exiger qu’il appartienne aux choix autorisés déjà fournis : seule la liste doit déterminer T. Les tableaux readonly préservent aussi les unions littérales transmises avec as const.',
      example:
          'function choixConnu():string {\n  function choisir<T extends string>(choix:readonly T[],defaut:NoInfer<T>):T {\n    if(!choix.includes(defaut)) throw new RangeError("choix absent");\n    return defaut;\n  }\n  return choisir(["clair","sombre"] as const,"clair");\n}',
      solution:
          'function choixConnu():string {\n  function choisir<T extends string>(choix:readonly T[],defaut:NoInfer<T>):T {\n    if(!choix.includes(defaut)) throw new RangeError("choix absent");\n    return defaut;\n  }\n  return choisir(["clair","sombre"] as const,"clair");\n}',
      starter: '// À construire',
      task:
          'Exporte choisir et vérifie que bleu est refusé pour [clair,sombre]. Compare en retirant NoInfer puis conserve une validation runtime pour une entrée externe.',
      independentPractice:
          'Exporte choisir et vérifie que bleu est refusé pour [clair,sombre]. Compare en retirant NoInfer puis conserve une validation runtime pour une entrée externe.',
      question: 'Que bloque NoInfer dans la position du défaut ?',
      answers: [
        'Les nouveaux candidats d’inférence venant de cet argument',
        'Tous les appels runtime',
        'Les unions dans la liste source',
      ],
      explanation:
          'Les nouveaux candidats d’inférence venant de cet argument. La fonction locale choisir infère T depuis choix. Le défaut doit être de ce même T, sans élargir l’union pour inclure une nouvelle couleur. Le retour rend le défaut choisi.',
      codeLanguage: 'TypeScript',
      documentTopics: [
        'typescript-handbook-fb551a0924954ccb6ed8',
        'typescript-handbook-6b5128970843150c35f5',
      ],
      objectives: [
        'Choisir la source d’inférence avec NoInfer',
        'Exporte choisir et vérifie que bleu est refusé pour [clair,sombre]. Compare en retirant NoInfer puis conserve une validation runtime pour une entrée externe.',
      ],
      typeChecks:
          'function choisirTest<T extends string>(c:readonly T[],d:NoInfer<T>):T{return d;}\n// @ts-expect-error bleu ne doit pas élargir le domaine inféré depuis c\nchoisirTest(["clair","sombre"] as const,"bleu");',
      correct: 0,
      requiresPractice: true,
      estimatedMinutes: 40,
      sections: [
        LessonSection(
          'Raisonner',
          'La fonction locale choisir infère T depuis choix. Le défaut doit être de ce même T, sans élargir l’union pour inclure une nouvelle couleur. Le retour rend le défaut choisi.',
        ),
        LessonSection(
          'Erreur fréquente',
          'NoInfer ne valide pas une chaîne reçue d’un formulaire. Il faut encore reconnaître cette chaîne à l’exécution.',
        ),
        LessonSection(
          'Cas attendus à vérifier',
          'choixConnu() → "clair"\nchoixConnu().length → 5\ntypeof choixConnu() → "string"',
        ),
      ],
    ),
  ],
};
