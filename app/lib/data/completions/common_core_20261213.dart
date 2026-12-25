part of '../catalog.dart';

const _commonCoreInsertions20261213 = <String, List<_LessonInsertion>>{
  'python': [
    _LessonInsertion.after(
      'py-bisect',
      _pythonWaitChart,
      prerequisites: [
        'py-format',
        'py-split-join',
        'py-strict-input',
        'py-zip',
        'py-bisect',
      ],
    ),
    _LessonInsertion.after(
      'py-param-tests',
      _pythonMeasurementTolerance,
      prerequisites: [
        'py-equality',
        'py-strict-input',
        'py-keyword-only',
        'py-decimal',
        'py-param-tests',
      ],
    ),
  ],
  'javascript': [
    _LessonInsertion.after(
      'js-prototype',
      _javascriptMissingSlots,
      prerequisites: [
        'js-numbers',
        'js-errors',
        'js-array',
        'js-some-every',
        'js-prototype',
      ],
    ),
  ],
  'typescript': [
    _LessonInsertion.after(
      'ts-event-map',
      _typescriptPairedEvents,
      prerequisites: [
        'ts-discriminated',
        'ts-keyof',
        'ts-mapped',
        'ts-event-map',
      ],
    ),
  ],
};

const _pythonWaitChart = Lesson(
  id: 'python-practice-wait-chart',
  title: 'Tracer les temps d’attente par tranche de dix minutes',
  chapter: '08 · Algorithmes et coût des traitements',
  codeLanguage: 'Python',
  estimatedMinutes: 30,
  requiresPractice: true,
  documentTopics: [
    'python-manual-875bfe1c045cd304fdf0',
    'python-manual-49e57fd4d08f8c1b312b',
    'python-manual-6f20984b767f3f3cd9e5',
    'python-manual-5362fc2e342e258947d4',
  ],
  objectives: [
    'Déterminer à quelle tranche appartient une durée située sur une borne.',
    'Dessiner une barre par tranche, même quand son effectif vaut zéro.',
    'Vérifier que chaque attente contribue à une seule barre.',
  ],
  body:
      'Deux guichets ont une attente moyenne de dix minutes. Au premier, les deux personnes ont attendu dix minutes. Au second, l’une a attendu une minute et l’autre dix-neuf. Comment montrer la différence dans une console ?\n\n'
      'Regroupe les durées par tranches de même largeur. L’effectif d’une tranche est le nombre de personnes qui y figurent. Une étoile représente une personne. En gardant les mêmes tranches et la même échelle pour les deux guichets, tu peux comparer leurs files d’un coup d’œil.',
  example: r'''from bisect import bisect_right

seuils = [10, 20]
for minutes in [9, 10, 20]:
    print(minutes, bisect_right(seuils, minutes))''',
  sections: [
    LessonSection(
      'Du seuil au compteur',
      'Lance l’exemple avec Python 3.10 ou plus récent. La bibliothèque standard suffit. Les seuils doivent être triés, les attentes peuvent arriver dans le désordre. bisect_right compte les seuils inférieurs ou égaux à la durée. Pour 9, 10 et 20 minutes, on obtient les indices 0, 1 et 2. Augmente le compteur de cet indice de un.',
    ),
    LessonSection(
      'Une ligne par tranche',
      'Prépare trois compteurs à zéro. Associe ensuite chaque libellé à son compteur avec zip. La multiplication d’un texte le répète, donc "*" * 2 donne "**" et "*" * 0 donne le texte vide. Assemble les lignes avec "\\n".join(lignes). print affiche alors le diagramme, tandis que la fonction peut renvoyer le texte pour le tester.',
    ),
    LessonSection(
      'Erreur fréquente',
      'Avec bisect_left, dix minutes rejoindraient la tranche 00-09. Essaie les deux versions sur 9, 10, 19 et 20. Vérifie aussi la plage avant le classement. Sans cette garde, trente minutes aboutiraient dans la dernière tranche.',
    ),
    LessonSection(
      'Lire et vérifier les barres',
      'Pour [14, 3, 28, 16], tu dois lire 1, 2 et 1. Leur somme vaut 4, le nombre de personnes. Sur une petite série, compte aussi les étoiles à la main. Pour une file très longue, une étoile par personne dépasserait la largeur de l’écran.',
    ),
  ],
  question:
      'Deux attentes de 10 minutes et une de 20 minutes sont relevées. Quels effectifs doit-on lire de haut en bas ?',
  answers: ['2, 1, 0', '0, 2, 1', '0, 1, 1'],
  correct: 1,
  explanation:
      'Les deux attentes de dix minutes vont dans 10-19. La dernière commence la tranche 20-29. La première ligne reste visible avec zéro personne et la somme des effectifs vaut trois.',
  task:
      'Écris tracer_attentes(durees) pour une petite liste de minutes entières de 0 à 29. Lève TypeError pour tout type autre que int, y compris bool, et ValueError hors plage. Classe les durées avec bisect_right et les seuils [10, 20]. Renvoie trois lignes 00-09, 10-19 et 20-29, sans saut de ligne final. Suis le modèle « 10-19 min |** (2) ». Garde « | (0) » si la barre est vide. Affiche le résultat avec print.',
  solution: r'''from bisect import bisect_right

def tracer_attentes(durees):
    seuils = [10, 20]
    effectifs = [0, 0, 0]
    for minutes in durees:
        if type(minutes) is not int:
            raise TypeError("minutes entières attendues")
        if not 0 <= minutes < 30:
            raise ValueError("durée hors de la plage 0 à 29")
        indice = bisect_right(seuils, minutes)
        effectifs[indice] += 1

    lignes = []
    for tranche, nombre in zip(["00-09", "10-19", "20-29"], effectifs, strict=True):
        barre = "*" * nombre
        lignes.append(f"{tranche} min |{barre} ({nombre})")
    return "\n".join(lignes)

print(tracer_attentes([14, 3, 28, 16]))''',
  challenge: CodeChallenge(
    language: 'Python',
    starter: r'''from bisect import bisect_right

def tracer_attentes(durees):
    seuils = [10, 20]
    effectifs = [0, 0, 0]
    # Vérifie chaque durée, classe-la, puis construis les trois lignes.
    return ""

print(tracer_attentes([14, 3, 28, 16]))''',
    hint:
        'La valeur de bisect_right(seuils, 10) sert directement d’indice dans effectifs. Dessine seulement après avoir fini de compter.',
    review:
        'Les critères repèrent des constructions dans ton code. Exécute les appels pour vérifier les bornes et le texte. Dans les résultats attendus, \\n représente un passage à la ligne.',
    checks: [
      CodeCheck(
        'La durée est classée avec bisect_right',
        r'\bbisect_right\s*\(',
      ),
      CodeCheck('Un type incorrect est refusé', r'\braise\s+TypeError\b'),
      CodeCheck('Une durée hors plage est refusée', r'\braise\s+ValueError\b'),
      CodeCheck('Les lignes sont assemblées avec join', r'\.join\s*\('),
    ],
    examples: [
      CodeExample(
        'tracer_attentes([14, 3, 28, 16])',
        r"'00-09 min |* (1)\n10-19 min |** (2)\n20-29 min |* (1)'",
      ),
      CodeExample(
        'tracer_attentes([0, 9, 10, 19, 20, 29])',
        r"'00-09 min |** (2)\n10-19 min |** (2)\n20-29 min |** (2)'",
      ),
      CodeExample(
        'tracer_attentes([])',
        r"'00-09 min | (0)\n10-19 min | (0)\n20-29 min | (0)'",
      ),
      CodeExample('tracer_attentes([3, 30])', 'ValueError'),
      CodeExample('tracer_attentes([-1])', 'ValueError'),
      CodeExample('tracer_attentes([True])', 'TypeError'),
    ],
  ),
  independentPractice:
      'Compare les files du matin [10, 10] et du soir [1, 19]. Présente les deux graphiques avec une légende commune. Recommence avec des tranches de cinq minutes et explique quelle différence devient visible. Conserve une tranche vide et vérifie chaque total.',
);

