part of '../catalog.dart';

final _machineLearningV3PrerequisiteLessons = <Lesson>[
  Lesson(
    id: "machine-learning-v3-linear-combination",
    title: "Calculer une prévision comme somme de contributions",
    chapter:
        "Notions et pratique · Calculer une prévision comme somme de contributions",
    body:
        "Un vecteur est ici une liste ordonnée de nombres. Chaque entrée reçoit un coefficient ; leur produit est une contribution à la prévision. On additionne les contributions puis une constante appelée biais ou intercept. Avec deux entrées, la formule est biais + coefficient_1 × entrée_1 + coefficient_2 × entrée_2. La position des nombres fixe leur association. Si une entrée se mesure en heures et la cible en visiteurs, son coefficient s’exprime en visiteurs par heure. Changer l’ordre des entrées sans celui des coefficients change le sens du calcul. La notation Xw du manuel représente ce calcul pour plusieurs lignes. Avant fit, calculons une ligne à la main, avec des coefficients choisis, sans les présenter comme appris. Les nombres de ce petit contrat sont finis et modestes. Le code utilise les variables, listes, conditions et boucles déjà expliquées localement ; range(len(entrees)) parcourt les indices de zéro à la longueur exclue.",
    example:
        "entrees = [3, 4]\ncoefficients = [2, -1]\nbiais = 1\nif len(entrees) == 0 or len(entrees) != len(coefficients):\n    raise ValueError('Une entree par coefficient est necessaire')\nprevision = biais\nfor position in range(len(entrees)):\n    prevision = prevision + entrees[position] * coefficients[position]\nprint(prevision)",
    codeLanguage: "Python",
    question: "Pourquoi conserver l’ordre des entrées ?",
    explanation:
        "Le produit associe les positions. Les identités et unités des caractéristiques font partie du contrat.",
    task:
        "Prédis puis lance le script. Remplace les entrées par [0,0] : attends le biais 1. Inverse seulement les entrées en [4,3] : attends 6. Inverse ensuite les coefficients aussi : retrouve 3. Essaie une liste vide puis une longueur différente ; chaque essai séparé doit lever ValueError. Annonce l’unité de chaque coefficient et ne confonds pas ce calcul fixé avec un apprentissage.",
    documentTopics: ["sklearn-899d2124308727f5c672"],
    answers: [
      "Chaque coefficient est associé à une position et une grandeur.",
      "La somme est toujours inchangée quand on déplace seulement les entrées.",
      "Les coefficients sont automatiquement réordonnés par Python.",
    ],
    correct: 0,
    objectives: ["Calculer une prévision comme somme de contributions"],
    sections: [
      LessonSection(
        'Comprendre le calcul',
        "Le biais donne 1 ; les contributions donnent 3×2=6 et 4×(-1)=-4. La somme vaut 3. Le contrôle refuse deux listes vides ou des tailles différentes. Ce programme applique une règle écrite ; l’étape suivante expliquera comment une bibliothèque ajuste ses coefficients sur les exemples d’entraînement.",
      ),
      LessonSection(
        'Résultats attendus',
        "Sortie initiale 3 ; entrées nulles 1 ; entrées inversées seules 6 ; les deux listes inversées 3. Vide ou longueurs différentes : ValueError, sans prévision affichée. Les valeurs sont des attentes d’un calcul déterministe, sans modèle appris.",
      ),
    ],
    independentPractice:
        "Prédis puis lance le script. Remplace les entrées par [0,0] : attends le biais 1. Inverse seulement les entrées en [4,3] : attends 6. Inverse ensuite les coefficients aussi : retrouve 3. Essaie une liste vide puis une longueur différente ; chaque essai séparé doit lever ValueError. Annonce l’unité de chaque coefficient et ne confonds pas ce calcul fixé avec un apprentissage.\nSortie initiale 3 ; entrées nulles 1 ; entrées inversées seules 6 ; les deux listes inversées 3. Vide ou longueurs différentes : ValueError, sans prévision affichée. Les valeurs sont des attentes d’un calcul déterministe, sans modèle appris.",
    requiresPractice: true,
    estimatedMinutes: 40,
  ),
  Lesson(
    id: "machine-learning-v3-training-scale",
    title: "Calculer moyenne, dispersion et échelle sur l’entraînement",
    chapter:
        "Notions et pratique · Calculer moyenne, dispersion et échelle sur l’entraînement",
    body:
        "La moyenne situe une liste de nombres ; la dispersion décrit leurs écarts à cette moyenne. Dans ce descriptif d’un jeu fini, la variance est la moyenne des carrés des écarts : on divise par le nombre n des observations. L’écart type est la racine carrée de cette variance et retrouve l’unité d’origine. L’estimation d’une variance de population à partir d’un échantillon pose une autre question et peut utiliser n-1 ; ce n’est pas notre calcul descriptif. Centrer puis réduire transforme x en (x-moyenne)/échelle. On apprend ces nombres sur l’entraînement, puis on les conserve pour transformer une nouvelle observation. Une colonne constante a un écart type nul : notre convention explicite fixe alors l’échelle à 1, évitant une division par zéro. Elle donne des zéros sur l’entraînement, mais ne rend pas automatiquement nulle une nouvelle valeur différente. Les exemples utilisent des nombres finis de petite magnitude et la bibliothèque standard math ; ce calcul pédagogique ne constitue pas une implémentation numérique générale de StandardScaler.",
    example:
        "from math import sqrt\n\nentrainement = [1.0, 3.0]\nif len(entrainement) == 0:\n    raise ValueError('Entrainement non vide attendu')\nmoyenne = sum(entrainement) / len(entrainement)\nvariance = 0.0\nfor valeur in entrainement:\n    variance = variance + (valeur - moyenne) ** 2\nvariance = variance / len(entrainement)\necart_type = sqrt(variance)\nechelle = ecart_type if ecart_type > 0 else 1.0\ntransformees = []\nfor valeur in entrainement:\n    transformees.append((valeur - moyenne) / echelle)\nnouvelle = 100.0\nprint(moyenne, variance, ecart_type)\nprint(transformees)\nprint((nouvelle - moyenne) / echelle)",
    codeLanguage: "Python",
    question:
        "Quelle moyenne utilise-t-on pour transformer une nouvelle observation ?",
    explanation:
        "La préparation fait partie de ce qui est appris. Réapprendre sur le test introduirait une information réservée.",
    task:
        "Vérifie les trois sorties. Remplace seulement nouvelle par 4 : attends 2 et conserve moyenne=2. Essaie entrainement=[2.0,2.0] puis nouvelle=3.0 : moyenne 2, variance 0, échelle 1, valeurs apprises [0,0] et nouvelle transformée 1. Un entraînement vide doit être refusé. Dessine ensuite le pipeline en indiquant quels nombres fit apprend et lesquels predict réutilise.",
    documentTopics: ["sklearn-92a07f1be9fc7f032985"],
    answers: [
      "La moyenne conservée de l’entraînement.",
      "La moyenne recalculée avec le test et toutes les nouvelles entrées.",
      "Toujours zéro sans apprentissage.",
    ],
    correct: 0,
    objectives: ["Calculer moyenne, dispersion et échelle sur l’entraînement"],
    sections: [
      LessonSection(
        'Comprendre le calcul',
        "sum additionne les entrées, **2 élève chaque écart au carré, sqrt prend sa racine et append ajoute un résultat à la liste. L’expression a if condition else b choisit une valeur. Pour [1,3], moyenne=2, variance=1, écart type=1 et valeurs transformées -1,1. La nouvelle valeur 100 devient 98 sans modifier la moyenne apprise.",
      ),
      LessonSection(
        'Résultats attendus',
        "Sorties : 2.0 1.0 1.0 ; [-1.0,1.0] ; 98.0. Nouvelle=4 donne 2.0 et ne change pas la moyenne. Données constantes [2,2] : écart type 0, échelle choisie 1, deux zéros et nouvelle=3 transformée en 1. Vide : ValueError. Le test et les nouvelles entrées n’interviennent pas dans les paramètres appris.",
      ),
    ],
    independentPractice:
        "Vérifie les trois sorties. Remplace seulement nouvelle par 4 : attends 2 et conserve moyenne=2. Essaie entrainement=[2.0,2.0] puis nouvelle=3.0 : moyenne 2, variance 0, échelle 1, valeurs apprises [0,0] et nouvelle transformée 1. Un entraînement vide doit être refusé. Dessine ensuite le pipeline en indiquant quels nombres fit apprend et lesquels predict réutilise.\nSorties : 2.0 1.0 1.0 ; [-1.0,1.0] ; 98.0. Nouvelle=4 donne 2.0 et ne change pas la moyenne. Données constantes [2,2] : écart type 0, échelle choisie 1, deux zéros et nouvelle=3 transformée en 1. Vide : ValueError. Le test et les nouvelles entrées n’interviennent pas dans les paramètres appris.",
    requiresPractice: true,
    estimatedMinutes: 40,
  ),
  Lesson(
    id: "machine-learning-v3-gradient-step",
    title: "Relier une pente de perte à un pas d’optimisation",
    chapter:
        "Notions et pratique · Relier une pente de perte à un pas d’optimisation",
    body:
        "Pour apprendre un paramètre, on définit une perte mesurant son erreur. Sur une seule paire inventée x=2,y=4, une droite sans biais prédit 2w et sa perte carrée vaut L(w)=(2w-4)². Une dérivée est la pente locale : elle décrit comment L change pour une très petite modification de w. En développant, L=4w²-16w+16 ; la pente est L'(w)=8w-16, soit 2(2w-4)×2. Pour plusieurs paramètres, la collection de leurs dérivées s’appelle gradient. Un pas de descente remplace w par w-taux×pente ; le signe moins vise le sens de diminution locale. Le taux fixe la longueur du pas. Un taux trop grand peut augmenter la perte. Ce calcul à un paramètre prépare l’optimisation et les gradients des réseaux ; il n’exécute ni PyTorch ni un réseau. Les fonctions def/return, déjà expliquées dans le test de MAE, nomment les calculs et rendent leurs résultats.",
    example:
        "def perte(w):\n    return (2.0 * w - 4.0) ** 2\n\ndef pente(w):\n    return 2.0 * (2.0 * w - 4.0) * 2.0\n\nw = 0.0\ntaux = 0.1\nnouveau = w - taux * pente(w)\nprint(perte(w))\nprint(round(nouveau, 6), round(perte(nouveau), 6))\nprint(perte(nouveau) < perte(w))",
    codeLanguage: "Python",
    question:
        "Un pas de descente garantit-il une perte plus faible pour tout taux ?",
    explanation:
        "La direction locale et la longueur du pas sont distinctes. Le cas taux=1 montre une perte qui augmente.",
    task:
        "Exécute les trois sorties puis essaie taux=0 : w et la perte restent inchangés. Essaie taux=1 : nouveau=16, perte=784, comparaison False. Essaie w=2 : perte=0 et pas nul. Enfin compare pente(w) à (perte(w+h)-perte(w-h))/(2*h), avec h=0.000001, pour w=0,1,2 : une tolérance absolue 0.00001 suffit ici. Cette différence finie aide à contrôler notre dérivée ; elle ne remplace pas l’autograd réel qui reste à exécuter.",
    documentTopics: [
      "python-manual-f513b16ff4378443c0d7",
      "sklearn-899d2124308727f5c672",
      "pytorch-e95ec7ecea57a7500103",
      "pytorch-c054d92698a4a16b4840",
    ],
    answers: [
      "Non ; un pas trop grand peut dépasser la zone utile.",
      "Oui dès que la pente est exacte.",
      "Oui parce que round arrondit la sortie.",
    ],
    correct: 0,
    objectives: ["Relier une pente de perte à un pas d’optimisation"],
    sections: [
      LessonSection(
        'Comprendre le calcul',
        "À w=0, la prévision vaut 0, la perte 16 et la pente -16. Le pas ajoute 1.6 à w ; la perte devient environ 0.64. round sert à rendre cette sortie lisible, sans changer les calculs stockés. À w=2, perte et pente sont nulles et le pas ne bouge plus. La formule de ce laboratoire ne suffit pas à optimiser tout modèle : fonctions non convexes, taux, données et critères d’arrêt demandent des contrôles propres.",
      ),
      LessonSection(
        'Résultats attendus',
        "Sorties initiales : 16.0 ; 1.6 0.64 ; True. Taux 0 : w=0 et perte=16, amélioration False. Taux 1 : w=16 et perte=784, False. Au minimum w=2 : perte=0 et pente=0. Les pentes analytiques pour 0,1,2 sont -16,-8,0 et les différences finies les approchent à 0.00001 près.",
      ),
    ],
    independentPractice:
        "Exécute les trois sorties puis essaie taux=0 : w et la perte restent inchangés. Essaie taux=1 : nouveau=16, perte=784, comparaison False. Essaie w=2 : perte=0 et pas nul. Enfin compare pente(w) à (perte(w+h)-perte(w-h))/(2*h), avec h=0.000001, pour w=0,1,2 : une tolérance absolue 0.00001 suffit ici. Cette différence finie aide à contrôler notre dérivée ; elle ne remplace pas l’autograd réel qui reste à exécuter.\nSorties initiales : 16.0 ; 1.6 0.64 ; True. Taux 0 : w=0 et perte=16, amélioration False. Taux 1 : w=16 et perte=784, False. Au minimum w=2 : perte=0 et pente=0. Les pentes analytiques pour 0,1,2 sont -16,-8,0 et les différences finies les approchent à 0.00001 près.",
    requiresPractice: true,
    estimatedMinutes: 40,
  ),
];
