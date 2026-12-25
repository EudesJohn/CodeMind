part of 'catalog.dart';

// These offline milestones teach learners to write complete fragments and
// inspect a rubric. They are intentionally not presented as language runtimes.
const pythonPracticeLessons = <Lesson>[
  Lesson.quiz(
    'py-function',
    'Définir et tester une fonction',
    'Une fonction est un contrat : elle reçoit des paramètres et calcule un résultat. `return` rend ce résultat à l’appelant ; `print` ne le remplace pas. Avec `def double(n):`, n est local à l’appel. Une fonction courte se teste sur plusieurs entrées, y compris zéro et les nombres négatifs. Entraîne-toi à suivre la valeur du paramètre jusqu’à l’expression retournée avant d’exécuter mentalement un appel.',
    'def double(n):\n    return n * 2\n\nresultat = double(6)  # 12',
    'Quelle valeur produit double(6) ?',
    ['8', '12', '66'],
    1,
    'n reçoit 6 et l’opérateur * multiplie par deux. La fonction renvoie 12 ; elle ne l’affiche pas par elle-même.',
    task:
        'Écris double(n) qui renvoie exactement deux fois n. N’affiche pas le résultat dans la fonction ; l’appelant doit pouvoir le réutiliser.',
    starter: 'def double(n):\n    # Renvoie un résultat calculé\n    pass\n',
    solution: 'def double(n):\n    return n * 2',
    challenge: CodeChallenge(
      language: 'Python',
      starter: 'def double(n):\n    # Renvoie un résultat calculé\n    pass\n',
      hint: 'Retourne n multiplié par 2. Utilise return, pas print.',
      review:
          'Le contrat doit fonctionner pour plusieurs valeurs : double(0) vaut 0, double(6) vaut 12 et double(-3) vaut -6. Le correcteur est structurel : teste vraiment ces appels dans Python pour confirmer les résultats.',
      examples: [
        CodeExample('double(0)', '0'),
        CodeExample('double(6)', '12'),
        CodeExample('double(-3)', '-6'),
      ],
      checks: [
        CodeCheck(
          'Une fonction double reçoit n',
          r'def\s+double\s*\(\s*n\s*\)\s*:',
        ),
        CodeCheck(
          'La fonction renvoie le double de n',
          r'def\s+double\s*\(\s*n\s*\)[\s\S]*return\s+n\s*\*\s*2',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-variables',
    'Variables, types et affichage',
    'Une variable est un nom qui référence une valeur. En Python, `points = 7` lie le nom points à un entier ; `print(points)` affiche sa valeur. Le type dépend de la valeur : 7 est un entier, 7.0 un flottant et "7" une chaîne. `input()` renvoie toujours du texte : convertis explicitement avec `int()` ou `float()` avant un calcul. Les noms décrivent le rôle des données (`prix_unitaire` plutôt que `x`) et les chaînes formatées rendent les résultats lisibles.',
    'nom = "Ada"\nannee = 2026\nprint(f"{nom} apprend Python en {annee}.")',
    'Quel est le type renvoyé par input("Âge : ") ?',
    ['int', 'str', 'bool'],
    1,
    'input renvoie une chaîne, même si la personne tape des chiffres. Convertis-la, par exemple avec int(input("Âge : ")).',
    task:
        'Écris un mini calculateur de facture : garde un prix et une quantité dans des variables, calcule le total, puis affiche une phrase claire avec une f-string. Nomme les données et n’écris pas le total en dur.',
    starter: '# Ton code ici\n',
    solution:
        'prix_unitaire = 12.5\nquantite = 3\ntotal = prix_unitaire * quantite\nprint(f"Total : {total:.2f} €")',
    challenge: CodeChallenge(
      language: 'Python',
      starter: '# Ton code ici\n',
      hint:
          'Crée deux variables avec des noms explicites, calcule dans une troisième variable, puis utilise une f-string avec le résultat.',
      review:
          'Le calcul dépend des variables : changer le prix ou la quantité change le total. Le format .2f montre deux décimales. La vérification de cette étape porte sur les constructions demandées ; elle ne lance pas Python.',
      examples: [
        CodeExample('prix=12.5, quantite=3', '37.50 €'),
        CodeExample('prix=0, quantite=4', '0.00 €'),
        CodeExample('prix=2.25, quantite=4', '9.00 €'),
      ],
      checks: [
        CodeCheck(
          'Une variable prix_unitaire est définie',
          r'^\s*prix_unitaire\s*=',
        ),
        CodeCheck('Une variable quantite est définie', r'^\s*quantite\s*='),
        CodeCheck(
          'Le total est calculé à partir des deux variables',
          r'^\s*total\s*=.*prix_unitaire.*\*.*quantite',
        ),
        CodeCheck(
          'Le résultat est affiché avec une f-string',
          r'''print\s*\(\s*f["']''',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-conditions',
    'Conditions et décisions',
    'Une condition choisit un chemin. `if`, `elif` et `else` alignés sur la même colonne forment les branches ; leur contenu est indenté de quatre espaces par convention. `==` compare deux valeurs, tandis que `=` affecte une valeur. Les comparaisons produisent un booléen. `and`, `or` et `not` composent des conditions : préfère des conditions simples, dans un ordre qui rend chaque cas explicite. Pense toujours au cas limite et au cas qui ne correspond à aucune branche.',
    'temperature = 18\nif temperature < 10:\n    conseil = "Manteau"\nelif temperature < 20:\n    conseil = "Veste"\nelse:\n    conseil = "T-shirt"',
    'Quel opérateur sert à comparer si deux valeurs sont égales ?',
    ['=', '==', '=>'],
    1,
    '== compare. = affecte une valeur à un nom. Dans un if, une indentation cohérente délimite le bloc exécuté.',
    task:
        'Écris une fonction qui classe une note entière sur 100 : "insuffisant" sous 50, "passable" de 50 à 69, "bien" de 70 à 84, "très bien" dès 85. Traite aussi explicitement une note hors de l’intervalle 0–100.',
    starter: 'def mention(note):\n    # Remplace ce commentaire\n    pass\n',
    solution:
        'def mention(note):\n    if not 0 <= note <= 100:\n        return "note invalide"\n    if note < 50:\n        return "insuffisant"\n    if note < 70:\n        return "passable"\n    if note < 85:\n        return "bien"\n    return "très bien"',
    challenge: CodeChallenge(
      language: 'Python',
      starter: 'def mention(note):\n    # Remplace ce commentaire\n    pass\n',
      hint:
          'Vérifie d’abord le domaine valide. Ensuite, teste les seuils dans l’ordre croissant et renvoie une chaîne pour chaque branche.',
      review:
          'Les seuils s’excluent mutuellement grâce aux retours successifs. Tester 49/50, 69/70, 84/85 et les bornes 0/100 révèle les erreurs de frontière. Le correcteur ne lance pas le code : il vérifie les branches et les seuils écrits.',
      examples: [
        CodeExample('mention(49), mention(50)', 'insuffisant, passable'),
        CodeExample('mention(84), mention(85)', 'bien, très bien'),
        CodeExample(
          'mention(-1), mention(101)',
          'note invalide, note invalide',
        ),
      ],
      checks: [
        CodeCheck(
          'Une fonction mention(note) est définie',
          r'def\s+mention\s*\(\s*note\s*\)\s*:',
        ),
        CodeCheck(
          'Le domaine 0–100 est vérifié',
          r'0\s*<=\s*note\s*<=\s*100|note\s*<\s*0|note\s*>\s*100',
        ),
        CodeCheck(
          'Les seuils 50, 70 et 85 sont présents',
          r'note\s*<\s*50[\s\S]*note\s*<\s*70[\s\S]*note\s*<\s*85|note\s*<\s*85[\s\S]*note\s*<\s*70[\s\S]*note\s*<\s*50',
        ),
        CodeCheck(
          'La fonction renvoie un résultat pour chaque cas',
          r'return\s+',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-loops',
    'Boucles : parcourir sans se tromper',
    '`for` parcourt une séquence et `range(debut, fin)` s’arrête avant fin. Ainsi `range(1, 4)` produit 1, 2 et 3. Une boucle `while` continue tant que sa condition est vraie ; il faut faire évoluer son état pour éviter une boucle infinie. Les accumulateurs (`total += valeur`) mémorisent un résultat. Vérifie le cas d’une séquence vide et évite de modifier une collection pendant qu’on la parcourt.',
    'total = 0\nfor nombre in range(1, 4):\n    total += nombre\n# total vaut 6',
    'Quelles valeurs produit range(2, 5) ?',
    ['2, 3, 4', '2, 3, 4, 5', '0, 1, 2, 3, 4'],
    0,
    'Le début est inclus et la fin exclue : range(2, 5) produit 2, 3 et 4.',
    task:
        'Écris une fonction somme_pairs(nombres) qui renvoie la somme des nombres pairs. Construis le total avec une boucle, ignore les impairs, et laisse le total à zéro pour une liste vide.',
    starter:
        'def somme_pairs(nombres):\n    total = 0\n    # Parcours nombres et complète le calcul\n    return total\n',
    solution:
        'def somme_pairs(nombres):\n    total = 0\n    for nombre in nombres:\n        if nombre % 2 == 0:\n            total += nombre\n    return total',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def somme_pairs(nombres):\n    total = 0\n    # Parcours nombres et complète le calcul\n    return total\n',
      hint:
          'Parcours chaque nombre, teste le reste de la division par 2, puis ajoute uniquement les pairs à total.',
      review:
          'Une boucle sur une liste vide n’effectue aucune itération : le résultat initial 0 est donc correct. `% 2 == 0` identifie les pairs. Le contrôle vérifie le squelette et la logique écrite, sans exécuter la fonction.',
      examples: [
        CodeExample('somme_pairs([2, 3, 4])', '6'),
        CodeExample('somme_pairs([])', '0'),
        CodeExample('somme_pairs([-4, 3, 6])', '2'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit la liste nombres',
          r'def\s+somme_pairs\s*\(\s*nombres\s*\)\s*:',
        ),
        CodeCheck(
          'Une boucle parcourt les éléments',
          r'for\s+\w+\s+in\s+nombres\s*:',
        ),
        CodeCheck(
          'Le reste modulo 2 distingue les pairs',
          r'%\s*2\s*==\s*0|%\s*2\s*!=\s*1',
        ),
        CodeCheck(
          'Les valeurs retenues alimentent total et la fonction le renvoie',
          r'total\s*\+=|total\s*=\s*total\s*\+[\s\S]*return\s+total',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-functions',
    'Fonctions : découper et réutiliser',
    'Une fonction nommée regroupe une responsabilité. Les paramètres sont les entrées ; `return` rend un résultat à l’appelant, alors que `print` ne fait qu’afficher. Choisis un nom qui décrit l’action, garde une fonction courte et traite ses entrées. Les valeurs par défaut doivent être immuables ou utilisées avec précaution : une liste par défaut est partagée entre les appels. Une docstring décrit le contrat attendu.',
    'def prix_ttc(prix_ht, taux=0.2):\n    """Calcule le prix après application du taux."""\n    return prix_ht * (1 + taux)\n\nprint(prix_ttc(10))',
    'Quelle est la différence essentielle entre print(x) et return x dans une fonction ?',
    [
      'Ils sont toujours identiques',
      'return fournit une valeur à l’appelant',
      'print modifie le type de x',
    ],
    1,
    'return termine la fonction et transmet une valeur à l’appelant ; print produit un affichage, mais ne remplace pas la valeur renvoyée.',
    task:
        'Écris convertir_temperature(valeur, unite) pour convertir C vers F ou F vers C. Utilise les formules correctes, refuse une unité inconnue avec ValueError et renvoie un nombre plutôt qu’une phrase affichée.',
    starter:
        'def convertir_temperature(valeur, unite):\n    # Ajoute les deux conversions et le cas invalide\n    pass\n',
    solution:
        'def convertir_temperature(valeur, unite):\n    if unite == "C":\n        return valeur * 9 / 5 + 32\n    if unite == "F":\n        return (valeur - 32) * 5 / 9\n    raise ValueError("Unité attendue : C ou F")',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def convertir_temperature(valeur, unite):\n    # Ajoute les deux conversions et le cas invalide\n    pass\n',
      hint:
          'Sépare les branches sur unite. Pour F vers C, soustrais 32 avant de multiplier par 5/9. Toute autre unité doit déclencher une erreur.',
      review:
          'Une fonction se teste sur les deux directions et sur une unité invalide. La conversion ne doit pas arrondir prématurément : conserve le nombre puis laisse l’affichage décider du format.',
      examples: [
        CodeExample('convertir_temperature(0, "C")', '32'),
        CodeExample('convertir_temperature(32, "F")', '0'),
        CodeExample('convertir_temperature(20, "X")', 'ValueError'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit valeur et unite',
          r'def\s+convertir_temperature\s*\(\s*valeur\s*,\s*unite\s*\)\s*:',
        ),
        CodeCheck(
          'La conversion Celsius vers Fahrenheit utilise 9/5 et 32',
          r'''unite\s*==\s*["']C["'][\s\S]*9\s*/\s*5[\s\S]*32''',
        ),
        CodeCheck(
          'La conversion Fahrenheit vers Celsius utilise 32 et 5/9',
          r'''unite\s*==\s*["']F["'][\s\S]*32[\s\S]*5\s*/\s*9''',
        ),
        CodeCheck(
          'Une unité non prise en charge déclenche ValueError',
          r'raise\s+ValueError',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-collections',
    'Listes et dictionnaires',
    'Une liste conserve un ordre et accepte les doublons ; son premier indice est zéro. Un dictionnaire associe des clés uniques à des valeurs et permet de représenter un objet métier. `in` teste l’appartenance à une liste ou la présence d’une clé. `.get(cle, defaut)` permet une lecture sûre. Pour transformer des données, commence par une boucle lisible avant de choisir une compréhension : la clarté prime sur la concision.',
    'profil = {"nom": "Ada", "langages": ["Python", "SQL"]}\nprint(profil.get("ville", "inconnue"))',
    'Que renvoie profil.get("ville", "inconnue") si la clé est absente ?',
    ['None', 'inconnue', 'Une erreur obligatoire'],
    1,
    'get renvoie la valeur par défaut fournie quand la clé n’existe pas.',
    task:
        'Écris compter_mots(texte) qui renvoie un dictionnaire des fréquences des mots en minuscules. Ignore les espaces en trop, traite le texte vide et sépare les mots simplement avec split().',
    starter:
        'def compter_mots(texte):\n    frequences = {}\n    # Complète le comptage\n    return frequences\n',
    solution:
        'def compter_mots(texte):\n    frequences = {}\n    for mot in texte.lower().split():\n        frequences[mot] = frequences.get(mot, 0) + 1\n    return frequences',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def compter_mots(texte):\n    frequences = {}\n    # Complète le comptage\n    return frequences\n',
      hint:
          'Normalise d’abord la casse, découpe avec split, puis incrémente une valeur de dictionnaire en partant de zéro.',
      review:
          'split sans argument ignore les espaces répétés et renvoie une liste vide pour une chaîne vide. get(mot, 0) évite une branche spéciale pour le premier mot. Le contrôle n’exécute pas le programme.',
      examples: [
        CodeExample(
          'compter_mots("Code code libre")',
          '{"code": 2, "libre": 1}',
        ),
        CodeExample('compter_mots("  Ada   code  ")', '{"ada": 1, "code": 1}'),
        CodeExample('compter_mots("")', '{}'),
      ],
      checks: [
        CodeCheck(
          'La fonction retourne un dictionnaire de fréquences',
          r'def\s+compter_mots\s*\(\s*texte\s*\)[\s\S]*frequences\s*=\s*\{\}[\s\S]*return\s+frequences',
        ),
        CodeCheck(
          'Les mots sont normalisés et séparés',
          r'\.lower\s*\(\s*\)[\s\S]*\.split\s*\(',
        ),
        CodeCheck('Une boucle visite chaque mot', r'for\s+\w+\s+in\s+'),
        CodeCheck(
          'Le compteur est augmenté en conservant sa valeur précédente',
          r'frequences\s*\[[^\]]+\]\s*=.*frequences\.get\s*\(',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-errors',
    'Erreurs, validations et entrées',
    'Une exception indique qu’une opération n’a pas pu respecter son contrat. Valide les données au bord du programme : convertis les saisies, vérifie les domaines et signale clairement les erreurs. `try` entoure la petite opération susceptible d’échouer ; `except` traite uniquement les exceptions prévues. Évite `except:` nu, qui masque aussi les erreurs de programmation. Les messages d’erreur doivent aider à corriger l’entrée.',
    'try:\n    quantite = int(texte)\nexcept ValueError:\n    print("Entre un nombre entier.")',
    'Quelle exception correspond à int("abc") ?',
    ['KeyError', 'ValueError', 'IndexError'],
    1,
    'La chaîne n’a pas de représentation entière valide : int lève ValueError.',
    task:
        'Écris lire_entier(texte, minimum, maximum) : convertis le texte en entier, refuse une conversion invalide et refuse une valeur hors bornes. L’erreur doit expliquer le problème ; ne masque pas toutes les exceptions.',
    starter:
        'def lire_entier(texte, minimum, maximum):\n    # Valide la conversion puis les bornes\n    pass\n',
    solution:
        'def lire_entier(texte, minimum, maximum):\n    try:\n        valeur = int(texte)\n    except ValueError as erreur:\n        raise ValueError("Entre un nombre entier.") from erreur\n    if not minimum <= valeur <= maximum:\n        raise ValueError(f"La valeur doit être entre {minimum} et {maximum}.")\n    return valeur',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def lire_entier(texte, minimum, maximum):\n    # Valide la conversion puis les bornes\n    pass\n',
      hint:
          'Place seulement int(texte) dans try. Traite ValueError, puis vérifie les bornes et retourne la valeur validée.',
      review:
          'Séparer erreur de conversion et erreur de domaine rend l’échec explicite. Le message peut préciser les bornes ; une entrée valide doit être retournée, pas seulement affichée.',
      examples: [
        CodeExample('lire_entier("12", 0, 20)', '12'),
        CodeExample('lire_entier("abc", 0, 20)', 'ValueError'),
        CodeExample('lire_entier("21", 0, 20)', 'ValueError'),
      ],
      checks: [
        CodeCheck(
          'La fonction accepte texte et les deux bornes',
          r'def\s+lire_entier\s*\(\s*texte\s*,\s*minimum\s*,\s*maximum\s*\)',
        ),
        CodeCheck(
          'La conversion entière est protégée et ValueError est ciblée',
          r'try\s*:[\s\S]*int\s*\(\s*texte\s*\)[\s\S]*except\s+ValueError',
        ),
        CodeCheck(
          'La valeur est comparée aux bornes',
          r'minimum\s*<=\s*valeur\s*<=\s*maximum|valeur\s*<\s*minimum|valeur\s*>\s*maximum',
        ),
        CodeCheck('La valeur validée est renvoyée', r'return\s+valeur'),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-capstone',
    'Projet : carnet de dépenses',
    'Un petit projet devient fiable lorsqu’on sépare les responsabilités : valider une dépense, calculer un total, produire un résumé et vérifier des cas représentatifs. Un dictionnaire peut porter le montant, la catégorie et une description ; une liste conserve plusieurs dépenses. Teste les cas normal, vide, limite et invalide. Évite de mélanger saisie, calcul et affichage : des fonctions pures sont plus simples à comprendre et à tester.',
    'depenses = [\n    {"categorie": "repas", "montant": 12.5},\n    {"categorie": "transport", "montant": 3.0},\n]\ntotal = sum(item["montant"] for item in depenses)',
    'Quelle amélioration rend le calcul des dépenses le plus facile à tester ?',
    [
      'Mettre tout le programme dans une seule fonction',
      'Séparer calcul et saisie',
      'Remplacer les montants par du texte libre',
    ],
    1,
    'Une fonction de calcul qui reçoit des données et renvoie un résultat peut être vérifiée indépendamment des saisies et de l’affichage.',
    task:
        'Construis les fonctions valider_depense, total_par_categorie et resume. Une dépense doit avoir une catégorie non vide et un montant positif. Regroupe les montants par catégorie et traite une liste vide.',
    starter:
        'def valider_depense(depense):\n    # Vérifie catégorie et montant\n    pass\n\ndef total_par_categorie(depenses):\n    totaux = {}\n    # Regroupe les montants\n    return totaux\n\ndef resume(depenses):\n    # Compose un résumé à partir des fonctions précédentes\n    pass\n',
    solution:
        'def valider_depense(depense):\n    return bool(depense.get("categorie", "").strip()) and depense.get("montant", 0) > 0\n\ndef total_par_categorie(depenses):\n    totaux = {}\n    for depense in depenses:\n        if valider_depense(depense):\n            categorie = depense["categorie"].strip().lower()\n            totaux[categorie] = totaux.get(categorie, 0) + depense["montant"]\n    return totaux\n\ndef resume(depenses):\n    totaux = total_par_categorie(depenses)\n    return {"nombre": sum(totaux.values()), "categories": totaux, "total": sum(totaux.values())}',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def valider_depense(depense):\n    # Vérifie catégorie et montant\n    pass\n\ndef total_par_categorie(depenses):\n    totaux = {}\n    # Regroupe les montants\n    return totaux\n\ndef resume(depenses):\n    # Compose un résumé à partir des fonctions précédentes\n    pass\n',
      hint:
          'Commence par valider les deux champs. Normalise la catégorie avant de l’utiliser comme clé, puis accumule les montants avec get.',
      review:
          'Avant de considérer le projet prêt, vérifie séparément : montant positif, catégorie vide, deux dépenses de la même catégorie, catégories différentes et liste vide. Cette étape valide la présence des responsabilités, pas l’exécution du programme ni la maîtrise professionnelle.',
      examples: [
        CodeExample('[repas: 12, repas: 8]', '{"repas": 20}'),
        CodeExample(
          '[transport: 3, repas: 12]',
          '{"transport": 3, "repas": 12}',
        ),
        CodeExample('[]', '{"nombre": 0, "categories": {}, "total": 0}'),
      ],
      checks: [
        CodeCheck(
          'La validation vérifie la catégorie et le montant',
          r'def\s+valider_depense\s*\(\s*depense\s*\)[\s\S]*depense\.get\s*\([\s\S]*\)\s*and\s+depense\.get\s*\([\s\S]*>\s*0',
        ),
        CodeCheck(
          'Le regroupement est une fonction distincte',
          r'def\s+total_par_categorie\s*\(\s*depenses\s*\)',
        ),
        CodeCheck(
          'Les dépenses sont parcourues puis agrégées par catégorie',
          r'for\s+\w+\s+in\s+depenses[\s\S]*totaux\s*\[',
        ),
        CodeCheck(
          'Un résumé réutilise le calcul par catégorie',
          r'def\s+resume\s*\(\s*depenses\s*\)[\s\S]*total_par_categorie\s*\(',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-recursion',
    'Récursivité et cas de base',
    'Une fonction récursive appelle le même problème sur une entrée plus petite. Elle a besoin d’un cas de base qui arrête l’appel et d’un progrès vers ce cas ; sinon elle finit par épuiser la pile. La récursivité rend certains arbres et parcours élégants, mais une boucle peut être plus lisible et économiser la mémoire. En Python, la limite de récursion est volontairement finie : ne l’augmente pas pour cacher un cas d’arrêt absent.',
    'def somme(n):\n    if n <= 0:\n        return 0\n    return n + somme(n - 1)',
    'Quel est le rôle du cas de base dans une fonction récursive ?',
    [
      'Arrêter la chaîne d’appels',
      'Accélérer automatiquement toute fonction',
      'Remplacer les arguments',
    ],
    0,
    'Le cas de base donne un résultat sans appel récursif ; chaque autre cas doit se rapprocher de lui.',
    task:
        'Écris fibonacci(n) avec récursion : F(0)=0, F(1)=1, chaque autre valeur est la somme des deux précédentes. Refuse les indices négatifs et indique dans les limites que cette version simple est lente pour les grands n.',
    starter:
        'def fibonacci(n):\n    # Cas invalide, cas de base, puis appels réduits\n    pass\n',
    solution:
        'def fibonacci(n):\n    if n < 0:\n        raise ValueError("n doit être positif ou nul")\n    if n < 2:\n        return n\n    return fibonacci(n - 1) + fibonacci(n - 2)',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def fibonacci(n):\n    # Cas invalide, cas de base, puis appels réduits\n    pass\n',
      hint:
          'Refuse n négatif, retourne n pour 0 et 1, puis additionne deux appels sur des indices plus petits.',
      review:
          'Les cas 0 et 1 terminent l’appel ; n-1 et n-2 progressent vers ces cas. Cette définition naïve recalcule les mêmes valeurs : memoization ou une boucle sont préférables si n devient grand.',
      examples: [
        CodeExample('fibonacci(0), fibonacci(1)', '0, 1'),
        CodeExample('fibonacci(6)', '8'),
        CodeExample('fibonacci(-1)', 'ValueError'),
      ],
      checks: [
        CodeCheck(
          'La fonction fibonacci accepte n',
          r'def\s+fibonacci\s*\(\s*n\s*\)',
        ),
        CodeCheck(
          'Les indices négatifs sont refusés',
          r'n\s*<\s*0[\s\S]*raise\s+ValueError',
        ),
        CodeCheck(
          'Les deux premières valeurs sont des cas de base',
          r'n\s*<\s*2[\s\S]*return\s+n',
        ),
        CodeCheck(
          'La récurrence réduit ses deux appels',
          r'fibonacci\s*\(\s*n\s*-\s*1\s*\)[\s\S]*fibonacci\s*\(\s*n\s*-\s*2\s*\)',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-deep-json',
    'Modules, JSON et données externes',
    'Un module regroupe des fonctions et constantes réutilisables ; `if __name__ == "__main__":` sépare l’exécution directe de l’import. JSON transporte des valeurs simples, mais un document décodé reste une donnée non fiable : il faut vérifier sa forme et ses champs. Une erreur de syntaxe JSON doit être signalée, jamais remplacée silencieusement par une valeur inventée. Garde les fonctions de transformation séparées des entrées-sorties pour les tester.',
    'import json\n\nprofil = json.loads(\'{"nom": "Ada", "points": 7}\')\nif not isinstance(profil.get("points"), int):\n    raise ValueError("points invalide")',
    'Pourquoi valider le type après json.loads ?',
    [
      'Le JSON n’existe pas en Python',
      'Le document peut être syntaxiquement correct mais contraire au contrat attendu',
      'json.loads transforme tout en texte',
    ],
    1,
    'Le décodage vérifie la syntaxe JSON, pas les règles métier de l’application.',
    task:
        'Écris extraire_points(texte) : décode un objet JSON, exige un champ points qui soit un entier non négatif et retourne ce nombre. Traite une syntaxe incorrecte et une forme invalide sans inventer de valeur.',
    starter:
        'import json\n\ndef extraire_points(texte):\n    # Décode puis valide l’objet et le champ\n    pass\n',
    solution:
        'import json\n\ndef extraire_points(texte):\n    try:\n        profil = json.loads(texte)\n    except json.JSONDecodeError as erreur:\n        raise ValueError("JSON invalide") from erreur\n    if not isinstance(profil, dict):\n        raise ValueError("Un objet est attendu")\n    points = profil.get("points")\n    if not isinstance(points, int) or points < 0:\n        raise ValueError("points doit être un entier positif ou nul")\n    return points',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'import json\n\ndef extraire_points(texte):\n    # Décode puis valide l’objet et le champ\n    pass\n',
      hint:
          'Utilise json.loads dans try/except, vérifie ensuite isinstance(profil, dict), puis le champ et son domaine avant return.',
      review:
          'Syntaxe, forme de l’objet, type du champ et domaine sont quatre validations différentes. En Python, bool est une sous-classe de int : si le contrat interdit True/False, ajoute un test type(points) is int.',
      examples: [
        CodeExample('extraire_points("{\\"points\\": 7}")', '7'),
        CodeExample('extraire_points("[]")', 'ValueError'),
        CodeExample('extraire_points("JSON cassé")', 'ValueError'),
      ],
      checks: [
        CodeCheck(
          'La fonction extraire_points décode son texte',
          r'def\s+extraire_points\s*\(\s*texte\s*\)[\s\S]*json\.loads\s*\(\s*texte\s*\)',
        ),
        CodeCheck(
          'L’erreur JSON est traitée explicitement',
          r'except\s+json\.JSONDecodeError',
        ),
        CodeCheck(
          'La forme objet et le type du champ sont contrôlés',
          r'isinstance\s*\(\s*profil\s*,\s*dict\s*\)[\s\S]*isinstance\s*\(\s*points\s*,\s*int\s*\)',
        ),
        CodeCheck(
          'Les valeurs négatives sont refusées et les points retournés',
          r'points\s*<\s*0[\s\S]*return\s+points',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-comprehensions',
    'Compréhensions et tri explicite',
    'Une compréhension de liste produit une liste à partir d’un itérable et peut filtrer avec `if`. Elle convient à une transformation simple ; imbriquer plusieurs conditions dans une seule ligne rend souvent le code moins lisible qu’une boucle. `sorted` renvoie une nouvelle liste et laisse l’originale intacte ; `list.sort` modifie la liste en place. Une fonction `key` extrait la valeur de tri.',
    'nombres = [5, 2, 8, 1]\nimpairs_tries = sorted([n for n in nombres if n % 2 == 1])\n# [1, 5]',
    'Quelle différence importante existe entre sorted(valeurs) et valeurs.sort() ?',
    [
      'Les deux créent toujours une nouvelle liste',
      'sorted renvoie une nouvelle liste, sort modifie la liste',
      'sort fonctionne seulement sur des nombres',
    ],
    1,
    'sorted laisse la séquence initiale intacte et renvoie une nouvelle liste. sort trie la liste en place et renvoie None.',
    task:
        'Écris noms_tries(profils) : sélectionne les profils actifs avec un nom non vide, normalise leur nom pour la clé de tri et renvoie de nouveaux noms triés sans modifier la liste initiale.',
    starter:
        'def noms_tries(profils):\n    # Filtre, extrait puis trie sans mutation\n    pass\n',
    solution:
        'def noms_tries(profils):\n    noms = [profil["nom"].strip() for profil in profils if profil.get("actif") and profil.get("nom", "").strip()]\n    return sorted(noms, key=str.casefold)',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'def noms_tries(profils):\n    # Filtre, extrait puis trie sans mutation\n    pass\n',
      hint:
          'Crée d’abord une liste de noms non vides pour les profils actifs, puis renvoie sorted(..., key=str.casefold).',
      review:
          'Le filtre vérifie actif et nom non vide ; strip supprime les espaces de bord. sorted construit une nouvelle liste, et casefold trie sans distinguer les majuscules dans de nombreuses langues.',
      examples: [
        CodeExample('Ada actif, lin actif', '["Ada", "lin"]'),
        CodeExample('Profil inactif ou nom vide', 'Le profil est ignoré'),
        CodeExample('profils=[]', '[]'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit des profils',
          r'def\s+noms_tries\s*\(\s*profils\s*\)',
        ),
        CodeCheck(
          'Une compréhension vérifie l’activité',
          r'\[\s*profil\["nom"\][^\n]*for\s+profil\s+in\s+profils\s+if\s+profil\.get\s*\(',
        ),
        CodeCheck(
          'Le nom est nettoyé et sa valeur vide rejetée',
          r'\.strip\s*\(\s*\)[\s\S]*\.strip\s*\(\s*\)',
        ),
        CodeCheck(
          'sorted renvoie les noms avec une clé de tri',
          r'return\s+sorted\s*\(\s*noms\s*,\s*key\s*=',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'py-pathlib',
    'Fichiers, chemins et erreurs',
    '`pathlib.Path` représente un chemin sans concaténer les séparateurs manuellement. Un fichier peut manquer ou ne pas être lisible : décide clairement si l’application doit propager l’erreur ou la traiter. `with path.open(...)` ferme le fichier même si une erreur survient. Choisis un encodage explicite et ne construis pas un chemin de confiance à partir d’une saisie non validée. Ce cours pratique reste une simulation structurelle, sans accès au système de fichiers par le correcteur.',
    'from pathlib import Path\n\nchemin = Path("notes.txt")\nwith chemin.open(encoding="utf-8") as fichier:\n    lignes = fichier.readlines()',
    'Pourquoi utiliser with pour ouvrir un fichier ?',
    [
      'Pour fermer la ressource même si le bloc échoue',
      'Pour ignorer le contenu',
      'Pour transformer le fichier en module',
    ],
    0,
    'Le gestionnaire de contexte ferme le fichier lorsque le bloc se termine, y compris lors de la propagation d’une exception.',
    task:
        'Écris lire_lignes(chemin) qui ouvre un chemin avec UTF-8 et un gestionnaire de contexte, retire les espaces de bord de chaque ligne et ignore les lignes vides. Laisse les erreurs de fichier visibles à l’appelant.',
    starter:
        'from pathlib import Path\n\ndef lire_lignes(chemin):\n    # Lis avec with et filtre les lignes vides\n    pass\n',
    solution:
        'from pathlib import Path\n\ndef lire_lignes(chemin):\n    with Path(chemin).open(encoding="utf-8") as fichier:\n        return [ligne.strip() for ligne in fichier if ligne.strip()]',
    challenge: CodeChallenge(
      language: 'Python',
      starter:
          'from pathlib import Path\n\ndef lire_lignes(chemin):\n    # Lis avec with et filtre les lignes vides\n    pass\n',
      hint:
          'Convertis chemin en Path, utilise .open(encoding="utf-8") dans with et retourne une compréhension qui élimine les lignes vides après strip.',
      review:
          'with garantit la fermeture du fichier. L’encodage explicite évite de dépendre du poste. Propager FileNotFoundError permet au niveau appelant de décider d’un message ou d’une récupération appropriée.',
      examples: [
        CodeExample('Fichier: " Ada \\n\\n Lin "', '["Ada", "Lin"]'),
        CodeExample('Fichier vide', '[]'),
        CodeExample('Chemin absent', 'FileNotFoundError propagée'),
      ],
      checks: [
        CodeCheck(
          'La fonction ouvre un chemin avec Path',
          r'def\s+lire_lignes\s*\(\s*chemin\s*\)[\s\S]*Path\s*\(\s*chemin\s*\)',
        ),
        CodeCheck(
          'Le fichier est ouvert en UTF-8 avec un gestionnaire de contexte',
          r'''with\s+[^\n]*\.open\s*\([^\n]*encoding\s*=\s*["']utf-8["']\)[^\n]*as\s+fichier''',
        ),
        CodeCheck(
          'Les lignes sont nettoyées et les lignes vides filtrées',
          r'for\s+ligne\s+in\s+fichier\s+if\s+ligne\.strip\s*\(',
        ),
        CodeCheck(
          'Une liste de lignes est retournée',
          r'return\s+\[[^\]]+for\s+\w+\s+in\s+fichier',
        ),
      ],
    ),
  ),
];

const javascriptPracticeLessons = <Lesson>[
  Lesson.quiz(
    'js-deep-values',
    'Valeurs, variables et chaînes',
    '`const` crée une liaison qu’on ne peut pas réaffecter ; `let` sert lorsqu’une réaffectation est nécessaire. Préfère const par défaut. Une liaison const vers un objet n’empêche pas de modifier ses propriétés : elle empêche de remplacer la référence. `===` compare sans conversion implicite, contrairement à `==`. Les chaînes de gabarit avec accents graves interpolent une expression avec `\${...}`.',
    'const prenom = "Ada";\nlet points = 3;\npoints += 1;\nconsole.log(`\${prenom} a \${points} points.`);',
    'Quel opérateur compare deux valeurs sans conversion de type implicite ?',
    ['=', '==', '==='],
    2,
    '=== compare la valeur et le type. = affecte ; == peut convertir les types avant la comparaison.',
    task:
        'Écris totaliser(prix, quantite) : refuse une quantité négative, calcule le total sans coder le résultat en dur et renvoie une phrase utilisant une chaîne de gabarit. Garde les entrées comme paramètres.',
    starter:
        'function totaliser(prix, quantite) {\n  // Écris le calcul et la validation\n}\n',
    solution:
        'function totaliser(prix, quantite) {\n  if (quantite < 0) {\n    throw new RangeError("La quantité ne peut pas être négative.");\n  }\n  const total = prix * quantite;\n  return `Total : \${total.toFixed(2)} €`;\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function totaliser(prix, quantite) {\n  // Écris le calcul et la validation\n}\n',
      hint:
          'Valide quantite avant le calcul. Utilise const pour le résultat et renvoie une chaîne de gabarit avec \${total}.',
      review:
          'La fonction utilise ses arguments au lieu d’un résultat préfabriqué. Une erreur de domaine est rejetée explicitement ; toFixed(2) ne modifie que la présentation.',
      examples: [
        CodeExample('totaliser(8, 2)', 'Total : 16.00 €'),
        CodeExample('totaliser(0, 3)', 'Total : 0.00 €'),
        CodeExample('totaliser(8, -1)', 'RangeError'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit prix et quantite',
          r'function\s+totaliser\s*\(\s*prix\s*,\s*quantite\s*\)',
        ),
        CodeCheck(
          'Une quantité négative est refusée',
          r'quantite\s*<\s*0[\s\S]*throw\s+new\s+RangeError',
        ),
        CodeCheck(
          'Le total utilise prix multiplié par quantite',
          r'(?:const|let)\s+total\s*=\s*prix\s*\*\s*quantite',
        ),
        CodeCheck(
          'Une chaîne de gabarit renvoie le résultat calculé',
          r'return\s+`[^`]*\$\{\s*total',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-arrays',
    'Tableaux et transformation de données',
    'Les tableaux sont ordonnés et indexés à partir de zéro. `map` transforme chaque élément et renvoie un nouveau tableau ; `filter` conserve certains éléments ; `reduce` agrège. Choisis la méthode dont l’intention correspond à ton besoin, et évite les effets de bord cachés dans map. `find` renvoie le premier élément correspondant ou undefined : prévois l’absence de résultat.',
    'const prix = [3, 5, 8];\nconst avecTaxe = prix.map(montant => montant * 1.2);\nconst chers = avecTaxe.filter(montant => montant > 6);',
    'Quelle méthode crée un nouveau tableau en transformant chaque élément ?',
    ['filter', 'map', 'find'],
    1,
    'map produit un élément de sortie pour chaque élément d’entrée. filter ne garde que les éléments qui satisfont le prédicat.',
    task:
        'Écris moyenneDesNotes(notes) : ignore les notes invalides hors 0–100, renvoie null s’il ne reste aucune note et calcule la moyenne sans modifier le tableau initial.',
    starter:
        'function moyenneDesNotes(notes) {\n  // Valide, filtre et calcule\n}\n',
    solution:
        'function moyenneDesNotes(notes) {\n  const valides = notes.filter(note => Number.isFinite(note) && note >= 0 && note <= 100);\n  if (valides.length === 0) return null;\n  const total = valides.reduce((somme, note) => somme + note, 0);\n  return total / valides.length;\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function moyenneDesNotes(notes) {\n  // Valide, filtre et calcule\n}\n',
      hint:
          'Filtre d’abord les nombres finis du domaine, traite la liste valide vide, puis divise la somme par le nombre d’éléments.',
      review:
          'Le cas vide évite 0/0. filter et reduce ne mutent pas le tableau. Vérifie mentalement la liste vide, une note, plusieurs notes et une entrée hors domaine.',
      examples: [
        CodeExample('moyenneDesNotes([10, 20])', '15'),
        CodeExample('moyenneDesNotes([])', 'null'),
        CodeExample('moyenneDesNotes([-1, 120])', 'null'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit le tableau notes',
          r'function\s+moyenneDesNotes\s*\(\s*notes\s*\)',
        ),
        CodeCheck(
          'Les notes sont filtrées dans le domaine valide',
          r'filter\s*\([\s\S]*(?:Number\.isFinite|note\s*>=\s*0)[\s\S]*note\s*<=\s*100',
        ),
        CodeCheck(
          'Le cas sans notes valides renvoie null',
          r'length\s*===?\s*0[\s\S]*return\s+null',
        ),
        CodeCheck(
          'La somme est divisée par le nombre de notes',
          r'reduce\s*\([\s\S]*return\s+total\s*/\s*valides\.length',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-functions',
    'Fonctions, contrats et retours',
    'Une fonction transforme des entrées en résultat. `return` renvoie une valeur et termine son exécution. Une fonction fléchée convient aux expressions courtes ; les fonctions nommées facilitent la lecture et le débogage. Les paramètres par défaut s’appliquent à undefined, pas à null. Définis le comportement pour les entrées inhabituelles au lieu de supposer qu’elles ne surviendront jamais.',
    'function doubler(n) {\n  return n * 2;\n}\nconst triple = n => n * 3;',
    'Que vaut une fonction qui atteint la fin sans instruction return ?',
    ['null', 'undefined', '0'],
    1,
    'Sans return explicite, JavaScript renvoie undefined.',
    task:
        'Écris une fonction de validation d’adresse e-mail simple pour un formulaire : rejette les entrées non textuelles, retire les espaces externes et exige un texte avant et après @ avec un point dans la partie domaine. Explique cette limite : ce n’est pas une validation complète de toute la norme e-mail.',
    starter:
        'function emailSembleValide(valeur) {\n  // Vérifie le type, normalise et valide la forme attendue\n}\n',
    solution:
        'function emailSembleValide(valeur) {\n  if (typeof valeur !== "string") return false;\n  const email = valeur.trim();\n  const separateur = email.indexOf("@");\n  if (separateur <= 0 || separateur !== email.lastIndexOf("@")) return false;\n  const domaine = email.slice(separateur + 1);\n  return domaine.includes(".") && !domaine.startsWith(".") && !domaine.endsWith(".");\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function emailSembleValide(valeur) {\n  // Vérifie le type, normalise et valide la forme attendue\n}\n',
      hint:
          'Commence par typeof et trim. Vérifie qu’il y a un seul @, avec du texte de chaque côté, puis vérifie le domaine.',
      review:
          'Cette validation pédagogique détecte quelques erreurs usuelles, mais l’adresse réelle et son existence ne peuvent pas être établies par une regex seule. Un service de production doit aussi traiter confirmation et sécurité.',
      examples: [
        CodeExample('emailSembleValide("a@exemple.fr")', 'true'),
        CodeExample('emailSembleValide("@exemple.fr")', 'false'),
        CodeExample('emailSembleValide(null)', 'false'),
      ],
      checks: [
        CodeCheck(
          'La fonction vérifie le type de l’entrée',
          r'''function\s+emailSembleValide\s*\(\s*valeur\s*\)[\s\S]*typeof\s+valeur\s*!==?\s*["']string["']''',
        ),
        CodeCheck('Les espaces externes sont normalisés', r'\.trim\s*\('),
        CodeCheck(
          'La séparation @ et la partie domaine sont contrôlées',
          r'''indexOf\s*\(["']@["']\)[\s\S]*slice\s*\(''',
        ),
        CodeCheck(
          'Le domaine doit contenir un point',
          r'''domaine\.includes\s*\(["']\.["']\)''',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-objects',
    'Objets, propriétés et données fiables',
    'Un objet regroupe des propriétés liées ; un tableau d’objets représente souvent une collection d’enregistrements. Les propriétés absentes et les valeurs nulles sont distinctes. `?.` évite une lecture lorsque le récepteur est absent, `??` fournit un défaut seulement pour null ou undefined. À la frontière d’une application, valide les données : le fait qu’une propriété existe ne garantit ni son type ni sa valeur.',
    'const profil = { nom: "Ada", preferences: null };\nconst theme = profil.preferences?.theme ?? "clair";',
    'Quand l’opérateur ?? choisit-il son opérande de droite ?',
    [
      'Pour toute valeur fausse',
      'Seulement pour null ou undefined',
      'Seulement pour les chaînes',
    ],
    1,
    '?? ne remplace que null et undefined. Contrairement à ||, il conserve 0, false et la chaîne vide.',
    task:
        'Écris nomAffichable(profil) : accepte un objet ou renvoie "Invité", nettoie son nom, puis fournit la même valeur de repli si le nom est absent ou vide. Ne provoque pas d’erreur sur null.',
    starter:
        'function nomAffichable(profil) {\n  // Gère profil absent et nom absent ou vide\n}\n',
    solution:
        'function nomAffichable(profil) {\n  const nom = profil?.nom?.trim();\n  return nom || "Invité";\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function nomAffichable(profil) {\n  // Gère profil absent et nom absent ou vide\n}\n',
      hint:
          'Utilise l’accès optionnel avant trim, puis renvoie la chaîne par défaut si le résultat est vide.',
      review:
          'Le chaînage optionnel protège les deux absences. Ici || est intentionnel pour traiter aussi une chaîne vide ; pour des nombres où zéro est valable, préfère ??.',
      examples: [
        CodeExample('nomAffichable({ nom: " Ada " })', 'Ada'),
        CodeExample('nomAffichable({})', 'Invité'),
        CodeExample('nomAffichable(null)', 'Invité'),
      ],
      checks: [
        CodeCheck(
          'La fonction traite le profil reçu',
          r'function\s+nomAffichable\s*\(\s*profil\s*\)',
        ),
        CodeCheck(
          'La lecture protège les valeurs absentes',
          r'profil\?\.nom|profil\s*&&\s*profil\.nom',
        ),
        CodeCheck(
          'Le texte est nettoyé ou contrôlé contre la chaîne vide',
          r'''\.trim\s*\(\s*\)|nom\s*!==?\s*["']["']''',
        ),
        CodeCheck(
          'Une valeur de repli Invité est renvoyée',
          r'''return\s+[^;]*\|\|\s*["']Invité["']|return\s+["']Invité["']''',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-async',
    'Asynchronisme et erreurs réseau',
    '`Promise` représente une opération qui se terminera plus tard. `async` rend toujours une promesse ; `await` attend son résultat dans cette fonction sans bloquer tout le navigateur. Les opérations asynchrones peuvent échouer : traite les erreurs. Une réponse HTTP 404 ne rejette pas automatiquement fetch ; vérifie response.ok avant de lire les données. N’affiche pas un état de succès avant la fin de l’opération.',
    'async function charger(url) {\n  const reponse = await fetch(url);\n  if (!reponse.ok) throw new Error(`HTTP \${reponse.status}`);\n  return reponse.json();\n}',
    'fetch rejette-t-il automatiquement sa promesse pour une réponse HTTP 404 ?',
    [
      'Oui, pour tous les statuts non-2xx',
      'Non, il faut vérifier response.ok',
      'Seulement hors connexion',
    ],
    1,
    'fetch rejette pour certaines erreurs réseau, mais une réponse 404 reste une réponse HTTP : vérifie ok explicitement.',
    task:
        'Écris chargerJson(url) : utilise fetch, rejette les réponses non OK avec leur statut, décode JSON et laisse l’appelant recevoir les erreurs. N’ajoute pas de données factices en cas d’échec.',
    starter:
        'async function chargerJson(url) {\n  // Requête, vérification HTTP, décodage\n}\n',
    solution:
        'async function chargerJson(url) {\n  const reponse = await fetch(url);\n  if (!reponse.ok) {\n    throw new Error(`Échec HTTP \${reponse.status}`);\n  }\n  return await reponse.json();\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'async function chargerJson(url) {\n  // Requête, vérification HTTP, décodage\n}\n',
      hint:
          'Attends fetch, contrôle ok avant d’appeler json, puis renvoie la promesse de décodage. Fais remonter l’erreur.',
      review:
          'Vérifier le statut avant le décodage distingue échec HTTP et JSON invalide. Les erreurs réseau et de décodage doivent rester visibles pour que l’interface puisse les présenter honnêtement.',
      examples: [
        CodeExample('HTTP 200 avec JSON valide', 'Objet JSON décodé'),
        CodeExample('HTTP 404', 'Erreur contenant le statut 404'),
        CodeExample(
          'Erreur réseau',
          'Promesse rejetée, erreur transmise à l’appelant',
        ),
      ],
      checks: [
        CodeCheck(
          'La fonction asynchrone reçoit une URL',
          r'async\s+function\s+chargerJson\s*\(\s*url\s*\)',
        ),
        CodeCheck(
          'La requête fetch est attendue',
          r'await\s+fetch\s*\(\s*url\s*\)',
        ),
        CodeCheck(
          'Le statut HTTP est contrôlé avant le décodage',
          r'reponse\.ok[\s\S]*throw\s+new\s+Error[\s\S]*reponse\.json\s*\(',
        ),
        CodeCheck(
          'La valeur JSON est retournée',
          r'return\s+(?:await\s+)?reponse\.json\s*\(',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-dom',
    'DOM, événements et accessibilité',
    'Le DOM représente le document HTML sous forme d’arbre. Sélectionne un élément puis relie un gestionnaire avec addEventListener plutôt que d’insérer du code dans un attribut HTML. Pour du texte non fiable, utilise textContent ; innerHTML interprète le texte comme du balisage et peut créer une faille XSS. Un bouton natif prend déjà en charge clavier et sémantique. Décris le résultat visible et gère la répétition des clics.',
    'const bouton = document.querySelector("#ajouter");\nbouton.addEventListener("click", () => {\n  compteur += 1;\n  sortie.textContent = String(compteur);\n});',
    'Quelle propriété affiche une chaîne comme texte sans l’interpréter comme HTML ?',
    ['innerHTML', 'textContent', 'outerHTML'],
    1,
    'textContent insère du texte. innerHTML interprète le contenu comme balisage et doit être évité avec des données non fiables.',
    task:
        'Écris creerCompteur(bouton, sortie) : maintiens un compteur local, incrémente au clic et mets à jour la sortie avec textContent. N’utilise pas innerHTML.',
    starter:
        'function creerCompteur(bouton, sortie) {\n  let compteur = 0;\n  // Branche l’événement et actualise la sortie\n}\n',
    solution:
        'function creerCompteur(bouton, sortie) {\n  let compteur = 0;\n  bouton.addEventListener("click", () => {\n    compteur += 1;\n    sortie.textContent = String(compteur);\n  });\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function creerCompteur(bouton, sortie) {\n  let compteur = 0;\n  // Branche l’événement et actualise la sortie\n}\n',
      hint:
          'Le gestionnaire doit fermer sur compteur. Mets à jour textContent à l’intérieur du clic, après l’incrément.',
      review:
          'Une closure garde le compteur entre les clics. Un élément button natif est préférable pour l’accessibilité clavier. textContent traite la valeur comme du texte, non comme du HTML exécutable.',
      examples: [
        CodeExample('Départ 0, un clic, lire()', '1'),
        CodeExample('Départ 4, trois clics, lire()', '7'),
        CodeExample('Départ -1, lire()', '-1'),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit le bouton et la sortie',
          r'function\s+creerCompteur\s*\(\s*bouton\s*,\s*sortie\s*\)',
        ),
        CodeCheck(
          'Un gestionnaire click est enregistré',
          r'''bouton\.addEventListener\s*\(\s*["']click["']''',
        ),
        CodeCheck(
          'Le compteur est incrémenté',
          r'compteur\s*\+\+|compteur\s*\+=\s*1|compteur\s*=\s*compteur\s*\+\s*1',
        ),
        CodeCheck(
          'La sortie utilise textContent et non innerHTML',
          r'sortie\.textContent\s*=',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-tests',
    'Tests, débogage et contrats',
    'Un test décrit un comportement observable et compare résultat attendu et obtenu. Les cas limites donnent souvent le plus d’information : zéro, valeur minimale, tableau vide, entrée absente. Un test unitaire doit être isolé, déterministe et lisible. Pour déboguer, reproduis le défaut avec un petit cas, formule une hypothèse, change une chose, puis relance le cas et les tests voisins. Les tests ne prouvent pas l’absence de tout bug, mais rendent les régressions visibles.',
    'function estPair(n) { return n % 2 === 0; }\n// Vérifie 0, 2, -4 et 3, pas seulement une valeur positive.',
    'Pourquoi tester 0 et une valeur négative en plus d’un nombre positif ?',
    [
      'Parce que les cas limites peuvent révéler une hypothèse erronée',
      'Pour éviter d’écrire une fonction',
      'Parce que === ne fonctionne pas avec les nombres négatifs',
    ],
    0,
    'Les cas limites éprouvent les hypothèses sur les bornes et les représentations, souvent absentes des exemples ordinaires.',
    task:
        'Écris testerEstPair(estPair) qui exerce une fonction reçue sur 0, un pair positif, un pair négatif et un impair. Accumule les échecs et renvoie un résumé utile au lieu de s’arrêter au premier cas.',
    starter:
        'function testerEstPair(estPair) {\n  const cas = [\n    // Ajoute les cas attendus\n  ];\n  // Exécute les cas et résume les échecs\n}\n',
    solution:
        'function testerEstPair(estPair) {\n  const cas = [[0, true], [2, true], [-4, true], [3, false]];\n  const echecs = [];\n  for (const [entree, attendu] of cas) {\n    const obtenu = estPair(entree);\n    if (obtenu !== attendu) echecs.push({ entree, attendu, obtenu });\n  }\n  return { reussis: cas.length - echecs.length, echecs };\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function testerEstPair(estPair) {\n  const cas = [\n    // Ajoute les cas attendus\n  ];\n  // Exécute les cas et résume les échecs\n}\n',
      hint:
          'Représente chaque cas par une paire [entrée, attendu]. Compare avec !== et ajoute les détails à echecs.',
      review:
          'Le résumé expose entrée, attendu et obtenu : c’est plus utile au diagnostic qu’un simple false. Le harness produit des critères structurels ; les essais ne sont pas exécutés dans cette version.',
      examples: [
        CodeExample('Une fonction correcte sur 4 cas', '4 réussis, 0 échec'),
        CodeExample(
          'Fonction fausse pour 3',
          'Échec détaillant entrée, attendu et obtenu',
        ),
        CodeExample(
          'Un cas retourne une valeur non booléenne',
          'Échec strict visible dans le résumé',
        ),
      ],
      checks: [
        CodeCheck(
          'Le test reçoit la fonction à contrôler',
          r'function\s+testerEstPair\s*\(\s*estPair\s*\)',
        ),
        CodeCheck(
          'Les cas zéro, pair et impair sont représentés',
          r'\[\s*0\s*,\s*true\s*\][\s\S]*\[\s*\d+\s*,\s*true\s*\][\s\S]*\[\s*\d+\s*,\s*false\s*\]',
        ),
        CodeCheck(
          'Les résultats attendus sont comparés strictement',
          r'obtenu\s*!==\s*attendu',
        ),
        CodeCheck(
          'Les cas échoués sont conservés et retournés',
          r'echecs\.push\s*\([\s\S]*return\s+\{[^}]*echecs',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-deep-capstone',
    'Projet : liste de tâches accessible',
    'Un projet de synthèse combine fonctions, tableaux, objets, DOM et événements. Définis d’abord le modèle de données, puis sépare ajout, rendu et filtrage. Affiche les données avec textContent. Le rendu ne doit jamais dupliquer une tâche ; une tâche vide doit être refusée après normalisation. Un prototype local est un exercice : un produit réel doit aussi penser à la persistance, au clavier, aux lecteurs d’écran et aux tests dans le navigateur.',
    'const taches = [{ id: 1, texte: "Réviser les tableaux", terminee: false }];\nconst visibles = taches.filter(tache => !tache.terminee);',
    'Quelle stratégie évite qu’un texte utilisateur soit interprété comme du code HTML ?',
    [
      'Mettre le texte dans innerHTML',
      'Afficher le texte avec textContent',
      'Supprimer les caractères accentués',
    ],
    1,
    'textContent affiche le contenu comme du texte. L’encodage ou la sanitisation doivent être adaptés au contexte ; supprimer des caractères n’est pas une défense fiable.',
    task:
        'Écris creerGestionnaireTaches(formulaire, champ, liste) : refuse une tâche vide, crée un objet avec un identifiant, ajoute-le à un tableau et rend les textes avec textContent. Sépare ajout et rendu, et renvoie un résumé de l’état.',
    starter:
        'function creerGestionnaireTaches(formulaire, champ, liste) {\n  const taches = [];\n  // Définis le rendu et le gestionnaire submit\n}\n',
    solution:
        'function creerGestionnaireTaches(formulaire, champ, liste) {\n  const taches = [];\n  function rendre() {\n    liste.replaceChildren();\n    for (const tache of taches) {\n      const element = document.createElement("li");\n      element.textContent = tache.texte;\n      liste.append(element);\n    }\n  }\n  formulaire.addEventListener("submit", evenement => {\n    evenement.preventDefault();\n    const texte = champ.value.trim();\n    if (!texte) return;\n    taches.push({ id: crypto.randomUUID(), texte, terminee: false });\n    champ.value = "";\n    rendre();\n  });\n  return { lister: () => [...taches], rendre };\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function creerGestionnaireTaches(formulaire, champ, liste) {\n  const taches = [];\n  // Définis le rendu et le gestionnaire submit\n}\n',
      hint:
          'Crée une fonction rendre séparée. Dans submit, empêche le rechargement, nettoie et valide le texte, ajoute l’objet puis rends la liste.',
      review:
          'Le rendu par createElement et textContent évite l’interprétation HTML de l’entrée. Le cas vide est rejeté après trim. Une version de production devrait aussi prévoir les actions clavier, états vides, persistance et tests navigateur.',
      examples: [
        CodeExample(
          'Saisir " Lire les tableaux " puis soumettre',
          'Une tâche "Lire les tableaux" apparaît',
        ),
        CodeExample(
          'Soumettre uniquement des espaces',
          'Aucune tâche n’est ajoutée',
        ),
        CodeExample(
          'Saisir du texte ressemblant à <img>',
          'Le texte est affiché, pas interprété en HTML',
        ),
      ],
      checks: [
        CodeCheck(
          'La fonction reçoit formulaire, champ et liste',
          r'function\s+creerGestionnaireTaches\s*\(\s*formulaire\s*,\s*champ\s*,\s*liste\s*\)',
        ),
        CodeCheck(
          'L’événement submit est pris en charge',
          r'''formulaire\.addEventListener\s*\(\s*["']submit["']''',
        ),
        CodeCheck(
          'Le texte est nettoyé et un texte vide est refusé',
          r'champ\.value\.trim\s*\(\s*\)[\s\S]*if\s*\(\s*!\w+\s*\)\s*return',
        ),
        CodeCheck(
          'Les tâches sont ajoutées et rendues en texte',
          r'taches\.push\s*\([\s\S]*\.textContent\s*=',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-map-set',
    'Map et Set pour les données',
    '`Map` associe des clés à des valeurs et itère dans l’ordre d’insertion ; `Set` conserve des valeurs uniques. Pour compter des occurrences, une Map évite de rechercher l’élément dans un tableau à chaque tour. Choisis une clé stable et distingue valeur absente et valeur stockée falsy avec `has`. Des clés d’objet dans Map sont comparées par identité, pas par égalité profonde.',
    'const comptes = new Map();\nfor (const mot of ["web", "code", "web"]) {\n  comptes.set(mot, (comptes.get(mot) ?? 0) + 1);\n}\nconst uniques = new Set(["web", "code", "web"]);',
    'Combien de valeurs distinctes contient uniques ?',
    ['2', '3', '1'],
    0,
    'Set élimine le doublon : les deux valeurs distinctes sont "web" et "code".',
    task:
        'Écris compterOccurrences(mots) qui renvoie une Map de fréquences, après normalisation des mots en minuscules et suppression des espaces externes. Ignore les chaînes vides.',
    starter:
        'function compterOccurrences(mots) {\n  const comptes = new Map();\n  // Normalise puis accumule chaque mot\n  return comptes;\n}\n',
    solution:
        'function compterOccurrences(mots) {\n  const comptes = new Map();\n  for (const element of mots) {\n    const mot = element.trim().toLowerCase();\n    if (!mot) continue;\n    comptes.set(mot, (comptes.get(mot) ?? 0) + 1);\n  }\n  return comptes;\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'function compterOccurrences(mots) {\n  const comptes = new Map();\n  // Normalise puis accumule chaque mot\n  return comptes;\n}\n',
      hint:
          'Dans la boucle, crée le mot nettoyé, ignore-le s’il est vide, puis mets à jour sa fréquence avec (get(mot) ?? 0) + 1.',
      review:
          'La normalisation fusionne "Code" et " code ". Map.get retourne undefined pour une clé absente, d’où le défaut 0. Ignore les chaînes vides après trim et retourne la Map.',
      examples: [
        CodeExample('["Web", " code ", "web"]', 'web → 2, code → 1'),
        CodeExample('["", "  "]', 'Map vide'),
        CodeExample('[]', 'Map vide'),
      ],
      checks: [
        CodeCheck(
          'La fonction crée et renvoie une Map',
          r'function\s+compterOccurrences\s*\(\s*mots\s*\)[\s\S]*new\s+Map\s*\([\s\S]*return\s+comptes',
        ),
        CodeCheck(
          'La collection est parcourue et normalisée',
          r'for\s*\([^)]*\s+of\s+mots\s*\)[\s\S]*\.trim\s*\(\s*\)[\s\S]*\.toLowerCase\s*\(',
        ),
        CodeCheck(
          'Les mots vides sont ignorés',
          r'if\s*\(\s*!\w+\s*\)\s*continue',
        ),
        CodeCheck(
          'La fréquence est incrémentée à partir de zéro',
          r'comptes\.set\s*\([^,]+,\s*\(\s*comptes\.get\s*\([^)]*\)\s*\?\?\s*0\s*\)\s*\+\s*1',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-modules',
    'Modules et frontières de responsabilité',
    'Les modules ES organisent les dépendances avec `export` et `import`. Un module devrait exposer une interface explicite et éviter d’exécuter des actions cachées dès son import. Le navigateur et Node.js appliquent des règles de modules et de résolutions qui ne sont pas interchangeables. Garde les constantes de domaine et transformations pures séparées du code d’interface. N’inclus jamais un secret dans un module envoyé au navigateur.',
    'export function additionner(a, b) {\n  return a + b;\n}\n// import { additionner } from "./calcul.js";',
    'Pourquoi éviter les effets de bord au chargement d’un module ?',
    [
      'Un import devrait exposer des outils sans déclencher de surprise',
      'Les fonctions exportées ne peuvent jamais être appelées',
      'Le navigateur interdit tous les modules',
    ],
    0,
    'Des effets de bord à l’import compliquent les tests, le réemploi et le raisonnement sur l’ordre d’initialisation.',
    task:
        'Écris un module de domaine avec une fonction exporterResume(taches) : compte les tâches terminées et le total, renvoie un objet avec les deux nombres, sans lire le DOM ni afficher quoi que ce soit.',
    starter:
        'export function exporterResume(taches) {\n  // Calcule le total et le nombre de tâches terminées\n}\n',
    solution:
        'export function exporterResume(taches) {\n  const terminees = taches.filter(tache => tache.terminee).length;\n  return { total: taches.length, terminees };\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'export function exporterResume(taches) {\n  // Calcule le total et le nombre de tâches terminées\n}\n',
      hint:
          'Filtre les tâches dont terminee est vrai, compte-les, puis retourne un objet avec total et terminees.',
      review:
          'Une fonction pure reçoit des données et renvoie un objet : pas de document, console ni état global. L’interface peut décider ensuite comment présenter ce résumé.',
      examples: [
        CodeExample('2 tâches, dont 1 terminée', '{ total: 2, terminees: 1 }'),
        CodeExample('Aucune tâche', '{ total: 0, terminees: 0 }'),
        CodeExample('3 tâches toutes terminées', '{ total: 3, terminees: 3 }'),
      ],
      checks: [
        CodeCheck(
          'Une fonction exporterResume est exportée',
          r'export\s+function\s+exporterResume\s*\(\s*taches\s*\)',
        ),
        CodeCheck(
          'Les tâches terminées sont filtrées et comptées',
          r'taches\.filter\s*\([\s\S]*tache\.terminee[\s\S]*\.length',
        ),
        CodeCheck(
          'Un objet résumé contient les deux compteurs',
          r'return\s+\{[^}]*total\s*:\s*taches\.length[^}]*terminees',
        ),
        CodeCheck(
          'Le module ne manipule pas le DOM dans la fonction',
          r'export\s+function\s+exporterResume[\s\S]*return\s+\{',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-classes',
    'Classes, invariants et composition',
    'Une classe définit la construction d’instances, mais n’est pas toujours le meilleur modèle : des fonctions et objets simples conviennent souvent. Un constructeur établit l’état initial ; les méthodes protègent les invariants. Ne fais pas dépendre une classe d’un singleton global ou du DOM si elle modélise uniquement une règle métier. Préfère la composition à une hiérarchie d’héritage profonde.',
    'class Compte {\n  constructor(solde = 0) { this.solde = solde; }\n  deposer(montant) {\n    if (montant <= 0) throw new RangeError();\n    this.solde += montant;\n    return this.solde;\n  }\n}',
    'Quelle responsabilité appartient à une règle métier de dépôt ?',
    [
      'Refuser un montant nul ou négatif',
      'Modifier directement le DOM',
      'Charger une image distante',
    ],
    0,
    'Un invariant de domaine appartient au modèle qui protège l’état, indépendamment de l’interface.',
    task:
        'Écris la classe Panier : elle conserve une liste privée d’articles, ajoute uniquement un article avec un nom non vide et un prix positif, puis renvoie un total calculé. N’expose pas le tableau interne modifiable.',
    starter:
        'class Panier {\n  #articles = [];\n  ajouter(article) {\n    // Valide et ajoute une copie sûre\n  }\n  total() {\n    // Calcule le total\n  }\n}\n',
    solution:
        'class Panier {\n  #articles = [];\n  ajouter(article) {\n    if (!article.nom?.trim() || !Number.isFinite(article.prix) || article.prix <= 0) {\n      throw new RangeError("Article invalide");\n    }\n    this.#articles.push({ nom: article.nom.trim(), prix: article.prix });\n  }\n  total() {\n    return this.#articles.reduce((somme, article) => somme + article.prix, 0);\n  }\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'class Panier {\n  #articles = [];\n  ajouter(article) {\n    // Valide et ajoute une copie sûre\n  }\n  total() {\n    // Calcule le total\n  }\n}\n',
      hint:
          'Vérifie nom, prix fini et positif. Stocke une copie des deux champs validés, puis réduis les prix avec une valeur de départ 0.',
      review:
          'La propriété privée empêche la mutation directe depuis le consommateur. Une copie évite que le code appelant change ensuite le prix stocké. Le total d’un panier vide vaut zéro.',
      examples: [
        CodeExample('Un article à 12.5 et un à 3', 'total() → 15.5'),
        CodeExample('Panier vide', 'total() → 0'),
        CodeExample('Prix négatif', 'RangeError'),
      ],
      checks: [
        CodeCheck(
          'La classe possède un stockage privé',
          r'class\s+Panier\s*\{[\s\S]*#articles\s*=\s*\[\]',
        ),
        CodeCheck(
          'La méthode ajouter valide le nom et le prix',
          r'ajouter\s*\(\s*article\s*\)[\s\S]*article\.prix\s*<=\s*0',
        ),
        CodeCheck(
          'Les articles acceptés sont ajoutés au stockage privé',
          r'this\.#articles\.push\s*\(',
        ),
        CodeCheck(
          'La méthode total agrège avec une valeur initiale',
          r'total\s*\(\s*\)[\s\S]*#articles\.reduce\s*\(',
        ),
      ],
    ),
  ),
  Lesson.quiz(
    'js-promise-all',
    'Concurrence et coordination asynchrone',
    '`Promise.all` attend plusieurs opérations indépendantes en parallèle, mais échoue dès qu’une promesse échoue. `Promise.allSettled` attend toutes les issues et permet de traiter succès et échecs séparément. Ne lance pas une requête dans une boucle `await` si toutes peuvent démarrer ensemble. Limite toutefois le nombre de tâches simultanées lorsque la ressource ou le service ne peut pas en supporter une grande quantité.',
    'const resultats = await Promise.all(urls.map(url => fetch(url)));\nfor (const reponse of resultats) {\n  if (!reponse.ok) throw new Error(String(reponse.status));\n}',
    'Quel outil permet d’inspecter toutes les issues sans arrêter à la première promesse rejetée ?',
    ['Promise.race', 'Promise.allSettled', 'setTimeout'],
    1,
    'allSettled attend la terminaison de chaque promesse et fournit un statut fulfilled ou rejected pour chacune.',
    task:
        'Écris chargerTous(urls, fetchJson) : démarre toutes les lectures avec Promise.allSettled, compte les succès, conserve les valeurs réussies et les erreurs sans perdre l’index d’origine. N’invente aucun résultat pour un échec.',
    starter:
        'async function chargerTous(urls, fetchJson) {\n  // Attend toutes les opérations et sépare leurs issues\n}\n',
    solution:
        'async function chargerTous(urls, fetchJson) {\n  const issues = await Promise.allSettled(urls.map(url => fetchJson(url)));\n  const resultats = issues.map((issue, index) => ({\n    url: urls[index],\n    valeur: issue.status === "fulfilled" ? issue.value : undefined,\n    erreur: issue.status === "rejected" ? String(issue.reason) : undefined,\n  }));\n  return {\n    resultats,\n    succes: issues.filter(issue => issue.status === "fulfilled").length,\n    echecs: issues.filter(issue => issue.status === "rejected").length,\n  };\n}',
    challenge: CodeChallenge(
      language: 'JavaScript',
      starter:
          'async function chargerTous(urls, fetchJson) {\n  // Attend toutes les opérations et sépare leurs issues\n}\n',
      hint:
          'Mappe les URL vers fetchJson, passe cette liste à allSettled, puis transforme chaque issue en conservant son index et son URL.',
      review:
          'allSettled évite qu’un seul échec masque tous les autres résultats. Le tableau garde l’ordre des entrées ; l’index associe chaque issue à la bonne URL. Une application réelle devrait aussi limiter la concurrence et gérer l’annulation.',
      examples: [
        CodeExample('Deux opérations réussies', 'succes: 2, echecs: 0'),
        CodeExample('Une réussie, une rejetée', 'succes: 1, echecs: 1'),
        CodeExample('urls=[]', 'succes: 0, echecs: 0'),
      ],
      checks: [
        CodeCheck(
          'La fonction asynchrone reçoit URLs et fetchJson',
          r'async\s+function\s+chargerTous\s*\(\s*urls\s*,\s*fetchJson\s*\)',
        ),
        CodeCheck(
          'Toutes les promesses sont passées à allSettled',
          r'await\s+Promise\.allSettled\s*\(\s*urls\.map\s*\(',
        ),
        CodeCheck(
          'Chaque issue garde son index et son URL',
          r'issues\.map\s*\(\s*\(\s*issue\s*,\s*index\s*\)[\s\S]*urls\s*\[\s*index\s*\]',
        ),
        CodeCheck(
          'Succès et échecs sont comptés séparément',
          r'fulfilled[\s\S]*rejected',
        ),
      ],
    ),
  ),
];