const _pythonMeasurementTolerance = Lesson(
  id: 'python-practice-measurement-tolerance',
  title: 'Comparer deux mesures, même près de zéro',
  chapter: '09 · Tests, outils et concurrence',
  codeLanguage: 'Python',
  estimatedMinutes: 25,
  requiresPractice: true,
  documentTopics: [
    'python-manual-a8b3481391ec6d62d89e',
    'python-manual-ddc946f59c4c97a24d22',
  ],
  objectives: [
    'Expliquer pourquoi deux calculs proches peuvent échouer au test ==.',
    'Choisir une tolérance relative et une marge absolue dans la bonne unité.',
    'Distinguer un écart trop grand d’une mesure inutilisable.',
  ],
  body:
      'Un capteur de déplacement donne des mesures en millimètres. Deux lectures peuvent différer un peu à cause de la précision de l’instrument. Le calcul lui-même peut aussi introduire un petit écart. Un float stocke une approximation binaire de nombreux nombres décimaux, dont 0.1.\n\n'
      'Le test == demande une égalité exacte. Pour décider si les deux lectures sont assez proches, fixe d’abord la marge acceptable avec la personne qui utilise le capteur. Ici, on accepte le plus grand des deux écarts suivants, 0,05 mm ou 1 % de la plus grande des deux valeurs absolues.',
  example: r'''import math

total = 0.1 + 0.2
print(total)
print(total == 0.3)
print(math.isclose(total, 0.3, rel_tol=0.0, abs_tol=0.000001))''',
  sections: [
    LessonSection(
      'Calculer la marge avant de tester',
      'Exécute l’exemple avec Python 3 et son module standard math. Pour le capteur, écris rel_tol=0.01 et abs_tol=0.05. Avec 100 et 101 mm, la partie relative vaut 1,01 mm. Elle dépasse 0,05 mm. L’écart de 1 mm est donc accepté. math.isclose inclut la borne et donne le même verdict si tu inverses les lectures.',
    ),
    LessonSection(
      'La frontière de zéro',
      'Entre 0 et 0,05 mm, le centième de la plus grande amplitude vaut seulement 0,0005 mm. La marge absolue autorise exactement 0,05 mm. Essaie ensuite 0,051 mm. Si tu retires abs_tol, toute lecture non nulle échoue face à zéro avec cette tolérance relative.',
    ),
    LessonSection(
      'Erreur fréquente',
      'Une même valeur infinie comparée à elle-même passe math.isclose. Le capteur ne peut pourtant pas mesurer un déplacement infini. math.isfinite écarte les deux infinis et NaN, le marqueur d’un résultat numérique indéfini. Traite ces données comme des erreurs avant la comparaison. Arrondir l’affichage masquerait certains écarts.',
    ),
  ],
  question:
      'Pour 0,0 mm et 0,04 mm, quel calcul explique le verdict avec les marges du capteur ?',
  answers: [
    '1 % de 0,04 donne 0,04 mm, donc la partie relative suffit.',
    'Il faut respecter les deux marges à la fois, donc le test échoue.',
    '0,04 mm est inférieur à la marge absolue de 0,05 mm, donc le test réussit.',
  ],
  correct: 2,
  explanation:
      'Un centième de 0,04 vaut 0,0004. math.isclose retient la plus grande marge, ici 0,05 mm. L’écart de 0,04 mm est assez petit.',
  task:
      'Le pilote fournit toujours des float, même pour zéro (0.0). Écris mesures_proches(a, b). Lève TypeError si une lecture a un autre type, puis ValueError pour un float non fini. Renvoie le booléen de math.isclose avec 1 % de marge relative et 0,05 mm de marge absolue. Affiche le verdict et vérifie les deux côtés de la borne près de zéro.',
  solution: r'''import math

def mesures_proches(a, b):
    if type(a) is not float or type(b) is not float:
        raise TypeError("deux lectures float attendues")
    if not math.isfinite(a) or not math.isfinite(b):
        raise ValueError("lecture non finie")
    return math.isclose(a, b, rel_tol=0.01, abs_tol=0.05)

print(mesures_proches(100.0, 101.0))
print(mesures_proches(0.0, 0.05))
print(mesures_proches(0.0, 0.051))''',
  challenge: CodeChallenge(
    language: 'Python',
    starter: r'''import math

def mesures_proches(a, b):
    # Vérifie d’abord la forme et la validité des deux lectures.
    pass

print(mesures_proches(100.0, 101.0))
print(mesures_proches(0.0, 0.05))
print(mesures_proches(0.0, 0.051))''',
    hint:
        'Contrôle les types avant d’appeler isfinite. Un résultat False de la comparaison désigne deux lectures valides trop éloignées.',
    review:
        'La vérification guidée repère les appels et les paramètres. Exécute aussi les cas avec les lectures inversées et justifie le verdict en millimètres.',
    checks: [
      CodeCheck(
        'Le type incorrect déclenche TypeError',
        r'\braise\s+TypeError\b',
      ),
      CodeCheck('La finitude est contrôlée', r'\bisfinite\s*\('),
      CodeCheck('Le résultat utilise isclose', r'\bisclose\s*\('),
      CodeCheck('La marge relative est explicite', r'\brel_tol\s*='),
      CodeCheck('La marge absolue est explicite', r'\babs_tol\s*='),
    ],
    examples: [
      CodeExample('mesures_proches(100.0, 101.0)', 'True'),
      CodeExample('mesures_proches(99.0, 100.0)', 'True'),
      CodeExample('mesures_proches(100.0, 99.0)', 'True'),
      CodeExample('mesures_proches(0.0, 0.05)', 'True'),
      CodeExample('mesures_proches(0.0, 0.051)', 'False'),
      CodeExample('mesures_proches(100.0, 102.0)', 'False'),
      CodeExample('mesures_proches(float("inf"), float("inf"))', 'ValueError'),
      CodeExample('mesures_proches(1.0, float("nan"))', 'ValueError'),
      CodeExample('mesures_proches(True, 1.0)', 'TypeError'),
    ],
  ),
  independentPractice:
      'Un autre appareil exporte les mêmes déplacements en centimètres. Adapte les marges et construis une table de couples en millimètres et en centimètres, avec une lecture négative, un zéro et un écart trop grand. Vérifie que le changement d’unité conserve chaque décision et explique quelle marge a changé.',
);

const _javascriptMissingSlots = Lesson(
  id: 'javascript-practice-missing-slots',
  title: 'Retrouver les relevés manquants dans un tableau creux',
  chapter: '04 · Objets, références et collections',
  codeLanguage: 'JavaScript',
  estimatedMinutes: 25,
  requiresPractice: true,
  documentTopics: [
    'mdn-js-guide-a20d1df86d92933b697f',
    'mdn-js-guide-fdf48ea05c4b3ddedea8',
    'mdn-js-guide-5c46cbefc6d786c6edbf',
    'mdn-js-guide-8d48084df25e991fce5f',
    'mdn-js-guide-a2570dee7c34e0aed124',
    'mdn-js-guide-c9764895d861388412dd',
  ],
  objectives: [
    'Distinguer une case absente, une case contenant undefined et une température de zéro degré.',
    'Montrer pourquoi every peut réussir malgré une mesure manquante.',
    'Repérer les indices absents sans modifier le tableau.',
  ],
  body:
      'Une station relève la température chaque heure. À minuit, elle écrit dans la case 0. À deux heures, elle écrit dans la case 2. Si le relevé d’une heure manque, le tableau a une longueur de trois mais seulement deux mesures. Un tableau avec des emplacements sans valeur affectée est dit creux.\n\n'
      'Dans [4, , 0], les deux virgules laissent la case 1 absente. Dans [4, undefined, 0], la case 1 existe et contient explicitement undefined. Sur ces deux tableaux ordinaires, une simple lecture donne undefined à cet indice. Object.hasOwn(tableau, 1) permet de savoir si le tableau possède lui-même cette case.',
  example: r'''const nuit = [4, , 0];
const erreur = [4, undefined, 0];
console.log(nuit.length);
console.log(nuit.every(Number.isFinite));
console.log(Object.hasOwn(nuit, 1));
console.log(Object.hasOwn(erreur, 1));''',
  sections: [
    LessonSection(
      'Une vérification qui passe à côté du trou',
      'Exécute l’exemple dans une console JavaScript compatible ES2022. Tu lis 3, true, false, true. Ici, every ne visite que 4 et 0. Ces deux nombres sont finis. Le résultat true ne garantit donc pas que chaque heure a été enregistrée. Remplace nuit par erreur dans l’appel à every et prédis la différence. Augmenter length à la main crée aussi des cases vides.',
    ),
    LessonSection(
      'Parcourir les heures attendues',
      'Dans for (let i = 0; i < releves.length; i += 1), i commence à zéro et augmente de un après chaque tour. Pour chaque indice, teste d’abord Object.hasOwn. Si la case manque, conserve son indice avec push. Sinon, vérifie la mesure avec Number.isFinite, qui refuse aussi les textes et undefined sans conversion.',
    ),
    LessonSection(
      'Erreur fréquente',
      'Avec if (!releves[i]), une température de 0 °C passerait pour une absence. Avec i in releves, une valeur héritée pourrait passer pour une mesure de la station. La règle porte uniquement sur les cases écrites dans le tableau lui-même.',
    ),
  ],
  question:
      'Après const t = [0] puis t.length = 3, quelles cases appartiennent directement au tableau parmi les indices 0, 1 et 2 ?',
  answers: [
    'Seulement la case 0',
    'Les trois cases, car length vaut 3',
    'Aucune, car la première température vaut zéro',
  ],
  correct: 0,
  explanation:
      'Augmenter length réserve deux emplacements sans leur affecter de valeur. La case 0 existe toujours avec le nombre zéro. Les indices à signaler sont donc 1 et 2.',
  task:
      'Écris heuresManquantes(releves). Exige un tableau avec Array.isArray. Parcours les indices de 0 à length exclu et renvoie, en ordre croissant, ceux pour lesquels Object.hasOwn vaut false. Lève TypeError si l’entrée n’est pas un tableau ou si une case présente contient autre chose qu’un nombre fini. Préserve le tableau et affiche les indices manquants.',
  solution: r'''function heuresManquantes(releves) {
  if (!Array.isArray(releves)) throw new TypeError("tableau attendu");
  const manquantes = [];
  for (let i = 0; i < releves.length; i += 1) {
    if (!Object.hasOwn(releves, i)) {
      manquantes.push(i);
    } else if (!Number.isFinite(releves[i])) {
      throw new TypeError("mesure invalide à l’heure " + i);
    }
  }
  return manquantes;
}

console.log(heuresManquantes([4, , 0, , -2]));''',
  challenge: CodeChallenge(
    language: 'JavaScript',
    starter: r'''function heuresManquantes(releves) {
  const manquantes = [];
  // Examine chaque indice, y compris ceux sans mesure.
  return manquantes;
}

console.log(heuresManquantes([4, , 0, , -2]));''',
    hint:
        'Teste la présence avant de lire la valeur. Le contrôle du nombre s’applique uniquement aux heures renseignées.',
    review:
        'Le contrôle guidé recherche les appels indiqués. Exécute les variantes avec zéro, une case absente et undefined. Compare ensuite la longueur et les cases du tableau avant et après.',
    checks: [
      CodeCheck('La forme du tableau est vérifiée', r'\bArray\.isArray\s*\('),
      CodeCheck('Les cases propres sont repérées', r'\bObject\.hasOwn\s*\('),
      CodeCheck(
        'Chaque mesure présente est contrôlée',
        r'\bNumber\.isFinite\s*\(',
      ),
      CodeCheck(
        'Une mesure invalide est signalée',
        r'\bthrow\s+new\s+TypeError\s*\(',
      ),
    ],
    examples: [
      CodeExample('heuresManquantes([4, , 0, , -2])', '[1,3]'),
      CodeExample('heuresManquantes([0])', '[]'),
      CodeExample('heuresManquantes([])', '[]'),
      CodeExample('heuresManquantes(new Array(3))', '[0,1,2]'),
      CodeExample('heuresManquantes([4, undefined, 0])', 'TypeError'),
      CodeExample('heuresManquantes([, Infinity])', 'TypeError'),
      CodeExample('heuresManquantes({length: 3})', 'TypeError'),
    ],
  ),
  independentPractice:
      'Deux stations ont enregistré la même nuit. Construis un rapport des heures où les deux ont une mesure, une seule en a une ou aucune n’en a. Refuse des durées différentes. Teste une absence commune et une mesure négative, puis montre que les trois compteurs couvrent exactement la nuit.',
);

const _typescriptPairedEvents = Lesson(
  id: 'typescript-practice-paired-events',
  title: 'Garder le bon type de valeur dans une file d’événements',
  chapter: '08 · Modules, classes et frontières d’application',
  codeLanguage: 'TypeScript',
  estimatedMinutes: 35,
  requiresPractice: true,
  documentTopics: [
    'typescript-handbook-1fd0da3fc4931857c26e',
    'typescript-handbook-04d3c6af259090f3b312',
    'typescript-handbook-775d4ab0de14ff967a47',
    'typescript-handbook-464342e76a2c413dd538',
  ],
  objectives: [
    'Repérer une association incohérente acceptée par deux unions indépendantes.',
    'Dériver une union de messages à partir d’une table de types.',
    'Séparer les erreurs de compilation des valeurs hors plage à l’exécution.',
  ],
  body:
      'Une radio garde les réglages à appliquer plus tard. Chaque message de la file voyage avec le nom du réglage et sa valeur. Le volume attend un nombre. Le mode muet attend un booléen. Comment garder ce lien quand on stocke les messages avant de les traiter ?\n\n'
      'Dans l’exemple, keyof Reglages donne « volume » ou « muet ». Reglages[keyof Reglages] donne number ou boolean. Les deux choix sont indépendants. Le compilateur accepte donc un volume égal à true. Essaie le programme pour observer cette erreur de conception.',
  example: r'''type Reglages = { volume: number; muet: boolean };
type MessageLarge = {
  type: keyof Reglages;
  valeur: Reglages[keyof Reglages];
};
const incoherent: MessageLarge = { type: "volume", valeur: true };
console.log(incoherent.type, incoherent.valeur);''',
  sections: [
    LessonSection(
      'Former chaque couple avant de les réunir',
      'Construis un type ParNom qui parcourt les clés avec [K in keyof Reglages]. Pour chaque K, forme un objet { type: K; valeur: Reglages[K] }. Quand K vaut « volume », la valeur est forcément un nombre. Quand K vaut « muet », elle est forcément un booléen. Cette table existe uniquement pendant la vérification des types.',
    ),
    LessonSection(
      'Lire toute la table des variantes',
      'ParNom[keyof ParNom] réunit les deux objets possibles en une union. Donne-lui le nom MessageRadio. Dans la fonction, teste message.type. TypeScript reconnaît la variante et sait alors quelle opération convient à message.valeur. Un tableau MessageRadio[] peut accueillir les deux réglages, chacun avec sa propre valeur.',
    ),
    LessonSection(
      'Vérifier sur ordinateur',
      'Place la solution seule dans radio.ts. Avec le compilateur TypeScript et Node.js disponibles dans le terminal, lance la première commande. Si elle réussit, lance la seconde. Dans une copie, ajoute ensuite annoncer({ type: "volume", valeur: true }) et relance seulement la compilation. Tu dois obtenir un diagnostic. Retire cette ligne avant de poursuivre.',
      code:
          'tsc --strict --noUncheckedIndexedAccess --exactOptionalPropertyTypes --target ES2022 --noEmitOnError radio.ts\nnode radio.js',
    ),
    LessonSection(
      'Erreur fréquente',
      'Le type number accepte aussi 101 et 2.5. Pour un volume entier de 0 à 100, le programme doit contrôler Number.isInteger et les deux bornes. Ce traitement suppose des messages internes déjà typés. Un message lu dans un fichier demande une validation séparée avant son entrée dans la file.',
    ),
  ],
  question:
      'Pourquoi { type: "muet", valeur: 5 } est-il accepté par MessageLarge et refusé par MessageRadio ?',
  answers: [
    'Le type number change de sens dans une file.',
    'MessageRadio réunit des couples déjà formés et la variante muet exige un booléen.',
    'Le compilateur exécute le contrôle de volume avant de choisir le type.',
  ],
  correct: 1,
  explanation:
      'MessageLarge autorise séparément le nom muet et le nombre 5. Dans MessageRadio, la seule variante qui accepte muet contient une valeur de type boolean. Le couple est donc rejeté pendant la vérification des types.',
  task:
      'À partir de Reglages, dérive ParNom puis MessageRadio avec un type mappé et un accès indexé. Écris annoncer(message: MessageRadio): string. Pour muet, renvoie « Silence » ou « Son rétabli ». Pour volume, exige un entier de 0 à 100 inclus, sinon lève RangeError. Renvoie par exemple « Volume 30 % ». Parcours une file contenant les deux variantes et affiche les annonces.',
  solution: r'''type Reglages = { volume: number; muet: boolean };
type ParNom = {
  [K in keyof Reglages]: { type: K; valeur: Reglages[K] };
};
type MessageRadio = ParNom[keyof ParNom];

function annoncer(message: MessageRadio): string {
  if (message.type === "muet") {
    return message.valeur ? "Silence" : "Son rétabli";
  }
  const volume = message.valeur;
  if (!Number.isInteger(volume) || volume < 0 || volume > 100) {
    throw new RangeError("volume entier de 0 à 100 attendu");
  }
  return `Volume ${volume} %`;
}

const fileRadio: MessageRadio[] = [
  { type: "volume", valeur: 30 },
  { type: "muet", valeur: true }
];
for (const message of fileRadio) console.log(annoncer(message));''',
  typeChecks:
      r'''const retour: string = annoncer({ type: "muet", valeur: false });
// @ts-expect-error Le volume ne reçoit pas de booléen.
annoncer({ type: "volume", valeur: true });
// @ts-expect-error Le mode muet ne reçoit pas de nombre.
annoncer({ type: "muet", valeur: 5 });
declare const nomIndecis: keyof Reglages;
// @ts-expect-error Un nom encore indéterminé ne garantit pas le couple.
annoncer({ type: nomIndecis, valeur: 42 });''',
  challenge: CodeChallenge(
    language: 'TypeScript',
    starter: r'''type Reglages = { volume: number; muet: boolean };
// Remplace le type trop large par ParNom puis son union de valeurs.
type MessageRadio = { type: keyof Reglages; valeur: Reglages[keyof Reglages] };

function annoncer(message: MessageRadio): string {
  return "À compléter";
}

const fileRadio: MessageRadio[] = [
  { type: "volume", valeur: 30 },
  { type: "muet", valeur: true }
];
for (const message of fileRadio) console.log(annoncer(message));''',
    hint:
        'Dans ParNom, le même K détermine le nom du réglage et le type de la valeur. L’accès qui réunit les variantes vient ensuite.',
    review:
        'Les motifs repèrent les constructions demandées. Vérifie les couples avec le compilateur strict puis exécute le programme pour tester les bornes. Une console qui retire les annotations ne fournit pas les diagnostics du compilateur.',
    checks: [
      CodeCheck(
        'Les clés de Reglages sont parcourues',
        r'\[\s*\w+\s+in\s+keyof\s+Reglages\s*\]',
      ),
      CodeCheck(
        'Les variantes de ParNom sont réunies',
        r'ParNom\s*\[\s*keyof\s+(ParNom|Reglages)\s*\]',
      ),
      CodeCheck(
        'Le volume est testé comme entier',
        r'\bNumber\.isInteger\s*\(',
      ),
      CodeCheck(
        'La plage est défendue par RangeError',
        r'\bthrow\s+new\s+RangeError\s*\(',
      ),
    ],
    examples: [
      CodeExample('annoncer({type:"volume", valeur:30})', '"Volume 30 %"'),
      CodeExample('annoncer({type:"muet", valeur:true})', '"Silence"'),
      CodeExample('annoncer({type:"muet", valeur:false})', '"Son rétabli"'),
      CodeExample('annoncer({type:"volume", valeur:0})', '"Volume 0 %"'),
      CodeExample('annoncer({type:"volume", valeur:100})', '"Volume 100 %"'),
      CodeExample('annoncer({type:"volume", valeur:-1})', 'RangeError'),
      CodeExample('annoncer({type:"volume", valeur:101})', 'RangeError'),
      CodeExample('annoncer({type:"volume", valeur:2.5})', 'RangeError'),
    ],
  ),
  independentPractice:
      'Ajoute un réglage station qui attend un nom de radio. Observe le diagnostic produit dans la fonction avant de la corriger. Fais refuser un nom vide à l’exécution. Conserve un appel refusé par le compilateur, puis exécute une file mélangeant les trois réglages et vérifie l’ordre des annonces.',
);
