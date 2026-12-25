part of '../catalog.dart';

const _systemPrograms = <String, ProfessionalProgram>{
  'c': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Compilateur C17, avertissements élevés, débogueur et sanitizers disponibles. '
        'Les exemples sont des fragments à placer dans une unité de compilation avec les en-têtes requis.',
    reference: 'https://en.cppreference.com/w/c',
    project: 'Indexeur de fichiers et bibliothèque de collections C',
    requirements: [
      'Définir contrats de propriété, capacités et durées de vie.',
      'Traiter allocations, entrées invalides et erreurs de fichiers sans fuite.',
      'Tester frontières, erreurs, analyse mémoire et comportement indéfini.',
      'Livrer API documentée, build reproductible et mesures de complexité.',
    ],
    modules: [
      ProfessionalModule(
        'Représentation et conversions',
        'Les tailles et domaines des types dépendent en partie de l’implémentation. Une conversion signée/non signée peut changer une comparaison ; un dépassement signé constitue un comportement indéfini.',
        '#include <limits.h>\nint addition_possible(int a, int b) {\n  if (b > 0) return a <= INT_MAX - b;\n  if (b < 0) return a >= INT_MIN - b;\n  return 1;\n}',
        'Documente les types choisis et vérifie les frontières avant les opérations arithmétiques.',
        'Supposer que tous les entiers ont la même taille sur toutes les cibles rend les fichiers et calculs non portables.',
        documentTopics: [
          'gnu-c-bc6b52affba18bd76d03',
          'gnu-c-22fbd287cc1827c77551',
          'gnu-c-5ac5b4825472d0446254',
          'gnu-c-fccc7665d8ec3c6731b3',
          'gnu-c-1440c5c9db07e61ee441',
          'gnu-c-a4eafd361f60fbc46783',
        ],
        sections: [
          LessonSection(
            'Largeur, plage et promotion',
            'Un type entier décrit une plage de valeurs, mais sizeof(int) et la '
                'plage exacte de int dépendent de l’implémentation. limits.h fournit '
                'INT_MIN et INT_MAX pour la cible compilée. Une expression peut '
                'aussi convertir un opérande signé en non signé avant la comparaison : '
                'une valeur négative ne reste alors pas négative dans ce calcul. '
                'Avant d’additionner deux int, vérifie la borne avec une expression '
                'qui ne déborde pas elle-même. Le résultat de cette fonction indique '
                'si la somme tient dans int ; elle n’effectue pas l’addition risquée.',
            code:
                '#include <limits.h>\n#include <stdio.h>\n\nint addition_possible(int a, int b) {\n  if (b > 0) return a <= INT_MAX - b;\n  if (b < 0) return a >= INT_MIN - b;\n  return 1;\n}\n\nint main(void) {\n  printf("%d %d %d\\n",\n         addition_possible(INT_MAX, 1),\n         addition_possible(INT_MIN, -1),\n         addition_possible(INT_MAX, 0));\n}',
          ),
          LessonSection(
            'Contrôler les frontières de la cible',
            'Dans un laboratoire avec compilateur C17, enregistre le code dans '
                'addition.c puis lance cc -std=c17 -Wall -Wextra -Wconversion '
                'addition.c -o addition et ./addition. La sortie attendue est '
                '0 0 1 : les deux premiers ajouts seraient hors plage ; ajouter '
                'zéro à INT_MAX reste représentable. Remplace ensuite les appels '
                'par (0, INT_MIN), (0, INT_MAX) et (INT_MIN, INT_MAX) : la fonction '
                'doit répondre 1 dans les trois cas. Le compilateur et les macros '
                'décrivent l’environnement réellement ciblé ; ne recopie pas des '
                'plages numériques d’une autre machine.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi vérifier INT_MAX - b avant de calculer a + b quand b > 0 ?',
            [
              'Parce que le calcul de la borne détecte le dépassement sans faire l’addition risquée',
              'Parce qu’int est toujours non signé',
              'Parce que printf modifie la plage de int',
            ],
            0,
            'INT_MAX - b reste dans la plage pour b positif. Comparer a à cette borne évite d’exécuter d’abord un dépassement signé indéfini.',
          ),
          QuizQuestion(
            'D’où viennent INT_MIN et INT_MAX ?',
            [
              'D’une convention fixe identique sur tous les processeurs',
              'Des limites de int exposées par limits.h pour la compilation ciblée',
              'Du nombre de bits d’un pointeur',
            ],
            1,
            'Les macros de limits.h donnent les limites de l’implémentation sélectionnée ; la largeur de int n’est pas une constante universelle.',
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions, portée et contrats',
        'Les paramètres sont transmis par valeur. Une fonction qui modifie une donnée extérieure reçoit un accès explicite ; prototype et définition doivent correspondre.',
        "#include <assert.h>\n#include <stddef.h>\n\nint retirer(int stock, int n, int *sortie) {\n    if (!sortie || n < 0 || n > stock) return 0;\n    *sortie = stock - n;\n    return 1;\n}\n\nint main(void) {\n    int stock = 7, reste = -1;\n    assert(retirer(stock, 2, &reste) && reste == 5 && stock == 7);\n    assert(retirer(7, 7, &reste) && reste == 0);\n    assert(!retirer(7, 8, &reste) && reste == 0);\n    assert(!retirer(7, -1, &reste) && reste == 0);\n    assert(!retirer(7, 2, NULL));\n    return 0;\n}\n",
        "Ajoute un cas où le stock est négatif et un autre où le retrait est nul. Vérifie séparément le statut, le stock initial et la valeur de sortie. Conçois ensuite une opération de retour qui refuse de dépasser une capacité de 20.",
        'Une adresse non nulle peut encore être invalide ou désigner un objet dont la vie est terminée.',
        documentTopics: [
          "gnu-c-45ea1c16c6b9b702daa6",
          "gnu-c-3785541283dfaa1320d4",
          "gnu-c-ca16778a8756e437fc0e",
        ],
        sections: [
          LessonSection(
            "Qui reçoit le résultat ?",
            "stock et n sont des copies. La troisième copie est une adresse obtenue avec &reste. Écrire dans *sortie modifie donc reste chez l’appelant. Le contrat accepte un pointeur nul pour signaler un refus ou l’adresse d’un entier vivant et modifiable. La fonction ne peut pas vérifier la validité de toute adresse.",
          ),
          LessonSection(
            "Tracer deux appels successifs",
            "Avec 7 objets, un retrait de 7 réussit. Le statut vaut 1 et reste vaut 0. Le retrait de 8 échoue avec le statut 0 et laisse reste intact. Remplace la valeur de reste par 42 juste avant ce refus et adapte le contrôle pour distinguer une sortie préservée d’une mise à zéro. Compile le fichier sans NDEBUG, puis lance-le. Des assertions satisfaites donnent une fin silencieuse de code 0.",
            code:
                "cc -std=c17 -Wall -Wextra -Werror retrait.c -o retrait && ./retrait",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après retirer(3, 3, &reste), que lis-tu en cas de succès ?",
            [
              "Statut 0 et reste 3",
              "Statut 1 et reste 0",
              "Statut 0 et reste 0",
            ],
            1,
            "Tous les objets ont été retirés. Le statut signale le succès même lorsque la quantité obtenue est nulle.",
          ),
          QuizQuestion(
            "reste vaut 12 avant retirer(3, 4, &reste). Quelle observation révèle un défaut ?",
            [
              "Le statut vaut 0",
              "Le stock de l’appelant est inchangé",
              "reste devient −1",
            ],
            2,
            "Le refus précède toute écriture. Une valeur −1 indiquerait que la soustraction a été publiée malgré le refus.",
          ),
          QuizQuestion(
            "Quel test évite un débordement avant de rendre n objets à un stock compris entre 0 et 20, avec n positif ?",
            [
              "n <= 20 - stock",
              "stock + n <= 20 dans tous les cas",
              "stock >= n",
            ],
            0,
            "La différence est comprise entre 0 et 20. Le test limite n avant toute addition, même lorsque n vaut INT_MAX.",
          ),
        ],
      ),
      ProfessionalModule(
        "Tableaux et bornes",
        "Passer un tableau à une fonction ne transporte pas automatiquement sa longueur. Notre API reçoit une plage de n entiers et une sortie séparée. Le résultat 1 indique le succès ; 0 indique un refus, sans changer la sortie. Le cas vide vaut zéro et accepte values==NULL. Une somme d’entiers signés exige aussi une règle de représentation : nous refusons dès qu’une somme intermédiaire ne tient pas dans int, même si un élément ultérieur aurait annulé le dépassement. Ce contrat de préfixes est différent d’une somme mathématique finale de précision illimitée.",
        "#include <assert.h>\n#include <limits.h>\n#include <stddef.h>\n#include <stdio.h>\n\n/* out is a live writable int, disjoint from the readable array [values,n).\n   NULL values is permitted iff n==0. Reject an overflowing intermediate\n   prefix, even if a later negative value would cancel it. */\nstatic int sum_checked(const int *values, size_t n, int *out) {\n    size_t i;\n    int total = 0;\n    if (out == NULL || (values == NULL && n != 0)) return 0;\n    for (i = 0; i < n; ++i) {\n        const int value = values[i];\n        if ((value > 0 && total > INT_MAX - value) ||\n            (value < 0 && total < INT_MIN - value)) return 0;\n        total += value;\n    }\n    *out = total;\n    return 1;\n}\nint main(void) {\n    int out = 99;\n    const int normal[] = {2, -1, 4};\n    const int high[] = {INT_MAX, 1};\n    const int low[] = {INT_MIN, -1};\n    const int cancelled[] = {INT_MAX, 1, -1};\n    const int valid[] = {INT_MIN, INT_MAX};\n    assert(sum_checked(normal, 3, &out) && out == 5);\n    assert(sum_checked(NULL, 0, &out) && out == 0);\n    out = 99;\n    assert(!sum_checked(high, 2, &out) && out == 99);\n    assert(!sum_checked(low, 2, &out) && out == 99);\n    assert(!sum_checked(cancelled, 3, &out) && out == 99);\n    assert(!sum_checked(NULL, 1, &out) && out == 99);\n    assert(!sum_checked(normal, 3, NULL));\n    assert(sum_checked(valid, 2, &out) && out == INT_MIN + INT_MAX);\n    puts(\"PASS sum: prefixes, empty, bounds, unchanged output\");\n    return 0;\n}\n",
        "Enregistre checked_sum.c. Compile cc -std=c17 -Wall -Wextra -Wconversion -Werror checked_sum.c -o checked-sum puis exécute après réussite, sans NDEBUG. Compare normal, vide, dépassement haut et bas, puis annulation tardive. Ajoute {INT_MAX,0}, {INT_MIN,0} et {-1,1}. Garde la sentinelle de sortie à chaque refus.",
        "Calculer total+value pour ensuite regarder si le résultat est trop grand intervient trop tard : un dépassement signé serait déjà indéfini. Le cas {INT_MAX,1,-1} est refusé au deuxième élément malgré un résultat mathématique final représentable. Si out recouvre le tableau, le contrat disjoint est violé ; ajouter const ne prouve pas l’absence de cet alias. Aucun sanitizer n’est lancé par le quiz.",
        documentTopics: [
          "gnu-c-4b06d3f63dd8aab77e78",
          "gnu-c-bc6b52affba18bd76d03",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Tableaux, paramètres, adresses, NULL et assertions ont été expliqués dans les premières étapes. size_t représente ici une longueur ; const int* fournit un accès de lecture. out désigne un entier vivant, distinct des éléments d’entrée. Le test contre NULL refuse une absence d’adresse mais ne valide pas une adresse arbitraire.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "Au début du tour i, total représente exactement la somme des éléments précédents et reste dans la plage de int. Pour value>0, comparer à INT_MAX-value évite de calculer une addition dangereuse ; pour value<0, INT_MIN-value forme la borne basse sans débordement. total+=value ne s’exécute qu’après ces gardes. La variable candidate reste locale jusqu’à *out=total. La garde i<n protège la lecture, indépendamment de la garde numérique. INT_MIN+INT_MAX est représentable ; sa valeur ne doit pas être fixée à -1 pour toutes les implémentations C17.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Calculer total+value pour ensuite regarder si le résultat est trop grand intervient trop tard : un dépassement signé serait déjà indéfini. Le cas {INT_MAX,1,-1} est refusé au deuxième élément malgré un résultat mathématique final représentable. Si out recouvre le tableau, le contrat disjoint est violé ; ajouter const ne prouve pas l’absence de cet alias. Aucun sanitizer n’est lancé par le quiz.",
            code: "",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "Attendus : {2,-1,4}->5 ; NULL/0->0 ; {INT_MAX,1} et {INT_MIN,-1}->refus/out 99 ; {INT_MAX,1,-1}->refus/out 99 ; NULL/1->refus ; outNULL->refus. {INT_MIN,INT_MAX} donne INT_MIN+INT_MAX. Le banc affiche PASS sum: prefixes, empty, bounds, unchanged output et rend 0 si toutes les assertions sont vraies.",
            code: "",
          ),
          LessonSection(
            "Vérification",
            "Le 10 décembre 2026, la source exacte a été compilée et exécutée à distance sur Compiler Explorer avec GCC 15.2 x86-64 et -std=c17 -Wall -Wextra -Wconversion -Werror, sans NDEBUG. Le banc d’assertions a affiché PASS sum: prefixes, empty, bounds, unchanged output et s’est terminé avec le code 0. Cette observation couvre les cas livrés et ne prouve pas toutes les entrées ni toutes les implémentations de int.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Sans recopier la fonction, conçois une API de moyenne qui renvoie aussi le nombre d’éléments traités lors d’un refus. Décide si le vide est une absence ou une erreur. Compare un accumulateur plus large à ce contrat de préfixes sans affirmer qu’un type entier fixé couvre toutes les longueurs possibles.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pourquoi {INT_MAX,1,-1} est-il refusé ?",
            [
              "Parce que tout entier négatif est interdit",
              "Parce que le contrat refuse déjà le préfixe INT_MAX+1",
              "Parce que la longueur 3 est invalide",
            ],
            1,
            "Le contrôle porte sur chaque opération réellement nécessaire au parcours. Il n’exécute pas un dépassement en espérant une compensation ultérieure.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Pointeurs et durées de vie',
        'Un pointeur permet un accès indirect sous conditions de validité, alignement et durée de vie. Retourner l’adresse d’une variable automatique laisse un pointeur vers un objet expiré.',
        "#include <assert.h>\n#include <stddef.h>\n\nint echanger(int *a, int *b) {\n    if (a == NULL || b == NULL) return 0;\n    int temporaire = *a;\n    *a = *b;\n    *b = temporaire;\n    return 1;\n}\n\nint main(void) {\n    int x = 3, y = 9;\n    assert(echanger(&x, &y) && x == 9 && y == 3);\n    assert(echanger(&x, &x) && x == 9);\n    assert(!echanger(&x, NULL) && x == 9);\n    return 0;\n}\n",
        "Dessine x et y, puis indique la cible de chaque pointeur. Teste deux cases voisines d’un tableau puis deux fois la même case. Justifie pourquoi il faut conserver l’ancienne valeur de *a.",
        'Conserver une adresse après la fin de vie de son objet produit un accès invalide même si les octets semblent encore présents.',
        documentTopics: [
          "gnu-c-81cb9e92d5144fd66543",
          "gnu-c-4868898f0f818c70249d",
          "gnu-c-785d0c4fb2d5664e9535",
        ],
        sections: [
          LessonSection(
            "Deux noms pour un même entier",
            "a et b désignent des int initialisés et modifiables ou valent NULL. Quand les deux adresses sont identiques, temporaire reçoit 9, la première écriture recopie 9 et la seconde remet 9. Ce cas est autorisé. L’adresse seule ne donne aucune information sur la fin de vie de la variable.",
          ),
          LessonSection(
            "Vérifier la sortie de bloc",
            "Compile le fichier echange.c avec les assertions actives. Les trois appels doivent réussir leurs contrôles sans affichage. Ajoute ce bloc dans main avant return. La durée de vie de z se termine à l’accolade. La copie entière placée dans x reste utilisable ensuite. Une fonction qui fournirait à son appelant l’adresse de son propre z local ne respecterait pas ce contrat.",
            code:
                "{\n    int z = 4;\n    assert(echanger(&x, &z) && z == 9);\n}\nassert(x == 4);",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec x = 4, quel est l’effet de echanger(&x, &x) ?",
            [
              "Succès et x vaut 4",
              "Refus à cause de l’égalité",
              "Succès et x vaut 0",
            ],
            0,
            "Les deux pointeurs désignent le même objet. Chaque affectation y écrit la valeur déjà présente.",
          ),
          QuizQuestion(
            "Si on remplace *b = temporaire par *b = *a, que deviennent x = 3 et y = 9 ?",
            ["9 et 3", "9 et 9", "3 et 3"],
            1,
            "Après la première écriture, *a vaut déjà 9. La valeur 3 a été perdue pour la seconde affectation.",
          ),
          QuizQuestion(
            "Comment conserver la mesure entière d’un bloc après sa fin ?",
            [
              "Garder l’adresse d’une variable automatique du bloc",
              "Vérifier seulement que cette adresse est non nulle",
              "Copier la mesure dans un int dont la durée de vie couvre la lecture",
            ],
            2,
            "Une copie de l’entier a sa propre durée de vie. Un test de nullité ne prolonge pas celle de la variable initiale.",
          ),
        ],
      ),
      ProfessionalModule(
        'Allocation et propriété',
        'malloc réserve des octets et peut échouer. Une politique de propriété définit qui libère, quand et ce qui reste valide après realloc ou free.',
        "#include <assert.h>\n#include <stdint.h>\n#include <stdlib.h>\n\ntypedef struct { int *p; size_t capacite; } Bloc;\n\nint reserver(Bloc *b, size_t n, void *(*redim)(void *, size_t)) {\n    if (n <= b->capacite) return 1;\n    if (n > SIZE_MAX / sizeof *b->p) return 0;\n    int *suite = redim(b->p, n * sizeof *b->p);\n    if (!suite) return 0;\n    b->p = suite;\n    b->capacite = n;\n    return 1;\n}\nvoid detruire(Bloc *b) {\n    free(b->p);\n    *b = (Bloc){0};\n}\nvoid *refuser(void *p, size_t n) {\n    (void)p; (void)n;\n    return NULL;\n}\nint main(void) {\n    Bloc b = {0};\n    assert(reserver(&b, 0, refuser));\n    if (!reserver(&b, 1, realloc)) return 1;\n    b.p[0] = 7;\n    assert(!reserver(&b, 3, refuser));\n    assert(b.capacite == 1 && b.p[0] == 7);\n    detruire(&b);\n    detruire(&b);\n    assert(!b.p && b.capacite == 0);\n    return 0;\n}\n",
        "Ajoute une croissance réussie de 1 à 3 après le refus. Vérifie le premier élément et initialise les deux autres avant de les lire. Distingue la capacité du nombre d’éléments initialisés.",
        'Écraser directement l’ancien pointeur par un realloc raté perd la référence à la zone encore allouée.',
        documentTopics: [
          "gnu-c-2df0ccbcda44f74be4d6",
          "https://man7.org/linux/man-pages/man3/malloc.3.html",
        ],
        sections: [
          LessonSection(
            "Comprendre le paramètre redim",
            "Bloc est propriétaire d’une allocation unique ou vide. b doit désigner un Bloc vivant. La notation b->p abrège (*b).p. Le paramètre redim désigne une fonction recevant une adresse et un nombre d’octets. realloc(NULL, taille) réserve un premier bloc de taille positive. Le double de test refuser renvoie toujours NULL et laisse l’ancien bloc intact.",
          ),
          LessonSection(
            "Ne valider la capacité qu’après succès",
            "Avec une capacité de 1 et une demande de 3, calcule la taille en octets seulement après avoir vérifié la multiplication. En cas de refus, l’adresse et la capacité précédentes restent utilisables. En cas de réussite, repars de suite pour tout accès. La demande de zéro ne déclenche jamais de réallocation. Deux destructions successives fonctionnent parce que la première réinitialise le bloc et que free(NULL) est permis.",
            code: "cc -std=c17 -Wall -Wextra -Werror bloc.c -o bloc && ./bloc",
          ),
        ],
        questions: [
          QuizQuestion(
            "La demande de trois cases échoue. Que contient le bloc de l’exemple juste après ?",
            [
              "Trois cases initialisées à zéro",
              "Un pointeur nul de capacité 1",
              "Une case qui contient 7",
            ],
            2,
            "Le pointeur temporaire nul provoque le retour avant les deux affectations au bloc.",
          ),
          QuizQuestion(
            "Pourquoi le calcul n * sizeof *b->p arrive-t-il après la division de SIZE_MAX ?",
            [
              "Pour vérifier que le nombre d’octets est représentable",
              "Pour connaître la mémoire libre",
              "Pour autoriser une allocation de taille négative",
            ],
            0,
            "Le produit non signé pourrait être réduit modulo la plage du type. La division fournit le plus grand nombre de cases représentable.",
          ),
          QuizQuestion(
            "Après une croissance réussie, comment retrouver la première case ?",
            [
              "En réutilisant un alias conservé avant realloc",
              "À partir du nouveau b->p si la première case était initialisée",
              "En lisant la dernière case pour retrouver la première",
            ],
            1,
            "Une réallocation réussie invalide les anciens pointeurs vers le bloc. Les valeurs du préfixe commun sont conservées.",
          ),
        ],
      ),
      ProfessionalModule(
        'Chaînes et formats',
        'Une chaîne C est terminée par un octet nul dans une capacité connue. Les fonctions de formatage et de copie demandent taille, retour et terminaison vérifiés.',
        "#include <assert.h>\n#include <stdio.h>\n#include <string.h>\n\nint main(void) {\n    char complet[5], court[4];\n    int n = snprintf(complet, sizeof complet, \"%s:%d\", \"AB\", 7);\n    assert(n == 4 && strcmp(complet, \"AB:7\") == 0);\n    int m = snprintf(court, sizeof court, \"%s:%d\", \"AB\", 7);\n    assert(m == 4 && strcmp(court, \"AB:\") == 0);\n    assert(snprintf(NULL, 0, \"%s:%d\", \"\", 0) == 2);\n    return 0;\n}\n",
        "Écris une fonction qui produit une étiquette seulement si elle tient entièrement. Teste les capacités 0, 4 et 5 pour AB et 7. Ajoute un nom vide et une quantité négative, puis indique si le contrat métier les autorise.",
        'Confondre longueur utile et capacité incluant la terminaison conduit à un dépassement d’un octet.',
        documentTopics: [
          "gnu-c-d73201bd0d7d0c7e1e42",
          "https://man7.org/linux/man-pages/man3/snprintf.3.html",
        ],
        sections: [
          LessonSection(
            "Compter les octets du résultat",
            "Le format %s:%d écrit le nom, le séparateur puis la quantité décimale. La chaîne AB:7 demande quatre octets utiles et un octet nul. Avec une capacité de quatre, le tampon contient A, B, le séparateur et zéro. snprintf renvoie quand même 4, la longueur utile qui aurait été produite sans troncature. À capacité nulle, le calcul de longueur peut utiliser NULL.",
          ),
          LessonSection(
            "Refuser le résultat incomplet",
            "Ce test s’emploie dans une fonction dont tampon désigne une zone de capacite octets. Pour %s, nom désigne une chaîne terminée distincte du tampon. Contrôle le retour négatif avant la conversion en size_t. Le résultat tronqué est à écarter. Pour garder l’ancienne étiquette intacte sur erreur, prépare la nouvelle dans un tampon séparé.",
            code:
                "int ecrit = snprintf(tampon, capacite, \"%s:%d\", nom, quantite);\nif (ecrit < 0 || (size_t)ecrit >= capacite) return 0;\nreturn 1;",
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans court[4], quelle chaîne reste après le formatage de AB et 7 ?",
            ["AB:7", "AB:", "AB"],
            1,
            "Trois octets de texte et le zéro terminal remplissent le tampon.",
          ),
          QuizQuestion(
            "Quel défaut aurait le test ecrit > capacite après le contrôle des valeurs négatives ?",
            [
              "Il laisserait passer le cas ecrit == capacite",
              "Il rejetterait toute chaîne vide",
              "Il doublerait la capacité",
            ],
            0,
            "La longueur renvoyée exclut le zéro final. Quand elle égale la capacité, il manque déjà une place.",
          ),
          QuizQuestion(
            "Le texte ASCII AB:12 doit tenir au complet. Quelle capacité minimale choisir ?",
            ["4", "5", "6"],
            2,
            "Deux lettres, un séparateur et deux chiffres donnent cinq octets utiles. Il faut une sixième case pour le zéro.",
          ),
        ],
      ),
      ProfessionalModule(
        'Structures et modules',
        'Une structure regroupe des données mais peut contenir du padding. Un type opaque cache la représentation et permet de faire évoluer l’implémentation derrière une API stable.',
        "#ifndef INDEX_MOTS_H\n#define INDEX_MOTS_H\n#include <stddef.h>\ntypedef struct IndexMots IndexMots;\nIndexMots *creer(void);\nint ajouter(IndexMots *index);\nsize_t taille(const IndexMots *index);\nvoid detruire(IndexMots *index);\n#endif\n",
        "Dans un dossier neuf, sépare mots.h, mots.c et essai.c. Passe de deux à trois ajouts autorisés en modifiant le seul fichier d’implémentation et ajuste les attentes du test. Étends ensuite le compteur pour mémoriser les mots.",
        'Écrire directement une structure binaire dans un fichier ne constitue pas un format portable.',
        documentTopics: [
          "gnu-c-613fff74cdb704c236ae",
          "gnu-c-27c934cef06b9a76c2d0",
          "gnu-c-18425003de3d890a0401",
        ],
        sections: [
          LessonSection(
            "Une interface sans représentation publique",
            "Enregistre l’exemple dans mots.h. Le client sait qu’IndexMots est une structure et sait manipuler un pointeur. La définition des champs appartient à mots.c. Le compteur représente le nombre de mots acceptés et la limite de deux est un choix de cet atelier. Si la réservation échoue, creer renvoie NULL. Le paramètre de taille doit toujours désigner une instance vivante.",
            code:
                "#include \"mots.h\"\n#include <stdlib.h>\nstruct IndexMots { size_t nombre; };\nIndexMots *creer(void) {\n    IndexMots *p = malloc(sizeof *p);\n    if (p) p->nombre = 0;\n    return p;\n}\nint ajouter(IndexMots *p) {\n    if (!p || p->nombre >= 2) return 0;\n    ++p->nombre;\n    return 1;\n}\nsize_t taille(const IndexMots *p) { return p->nombre; }\nvoid detruire(IndexMots *p) { free(p); }",
          ),
          LessonSection(
            "Vérifier le contrat dans essai.c",
            "Compile avec cc -std=c17 -Wall -Wextra -Werror mots.c essai.c -o essai puis lance ./essai. Le client observe successivement 0 puis 2 et le troisième ajout échoue sans changer le compte. Dans une copie, ajoute sizeof *p à une expression du client. La taille du type y est inconnue. Supprime cet essai de compilation avant de poursuivre.",
            code:
                "#include \"mots.h\"\n#include <assert.h>\nint main(void) {\n    IndexMots *p = creer();\n    if (!p) return 1;\n    assert(taille(p) == 0 && !ajouter(NULL));\n    assert(ajouter(p) && ajouter(p));\n    assert(!ajouter(p) && taille(p) == 2);\n    detruire(p);\n    return 0;\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            "Quelle valeur taille(p) fournit-elle après trois demandes sur un index neuf ?",
            ["2", "3", "0"],
            0,
            "Le troisième appel rencontre la limite et quitte ajouter avant l’incrément.",
          ),
          QuizQuestion(
            "Pourquoi le client ne peut-il pas lire p->nombre avec le seul fichier mots.h ?",
            [
              "La valeur est initialement nulle",
              "Les pointeurs interdisent toute lecture",
              "La liste des membres est définie dans mots.c",
            ],
            2,
            "La déclaration anticipée suffit pour les pointeurs. Le compilateur a besoin de la définition complète pour accéder aux membres.",
          ),
          QuizQuestion(
            "Comment enregistrer le compte pour le relire sur une autre architecture ?",
            [
              "Copier tous les octets de la structure",
              "Définir un format, par exemple des chiffres ASCII suivis d’un saut de ligne",
              "Enregistrer l’adresse renvoyée par creer",
            ],
            1,
            "Le format explicite évite de dépendre de la largeur de size_t, du rangement des octets et du remplissage de la structure.",
          ),
        ],
      ),
      ProfessionalModule(
        "Fichiers et gestion des erreurs",
        "Construis un index de mots qui conserve réellement ses chaînes et leurs occurrences. Le format de cet atelier est borné : au plus 8192 octets, 32 mots distincts, 16 lettres ASCII par mot ; les espaces, tabulations et CR/LF séparent les mots. Les majuscules ASCII sont normalisées en minuscules ; les autres octets sont refusés. Une erreur de lecture au milieu du flux est distincte de la fin normale. L’import prépare un Index candidat puis transfère sa propriété au succès. Toute erreur retournée par replace préserve l’ancien index ; les octets déjà lus ne sont pas remis dans le flux.",
        "/* Standalone bounded word index, C17 contract / C99-compatible syntax.\n   No shallow copy of a live Index. ASCII words only, lowercase canonical.\n   Reader: 1 -> one octet in *byte, 0 -> EOF, -1 -> error. */\n#include <assert.h>\n#include <stddef.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\nenum Status { OK, READ_ERROR, FORMAT_ERROR, LIMIT_ERROR, MEMORY_ERROR };\ntypedef int (*Next)(void *, unsigned char *);\ntypedef struct { void *ctx; void *(*allocate)(void *, size_t); void (*release)(void *, void *); } Alloc;\ntypedef struct { char *word; size_t count; } Word;\ntypedef struct { Word entries[32]; size_t used; } Index;\nstatic void destroy(Index *index, const Alloc *alloc) {\n    size_t i;\n    for (i = 0; i < index->used; ++i) alloc->release(alloc->ctx, index->entries[i].word);\n    *index = (Index){0};\n}\nstatic enum Status add(Index *index, const char *word, const Alloc *alloc) {\n    size_t i, length;\n    char *owned;\n    for (i = 0; i < index->used; ++i) {\n        if (strcmp(index->entries[i].word, word) == 0) {\n            /* Total input <=8192, each word >=1 byte, so count<=8192. */\n            ++index->entries[i].count;\n            return OK;\n        }\n    }\n    if (index->used == 32) return LIMIT_ERROR;\n    length = strlen(word);\n    owned = alloc->allocate(alloc->ctx, length + 1);\n    if (!owned) return MEMORY_ERROR;\n    memcpy(owned, word, length + 1);\n    index->entries[index->used++] = (Word){owned, 1};\n    return OK;\n}\nstatic int by_word(const void *a, const void *b) {\n    return strcmp(((const Word *)a)->word, ((const Word *)b)->word);\n}\nstatic enum Status replace(Next next, void *ctx, Index *out, const Alloc *alloc) {\n    Index candidate = {0};\n    char word[17];\n    size_t length = 0, total = 0;\n    enum Status result = OK;\n    for (;;) {\n        unsigned char byte = 0;\n        int state = next(ctx, &byte);\n        if (state < 0 || state > 1) { result = READ_ERROR; break; }\n        if (state == 1) {\n            if (total == 8192) { result = LIMIT_ERROR; break; }\n            ++total;\n        }\n        if (state == 0 || byte == ' ' || byte == '\\n' || byte == '\\r' || byte == '\\t') {\n            if (length != 0) {\n                word[length] = '\\0';\n                result = add(&candidate, word, alloc);\n                if (result != OK) break;\n                length = 0;\n            }\n            if (state == 0) break;\n        } else {\n            if (byte >= 'A' && byte <= 'Z') byte = (unsigned char)(byte - 'A' + 'a');\n            if (byte < 'a' || byte > 'z') { result = FORMAT_ERROR; break; }\n            if (length == 16) { result = LIMIT_ERROR; break; }\n            word[length++] = (char)byte;\n        }\n    }\n    if (result != OK) { destroy(&candidate, alloc); return result; }\n    if (candidate.used > 1) qsort(candidate.entries, candidate.used, sizeof candidate.entries[0], by_word);\n    destroy(out, alloc);\n    *out = candidate; /* Ownership transfer; no candidate destructor after this. */\n    return OK;\n}\ntypedef struct { const unsigned char *data; size_t length, pos, fail_at; } Bytes;\nstatic int bytes_next(void *ctx, unsigned char *byte) {\n    Bytes *in = ctx;\n    if (in->pos == in->fail_at) return -1; /* Includes failure instead of EOF. */\n    if (in->pos == in->length) return 0;\n    *byte = in->data[in->pos++]; return 1;\n}\ntypedef struct { size_t calls, fail_on, live; } Fault;\nstatic void *allocate(void *ctx, size_t bytes) {\n    Fault *f = ctx;\n    void *p;\n    ++f->calls;\n    if (f->calls == f->fail_on) return NULL;\n    p = malloc(bytes); if (p) ++f->live; return p;\n}\nstatic void release(void *ctx, void *p) {\n    Fault *f = ctx;\n    if (p) { assert(f->live != 0); --f->live; free(p); }\n}\nstatic int self_tests(void) {\n    const unsigned char text[] = \"Chat chien CHAT\";\n    const unsigned char old[] = \"old\";\n    Fault fault = {0};\n    Alloc alloc = {&fault, allocate, release};\n    Index index = {0};\n    Bytes in = {old, sizeof old - 1, 0, (size_t)-1};\n    size_t i;\n    char *saved;\n    assert(replace(bytes_next, &in, &index, &alloc) == OK);\n    saved = index.entries[0].word;\n    /* Every read position, including post-last-byte/EOF, must roll back. */\n    for (i = 0; i <= sizeof text - 1; ++i) {\n        in = (Bytes){text, sizeof text - 1, 0, i};\n        assert(replace(bytes_next, &in, &index, &alloc) == READ_ERROR);\n        assert(index.used == 1 && index.entries[0].word == saved && fault.live == 1);\n    }\n    /* Each distinct-word allocation can fail; duplicates need no allocation. */\n    for (i = 1; i <= 2; ++i) {\n        fault.fail_on = fault.calls + i;\n        in = (Bytes){text, sizeof text - 1, 0, (size_t)-1};\n        assert(replace(bytes_next, &in, &index, &alloc) == MEMORY_ERROR);\n        assert(index.entries[0].word == saved && fault.live == 1);\n    }\n    fault.fail_on = 0;\n    in = (Bytes){(const unsigned char *)\"good ?\", 6, 0, (size_t)-1};\n    assert(replace(bytes_next, &in, &index, &alloc) == FORMAT_ERROR);\n    assert(index.entries[0].word == saved && fault.live == 1);\n    in = (Bytes){(const unsigned char *)\"abcdefghijklmnopq\", 17, 0, (size_t)-1};\n    assert(replace(bytes_next, &in, &index, &alloc) == LIMIT_ERROR);\n    {\n        unsigned char many[100];\n        size_t used = 0;\n        for (i = 0; i < 33; ++i) {\n            many[used++] = (unsigned char)('a' + i / 26);\n            many[used++] = (unsigned char)('a' + i % 26);\n            many[used++] = ' ';\n        }\n        in = (Bytes){many, used, 0, (size_t)-1};\n        assert(replace(bytes_next, &in, &index, &alloc) == LIMIT_ERROR);\n        assert(index.entries[0].word == saved && fault.live == 1);\n    }\n    {\n        unsigned char bytes[8193];\n        memset(bytes, ' ', sizeof bytes);\n        in = (Bytes){bytes, sizeof bytes, 0, (size_t)-1};\n        assert(replace(bytes_next, &in, &index, &alloc) == LIMIT_ERROR);\n        assert(index.entries[0].word == saved && fault.live == 1);\n    }\n    in = (Bytes){text, sizeof text - 1, 0, (size_t)-1};\n    assert(replace(bytes_next, &in, &index, &alloc) == OK && index.used == 2);\n    assert(strcmp(index.entries[0].word, \"chat\") == 0 && index.entries[0].count == 2);\n    assert(strcmp(index.entries[1].word, \"chien\") == 0 && index.entries[1].count == 1);\n    in = (Bytes){NULL, 0, 0, (size_t)-1};\n    assert(replace(bytes_next, &in, &index, &alloc) == OK && index.used == 0);\n    destroy(&index, &alloc); destroy(&index, &alloc);\n    assert(fault.live == 0);\n    puts(\"PASS word index: normal, EOF, each read failure, each allocation, limits\");\n    return 0;\n}\nstatic int file_next(void *ctx, unsigned char *byte) {\n    FILE *file = ctx;\n    const int c = fgetc(file);\n    if (c == EOF) return ferror(file) ? -1 : 0;\n    *byte = (unsigned char)c; return 1;\n}\nint main(int argc, char **argv) {\n    Fault fault = {0};\n    Alloc alloc = {&fault, allocate, release};\n    Index index = {0};\n    FILE *file;\n    enum Status status;\n    size_t i;\n    if (argc == 1) return self_tests();\n    if (argc != 2) { fputs(\"usage: word-index [FILE]\\n\", stderr); return 2; }\n    file = fopen(argv[1], \"rb\");\n    if (!file) { fputs(\"error: open\\n\", stderr); return 1; }\n    status = replace(file_next, file, &index, &alloc);\n    if (fclose(file) != 0 && status == OK) status = READ_ERROR;\n    if (status != OK) {\n        fprintf(stderr, \"error: %d\\n\", (int)status);\n        destroy(&index, &alloc); return 1;\n    }\n    for (i = 0; i < index.used; ++i) {\n        if (printf(\"%s %zu\\n\", index.entries[i].word, index.entries[i].count) < 0) {\n            destroy(&index, &alloc); return 1;\n        }\n    }\n    destroy(&index, &alloc);\n    return fflush(stdout) == 0 ? 0 : 1;\n}\n",
        "Enregistre word_index.c puis compile cc -std=c17 -Wall -Wextra -Wconversion -Werror word_index.c -o word-index. Sans argument, exécute le banc. Avec un chemin, le CLI lit le vrai fichier en rb. Prépare Chat chien CHAT sans fin de ligne et compare son index trié. Teste vide, octet ?, 17 lettres, 33 mots distincts, 8193 octets et chemin absent. Conserve sorties et codes ; n’emploie pas NDEBUG pour les essais.",
        "Remplacer une erreur de lecture par EOF engagerait silencieusement un index tronqué. Conserver l’adresse de word plutôt que copier ses caractères laisserait toutes les entrées dépendre du même tampon local. Un simple compteur live n’est pas une analyse générale des fuites ; il observe seulement les allocations réalisées par cet allocateur. La fermeture du FILE est une responsabilité du CLI et peut encore échouer après le succès de replace. Le CLI détruit alors son résultat local et retourne 1 : l’API d’import ne promet pas d’annuler une fermeture échouée ni un effet disque.",
        documentTopics: [
          "gnu-c-22fbd287cc1827c77551",
          "gnu-c-5ac5b4825472d0446254",
          "gnu-c-2df0ccbcda44f74be4d6",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Les structures, les chaînes terminées, allocation/libération et l’interface .h/.c sont déjà connues. typedef int (*Next)(void*,unsigned char*) nomme une fonction de lecture : ctx désigne son état, *byte reçoit l’octet, le retour distingue 1/octet, 0/fin, -1/erreur. Alloc regroupe deux pointeurs de fonctions et leur contexte emprunté ; le même allocateur doit allouer et libérer chaque mot. argc/argv fournissent les paramètres du petit CLI ; un argument n’est lu qu’après contrôle de argc.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "word[17] garde 16 lettres et un terminateur. add cherche d’abord un doublon : il augmente son compteur sans nouvelle allocation. Pour un nouveau mot, l’allocation de length+1 précède l’ajout à used. Le candidat détruit tous ses mots si la lecture, le format ou l’allocation échoue. qsort compare les chaînes via strcmp, puis l’ancien index est détruit et les pointeurs possédés sont transférés. Aucun autre propriétaire vivant du candidat n’est gardé. Les compteurs d’occurrences ne dépassent pas le nombre d’octets accepté. Le banc refuse chaque position de lecture, y compris la lecture qui aurait annoncé EOF après le dernier octet.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Remplacer une erreur de lecture par EOF engagerait silencieusement un index tronqué. Conserver l’adresse de word plutôt que copier ses caractères laisserait toutes les entrées dépendre du même tampon local. Un simple compteur live n’est pas une analyse générale des fuites ; il observe seulement les allocations réalisées par cet allocateur. La fermeture du FILE est une responsabilité du CLI et peut encore échouer après le succès de replace. Le CLI détruit alors son résultat local et retourne 1 : l’API d’import ne promet pas d’annuler une fermeture échouée ni un effet disque.",
            code: "",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "Banc attendu : PASS word index: normal, EOF, each read failure, each allocation, limits ; code 0. Fichier normal : chat 2 et chien 1, séparés par un espace dans chaque ligne. Vide : aucune ligne. Erreur de lecture, format, limite ou mémoire : code 1 ; chemin absent : error:open/code 1. À chaque panne injectée, le pointeur de old reste identique et live==1 ; après destruction finale live==0.",
            code: "",
          ),
          LessonSection(
            "Vérification",
            "Le 10 décembre 2026, la source exacte a été compilée et exécutée à distance sur Compiler Explorer avec GCC 15.2 x86-64 et -std=c17 -Wall -Wextra -Wconversion -Werror, sans NDEBUG. Le banc sans argument a affiché PASS word index: normal, EOF, each read failure, each allocation, limits et s’est terminé avec le code 0. Cela établit les cas en mémoire et les pannes injectées du banc. Le mode CLI lisant de vrais fichiers, les chemins absents et les erreurs réelles de lecture ou fermeture de FILE restent non testés.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Depuis le format, réécris une bibliothèque opaque et un CLI séparé. Ajoute une table de hachage avec politique de collisions, tout en gardant tri d’export et panne à chaque allocation. Nomme T le nombre d’occurrences, D le nombre de mots distincts et L leur longueur maximale : la recherche linéaire peut demander O(T*D*L) comparaisons de caractères. Mesure séparément le tri des D entrées ; la norme C ne fixe pas un coût universel à qsort. Ajoute enfin un export versionné et tests d’écriture/fermeture/renommage ; le présent projet ne fournit pas de durabilité après panne ni de partage concurrent.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Que fait replace lorsque le lecteur échoue après un mot valide ?",
            [
              "Il conserve l’ancien index et libère le candidat",
              "Il engage forcément le mot partiel",
              "Il réécrit le fichier d’entrée",
            ],
            0,
            "Le code d’erreur déclenche la destruction du candidat avant tout remplacement de out. La position du lecteur peut avoir avancé.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        "Algorithmes et concurrence",
        "Choisir recherche linéaire, tri ou hachage dépend des opérations et de leur coût. Partager un stock ajoute un contrat distinct : deux travailleurs peuvent entrelacer leurs lectures et écritures. Ce laboratoire fixe C17 sous Linux avec pthreads, sans annulation, avec un mutex ordinaire non robuste. pthread_t identifie un thread créé ; pthread_mutex_t est un objet de synchronisation à initialiser puis détruire, sans copie pendant son utilisation. pthread_create lance une fonction void *fonction(void *) et transmet une adresse de contexte. pthread_mutex_lock donne l’accès exclusif, pthread_mutex_unlock le libère ; le test des fonds, le retrait et sa comptabilisation partagent la même section critique. pthread_join attend la terminaison : le parent joint tous les travailleurs créés avant de lire leurs résultats. Les fonctions pthread concernées rendent directement 0 ou un numéro d’erreur, sans passer par errno. Avec trois unités au départ et deux demandes de deux unités, exactement une est acceptée, le stock final vaut un et stock restant + unités retirées reste égal à trois aux frontières protégées.",
        "#define _POSIX_C_SOURCE 200809L\n#include <assert.h>\n#include <errno.h>\n#include <pthread.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/utsname.h>\n\ntypedef struct {\n    pthread_mutex_t mutex; /* Initialized once; never copied while live. */\n    int remaining;\n    int withdrawn;\n} Stock;\ntypedef struct {\n    Stock *stock; /* Borrowed until this worker has been joined. */\n    int accepted;\n    int lock_error; /* Written by this worker, read only after join. */\n} Job;\n\nstatic void report(const char *operation, int error) {\n    fprintf(stderr, \"%s: %s\\n\", operation, strerror(error));\n}\n/* Unknown lock ownership or worker lifetime cannot be cleaned up safely.\n   This small executable stops the PROCESS; this is not a reusable library. */\nstatic _Noreturn void fatal(const char *operation, int error) {\n    report(operation, error);\n    (void)fflush(stderr);\n    _Exit(70);\n}\n\nstatic void *withdraw_two(void *context) {\n    Job *job = context;\n    Stock *stock = job->stock;\n    int error = pthread_mutex_lock(&stock->mutex);\n    if (error != 0) {\n        job->lock_error = error; /* Default non-robust mutex: not acquired. */\n        return NULL;\n    }\n    assert(stock->remaining >= 0 && stock->withdrawn >= 0);\n    assert(stock->remaining + stock->withdrawn == 3);\n    if (stock->remaining >= 2) {\n        stock->remaining -= 2;\n        stock->withdrawn += 2;\n        job->accepted = 1;\n    }\n    assert(stock->remaining >= 0 && stock->withdrawn >= 0);\n    assert(stock->remaining + stock->withdrawn == 3);\n    error = pthread_mutex_unlock(&stock->mutex);\n    if (error != 0) fatal(\"pthread_mutex_unlock (process stopped)\", error);\n    return NULL;\n}\n\nint main(int argc, char **argv) {\n    Stock stock = {.remaining = 3, .withdrawn = 0};\n    Job jobs[2] = {{.stock = &stock}, {.stock = &stock}};\n    pthread_t workers[2];\n    size_t created = 0, joined = 0, i;\n    int error, creation_error = 0, failed = 0;\n    int inject_second = 0;\n    struct utsname system;\n    if (argc == 2 && strcmp(argv[1], \"--fail-create-second\") == 0)\n        inject_second = 1;\n    else if (argc != 1) {\n        fputs(\"usage: stock-threads [--fail-create-second]\\n\", stderr);\n        return 2;\n    }\n    assert(uname(&system) == 0 && strcmp(system.sysname, \"Linux\") == 0);\n    printf(\"ENV %s %s compiler=%s\\n\", system.sysname, system.release, __VERSION__);\n    error = pthread_mutex_init(&stock.mutex, NULL); /* Default, non-robust. */\n    if (error != 0) { report(\"pthread_mutex_init\", error); return 1; }\n    for (i = 0; i < 2; ++i) {\n        if (inject_second && i == 1) error = EAGAIN; /* No second thread. */\n        else error = pthread_create(&workers[i], NULL, withdraw_two, &jobs[i]);\n        if (error != 0) {\n            creation_error = error;\n            report(inject_second ? \"injected pthread_create\" : \"pthread_create\", error);\n            break; /* Join every already-created worker before leaving. */\n        }\n        ++created; /* The handle is valid only after successful creation. */\n    }\n    for (i = 0; i < created; ++i) {\n        error = pthread_join(workers[i], NULL);\n        if (error != 0) fatal(\"pthread_join (process stopped)\", error);\n        ++joined;\n    }\n    /* No worker remains: reading their results and the stock is now safe. */\n    for (i = 0; i < joined; ++i) {\n        if (jobs[i].lock_error != 0) {\n            report(\"pthread_mutex_lock\", jobs[i].lock_error);\n            failed = 1;\n        }\n    }\n    assert(stock.remaining >= 0 && stock.withdrawn >= 0);\n    assert(stock.remaining + stock.withdrawn == 3);\n    if (!failed) {\n        const int expected = created == 0 ? 0 : 1;\n        assert(stock.remaining == 3 - 2 * expected && stock.withdrawn == 2 * expected);\n        assert(jobs[0].accepted + jobs[1].accepted == expected);\n        assert(joined == created);\n        if (creation_error == 0) assert(created == 2);\n        else if (inject_second) assert(created == 1);\n    }\n    error = pthread_mutex_destroy(&stock.mutex); /* All joined, unlocked. */\n    if (error != 0) { report(\"cleanup pthread_mutex_destroy\", error); failed = 1; }\n    if (!failed) {\n        printf(\"%s remaining=%d withdrawn=%d accepted=%d created=%zu joined=%zu\\n\",\n            creation_error ? (inject_second ? \"CLEANUP injected-create\" : \"CLEANUP create-error\")\n                           : \"PASS C pthreads\",\n            stock.remaining, stock.withdrawn,\n            jobs[0].accepted + jobs[1].accepted, created, joined);\n    }\n    if (fflush(stdout) != 0) failed = 1;\n    return creation_error || failed ? 1 : 0;\n}\n",
        "Enregistre stock_threads.c. Dans le laboratoire Linux, compile cc -std=c17 -Wall -Wextra -Wpedantic -Wconversion -Werror -pthread stock_threads.c -o stock-threads puis lance ./stock-threads après compilation réussie, sans NDEBUG. Vérifie remaining=1, withdrawn=2, accepted=1, created=2, joined=2. Lance ./stock-threads --fail-create-second : le code 1 est attendu, avec created=1 et joined=1 ; cette option simule un refus avant le second pthread_create. Depuis le contrat, construis ensuite une variante partant de cinq unités et deux demandes de trois unités : un seul succès, deux unités restantes, invariant restant+retiré==5. Garde la jonction de chaque thread créé et les diagnostics séparés. Compare séparément le coût d’une recherche linéaire, d’un index trié et d’une table de hachage ; le mutex ne choisit pas l’algorithme à ta place.",
        "Verrouiller uniquement la soustraction laisse le test des fonds hors protection : deux décisions pourraient être prises à partir du même état. volatile ne supprime ni une course de données ni ce défaut de protocole. Une course de données est un comportement indéfini, pas une expérience numérique dont on pourrait prédire une sortie. Le blocage sur un mutex ou sur join est une attente autorisée, sans échéance ni équité promises ; une attente circulaire est un interblocage. Ne détruis pas un mutex tant qu’un travailleur pourrait encore y accéder. Le petit exécutable choisit l’arrêt du processus si unlock ou join échoue ; il ne prétend pas récupérer proprement un verrou de propriété inconnue.",
        documentTopics: [
          "https://man7.org/linux/man-pages/man3/pthread_create.3.html",
          "https://man7.org/linux/man-pages/man3/pthread_join.3.html",
          "https://pubs.opengroup.org/onlinepubs/9799919799/functions/pthread_mutex_lock.html",
          "https://pubs.opengroup.org/onlinepubs/9799919799/functions/pthread_mutex_destroy.html",
        ],
        sections: [
          LessonSection(
            "Préalables locaux et cible Linux",
            "Fonctions, adresses, `void *`, structures, champs et tableaux viennent des modules précédents. Le laboratoire ajoute les threads **POSIX sous Linux**, à un programme C17 compilé avec `-pthread`. Il n’utilise pas l’API optionnelle C `<threads.h>`. Un thread est un chemin d’exécution qui partage la mémoire du processus avec les autres threads. L’OS peut les entrelacer sur un cœur ou les exécuter en parallèle. Leurs arguments et objets partagés doivent rester vivants jusqu’à leur terminaison. Il n’y a ici ni annulation de thread, ni signal de récupération, ni mutex robuste.\n\n`pthread_t` sert à conserver un identifiant de thread créé, sans supposer sa représentation ni le convertir en entier pour l’afficher. `pthread_mutex_t` désigne un objet de synchronisation : initialise-le une fois, utilise la même adresse et détruis-le après sa dernière utilisation ; ne copie pas la structure `Stock` contenant un mutex vivant. `Stock` contient aussi `remaining` et `withdrawn`. Chaque `Job` emprunte l’adresse du même `Stock`, mais possède ses propres résultats `accepted` et `lock_error`. Le parent construit ces objets avant les créations et les conserve jusqu’aux jonctions.",
            code: "",
          ),
          LessonSection(
            "Créer et rejoindre les travailleurs",
            "`pthread_create(&workers[i], NULL, withdraw_two, &jobs[i])` rend 0 au succès et écrit alors un identifiant valide. `NULL` demande les attributs par défaut, dont un thread joignable. La fonction d’entrée doit avoir le type `void *fonction(void *)` : `withdraw_two` reçoit le contexte, le convertit en `Job *`, puis rend `NULL` car son résultat détaillé reste dans le `Job`. Aucune fonction n’est convertie en pointeur d’objet. Un échec de création ne rend pas le handle utilisable, donc `created` avance seulement après un succès.\n\n`pthread_join(workers[i], NULL)` attend ce travailleur et confirme sa terminaison ; `NULL` signifie qu’on ne collecte pas sa valeur de retour `void *`. Le parent joint tous les handles créés **avant** de lire les `Job` et le stock. Les écritures des travailleurs sont alors accessibles sans course avec leur exécution. Les travailleurs n’attendent pas une action que le parent aurait reportée après ces jonctions. Un thread est joint une seule fois.",
            code: "",
          ),
          LessonSection(
            "Protéger la décision et l’invariant",
            "`pthread_mutex_init(&stock.mutex, NULL)` initialise le mutex par défaut, non robuste, d’abord déverrouillé. `pthread_mutex_lock` l’acquiert ; s’il est déjà détenu par l’autre travailleur, l’appel peut bloquer jusqu’à sa disponibilité. Seul le détenteur accède au stock pendant la période protégée et appelle `pthread_mutex_unlock` pour le libérer. Sous ce même verrou, le programme teste `remaining >= 2`, soustrait 2, ajoute 2 à `withdrawn` et note l’acceptation. Le premier gagnant laisse 1 unité ; le second relit 1 après acquisition et refuse. Quel travailleur gagne n’est pas fixé.\n\nAux entrées et sorties des sections critiques et dans les observations après jonction, `remaining >= 0`, `withdrawn >= 0` et `remaining + withdrawn == 3`. Entre les deux affectations, la relation peut être momentanément incomplète, mais aucun autre utilisateur de ce mutex ne peut l’observer. La protection porte donc sur toute la décision métier et ses écritures. Deux entiers `volatile` ou une protection limitée à la seule soustraction ne remplaceraient pas ce protocole.",
            code: "",
          ),
          LessonSection(
            "Erreurs, durée de vie et nettoyage",
            "Les fonctions pthread utilisées rendent **directement 0 ou un numéro d’erreur** ; elles n’emploient pas la convention `-1` avec `errno`. Le programme conserve ce retour et appelle `strerror(error)` pour le diagnostic. Si l’initialisation échoue, aucun travailleur n’est lancé et aucun mutex non initialisé n’est détruit. Si une création échoue, la boucle s’arrête et joint tous les travailleurs déjà créés avant de détruire le mutex déverrouillé. Il n’y a pas d’annulation des retraits déjà effectués : un refus de seconde création peut laisser le premier retrait engagé.\n\nSi `lock` échoue sur notre mutex non robuste, le travailleur ne touche pas au stock et note l’erreur dans son propre `Job`. Le parent lira ce diagnostic après les jonctions et rendra un échec. Si `unlock` ou `join` échoue, l’exécutable ne connaît plus de chemin de nettoyage sûr : il émet un diagnostic puis termine **tout le processus** avec `_Exit(70)`. Cette fonction de `<stdlib.h>` ne déroule pas les nettoyages ni ne vide automatiquement les tampons ; le code tente donc de vider `stderr` avant l’arrêt. Cette politique est limitée au petit exécutable, pas une API de bibliothèque réutilisable. On ne retourne pas d’une portée en laissant un travailleur accéder à son ancien contexte et on ne détruit pas un mutex possiblement encore utilisé. Une erreur de `destroy`, effectué après toutes les jonctions, possède son diagnostic de nettoyage. Ces erreurs réelles de verrouillage et de jonction ne sont pas provoquées par le banc livré.",
            code: "",
          ),
          LessonSection(
            "Attente, course et interblocage",
            "Attendre le mutex est un blocage normal pour obtenir l’accès ; attendre `join` sert à confirmer la fin. Aucune échéance, équité ou identité de gagnant n’est promise. Une course de données correspond à des accès concurrents non synchronisés avec une écriture : elle rend le comportement C indéfini. Un interblocage est une attente qui ne peut plus progresser, par exemple si le parent gardait le mutex pendant `join` alors que le travailleur en a besoin. Le programme n’a qu’un verrou, aucune acquisition imbriquée et ne le garde pas pendant la jonction. N’enlève pas sa synchronisation pour attribuer ensuite un résultat prétendument défini à une course.",
            code: "",
          ),
          LessonSection(
            "Commandes, observations et limites",
            "Enregistre le fichier complet sous `stock_threads.c`. Relève `cc --version` et `uname -sr`. Compile `cc -std=c17 -Wall -Wextra -Wpedantic -Wconversion -Werror -pthread stock_threads.c -o stock-threads`, sans `NDEBUG`, puis lance `./stock-threads` après compilation réussie. Les assertions du scénario normal exigent `remaining=1 withdrawn=2 accepted=1 created=2 joined=2`, puis le mutex est détruit. Lance aussi `./stock-threads --fail-create-second` : cette option **simule** `EAGAIN` avant le deuxième appel de création, sans lancer ce deuxième thread. Elle conserve la première création réelle, son retrait et sa jonction ; `created=1 joined=1`, diagnostic d’injection et code 1 sont attendus.\n\nLe 11 décembre 2026, le programme final a été compilé et exécuté dans le bac Compiler Explorer avec GCC 15.2 x86-64, les options ci-dessus et Linux `7.0.0-1021-aws`. Le cas normal a rendu 0 avec la ligne `PASS C pthreads remaining=1 withdrawn=2 accepted=1 created=2 joined=2`. Le cas injecté a rendu 1, avec `CLEANUP injected-create remaining=1 withdrawn=2 accepted=1 created=1 joined=1` et son diagnostic. Il s’agit de vrais threads Linux, avec un refus de création simulé dans le second cas. Aucun épuisement réel de ressources, échec de mutex/jonction, tous les ordonnancements ou rapport ThreadSanitizer n’est revendiqué. Aucun binaire n’a été exécuté localement sous Windows.",
            code: "",
          ),
          LessonSection(
            "Construction autonome et coût des algorithmes",
            "Repars du cahier des charges avec cinq unités et deux demandes de trois unités. Garde exactement un retrait, stock final deux et relation `remaining+withdrawn==5` aux frontières protégées. Documente chaque objet partagé, sa durée de vie, son verrou et l’endroit où le parent peut le lire. Ajoute un test de création partielle sans déplacer le contexte avant `join`. Compare séparément recherche linéaire, recherche dans une collection triée et hachage pour ton index : ces coûts dépendent des opérations et des données, tandis que le mutex règle l’accès partagé. Ce laboratoire introduit la notion manquante de concurrence ; il ne prétend pas livrer un service multithread complet.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pourquoi tester le stock et retirer les deux unités sous le même mutex ?",
            [
              "Pour rendre la décision et ses écritures indivisibles pour les autres utilisateurs de ce mutex",
              "Pour imposer que le travailleur 0 gagne toujours",
              "Pour remplacer toutes les validations métier",
            ],
            0,
            "Le second travailleur acquiert le mutex après la libération du premier et teste alors le nouvel état. L’identité du gagnant reste libre ; le résultat global du scénario est fixé.",
          ),
          QuizQuestion(
            "Le second pthread_create rend EAGAIN. Que faire du premier travailleur déjà créé ?",
            [
              "Détruire immédiatement son mutex",
              "Le joindre avant de lire son résultat et de détruire le mutex",
              "Joindre aussi le handle non initialisé du second",
            ],
            1,
            "Le compteur created avance seulement après un succès. Le programme joint exactement ces handles, conserve la première erreur de création et rend 1 après le nettoyage possible.",
          ),
          QuizQuestion(
            "Un retour non nul de pthread_mutex_lock dans ce laboratoire contient quoi ?",
            [
              "Le nombre d’octets transférés",
              "Toujours -1 et une cause dans errno",
              "Un numéro d’erreur directement renvoyé par la fonction",
            ],
            2,
            "Le code enregistre la valeur de retour et utilise strerror(error). Le mutex par défaut est ici non robuste ; les règles spéciales d’un mutex robuste ne font pas partie du laboratoire.",
          ),
        ],
      ),
      ProfessionalModule(
        'Diagnostic et livraison C',
        'Avertissements, analyse dynamique et tests se complètent. Les sanitizers détectent certains défauts dans les chemins exécutés ; les contrats et la revue restent nécessaires.',
        "#include <stddef.h>\n#include <stdio.h>\n\nsize_t premier_pair(const int *v, size_t n) {\n    for (size_t i = 0; i < n; ++i)\n        if (v[i] % 2 == 0) return i;\n    return n;\n}\nint main(void) {\n    const int v[] = {3, 5, -2};\n    if (premier_pair(NULL, 0) != 0) return 1;\n    if (premier_pair(v, 2) != 2) return 2;\n    if (premier_pair(v, 3) != 2) return 3;\n    if (premier_pair(v + 2, 1) != 0) return 4;\n    puts(\"4 cas valides\");\n    return 0;\n}\n",
        "Lance le banc sur une machine disposant de Clang et des bibliothèques de diagnostic. Introduis une erreur logique en remplaçant return i par return 0. Identifie le premier cas en échec, rétablis la fonction et ajoute un test avec deux valeurs paires.",
        'L’absence de défaut détecté sur quelques entrées ne prouve pas l’absence de comportement indéfini.',
        documentTopics: [
          "https://releases.llvm.org/18.1.8/tools/clang/docs/AddressSanitizer.html",
          "https://releases.llvm.org/18.1.8/tools/clang/docs/UndefinedBehaviorSanitizer.html",
        ],
        sections: [
          LessonSection(
            "Relier chaque retour à une observation",
            "Le résultat est l’indice du premier pair ou n si aucun n’existe. Sur les deux premiers éléments du tableau, 2 représente l’absence. Sur les trois, 2 désigne −2. Une longueur de zéro autorise NULL car la boucle ne lit aucune case. Enregistre le programme dans test.c. Le retour de main indique le premier scénario en échec.",
          ),
          LessonSection(
            "Comparer le diagnostic et le verdict du banc",
            "Compile et lie avec le pilote clang. Les options de diagnostic demandent les bibliothèques correspondantes sur la cible. Si elles manquent, note le diagnostic de compilation ou d’édition de liens. Le programme initial doit afficher « 4 cas valides ». Avec le retour forcé à zéro, le troisième contrôle arrête le programme avec le code 3. Cette faute de calcul peut passer inaperçue lors d’un contrôle mémoire.",
            code:
                "clang -std=c17 -Wall -Wextra -Wconversion -g -O1 -fsanitize=address,undefined -fno-omit-frame-pointer test.c -o test && ./test\necho \"\$?\"",
          ),
          LessonSection(
            "Préparer les mesures",
            "Recompile séparément avec optimisation pour la mesure. Pour chaque taille, prévois trois séries avec le premier pair en tête, à la fin ou absent. Vérifie les résultats avant de chronométrer, consomme les indices obtenus et rapporte les répétitions et la dispersion. Sépare les mesures de ce programme des résultats du projet complet.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Que signifie le résultat 2 pour premier_pair(v, 2) ?",
            [
              "L’élément −2 a été examiné",
              "Le tableau contient deux nombres pairs",
              "Aucun pair dans les deux éléments fournis",
            ],
            2,
            "La longueur est 2. Seuls les indices 0 et 1 sont examinés et les deux entiers sont impairs.",
          ),
          QuizQuestion(
            "Quel code renvoie le banc si la fonction renvoie toujours 0 dès qu’elle trouve un pair ?",
            ["0", "3", "4"],
            1,
            "Le cas vide et la recherche infructueuse passent. Le troisième contrôle attend 2 et reçoit 0.",
          ),
          QuizQuestion(
            "Pourquoi séparer une mesure de vitesse du lancement instrumenté ?",
            [
              "Les contrôles supplémentaires modifient le coût mesuré",
              "La compilation optimisée rend les contrôles inutiles",
              "Un seul appel suffit à obtenir le coût réel",
            ],
            0,
            "Les outils ajoutent du travail. Annonce la configuration utilisée et compare des séries équivalentes.",
          ),
        ],
      ),
    ],
  ),
  'cpp': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Compilateur C++20, système de build fixé, débogueur, tests et sanitizers. '
        'Les exemples utilisent la bibliothèque standard et des contrats de durée de vie explicites.',
    reference: 'https://en.cppreference.com/w/cpp',
    project: 'Gestionnaire d’index et traitement de documents C++',
    requirements: [
      'Choisir valeurs, références et propriétaires avec invariants documentés.',
      'Utiliser RAII, conteneurs et erreurs sans fuite ni accès expiré.',
      'Tester invalidation, exceptions, algorithmes et concurrence.',
      'Livrer build, mesures et API stable.',
    ],
    modules: [
      ProfessionalModule(
        'Valeurs, types et initialisation',
        'Les initialisations et conversions déterminent représentation et coût. const restreint les modifications via un accès ; auto infère un type mais peut copier une valeur.',
        'const int limite{10};\nstd::string nom{"atelier"};\nauto copie = nom;\nconst auto& vue = nom;',
        'Trace copies et références puis choisis les types d’un index de documents.',
        'auto sans référence peut copier un objet alors qu’une vue était attendue.',
        documentTopics: [
          'cpp-reference-b33b4bf076d9773c3bfc',
          'cpp-reference-569daf91fd4bbcb2624c',
          'cpp-reference-956c7b1d82490ad70508',
          'cpp-reference-023aee3997f4ab5886d9',
          'cpp-reference-71a769e88a6b2ef3e475',
        ],
        sections: [
          LessonSection(
            'Valeur copiée et vue empruntée',
            'std::string possède ici ses caractères. auto copie = nom déduit '
                'un std::string et construit une copie indépendante. const auto& '
                'vue = nom déduit une référence constante : elle lit le même objet '
                'sans en prendre la propriété. std::string_view est également une '
                'vue non propriétaire ; elle n’allonge pas la vie de la chaîne. '
                'Choisis une valeur possédée quand le résultat doit survivre à sa '
                'source, et une référence ou une vue seulement quand leur durée de '
                'vie est garantie.',
            code:
                '#include <iostream>\n#include <string>\n#include <string_view>\n\nint main() {\n  std::string nom{"atelier"};\n  auto copie = nom;\n  const auto& reference = nom;\n  std::string_view vue{nom};\n  nom += "-1";\n  std::cout << copie << " | " << reference << " | " << vue << "\\n";\n}',
          ),
          LessonSection(
            'Compiler et observer la durée de vie',
            'Enregistre le programme dans valeurs.cpp. Avec un compilateur '
                'C++20 disponible : c++ -std=c++20 -Wall -Wextra -Wpedantic '
                'valeurs.cpp -o valeurs puis lance ./valeurs. La copie doit afficher '
                'atelier ; la référence et la vue affichent atelier-1, car elles '
                'observent nom après sa modification. Ne retourne jamais une '
                'string_view vers une chaîne locale détruite au retour de la fonction. '
                'Le succès de compilation ne vérifie pas toutes les durées de vie : '
                'suis la propriété dans le code appelant.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait auto copie = nom avec un std::string ?',
            [
              'Crée une valeur std::string indépendante',
              'Crée automatiquement un pointeur propriétaire partagé',
              'Prolonge la vie de nom après sa destruction',
            ],
            0,
            'L’inférence de auto ne rajoute pas une référence. Ici le nouvel objet chaîne reçoit une copie de la valeur.',
          ),
          QuizQuestion(
            'Quelle condition rend une std::string_view sûre à lire ?',
            [
              'Sa chaîne source demeure vivante et n’est pas invalidée pendant la lecture',
              'La vue a été déclarée const',
              'Le programme a compilé une fois',
            ],
            0,
            'string_view ne possède pas le stockage. const limite certaines modifications via cette vue, sans garantir la durée de vie de la source.',
          ),
        ],
      ),
      ProfessionalModule(
        'Références et durées de vie',
        'Une référence ou une vue n’est pas propriétaire. Elle doit rester limitée à la durée de vie des données observées et aux opérations qui ne les invalident pas.',
        'std::string texte = "atelier";\nstd::string_view vue{texte};\n// vue reste utilisable tant que son stockage demeure valide.',
        'Documente la durée de vie de chaque paramètre et résultat de vue.',
        'Retourner une string_view vers une chaîne locale crée une vue expirée.',
        documentTopics: [
          "cpp-reference-945b07a018f648db8fa1",
          "cpp-reference-81ff6bdbc445118ccbb2",
          "cpp-reference-165c08a3db598aaa7b89",
          "cpp-reference-4d8fe1d0c4c4fb4b165f",
          "cpp-reference-851b7d35f7e9f688ea3f",
          "cpp-reference-076302cb0ad3f8bc9b9c",
        ],
        sections: [
          LessonSection(
            "Qui possède les caractères du titre ?",
            "Enregistre ce programme dans vue.cpp. Dans la chaîne « doc:mer », les quatre premiers caractères forment un préfixe. Compte les positions à partir de zéro et repère celle du m. La fonction titre reçoit une copie de la vue et renvoie une autre vue sur la fin du même texte.",
            code:
                "#include <cstddef>\n#include <iostream>\n#include <stdexcept>\n#include <string>\n#include <string_view>\n\nstd::string_view titre(std::string_view ligne, std::size_t debut) {\n    return ligne.substr(debut);\n}\n\nint main() {\n    std::string texte = \"doc:mer\";\n    auto vue = titre(texte, 4);\n    std::cout << vue << '\\n';\n    texte[4] = 'M';\n    std::cout << vue << '\\n';\n    std::cout << '[' << titre(texte, texte.size()) << \"]\\n\";\n    try {\n        std::cout << titre(texte, 8) << '\\n';\n    } catch (const std::out_of_range&) {\n        std::cout << \"hors limites\\n\";\n    }\n}",
          ),
          LessonSection(
            "Suivre le m jusqu’à sa modification",
            "texte possède les sept caractères. Le paramètre ligne disparaît au retour, mais vue désigne encore les trois derniers caractères de texte. L’affectation par operator[] modifie le premier de ces trois caractères sur place. Relis la même vue après cette écriture. Si une opération réalloue la chaîne, reconstruis la vue depuis le nouveau stockage avant toute lecture. Si le titre doit survivre à texte, construis une std::string à partir de la vue encore valide.",
          ),
          LessonSection(
            "Vérifier les deux côtés de la borne",
            "Compile avec clang++ -std=c++20 vue.cpp -o vue puis lance ./vue. Le cas courant donne mer puis Mer sur deux lignes. À la limite, le début 7 coïncide avec la fin et la troisième ligne vaut []. Pour le début 8, substr lève std::out_of_range et le gestionnaire affiche hors limites. Cette erreur de position se teste avec un propriétaire vivant. Une lecture après destruction aurait un comportement indéfini.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec texte égal à « doc:mer », on exécute auto v = titre(texte, 5) puis texte[6] = 's'. Que donne l’affichage de v ?",
            ["er", "es", "mes"],
            1,
            "La vue commence au e d’indice 5 et couvre deux caractères. Le r d’indice 6 devient s dans le stockage que v observe toujours.",
          ),
          QuizQuestion(
            "Dans auto v = titre(std::string{\"doc:mer\"}, 4), pourquoi lire v à l’instruction suivante est-il incorrect ?",
            [
              "Le préfixe occupe cinq caractères.",
              "substr renvoie une vue sur une copie interne de ligne.",
              "La chaîne temporaire est détruite à la fin de l’expression complète.",
            ],
            2,
            "Le temporaire possède le tampon pendant l’appel. Copier la vue ne prolonge pas sa vie. Nomme la chaîne dans une portée qui couvre toutes les lectures de v.",
          ),
          QuizQuestion(
            "Un index doit conserver chaque titre après la réutilisation du tampon qui reçoit la ligne suivante. Que faut-il stocker dès la lecture ?",
            [
              "Une std::string construite avec le contenu de la vue.",
              "Une copie de la std::string_view dans un vecteur réservé.",
              "Une référence constante au tampon de lecture.",
            ],
            0,
            "La chaîne possède une copie des caractères au moment de l’insertion. Réserver le vecteur stabilise ses propres éléments, tandis que le tampon de lecture peut encore changer ou disparaître.",
          ),
        ],
      ),
      ProfessionalModule(
        'RAII et pointeurs intelligents',
        'RAII lie une ressource à un objet dont le destructeur assure le nettoyage. unique_ptr exprime une possession exclusive ; shared_ptr introduit une propriété partagée et ses coûts.',
        "#include <memory>\n#include <string>\n#include <vector>\n\nint main() {\n    using Index = std::vector<std::string>;\n    auto index = std::make_unique<Index>();\n    index->push_back(\"atelier\");\n    return index->size() == 1 ? 0 : 1;\n}",
        'Écris un composant propriétaire sans new/delete dispersés et teste les sorties par exception.',
        'Un cycle de shared_ptr peut conserver des objets indéfiniment sans lien faible ou autre conception.',
        documentTopics: [
          "cpp-reference-b33b4bf076d9773c3bfc",
          "cpp-reference-023aee3997f4ab5886d9",
          "cpp-reference-ec05eef56ac43742d4fd",
          "cpp-reference-cc6201e3e02f6034215a",
          "cpp-reference-c98447d2252fe6229504",
          "cpp-reference-73c784c9745e06311430",
          "cpp-reference-72b6243085a67ff49bd6",
        ],
        sections: [
          LessonSection(
            "Compter les destructions d’un index de travail",
            "Dans l’exemple initial, make_unique construit le vecteur et renvoie son propriétaire exclusif. Pour observer le moment du nettoyage, écris ce second programme dans raii.cpp. Chaque destruction d’un Index incrémente un compteur commun. Avant de lancer le programme, note pour chaque appel si l’exécution atteint make_unique.",
            code:
                "#include <initializer_list>\n#include <iostream>\n#include <memory>\n#include <stdexcept>\n\nstruct Index {\n    inline static int destructions = 0;\n    ~Index() { ++destructions; }\n};\n\nvoid charger(int lignes) {\n    if (lignes == 0) return;\n    auto index = std::make_unique<Index>();\n    if (lignes < 0) throw std::invalid_argument(\"lignes\");\n}\n\nint main() {\n    for (int n : {2, 0, -1}) {\n        try {\n            charger(n);\n            std::cout << \"ok \";\n        } catch (const std::invalid_argument&) {\n            std::cout << \"refus \";\n        }\n        std::cout << Index::destructions << '\\n';\n    }\n}",
          ),
          LessonSection(
            "Remonter de la sortie au propriétaire",
            "La variable locale index contient un unique_ptr. À la fin de charger, sa destruction entraîne celle de l’Index détenu. Le retour anticipé pour zéro précède toute acquisition. Pour simuler un échec en cours de travail, le contrôle des valeurs négatives arrive après l’acquisition. L’exception remonte jusqu’au catch de main en détruisant d’abord le propriétaire local. Le compteur reste lisible car il appartient à la classe.",
          ),
          LessonSection(
            "Lire le compteur après chaque appel",
            "Exécute clang++ -std=c++20 raii.cpp -o raii puis ./raii. Le cas courant 2 donne ok 1. À la limite 0, tu lis encore ok 1. L’erreur −1 donne refus 2. Déplace maintenant le contrôle des valeurs négatives avant make_unique et recompile. La dernière ligne devient refus 1 car ce chemin n’acquiert plus de ressource.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans le programme d’origine, que vaut le compteur après trois appels successifs avec −2, −3 et 0 si main intercepte chaque refus ?",
            ["0", "3", "2"],
            2,
            "Chacun des deux appels négatifs construit un Index puis déclenche son nettoyage en remontant la pile. Le dernier appel sort avant la construction.",
          ),
          QuizQuestion(
            "Quelqu’un ajoute index.release() juste avant le throw et ignore la valeur renvoyée. Pourquoi le compteur ne progresse-t-il plus sur ce chemin ?",
            [
              "release rend le pointeur brut et retire la responsabilité de destruction au unique_ptr.",
              "Le catch interrompt les destructions dès qu’il reconnaît le type.",
              "release détruit l’objet et remet son compteur statique à zéro.",
            ],
            0,
            "Le unique_ptr est désormais vide. Le pointeur rendu a été perdu et l’Index fuit. Supprimer cet appel suffit pour rétablir la destruction automatique.",
          ),
          QuizQuestion(
            "Un dossier détient ses documents par shared_ptr. Chaque document doit pouvoir retrouver son dossier s’il existe encore, sans le maintenir en vie. Quel lien retour choisir ?",
            [
              "Un shared_ptr copié depuis celui du dossier.",
              "Un weak_ptr dont on contrôle le résultat de lock() avant utilisation.",
              "Un unique_ptr construit avec l’adresse obtenue par get().",
            ],
            1,
            "Le lien faible laisse le dernier propriétaire fort détruire le dossier. lock() fournit temporairement une possession partagée ou un pointeur vide. Un lien fort dans les deux sens formerait un cycle.",
          ),
        ],
      ),
      ProfessionalModule(
        'Classes et sémantique de valeur',
        'Les invariants sont établis par la construction et préservés par les méthodes. La règle de zéro préfère déléguer les ressources à des membres qui les gèrent correctement.',
        'class Stock {\n  int valeur_;\npublic:\n  explicit Stock(int n) : valeur_(n) { if (n < 0) throw std::invalid_argument("stock"); }\n};',
        'Modélise un objet valeur et compare copie, déplacement et identité.',
        'Un constructeur qui laisse un invariant invalide reporte le défaut dans toutes les opérations suivantes.',
        documentTopics: [
          "cpp-reference-8264c9051f0f58dcc7f8",
          "cpp-reference-bb546a7800fda9cc0144",
          "cpp-reference-a3c839f4fa776017c559",
          "cpp-reference-9fe5554a22d2fb5bfe0e",
          "cpp-reference-f6500cde49b135885d80",
          "cpp-reference-569daf91fd4bbcb2624c",
          "cpp-reference-828f416f6d14c3358831",
        ],
        sections: [
          LessonSection(
            "Donner une valeur à un lot de pages",
            "Dans stock.cpp, complète l’idée du constructeur Stock en imposant une quantité positive ou nulle après chaque opération réussie. Le constructeur refuse un stock initial négatif. La méthode retirer vérifie les deux bornes avant de soustraire. En cas de refus, elle rend false et laisse le stock intact.",
            code:
                "#include <iostream>\n#include <stdexcept>\n#include <utility>\n\nclass Stock {\n    int n_;\npublic:\n    explicit Stock(int n) : n_(n) {\n        if (n < 0) throw std::invalid_argument(\"stock\");\n    }\n    int reste() const { return n_; }\n    bool retirer(int k) {\n        if (k < 0 || k > n_) return false;\n        n_ -= k;\n        return true;\n    }\n};\n\nint main() {\n    Stock a(3);\n    Stock b = a;\n    b.retirer(2);\n    Stock c = std::move(b);\n    std::cout << a.reste() << ' ' << b.reste() << ' ' << c.reste() << '\\n';\n    c.retirer(1);\n    std::cout << c.reste() << '\\n';\n    if (!c.retirer(1)) std::cout << \"refus \" << c.reste() << '\\n';\n    try { Stock invalide(-1); }\n    catch (const std::invalid_argument&) { std::cout << \"stock invalide\\n\"; }\n}",
          ),
          LessonSection(
            "Distinguer l’identité et le contenu",
            "Dessine une case par objet. b reçoit sa propre copie de l’entier de a. Après le retrait, ces cases contiennent 3 et 1. std::move(b) autorise le constructeur de déplacement à utiliser b comme source. Ici, le déplacement implicite du seul membre int en copie la valeur et b garde 1. Pour un membre std::string déplacé, son contenu resterait valide mais pourrait être différent. La règle de zéro laisse au compilateur la copie, le déplacement et la destruction quand les membres en assurent déjà la sémantique.",
          ),
          LessonSection(
            "Contrôler les retraits et le constructeur",
            "Compile avec clang++ -std=c++20 stock.cpp -o stock puis exécute ./stock. Le cas courant affiche 3 1 1. Le retrait exact de la dernière page atteint la limite 0. Une page de plus produit refus 0. L’erreur de construction donne stock invalide et aucun objet invalide utilisable ne sort du bloc try.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Que devient la première ligne si l’on remplace Stock b = a par Stock& b = a en gardant le même retrait et le même déplacement ?",
            ["1 1 1", "3 1 1", "1 0 1"],
            0,
            "b est alors un autre nom de a. Le retrait porte sur leur unique entier. Construire c à partir de cet entier laisse sa valeur à 1.",
          ),
          QuizQuestion(
            "Une variante calcule n_ -= k avant de renvoyer n_ >= 0. Pour un stock de 2 et une demande de 3, quel défaut observe-t-on ?",
            [
              "Le constructeur est rappelé avec −1 et lève une exception.",
              "La méthode renvoie false, mais l’objet conserve −1.",
              "Le retour false annule automatiquement la soustraction.",
            ],
            1,
            "Le membre a déjà été modifié quand la comparaison échoue. Tester k avant la soustraction préserve l’invariant et empêche aussi qu’un retrait négatif augmente le stock.",
          ),
          QuizQuestion(
            "On ajoute à Stock un historique de retraits. Chaque copie doit pouvoir s’enrichir indépendamment. Quel membre conserve cette propriété avec les opérations implicites ?",
            [
              "Une référence à un historique modifiable partagé.",
              "Un shared_ptr vers le même historique modifiable.",
              "Un std::vector<int> détenu par valeur.",
            ],
            2,
            "La copie du vecteur duplique ses éléments entiers. Les deux historiques peuvent ensuite évoluer séparément. Avec un lien partagé, les deux objets pourraient modifier la même collection.",
          ),
        ],
      ),
      ProfessionalModule(
        'Conteneurs et invalidation',
        'Les conteneurs ont des garanties différentes de stabilité des références et itérateurs. Une croissance de vector peut déplacer ses éléments et invalider les accès conservés.',
        'std::vector<int> valeurs{1, 2, 3};\nvaleurs.reserve(10);\nvaleurs.push_back(4);',
        'Démontre une invalidation puis remplace un accès fragile par un contrat adapté.',
        'Conserver une référence à un élément de vector pendant une réallocation produit un accès expiré.',
        documentTopics: [
          "cpp-reference-e184c1a692980de15cc5",
          "cpp-reference-93cd71ef63554edc4e90",
          "cpp-reference-ed90bbf4fa200528fc07",
          "cpp-reference-484eb00899c2655230c3",
        ],
        sections: [
          LessonSection(
            "Provoquer une réallocation sans lire une référence périmée",
            "Réserver dix places comme dans l’exemple de départ laisse de la marge pour un quatrième élément. Dans pages.cpp, demande au contraire une place de plus que la capacité observée. Note d’abord la valeur visée par la référence et conserve séparément sa position.",
            code:
                "#include <cstddef>\n#include <iostream>\n#include <stdexcept>\n#include <vector>\n\nint main() {\n    std::vector<int> pages{10, 20};\n    const std::size_t i = 1;\n    const int& page = pages.at(i);\n    std::cout << page << '\\n';\n    const auto avant = pages.capacity();\n    pages.reserve(avant + 1);\n    std::cout << (pages.capacity() > avant) << ' ' << pages.size() << '\\n';\n    pages.push_back(30);\n    std::cout << pages.at(i) << ' ' << pages.at(pages.size() - 1) << '\\n';\n    try {\n        std::cout << pages.at(pages.size()) << '\\n';\n    } catch (const std::out_of_range&) {\n        std::cout << \"indice invalide\\n\";\n    }\n}",
          ),
          LessonSection(
            "Séparer les places réservées des éléments présents",
            "Une fois reserve(avant + 1) réussi, la capacité a augmenté et la taille vaut toujours 2. La réallocation invalide page et tous les anciens itérateurs. Le programme ne les relit jamais. Il retrouve 20 par un nouvel appel à at(i), car ni la réservation ni l’ajout en fin n’ont changé l’ordre des deux premières pages. Le troisième élément tient dans la place réservée. L’ancien itérateur de fin devient tout de même invalide lors de l’ajout.",
          ),
          LessonSection(
            "Tester le dernier indice puis son voisin",
            "Lance clang++ -std=c++20 pages.cpp -o pages puis ./pages. Tu dois lire 20, puis 1 2 sur la ligne suivante. Le 1 indique que la capacité a augmenté. À la troisième ligne, le cas courant à l’indice 1 donne 20 et le cas limite à l’indice 2 donne 30. L’indice 3 atteint la taille et déclenche l’erreur indice invalide. Le test ne suppose aucun facteur de croissance du vecteur.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Un vecteur contient deux pages et sa capacité vaut exactement 5. Après reserve(5) puis push_back(40), que peut-on encore utiliser parmi une référence à la première page et l’ancien end() ?",
            [
              "Les deux accès.",
              "La référence à la première page uniquement.",
              "L’ancien end() uniquement.",
            ],
            1,
            "La réservation égale à la capacité ne change rien. Le troisième élément tient sans réallocation. La référence reste valide, mais la fin de la séquence a changé.",
          ),
          QuizQuestion(
            "Après reserve(100) sur un vecteur de deux pages, pourquoi at(2) lève-t-il encore std::out_of_range ?",
            [
              "La capacité augmente sans construire de troisième élément.",
              "reserve remet systématiquement la taille à zéro.",
              "at exige que la taille soit égale à la capacité.",
            ],
            0,
            "Les seuls indices valides restent 0 et 1. Ajouter une page avec push_back porterait la taille à 3 et rendrait l’indice 2 accessible.",
          ),
          QuizQuestion(
            "Dans [10, 20, 30], un favori doit suivre la page 20 même si on efface la page 10 ou si on trie le vecteur. Quel contrat convient si les numéros sont uniques et stables ?",
            [
              "Réserver davantage de place et mémoriser l’adresse de la deuxième page.",
              "Conserver l’indice 1 et vérifier qu’il reste inférieur à la taille.",
              "Mémoriser le numéro 20 et le rechercher à nouveau, en traitant son absence.",
            ],
            2,
            "Après l’effacement, l’indice 1 existe encore et contient 30. L’effacement invalide les références à partir de la position supprimée. Le numéro stable permet de retrouver la bonne page malgré ces changements.",
          ),
        ],
      ),
      ProfessionalModule(
        "Templates et contraintes",
        "Un template bien formé n’assure pas la validité numérique de chaque entrée. twice distingue les contraintes de type et le domaine des valeurs. Il refuse bool ainsi que const bool, volatile bool et const volatile bool, puis renvoie une optional vide lorsque le double ne tient pas dans le même type. La fonction est constexpr : certains appels sont vérifiés par static_assert au moment de la compilation, d’autres restent des opérations ordinaires. La borne est calculée avant l’addition, sans demander une extension particulière du compilateur.",
        "#include <cassert>\n#include <concepts>\n#include <iostream>\n#include <limits>\n#include <optional>\n#include <type_traits>\n\ntemplate<class T>\nconcept CountInteger = std::integral<T> && !std::same_as<std::remove_cv_t<T>, bool>;\n\ntemplate<CountInteger T>\nconstexpr std::optional<T> twice(T value) {\n    constexpr auto high = std::numeric_limits<T>::max();\n    if constexpr (std::is_signed_v<T>) {\n        constexpr auto low = std::numeric_limits<T>::min();\n        if ((value > 0 && value > high - value) ||\n            (value < 0 && value < low - value)) return std::nullopt;\n    } else {\n        if (value > high - value) return std::nullopt;\n    }\n    return static_cast<T>(value + value);\n}\nstatic_assert(twice(3).value() == 6);\nstatic_assert(!twice(std::numeric_limits<int>::max()).has_value());\nstatic_assert(!CountInteger<bool>);\nstatic_assert(!CountInteger<const bool>);\nstatic_assert(!CountInteger<volatile bool>);\nstatic_assert(!CountInteger<const volatile bool>);\nstatic_assert(!CountInteger<double>);\nint main() {\n    assert(twice(0).value() == 0);\n    assert(twice(-4).value() == -8);\n    assert(!twice(std::numeric_limits<int>::min()).has_value());\n    assert(twice(4u).value() == 8u);\n    assert(!twice(std::numeric_limits<unsigned>::max()).has_value());\n    assert(twice(static_cast<unsigned char>(3)).value() == 6);\n#ifdef NEGATIVE_BOOL\n    (void)twice(true); // Required compile failure: bool excluded by concept.\n#endif\n#ifdef NEGATIVE_CONST_BOOL\n    (void)twice<const bool>(true); // Required constraint failure after removing cv.\n#endif\n#ifdef NEGATIVE_VOLATILE_BOOL\n    (void)twice<volatile bool>(true); // Required constraint failure after removing cv.\n#endif\n#ifdef NEGATIVE_CONST_VOLATILE_BOOL\n    (void)twice<const volatile bool>(true); // Required constraint failure after removing cv.\n#endif\n#ifdef NEGATIVE_DOUBLE\n    (void)twice(1.5); // Required compile failure: floating type not integral.\n#endif\n    std::cout << \"PASS template: type constraints and value bounds\\n\";\n}\n",
        "Compile c++ -std=c++20 -Wall -Wextra -Wpedantic -Werror checked_template.cpp -o checked-template puis lance. Recompile séparément avec -DNEGATIVE_BOOL, -DNEGATIVE_CONST_BOOL, -DNEGATIVE_VOLATILE_BOOL, -DNEGATIVE_CONST_VOLATILE_BOOL puis -DNEGATIVE_DOUBLE : les cinq constructions doivent être refusées par les contraintes, sans lancer de binaire négatif. Les trois macros cv emploient explicitement twice<const bool>(true), twice<volatile bool>(true) et twice<const volatile bool>(true), afin de tester aussi les types qualifiés que la déduction par valeur pourrait masquer. Relève le premier diagnostic de chaque refus et restaure la commande positive.",
        "std::integral seul accepte bool qualifié ou non. Comparer directement T à bool avec same_as laisserait passer const bool et volatile bool : remove_cv_t doit précéder cette comparaison. L’exclusion de bool ne prouve pas toutes les règles numériques du domaine. Un concept ne peut pas savoir si une quantité d’un métier autorise une valeur négative. optional::value sur vide lève une exception ; elle n’est employée dans les essais que sur les réussites attendues. La page expérimentale Concepts TS extraite pendant la recherche n’est pas la référence C++20 de cet atelier ; les sections language/constraints C++20 sont liées séparément.",
        documentTopics: [
          "cpp-reference-ff0873bc6374fdab12a9",
          "cpp-reference-4db0a0e9719468f89d54",
          "cpp-reference-956c7b1d82490ad70508",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Un template nomme un type variable T. template<class T> décrit ce paramètre ; concept nomme un prédicat évalué à la compilation. std::integral accepte les types entiers, y compris bool et ses qualifications const et volatile. std::remove_cv_t<T>, fourni par <type_traits>, retire ces qualifications du type comparé à bool ; !std::same_as<std::remove_cv_t<T>, bool> refuse donc les quatre formes de bool. Cette normalisation concerne le test d’exclusion et ne modifie pas le type T du paramètre. optional<T> représente soit un T soit nullopt ; has_value teste sa présence, value lit seulement une présence attendue. if constexpr sélectionne à la compilation la branche correspondant au caractère signé du type.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "numeric_limits<T> fournit les bornes du type. Pour T signé, la formule max-value ou min-value vérifie l’addition avant value+value. Pour T non signé, la garde max-value empêche le retour modulo non voulu. Le cast final rend T après la preuve de représentation ; il n’est pas utilisé comme validation. Les petits types entiers subissent encore les promotions du langage, mais les gardes contraignent le résultat au type T. Les static_assert portent deux propriétés numériques et cinq exclusions de type (bool, const bool, volatile bool, const volatile bool et double) à la compilation, tandis que assert dans main exige un lancement réel.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "std::integral seul accepte bool qualifié ou non. Comparer directement T à bool avec same_as laisserait passer const bool et volatile bool : remove_cv_t doit précéder cette comparaison. L’exclusion de bool ne prouve pas toutes les règles numériques du domaine. Un concept ne peut pas savoir si une quantité d’un métier autorise une valeur négative. optional::value sur vide lève une exception ; elle n’est employée dans les essais que sur les réussites attendues. La page expérimentale Concepts TS extraite pendant la recherche n’est pas la référence C++20 de cet atelier ; les sections language/constraints C++20 sont liées séparément.",
            code: "",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "twice(0)->0 ; twice(-4)->-8 ; max<int>,min<int>,max<unsigned> donnent une optional vide ; twice(4u)->8u. bool, const bool, volatile bool, const volatile bool et double : cinq refus de compilation attendus avec leurs macros séparées, pas des messages runtime. Les static_assert d’exclusion sont aussi présents dans la construction positive. Programme positif : PASS template: type constraints and value bounds/code 0.",
            code: "",
          ),
          LessonSection(
            "Vérification",
            "Le 10 décembre 2026, la source exacte corrigée a été compilée sur Compiler Explorer avec GCC 15.2 x86-64 et -std=c++20 -Wall -Wextra -Wpedantic -Werror. Le programme positif a compilé puis affiché PASS template: type constraints and value bounds avec un code d’exécution 0. Les cinq constructions séparées NEGATIVE_BOOL, NEGATIVE_CONST_BOOL, NEGATIVE_VOLATILE_BOOL, NEGATIVE_CONST_VOLATILE_BOOL et NEGATIVE_DOUBLE ont chacune rendu le code de compilation 1 avec le diagnostic constraints not satisfied ; aucun programme négatif n’a été exécuté. Cela vérifie les cas livrés sur cet environnement distant, sans établir toutes les instanciations possibles ni une exécution locale Windows.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Conçois checked_add<T>(a,b) avec les mêmes types admis, bornes explicites et optional. Écris des static_assert pour les bornes des petits types, puis des cas négatifs float/bool et les trois qualifications cv de bool et une revue d’un type choisi pour une quantité métier. Compare cette API à un concept qui accepterait tout opérateur + sans garantie numérique.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Quelle propriété exige encore une vérification de valeur après le concept ?",
            [
              "L’existence syntaxique du paramètre T",
              "La représentation de value+value dans T",
              "L’exclusion de double déjà portée par integral",
            ],
            1,
            "Le prédicat de type sélectionne une famille de types. La garde numérique dépend de l’argument concret.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        "Algorithmes et ranges",
        "Une lambda est une expression qui construit un petit objet appelable. Dans [minimum](int n) { return n > minimum; }, [minimum] capture une copie du seuil, (int n) reçoit un entier par valeur et return produit un booléen. Le prédicat est cette décision vrai/faux : filter garde les éléments pour lesquels il rend vrai. [] ne capture rien ; [&minimum] emprunterait au contraire la variable et exigerait qu’elle reste vivante. Le pipe source | std::views::filter(predicat) applique l’adaptateur à source ; il ne trie pas et ne fabrique pas encore de vector résultat. La vue est paresseuse : le parcours réalise la recherche des éléments retenus. Sur notre vector nommé, elle emprunte la source, dont la vie et les accès doivent rester valides. L’exemple copie les éléments sélectionnés dans un vector possédé, puis trie seulement ce résultat avec std::ranges::sort.",
        "#include <algorithm>\n#include <cassert>\n#include <iostream>\n#include <ranges>\n#include <vector>\n\n// input is borrowed for this call; the returned vector owns its elements.\nstd::vector<int> sorted_above(const std::vector<int>& input, int minimum) {\n    const auto accepts = [minimum](int n) { return n > minimum; };\n    auto selected = input | std::views::filter(accepts);\n    std::vector<int> result;\n    for (const int n : selected) result.push_back(n);\n    std::ranges::sort(result);\n    return result;\n}\n\nint main() {\n    assert(sorted_above({}, 3).empty());\n    assert(sorted_above({-2, 0, 3}, 3).empty());\n    const std::vector<int> input{7, 3, 1, 5, 7};\n    const std::vector<int> expected{5, 7, 7};\n    assert(sorted_above(input, 3) == expected);\n    assert((input == std::vector<int>{7, 3, 1, 5, 7}));\n    assert((sorted_above({4}, 3) == std::vector<int>{4}));\n\n    int minimum = 3;\n    const auto saved_minimum = [minimum](int n) { return n > minimum; };\n    minimum = 100;\n    assert(minimum == 100 && saved_minimum(4)); // Captured value is still 3.\n\n    std::vector<int> source{1, 2, 3};\n    auto pending = source | std::views::filter(saved_minimum);\n    // Before the FIRST traversal: no iterator has been cached or invalidated.\n    source[0] = 8; // Replaces an element, does not resize the source.\n    std::vector<int> observed;\n    for (const int n : pending) observed.push_back(n);\n    assert((observed == std::vector<int>{8})); // View evaluated on traversal.\n\n    std::cout << \"PASS CPP ranges: empty, rejected, mixed, owned, capture, lazy\\n\";\n    return std::cout ? 0 : 1;\n}\n",
        "Enregistre ranges_filter.cpp. Compile c++ -std=c++20 -Wall -Wextra -Wpedantic -Wconversion -Werror ranges_filter.cpp -o ranges-filter puis lance ./ranges-filter après compilation réussie, sans NDEBUG. Vérifie vide, tous refusés avec seuil exactement présent, mixte avec doublons, source inchangée, capture par copie et première évaluation paresseuse. Reconstruis sans modèle une sélection d’entiers dans l’intervalle fermé [bas,haut], capturant les deux bornes par copie, puis rends une collection possédée triée. Écris d’abord les attentes pour vide, aucune valeur, bornes exactes et doublons ; compare la boucle explicite à la vue en séparant le coût du filtre et celui du tri. Ne promets pas un gain de temps à partir de ce petit banc.",
        "Une vue sur une source locale détruite ou un itérateur invalidé n’est pas rendu sûr par const. filter conserve l’ordre et les doublons ; il ne trie pas. Un prédicat de filtre doit donner une décision stable pour la même valeur et les mêmes captures : n’utilise pas un compteur qui change la sélection pour expliquer la paresse. Pour un forward_range comme ce vector, begin peut garder en cache la première position trouvée ; l’exemple modifie une valeur avant tout parcours et ne redimensionne pas la source. std::ranges::sort exige une relation d’ordre stricte ; le comparateur par défaut sur int convient, un test <= comme comparateur serait incorrect.",
        documentTopics: [
          "https://github.com/cplusplus/draft/blob/n4861/source/expressions.tex",
          "https://github.com/cplusplus/draft/blob/n4861/source/ranges.tex",
        ],
        sections: [
          LessonSection(
            "Préalables locaux : lambda, capture et prédicat",
            "Les fonctions, paramètres par valeur, références, blocs, `std::vector`, `auto` et `const` ont été expliqués dans les modules précédents. Une lambda construit un objet que l’on peut appeler comme une petite fonction. `[]` indique la liste des captures : vide, elle n’emprunte ni ne copie de variable locale extérieure. Dans `[minimum](int n) { return n > minimum; }`, `[minimum]` copie le seuil à cet instant ; `(int n)` reçoit chaque valeur à tester ; le corps rend un booléen. Un **prédicat** est une fonction de décision vrai/faux. `accepts(4)` appelle ici cet objet avec 4. `[&minimum]` capturerait un emprunt et imposerait une durée de vie suffisante de cette variable ; ce n’est pas le choix de l’exemple. Modifier la variable extérieure après une capture par copie ne modifie pas la copie conservée.",
            code: "",
          ),
          LessonSection(
            "Pipe et vue paresseuse",
            "`<ranges>` fournit les adaptateurs de vue. Pour cette utilisation, `input | std::views::filter(accepts)` a le sens de `std::views::filter(input, accepts)` : le pipe `|` relie une source et un adaptateur, il ne représente pas ici une opération sur des bits entiers. La vue décrit la sélection ; elle ne contient pas encore une nouvelle collection de résultats. Sa première recherche a lieu lorsqu’on commence à parcourir la vue. `for (const int n : selected)` demande ensuite les valeurs retenues une à une. La vue sur le `vector` nommé emprunte la source. Le programme garde cette source vivante, ne la redimensionne pas et ne conserve aucun itérateur au-delà de l’appel.",
            code: "",
          ),
          LessonSection(
            "Matérialiser puis trier",
            "`sorted_above` reçoit une référence constante : il peut lire le `vector` de l’appelant sans le posséder. Le seuil est copié dans le prédicat. La boucle copie chaque entier retenu dans `result`, propriétaire indépendant. `std::ranges::sort(result)`, fourni par `<algorithm>`, trie ensuite cette collection avec l’ordre strict usuel des entiers. Le filtre seul conserve l’ordre et les doublons ; la source `{7,3,1,5,7}` donne d’abord `{7,5,7}`, puis le tri du résultat donne `{5,7,7}`. Le retour rend le propriétaire du résultat, et non une vue sur un objet local détruit. Pour N éléments et K retenus, le parcours est linéaire en N et le tri ajoute un coût en O(K log K) comparaisons ; la mémoire du résultat est O(K).",
            code: "",
          ),
          LessonSection(
            "Observer la paresse sans prédicat instable",
            "L’exemple crée une vue sur `{1,2,3}`, puis remplace la première valeur par 8 **avant son tout premier parcours**. Aucune réallocation n’a lieu. Le parcours ultérieur observe 8 et le retient. Il ne s’agit pas d’une copie figée des valeurs au moment de la construction de la vue. En revanche, `filter_view` sur ce type de source peut mémoriser sa première position après un appel à `begin` : ne transpose pas cet essai à une mutation après un premier parcours. Garde le prédicat stable et sans modification de la source ; un compteur qui change la réponse du filtre ne serait pas un bon test de paresse.",
            code: "",
          ),
          LessonSection(
            "Cas, commandes et résultats",
            "Enregistre le fichier complet sous `ranges_filter.cpp`. Compile `c++ -std=c++20 -Wall -Wextra -Wpedantic -Wconversion -Werror ranges_filter.cpp -o ranges-filter`, sans `NDEBUG`, puis lance `./ranges-filter` seulement après compilation réussie. Vide : résultat vide. `{-2,0,3}` avec seuil 3 : tout est refusé, y compris l’égalité. Mixte `{7,3,1,5,7}` : `{5,7,7}`, sans changement de l’entrée. `{4}` : `{4}`. Les assertions vérifient aussi la capture du seuil 3 malgré sa réaffectation extérieure à 100 et la première évaluation paresseuse. Sortie attendue : `PASS CPP ranges: empty, rejected, mixed, owned, capture, lazy`, code 0.",
            code: "",
          ),
          LessonSection(
            "Vérification et limites",
            "Le 11 décembre 2026, les octets exacts de ce programme ont été compilés et exécutés sur Compiler Explorer avec GCC 15.2 x86-64 et les options C++20 ci-dessus. Compilation et exécution ont rendu 0, sans diagnostic, avec la ligne PASS attendue. Un mutant séparé a remplacé uniquement le premier `n > minimum` par `n >= minimum` : il a compilé, puis l’assertion du cas tout refusé a échoué, avec code 134 et SIGABRT dans ce bac. Cela montre que cette frontière est détectée par les assertions. Ces observations distantes ne sont pas une exécution locale Windows, un benchmark, ni la preuve de toutes les durées de vie possibles. L’exercice autonome reste à réaliser.",
            code: "",
          ),
          LessonSection(
            "Construction autonome",
            "Ferme le programme et écris le contrat d’une sélection dans `[bas,haut]`, bornes incluses, avec copie des deux captures et résultat possédé trié. Refuse explicitement `bas > haut` selon une politique que tu annonces. Prévois vide, aucun résultat, égalité aux bornes et doublons. Réalise une version avec boucle puis une version avec vue ; justifie la durée de vie des sources et sépare le coût du filtre de celui du tri. N’introduis pas de mutation concurrente ni de comparateur non strict pour obtenir une démonstration trompeuse.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Que conserve [minimum] dans la lambda de l’exemple ?",
            [
              "Une copie de la valeur du seuil lors de la création de la lambda",
              "Une référence automatiquement actualisée par toute affectation ultérieure",
              "La propriété du vector source",
            ],
            0,
            "La capture par copie conserve ici l’entier 3 même si la variable extérieure devient 100. [&minimum] aurait un contrat d’emprunt différent.",
          ),
          QuizQuestion(
            "Que fait l’expression source | std::views::filter(predicat) avant son premier parcours ?",
            [
              "Trie et copie tous les éléments retenus",
              "Construit une vue de sélection dont le parcours appliquera le prédicat",
              "Déplace toujours le vector nommé source",
            ],
            1,
            "Le pipe compose ici l’appel de l’adaptateur. La vue sur le vector lvalue emprunte sa source ; la boucle ultérieure matérialise les valeurs, puis le tri est explicite.",
          ),
          QuizQuestion(
            "Quel cas distingue n > minimum de son mutant n >= minimum ?",
            [
              "Une source vide uniquement",
              "Une valeur strictement supérieure uniquement",
              "Une entrée égale exactement au seuil",
            ],
            2,
            "Le cas {-2,0,3} avec seuil 3 doit tout refuser. Le mutant conserve 3 et déclenche l’assertion correspondante.",
          ),
        ],
      ),
      ProfessionalModule(
        'Exceptions et fichiers',
        "Pour préciser la garantie d’une opération, décris l’état observable si elle échoue. Un flux ferme son fichier à la destruction. Contrôle aussi les erreurs de lecture, d’écriture et de fermeture avant de publier un résultat.",
        "#include <fstream>\n#include <stdexcept>\n#include <string>\n\nstd::size_t compter_lignes(const std::string& chemin) {\n    std::ifstream fichier{chemin};\n    if (!fichier) throw std::runtime_error(\"ouverture impossible\");\n    std::string ligne;\n    std::size_t n = 0;\n    while (std::getline(fichier, ligne)) ++n;\n    if (fichier.bad() || !fichier.eof())\n        throw std::runtime_error(\"lecture interrompue\");\n    return n;\n}",
        'Écris un export qui préserve l’ancienne version et documente sa garantie d’échec.',
        'Un destructeur qui propage une exception pendant un autre déroulement d’exception peut terminer le programme.',
        documentTopics: [
          "cpp-reference-a892fb5cd58adc74accf",
          "cpp-reference-4104714cf7ab0a8b5a97",
          "cpp-reference-334e6df8b8089afc29ac",
          "cpp-reference-17914eeb8b7a36586812",
          "cpp-reference-29feeee88c679617a41f",
          "cpp-reference-2627555cae664cb90c34",
          "cpp-reference-f55667190fbf017b30f1",
        ],
        sections: [
          LessonSection(
            "Préparer une version avant de la publier",
            "Dans compter_lignes, la boucle s’arrête aussi bien à la fin du fichier qu’en cas d’incident. Le contrôle final distingue ces sorties. Pour l’export, fais l’essai dans un répertoire de travail neuf et privé où les noms index.tmp et index.txt sont réservés à ce programme. Enregistre le code dans export.cpp. Un seul processus y écrit le nombre de documents de l’index.",
            code:
                "#include <filesystem>\n#include <fstream>\n#include <iostream>\n#include <stdexcept>\n#include <system_error>\n\nnamespace fs = std::filesystem;\n\nvoid publier(unsigned n, bool panne = false) {\n    try {\n        std::ofstream sortie;\n        sortie.exceptions(std::ios::failbit | std::ios::badbit);\n        sortie.open(\"index.tmp\");\n        sortie << n << '\\n';\n        if (panne) sortie.setstate(std::ios::badbit);\n        sortie.close();\n        fs::rename(\"index.tmp\", \"index.txt\");\n    } catch (...) {\n        std::error_code ec;\n        fs::remove(\"index.tmp\", ec);\n        throw;\n    }\n}\n\nvoid afficher() {\n    std::ifstream entree(\"index.txt\");\n    unsigned n;\n    if (!(entree >> n)) throw std::runtime_error(\"lecture\");\n    std::cout << n << '\\n';\n}\n\nint main() {\n    publier(3);\n    afficher();\n    try { publier(8, true); }\n    catch (const std::ios_base::failure&) { std::cout << \"echec\\n\"; }\n    afficher();\n    publier(0);\n    afficher();\n}",
          ),
          LessonSection(
            "Repérer le moment où le fichier final change",
            "Le masque exceptions transforme failbit ou badbit en exception. La fermeture explicite peut ainsi signaler une erreur d’écriture différée avant le renommage. Le deuxième appel force badbit. Le flux local est détruit avant le catch de publier. Celui-ci tente de supprimer le temporaire avec la surcharge qui renseigne ec, puis propage l’exception d’origine. Une suppression impossible peut laisser un temporaire. Le fichier final n’a pas été ouvert en écriture.",
          ),
          LessonSection(
            "Relire l’index après l’échec",
            "Sur un système de fichiers qui accepte le remplacement par renommage dans le même dossier, lance clang++ -std=c++20 export.cpp -o export_index puis ./export_index. Le cas courant affiche 3. La panne simulée affiche echec puis la relecture donne encore 3. Le cas limite d’un index vide affiche 0 et index.txt contient alors 0 suivi d’un saut de ligne. Cette expérience vérifie une erreur avant publication. Elle ne prouve ni la résistance à une coupure de courant ni le comportement de deux rédacteurs concurrents.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Si l’on remplace seulement publier(8, true) par publier(8, false) et que toutes les opérations réussissent, quelles lignes imprime le programme ?",
            ["3, 3, 0", "3, 8, 8", "3, 8, 0"],
            2,
            "Chaque fermeture est suivie du renommage. Chaque nouvel appel à afficher ouvre donc la dernière version publiée, y compris celle qui contient zéro.",
          ),
          QuizQuestion(
            "Sur un disque plein, un export annonce son succès après le dernier opérateur << et laisse le destructeur fermer le flux. Où peut se cacher l’erreur ?",
            [
              "La conversion d’un unsigned en texte supprime les zéros finaux.",
              "Une écriture encore en mémoire tampon peut échouer à la fermeture, après l’annonce.",
              "Le masque failbit empêche le système de fermer le fichier.",
            ],
            1,
            "L’écriture peut être différée. Appeler close avec le masque adapté, ou contrôler l’état du flux après close, permet de détecter cet échec avant d’annoncer le succès.",
          ),
          QuizQuestion(
            "Un outil exporte un catalogue CSV. Une ligne invalide peut apparaître après mille lignes valides. Quelle stratégie préserve l’ancien catalogue en cas de refus de cette ligne ?",
            [
              "Écrire dans un fichier distinct du même dossier, valider toutes les lignes et la fermeture, puis renommer.",
              "Tronquer le catalogue final et interrompre la boucle dès la première ligne invalide.",
              "Supprimer l’ancien catalogue après validation de la première ligne et écrire les autres ensuite.",
            ],
            0,
            "Le fichier distinct absorbe les écritures partielles. Si la validation échoue, on abandonne cette version avant le renommage, et le catalogue précédent reste accessible.",
          ),
        ],
      ),
      ProfessionalModule(
        "Concurrence et mémoire",
        "Deux soldes partagent l’invariant gauche+droite==100 avec chaque solde non négatif. Rendre chaque entier atomique séparément ne rendrait pas une opération de transfert entière atomique. Ledger protège le test des fonds et les deux écritures par un seul verrou. Un lecteur prend ce même verrou pour copier les deux valeurs dans un état cohérent. Deux travailleurs effectuent chacun 25 transferts de 1 de gauche à droite ; leur ordre n’est pas imposé mais le résultat final de ce scénario est 50/50.",
        "#include <array>\n#include <cassert>\n#include <cstddef>\n#include <exception>\n#include <iostream>\n#include <mutex>\n#include <thread>\n\nclass Ledger {\n    std::array<int, 2> balances_{100, 0};\n    mutable std::mutex mutex_;\npublic:\n    // No deposits or withdrawals; sum is always 100 and each value >=0.\n    bool transfer(std::size_t from, std::size_t to, int amount) {\n        if (from >= 2 || to >= 2 || from == to || amount < 0) return false;\n        std::lock_guard<std::mutex> guard{mutex_};\n        if (amount > balances_[from]) return false;\n        balances_[from] -= amount;\n        balances_[to] += amount;\n        return true;\n    }\n    std::array<int, 2> snapshot() const {\n        std::lock_guard<std::mutex> guard{mutex_};\n        return balances_; // Returns a copy while the invariant is protected.\n    }\n};\nint main() {\n    try {\n        Ledger ledger;\n        assert(!ledger.transfer(0, 1, -1));\n        assert(!ledger.transfer(0, 1, 101));\n        assert(!ledger.transfer(2, 1, 1));\n        assert(!ledger.transfer(0, 0, 1));\n        std::array<std::exception_ptr, 2> failures{};\n        std::array<bool, 2> successful{true, true};\n        auto run = [&ledger, &failures, &successful](std::size_t worker) {\n            try {\n                for (int i = 0; i < 25; ++i) {\n                    if (!ledger.transfer(0, 1, 1)) successful[worker] = false;\n                    const auto copy = ledger.snapshot();\n                    if (copy[0] < 0 || copy[1] < 0 || copy[0] + copy[1] != 100)\n                        successful[worker] = false;\n                }\n            } catch (...) { failures[worker] = std::current_exception(); }\n        };\n        {\n            std::jthread left{run, 0};\n            std::jthread right{run, 1};\n        } // jthread destructors request stop and join; workers are finite.\n        for (const auto& failure : failures) if (failure) std::rethrow_exception(failure);\n        assert(successful[0] && successful[1]);\n        assert((ledger.snapshot() == std::array<int, 2>{50, 50}));\n        std::cout << \"PASS ledger: 50 50, invariant protected, workers joined\\n\";\n    } catch (const std::exception& error) {\n        std::cerr << \"error: \" << error.what() << '\\n';\n        return 1;\n    }\n}\n",
        "Compile c++ -std=c++20 -Wall -Wextra -Wpedantic -Werror -pthread ledger.cpp -o ledger dans un environnement qui fournit les threads standard. Lance le scénario ; relève les refus montant négatif, fonds insuffisants, indice 2 et même compte. Déplace ensuite la lecture snapshot avant/après un transfert et explique pourquoi elle voit toujours une paire cohérente. Ne supprime pas la synchronisation pour chercher un résultat numérique prétendument défini.",
        "Un return anticipé reste sûr grâce à lock_guard, mais oublier de nommer un garde temporaire le détruirait trop tôt. La destruction de jthread peut attendre : elle ne garantit pas une échéance et n’interrompt pas un thread bloqué. Une exception non interceptée au sommet d’un thread C++ terminerait le processus. Ce banc observe des entrelacements effectivement exécutés, sans démontrer tous les ordonnancements ; un rapport de ThreadSanitizer serait une preuve complémentaire distincte.",
        documentTopics: [
          "cpp-reference-6048364d1fd1ae0d0bca",
          "cpp-reference-304e34a4880409294da2",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Un thread est un chemin d’exécution que l’OS peut entrelacer avec d’autres. mutex protège un accès partagé ; lock_guard acquiert ce mutex et le relâche à sa destruction. std::array<int,2> contient deux valeurs fixes ; snapshot rend leur copie, pas une référence exposée. jthread possède un thread, demande son arrêt puis le rejoint à la destruction lorsqu’il est encore joignable. Une demande d’arrêt est coopérative : notre fonction de travail finit 25 tours sans consulter de stop_token. exception_ptr conserve une exception pour la propager après la jonction.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "Les indices, le refus d’un transfert sur le même compte et le signe du montant sont vérifiés sans toucher à l’état. Une fois le verrou acquis, le test de fonds précède débit et crédit, qui restent dans l’invariant borné. La même section critique donne une observation cohérente à snapshot. Chaque travailleur écrit seulement son élément de successful et failures ; le thread principal lit ces objets après les jonctions. Aucun appel de journalisation ou d’E/S lent n’est effectué en gardant le mutex. Si un travailleur lance une exception, son catch la capture ; elle est propagée après jonction et ne traverse pas directement son entrée de thread.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Un return anticipé reste sûr grâce à lock_guard, mais oublier de nommer un garde temporaire le détruirait trop tôt. La destruction de jthread peut attendre : elle ne garantit pas une échéance et n’interrompt pas un thread bloqué. Une exception non interceptée au sommet d’un thread C++ terminerait le processus. Ce banc observe des entrelacements effectivement exécutés, sans démontrer tous les ordonnancements ; un rapport de ThreadSanitizer serait une preuve complémentaire distincte.",
            code: "",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "Les refus initiaux laissent 100/0. Les 50 transferts d’une unité donnent 50/50 ; chaque snapshot pris par le banc respecte total 100 et non-négativité. stdout PASS ledger: 50 50, invariant protected, workers joined/code 0. Une erreur de création/lock/traitement doit conduire au chemin error/code 1 après nettoyage des objets déjà créés.",
            code: "",
          ),
          LessonSection(
            "Vérification",
            "Le 10 décembre 2026, la source exacte a été compilée et exécutée à distance sur Compiler Explorer avec GCC 15.2 x86-64 et -std=c++20 -Wall -Wextra -Wpedantic -Werror -pthread. Compilation et exécution ont rendu le code 0, avec PASS ledger: 50 50, invariant protected, workers joined. Cette observation couvre le scénario livré ; elle ne démontre pas tous les ordonnancements ni les pannes de création de threads, et ne constitue pas un rapport ThreadSanitizer. L’exécution locale Windows reste bloquée.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Définis un arrêt coopératif par stop_token et une source bornée de transferts ; précise ce qui reste accepté lorsqu’un arrêt arrive. Ajoute dépôts/retraits, puis réécris les gardes de dépassement : la borne 100 de ce modèle ne suffit plus. Teste arrêt, exception injectée et création partielle de travailleurs, sans accepter une fuite de thread.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pourquoi les deux écritures et le test de fonds partagent-ils un verrou ?",
            [
              "Pour garantir l’invariant du transfert complet",
              "Parce qu’un mutex supprime toutes les erreurs métier",
              "Pour ordonner forcément gauche avant droite entre threads",
            ],
            0,
            "Le contrat relie plusieurs données et une décision. Deux protections indépendantes ne protègent pas forcément cette relation.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Build, profilage et revue C++',
        'Le build fixe standard, options et dépendances. Tests, sanitizers et profilage examinent comportement et coût ; les optimisations doivent conserver les garanties de durée de vie.',
        'cmake -S . -B build\ncmake --build build\nctest --test-dir build',
        "Livre un indexeur avec son API, des tests de gestion des ressources et un rapport de coût fondé sur des recherches représentatives.",
        'Une optimisation fondée sur un comportement indéfini peut sembler rapide jusqu’au prochain compilateur.',
        documentTopics: [
          "https://releases.llvm.org/18.1.8/tools/clang/docs/AddressSanitizer.html",
          "https://releases.llvm.org/18.1.8/tools/clang/docs/UndefinedBehaviorSanitizer.html",
          "https://cmake.org/cmake/help/v3.22/command/add_test.html",
          "https://cmake.org/cmake/help/v3.22/manual/cmake-compile-features.7.html#requiring-language-standards",
          "https://cmake.org/cmake/help/v3.22/manual/ctest.1.html",
          "cpp-reference-2f42af56cfad3ae05538",
        ],
        sections: [
          LessonSection(
            "Mesurer le travail d’une recherche",
            "Dans recherche.cpp, parcours des identifiants de documents jusqu’au premier succès. Le booléen décrit le résultat et le compteur mesure le nombre de comparaisons. Une clé nulle ou négative viole le contrat, tandis qu’un index vide est valide. Regarde à quel moment le compteur augmente et comment main signale une régression au lanceur de tests.",
            code:
                "#include <cstddef>\n#include <iostream>\n#include <stdexcept>\n#include <vector>\n\nusing Index = std::vector<int>;\nstruct Bilan { bool trouve; std::size_t comparaisons; };\n\nBilan chercher(const Index& ids, int cle) {\n    if (cle <= 0) throw std::invalid_argument(\"cle\");\n    std::size_t n = 0;\n    for (int id : ids) {\n        ++n;\n        if (id == cle) return {true, n};\n    }\n    return {false, n};\n}\n\nint main() {\n    const Index ids{7, 4, 9};\n    const auto a = chercher(ids, 4);\n    const auto b = chercher({}, 4);\n    const auto c = chercher(ids, 5);\n    std::cout << a.comparaisons << ' ' << b.comparaisons << ' ' << c.comparaisons << '\\n';\n    if (!a.trouve || a.comparaisons != 2 || b.trouve || b.comparaisons != 0\n        || c.trouve || c.comparaisons != 3) return 1;\n    try { chercher(ids, 0); }\n    catch (const std::invalid_argument&) {\n        std::cout << \"cle refusee\\n\";\n        return 0;\n    }\n    return 1;\n}",
          ),
          LessonSection(
            "Rendre le test visible dans CTest",
            "La clé doit être un entier strictement positif. Crée ce CMakeLists.txt à côté de recherche.cpp. CMake crée la cible, demande au moins C++20 et inscrit un test portant un nom stable. Le programme renvoie 0 seulement si les trois recherches et le refus de la clé 0 se déroulent comme prévu. Les contrôles restent actifs même si NDEBUG désactive assert.",
            code:
                "cmake_minimum_required(VERSION 3.22)\nproject(index_docs LANGUAGES CXX)\nadd_executable(recherche recherche.cpp)\ntarget_compile_features(recherche PRIVATE cxx_std_20)\nenable_testing()\nadd_test(NAME contrat_index COMMAND recherche)",
          ),
          LessonSection(
            "Reproduire le succès et provoquer une régression",
            "Avec CMake 3.22 ou ultérieur, Ninja et un compilateur C++20, lance cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release puis cmake --build build. Exécute ./build/recherche. La première ligne vaut 2 0 3 pour le cas courant, la limite vide et la clé absente. L’erreur attendue produit cle refusee. Lance ctest --test-dir build --output-on-failure --no-tests=error. Un test doit réussir. Remplace ensuite le contrôle cle <= 0 par cle < 0, reconstruis et relance CTest. contrat_index doit échouer car le programme renvoie 1. Rétablis le contrôle et vérifie le retour au succès.",
          ),
          LessonSection(
            "Interpréter le coût avant la revue",
            "Pour n documents, une clé absente exige n comparaisons. Avec un outil de profilage, mesure aussi des lots de requêtes en début et en fin d’index. Conserve le résultat des recherches, répète chaque lot en Release et relève les durées médianes, le matériel, les versions et les options. Le compteur seul ne donne pas une durée. Pour examiner les accès mémoire et certains comportements indéfinis sur un hôte Clang compatible, lance séparément clang++ -std=c++20 -O1 -g -fsanitize=address,undefined -fno-omit-frame-pointer recherche.cpp -o controle puis ./controle. Les deux lignes attendues restent les mêmes, sans diagnostic sur ces entrées.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Sur l’index [7, 4, 7, 9], combien de comparaisons effectuent ensemble chercher(ids, 7) et chercher(ids, 2) ?",
            ["5", "7", "8"],
            0,
            "La première recherche s’arrête au premier 7 après une seule comparaison. La deuxième examine les quatre identifiants avant de conclure à l’absence.",
          ),
          QuizQuestion(
            "Le binaire fonctionne à la main, mais CTest affiche « No tests were found » dans le bon répertoire de construction. Que vérifier en premier dans CMakeLists.txt ?",
            [
              "La présence de l’option de profilage dans le binaire.",
              "L’ordre des identifiants de l’index.",
              "L’activation des tests et l’enregistrement de la cible par add_test.",
            ],
            2,
            "Construire une cible ne l’inscrit pas automatiquement dans CTest. Vérifie enable_testing() et add_test(), reconfigure puis liste les tests avec ctest --test-dir build -N.",
          ),
          QuizQuestion(
            "Pour comparer le parcours linéaire à un index trié reconstruit à chaque import, quel protocole éclaire le choix en production ?",
            [
              "Chronométrer une recherche réussie au premier rang dans chaque version.",
              "Valider les mêmes réponses, mesurer construction et lots de requêtes représentatifs avec les mêmes options, puis pondérer selon la fréquence des imports.",
              "Comparer le temps du parcours sous AddressSanitizer à celui de l’index trié en Release.",
            ],
            1,
            "Le tri a un coût à chaque import et les requêtes peuvent l’amortir. Des entrées communes, des profils de compilation comparables et des mesures répétées permettent de voir à quelle fréquence le gain apparaît.",
          ),
        ],
      ),
    ],
  ),
  'rust': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Rust stable fixé avec rust-toolchain, Cargo, tests, fmt et clippy. '
        'Les sections async identifient le runtime choisi et ses dépendances.',
    reference: 'https://doc.rust-lang.org/book/',
    project: 'Indexeur et service de traitement Rust',
    requirements: [
      'Modéliser possession, emprunts, états et erreurs sans panic dans les cas attendus.',
      'Traiter fichiers, sérialisation et ressources bornées.',
      'Tester concurrence, annulation et contrats de bibliothèque.',
      'Livrer crate, CLI, documentation et mesures.',
    ],
    modules: [
      ProfessionalModule(
        'Types et expressions',
        'Les variables sont immuables par défaut. Les blocs sont des expressions ; les types numériques et les conversions doivent correspondre aux domaines.',
        'let stock: u32 = 7;\nlet disponible = stock > 0;\nlet restant = if disponible { stock - 1 } else { 0 };',
        'Écris des règles numériques avec conversions vérifiées et tests aux bornes.',
        'Un cast numérique peut tronquer une valeur sans représenter une validation métier.',
        documentTopics: [
          'rust-book-8da53d0d0e8c100e6ea9',
          'rust-book-959914a9d02681ecfdf5',
          'rust-book-7301a0ed99ce0759f7b2',
          'rust-book-a7de9d398faf444e76aa',
        ],
        sections: [
          LessonSection(
            'Liaison, type et expression de branchement',
            'let crée une liaison immuable par défaut : stock ne peut pas être '
                'réaffecté après son initialisation. u32 désigne un entier non '
                'signé de 32 bits. disponible est déduit comme bool à partir de '
                'stock > 0. if est une expression : chaque branche renvoie ici une '
                'valeur u32, qui initialise restant. Rust exige que les branches '
                'aient un type compatible ; il ne convertit pas silencieusement '
                'un entier négatif vers u32. Si l’entrée peut être invalide, '
                'représente cette possibilité dans le type ou renvoie une erreur.',
            code:
                'fn restant(stock: u32) -> u32 {\n    let disponible = stock > 0;\n    if disponible { stock - 1 } else { 0 }\n}\n\nfn main() {\n    println!("{} {}", restant(0), restant(7));\n}',
          ),
          LessonSection(
            'Vérifier les deux chemins',
            'Dans un projet Cargo, place le code dans src/main.rs, puis lance '
                'cargo run --offline si les dépendances du projet sont déjà présentes. '
                'La sortie attendue est 0 6. Le cas zéro vérifie que la soustraction '
                'n’est pas évaluée quand disponible est faux ; le cas sept vérifie '
                'l’autre branche. Dans un vrai projet, ajoute aussi un test qui fixe '
                'ces deux attentes. Le compilateur vérifie les types et certaines '
                'erreurs de mémoire, pas la justesse de la règle métier.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi les deux branches de cet if doivent-elles produire des valeurs compatibles ?',
            [
              'Parce que if est une expression utilisée pour initialiser restant',
              'Parce que Rust transforme toutes les branches en chaînes',
              'Parce que let exécute seulement la première branche',
            ],
            0,
            'L’expression if a une valeur. Chaque chemin doit donc satisfaire le type attendu par l’initialisation.',
          ),
          QuizQuestion(
            'Que garantit le type u32 à lui seul ?',
            [
              'Que la règle métier de stock est correcte',
              'Une représentation entière non signée de 32 bits',
              'Que toute conversion depuis une valeur négative est valide',
            ],
            1,
            'Le type décrit un domaine de représentation. Il ne valide pas les règles métier et ne rend pas toutes les conversions sûres.',
          ),
        ],
      ),
      ProfessionalModule(
        'Possession et déplacements',
        'Une valeur a un propriétaire ; certaines affectations déplacent la possession. Clone explicite une duplication potentiellement coûteuse plutôt que de la rendre implicite.',
        'let a = String::from("atelier");\nlet b = a;\n// a a été déplacé ; b possède la chaîne.',
        'Trace la possession dans un pipeline et remplace les clones inutiles par des emprunts justifiés.',
        "Cloner une String à chaque appel de fonction duplique son contenu. Si la fonction se contente de lire le texte pendant l’appel, un emprunt en &str suffit.",
        documentTopics: [
          "rust-book-6fa9b9f02284a8b6fdbd",
          "rust-book-72d5c7180e9d10063079",
          "rust-book-ac80bb22a1107b99fa25",
          "rust-book-b4e8f610b68115009c81",
          "https://doc.rust-lang.org/std/primitive.str.html#method.len",
          "https://doc.rust-lang.org/error_codes/E0382.html",
        ],
        sections: [
          LessonSection(
            "Faire passer un titre du lecteur à l’index",
            "Enregistre ce programme dans titres.rs. Comme dans le passage de a à b, une String change ici de propriétaire. Commence par tracer les deux appels successifs. La fonction taille lit le titre et rend un nombre d’octets. La fonction classer reçoit ensuite le titre entier et peut le garder.",
            code:
                "fn taille(titre: &str) -> usize {\n    titre.len()\n}\n\nfn classer(titre: String, index: &mut Vec<String>) -> Result<(), String> {\n    if titre.is_empty() {\n        return Err(titre);\n    }\n    index.push(titre);\n    Ok(())\n}\n\nfn main() {\n    let mut index = Vec::new();\n    for texte in [\"mer\", \"x\", \"\"] {\n        let titre = String::from(texte);\n        let n = taille(&titre);\n        match classer(titre, &mut index) {\n            Ok(()) => println!(\"ajout {n}\"),\n            Err(rejet) => println!(\"refus {}\", rejet.len()),\n        }\n    }\n    println!(\"{} titres\", index.len());\n}",
          ),
          LessonSection(
            "Retrouver la chaîne sur chaque chemin",
            "L’emprunt utilisé pour calculer n se termine avant classer. Le résultat usize est indépendant du texte. À l’entrée de classer, le paramètre titre possède la chaîne et la fonction emprunte le vecteur en écriture. En cas de succès, push transfère la chaîne au vecteur. En cas de refus, Err la rend à l’appelant sous le nom rejet. Dessine une flèche vers le nouveau propriétaire à chaque étape.",
          ),
          LessonSection(
            "Vérifier le déplacement et le refus",
            "Exécute rustc --edition=2021 titres.rs -o titres puis ./titres. Le cas courant donne ajout 3. Le titre d’un octet atteint la limite admise et donne ajout 1. La chaîne vide produit refus 0, puis le bilan affiche 2 titres. Pour provoquer une erreur de compilation, ajoute println!(\"{titre}\"); après le match, dans la boucle. La nouvelle compilation doit signaler E0382. Retire cette ligne pour retrouver le programme valide.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Si l’on fournit successivement « é », une chaîne vide et « az », quelles valeurs numériques apparaissent sur les quatre lignes, dans l’ordre ?",
            ["1, 0, 2, 2", "2, 0, 2, 3", "2, 0, 2, 2"],
            2,
            "Le é précomposé occupe deux octets en UTF-8. La chaîne vide est rendue dans Err et le dernier titre occupe deux octets. Seules deux chaînes passent dans le vecteur.",
          ),
          QuizQuestion(
            "On remplace taille(&titre) par taille(titre) et son paramètre par titre: String. Pourquoi l’appel à classer échoue-t-il alors à la compilation ?",
            [
              "Le calcul de n prolonge un emprunt mutable du vecteur.",
              "Le premier appel a consommé la String et n’a rendu que sa longueur.",
              "len transforme la String en caractères et empêche son déplacement.",
            ],
            1,
            "La signature par valeur déplace titre dans taille. Comme seul le nombre revient, le nom d’origine n’est plus utilisable. La signature en &str suffit pour cette lecture.",
          ),
          QuizQuestion(
            "Un journal doit conserver le titre original et l’index doit modifier sa propre version. Les deux collections possèdent des String indépendantes. Comment limiter les copies après validation ?",
            [
              "Cloner une seule fois pour le journal, puis déplacer l’original dans l’index.",
              "Déplacer la même String deux fois de suite dans les deux vecteurs.",
              "Stocker deux &str sur la variable locale de la boucle.",
            ],
            0,
            "Les deux collections demandent chacune une chaîne possédée. Une duplication explicite fournit la seconde. Le déplacement de l’original termine le transfert sans copie supplémentaire de son contenu.",
          ),
        ],
      ),
      ProfessionalModule(
        'Emprunts et durées de vie',
        'Les emprunts partagés permettent la lecture ; un emprunt mutable impose un accès exclusif compatible. Les annotations de durée de vie décrivent des relations, elles ne prolongent pas la vie des données.',
        'fn premier(texte: &str) -> &str {\n    texte.split_whitespace().next().unwrap_or("")\n}',
        'Conçois une API de vues et explique la relation entre source et résultat.',
        'Une annotation de lifetime ne rend pas valide une référence vers une valeur locale détruite.',
        documentTopics: [
          "rust-book-2b248113855e7b91c4bb",
          "rust-book-9ef8f68fe9a8ca0e319a",
          "rust-book-c9525205dbc5e2c52bac",
          "rust-book-c832446ecea141db60ea",
          "https://doc.rust-lang.org/std/primitive.str.html#method.get",
          "https://doc.rust-lang.org/error_codes/E0502.html",
        ],
        sections: [
          LessonSection(
            "Emprunter le début d’une ligne UTF-8",
            "Comme premier dans l’exemple initial, prefixe renvoie une tranche du texte reçu. Ici, la longueur demandée est exprimée en octets. Enregistre le code dans vue.rs et marque les frontières des caractères de « été » sur une règle graduée de 0 à 5.",
            code:
                "fn prefixe<'a>(texte: &'a str, fin: usize) -> Option<&'a str> {\n    texte.get(..fin)\n}\n\nfn main() {\n    let mut source = String::from(\"été\");\n    for fin in [3, 0, 5, 1, 6] {\n        let vue = prefixe(&source, fin);\n        match vue {\n            Some(s) => println!(\"{fin} [{s}]\"),\n            None => println!(\"{fin} refus\"),\n        }\n    }\n    source.push('!');\n    println!(\"{source}\");\n}",
          ),
          LessonSection(
            "Lire la relation entre source et résultat",
            "Le même paramètre de durée de vie 'a relie la référence d’entrée à celle que peut contenir Some. Le nombre fin est passé par valeur. Comme il n’y a qu’une entrée empruntée, Rust pourrait déduire la relation sans écrire 'a. La borne de droite de ..fin est exclue. Les deux é occupent chacun deux octets, le t en occupe un. Les coupures valides sont 0, 2, 3 et 5. Après la dernière lecture des vues, push peut emprunter la source en écriture.",
          ),
          LessonSection(
            "Distinguer une vue vide d’une erreur de coupe",
            "Lance rustc --edition=2021 vue.rs -o vue puis ./vue. Le cas courant affiche 3 [ét]. Les limites donnent 0 [] et 5 [été]. La position 1 coupe le premier é et la position 6 dépasse la chaîne. Dans ces deux cas d’erreur, get renvoie None et tu lis 1 refus puis 6 refus. La dernière ligne affiche « été! ». Pour tester le diagnostic E0502, déplace l’appel source.push('!') juste avant match vue. La mutation entre alors en conflit avec la lecture à venir de la vue.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec la source « aéo », que renvoient prefixe(&source, 2) puis prefixe(&source, 3) ?",
            [
              "None puis Some(\"aé\")",
              "Some(\"aé\") puis Some(\"aéo\")",
              "Some(\"a\") puis None",
            ],
            0,
            "Le a se termine après un octet et le é après trois. La première borne tombe au milieu du é. get refuse cette coupe au lieu de l’arrondir.",
          ),
          QuizQuestion(
            "Une fonction crée une String locale et tente de retourner une tranche de cette chaîne sous le type &'static str. Pourquoi Rust refuse-t-il ce retour ?",
            [
              "Une durée 'static interdit le texte accentué.",
              "Une fonction qui retourne une référence doit recevoir exactement deux références.",
              "Le stockage de la String locale disparaît à la sortie de la fonction.",
            ],
            2,
            "Une annotation décrit une contrainte de validité. La chaîne locale est détruite trop tôt pour la satisfaire. Renvoyer une String possédée permet au résultat de quitter la fonction.",
          ),
          QuizQuestion(
            "Une fonction libre lit un texte et un séparateur empruntés. Son résultat provient toujours du texte et doit rester utilisable après la destruction du séparateur. Quelle signature exprime ce contrat ?",
            [
              "fn debut<'a>(texte: &str, sep: &'a str) -> &'a str",
              "fn debut<'a>(texte: &'a str, sep: &str) -> &'a str",
              "fn debut<'a>(texte: &'a str, sep: &'a str) -> &'a str",
            ],
            1,
            "Seul texte partage la durée 'a avec le résultat. Le séparateur peut être emprunté pour le seul appel. Imposer la même durée aux deux entrées limiterait aussi l’utilisation du résultat à celle du séparateur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Enums, motifs et erreurs',
        'Option représente l’absence et Result un succès ou une erreur. Les motifs exhaustifs rendent les états visibles ; ? propage une erreur compatible.',
        'fn lire_nombre(texte: &str) -> Result<u32, std::num::ParseIntError> {\n    let n = texte.parse::<u32>()?;\n    Ok(n)\n}',
        "Modélise séparément l’absence d’un champ, une erreur de format et le refus d’une valeur par une règle métier.",
        'unwrap transforme un échec attendu en panic et ne remplace pas une politique d’erreur.',
        documentTopics: [
          "rust-book-038c56a41986acb4c43a",
          "rust-book-ecc4a8efa8d64d0f5666",
          "rust-book-972c2a8b8fdd57df084b",
          "rust-book-f156958dd1687499c547",
          "rust-book-c9eb74a2b60d5390a354",
          "https://doc.rust-lang.org/std/result/enum.Result.html#method.map_err",
          "https://doc.rust-lang.org/std/result/enum.Result.html#method.ok",
        ],
        sections: [
          LessonSection(
            "Décider si un numéro de page est recevable",
            "Dans page.rs, le lecteur reçoit un champ facultatif. Un champ absent signifie que le lecteur n’a demandé aucune page. Si le champ existe, il faut pouvoir le convertir en u32 et trouver la page dans un livret de 50 pages. Écris les quatre issues possibles avant de lire le match de main.",
            code:
                "enum Erreur {\n    Format,\n    HorsLivre(u32),\n}\n\nfn page(champ: Option<&str>) -> Result<Option<u32>, Erreur> {\n    let texte = match champ {\n        None => return Ok(None),\n        Some(s) => s,\n    };\n    let n = texte.parse::<u32>().map_err(|_| Erreur::Format)?;\n    if !(1..=50).contains(&n) {\n        return Err(Erreur::HorsLivre(n));\n    }\n    Ok(Some(n))\n}\n\nfn main() {\n    for champ in [Some(\"7\"), Some(\"50\"), None, Some(\"\"), Some(\"51\")] {\n        match page(champ) {\n            Ok(Some(n)) => println!(\"page {n}\"),\n            Ok(None) => println!(\"absent\"),\n            Err(Erreur::Format) => println!(\"format\"),\n            Err(Erreur::HorsLivre(n)) => println!(\"hors livre {n}\"),\n        }\n    }\n}",
          ),
          LessonSection(
            "Suivre le trajet d’une erreur de conversion",
            "Le premier match traite None avant tout calcul. Pour Some, parse tente la même conversion que lire_nombre dans l’exemple initial. map_err transforme une erreur de conversion en Erreur::Format. Le point d’interrogation renvoie immédiatement cette erreur ou extrait le nombre valide. Le contrôle des bornes peut alors conserver dans HorsLivre le numéro que le lecteur devra corriger.",
          ),
          LessonSection(
            "Comparer l’absence, le vide et le dépassement",
            "Lance rustc --edition=2021 page.rs -o page puis ./page. Le cas courant affiche page 7 et la limite haute affiche page 50. Le champ manquant affiche absent. La chaîne vide donne l’erreur format, tandis que 51 donne hors livre 51. Supprime provisoirement le bras Ok(None) et recompile. Le compilateur doit signaler que le match ne couvre plus tous les cas.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Quels résultats obtient-on pour page(Some(\"0\")) puis page(Some(\"-1\")) ?",
            [
              "Ok(None) puis Err(Erreur::HorsLivre(1))",
              "Err(Erreur::HorsLivre(0)) puis Err(Erreur::Format)",
              "Err(Erreur::Format) dans les deux cas",
            ],
            1,
            "Zéro est représentable en u32 et échoue au contrôle des pages. Le signe négatif empêche la conversion en entier non signé, donc le second appel quitte la fonction au point d’interrogation.",
          ),
          QuizQuestion(
            "Pour simplifier le code, on utilise champ.and_then(|s| s.parse::<u32>().ok()). Pourquoi la saisie « abc » semble-t-elle désormais absente ?",
            [
              "ok() transforme l’échec en None et and_then transmet ce None.",
              "parse lit une chaîne de lettres comme le nombre zéro.",
              "and_then ignore systématiquement les valeurs Some.",
            ],
            0,
            "L’information sur l’échec disparaît en convertissant le Result en Option. Conserver le Result permet à l’appelant de distinguer une faute de saisie d’un choix laissé vide.",
          ),
          QuizQuestion(
            "Une page peut aussi être réservée aux abonnés. On veut indiquer ce refus et obliger le compilateur à repérer les traitements à compléter. Que choisir ?",
            [
              "Renvoyer Ok(None) pour une page réservée.",
              "Réutiliser HorsLivre en ajoutant 50 au numéro demandé.",
              "Ajouter Erreur::AccesRestreint(u32) et garder des bras explicites sans motif générique.",
            ],
            2,
            "La variante porte le numéro réel et la cause du refus. Un match exhaustif qui énumérait les anciens cas devient incomplet. Le compilateur indique ainsi où prévoir le nouveau message.",
          ),
        ],
      ),
      ProfessionalModule(
        "Collections et itérateurs",
        "Une closure est une fonction anonyme, par exemple |n: &i32| *n % 2 == 0 && *n > minimum. Les barres délimitent les paramètres ; n emprunte un entier et *n lit sa valeur. La dernière expression renvoie un booléen : ce prédicat décide quels éléments filter conserve. minimum est lu depuis la portée environnante, donc la closure l’emprunte ici de façon immuable. input.iter() fournit des références &i32 ; copied() copie ces entiers dans le flux, mais filter donne encore à son prédicat une référence &i32 sur chaque élément examiné. Sans copied(), le prédicat recevrait &&i32. Les adaptateurs construisent un itérateur paresseux ; collect le parcourt et construit le Vec<i32> possédé. Le Vec source reste intact, l’ordre et les doublons sont conservés, et aucun tri n’est implicite.",
        "#![deny(warnings)]\n\n// The slice is borrowed. The returned Vec owns copied i32 values.\nfn selected_even_above(input: &[i32], minimum: i32) -> Vec<i32> {\n    let accepts = |n: &i32| *n % 2 == 0 && *n > minimum;\n    input.iter().copied().filter(accepts).collect()\n}\n\nfn main() {\n    assert!(selected_even_above(&[], 3).is_empty());\n    assert!(selected_even_above(&[-2, 0, 1, 3], 3).is_empty());\n    let input = vec![6, 3, 2, 4, 6];\n    assert_eq!(selected_even_above(&input, 3), vec![6, 4, 6]);\n    assert_eq!(input, vec![6, 3, 2, 4, 6]);\n    assert_eq!(selected_even_above(&[4], 3), vec![4]);\n\n    let mut visits = 0;\n    {\n        let _pending = input.iter().copied().filter(|n: &i32| {\n            visits += 1;\n            *n > 3\n        }); // No consumer: the closure body has not run.\n    } // Iterator and its mutable borrow of visits end here.\n    assert_eq!(visits, 0);\n    let observed: Vec<i32> = input.iter().copied().filter(|n: &i32| {\n        visits += 1;\n        *n > 3\n    }).collect(); // Traverses the complete finite input.\n    assert_eq!(visits, input.len());\n    assert_eq!(observed, vec![6, 4, 6]);\n\n    println!(\"PASS RUST iterators: empty, rejected, mixed, owned, lazy\");\n}\n",
        "Enregistre iterator_filter.rs. Avec Rust stable, relève rustc -vV, compile rustc --edition=2021 -D warnings iterator_filter.rs -o iterator-filter puis lance ./iterator-filter après compilation réussie. Vérifie vide, tous refusés, mixte, doublons, entrée inchangée et absence d’appel de la closure tant qu’aucun consommateur ne parcourt l’itérateur. Reconstruis une fonction qui conserve les entiers pairs dans un intervalle fermé et rend un Vec possédé sans modifier sa slice source. Annote les types produits par iter, copied, filter et collect ; teste bornes, négatifs, zéro et vide. Compare à une boucle explicite et explique ce qui changerait avec into_iter sur un Vec possédé.",
        "copied() retire la couche d’emprunt des éléments du flux, mais filter emprunte encore l’élément qu’il examine : son paramètre est &i32, pas i32 dans cet exemple. Remplacer iter par into_iter sur le Vec lui-même peut déplacer sa possession. Construire puis abandonner un itérateur ne réalise pas le traitement attendu. La petite mesure visits emprunte ce compteur de façon mutable ; le code attend la fin de cet emprunt avant de lire le compteur. Le nombre d’appels mesuré concerne ce parcours complet précis, pas tous les adaptateurs ni les consommations interrompues.",
        documentTopics: [
          "https://doc.rust-lang.org/book/ch13-01-closures.html",
          "https://doc.rust-lang.org/book/ch13-02-iterators.html",
          "https://doc.rust-lang.org/1.100.1/std/iter/trait.Iterator.html#method.filter",
          "https://doc.rust-lang.org/1.100.1/std/iter/trait.Iterator.html#method.copied",
        ],
        sections: [
          LessonSection(
            "Préalables locaux : syntaxe d’une closure",
            "Les fonctions, `Vec`, slices, emprunts partagés, `i32`, blocs et booléens ont été expliqués auparavant. Une closure est une fonction anonyme qui peut utiliser des variables de la portée où elle est construite. Dans `|n: &i32| *n % 2 == 0 && *n > minimum`, les barres délimitent le paramètre ; `n: &i32` emprunte un entier, `*n` en lit la valeur, `% 2 == 0` teste la parité et `&&` exige aussi le dépassement strict du seuil. La dernière expression est la valeur booléenne rendue, sans `return` obligatoire. `minimum` n’est pas un paramètre entre barres : cette closure le capture ici par emprunt immuable. L’inférence permettrait d’omettre l’annotation, mais elle est gardée pour rendre le contrat visible. Un prédicat est précisément cette fonction de décision.",
            code: "",
          ),
          LessonSection(
            "Les types à chaque étape",
            "Un itérateur fournit des éléments successifs. `input.iter()` emprunte la slice et produit des éléments `&i32` ; il ne déplace pas le `Vec` de l’appelant. `copied()` copie chaque petit entier et produit des éléments `i32`. Le contrat de `filter` prête une référence de chaque élément à son prédicat : celui-ci reçoit donc **`&i32`**, même après `copied`. Sans ce dernier, il recevrait **`&&i32`**. La closure lit l’entier avec `*n` et rend vrai pour les éléments à conserver. Le flux filtré continue à fournir des `i32` ; `collect()` construit ici le `Vec<i32>` demandé par le type de retour. Le résultat possède ses entiers, garde ordre et doublons, et ne trie rien.",
            code: "",
          ),
          LessonSection(
            "Capture et paresse",
            "Construire `filter(accepts)` prépare le parcours, sans exécuter le prédicat. `collect` demande tous les éléments et réalise le travail. Le petit essai `visits` rend ce point observable : une closure incrémente un compteur et l’emprunte donc de façon mutable. `_pending` est un nom volontairement inutilisé ; son bloc se termine sans demande d’élément, puis l’emprunt du compteur se termine et `visits` vaut encore zéro. Le `collect` suivant parcourt cette entrée finie entièrement ; après consommation, l’emprunt mutable est terminé et le compteur vaut la longueur d’entrée. Une closure qui modifie ses captures peut être appelée plusieurs fois ; Rust décrit cette capacité par `FnMut`. Cette observation n’impose aucun nombre universel d’appels aux autres adaptateurs ou à un consommateur qui s’arrêterait tôt.",
            code: "",
          ),
          LessonSection(
            "Possession et erreurs fréquentes",
            "La fonction emprunte `&[i32]` seulement pendant son appel. Les données retenues dans `Vec<i32>` sont copiées : elles peuvent survivre au tampon source sans référence expirée. `iter` sur ce `Vec` emprunte ses éléments, tandis que `into_iter` sur le `Vec` possédé en consommerait la possession. Une chaîne d’adaptateurs inutilisée ne fait pas le traitement demandé. Un filtre qui rend faux à la frontière exacte modifie le métier même si tous les types sont corrects. Il n’y a pas ici de somme susceptible de déborder ; `% 2` et les comparaisons sur `i32` restent définis aux bornes du type. L’allocation du `Vec` peut encore échouer selon la politique mémoire de Rust ; cet atelier ne prétend pas récupérer toute panne d’allocation.",
            code: "",
          ),
          LessonSection(
            "Cas, commandes et résultats",
            "Enregistre le programme complet sous `iterator_filter.rs`. Relève `rustc -vV`, compile `rustc --edition=2021 -D warnings iterator_filter.rs -o iterator-filter`, puis lance `./iterator-filter` après réussite. Le source utilise aussi `#![deny(warnings)]`, attribut de crate qui transforme les avertissements du compilateur en erreurs. Vide : vide. `[-2,0,1,3]` avec seuil 3 : vide. `[6,3,2,4,6]` : `[6,4,6]`, avec ordre et doublons conservés et entrée intacte. `[4]` : `[4]`. Le compteur distingue adaptateur inutilisé et consommation complète. La sortie attendue est `PASS RUST iterators: empty, rejected, mixed, owned, lazy`, code 0.",
            code: "",
          ),
          LessonSection(
            "Vérification et limites",
            "Le 11 décembre 2026, les octets exacts ont été exécutés via le bac officiel Rust Playground, Rust 1.100.1 stable, édition 2021, profil debug. Les métadonnées étaient identiques avant et après l’essai. La réponse a indiqué une compilation puis une exécution réussies, code 0, avec la ligne PASS attendue et sans avertissement. L’API ne fournit pas un argument libre `-D warnings` ; c’est l’attribut `#![deny(warnings)]` du source qui porte cette exigence dans l’essai distant. La commande locale reste à refaire dans le laboratoire de l’élève. Aucun résultat local Windows, toutes entrées possibles, benchmark ou validation de l’exercice indépendant n’est déduit de cet essai.",
            code: "",
          ),
          LessonSection(
            "Construction autonome",
            "Depuis le contrat, construis une sélection d’entiers pairs dans un intervalle fermé. Indique les types entre `iter`, `copied`, `filter` et `collect`. Écris les attentes pour les bornes incluses, négatifs, zéro, doublons, vide et intervalle inversé avant de coder. Compare le résultat à une boucle explicite et garde la source intacte. Explique séparément ce qui changerait en consommant un `Vec` avec `into_iter`, sans multiplier les `clone` pour masquer une possession mal choisie.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Quel type le paramètre n reçoit-il dans iter().copied().filter(|n: &i32| ...) ?",
            [
              "i32, car copied supprime tous les emprunts futurs",
              "&i32, car filter emprunte l’élément i32 qu’il examine",
              "&&i32, même après copied",
            ],
            1,
            "iter donne &i32, copied fournit i32, puis le contrat de filter est un prédicat recevant une référence sur cet élément. Sans copied, cette référence supplémentaire donnerait &&i32.",
          ),
          QuizQuestion(
            "Pourquoi visits vaut-il encore zéro après l’abandon de _pending ?",
            [
              "Parce qu’aucun consommateur n’a demandé d’élément au filtre",
              "Parce que les closures Rust ne s’exécutent jamais",
              "Parce que collect a déjà mémorisé la réponse",
            ],
            0,
            "La construction de cet adaptateur est paresseuse. Le collect suivant parcourt toute l’entrée finie et déclenche les appels observés.",
          ),
          QuizQuestion(
            "Que possède le Vec<i32> rendu par collect dans cette fonction ?",
            [
              "Uniquement des références vers la slice locale",
              "Le verrou du Vec d’entrée",
              "Ses propres éléments i32 copiés",
            ],
            2,
            "Le type Vec<i32> et copied établissent un résultat propriétaire de ses entiers. L’emprunt de la slice sert au parcours et ne devient pas un champ emprunté du résultat.",
          ),
        ],
      ),
      ProfessionalModule(
        'Traits et génériques',
        "Un trait regroupe les opérations exigées par une interface. Une borne générique permet au compilateur de choisir l’implémentation pour chaque type concret. Une référence à un objet de trait peut désigner différentes implémentations au cours de l’exécution.",
        "trait Depot {\n    fn contient(&self, id: u32) -> bool;\n}\n\nfn existe<D: Depot>(depot: &D, id: u32) -> bool {\n    depot.contient(id)\n}",
        'Injecte un dépôt générique puis compare avec un objet de trait.',
        'Choisir un trait très large impose des dépendances inutiles aux implémentations et aux tests.',
        documentTopics: [
          "rust-book-a7adcf3786cf0c60f3af",
          "rust-book-bc93646dd7817a10c240",
          "rust-book-f15b373c89e24248e4e9",
          "rust-book-3c7661e9f7d5c2245e7c",
          "rust-book-49a5ed3f48b2fd242f29",
          "rust-book-853a26dcb57273b9d70a",
        ],
        sections: [
          LessonSection(
            "Interroger deux dépôts par le même contrat",
            "Dans depot.rs, le trait ne demande qu’un test de présence. Le dépôt Local connaît un seul identifiant et le dépôt Vide ne connaît aucun document. On enrichit la fonction existe de l’exemple initial en lui faisant renvoyer un Result. Elle peut ainsi refuser la clé 0 avant de consulter le dépôt. Repère les deux types concrets dans main, puis le tableau qui permet de les parcourir ensemble.",
            code:
                "trait Depot {\n    fn contient(&self, id: u32) -> bool;\n}\n\nstruct Local(u32);\nstruct Vide;\n\nimpl Depot for Local {\n    fn contient(&self, id: u32) -> bool { self.0 == id }\n}\nimpl Depot for Vide {\n    fn contient(&self, _id: u32) -> bool { false }\n}\n\nfn existe<D: Depot + ?Sized>(depot: &D, id: u32) -> Result<bool, &'static str> {\n    if id == 0 { return Err(\"cle invalide\"); }\n    Ok(depot.contient(id))\n}\n\nfn main() {\n    let local = Local(7);\n    let vide = Vide;\n    println!(\"{:?}\", existe(&local, 7));\n    let depots: [&dyn Depot; 2] = [&local, &vide];\n    for depot in depots {\n        println!(\"{:?}\", existe(depot, 7));\n    }\n    println!(\"{:?}\", existe(&local, 0));\n}",
          ),
          LessonSection(
            "Lire le type de D à chaque appel",
            "À la première recherche, D vaut Local. Le compilateur connaît directement la méthode à appeler. Dans la boucle, D vaut dyn Depot. Chaque référence contient les informations qui permettent de retrouver la méthode du dépôt visé dans une table à l’exécution. La borne ?Sized lève l’exigence implicite de taille connue pour D. Le service reçoit toujours une référence de taille connue. Aucun dépôt n’est copié et le tableau n’exige aucune allocation sur le tas.",
          ),
          LessonSection(
            "Comparer les chemins avec la même requête",
            "Exécute rustc --edition=2021 depot.rs -o depot puis ./depot. Le cas courant affiche deux fois Ok(true) pour Local, d’abord directement puis par le tableau. Le cas limite du dépôt vide donne Ok(false). La clé 0 produit l’erreur Err(\"cle invalide\"). Pour comparer les coûts, mesure le même lot de recherches avec les deux formes d’appel en compilation optimisée. Retire les affichages de la boucle mesurée et vérifie que les totaux concordent.",
          ),
        ],
        questions: [
          QuizQuestion(
            "On remplace Local(7) par Local(9) et on inverse l’ordre du tableau. Que produisent les trois recherches de la clé 7 ?",
            [
              "Ok(true), Ok(false), Ok(true)",
              "Ok(false), Ok(false), Err(\"cle invalide\")",
              "Trois fois Ok(false)",
            ],
            2,
            "La clé 7 reste valide. Local ne possède plus que 9 et Vide ne contient rien. Interroger Local directement ou à travers dyn Depot donne la même réponse.",
          ),
          QuizQuestion(
            "Si l’on supprime seulement + ?Sized, pourquoi existe(&local, 7) compile-t-il encore alors que existe(depot, 7) échoue dans la boucle ?",
            [
              "La borne implicite Sized accepte Local et exclut dyn Depot comme type D.",
              "Le tableau déplace local au premier tour et rend le second emprunt impossible.",
              "Un trait dont la méthode renvoie bool exige une référence mutable.",
            ],
            0,
            "La taille de Local est connue à la compilation. Celle du type effacé dyn Depot ne l’est pas. La référence &dyn Depot a bien une taille connue, mais la borne par défaut s’applique ici à D lui-même.",
          ),
          QuizQuestion(
            "Une application choisit au démarrage entre un dépôt réseau et un dépôt local, tous deux déjà construits. Elle doit conserver un seul emprunt pour une série de requêtes. Quel type convient ?",
            [
              "&Local pour les deux branches du choix.",
              "&dyn Depot, si les deux types implémentent Depot et vivent assez longtemps.",
              "dyn Depot stocké directement dans une variable locale sans référence.",
            ],
            1,
            "Les deux références concrètes peuvent être converties en &dyn Depot. Le service appelle alors la méthode du type sélectionné, et le propriétaire de chaque dépôt reste responsable de sa durée de vie.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fichiers, formats et ressources',
        "Un fichier est fermé à sa destruction et les erreurs de cette fermeture sont ignorées par Drop. Avant de remplacer un index, borne la lecture, vérifie le décodage et les règles métier, puis contrôle explicitement l’écriture et la synchronisation du nouveau fichier.",
        'let texte = std::fs::read_to_string(chemin)?;\nlet lignes: Vec<&str> = texte.lines().collect();',
        'Importe un index avec limites de taille, données invalides et remplacement cohérent du fichier final.',
        'Accepter un document syntaxiquement correct ne garantit pas ses invariants ni sa taille raisonnable.',
        documentTopics: [
          "rust-book-6a4df62883a1afcb835e",
          "rust-book-87a8678c1bac40f2e16b",
          "rust-book-3829679c1759dd411dad",
          "https://doc.rust-lang.org/std/io/trait.Read.html#method.take",
          "https://doc.rust-lang.org/std/str/fn.from_utf8.html",
          "https://doc.rust-lang.org/std/fs/struct.File.html#method.create_new",
          "https://doc.rust-lang.org/std/io/trait.Write.html#method.write_all",
          "https://doc.rust-lang.org/std/fs/struct.File.html#method.sync_all",
          "https://doc.rust-lang.org/std/fs/fn.rename.html",
        ],
        sections: [
          LessonSection(
            "Détecter un octet de trop",
            "La fonction read_to_string de l’exemple initial charge tout le fichier. Dans import.rs, limite l’entrée à cinq octets, séparateurs compris. Un index contient une ou plusieurs clés formées de lettres minuscules ASCII, séparées par un saut de ligne, sans ligne vide ni saut final. Pour rendre les essais reproductibles, main fournit au lecteur des tranches d’octets. Un fichier ouvert avec File::open peut aussi servir de source.",
            code:
                "use std::fs::{self, File};\nuse std::io::{self, ErrorKind, Read, Write};\n\nfn invalide(motif: &'static str) -> io::Error {\n    io::Error::new(ErrorKind::InvalidData, motif)\n}\n\nfn importer(source: impl Read) -> io::Result<()> {\n    let mut octets = Vec::new();\n    source.take(6).read_to_end(&mut octets)?;\n    if octets.len() > 5 { return Err(invalide(\"taille\")); }\n    let texte = std::str::from_utf8(&octets).map_err(|_| invalide(\"utf8\"))?;\n    for cle in texte.split('\\n') {\n        if cle.is_empty() || !cle.bytes().all(|b| b.is_ascii_lowercase()) {\n            return Err(invalide(\"cle\"));\n        }\n    }\n    let mut tmp = File::create_new(\"lot.tmp\")?;\n    let ecriture = tmp.write_all(&octets).and_then(|_| tmp.sync_all());\n    drop(tmp);\n    let bilan = ecriture.and_then(|_| fs::rename(\"lot.tmp\", \"lot.idx\"));\n    if bilan.is_err() { let _ = fs::remove_file(\"lot.tmp\"); }\n    bilan\n}\n\nfn main() -> io::Result<()> {\n    let cas: [&[u8]; 5] = [b\"a\\nb\", b\"ab\\ncd\", b\"ab\\ncde\", b\"\\xff\", b\"x\\n\"];\n    for donnees in cas {\n        match importer(donnees) {\n            Ok(()) => println!(\"ok {}\", donnees.len()),\n            Err(e) if e.kind() == ErrorKind::InvalidData => println!(\"refus {e}\"),\n            Err(e) => return Err(e),\n        }\n    }\n    assert_eq!(fs::read(\"lot.idx\")?, b\"ab\\ncd\".to_vec());\n    Ok(())\n}",
          ),
          LessonSection(
            "Suivre la dernière version valide",
            "take(6) permet de détecter un dépassement dès le sixième octet. Le programme rejette une entrée trop longue avant de décoder l’UTF-8, puis contrôle chaque clé. Après validation, create_new refuse un temporaire déjà présent. write_all tente l’écriture complète et sync_all demande la synchronisation seulement en cas de succès. Le fichier est fermé avant le renommage. En cas d’échec d’écriture ou de renommage, le programme tente de retirer son propre temporaire et rend l’erreur initiale. Une erreur de nettoyage peut laisser lot.tmp sur place.",
          ),
          LessonSection(
            "Vérifier le contenu après trois refus",
            "Dans un dossier neuf et privé, réserve lot.tmp et lot.idx à cet essai. Utilise Rust stable 1.85 ou ultérieur et un système de fichiers permettant de remplacer un fichier voisin par renommage. Lance rustc --edition=2021 import.rs -o import_index puis ./import_index. Le cas courant donne ok 3 et la limite donne ok 5. Les trois erreurs affichent refus taille, refus utf8 et refus cle. L’assertion finale relit les cinq octets de la dernière version valide, y compris le saut de ligne entre ab et cd. Cette vérification porte sur un seul rédacteur et ne garantit pas la persistance du renommage après une panne électrique.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après l’import réussi de « ab », on essaie deux lots. Le premier contient « a1 ». Le second contient cinq lettres ASCII suivies de l’octet 0xFF. Quels motifs de refus obtient-on dans l’ordre ?",
            ["utf8 puis cle", "cle puis taille", "cle puis utf8"],
            1,
            "Le chiffre 1 est valide en UTF-8 mais interdit dans une clé. Le lot suivant dépasse cinq octets. La vérification de longueur s’exécute avant le décodage et le fichier conserve « ab ».",
          ),
          QuizQuestion(
            "Après avoir remplacé take(6) par take(5), on voit l’entrée « abcdef » publiée sous la forme « abcde ». Quel est le défaut ?",
            [
              "write_all réserve un octet pour marquer la fin du fichier.",
              "from_utf8 retire le dernier caractère d’un texte ASCII.",
              "Le lecteur signale une fin après cinq octets et masque ainsi le dépassement.",
            ],
            2,
            "Avec cette limite de lecture, octets.len() ne peut plus dépasser 5. Autoriser la lecture d’un octet supplémentaire distingue un fichier exactement à la limite d’un fichier tronqué.",
          ),
          QuizQuestion(
            "Deux importateurs peuvent désormais travailler dans le même dossier. Comment éviter que l’un écrase le fichier de préparation de l’autre tout en maîtrisant l’ordre de publication ?",
            [
              "Créer des temporaires distincts avec création exclusive dans le dossier final et coordonner les publications par un verrou commun.",
              "Supprimer lot.tmp au début de chaque import puis réutiliser ce nom.",
              "Ouvrir le même fichier final en ajout et synchroniser chaque ligne.",
            ],
            0,
            "La création exclusive empêche de reprendre le temporaire d’un autre rédacteur. Un protocole partagé de verrouillage permet de vérifier la version attendue avant de renommer. Chaque rédacteur nettoie uniquement son propre fichier.",
          ),
        ],
      ),
      ProfessionalModule(
        "Concurrence et partage",
        "Un traitement concurrent n’a pas besoin de partager une collection mutable. Le programme lit une slice immuable et confie ses deux moitiés à deux threads bornés. Chacun produit un Vec possédé. Le parent rejoint les deux handles puis rassemble les résultats dans l’ordre des moitiés. L’ancien Vec de sortie ne change que si les deux traitements ont réussi. checked_mul(2) rend la plage numérique explicite. La limite 128 borne l’entrée et les deux allocations de résultats, sans promettre une récupération de toute panne d’allocation ou de création de thread.",
        "use std::thread;\n\n#[derive(Debug, PartialEq, Eq)]\nenum WorkError { Limit, Range, WorkerPanicked }\nfn process(input: &[u32]) -> Result<Vec<u32>, WorkError> {\n    input.iter().map(|n| n.checked_mul(2).ok_or(WorkError::Range)).collect()\n}\nfn replace_with(input: &[u32], out: &mut Vec<u32>,\n                worker: fn(&[u32]) -> Result<Vec<u32>, WorkError>) -> Result<(), WorkError> {\n    if input.len() > 128 { return Err(WorkError::Limit); }\n    let middle = input.len() / 2;\n    let (first, second) = input.split_at(middle);\n    let candidate = thread::scope(|scope| {\n        let left = scope.spawn(|| worker(first));\n        let right = scope.spawn(|| worker(second));\n        // Always join both explicitly, so no child panic is hidden in autojoin.\n        let a = left.join();\n        let b = right.join();\n        match (a, b) {\n            (Ok(a), Ok(b)) => {\n                let mut all = a?;\n                all.extend(b?);\n                Ok(all)\n            }\n            _ => Err(WorkError::WorkerPanicked),\n        }\n    })?;\n    *out = candidate;\n    Ok(())\n}\nfn replace(input: &[u32], out: &mut Vec<u32>) -> Result<(), WorkError> {\n    replace_with(input, out, process)\n}\nfn main() {\n    let mut out = vec![9];\n    replace(&[1, 2, 3], &mut out).unwrap();\n    println!(\"{out:?}\");\n}\n#[cfg(test)]\nmod tests {\n    use super::*;\n    #[test]\n    fn ordered_and_empty() {\n        let mut out = vec![9];\n        replace(&[1, 2, 3], &mut out).unwrap();\n        assert_eq!(out, vec![2, 4, 6]);\n        replace(&[], &mut out).unwrap();\n        assert!(out.is_empty());\n    }\n    #[test]\n    fn failure_keeps_old_output() {\n        let mut out = vec![9];\n        assert_eq!(replace(&[1, u32::MAX], &mut out), Err(WorkError::Range));\n        assert_eq!(out, vec![9]);\n        assert_eq!(replace(&[0; 129], &mut out), Err(WorkError::Limit));\n        assert_eq!(out, vec![9]);\n    }\n    #[test]\n    fn panic_is_visible_after_join() {\n        fn panics(_: &[u32]) -> Result<Vec<u32>, WorkError> { panic!(\"injected panic\") }\n        let mut out = vec![9];\n        assert_eq!(replace_with(&[1, 2], &mut out, panics), Err(WorkError::WorkerPanicked));\n        assert_eq!(out, vec![9]); // Panic hook may still write to stderr.\n    }\n}\n",
        "Relève rustc -vV puis compile rustc --edition=2021 -D warnings scoped_workers.rs -o scoped-workers et rustc --edition=2021 -D warnings --test scoped_workers.rs -o scoped-tests. Lance après compilation réussie. Compare ordre impair, vide, u32::MAX dans la seconde moitié et 129 éléments. Le test de panic joint explicitement le thread ; son hook peut écrire sur stderr même si le test réussit.",
        "Un ? immédiatement après le premier join pourrait laisser un autre handle à l’autojonction : si cet autre travailleur panique, scope peut alors paniquer au lieu de rendre l’erreur prévue. Le code joint donc explicitement tous les handles. Le mécanisme de panic suppose le déroulement de pile ; panic=abort termine le processus. Une panne de création de thread peut encore provoquer un panic de spawn ; cette API ne prétend pas la convertir en WorkError. L’attente de join n’a pas de borne temps réel.",
        documentTopics: [
          "rust-book-7c169818bf0287c66ce8",
          "https://doc.rust-lang.org/std/thread/fn.scope.html",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Un thread peut travailler sur une moitié immuable d’une slice. thread::scope permet ces emprunts locaux parce que les threads sont rejoints avant la sortie de scope. split_at donne deux sous-plages sans copie. Une closure || capture les accès requis ; spawn la lance et rend un handle. join attend sa fin et retourne un Result, distinct du Result métier renvoyé par process. collect construit ici Result<Vec<u32>,WorkError> depuis des résultats individuels ; la première erreur métier empêche d’obtenir un candidat valide. replace_with reçoit aussi un pointeur de fonction worker de type fn(&[u32])->Result<Vec<u32>,WorkError>. replace lui passe process ; le test négatif passe une fonction qui panique. Les deux utilisent donc le même protocole de jonction et d’engagement.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "La jonction des deux handles est toujours effectuée avant le match, même si le premier travailleur échoue. Un panic de travailleur devient WorkerPanicked et un échec numérique devient Range. Les deux résultats corrects sont concaténés en ordre gauche/droite, ce qui conserve l’ordre des entrées malgré l’ordonnancement libre. L’affectation finale déplace le candidat dans out. Les emprunts des deux slices finissent avec la portée des threads ; aucune copie forcée de toute l’entrée ni Mutex n’est nécessaire pour ces lectures partagées.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Un ? immédiatement après le premier join pourrait laisser un autre handle à l’autojonction : si cet autre travailleur panique, scope peut alors paniquer au lieu de rendre l’erreur prévue. Le code joint donc explicitement tous les handles. Le mécanisme de panic suppose le déroulement de pile ; panic=abort termine le processus. Une panne de création de thread peut encore provoquer un panic de spawn ; cette API ne prétend pas la convertir en WorkError. L’attente de join n’a pas de borne temps réel.",
            code: "",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "main : [2, 4, 6]/code 0. Les deux tests métier attendent une sortie dans le même ordre, vide->vide, Range ou Limit avec out==[9]. Le troisième test injecte le panic via replace_with et attend WorkerPanicked avec out==[9], après jonction des deux handles. Le programme est un source autonome sans dépendances externes.",
            code: "",
          ),
          LessonSection(
            "Vérification",
            "Le 10 décembre 2026, les octets exacts de ce programme ont été exécutés sous Linux dans le bac officiel play.rust-lang.org, avec Rust 1.100.1 stable, édition 2021, profil debug. Le main a rendu le code 0 avec [2, 4, 6] sur stdout et les trois tests ont réussi. Les métadonnées du compilateur étaient identiques avant et après les essais. L’API n’expose pas -D warnings : le succès distant n’établit pas cette option des commandes locales. L’exécution locale Windows demeure bloquée. Ces essais couvrent les cas livrés, sans prouver tous les ordonnancements, toutes les pannes ni les exercices de construction autonome.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Depuis un cahier des charges, écris un pipeline de lots numérotés avec au plus deux travailleurs. Préserve ordre de sortie, limite de mémoire et jonction de tous les handles après le premier échec. Compare propriété de résultats et partage via Mutex ; ajoute une politique d’arrêt coopératif et documente les erreurs encore capables de paniquer.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pourquoi peut-on emprunter input dans ces threads ?",
            [
              "Parce que tout thread Rust vit moins de 1 ms",
              "Parce que scope garantit leur jonction avant la fin de la portée",
              "Parce que Vec copie toujours toutes ses données",
            ],
            1,
            "La durée de vie des données empruntées couvre toute la portée des threads. Un spawn ordinaire demanderait une autre politique de possession/durée de vie.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Async et annulation',
        'Une Future progresse lorsqu’elle est interrogée par un exécuteur. Annuler en abandonnant une future peut interrompre une opération ; ses effets déjà appliqués doivent rester compris.',
        'async fn traiter() -> Result<(), Erreur> {\n    let contenu = charger().await?;\n    enregistrer(contenu).await\n}',
        'Teste délai, abandon d’un client et reprise idempotente dans le runtime choisi.',
        'Un calcul CPU long dans une tâche async peut bloquer les autres tâches de son exécuteur.',
      ),
      ProfessionalModule(
        'Tests, outils et livraison Rust',
        'Tests unitaires, intégration et documentation compilée vérifient des contrats complémentaires. fmt et clippy améliorent la cohérence sans remplacer les essais de comportement.',
        'cargo fmt --check\ncargo clippy --all-targets -- -D warnings\ncargo test\ncargo build --release',
        "Livre une bibliothèque Rust et son interface en ligne de commande avec des tests d’erreur, des exemples de documentation vérifiables et une mesure de performance sur un corpus représentatif.",
        'Un programme qui compile sans erreur d’emprunt peut encore contenir une erreur d’algorithme ou de protocole.',
        documentTopics: [
          "rust-book-f9e18f7b2d97f304fa6d",
          "rust-book-2f23f3435edf42a22b56",
          "rust-book-b223fd06ab17da59804c",
          "rust-book-e2951c077a5bf1e92e47",
          "rust-book-c42c86caf9aada701680",
          "https://doc.rust-lang.org/cargo/commands/cargo-test.html",
          "https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-crates",
          "https://doc.rust-lang.org/std/process/struct.Command.html#method.output",
          "https://doc.rust-lang.org/std/process/struct.ExitCode.html#associatedconstant.FAILURE",
        ],
        sections: [
          LessonSection(
            "Fixer le contrat public dans src/lib.rs",
            "Avec Rust stable 1.85 ou ultérieur et Cargo, lance cargo new --lib --edition 2021 --vcs none index_mots. Dans ce nouveau dossier, remplace le contenu de src/lib.rs par ce bloc. L’indexeur compte les mots séparés par des espaces blancs et refuse une entrée de plus de huit octets. La documentation illustre le cas courant. Les deux tests unitaires couvrent le texte vide et la borne incluse.",
            code:
                "/// Compte les mots d’un texte de huit octets au maximum.\n///\n/// # Errors\n/// Renvoie une erreur si le texte dépasse huit octets.\n///\n/// ```\n/// assert_eq!(index_mots::compter(\"un deux\"), Ok(2));\n/// ```\npub fn compter(texte: &str) -> Result<usize, &'static str> {\n    if texte.len() > 8 {\n        return Err(\"trop long\");\n    }\n    Ok(texte.split_whitespace().count())\n}\n\n#[cfg(test)]\nmod tests {\n    use super::compter;\n\n    #[test]\n    fn vide() {\n        assert_eq!(compter(\"\"), Ok(0));\n    }\n\n    #[test]\n    fn huit_octets() {\n        assert_eq!(compter(\"1234 678\"), Ok(2));\n    }\n}",
          ),
          LessonSection(
            "Rendre le refus observable dans src/main.rs",
            "Ajoute ce fichier à côté de lib.rs. Le programme attend son texte dans le premier argument Unicode et ignore les suivants. La branche de succès écrit le nombre sur la sortie standard. Une entrée trop longue ou un argument oublié donnent un diagnostic sur la sortie d’erreur et un code de sortie d’échec.",
            code:
                "use std::process::ExitCode;\n\nfn main() -> ExitCode {\n    let Some(texte) = std::env::args().nth(1) else {\n        eprintln!(\"texte requis\");\n        return ExitCode::FAILURE;\n    };\n    match index_mots::compter(&texte) {\n        Ok(n) => {\n            println!(\"{n}\");\n            ExitCode::SUCCESS\n        }\n        Err(e) => {\n            eprintln!(\"{e}\");\n            ExitCode::FAILURE\n        }\n    }\n}",
          ),
          LessonSection(
            "Tester le binaire dans tests/cli.rs",
            "Crée le dossier tests à la racine du projet et enregistre ce bloc dans tests/cli.rs. Cargo fournit le chemin du binaire au test d’intégration. output capture les deux flux et le statut. Un lancement réussi peut conduire à un refus métier, donc le test examine aussi le statut du processus.",
            code:
                "use std::process::Command;\n\n#[test]\nfn refuse_neuf_octets() {\n    let sortie = Command::new(env!(\"CARGO_BIN_EXE_index_mots\"))\n        .arg(\"123456789\")\n        .output()\n        .expect(\"lancement du binaire\");\n    assert!(!sortie.status.success());\n    assert!(sortie.stdout.is_empty());\n    assert_eq!(String::from_utf8_lossy(&sortie.stderr).trim(), \"trop long\");\n}",
          ),
          LessonSection(
            "Lire les résultats avant la livraison",
            "Depuis la racine du projet, lance cargo test --offline. Attends deux tests unitaires, un test d’intégration et un exemple de documentation réussis. Le binaire peut indiquer séparément zéro test unitaire. Vérifie ensuite cargo build --release --offline. Lance ./target/release/index_mots \"un deux\" puis ./target/release/index_mots \"1234 678\". Le cas courant et la limite doivent tous deux afficher 2. Avec 123456789, le programme doit écrire trop long sur la sortie d’erreur et sortir en échec. Avec les composants correspondants, cargo fmt --check et cargo clippy --all-targets -- -D warnings contrôlent la mise en forme et les avertissements.",
          ),
          LessonSection(
            "Mesurer une charge représentative",
            "Pour estimer le débit de la bibliothèque, prépare en mémoire un lot de 10 000 titres avec 8 000 entrées courtes, 1 000 entrées de huit octets et 1 000 refus. Chronomètre les appels à compter dans un même processus optimisé, additionne les mots et vérifie le nombre de refus. Répète la mesure, rapporte la médiane et indique la version de Rust. Si tu mesures aussi la commande lancée séparément, son temps comprend le démarrage du processus.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec l’argument unique « été été », que produisent la commande et son statut de sortie ?",
            [
              "trop long sur la sortie d’erreur et un échec.",
              "2 sur la sortie standard et un succès.",
              "7 sur la sortie standard et un succès.",
            ],
            0,
            "Chaque « été » occupe cinq octets en UTF-8. L’espace porte le total à onze. Le contrôle de taille refuse la chaîne avant de compter les mots.",
          ),
          QuizQuestion(
            "Une modification remplace eprintln! par println! pour le refus « trop long ». Les tests de la bibliothèque passent encore. Quel contrôle détecte le changement ?",
            [
              "Le test vide, qui contrôle le nombre de mots.",
              "Le test d’intégration refuse_neuf_octets, qui exige une sortie standard vide.",
              "La construction en Release, qui interdit println! dans une branche Err.",
            ],
            1,
            "La bibliothèque rend toujours la même erreur. Le processus envoie maintenant le diagnostic sur le mauvais flux. Le test qui lance le binaire et observe stdout et stderr détecte cette régression.",
          ),
          QuizQuestion(
            "La documentation publique promet maintenant que plusieurs espaces consécutifs séparent deux mots. Comment faire vérifier cet exemple publié à chaque livraison ?",
            [
              "Inscrire la sortie dans un commentaire ordinaire et exécuter cargo fmt --check.",
              "Ajouter l’exemple dans le journal de livraison et construire en Release.",
              "Ajouter un bloc de code avec assert_eq! dans la documentation de compter et exécuter cargo test --doc.",
            ],
            2,
            "Un exemple Rust exécutable dans les commentaires de documentation de la bibliothèque devient un test. L’assertion sur compter(\"a   b\") et Ok(2) vérifie la promesse dans le texte même qui la présente.",
          ),
        ],
      ),
    ],
  ),
  'assembly': ProfessionalProgram(
    prerequisites: [],
    environment:
        'x86-64, syntaxe Intel, assembleur NASM et environnement Linux x86-64 ou VM de laboratoire. '
        'Les conventions System V et appels système de ces modules ne sont pas celles de Windows ou ARM. '
        'Les premiers pas enseignent bits, adresses, sauts et call/ret ; le module ABI reprend localement '
        'le petit appelant C nécessaire, sans exiger un autre cours. Assemble seulement après avoir choisi '
        'elf64 ; un objet elf64 ne peut pas être exécuté comme un programme Windows natif.',
    reference: 'https://www.nasm.us/doc/',
    project: 'Bibliothèque de routines x86-64 testée depuis C',
    requirements: [
      'Documenter ABI, registres modifiés, tailles et préconditions.',
      'Écrire routines de tableaux et texte avec bornes et retours explicites.',
      'Tester cas vides, tailles, conservation des registres et mémoire.',
      'Comparer résultats et performances à une référence C sans comportement indéfini.',
    ],
    modules: [
      ProfessionalModule(
        'Architecture et registres',
        'Les registres ont des tailles et sous-registres distincts. En x86-64, écrire dans un registre 32 bits met à zéro la partie haute du registre 64 bits correspondant.',
        'mov rax, -1\nmov eax, 7\n; rax vaut maintenant 7',
        'Trace les octets de plusieurs écritures et documente leurs effets sur les registres complets.',
        'Supposer qu’une écriture 8 bits efface aussi les bits hauts confond deux comportements distincts.',
        documentTopics: ['nasm-manual-623cd0b118dfff1ee6d3'],
        sections: [
          LessonSection(
            'Des bits au registre complet',
            'Un bit vaut 0 ou 1 ; huit bits forment un octet. rax contient 64 bits, '
                'eax ses 32 bits bas et al ses 8 bits bas. mov destination, source copie '
                'une valeur ; il ne supprime pas la source. Dans cet exemple, -1 met '
                'tous les bits de rax à 1, puis écrire eax remet les 32 bits hauts à zéro. '
                'Le résultat complet vaut donc 7. En revanche, remplacer seulement eax '
                'par al laisserait les autres bits à 1 : rax vaudrait 0xFFFFFFFFFFFFFF07. '
                'Cette trace se fait en mode 64 bits ; elle ne constitue pas un programme autonome.',
          ),
          LessonSection(
            'Vérification autonome',
            'Dans le programme Linux des premiers pas, place les deux instructions '
                'avant la sélection du syscall de fin. Observe rax au débogueur avant '
                'que eax soit réutilisé. Compare séparément mov eax, 0 et mov al, 0 '
                'après mov rax, -1 : attends 0 et 0xFFFFFFFFFFFFFF00. '
                'Un code de sortie limité à huit bits ne permet pas de distinguer ces deux résultats complets.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Après mov rax, -1 puis mov eax, 7, que contient rax en mode 64 bits ?',
            ['0xFFFFFFFF00000007', '7', 'Une valeur indéfinie'],
            1,
            'L’écriture dans eax remet les 32 bits hauts de rax à zéro. Une écriture dans al ne le ferait pas.',
          ),
          QuizQuestion(
            'Pourquoi echo du code de sortie ne suffit-il pas à vérifier les 64 bits de rax ?',
            [
              'Le terminal restitue ici seulement les huit bits bas du code de sortie',
              'mov détruit toujours le résultat',
              'rax est toujours signé',
            ],
            0,
            'Deux résultats différents peuvent avoir les mêmes huit bits bas. Observe le registre complet avant sa réutilisation.',
          ),
        ],
      ),
      ProfessionalModule(
        "Arithmétique et indicateurs",
        "Un même calcul de bits peut déborder dans une interprétation et pas dans l’autre. Trois routines permettent de lire les décisions complètes dans un harnais C : 0xff+1 sur 8 bits, 0x7f+1 sur 8 bits, et comparaison de 0xff à 1. On capture CF et OF immédiatement après ADD, ou les prédicats unsigned below et signed less après CMP. Le résultat entier encode le premier booléen en bit 0 et le second en bit 1. Les attentes numériques se distinguent ainsi d’un affichage de registre tronqué ou d’une lecture de flags trop tardive.",
        "; NASM ELF64, System V AMD64. No arguments; uint32_t encoded flags in eax.\n; Volatile rax/rcx/rdx changed, no callee-saved registers changed.\nbits 64\nglobal flags_carry\nglobal flags_overflow\nglobal comparison_orders\nsection .text\nflags_carry:\n    mov al, 0xff\n    add al, 1\n    setc dl\n    seto cl\n    movzx eax, dl\n    movzx ecx, cl\n    shl ecx, 1\n    or eax, ecx\n    ret\nflags_overflow:\n    mov al, 0x7f\n    add al, 1\n    setc dl\n    seto cl\n    movzx eax, dl\n    movzx ecx, cl\n    shl ecx, 1\n    or eax, ecx\n    ret\ncomparison_orders:\n    mov al, 0xff\n    cmp al, 1\n    setb dl\n    setl cl\n    movzx eax, dl\n    movzx ecx, cl\n    shl ecx, 1\n    or eax, ecx\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Sépare flags.asm et flags_test.c. Dans Linux x86-64 déjà équipé : nasm -f elf64 flags.asm -o flags.o puis cc -std=c17 -Wall -Wextra -Werror flags_test.c flags.o -o flags-test. Lance après réussite. Trace AL,CF,OF pour chaque ADD avant les SET. Invente ensuite une soustraction et établis ses règles de retenue/emprunt depuis la documentation de l’instruction avant de réutiliser la table d’addition.",
        "Employer JB pour un ordre signé ou JL pour une longueur non signée change le sens aux grands motifs. MOV conserve les indicateurs, mais ADD/SHL/OR les modifient : un saut tardif peut lire le mauvais calcul. L’échec signé indéfini d’un programme C ne se déduit pas d’une simple instruction ADD matérielle ; les niveaux de contrat diffèrent. Ce laboratoire concerne x86-64/NASM/ELF64/System V, et ses commandes ne sont pas des commandes Windows natives. Les pages ADD/SETcc consultées sont une référence secondaire non officielle dérivée des manuels Intel, distincte de la référence de syntaxe NASM.",
        documentTopics: [
          "nasm-manual-623cd0b118dfff1ee6d3",
          "NASM 3.02 instruction reference: ADD, CMP, SETcc, MOVZX",
          "https://www.felixcloutier.com/x86/add",
          "https://www.felixcloutier.com/x86/setcc",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Un registre 8 bits porte 256 motifs. Interprétés sans signe ils vont de 0 à 255 ; en complément à deux signé, de -128 à 127. ADD met notamment à jour CF pour la retenue non signée et OF pour le dépassement signé. SETC/SETO copient ces bits en octets sans modifier les flags ; MOVZX étend leur valeur 0/1. Le harnais C local emploie uint32_t pour le retour, extern pour annoncer les routines et assert pour comparer ; aucun cours C extérieur n’est requis.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "Pour 0xff+1, la somme mathématique non signée 256 dépasse 255 : AL revient à 0 et CF=1, mais -1+1 signé vaut 0 donc OF=0. Pour 0x7f+1, 128 tient sans signe mais 127+1 signé dépasse 127 : CF=0,OF=1. Après CMP 0xff,1, SETB donne 0 car 255>=1 sans signe, SETL donne 1 car -1<1 signé. Les flags sont capturés avant SHL/OR, qui les changent ensuite. Seuls rax,rcx,rdx volatiles sont modifiés ; la pile et les registres préservés restent intacts.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Employer JB pour un ordre signé ou JL pour une longueur non signée change le sens aux grands motifs. MOV conserve les indicateurs, mais ADD/SHL/OR les modifient : un saut tardif peut lire le mauvais calcul. L’échec signé indéfini d’un programme C ne se déduit pas d’une simple instruction ADD matérielle ; les niveaux de contrat diffèrent. Ce laboratoire concerne x86-64/NASM/ELF64/System V, et ses commandes ne sont pas des commandes Windows natives. Les pages ADD/SETcc consultées sont une référence secondaire non officielle dérivée des manuels Intel, distincte de la référence de syntaxe NASM.",
            code: "",
          ),
          LessonSection(
            "Harnais complet flags_test.c",
            "Le retour uint32_t est comparé comme entier complet, avec assertions actives.",
            code:
                "#include <assert.h>\n#include <stdint.h>\n#include <stdio.h>\nextern uint32_t flags_carry(void);\nextern uint32_t flags_overflow(void);\nextern uint32_t comparison_orders(void);\nint main(void) {\n    assert(flags_carry() == 1);\n    assert(flags_overflow() == 2);\n    assert(comparison_orders() == 2);\n    puts(\"PASS flags: carry=1, overflow=2, orders=2\");\n    return 0;\n}\n",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "flags_carry()->1 ; flags_overflow()->2 ; comparison_orders()->2. Harnais attendu : PASS flags: carry=1, overflow=2, orders=2/code 0. Les attentes reposent sur les règles x86 décrites ; l’assemblage et les assertions n’ont pas été exécutés ici.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Écris une addition 64 bits non signée à deux mots avec ADD puis ADC et un retour de retenue final. Avant toute optimisation, définis les largeurs, les registres modifiés et une référence C utilisant seulement des opérations non signées définies. Compare zéro, retenue du mot bas et retenue finale.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après ADD 8 bits 0x7f+1, quels CF/OF faut-il capturer ?",
            ["CF 1 et OF 0", "CF 0 et OF 1", "CF 0 et OF 0"],
            1,
            "Le motif 128 est représentable sans signe, mais pas comme résultat de 127+1 dans l’intervalle signé -128..127.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Mémoire et adressage',
        'Une adresse, son contenu et la taille de l’accès sont distincts. Les formes d’adressage combinent base, index, facteur et déplacement dans les limites de l’architecture.',
        "bits 64\nglobal lire32\nsection .text\nlire32:\n    xor eax, eax\n    cmp rdx, rsi\n    jae .fin\n    lea rcx, [rdi + rdx*4]\n    mov eax, [rcx]\n.fin:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Sur papier, remplace le tableau de trois mots de 32 bits par quatre mots de 16 bits. Adapte le facteur et la largeur de lecture avec movzx eax, word [rcx]. Compare une valeur nulle présente et une position hors du tableau.",
        'lea calcule une adresse sans lire la mémoire désignée.',
        documentTopics: [
          "nasm-manual-4cb9fa0f617907707b83",
          "nasm-manual-f953e26c6030e8121654",
          "nasm-manual-41763b0b760222ed0ac2",
        ],
        sections: [
          LessonSection(
            "Calculer une adresse avant de lire",
            "En Linux x86-64 avec la convention System V, RDI contient le début du tableau, RSI sa longueur et RDX l’indice, tous deux non signés. Le contrat exige que toutes les cases déclarées soient lisibles. Avec 3 éléments et un indice de 1, cmp puis jae laissent continuer le calcul. Chaque élément occupe quatre octets. Pour une base fictive 0x1000, lea place 0x1004 dans RCX. Le mov suivant lit les quatre octets à cette adresse.",
          ),
          LessonSection(
            "Distinguer l’indice et la valeur",
            "Pour les mots [11, 23, 37], l’indice 1 donne 23 dans EAX. L’indice 2 donne 37. L’indice 3 provoque le saut, donc le résultat reste zéro. Pour une longueur nulle, le saut précède aussi la première lecture. La fonction ne distingue pas une case valant zéro d’un indice refusé. Propose un statut séparé si le client a besoin de cette distinction.",
            code: "nasm -f elf64 -g -F dwarf lecture.asm -o lecture.o",
          ),
        ],
        questions: [
          QuizQuestion(
            "À quelle adresse se trouve le troisième mot de 32 bits avec une base fictive 0x2000 ?",
            ["0x2003", "0x2008", "0x200C"],
            1,
            "Le troisième mot a l’indice 2. Deux fois quatre octets donnent un déplacement de huit.",
          ),
          QuizQuestion(
            "Quelle instruction charge effectivement la valeur du tableau ?",
            ["mov eax, [rcx]", "lea rcx, [rdi + rdx*4]", "cmp rdx, rsi"],
            0,
            "lea calcule une adresse. Les crochets du mov désignent ici le contenu mémoire à lire.",
          ),
          QuizQuestion(
            "Pour des mots non signés de 16 bits, quel couple conserve la bonne valeur dans EAX ?",
            [
              "Facteur 4 et mov eax, [rcx]",
              "Facteur 2 et mov ax, [rcx] avec les bits hauts inconnus",
              "Facteur 2 et movzx eax, word [rcx]",
            ],
            2,
            "Chaque élément occupe deux octets. movzx complète par des zéros les bits restants de la destination.",
          ),
        ],
      ),
      ProfessionalModule(
        'Branches et boucles',
        'Un parcours doit définir longueur, indice et condition de sortie. Le cas vide doit être traité avant un premier accès mémoire.',
        "bits 64\nglobal somme32\nsection .text\nsomme32:\n    xor eax, eax\n    xor ecx, ecx\n.suite:\n    cmp rcx, rsi\n    jae .fin\n    add eax, [rdi + rcx*4]\n    inc rcx\n    jmp .suite\n.fin:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Trace l’indice et la somme avant chaque comparaison. Essaie une plage vide, un élément et deux mots dont la somme dépasse 32 bits. Prépare ensuite une variante qui additionne les mêmes valeurs dans un registre de 64 bits.",
        'Décrémenter une longueur non signée déjà nulle peut produire une boucle gigantesque.',
        documentTopics: [
          "https://docs.oracle.com/cd/E19120-01/open.solaris/817-5477/eoizl/index.html",
          "nasm-manual-4cb9fa0f617907707b83",
          "nasm-manual-623cd0b118dfff1ee6d3",
        ],
        sections: [
          LessonSection(
            "Écrire la règle de boucle",
            "RDI désigne n mots non signés de 32 bits lisibles. RSI contient n. Au retour en .suite, RCX est le nombre de mots déjà traités. EAX contient leur somme modulo 2³². Les deux xor initialisent ces compteurs à zéro. À chaque tour, jae arrête le parcours si l’indice est supérieur ou égal à n en comparaison non signée. Sinon on lit une case puis on avance.",
          ),
          LessonSection(
            "Rejouer le dernier tour",
            "Sur [4, 9, 2], l’indice atteint 3 après trois additions. Le test suivant sort sans lecture supplémentaire. Avec n = 0, le tout premier saut rend 0 et autorise une adresse nulle. Pour [4 294 967 295, 1], le résultat revient à zéro, puisque seules les 32 positions de poids faible sont conservées. Une somme mathématique exacte demanderait une borne ou un calcul plus large.",
            code:
                "RCX avant cmp    0   1   2   3\nEAX avant cmp    0   4  13  15\nAction         lire lire lire fin",
          ),
        ],
        questions: [
          QuizQuestion(
            "Combien de fois cmp est-il exécuté pour trois mots ?",
            ["Trois fois", "Deux fois", "Quatre fois"],
            2,
            "Trois comparaisons autorisent les lectures. La quatrième termine le parcours.",
          ),
          QuizQuestion(
            "Quel cas révèle immédiatement que le premier accès a été déplacé avant le test de longueur ?",
            [
              "Une plage de longueur nulle",
              "Trois mots identiques",
              "Un dernier mot nul",
            ],
            0,
            "Une plage vide ne fournit aucune case lisible. Vérifie le chemin de contrôle avant toute lecture.",
          ),
          QuizQuestion(
            "Quel est le résultat de cette somme pour [4 294 967 295, 2] ?",
            ["4 294 967 297", "1", "−2"],
            1,
            "La somme dépasse de 1 le module 2³². EAX ne conserve que le reste.",
          ),
        ],
      ),
      ProfessionalModule(
        'Pile et ABI System V',
        'Une ABI définit passage des arguments, retour, alignement et registres préservés. Pour les entiers et adresses de ce modèle, System V x86-64 utilise rdi, rsi, rdx, rcx, r8 et r9 ; le retour entier simple passe par rax. Les fonctions appelantes et appelées doivent respecter le même contrat.',
        'global doubler\ndoubler:\n    lea eax, [rdi + rdi]\n    ret',
        'Appelle une routine depuis C et vérifie résultat, pile et registres préservés.',
        'Une routine numériquement correcte peut casser son appelant si elle modifie un registre qu’elle devait conserver.',
        documentTopics: ['nasm-manual-41763b0b760222ed0ac2'],
        sections: [
          LessonSection(
            'Le minimum de C pour cet appelant',
            'Le fichier appelant.c ci-dessous est un programme C complet : #include '
                'annonce les fonctions et types utilisés ; main est son départ ; '
                'uint32_t représente un entier non signé de 32 bits et extern annonce '
                'la fonction définie dans l’objet assembleur. Les parenthèses appellent '
                'cette fonction avec 7. printf affiche son résultat ; PRIu32 fournit '
                'le format compatible avec uint32_t. Les chaînes voisines sont '
                'concaténées. return 0 annonce la réussite. Aucun apprentissage de '
                'malloc ni de bibliothèque C n’est nécessaire pour ce petit harnais.',
            code:
                '#include <inttypes.h>\n#include <stdint.h>\n#include <stdio.h>\nextern uint32_t doubler(uint32_t n);\nint main(void) {\n  printf("%" PRIu32 "\\n", doubler(7));\n  return 0;\n}',
          ),
          LessonSection(
            'Construire et contrôler la frontière',
            'Enregistre le fragment assembleur dans routine.asm avec section .text '
                'avant doubler. Dans le laboratoire Linux x86-64 : nasm -f elf64 '
                'routine.asm -o routine.o, puis cc -std=c17 -Wall -Wextra '
                'appelant.c routine.o -o appelant. Lance ./appelant après réussite : '
                'attends 14. Répète avec 0 puis UINT32_MAX : attends 0 puis 4294967294, '
                'car ce contrat calcule modulo 2^32. La routine feuille ne modifie '
                'aucun registre à préserver et n’appelle rien ; les appels imbriqués '
                'demandent en plus de vérifier l’alignement de pile, déjà exercé dans '
                'assembly-zero-sysv-c-caller-stack-alignment. Ce harnais vise System V, pas Windows x64.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Dans ce contrat System V, où arrive le premier argument entier de doubler ?',
            [
              'Dans rcx comme sous Windows x64',
              'Sur la pile dans tous les cas',
              'Dans rdi, dont edi est la partie basse',
            ],
            2,
            'Le premier argument entier de ce modèle System V utilise rdi ; uint32_t n utilise ses 32 bits bas.',
          ),
          QuizQuestion(
            'Que promet ici la routine pour UINT32_MAX ?',
            [
              'Un arrêt obligatoire sur dépassement signé',
              '4294967294 par calcul modulo 2^32',
              'Un entier de précision arbitraire',
            ],
            1,
            'Le harnais utilise uint32_t. lea écrit eax et conserve les 32 bits bas du double ; aucune promesse de double signé non borné n’est faite.',
          ),
        ],
      ),
      ProfessionalModule(
        'Chaînes et octets',
        'Une chaîne terminée par zéro et un tampon de longueur explicite exigent des parcours différents. Le texte UTF-8 est composé d’octets dont le nombre diffère du nombre de caractères.',
        "bits 64\nglobal nombre_avant_zero\nsection .text\nnombre_avant_zero:\n    xor eax, eax\n.suite:\n    cmp rax, rsi\n    jae .fin\n    cmp byte [rdi + rax], 0\n    je .fin\n    inc rax\n    jmp .suite\n.fin:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Encode é suivi de A et d’un octet nul. Compare les résultats pour des limites de 0, 2, 3 et 4 octets. Réécris ensuite la recherche pour localiser le premier saut de ligne (octet 10) dans une plage donnée.",
        'Chercher un zéro sans capacité maximale peut lire hors du tampon prévu.',
        documentTopics: [
          "https://docs.oracle.com/cd/E19120-01/open.solaris/817-5477/eoizn/index.html",
          "https://man7.org/linux/man-pages/man3/strnlen.3.html",
        ],
        sections: [
          LessonSection(
            "Deux conditions de fin",
            "RDI désigne une plage de RSI octets lisibles. RAX compte les octets déjà vus avant le premier zéro. Un premier test compare cet indice à la borne avant toute lecture. Le second compare exactement un octet à zéro. En fin de plage, renvoyer la limite indique qu’aucun zéro n’a été vu dans les octets examinés. Seule une borne réellement lisible convient.",
          ),
          LessonSection(
            "Un caractère peut occuper plusieurs octets",
            "Le texte éA encodé en UTF-8 occupe trois octets, suivis ici d’un zéro. Avec la limite 4, la routine retourne 3. Avec la limite 2, elle renvoie 2 sans avoir trouvé la fin de la chaîne. La valeur retournée ne valide pas l’encodage. Sur [00, 41], le tout premier octet termine immédiatement la recherche.",
            code:
                "Indice      0   1   2   3\nHexadécimal C3  A9  41  00\nLimite      0   2   3   4\nRésultat    0   2   3   3",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pour les octets 41 00 42 00 et une limite de 4, combien d’octets précèdent le premier zéro ?",
            ["1", "2", "3"],
            0,
            "Après 41, l’indice vaut 1. La comparaison avec le premier zéro provoque le retour sans incrément.",
          ),
          QuizQuestion(
            "Une limite de 3 donne un résultat de 3. Que sait-on ?",
            [
              "La case suivante contient zéro",
              "Le texte contient trois caractères Unicode",
              "Les trois premiers octets sont non nuls",
            ],
            2,
            "Le test de borne empêche d’examiner un quatrième octet. On ne connaît donc pas sa valeur.",
          ),
          QuizQuestion(
            "Pour chercher LF dans une plage binaire contenant des zéros, quel changement suffit ?",
            [
              "Supprimer le contrôle de longueur",
              "Comparer chaque octet à 10 en gardant la borne",
              "Arrêter la recherche à chaque zéro",
            ],
            1,
            "Seule la valeur recherchée change. Les zéros internes sont alors des données ordinaires.",
          ),
        ],
      ),
      ProfessionalModule(
        "Appels externes et système",
        "write peut accepter seulement une partie des octets demandés. Une boucle correcte avance donc de ce nombre réel, conserve le progrès et traite le prochain résultat. write_all reçoit un descripteur, une plage lisible et une sortie written ; elle rend 0 lorsque tout est écrit, sinon le -errno brut en conservant le nombre d’octets déjà transférés. EINTR est retenté selon un budget de trois résultats consécutifs, remis à trois après un progrès. EAGAIN est rendu au demandeur ; la routine ne fait pas d’attente active. Aucun délai d’exécution ni annulation d’un write bloquant n’est garanti.",
        "; Linux x86-64 System V, no libc errno wrapper.\n; int64_t write_all(int fd, const unsigned char *p, size_t n, size_t *written)\n; Returns 0 after all bytes, or raw -errno. *written counts actual progress.\n; written is writable, disjoint from input; input [p,p+n) readable if n>0.\n; n==0 accepts p==NULL, sets *written=0 and performs no write.\n; At most 3 consecutive EINTR results; successful progress resets the budget.\n; EAGAIN returned to caller, never spin-waited. No time bound on write_once.\nbits 64\nglobal write_all\nextern write_once\nsection .text\nwrite_all:\n    push rbx\n    push r12\n    push r13\n    push r14\n    push r15                  ; Entry rsp%16=8; five pushes ->0 before call.\n    mov r12d, edi\n    mov r13, rsi\n    mov r14, rdx\n    mov r15, rcx\n    mov qword [r15], 0\n    mov ebx, 3\n.loop:\n    test r14, r14\n    jz .success\n    mov edi, r12d\n    mov rsi, r13\n    mov rdx, r14\n    call write_once            ; Returns signed raw result; may destroy rcx/r11.\n    cmp rax, -4               ; Linux EINTR, raw syscall convention.\n    je .interrupted\n    test rax, rax\n    js .done                  ; Any other negative result is returned as is.\n    jz .no_progress\n    cmp rax, r14\n    ja .no_progress            ; Injected writer violated count<=request.\n    add qword [r15], rax\n    add r13, rax\n    sub r14, rax\n    mov ebx, 3\n    jmp .loop\n.interrupted:\n    dec ebx\n    jnz .loop\n    jmp .done                 ; Preserve rax=-EINTR after budget exhausted.\n.no_progress:\n    mov rax, -5               ; EIO policy for impossible/no progress result.\n    jmp .done\n.success:\n    xor eax, eax\n.done:\n    pop r15\n    pop r14\n    pop r13\n    pop r12\n    pop rbx\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Enregistre les quatre sources jointes. Assemble write_all.asm puis lie write_fake_test.c avec write_all.o seulement : la fonction C write_once injecte les résultats. Assemble ensuite write_once.asm et lie write_real_test.c avec les deux objets pour le vrai syscall. Sous Linux x86-64 : nasm -f elf64 write_all.asm -o write_all.o ; cc -std=c17 -Wall -Wextra -Werror write_fake_test.c write_all.o -o write-fake ; puis nasm -f elf64 write_once.asm -o write_once.o ; cc -std=c17 -Wall -Wextra -Werror write_real_test.c write_all.o write_once.o -o write-real. Ne lie jamais les deux définitions de write_once ensemble.",
        "Après un résultat partiel puis EAGAIN, recommencer tout le tampon dupliquerait les octets déjà transférés ; le demandeur doit tenir compte de written. Trois EINTR consécutifs rendent-EINTR selon notre politique explicite, pas une garantie de la bibliothèque système. Le retour réussi n’établit pas la durabilité disque ; fsync/close peuvent encore échouer. Un SIGPIPE peut interrompre le processus avant qu’il observe EPIPE ; cette routine ne gère pas les signaux. Les fichiers O_DIRECT et les écritures concurrentes sur le même descripteur demandent d’autres contrats. L’injection de retour zéro ou supérieur au demandé teste la défense de la boucle, pas un comportement courant du noyau.",
        documentTopics: [
          "https://man7.org/linux/man-pages/man2/write.2.html",
          "https://man7.org/linux/man-pages/man2/syscall.2.html",
          "https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/e1ce098331da5dbd66e1ffc74162380bcc213236/x86-64-ABI/kernel.tex",
          "Linux v6.12: errno-base.h and syscall_64.tbl",
        ],
        sections: [
          LessonSection(
            "Préalables locaux",
            "Une fonction SysV reçoit ses quatre arguments entiers/adresses dans rdi,rsi,rdx,rcx ; un syscall Linux x86-64 utilise rax pour son numéro et rdi,rsi,rdx,r10,r8,r9 pour six arguments. Le wrapper write_once utilise seulement trois arguments et rend le résultat brut, différent du wrapper libc qui rend -1 et écrit errno. Les constantes Linux utilisées sont EINTR 4, EIO 5, EBADF 9, EAGAIN 11 ; elles sont liées aux en-têtes Linux v6.12 consultés, pas à une ABI universelle. written est un pointeur de sortie distinct du tampon d’entrée.",
            code: "",
          ),
          LessonSection(
            "Raisonner pas à pas",
            "Cinq registres préservés sont sauvegardés : entrée rsp%16=8, cinq push de 8 donnent 0 avant call. r12d conserve le descripteur, r13 le curseur, r14 le reste et r15 le pointeur written. Un résultat positif doit être<=reste ; il augmente written et le curseur, diminue le reste et réinitialise le budget. Un zéro sans progrès est traité comme EIO pour éviter une boucle infinie. Le quatrième paramètre est copié depuis rcx avant tout appel, car syscall détruit rcx et r11. Quand n=0, la routine fixe written=0 et ne fait aucun appel au noyau : son contrat vide est celui de cette API, pas une promesse sur write(fd,NULL,0). Le banc distingue un budget réinitialisé après progrès d’un compteur global : deux EINTR, un progrès, deux autres EINTR puis le reste doivent réussir en six appels. Trois EINTR consécutifs après un premier octet rendent -EINTR en conservant written=1.",
            code: "",
          ),
          LessonSection(
            "Erreur et limite à diagnostiquer",
            "Après un résultat partiel puis EAGAIN, recommencer tout le tampon dupliquerait les octets déjà transférés ; le demandeur doit tenir compte de written. Trois EINTR consécutifs rendent-EINTR selon notre politique explicite, pas une garantie de la bibliothèque système. Le retour réussi n’établit pas la durabilité disque ; fsync/close peuvent encore échouer. Un SIGPIPE peut interrompre le processus avant qu’il observe EPIPE ; cette routine ne gère pas les signaux. Les fichiers O_DIRECT et les écritures concurrentes sur le même descripteur demandent d’autres contrats. L’injection de retour zéro ou supérieur au demandé teste la défense de la boucle, pas un comportement courant du noyau.",
            code: "",
          ),
          LessonSection(
            "Wrapper réel write_once.asm",
            "Ce wrapper respecte l’ABI de fonction vers le petit syscall Linux.",
            code:
                "; Actual Linux x86-64 write syscall, raw negative errno in rax.\n; rdi/rsi/rdx already contain fd/buffer/count. syscall destroys rcx and r11.\nbits 64\nglobal write_once\nsection .text\nwrite_once:\n    mov eax, 1\n    syscall\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
          ),
          LessonSection(
            "Banc injecté write_fake_test.c",
            "Choisir cette définition de write_once à la place du wrapper réel pour contrôler les cas limites. Le scénario [-4,-4,1,-4,-4,2] vérifie la remise à trois du budget EINTR après progrès ; [1,-4,-4,-4] vérifie que l’épuisement conserve le progrès déjà écrit.",
            code:
                "/* Linux x86-64 only; link write_all.o here, NOT write_once.o.\n   This function injects raw results at the same SysV boundary. */\n#include <assert.h>\n#include <stddef.h>\n#include <stdint.h>\n#include <stdio.h>\nextern int64_t write_all(int, const unsigned char *, size_t, size_t *);\nstatic const unsigned char input[] = \"abc\";\nstatic int64_t script[8];\nstatic size_t script_len, calls, progress;\nint64_t write_once(int fd, const unsigned char *data, size_t requested) {\n    int64_t result;\n    assert(fd == 7 && calls < script_len);\n    assert(data == input + progress && requested == 3 - progress);\n    result = script[calls++];\n    if (result > 0 && (uint64_t)result <= requested) progress += (size_t)result;\n    return result;\n}\nstatic void check(const int64_t *actions, size_t length, int64_t result,\n                  size_t expected_progress, size_t expected_calls) {\n    size_t i, written = 99;\n    for (i = 0; i < length; ++i) script[i] = actions[i];\n    script_len = length; calls = 0; progress = 0;\n    assert(write_all(7, input, 3, &written) == result);\n    assert(written == expected_progress && calls == expected_calls);\n}\nint main(void) {\n    const int64_t whole[] = {3}, partial[] = {1, 2}, interrupted[] = {-4, 3};\n    const int64_t repeated[] = {-4, -4, -4}, blocked[] = {1, -11};\n    const int64_t reset_budget[] = {-4, -4, 1, -4, -4, 2};\n    const int64_t interrupted_after_progress[] = {1, -4, -4, -4};\n    const int64_t zero[] = {0}, wrong[] = {4}, badfd[] = {-9};\n    size_t written = 99;\n    calls = 0;\n    assert(write_all(7, NULL, 0, &written) == 0 && written == 0 && calls == 0);\n    check(whole, 1, 0, 3, 1);\n    check(partial, 2, 0, 3, 2);\n    check(interrupted, 2, 0, 3, 2);\n    check(repeated, 3, -4, 0, 3);\n    check(reset_budget, 6, 0, 3, 6);\n    check(interrupted_after_progress, 4, -4, 1, 4);\n    check(blocked, 2, -11, 1, 2);\n    check(zero, 1, -5, 0, 1);\n    check(wrong, 1, -5, 0, 1);\n    check(badfd, 1, -9, 0, 1);\n    puts(\"PASS write_all: complete, partial, EINTR budget, EAGAIN, empty, errors\");\n    return 0;\n}\n",
          ),
          LessonSection(
            "Banc système write_real_test.c",
            "Le lancement réel reste une étape Linux distincte ; la compilation du harnais C sous Windows ne l’établit pas.",
            code:
                "#include <assert.h>\n#include <stddef.h>\n#include <stdint.h>\nextern int64_t write_all(int, const unsigned char *, size_t, size_t *);\nint main(void) {\n    const unsigned char message[] = \"OK\\n\";\n    size_t written = 99;\n    assert(write_all(-1, message, 3, &written) == -9 && written == 0);\n    assert(write_all(1, NULL, 0, &written) == 0 && written == 0);\n    /* This write can fail if stdout is closed; do not claim unconditional IO. */\n    if (write_all(1, message, 3, &written) != 0) return 1;\n    return written == 3 ? 0 : 1;\n}\n",
          ),
          LessonSection(
            "Cas et résultats attendus",
            "Cas injectés : [3]->0/progrès 3/1 appel ; [1,2]->0/3/2 ; [-4,3]->0/3/2 ; [-4,-4,-4]->-4/0/3 ; [-4,-4,1,-4,-4,2]->0/3/6 (succès, written=3, six appels) ; [1,-4,-4,-4]->-4/1/4 (written=1, quatre appels) ; [1,-11]->-11/1/2 ; [0] et [4] pour une demande 3->-5/0/1 ; [-9]->-9/0/1. Vide->0/0/0 appel. Le faux banc attend PASS write_all: complete, partial, EINTR budget, EAGAIN, empty, errors/code 0. Le vrai banc attend EBADF sur fd -1 et OK suivi deLF sur stdout disponible. Ni le faux banc NASM ni le syscall réel n’ont été exécutés ici.",
            code: "",
          ),
          LessonSection(
            "Construire sans modèle",
            "Développe un petit exporteur de l’index C qui utilise ce contrat de progrès. Écris une politique sur EAGAIN et un journal de reprise sans doublon ; teste progrès partiel puis erreur. Pour une publication durable, ajoute les contrôles de synchronisation et de fermeture propres au système, une gestion explicite de SIGPIPE et une revue du protocole de remplacement de fichier. Ne généralise pas les numéros de syscalls à x32,Windows ouARM.",
            code: "",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après [1,-11] pour un tampon 3 octets, quel progrès est rendu ?",
            [
              "Zéro parce qu’une erreur annule toujours les effets",
              "Un octet, avec-EAGAIN ; le demandeur tient compte du progrès",
              "Trois octets car le premier appel a réussi",
            ],
            1,
            "Un retour d’erreur ultérieur ne défait pas les octets déjà acceptés. written sert à rendre cet effet visible.",
          ),
          QuizQuestion(
            "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
            [
              "Les cas précis et leurs contrats, sans couvrir tous les environnements",
              "La correction de tout le cours",
              "La sûreté de toutes les futures modifications",
            ],
            0,
            "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Débogueur et désassemblage',
        'Le débogueur permet de comparer instructions, registres et mémoire après chaque pas. Le désassemblage doit être interprété avec architecture et mode corrects.',
        "bits 64\nglobal doubler_octet\nsection .text\ndoubler_octet:\n    xor eax, eax\n    cmp rdx, rsi\n    jae .fin\n    movzx eax, byte [rdi + rdx]\n    add eax, eax\n.fin:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Compare les registres et le contenu du tableau après chaque instruction. Essaie ensuite l’indice 0 puis l’indice égal à la longueur. Prédis quelle instruction ne sera jamais atteinte pour ce dernier appel.",
        'Lire un désassemblage dans le mauvais mode peut donner des instructions trompeuses.',
        documentTopics: [
          "nasm-manual-532661b9face820550eb",
          "nasm-manual-96e969c877ccbd2c741e",
          "nasm-manual-4782d63a1c8da6b160db",
          "https://sourceware.org/gdb/current/onlinedocs/gdb.html/Machine-Code.html",
          "https://sourceware.org/gdb/current/onlinedocs/gdb.html/Continuing-and-Stepping.html",
          "https://sourceware.org/gdb/current/onlinedocs/gdb.html/Registers.html",
          "https://sourceware.org/gdb/current/onlinedocs/gdb.html/Memory.html",
        ],
        sections: [
          LessonSection(
            "Construire un cas reproductible",
            "Enregistre la routine dans routines.asm et cet appelant dans tests.c. Les trois arguments sont le début du tableau, le nombre d’octets accessibles et un indice non signé. La fonction rend deux fois la valeur de l’octet ou zéro si l’indice est hors plage. Au premier appel, RDX vaut 1 et l’octet désigné vaut 200. Son extension par zéro donne 200 et l’addition donne 400.",
            code:
                "#include <assert.h>\n#include <stddef.h>\nextern unsigned doubler_octet(const unsigned char *, size_t, size_t);\nint main(void) {\n    const unsigned char v[] = {7, 200};\n    assert(doubler_octet(v, 2, 1) == 400);\n    assert(doubler_octet(v, 2, 0) == 14);\n    assert(doubler_octet(v, 2, 2) == 0);\n    return 0;\n}",
          ),
          LessonSection(
            "Observer les instructions de la routine",
            "Sous Linux x86-64, entre ces commandes dans le terminal. Les informations DWARF relient les instructions au source. Le fichier objet assembleur et l’appelant C doivent cibler la même architecture. Ne passe à la commande suivante que si la précédente a réussi.",
            code:
                "nasm -f elf64 -g -F dwarf routines.asm -o routines.o\ncc -g -O0 tests.c routines.o -o tests\ngdb ./tests",
          ),
          LessonSection(
            "Identifier ce qui change",
            "Dans GDB, le point d’arrêt vise la première instruction. x/2ub affiche deux octets en décimal non signé. Avance ensuite instruction par instruction avec stepi et relis EAX. Si tu lis 14 au premier appel, vérifie d’abord la valeur de RDX et la présence de l’indice dans le calcul d’adresse. À la troisième entrée, le saut doit contourner movzx.",
            code:
                "set disassembly-flavor intel\nbreak *doubler_octet\nrun\ndisassemble doubler_octet\ninfo registers rdi rsi rdx eax\nx/2ub \$rdi\nstepi\ninfo registers eax",
          ),
        ],
        questions: [
          QuizQuestion(
            "Que contient EAX juste après movzx lorsque l’octet lu vaut 0xC8 ?",
            ["400", "200", "−56"],
            1,
            "0xC8 vaut 200 en non signé. movzx complète par des zéros. Le double est calculé à l’instruction suivante.",
          ),
          QuizQuestion(
            "RDX vaut bien 1 mais le premier appel rend 14. Quelle erreur expliquerait ce résultat ?",
            [
              "Charger [rdi] au lieu de [rdi + rdx]",
              "Ajouter deux fois 200",
              "Utiliser une longueur de 0",
            ],
            0,
            "L’octet à l’indice 0 vaut 7. Le double correspond précisément à la valeur observée.",
          ),
          QuizQuestion(
            "Quel outil de GDB permet d’observer les deux premiers octets du tableau sans supposer de type C ?",
            ["continue", "info registers eax", "x/2ub \$rdi"],
            2,
            "x examine la mémoire. 2 sélectionne deux unités, u choisit le décimal non signé et b la largeur d’un octet.",
          ),
        ],
      ),
      ProfessionalModule(
        'SIMD et mesure',
        'SIMD traite plusieurs voies mais impose des contrats de largeur et d’accès. Un chemin de reste traite les éléments qui ne remplissent pas un vecteur complet.',
        '; Définir largeur, alignement requis et nombre de voies.\n; Tester le chemin scalaire de reste pour n non multiple de la largeur.',
        'Compare une routine scalaire et une variante vectorisée avec garde des bornes et capacité CPU détectée.',
        'Une lecture vectorielle au-delà de la fin logique peut traverser une page inaccessible.',
      ),
      ProfessionalModule(
        'Intégration et livraison assembleur',
        'Une routine doit être testée contre une référence fiable sur des entrées variées. Le coût d’appel, la taille et les préconditions limitent l’intérêt réel d’une optimisation.',
        "bits 64\nglobal premier_plus_grand\nsection .text\npremier_plus_grand:\n    xor eax, eax\n.suite:\n    cmp rax, rsi\n    jae .fin\n    cmp byte [rdi + rax], dl\n    ja .fin\n    inc rax\n    jmp .suite\n.fin:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
        "Livre une routine et son appelant. Ajoute des seuils 0, 127 et 255. Remplace ja par jae uniquement après la comparaison de l’octet, puis montre quel test repère l’erreur et restaure la version initiale. Prépare trois jeux de mesure.",
        'Une boucle assembleur plus courte n’est pas nécessairement plus rapide sur la machine cible.',
        documentTopics: [
          "nasm-manual-41763b0b760222ed0ac2",
          "nasm-manual-5e450b046b013bbd9b01",
          "https://docs.oracle.com/cd/E19120-01/open.solaris/817-5477/eoizl/index.html",
        ],
        sections: [
          LessonSection(
            "Fixer la frontière de l’interface",
            "Dans seuil.asm, RDI reçoit le début d’une plage de RSI octets lisibles. DL est l’octet bas du troisième argument et contient le seuil non signé. RAX renvoie le premier indice dont la valeur dépasse strictement ce seuil, ou la longueur si rien ne convient. Une adresse nulle n’est autorisée que pour une longueur nulle. La routine lit le tableau sans y écrire, modifie RAX et les indicateurs, et ne fait aucun appel.",
          ),
          LessonSection(
            "Comparer à une fonction de référence",
            "Copie ce programme dans verifier.c. Les boucles essaient les 256 seuils sur les quatre préfixes du tableau. Les valeurs 128 et 255 aident à repérer une confusion entre comparaison signée et non signée. L’appel à part avec NULL vérifie le chemin vide. Sur le tableau complet avec le seuil 7, on attend l’indice 1. Une comparaison acceptant l’égalité renverrait 0.",
            code:
                "#include <assert.h>\n#include <stddef.h>\nextern size_t premier_plus_grand(const unsigned char *, size_t, unsigned char);\nstatic size_t reference(const unsigned char *v, size_t n, unsigned char seuil) {\n    for (size_t i = 0; i < n; ++i) if (v[i] > seuil) return i;\n    return n;\n}\nint main(void) {\n    const unsigned char v[] = {7, 128, 255};\n    assert(premier_plus_grand(NULL, 0, 0) == 0);\n    for (size_t n = 0; n <= sizeof v; ++n)\n        for (unsigned s = 0; s < 256; ++s) {\n            unsigned char seuil = (unsigned char)s;\n            assert(premier_plus_grand(v, n, seuil) == reference(v, n, seuil));\n        }\n    return 0;\n}",
          ),
          LessonSection(
            "Reproduire la livraison",
            "Assemble et lie sous Linux x86-64 avec les assertions actives. Une fin silencieuse de code 0 est attendue. Ces comparaisons portent sur un tableau précis. Ajoute un tableau plus long et mesure séparément une correspondance en tête, en fin et une recherche infructueuse. Note versions, processeur, tailles, répétitions et résultats consommés pour chaque série.",
            code:
                "nasm -f elf64 seuil.asm -o seuil.o\ncc -std=c17 -Wall -Wextra -Werror verifier.c seuil.o -o verifier && ./verifier",
          ),
        ],
        questions: [
          QuizQuestion(
            "Quelle valeur la routine rend-elle pour [7, 128, 255] et le seuil 128 ?",
            ["1", "3", "2"],
            2,
            "128 est égal au seuil. L’octet suivant, 255, le dépasse et occupe l’indice 2.",
          ),
          QuizQuestion(
            "Pour quelle entrée la confusion entre ja et jae change-t-elle le résultat du test de valeur ?",
            ["[8] avec seuil 7", "[7] avec seuil 7", "[] avec seuil 7"],
            1,
            "Une égalité est acceptée par jae. Sur un seul 7, le résultat fautif est 0 au lieu de la longueur 1.",
          ),
          QuizQuestion(
            "Pourquoi utiliser unsigned pour le compteur s de la boucle sur les seuils ?",
            [
              "Il doit atteindre 256 pour terminer la boucle",
              "Le seuil 0 exige un entier signé",
              "La routine lit quatre octets de seuil",
            ],
            0,
            "Sur cette cible, un unsigned char repasse à zéro après 255. Le compteur large atteint 256 et la conversion n’a lieu que pour des valeurs comprises entre 0 et 255.",
          ),
        ],
      ),
    ],
  ),
  'verilog': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Simulateur Verilog/SystemVerilog fixé, visualiseur de chronogrammes et outil de synthèse. '
        'Les fragments de logique doivent être complétés par module et testbench adaptés.',
    reference: 'https://steveicarus.github.io/iverilog/',
    project: 'Contrôleur de file et protocole matériel',
    requirements: [
      'Définir interfaces, largeurs, horloge, reset et protocole.',
      'Séparer combinatoire, séquentiel et synchronisation des domaines.',
      'Tester chronogrammes, assertions, frontières et cas de reset.',
      'Documenter synthèse, contraintes temporelles et limites de la simulation.',
    ],
    modules: [
      ProfessionalModule(
        'Signaux et logique combinatoire',
        'Verilog décrit des relations matérielles concurrentes. Une affectation continue exprime une logique combinatoire, et les valeurs inconnues doivent être examinées en simulation.',
        'module porte(input wire a, b, output wire y);\n  assign y = a & b;\nendmodule',
        'Écris une unité logique avec table de vérité et testbench exhaustif pour ses petites entrées.',
        'Raisonner comme si les assign s’exécutaient une seule fois dans l’ordre d’un script fausse le modèle.',
        documentTopics: [
          'iverilog-manual-6a1d41e2072d7a60f78e',
          'iverilog-manual-29ba6eb4f05e900b58cc',
        ],
        sections: [
          LessonSection(
            'Séparer le circuit simulé du testbench',
            'Le module porte décrit le circuit : a et b sont des entrées wire, '
                'y est une sortie wire, et assign recalcule la relation combinatoire '
                'y = a & b. Le banc de test est un second module qui porte les '
                'signaux d’essai, instancie porte, applique les quatre combinaisons '
                'et compare la sortie attendue. Dans Icarus, -s tb choisit le '
                'testbench comme module racine ; les sources du circuit et du banc '
                'sont compilées ensemble. vvp exécute ensuite le fichier de '
                'simulation produit. Cela vérifie le modèle et les entrées testées, '
                'pas une synthèse ni un circuit physique.',
            code:
                'module porte(input wire a, b, output wire y);\n  assign y = a & b;\nendmodule\n\nmodule tb;\n  reg a, b;\n  wire y;\n  porte dut(.a(a), .b(b), .y(y));\n  initial begin\n    a=0; b=0; #1; if (y !== 0) \$fatal(1, "00");\n    a=0; b=1; #1; if (y !== 0) \$fatal(1, "01");\n    a=1; b=0; #1; if (y !== 0) \$fatal(1, "10");\n    a=1; b=1; #1; if (y !== 1) \$fatal(1, "11");\n    \$display("PASS: quatre combinaisons");\n    \$finish;\n  end\nendmodule',
          ),
          LessonSection(
            'Compiler et exécuter le banc',
            'Enregistre les deux modules dans porte_tb.v puis lance '
                'iverilog -g2012 -s tb -o porte_tb.vvp porte_tb.v. Si la '
                'compilation réussit, exécute vvp porte_tb.vvp ; le résultat '
                'attendu est « PASS: quatre combinaisons ». Pour vérifier un '
                'échec réel, change temporairement assign y = a & b en assign '
                'y = a | b : le banc doit s’arrêter au cas 01 avec \$fatal. '
                'Restaure ensuite l’expression ET et relance les deux commandes. '
                'Ce protocole dépend de la version Icarus réellement installée ; '
                'il ne fournit pas de preuve de synthèse FPGA.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel rôle joue -s tb dans cette commande Icarus ?',
            [
              'Sélectionner le testbench racine à élaborer',
              'Choisir la norme de synthèse matérielle',
              'Exécuter le fichier compilé',
            ],
            0,
            'Icarus utilise -s pour choisir le module racine. Le moteur vvp exécute le résultat après compilation.',
          ),
          QuizQuestion(
            'Que prouve le message PASS des quatre combinaisons ?',
            [
              'Que la table testée est respectée par le modèle simulé',
              'Que le circuit a été routé et respecte les délais d’un FPGA',
              'Que toutes les valeurs de toutes les tailles sont correctes',
            ],
            0,
            'Le test couvre ici les quatre combinaisons d’une porte à deux entrées. Il ne réalise ni synthèse ni validation physique ou temporelle.',
          ),
        ],
      ),
      ProfessionalModule(
        'Vecteurs et arithmétique',
        'La largeur et le caractère signé déterminent les extensions et troncatures. Une retenue doit disposer d’un bit de sortie si elle fait partie du résultat.',
        'wire [8:0] somme;\nassign somme = {1\'b0, a} + {1\'b0, b};',
        'Vérifie addition, décalage et comparaison aux bornes des bus choisis.',
        'Oublier la largeur de l’expression peut perdre une retenue avant son affectation.',
        documentTopics: [
          "https://steveicarus.github.io/iverilog/usage/icarus_verilog_quirks.html",
          "https://yosyshq.readthedocs.io/projects/yosys/en/stable/cell/word_binary.html#binary-operators",
        ],
        sections: [
          LessonSection(
            "1. Dimensionner la somme avant de calculer",
            "Deux entrées non signées de 8 bits représentent chacune de 0 à 255. Leur somme atteint 510. Il faut donc 9 bits pour la conserver. Ajoute un zéro à gauche de chaque entrée, additionne les deux vecteurs, puis sépare la retenue du résultat sur 8 bits. Pour 18 + 7, la retenue vaut 0 et l’octet vaut 25.",
            code:
                "module calcul(input wire [7:0] a, b,\n              output wire [8:0] somme,\n              output wire [7:0] logique, arith,\n              output wire negatif);\n  assign somme = {1'b0, a} + {1'b0, b};\n  assign logique = a >> 1;\n  assign arith = \$signed(a) >>> 1;\n  assign negatif = \$signed(a) < 8'sd0;\nendmodule",
          ),
          LessonSection(
            "2. Suivre le passage de 255 à 256",
            "Fixe a à 255 et fais passer b de 0 à 1. La somme passe de 0_11111111 à 1_00000000. Lis somme[8] puis somme[7:0]. Le second champ seul vaut 0, alors que l’ensemble vaut 256. Avec deux entrées à 255, on obtient 1_11111110, soit 510.",
          ),
          LessonSection(
            "3. Interpréter le bit de poids fort",
            "Pour a = 8'hFC, les mêmes bits valent 252 en non signé et −4 en complément à deux. Le décalage logique insère un zéro et produit 8'h7E. Le décalage arithmétique du vecteur signé recopie le bit de signe et donne 8'hFE, soit −2 en signé. La comparaison à zéro utilise ici deux opérandes signés. Vérifie que negatif passe de 0 à 1 entre 8'h7F et 8'h80.",
          ),
          LessonSection(
            "4. Localiser une retenue perdue",
            "Dans cette variante erronée, court ne garde que les huit bits de poids faible. À 255 + 1, il vaut déjà 0 quand on l’élargit. Observe court et somme sur le même vecteur de test. Pour récupérer la retenue, élargis le chemin dès la première affectation, comme dans calcul.",
            code:
                "wire [7:0] court = a + b;\nwire [8:0] trop_tard = {1'b0, court};",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pour deux octets non signés a = 250 et b = 13, que lit-on dans (somme[8], somme[7:0]) avec une somme sur 9 bits ?",
            ["(0, 7)", "(1, 7)", "(1, 8)"],
            1,
            "250 + 13 = 263 = 256 + 7. Le bit de poids 256 vaut 1 et les huit autres codent 7.",
          ),
          QuizQuestion(
            "Un décalage a >>> 1 donne 8'h40 pour a = 8'h80. On attendait 8'hC0. Quelle déclaration explique le résultat observé ?",
            [
              "a est signé et la sortie fait 8 bits.",
              "a est signé et la distance de décalage vaut 1.",
              "a est un vecteur non signé de 8 bits.",
            ],
            2,
            "Avec un opérande gauche non signé, >>> remplit les positions libérées par des zéros. Sur 8 bits, \$signed(a) >>> 1 propage le 1 de signe et donne 11000000.",
          ),
          QuizQuestion(
            "Un autre module additionne deux compteurs non signés de 12 bits. Quelle largeur minimale préserve toutes les sommes possibles ?",
            ["13 bits", "12 bits", "24 bits"],
            0,
            "Chaque compteur atteint 4 095. Leur somme maximale de 8 190 tient dans les 13 bits qui codent de 0 à 8 191.",
          ),
        ],
      ),
      ProfessionalModule(
        'Blocs combinatoires et latches',
        'Un bloc combinatoire doit assigner les sorties sur tous les chemins pertinents. Une affectation manquante peut inférer une mémoire non souhaitée.',
        'always @* begin\n  y = 0;\n  if (actif) y = entree;\nend',
        'Construis un multiplexeur puis diagnostique un latch créé par une branche incomplète.',
        'Une simulation qui réutilise une ancienne sortie peut révéler un latch plutôt qu’un simple détail logiciel.',
        documentTopics: [
          "https://raw.githubusercontent.com/YosysHQ/yosys/bf5b04a45f8cfdc174356a4a6d326f02159c25b0/docs/source/appendix/primer.rst",
        ],
        sections: [
          LessonSection(
            "1. Écrire la table du multiplexeur",
            "Le sélecteur sel choisit entre deux mots de 4 bits. Pour sel = 0, y doit suivre a. Pour sel = 1, y doit suivre b. Remplacer a par la constante 0 donne la porte de validation de l’exemple. Dans les deux cas, les entrées présentes suffisent pour calculer y.",
            code:
                "module choix(input wire [3:0] a, b,\n             input wire sel, output reg [3:0] y);\n  always @* begin\n    y = a;\n    if (sel) y = b;\n  end\nendmodule",
          ),
          LessonSection(
            "2. Suivre les affectations dans l’ordre",
            "Dans ce bloc, @* inclut les signaux lus. Une variation de a, b ou sel relance le calcul. L’affectation bloquante y = a donne une valeur par défaut que la branche peut remplacer. Avec a = 3 et b = 12, fais passer sel de 0 à 1. Après stabilisation, y passe de 3 à 12, sans attendre d’horloge.",
          ),
          LessonSection(
            "3. Changer une seule entrée",
            "Laisse sel à 0, passe a de 0 à 15 puis change b de 15 à 0. Les sorties attendues sont 0, 15, 15. Ce test vérifie les deux bornes et l’indépendance vis-à-vis du mot non sélectionné. Deux entrées égales masqueraient une inversion des branches.",
          ),
          LessonSection(
            "4. Distinguer un verrou d’un multiplexeur",
            "Retire y = a dans une copie du module. Commence à sel = 1, b = 12, puis impose sel = 0 et a = 3. Sans affectation sur ce chemin, y conserve 12 au lieu de valoir 3. Un verrou sensible au niveau, ou latch, peut alors être synthétisé. Rétablis la valeur par défaut ou ajoute else y = a et rejoue la séquence. Vérifie aussi le rapport d’inférence.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans choix, a = 2, b = 9 et sel = 1. On passe a à 14 puis sel à 0. Quelles valeurs successives prend y après ces deux changements ?",
            ["9 puis 14", "14 puis 14", "9 puis 2"],
            0,
            "Tant que sel vaut 1, la seconde affectation impose b = 9. Quand sel tombe à 0, la valeur courante de a, soit 14, reste en sortie.",
          ),
          QuizQuestion(
            "Le bloc always @* ne contient que if (sel) y = b; et y reste à 6 quand sel retombe à 0. Pourquoi ?",
            [
              "@* attend le prochain front montant de sel.",
              "Aucune affectation de y ne s’exécute pour sel = 0.",
              "La déclaration reg impose une bascule sur front.",
            ],
            1,
            "Le changement de sel déclenche bien le bloc. Sa branche fausse ne définit aucune valeur, ce qui laisse le 6 précédent en mémoire. Une branche else complète le calcul.",
          ),
          QuizQuestion(
            "Un décodeur doit produire un mot et un indicateur valide. Pour tout code inconnu du protocole, les deux doivent valoir zéro. Quelle structure couvre aussi ce cas ?",
            [
              "Initialiser seulement valide à 0 avant le case.",
              "Affecter les deux sorties uniquement pour les codes reconnus.",
              "Donner 0 aux deux sorties avant le case, puis les remplacer pour les codes reconnus.",
            ],
            2,
            "Le chemin sans correspondance conserve les deux valeurs par défaut du calcul courant. Initialiser seulement valide laisserait le mot dépendre du calcul précédent.",
          ),
        ],
      ),
      ProfessionalModule(
        'Registres et horloge',
        "Au front montant, chaque étage évalue le membre droit de son affectation non bloquante. Les nouvelles valeurs des registres deviennent visibles après cette évaluation. Dans ce pipeline, chaque registre a un seul pilote.",
        'always @(posedge clk) begin\n  q1 <= d;\n  q2 <= q1;\nend',
        'Trace un pipeline à deux étages et vérifie sa latence en cycles.',
        'Remplacer arbitrairement les affectations non bloquantes par des bloquantes change les dépendances simulées.',
        documentTopics: [
          "https://raw.githubusercontent.com/YosysHQ/yosys/bf5b04a45f8cfdc174356a4a6d326f02159c25b0/docs/source/appendix/primer.rst",
        ],
        sections: [
          LessonSection(
            "1. Fixer le point de départ",
            "Le pipeline contient deux registres de 8 bits. Maintiens reset à 1 pendant un front montant pour obtenir (q1, q2) = (0, 0). Au front descendant suivant, retire reset et présente d = 5. Cette convention du banc de test laisse d stable au front de capture.",
            code:
                "module pipeline(input wire clk, reset,\n                input wire [7:0] d,\n                output reg [7:0] q1, q2);\n  always @(posedge clk) begin\n    if (reset) begin\n      q1 <= 8'd0;\n      q2 <= 8'd0;\n    end else begin\n      q1 <= d;\n      q2 <= q1;\n    end\n  end\nendmodule",
          ),
          LessonSection(
            "2. Séparer lecture et mise à jour",
            "Au premier front utile F1, q1 lit 5 et q2 lit l’ancien q1, soit 0. Les affectations non bloquantes mettent ensuite les registres à jour. Présente 9 puis 2 aux deux fronts suivants. Observe les couples après mise à jour, par exemple aux fronts descendants. La trace est F1 (5, 0), F2 (9, 5), F3 (2, 9).",
          ),
          LessonSection(
            "3. Mesurer la latence en nommant les fronts",
            "Une donnée capturée par q1 à F1 arrive en q2 à F2, une période après cette première capture. Avec une période de 10 ns et F1 à 15 ns, le 5 apparaît à la mise à jour de 25 ns. Le premier 0 de q2 vient du reset. Pour distinguer ce remplissage d’un véritable octet nul, fais passer un bit de validité par les mêmes étages.",
          ),
          LessonSection(
            "4. Expliquer une avance d’un cycle",
            "Si les deux lignes deviennent q1 = d puis q2 = q1 dans cet ordre, la seconde lit immédiatement le nouveau q1. Le couple vaut alors (5, 5) dès F1. Rétablis les deux affectations non bloquantes et vérifie q2(F2) = q1(F1). Un contrôle exécuté au front avant les mises à jour lirait encore les anciennes valeurs.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après le reset à zéro, d vaut successivement 4, 7 et 11 aux fronts utiles F1, F2 et F3. Quel couple (q1, q2) observe-t-on après F3 ?",
            ["(7, 4)", "(11, 11)", "(11, 7)"],
            2,
            "Après F2, on a (7, 4). À F3, q1 capture 11 pendant que q2 capture le 7 encore présent en q1.",
          ),
          QuizQuestion(
            "Le chronogramme montre q2 = 5 après F2, mais un contrôle placé directement après @(posedge clk) à F2 lit encore 0. Quelle correction du banc permet de vérifier la nouvelle valeur ?",
            [
              "Lire q2 au front descendant suivant, après les mises à jour.",
              "Inverser les deux lignes non bloquantes dans le circuit.",
              "Remplacer le contrôle par une lecture juste avant F2.",
            ],
            0,
            "Le contrôle immédiat s’exécute avant la mise à jour non bloquante de q2. Le front descendant suivant observe la valeur stabilisée entre deux captures.",
          ),
          QuizQuestion(
            "On ajoute q3 <= q2 au même bloc et on remet les trois étages à zéro. Quand l’unique octet 42 capturé en q1 à F4 apparaît-il en q3 ?",
            ["Après F5", "Après F6", "Après F7"],
            1,
            "Le 42 est en q1 après F4, en q2 après F5 et en q3 après F6. Il s’écoule deux périodes entre la première et la troisième capture.",
          ),
        ],
      ),
      ProfessionalModule(
        'Reset et machines à états',
        'Le reset définit un état initial matériel explicite. Une FSM sépare état courant, transitions et sorties, avec traitement des états inattendus adapté au besoin.',
        'always @(posedge clk) begin\n  if (reset) etat <= ATTENTE;\n  else etat <= etat_suivant;\nend',
        'Modélise un contrôleur de transfert avec diagramme, reset et refus d’une transition invalide.',
        'Un reset relâché sans stratégie adaptée peut créer des comportements incohérents selon le domaine d’horloge.',
        documentTopics: [
          "https://raw.githubusercontent.com/YosysHQ/yosys/bf5b04a45f8cfdc174356a4a6d326f02159c25b0/docs/source/appendix/primer.rst",
          "https://raw.githubusercontent.com/YosysHQ/yosys/bf5b04a45f8cfdc174356a4a6d326f02159c25b0/docs/source/using_yosys/synthesis/fsm.rst",
        ],
        sections: [
          LessonSection(
            "1. Dessiner les transitions autorisées",
            "Le contrôleur accepte une demande en ATTENTE et passe alors en ENVOI. Il y reste jusqu’à l’acquittement ack. La sortie actif dépend seulement de l’état enregistré. Une demande en ENVOI est ignorée, même au front de l’acquittement. Dessine les deux flèches de changement d’état et une boucle de maintien sur chaque état.",
            code:
                "module controle(input wire clk, reset, demande, ack,\n                output reg actif);\n  localparam [1:0] ATTENTE = 2'b00, ENVOI = 2'b01;\n  reg [1:0] etat, etat_suivant;\n  always @* begin\n    actif = 1'b0;\n    etat_suivant = etat;\n    case (etat)\n      ATTENTE: if (demande) etat_suivant = ENVOI;\n      ENVOI: begin\n        actif = 1'b1;\n        if (ack) etat_suivant = ATTENTE;\n      end\n      default: etat_suivant = ATTENTE;\n    endcase\n  end\n  always @(posedge clk) begin\n    if (reset) etat <= ATTENTE;\n    else etat <= etat_suivant;\n  end\nendmodule",
          ),
          LessonSection(
            "2. Calculer puis enregistrer l’état suivant",
            "Pars d’ATTENTE après un front de reset. Pour chaque front utile, relève d’abord l’état courant et (demande, ack). Calcule la branche du case, puis note l’état et actif après stabilisation. Les entrées (1, 0), (0, 0), (0, 1) donnent successivement ENVOI/1, ENVOI/1, ATTENTE/0.",
          ),
          LessonSection(
            "3. Vérifier la priorité du reset synchrone",
            "En ENVOI, impose reset = 1 et demande = 1 avant le prochain front montant. actif reste à 1 jusqu’à ce front, puis l’état revient à ATTENTE et actif tombe à 0. Une impulsion de reset entièrement comprise entre deux fronts montants passe inaperçue. Garde reset stable autour du front que tu veux tester.",
          ),
          LessonSection(
            "4. Refuser un acquittement hors séquence",
            "Depuis ATTENTE, présente (0, 1). Le contrôleur reste inactif car seule une demande peut lancer un envoi. Distingue ce cas d’un codage d’état inutilisé. Dans cette description RTL, pour etat = 2'b10, la branche default fixe actif à 0 et prépare ATTENTE au prochain front. La synthèse peut recoder les états. Cette trace décrit la simulation RTL.",
          ),
          LessonSection(
            "Mettre le reset et la demande en concurrence",
            "Crée priorite.sv avec ce banc puis copie le module controle de la première section à la suite du mot endmodule. Compile avec iverilog -g2012 -s tb_priorite -o priorite.vvp priorite.sv puis, si la compilation réussit, lance vvp priorite.vvp. Garde ack à 0 pour que seul le reset puisse interrompre l’envoi. Depuis ATTENTE, la demande reste bloquée tant que reset vaut 1. Elle démarre l’envoi au premier front montant après le relâchement. Quand reset remonte à 30 ns, actif vaut encore 1 à 31 ns. Il doit valoir 0 à 36 ns, après le front montant de 35 ns.",
            code:
                "`timescale 1ns/1ps\nmodule tb_priorite;\n  reg clk=0, reset=1, demande=0, ack=0;\n  wire actif;\n  controle dut(.clk(clk), .reset(reset), .demande(demande),\n               .ack(ack), .actif(actif));\n  always #5 clk = ~clk;\n\n  task verifier(input reg attendu);\n    begin\n      @(posedge clk); #1;\n      \$display(\"FRONT ns=%0d actif=%b\", \$time, actif);\n      if (actif !== attendu) \$fatal(1, \"actif attendu=%b\", attendu);\n    end\n  endtask\n\n  initial begin\n    verifier(0);\n    @(negedge clk); demande=1;\n    verifier(0);\n    @(negedge clk); reset=0;\n    verifier(1);\n    @(negedge clk); reset=1;\n    #1;\n    \$display(\"AVANT FRONT ns=%0d actif=%b\", \$time, actif);\n    if (actif !== 1'b1) \$fatal(1, \"reset avant le front\");\n    verifier(0);\n    \$display(\"PASS priorite du reset\");\n    \$finish;\n  end\n  initial begin #100; \$fatal(1, \"delai depasse\"); end\nendmodule",
          ),
        ],
        questions: [
          QuizQuestion(
            "Depuis ATTENTE, hors reset, les couples (demande, ack) valent (1, 1), (0, 0), (0, 1). Que vaut actif après chaque front ?",
            ["0, 0, 0", "1, 0, 0", "1, 1, 0"],
            2,
            "Le premier front évalue la branche ATTENTE, où seule demande compte. Le premier ack est donc ignoré. Le deuxième front maintient ENVOI et le troisième l’achève.",
          ),
          QuizQuestion(
            "En ENVOI sans ack, les fronts montants ont lieu à 10 et 20 ns. reset vaut 1 seulement de 12 à 17 ns. Pourquoi actif reste-t-il à 1 ?",
            [
              "Le reset doit être accompagné de ack.",
              "Aucun front montant n’a échantillonné reset à 1.",
              "La branche ENVOI est prioritaire sur le reset.",
            ],
            1,
            "Le registre ne réagit qu’au front montant. Les deux lectures voient reset à 0 et aucun acquittement. Prolonge le reset au-delà de 20 ns pour observer le retour à ATTENTE.",
          ),
          QuizQuestion(
            "On veut interdire l’acceptation d’une demande au premier front qui suit un ack accepté, puis l’autoriser au deuxième. Quelle transition convient ?",
            [
              "Passer d’ENVOI à REPOS sur ack, puis de REPOS à ATTENTE sans examiner demande.",
              "Rester en ENVOI tant que demande vaut 1.",
              "Revenir directement à ATTENTE sur ack et traiter demande dès le front suivant.",
            ],
            0,
            "Le front d’acquittement entre en REPOS. Le front suivant est réservé au retour à ATTENTE. La prochaine demande peut être acceptée au front d’après.",
          ),
        ],
      ),
      ProfessionalModule(
        'Compteurs, mémoire et files',
        'Les compteurs et pointeurs de file ont des bornes et une politique explicite de débordement. Plein, vide et opérations simultanées doivent être définis par le protocole.',
        'wire pousser = valide_entree && pret_entree;\nwire retirer = valide_sortie && pret_sortie;\n// Mettre à jour le nombre selon les deux événements.',
        'Réalise une petite FIFO avec plein, vide et lecture/écriture simultanées.',
        'Déduire plein et vide d’un même pointeur sans information supplémentaire peut rendre les états ambigus.',
        documentTopics: [
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_fifo_sync.sv",
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_fifo_sync_cnt.sv",
        ],
        sections: [
          LessonSection(
            "1. Séparer les adresses et le nombre de mots",
            "Cette FIFO synchrone possède quatre cases de 8 bits. Le pointeur r désigne la tête et w la prochaine case à écrire. Chacun passe de 3 à 0 sur deux bits. Le compteur n doit aussi représenter 4, ce qui exige trois bits. Au reset, r = w = n = 0. La mémoire peut contenir d’anciennes données puisque la sortie est alors invalide.",
            code:
                "module file4(input wire clk, reset, valide_entree, pret_sortie,\n             input wire [7:0] entree,\n             output wire pret_entree, valide_sortie,\n             output wire [7:0] sortie, output reg [2:0] n);\n  reg [7:0] mem [0:3];\n  reg [1:0] r, w;\n  assign pret_entree = !reset && (n < 3'd4);\n  assign valide_sortie = !reset && (n != 3'd0);\n  assign sortie = mem[r];\n  wire pousser = valide_entree && pret_entree;\n  wire retirer = valide_sortie && pret_sortie;\n  always @(posedge clk) begin\n    if (reset) begin\n      r <= 0; w <= 0; n <= 0;\n    end else begin\n      if (pousser) begin\n        mem[w] <= entree;\n        w <= w + 2'd1;\n      end\n      if (retirer) r <= r + 2'd1;\n      case ({pousser, retirer})\n        2'b10: n <= n + 3'd1;\n        2'b01: n <= n - 3'd1;\n        default: n <= n;\n      endcase\n    end\n  end\nendmodule",
          ),
          LessonSection(
            "2. Compter les opérations acceptées au front",
            "Lis les signaux juste avant le front montant. Une insertion seule augmente n, un retrait seul le diminue. Quand les deux passent ensemble, les deux pointeurs avancent et n reste constant. Avec [11, 22] de la tête vers la fin, un retrait et l’insertion de 33 livrent 11 au front. La file contient ensuite [22, 33].",
          ),
          LessonSection(
            "3. Tester les deux frontières du protocole",
            "À vide, une insertion et une demande de lecture simultanées rangent le premier mot sans le livrer directement. À pleine capacité, pret_entree vaut 0 même si un retrait est demandé. Avec [1, 2, 3, 4] et le mot 5 présenté, seul 1 sort. Le producteur maintient 5 et le fait accepter au front suivant si la place est toujours libre.",
          ),
          LessonSection(
            "4. Repérer la confusion entre plein et vide",
            "Après quatre insertions sans retrait depuis le reset, w rejoint r à 0. Déclarer la file vide sur cette seule égalité ferait disparaître les quatre mots. Vérifie à chaque front que n reste entre 0 et 4, puis retire les quatre mots en comparant chacun à la plus ancienne entrée acceptée. Un cinquième essai de retrait doit laisser n à 0.",
          ),
        ],
        questions: [
          QuizQuestion(
            "La file contient [7, 8, 9], tête à gauche. Au même front, le lecteur est prêt et le producteur présente 10 avec valide_entree = 1. Quel mot sort et que reste-t-il ?",
            [
              "7 sort, il reste [8, 9].",
              "7 sort, il reste [8, 9, 10].",
              "8 sort, il reste [7, 9, 10].",
            ],
            1,
            "Avec trois cases occupées sur quatre, les deux opérations sont acceptées. La tête 7 sort, le nouveau mot est ajouté en fin de file et n reste à 3.",
          ),
          QuizQuestion(
            "Une FIFO de quatre cases indique n = 0 juste après la quatrième insertion sans retrait. Le compteur a été déclaré reg [1:0] n. Quelle correction traite la cause ?",
            [
              "Passer n à trois bits et conserver deux bits par adresse.",
              "Élargir seulement les deux adresses à trois bits.",
              "Initialiser n à 1 au lieu de 0.",
            ],
            0,
            "Deux bits permettent de compter de 0 à 3. L’incrément suivant revient à 0. Il faut cinq valeurs distinctes pour l’occupation, contre quatre pour chaque adresse.",
          ),
          QuizQuestion(
            "Pour adapter la FIFO à trois cases numérotées 0, 1 et 2, comment faire avancer chaque pointeur lors de son opération acceptée ?",
            [
              "Laisser déborder naturellement un compteur de deux bits.",
              "Le remettre à zéro dès que l’occupation vaut 3.",
              "Le remettre à zéro depuis 2, sinon l’incrémenter.",
            ],
            2,
            "Le cycle d’adresses voulu est 0, 1, 2, 0. Le débordement naturel sur deux bits passerait par 3, une adresse absente. Le retour dépend de la position du pointeur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Protocole et temporalité',
        'Un transfert prêt/valide se produit à un cycle où les deux signaux sont actifs. La donnée doit rester stable tant que le producteur attend son acceptation.',
        'assign transfert = valid && ready;\n// Quand valid=1 et ready=0, conserver valid et data selon le protocole.',
        'Teste pression arrière, rafales et pauses avec vérification de l’ordre des données.',
        'Changer la donnée pendant une attente peut perdre ou dupliquer une transaction.',
        documentTopics: [
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_fifo_sync.sv",
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_fifo_sync_cnt.sv",
          "https://amaranth-lang.org/docs/amaranth/latest/stdlib/stream.html#data-transfer-rules",
        ],
        sections: [
          LessonSection(
            "1. Choisir le front qui valide un mot",
            "Le producteur place un mot sur data et l’annonce avec valid dès qu’il est disponible. Le consommateur commande ready. À chaque front montant hors reset, note les deux bits et la donnée avant la mise à jour des registres. Ajoute le mot au journal uniquement si les deux bits valent 1. Le producteur ci-dessous envoie en boucle les octets de 0 à 255.",
            code:
                "module source(input wire clk, reset, ready,\n              output reg valid, output reg [7:0] data);\n  wire transfert = valid && ready;\n  always @(posedge clk) begin\n    if (reset) begin\n      valid <= 1'b0;\n      data <= 8'd0;\n    end else begin\n      valid <= 1'b1;\n      if (transfert) data <= data + 8'd1;\n    end\n  end\nendmodule",
          ),
          LessonSection(
            "2. Lire une rafale interrompue",
            "Au premier front après le reset, le producteur prépare 0. À partir du front suivant, valid reste à 1. Pour ready = 1, 0, 0, 1, 1, relève les mots présentés 0, 1, 1, 1, 2. Les mots acceptés sont 0, 1, 2. Les deux cycles d’attente ajoutent de la latence sans modifier l’ordre.",
          ),
          LessonSection(
            "3. Distinguer attente et absence de donnée",
            "Lorsque valid = 1 et ready = 0, la source doit conserver valid et data jusqu’au front d’acceptation inclus. Si 255 attend pendant deux cycles, le passage à 0 n’a lieu qu’après son acceptation. Lorsque valid vaut 0, un consommateur prêt doit ignorer data. Deux fronts consécutifs avec les deux bits à 1 comptent pour deux transferts, même si les mots sont identiques.",
          ),
          LessonSection(
            "4. Détecter un mot remplacé trop tôt",
            "Si le compteur avance sur valid seul, un mot 6 présenté avec ready à 0 peut être remplacé par 7 avant sa lecture. Ce moniteur de simulation mémorise toute attente et compare au front suivant, y compris lorsque ready vient de remonter. Le reset annule l’attente dans ce modèle. Complète le contrôle par une comparaison de la suite acceptée avec la suite attendue.",
            code:
                "module surveiller(input wire clk, reset, valid, ready,\n                  input wire [7:0] data);\n  reg attente;\n  reg [7:0] memorise;\n  always @(posedge clk) begin\n    if (reset) attente <= 1'b0;\n    else begin\n      if (attente && (valid !== 1'b1 || data !== memorise))\n        \$fatal(1, \"mot instable\");\n      attente <= valid && !ready;\n      memorise <= data;\n    end\n  end\nendmodule",
          ),
        ],
        questions: [
          QuizQuestion(
            "Aux quatre fronts, les triplets (valid, ready, data) sont (1, 0, 12), (1, 1, 12), (0, 1, 18), (1, 1, 19). Quelle suite le consommateur enregistre-t-il ?",
            ["12, 19", "12, 12, 19", "12, 18, 19"],
            0,
            "Les fronts 2 et 4 réunissent les deux conditions. Le premier 12 attend et le 18 du troisième front est invalide.",
          ),
          QuizQuestion(
            "Un mot 31 attend à F1 avec valid = 1 et ready = 0. À F2, ready et valid valent 1, mais data vaut déjà 32. Quel défaut le moniteur doit-il signaler ?",
            [
              "Le consommateur aurait dû lire 31 à F1.",
              "Le mot en attente a changé avant sa première acceptation.",
              "Le producteur aurait dû retirer valid dès F1.",
            ],
            1,
            "À F1, aucun transfert n’a lieu. Le producteur doit encore présenter 31 à F2. Il peut présenter 32 après ce front.",
          ),
          QuizQuestion(
            "On ajoute un bit fin pour marquer le dernier octet d’un paquet. Quand le récepteur doit-il incrémenter le nombre de paquets reçus ?",
            [
              "À chaque front où fin et valid valent 1.",
              "À chaque passage de fin de 0 à 1.",
              "À chaque front où valid, ready et fin valent 1.",
            ],
            2,
            "Le marqueur fait partie du mot et reste stable pendant l’attente. Le compter à l’acceptation évite les doublons et couvre aussi deux paquets d’un octet consécutifs.",
          ),
        ],
      ),
      ProfessionalModule(
        'Domaines d’horloge',
        'Deux domaines d’horloge exigent une stratégie de traversée adaptée à la donnée. Une chaîne de synchronisation de bit ne transporte pas automatiquement un bus cohérent.',
        'always @(posedge clk_destination) begin\n  sync1 <= signal_asynchrone;\n  sync2 <= sync1;\nend',
        'Distingue synchronisation de niveau, impulsion et transfert de bus puis choisis les protocoles appropriés.',
        'Synchroniser chaque bit d’un compteur indépendamment ne garantit pas une valeur cohérente du bus.',
        documentTopics: [
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_sync_reqack.sv",
          "https://raw.githubusercontent.com/lowRISC/opentitan/6180cf42b864ee68799a7e7f3c7653bc6b72b104/hw/ip/prim/rtl/prim_sync_reqack_data.sv",
          "https://amaranth-lang.org/docs/amaranth/latest/stdlib/cdc.html#amaranth.lib.cdc.FFSynchronizer",
        ],
        sections: [
          LessonSection(
            "1. Identifier ce que le récepteur doit retrouver",
            "Un niveau indique une situation durable, par exemple « file disponible ». Une impulsion signale un événement à compter. Un mot de plusieurs bits doit parvenir en entier. Commence par décider si le récepteur doit connaître la dernière valeur, observer chaque événement ou relire chaque mot dans l’ordre.",
          ),
          LessonSection(
            "2. Suivre un niveau stable sur deux étages",
            "Les deux bascules utilisent l’horloge de destination. Seule la seconde alimente la logique réceptrice. Après deux captures de 0, le niveau monte à 3 ns puis reste haut. Aux fronts de 10 et 20 ns, les couples (sync1, sync2) après mise à jour sont (1, 0) puis (1, 1). Cette chaîne laisse du temps au premier étage pour se stabiliser. La simulation logique ne mesure ni la métastabilité ni sa probabilité.",
            code:
                "module niveau(input wire clk_destination, signal_asynchrone,\n              output reg sync2);\n  reg sync1;\n  always @(posedge clk_destination) begin\n    sync1 <= signal_asynchrone;\n    sync2 <= sync1;\n  end\nendmodule",
          ),
          LessonSection(
            "3. Repérer une impulsion invisible",
            "Essaie maintenant un signal haut de 12 à 16 ns seulement. À 10 et 20 ns, le premier étage lit 0. Ajouter un étage en aval ne récupère aucun échantillon haut. Si chaque événement compte, la source peut maintenir une requête jusqu’au retour d’un acquittement synchronisé. Elle doit pouvoir attendre avant d’émettre la suivante.",
          ),
          LessonSection(
            "4. Préserver la cohérence d’un mot",
            "Lors du passage de 0111 à 1000, quatre bits changent. Des synchroniseurs indépendants pourraient livrer 1111 si le nouveau bit de poids fort est vu avant les autres. Pour un mot isolé, stabilise le bus, annonce-le par une requête synchronisée et fais-le capturer une seule fois avant l’acquittement. Maintiens le mot jusqu’au retour de cet acquittement. Vérifie le délai du bus par rapport à la capture et le réarmement du protocole dans les deux domaines.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans la simulation à deux étages initialisés à 0 par des captures, le niveau passe à 1 à 8 ns et reste haut. Les fronts de destination sont à 5, 15 et 25 ns. Quand sync2 passe-t-il à 1 ?",
            ["Après le front de 15 ns", "Après le front de 25 ns", "Dès 8 ns"],
            1,
            "À 15 ns, sync1 capture 1 tandis que sync2 prend l’ancien 0. À 25 ns, sync2 reçoit le 1 de sync1. Cette chronologie suppose des échantillons logiques stables.",
          ),
          QuizQuestion(
            "Une impulsion haute de 21 à 24 ns manque dans la trace de destination. Les deux fronts voisins sont à 20 et 30 ns. Quelle observation explique la perte ?",
            [
              "Le deuxième étage a besoin de deux impulsions identiques.",
              "La fréquence de destination est nécessairement supérieure à celle de la source.",
              "Le premier étage échantillonne 0 aux deux fronts.",
            ],
            2,
            "L’impulsion est entièrement comprise entre deux échantillons. Aucune valeur haute n’entre dans la chaîne. Une requête maintenue jusqu’à confirmation évite ce cas si la source peut patienter.",
          ),
          QuizQuestion(
            "Une source peut attendre et doit transmettre un mot de configuration de 16 bits en une seule mise à jour cohérente. Quelle règle appliquer ?",
            [
              "Garder le mot stable jusqu’à l’acquittement de sa capture et synchroniser les signaux de dialogue.",
              "Échantillonner les 16 bits indépendamment puis accepter le premier changement observé.",
              "Remplacer le mot dès l’émission de la requête, avant sa réception.",
            ],
            0,
            "La destination dispose d’une fenêtre de capture commune aux 16 bits. Il faut dimensionner cette fenêtre et vérifier le trajet des données. L’acquittement informe la source que le mot a été pris.",
          ),
        ],
      ),
      ProfessionalModule(
        'Testbench et assertions',
        'Le testbench fournit les entrées et contrôle les sorties du circuit simulé. Pour ce compteur à reset synchrone et front montant, il change reset au front descendant puis observe q après les mises à jour non bloquantes. Cette séparation rend le premier cycle de reprise déterminé ; les comparaisons et le délai maximal font échouer un résultat incorrect ou un banc bloqué.',
        r'''`timescale 1ns/1ps
module compteur(
  input wire clk,
  input wire reset,
  output reg [3:0] q
);
  always @(posedge clk) begin
    if (reset) q <= 4'd0;
    else q <= q + 4'd1;
  end
endmodule

module tb;
  reg clk = 0;
  reg reset = 1;
  wire [3:0] q;
  compteur dut(.clk(clk), .reset(reset), .q(q));
  always #5 clk = ~clk;

  initial begin
    repeat (2) begin
      @(posedge clk);
      #1;
      if (q !== 4'd0) $fatal(1, "reset initial");
    end
    @(negedge clk);
    reset = 0;
    @(posedge clk);
    #1;
    if (q !== 4'd1) $fatal(1, "premier comptage");
    @(negedge clk);
    reset = 1;
    @(posedge clk);
    #1;
    if (q !== 4'd0) $fatal(1, "reset en activite");
    @(negedge clk);
    reset = 0;
    repeat (16) begin
      @(posedge clk);
      #1;
    end
    if (q !== 4'd0) $fatal(1, "retour modulo 16");
    $display("PASS: reset, reprise et modulo 16");
    $finish;
  end

  initial begin
    #250;
    $fatal(1, "delai du banc depasse");
  end
endmodule
''',
        'Enregistre exactement les deux modules dans reset_tb.sv. Compile avec iverilog -g2012 -s tb -o reset_tb.vvp reset_tb.sv puis, seulement si la compilation réussit, lance vvp reset_tb.vvp. Attends le message PASS après deux fronts sous reset, un premier comptage à 1, un reset pendant l’activité et seize incréments revenant à 0. Remplace seulement q + 4\'d1 par q + 4\'d2 : le banc doit refuser premier comptage ; rétablis ensuite le modèle. Conserve versions, commandes, sorties et codes de retour. Ajoute enfin un contrôle de chaque valeur intermédiaire du tour complet, sans changer les instants de stimulation.',
        'Relâcher reset juste après @(posedge clk) entre en concurrence avec le DUT dans la région active. Observer q avant la mise à jour <= lit aussi potentiellement son ancienne valeur. Un essai de simulation ne valide ni le timing physique du reset ni tous les comportements du circuit.',
        documentTopics: [
          'https://steveicarus.github.io/iverilog/usage/simulation.html',
          'https://steveicarus.github.io/iverilog/usage/command_line_flags.html',
          'https://verilator.org/guide/latest/warnings.html#cmdoption-arg-BLKSEQ',
        ],
        sections: [
          LessonSection(
            'Préalables et déroulement des événements',
            'Le cours a introduit les modules, les vecteurs, posedge et les affectations <=. Ici q est un registre de quatre bits : il compte modulo 16. Le reset est synchrone, car seul posedge clk réveille le bloc du circuit. @(negedge clk) suspend le test jusqu’au front descendant ; reset reste alors stable avant le prochain front montant. <= programme une mise à jour dans une région ultérieure du même instant de simulation. Le #1 du banc, avec timescale 1ns/1ps et une demi-période de 5 ns, attend cette mise à jour avant de comparer. Ce délai appartient au banc ; il ne décrit pas un retard à ajouter au registre synthétisé.',
          ),
          LessonSection(
            'Attendus précis et échec observable',
            'L’horloge monte à 5 et 15 ns sous reset : q doit valoir 0 aux observations à 6 et 16 ns. Le reset descend à 20 ns ; q devient 1 au front de 25 ns, observé à 26 ns. Le reset remonte à 30 ns et q redevient 0 au front de 35 ns. Après le relâchement à 40 ns, seize fronts conduisent à 0, observé à 196 ns. !== refuse aussi une valeur inconnue X ou haute impédance Z ; != pourrait propager une inconnue au lieu de détecter l’erreur voulue. \$fatal termine le banc en échec et \$finish termine sa réussite. Le second initial borne l’expérience à 250 ns de temps simulé.',
          ),
          LessonSection(
            'Limites de vérification',
            'Le banc fourni affiche PASS à 196 ns avec Icarus Verilog 13.0. Une incrémentation de 2 au lieu de 1 déclenche une erreur dès 26 ns. Un compteur alternant entre 0 et 1 peut pourtant réussir le contrôle final. Pour détecter cette erreur, compare chaque valeur intermédiaire. La synthèse sur FPGA et la vérification électrique du reset demandent des mesures supplémentaires.',
          ),
          LessonSection(
            "Vérifier les seize valeurs du compteur",
            "Un compteur qui alterne entre 0 et 1 revient lui aussi à 0 après seize fronts. Dans une copie de system-module-repairs/reset_tb.sv du ZIP, remplace la boucle repeat (16) des lignes 38 à 41 par ce bloc. Garde le contrôle final de la ligne 42. À chaque tour, i[3:0] donne les quatre bits de poids faible de i. Tu dois lire 1 à 15, puis 0 à 196 ns. Pour tester le banc, remplace temporairement q + 4'd1 par q ^ 4'd1 à la ligne 9. Le deuxième contrôle du tour échoue à 56 ns, car q vaut 0 au lieu de 2. Rétablis l’addition et relance le banc.",
            code:
                "    for (integer i=1; i<=16; i=i+1) begin\n      @(posedge clk);\n      #1;\n      \$display(\"TOUR ns=%0d attendu=%0d q=%0d\", \$time, i[3:0], q);\n      if (q !== i[3:0]) \$fatal(1, \"tour i=%0d\", i);\n    end",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi le banc relâche-t-il reset au front descendant ?',
            [
              'Pour changer l’entrée entre les fronts où le DUT l’échantillonne',
              'Pour transformer le reset synchrone en reset asynchrone',
              'Pour empêcher toute valeur inconnue dans tous les circuits',
            ],
            0,
            'Le DUT échantillonne au front montant. Déplacer la stimulation au front descendant évite leur concurrence dans la région active du même front.',
          ),
          QuizQuestion(
            'Pourquoi le banc attend-il #1 avant de comparer q ?',
            [
              'Pour ralentir obligatoirement le circuit synthétisé',
              'Pour laisser passer la mise à jour non bloquante du front observé',
              'Pour rendre une assertion vraie même si le compteur est faux',
            ],
            1,
            'Le registre programme son nouveau q avec <=. L’observation différée lit ce nouveau résultat ; ses attendus restent contrôlés et le mutant doit échouer.',
          ),
        ],
      ),
      ProfessionalModule(
        'Synthèse et contraintes',
        'Le code synthétisable devient des ressources matérielles sous contraintes. La simulation fonctionnelle ne prouve ni la fermeture temporelle ni la validité des traversées d’horloge.',
        "iverilog -g2012 -s tb -o simulation design.sv testbench.sv\nvvp simulation",
        'Livre contrôleur, testbench auto-vérifiant, contraintes et interprétation des rapports.',
        'Un circuit correct à délai nul peut échouer lorsque les délais réels ne respectent pas le cycle choisi.',
        documentTopics: [
          "iverilog-manual-11e2501d1fb5715b3285",
          "iverilog-manual-fed00664270da605ea40",
          "iverilog-manual-f75bc105146d0739c95f",
          "https://docs.verilogtorouting.org/en/latest/vpr/sdc_commands/#create-clock",
          "https://docs.verilogtorouting.org/en/latest/tutorials/timing_analysis/#performing-timing-analysis-using-opensta",
        ],
        sections: [
          LessonSection(
            "1. Fixer le résultat à simuler",
            "Enregistre ce contrôleur dans design.sv. Le compteur compte les transferts acceptés modulo 16. Un front de reset le met à zéro. Si valid reste haut pendant trois fronts avec ready = 1, 0, 1, les trois valeurs attendues sont 1, 1, 2. Le banc doit aussi vérifier le passage de 15 à 0.",
            code:
                "module compteur_flux(input wire clk, reset, valid, ready,\n                     output reg [3:0] n);\n  always @(posedge clk) begin\n    if (reset) n <= 4'd0;\n    else if (valid && ready) n <= n + 4'd1;\n  end\nendmodule",
          ),
          LessonSection(
            "2. Faire échouer le banc au premier écart",
            "Place le banc dans testbench.sv. Il pilote les entrées au front descendant et compare le compteur une nanoseconde après chaque front montant utile. La comparaison !== détecte aussi une valeur inconnue. Lance les deux commandes de l’exemple et conserve la sortie du banc. Pour la synthèse, choisis compteur_flux comme module racine et fournis uniquement le circuit.",
            code:
                "`timescale 1ns/1ps\nmodule tb;\n  reg clk = 0, reset = 1, valid = 0, ready = 0;\n  wire [3:0] n;\n  compteur_flux dut(clk, reset, valid, ready, n);\n  always #5 clk = ~clk;\n  task etape(input v, input r, input [3:0] attendu);\n    begin\n      @(negedge clk); reset = 0; valid = v; ready = r;\n      @(posedge clk); #1;\n      if (n !== attendu) \$fatal(1, \"n=%0d attendu=%0d\", n, attendu);\n    end\n  endtask\n  integer i;\n  initial begin\n    @(posedge clk); #1;\n    if (n !== 0) \$fatal(1, \"reset\");\n    etape(1, 1, 1); etape(1, 0, 1); etape(1, 1, 2);\n    etape(0, 1, 2);\n    for (i = 3; i <= 15; i = i + 1) etape(1, 1, i[3:0]);\n    etape(1, 1, 0);\n    \$display(\"PASS compteur_flux\");\n    \$finish;\n  end\nendmodule",
          ),
          LessonSection(
            "3. Déclarer l’horloge de la cible",
            "Pour une cible à 100 MHz, la période vaut 1 000 / 100 = 10 ns. Dans le fichier SDC de VPR, désigne le réseau d’horloge réel. Vérifie que l’outil reconnaît clk et relève les registres et la logique d’incrémentation inférés. Le délai #5 génère l’horloge du banc. Les contraintes d’entrées et de sorties dépendent des composants voisins et doivent être renseignées séparément.",
            code: "create_clock -period 10.0 clk",
          ),
          LessonSection(
            "4. Lire les marges après placement et routage",
            "Pour le temps d’établissement (setup), soustrais l’arrivée de l’heure requise. Si le rapport indique 9,6 ns requises et 9,1 ns à l’arrivée, la marge vaut +0,5 ns. À 9,6 ns elle est nulle et à 9,9 ns elle vaut −0,3 ns. Dans ce dernier cas, examine le chemin et refais l’analyse après correction. Pour le maintien (hold), calcule arrivée minimale moins heure requise. Archive les deux rapports, les chemins non contraints et la version des outils. Ces chiffres sont des exemples de lecture.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après routage, un chemin doit arriver au plus tard à 7,8 ns. L’arrivée maximale vaut 8,1 ns. Quelle marge de setup doit apparaître ?",
            ["−0,3 ns", "+0,3 ns", "+7,8 ns"],
            0,
            "La marge d’établissement vaut 7,8 − 8,1 = −0,3 ns. Le chemin arrive trop tard pour cette contrainte.",
          ),
          QuizQuestion(
            "Le banc affiche PASS, mais le rapport de VPR omet tous les chemins du domaine clk_b. Le fichier SDC ne déclare que clk_a. Que vérifier en premier ?",
            [
              "La durée du délai #1 dans le banc.",
              "La valeur initiale du compteur de clk_a.",
              "Le nom du réseau clk_b et la contrainte d’horloge qui doit le couvrir.",
            ],
            2,
            "Un domaine omis dans les contraintes peut échapper à l’analyse. Vérifie sa déclaration et les chemins couverts avant d’interpréter une marge favorable.",
          ),
          QuizQuestion(
            "Sur une autre cible, le rapport de hold indique une arrivée minimale à 0,18 ns et une valeur requise de 0,25 ns. Quelle conclusion inscrire au dossier ?",
            [
              "La marge de maintien vaut +0,07 ns.",
              "La marge de maintien vaut −0,07 ns, il faut examiner le chemin court.",
              "La marge dépend uniquement de la période choisie dans le banc.",
            ],
            1,
            "Pour le maintien, la donnée doit rester stable assez longtemps. L’arrivée minimale moins la valeur requise donne 0,18 − 0,25 = −0,07 ns.",
          ),
        ],
      ),
    ],
  ),
  'solidity': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Solidity 0.8.30 pour les ateliers professionnels, Remix VM ou chaîne locale '
        'avec versions consignées, jamais de fonds réels. Les premiers pas '
        'enseignent types, fonctions, require et objets JavaScript localement. '
        'Le code Solidity va dans un fichier .sol ; le JavaScript de l’interface '
        'se lance dans sa propre console. Les anciens exemples ^0.8.24 restent '
        'compatibles avec 0.8.30, mais un pragma n’installe ni ne fixe seul le compilateur.',
    reference: 'https://docs.soliditylang.org/',
    project: 'Contrat de réservation avec dépôt simulé',
    requirements: [
      'Définir rôles, transitions, fonds simulés et invariants.',
      'Traiter appels externes, réentrance et permissions.',
      'Tester propriétés, événements, refus et reprises.',
      'Documenter compilation, déploiement local, coûts et limites de sécurité.',
    ],
    modules: [
      ProfessionalModule(
        'EVM et cycle de transaction',
        'Le contrat exécute une transition d’état dans une transaction. Les appels locaux de lecture, les transactions et la confirmation de chaîne n’offrent pas les mêmes garanties.',
        '// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Compteur {\n  uint256 public valeur;\n  event Ajout(address indexed auteur, uint256 apres);\n  function ajouter() external {\n    valeur += 1;\n    emit Ajout(msg.sender, valeur);\n  }\n}',
        'Déploie deux instances locales, lis 0 dans chacune, appelle ajouter deux fois sur la première puis attends 2 et 0. Relève les reçus réussis, les auteurs et les valeurs des deux événements ; un appel de lecture ne doit pas en créer.',
        'Une réponse d’envoi de transaction ne prouve pas sa confirmation ni sa réussite finale.',
        documentTopics: [
          'solidity-manual-eccbe744e2a68173be7d',
          'solidity-manual-ae090aacabbd46205773',
          'solidity-manual-30d2f44c28cbdc2f1ecd',
          'solidity-manual-a399b9d385705e81494b',
        ],
        sections: [
          LessonSection(
            'État, appel et observation',
            'uint256 est un entier sans signe de 256 bits, initialisé ici à zéro. '
                'public crée un lecteur. external expose ajouter aux appels externes ; '
                'son corps ne s’exécute que lors d’un appel. += remplace valeur par '
                'son ancien contenu plus un. msg.sender désigne l’appelant immédiat. '
                'event déclare un journal et emit y écrit après la mutation ; indexed '
                'permet de filtrer l’adresse. Une transaction réussie conserve état '
                'et journal. Un revert annule les effets de cet appel ; une transaction '
                'envoyée doit encore avoir un reçu dont le statut indique le succès.',
          ),
          LessonSection(
            'JavaScript expliqué dans ce cours',
            'Dans la console JavaScript d’un onglet distinct, const demande = '
                '{ quantite: 3, libelle: "billets" }; crée un objet ; demande.quantite '
                'lit 3 et console.log(demande.quantite + 1) affiche 4. const empêche '
                'de remplacer la liaison, pas de modifier ses propriétés. Changer '
                'demande.quantite à 5 ne modifie aucun contrat. Pour les entiers '
                'Solidity, le type Number de JavaScript ne représente pas exactement '
                'tous les uint256 ; 3n est un BigInt et 3n + 1n vaut 4n. Ne mélange '
                'pas 3n et 1 dans le même calcul. Le pont local est exercé dans '
                'solidity-zero-javascript-bridge avant toute bibliothèque cliente.',
          ),
          LessonSection(
            'Procédure indépendante dans Remix VM',
            'Crée Compteur.sol, choisis le compilateur exact 0.8.30, compile puis '
                'déploie en Remix VM. Lis valeur avant et après chaque transaction. '
                'Déplie chaque reçu pour relever statut et journal Ajout. Déploie '
                'une seconde instance pour contrôler l’isolation des états. Un '
                'changement du fichier source exige une nouvelle compilation et '
                'une nouvelle instance ; il ne met pas à jour les anciennes.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Après deux appels réussis à ajouter sur A et aucun sur B, que lit-on ?',
            [
              '2 sur A et 2 sur B, car le fichier est commun',
              '2 sur A et 0 sur B',
              '0 sur A tant qu’un lecteur n’a pas écrit',
            ],
            1,
            'L’état appartient à chaque adresse de contrat. Lire ne propage pas les mutations entre instances.',
          ),
          QuizQuestion(
            'Que prouve le seul identifiant renvoyé lors de l’envoi d’une transaction ?',
            [
              'Que la transaction a été identifiée ; il faut encore contrôler son reçu',
              'Que sa mutation et tous ses événements sont déjà définitifs',
              'Que toute lecture future sera gratuite dans une autre transaction',
            ],
            0,
            'L’envoi, l’inclusion, le statut du reçu et la confirmation sont des étapes distinctes. La VM locale simplifie ce cycle sans supprimer la vérification du résultat.',
          ),
        ],
      ),
      ProfessionalModule(
        'Types et emplacements de données',
        'storage persiste l’état ; memory et calldata ont des durées et possibilités de modification différentes. Les copies et références doivent être comprises.',
        "Reservation storage lien = dossier;\nReservation memory brouillon = dossier;\nbrouillon.places = 7;\nlien.places = 4;",
        'Compare référence storage et copie memory dans un modèle de réservation.',
        'Copier une structure en mémoire ne modifie pas automatiquement l’état persistant.',
        documentTopics: [
          "solidity-manual-d3351ea71eb30fcc3785",
          "solidity-manual-dbeaedcd0f3bd300cda3",
        ],
        sections: [
          LessonSection(
            "1. Distinguer trois emplacements",
            "Compile ce contrat avec Solidity 0.8.30 et déploie-le dans une machine virtuelle locale. Le dossier persistant commence à 2 places. Le paramètre demande, en calldata, est lisible pendant l’appel et ne peut pas être modifié. La variable lien, en storage, désigne le dossier existant. La variable brouillon, en memory, reçoit une copie indépendante du dossier.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Places {\n    struct Reservation { uint256 places; }\n    Reservation public dossier = Reservation(2);\n\n    function ajuster(Reservation calldata demande)\n        external returns (uint256, uint256)\n    {\n        require(demande.places <= 8, \"capacite\");\n        Reservation storage lien = dossier;\n        Reservation memory brouillon = dossier;\n        brouillon.places = 7;\n        lien.places = demande.places;\n        return (brouillon.places, dossier.places);\n    }\n}",
          ),
          LessonSection(
            "2. Tracer les écritures une à une",
            "Passe une demande de 4 places. Juste après la copie, le brouillon et le dossier valent chacun 2. La première écriture donne (7, 2), la seconde (7, 4). La fonction renvoie donc (7, 4) à son appelant. Après une transaction locale réussie, relis dossier() dans un autre appel pour constater que 4 a persisté.",
          ),
          LessonSection(
            "3. Tester la capacité puis le refus",
            "Ce modèle accepte de 0 à 8 places incluses. Fais confirmer 8, puis demande 9. Le contrôle de capacité interrompt le second appel avant les écritures. Une nouvelle lecture du dossier doit encore donner 8. Avec 0, la transaction réussit et la valeur enregistrée devient 0.",
          ),
          LessonSection(
            "4. Repérer une copie qui partage ses données",
            "Dans une variante, déclare un second nom en memory à partir du brouillon puis écris 6 par ce nom. Le brouillon passe lui aussi à 6, car une affectation entre ces deux variables en mémoire partage la même structure. Pour obtenir deux essais indépendants, crée deux copies à partir du dossier en storage avant de les modifier.",
            code: "Reservation memory autre = brouillon;\nautre.places = 6;",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le dossier contient 3 places. On le copie en memory dans b, puis on écrit 5 dans b.places et 1 dans lien.places, où lien est une référence storage au dossier. Quel couple (b.places, dossier.places) obtient-on ?",
            ["(1, 1)", "(5, 3)", "(5, 1)"],
            2,
            "La copie en mémoire reçoit 5 et reste indépendante. L’écriture de 1 par la référence storage met à jour le dossier lui-même.",
          ),
          QuizQuestion(
            "Le compilateur refuse demande.places = 0 quand demande est une Reservation calldata. Comment modifier une version provisoire sans toucher au dossier ?",
            [
              "Copier demande dans une Reservation memory puis modifier cette copie.",
              "Déclarer la fonction view puis écrire dans demande.",
              "Faire pointer une variable storage vers dossier et modifier ses places.",
            ],
            0,
            "calldata est en lecture seule. La copie vers memory fournit un objet modifiable pour l’appel. Une référence au dossier ferait porter l’écriture sur l’état persistant.",
          ),
          QuizQuestion(
            "Deux variantes de réservation doivent partir du même dossier et évoluer indépendamment en mémoire. Quelles initialisations choisir pour a et b, tous deux de type Reservation memory ?",
            [
              "a = dossier puis b = a",
              "a = dossier puis b = dossier",
              "b = dossier puis a = b",
            ],
            1,
            "Chaque passage de storage à memory produit ici une nouvelle copie. Dans les deux autres propositions, l’affectation de mémoire à mémoire partage la structure.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et visibilité',
        'public, external, internal et private définissent des chemins d’appel mais ne constituent pas tous une autorisation métier. view et pure contraignent les accès et modifications.',
        'function lire() external view returns (uint256) {\n  return valeur;\n}',
        'Définis l’interface publique minimale et les préconditions de chaque mutation.',
        'private ne rend pas secret le contenu enregistré sur une chaîne publique.',
        documentTopics: [
          "solidity-manual-30d2f44c28cbdc2f1ecd",
          "solidity-manual-ee45459d3f6b92b143fb",
          "solidity-manual-3cbccea9595133ce9085",
        ],
        sections: [
          LessonSection(
            "1. Cartographier les points d’entrée",
            "Déploie Tarif dans une VM locale avec Solidity 0.8.30. Son interface externe, appelée ABI, expose lire, devis et paire. Une fonction public comme devis est également appelable par son nom depuis le contrat. Une fonction external comme lire nécessite un appel externe. Depuis le contrat déjà déployé, this.lire() réalise cet appel.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Tarif {\n    uint256 private valeur = 6;\n    function lire() external view returns (uint256) {\n        return valeur;\n    }\n    function produit(uint256 prix, uint256 n)\n        internal pure returns (uint256)\n    {\n        return prix * n;\n    }\n    function arrhes(uint256 total) private pure returns (uint256) {\n        return total / 2;\n    }\n    function devis(uint256 n) public view returns (uint256) {\n        return arrhes(produit(valeur, n));\n    }\n    function paire() external view returns (uint256) {\n        return devis(2);\n    }\n}",
          ),
          LessonSection(
            "2. Suivre une lecture et deux calculs",
            "Pour devis(3), lis d’abord valeur = 6. produit(6, 3) calcule 18 puis arrhes(18) renvoie 9. devis est view car il lit l’état sans l’écrire. Les deux fonctions de calcul sont pure car leurs paramètres suffisent. Avec zéro place, les deux calculs donnent 0 et lire() donne toujours 6.",
          ),
          LessonSection(
            "3. Essayer l’appel depuis un contrat dérivé",
            "Dans un contrat dérivé, produit est accessible grâce à internal. Ainsi triple(4) donne 12. En revanche, arrhes est private et n’est accessible par son nom que dans Tarif. Ni produit ni arrhes ne figurent dans l’ABI. La visibilité régit les chemins d’appel. Une règle réservant une action à un utilisateur demanderait un contrôle distinct.",
            code:
                "contract Groupe is Tarif {\n    function triple(uint256 prix) external pure returns (uint256) {\n        return produit(prix, 3);\n    }\n}",
          ),
          LessonSection(
            "4. Expliquer deux refus de compilation",
            "Remplace view par pure sur devis. La lecture de valeur contredit la promesse de pure. Rétablis view, puis remplace public par external sur devis. L’appel direct devis(2) de paire devient invalide. Pour conserver ce chemin interne et l’accès depuis l’interface, rétablis public et vérifie que paire() donne 6.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec valeur = 6, devis(n) renvoie la moitié de produit(valeur, n). Que renvoient successivement devis(5) puis lire() ?",
            ["15 puis 6", "30 puis 6", "15 puis 15"],
            0,
            "Le produit vaut 30, les arrhes valent 15 et la fonction view laisse le tarif à 6.",
          ),
          QuizQuestion(
            "Une fonction external view est appelée par son nom, lire(), dans une autre fonction du même contrat. Pourquoi cet appel direct échoue-t-il à la compilation ?",
            [
              "Une fonction view ne peut pas renvoyer un entier.",
              "La variable lue est privée, même dans son propre contrat.",
              "external ne fournit pas de chemin d’appel interne par le nom seul.",
            ],
            2,
            "Une fonction public autorise les deux chemins. Avec external, this.lire() effectue un appel externe à l’instance déployée, ce qui change le mode d’appel.",
          ),
          QuizQuestion(
            "Un calcul de remise ne lit que ses deux arguments. Il doit être réutilisable par les contrats dérivés tout en restant absent de l’ABI externe. Quels qualificatifs conviennent ?",
            ["private pure", "internal pure", "public view"],
            1,
            "internal rend le calcul disponible aux contrats dérivés sans l’exposer à l’extérieur. pure exprime qu’il n’a besoin d’aucune lecture ni écriture de l’état.",
          ),
        ],
      ),
      ProfessionalModule(
        'Mappings et états',
        'Un mapping associe des clés à des valeurs par défaut et ne fournit pas directement une liste de clés. Les états métier demandent transitions et identités explicites.',
        "enum Etat { Absent, Reserve, Annule, Clos }\nmapping(bytes32 => Etat) public etats;",
        'Modélise création, annulation et clôture sans transition répétée incohérente.',
        'Une valeur par défaut peut être confondue avec une entrée réellement initialisée si le modèle ne les distingue pas.',
        documentTopics: [
          "solidity-manual-d313d11005597b337245",
          "solidity-manual-0934c39ab5686d4688db",
          "solidity-manual-2476dd0730e7ac1d5af5",
        ],
        sections: [
          LessonSection(
            "1. Donner un sens à la valeur par défaut",
            "Utilise deux identifiants distincts A et B de type bytes32. Un mapping lu avec une clé jamais écrite donne la valeur par défaut du type associé. Pour cette énumération, c’est le premier membre, Absent, codé 0. Le contrat choisit de ne jamais réutiliser un identifiant annulé ou clos.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Registre {\n    enum Etat { Absent, Reserve, Annule, Clos }\n    mapping(bytes32 => Etat) public etats;\n\n    function creer(bytes32 id) external {\n        require(etats[id] == Etat.Absent, \"deja utilise\");\n        etats[id] = Etat.Reserve;\n    }\n    function annuler(bytes32 id) external {\n        require(etats[id] == Etat.Reserve, \"non reserve\");\n        etats[id] = Etat.Annule;\n    }\n    function clore(bytes32 id) external {\n        require(etats[id] == Etat.Reserve, \"non reserve\");\n        etats[id] = Etat.Clos;\n    }\n}",
          ),
          LessonSection(
            "2. Tracer deux parcours indépendants",
            "Sur une instance locale neuve, lis (etats(A), etats(B)) après chaque transaction. La paire commence à (0, 0). creer(A) donne (1, 0), creer(B) donne (1, 1), annuler(A) donne (2, 1) et clore(B) donne (2, 3). Chaque écriture concerne la clé passée en argument.",
          ),
          LessonSection(
            "3. Vérifier les états terminaux",
            "Essaie clore(A) après son annulation. L’état 2 ne satisfait pas la condition Reserve et l’appel échoue. Une seconde clôture de B échoue aussi. Relis les deux états pour retrouver (2, 3). Sur une clé neuve, même la première annulation doit échouer car il manque la création.",
          ),
          LessonSection(
            "4. Conserver la trace d’une clôture",
            "Réécrire Absent à la place de Clos ferait accepter une nouvelle création de B. Garde l’état terminal pour distinguer la clôture de l’absence. Si l’interface doit afficher les identifiants connus, prévois un index séparé alimenté une seule fois à la création. Le mapping permet de consulter une clé donnée et ne fournit ni liste de clés ni longueur.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Depuis un registre vide, on exécute creer(A), creer(B), clore(A) puis annuler(B). Que renvoient les lectures de A puis de B ?",
            ["Annule puis Clos", "Clos puis Annule", "Clos puis Clos"],
            1,
            "Les deux clés passent d’abord à Reserve. La clôture écrit seulement dans A et l’annulation seulement dans B.",
          ),
          QuizQuestion(
            "Une nouvelle version commence par enum Etat { Reserve, Absent, Annule, Clos }. Pourquoi la lecture d’une clé neuve affiche-t-elle Reserve ?",
            [
              "Le premier membre a la valeur 0, qui est aussi la valeur par défaut du mapping.",
              "Le getter public crée une réservation lors de la première lecture.",
              "Les clés neuves copient l’état de la dernière clé écrite.",
            ],
            0,
            "Une entrée jamais écrite se lit comme un zéro. Pour un nouveau modèle où zéro signifie absence, place Absent au début de l’énumération.",
          ),
          QuizQuestion(
            "Une location ajoute l’état Restitue. Seul un objet précédemment Livré peut être restitué, une seule fois. Quelle condition tester juste avant d’écrire Restitue ?",
            [
              "L’état diffère de Restitue.",
              "L’état diffère de Absent.",
              "L’état vaut exactement Livré.",
            ],
            2,
            "Seule l’égalité avec Livré exclut à la fois les objets absents, encore réservés, annulés et déjà restitués.",
          ),
        ],
      ),
      ProfessionalModule(
        'Autorisations et événements',
        'msg.sender identifie l’appelant immédiat. Les événements facilitent l’observation mais les droits doivent être vérifiés par le contrat pour chaque action.',
        'modifier seulementProprietaire() {\n  require(msg.sender == proprietaire, "acces refuse");\n  _;\n}',
        'Teste chaque rôle, transfert de rôle et appel non autorisé.',
        'Utiliser tx.origin comme règle d’autorisation peut faire confiance au mauvais intermédiaire.',
        documentTopics: [
          "solidity-manual-ae5b06c92aa34588e6d7",
          "solidity-manual-a399b9d385705e81494b",
          "solidity-manual-75d7b2b3af4ee7b0037c",
        ],
        sections: [
          LessonSection(
            "1. Définir qui peut céder le rôle",
            "Sur une VM locale, déploie Gestion depuis le compte A. La variable proprietaire reçoit l’adresse de l’appelant à la création. Tout le monde peut consulter le titulaire. Seul ce titulaire peut céder le rôle. Le modificateur compare msg.sender, l’appelant immédiat, au titulaire actuel. Le symbole _ marque l’endroit où s’exécute le corps de la fonction si le contrôle réussit.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Gestion {\n    address public proprietaire = msg.sender;\n    event Cession(address indexed ancien, address indexed nouveau);\n\n    modifier seulementProprietaire() {\n        require(msg.sender == proprietaire, \"acces refuse\");\n        _;\n    }\n    function ceder(address suivant) external seulementProprietaire {\n        require(suivant != address(0), \"adresse nulle\");\n        require(suivant != proprietaire, \"meme titulaire\");\n        address ancien = proprietaire;\n        proprietaire = suivant;\n        emit Cession(ancien, suivant);\n    }\n}",
          ),
          LessonSection(
            "2. Comparer le journal et l’état",
            "Depuis A, appelle ceder(B) avec B distinct de A et de l’adresse nulle. Sauvegarde d’abord A, remplace le titulaire par B puis émets Cession(A, B). Dans le reçu de la transaction, les deux paramètres indexed permettent de filtrer les cessions par adresse. Relis proprietaire() pour vérifier que le titulaire courant est B.",
          ),
          LessonSection(
            "3. Essayer les valeurs frontières",
            "Depuis B, tente une cession à l’adresse nulle puis à B lui-même. Le projet refuse les deux demandes pour des motifs différents. Le titulaire reste B et aucune nouvelle cession n’est enregistrée. Ces deux choix appartiennent aux règles du contrat.",
          ),
          LessonSection(
            "4. Rejouer la même action avec deux comptes",
            "Après la cession de A à B, fais demander ceder(C) par A puis par B. Le premier appel est refusé par le modificateur et le second produit Cession(B, C). Si le journal indique Cession(C, C), vérifie à quel moment le programme lit l’ancien titulaire. Une lecture après l’affectation retrouve déjà C.",
          ),
        ],
        questions: [
          QuizQuestion(
            "A cède le rôle à B. Dans deux transactions suivantes, A tente de le céder à C, puis B le cède à C. Quelles cessions figurent au journal des trois transactions ?",
            [
              "Cession(A, B) puis Cession(A, C)",
              "Cession(A, B), Cession(A, C) puis Cession(B, C)",
              "Cession(A, B) puis Cession(B, C)",
            ],
            2,
            "Après la première transaction, seul B peut céder le rôle. La tentative de A échoue avant l’écriture et l’émission. La dernière transaction fait bien de C le titulaire.",
          ),
          QuizQuestion(
            "Le titulaire est passé de A à B, mais le journal affiche Cession(B, B). Quelle ligne explique cette erreur si elle suit proprietaire = suivant ?",
            [
              "emit Cession(ancien, suivant); avec ancien sauvegardé avant l’écriture",
              "emit Cession(proprietaire, suivant);",
              "emit Cession(msg.sender, suivant); lors de l’appel direct de A",
            ],
            1,
            "Après la mise à jour, proprietaire et suivant valent tous deux B. Il faut lire et conserver A avant de modifier le titulaire.",
          ),
          QuizQuestion(
            "On ajoute une fonction qui fixe la capacité des réservations. Seul le titulaire courant doit pouvoir l’exécuter. Quel changement respecte les cessions futures ?",
            [
              "Appliquer seulementProprietaire à cette fonction.",
              "Comparer systématiquement l’appelant au compte de déploiement initial.",
              "Émettre un événement avec le nom de l’appelant avant chaque changement.",
            ],
            0,
            "Le modificateur consulte le titulaire actuel à chaque appel. Une adresse initiale figée ignorerait les cessions et un événement seul enregistrerait la demande sans contrôler le droit.",
          ),
        ],
      ),
      ProfessionalModule(
        'Appels externes et réentrance',
        "Un appel externe peut donner lieu à un autre appel du contrat avant le retour du premier. Pour suivre cette réentrance en lecture, vérifie la demande, mets toutes les variables liées en cohérence, puis consulte un témoin local. Un refus doit annuler les changements de l’appel courant.",
        "require(restantes > 0, \"deja clos\");\ntraitees += restantes;\nrestantes = 0;\nrequire(temoin.confirmer(this), \"refus\");",
        "Sur deux instances locales, fais lire les compteurs par un témoin pendant la clôture. Compare acceptation, refus et seconde clôture. Vérifie la conservation des quatre places à chaque étape, sans transfert de fonds.",
        "Une vérification effectuée seulement après le retour du témoin peut manquer un état intermédiaire incohérent. Contrôle aussi la somme des compteurs pendant la lecture du témoin.",
        documentTopics: [
          "solidity-manual-ac0dc41be69b9c29895a",
          "solidity-manual-40cc6226ab8f1c7f5a85",
          "solidity-manual-633d860fb404334cae17",
        ],
        sections: [
          LessonSection(
            "1. Choisir une propriété observable pendant l’appel",
            "Dans cette simulation locale, quatre places passent de restantes à traitees. Leur somme doit toujours valoir 4 aux points d’observation. La clôture réussit seulement si les quatre places sont traitées et si le témoin donne son accord. Le témoin relit les compteurs du même contrat avant que clore ne se termine. C’est un rappel en lecture seule.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Suivi {\n    uint256 public restantes = 4;\n    uint256 public traitees;\n\n    function clore(Temoin temoin) external {\n        require(restantes > 0, \"deja clos\");\n        traitees += restantes;\n        restantes = 0;\n        require(temoin.confirmer(this), \"refus\");\n    }\n}\ncontract Temoin {\n    bool private accord;\n    constructor(bool choix) { accord = choix; }\n    function confirmer(Suivi suivi) external view returns (bool) {\n        uint256 r = suivi.restantes();\n        uint256 t = suivi.traitees();\n        return r == 0 && t == 4 && accord;\n    }\n}",
          ),
          LessonSection(
            "2. Dérouler le chemin accepté",
            "Déploie Suivi et un Temoin avec true. L’appel clore vérifie que restantes est positif. Il ajoute 4 à traitees puis met restantes à 0. Le témoin lit alors (0, 4), renvoie true et la clôture réussit. Les deux écritures précèdent la première interaction extérieure. Vérifie que les lectures après la transaction donnent encore (0, 4).",
          ),
          LessonSection(
            "3. Essayer une seconde clôture",
            "Sur la même instance, appelle encore clore. Cette fois restantes vaut déjà 0. Le premier require refuse l’opération avant toute nouvelle consultation du témoin. Les deux compteurs restent à (0, 4). Distingue ce refus initial du refus tardif qui suit les écritures.",
          ),
          LessonSection(
            "4. Vérifier le retour à l’état initial",
            "Sur un Suivi neuf, utilise un Temoin construit avec false. Il lit (0, 4) mais refuse. Le simple retour de false ne déclenche aucune exception. C’est le require de clore qui annule les deux écritures. Relis (4, 0) après l’échec, puis recommence avec le témoin favorable. L’essai couvre ce dialogue en lecture et ces deux compteurs.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Au premier appel de clore, un témoin lit les compteurs puis renvoie false. Quels couples (restantes, traitees) lit-il pendant l’appel et relit-on après l’échec du require ?",
            ["(0, 4) puis (4, 0)", "(4, 0) puis (0, 4)", "(0, 4) puis (0, 4)"],
            0,
            "Le témoin voit les écritures déjà effectuées dans l’appel courant. Quand le require échoue, ces écritures sont annulées et l’état antérieur redevient observable.",
          ),
          QuizQuestion(
            "La trace d’un témoin montre (4, 4) pour quatre places initiales. Le calcul de traitees a déjà eu lieu. Quelle étape manque avant la consultation ?",
            [
              "Ajouter encore quatre places à traitees.",
              "Mettre restantes à zéro après avoir reporté les quatre places.",
              "Relire le compteur traitees une seconde fois.",
            ],
            1,
            "Le même groupe de quatre est encore compté dans les deux catégories. Termine les deux mises à jour avant de demander au témoin de lire le total.",
          ),
          QuizQuestion(
            "Un atelier déplace 3 objets parmi 8 de la catégorie en attente vers la catégorie finie, initialement vide. Quel état le validateur externe doit-il lire pour approuver ce déplacement précis ?",
            [
              "8 en attente et 3 finis",
              "5 en attente et 0 fini",
              "5 en attente et 3 finis",
            ],
            2,
            "Le retrait et l’ajout portent sur la même quantité. Avec 5 + 3 = 8, le validateur observe à la fois la conservation et l’avancement demandé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Arithmétique et coûts',
        'Les versions modernes vérifient beaucoup de dépassements par défaut mais les conversions et blocs unchecked demandent encore une justification. Les boucles non bornées peuvent rendre une opération inexécutable.',
        "function prix(uint8 unite, uint8 quantite) external pure returns (uint256) {\n    return uint256(unite) * quantite;\n}",
        'Mesure les coûts de différents volumes et remplace une opération globale par des étapes bornées.',
        'Parcourir toutes les réservations dans une transaction peut dépasser la limite de gas.',
        documentTopics: [
          "solidity-manual-22b62b62fab69200459e",
          "solidity-manual-ce6ecdeac105dc56e0cf",
          "solidity-manual-4af6427871eb9e3c2e41",
        ],
        sections: [
          LessonSection(
            "1. Choisir le type du calcul",
            "Un uint8 représente de 0 à 255. Pour deux paramètres uint8 valant 20 et 12, le produit 240 tient dans ce type. Avec 20 et 13, le produit 260 le dépasse. En Solidity 0.8.30, la multiplication vérifiée de deux uint8 échoue alors. Convertir le premier opérande en uint256 avant le produit permet de calculer 260. Le maximum est ici 255 × 255 = 65 025.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Lots {\n    uint256[10] private couts = [uint256(2), 4, 6, 8, 10, 12, 14, 16, 18, 20];\n    uint256 public curseur;\n    uint256 public total;\n\n    function prix(uint8 unite, uint8 quantite) external pure returns (uint256) {\n        return uint256(unite) * quantite;\n    }\n    function traiter(uint256 taille) external {\n        require(taille > 0 && taille <= 4, \"taille\");\n        uint256 fin = curseur + taille;\n        if (fin > couts.length) fin = couts.length;\n        while (curseur < fin) {\n            total += couts[curseur];\n            curseur++;\n        }\n    }\n}",
          ),
          LessonSection(
            "2. Comparer dépassement et conversion",
            "Pour une variable uint8 x valant 255, x += 1 échoue en mode vérifié. La même opération dans unchecked donne 0 par calcul modulo 256. Une conversion explicite vers un type plus petit coupe aussi des bits. Si une variable uint256 vaut 260, sa conversion en uint8 donne 4. Pour refuser cette perte, teste la borne 255 avant la conversion.",
          ),
          LessonSection(
            "3. Découper dix coûts en trois lots",
            "Le curseur désigne le premier coût restant. Chaque appel traite les indices du curseur inclus jusqu’à fin exclue. Trois appels traiter(4) couvrent les indices 0 à 3, 4 à 7 puis 8 et 9. Relis les couples (curseur, total) successifs (4, 20), (8, 72), (10, 110). Un appel supplémentaire valide ne parcourt aucun indice.",
          ),
          LessonSection(
            "4. Mesurer le coût à état initial égal",
            "Essaie traiter(0) et traiter(5). Les deux échouent avant la boucle et conservent le curseur. Sur des instances locales neuves, compare ensuite les unités de gas consommées par traiter(1), traiter(2) et traiter(4) dans les reçus. Fixe la version EVM et les options d’optimisation. Compare aussi le dernier lot partiel de deux éléments. Les écritures initiales et les mises à jour peuvent coûter différemment.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans Lots, le curseur vaut 8 et le total vaut 72. Les deux derniers coûts sont 18 et 20. Après traiter(4), que lit-on ?",
            ["(12, 110)", "(10, 110)", "(8, 72) après un dépassement d’indice"],
            1,
            "La fin calculée à 12 est ramenée à 10. Seuls les indices 8 et 9 sont lus, donc le total devient 72 + 18 + 20 = 110.",
          ),
          QuizQuestion(
            "Deux paramètres uint8 valent 30 et 9. Pourquoi return uint256(a * b) échoue-t-il en arithmétique vérifiée ?",
            [
              "La conversion de 270 vers uint256 perd le bit de poids fort.",
              "Le type de retour doit aussi être uint8.",
              "Le produit de 270 est évalué en uint8 avant la conversion.",
            ],
            2,
            "La conversion extérieure intervient après la multiplication. Avec uint256(a) * b, l’opération s’effectue dans le type élargi et peut représenter 270.",
          ),
          QuizQuestion(
            "Une autre liste fixe contient 23 éléments. Chaque appel traite au plus 5 éléments sans chevauchement, en prenant toujours le maximum possible. Combien d’appels utiles faut-il et quelle est la taille du dernier lot ?",
            [
              "5 appels, dernier lot de 3",
              "4 appels, dernier lot de 3",
              "5 appels, dernier lot de 5",
            ],
            0,
            "Quatre lots complets couvrent 20 éléments. Le cinquième traite les indices 20, 21 et 22 puis place le curseur à 23.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et propriétés',
        'Les tests de propriétés examinent des invariants sur de nombreuses séquences. Les refus et interactions extérieures doivent être vérifiés au même titre que le chemin heureux.',
        "assert(c.reserve() + c.avoir() == c.fonds());\nassert(c.fonds() + c.sorties() == c.depots());",
        'Écris tests unitaires, fuzzing et invariants de conservation sur une chaîne locale.',
        'Quelques appels réussis ne couvrent pas les séquences qui cassent un invariant.',
        documentTopics: [
          "solidity-manual-2228d5676ab7ea22c3fa",
          "solidity-manual-67225bfd9639c7723ab0",
          "solidity-manual-0dd1c2201737d57c7805",
          "https://www.getfoundry.sh/forge/testing#fuzz-testing",
          "https://www.getfoundry.sh/guides/invariant-testing#invariant-testing",
        ],
        sections: [
          LessonSection(
            "1. Définir deux égalités de conservation",
            "Modélise des unités fictives dans un registre commun. Un dépôt augmente les fonds et la part réservée. Une annulation transforme une réservation en avoir. Un retrait consomme cet avoir et diminue les fonds. Ici, aucune unité ne vient d’une autre source. À la fin de chaque opération, réserve + avoir = fonds et fonds + sorties = dépôts cumulés. Place les deux blocs de code de cette leçon dans le même fichier test/Caisse.t.sol d’un projet Forge local.",
            code:
                "// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\ncontract Caisse {\n    uint256 public reserve;\n    uint256 public avoir;\n    uint256 public fonds;\n    uint256 public depots;\n    uint256 public sorties;\n\n    function deposer(uint64 n) external {\n        require(n > 0, \"depot nul\");\n        reserve += n; fonds += n; depots += n;\n    }\n    function annuler(uint64 n) external {\n        require(n > 0 && n <= reserve, \"reserve\");\n        reserve -= n; avoir += n;\n    }\n    function retirer(uint64 n) external {\n        require(n > 0 && n <= avoir, \"avoir\");\n        avoir -= n; fonds -= n; sorties += n;\n    }\n}",
          ),
          LessonSection(
            "2. Tester une suite courte et le premier refus",
            "Sur une caisse vide, dépose 9, annule 4 puis retire 4. Le triplet (réserve, avoir, fonds) passe par (9, 0, 9), (5, 4, 9) et (5, 0, 5). Un nouveau retrait de 1 doit échouer pour le motif avoir. Le test unitaire compare ce motif et relit les compteurs après l’échec. Il échoue si le retrait aboutit.",
            code:
                "contract CaisseTest {\n    Caisse c;\n    function setUp() public { c = new Caisse(); }\n\n    function test_RetraitRepete() public {\n        c.deposer(9); c.annuler(4); c.retirer(4);\n        try c.retirer(1) { revert(\"retrait accepte\"); }\n        catch Error(string memory motif) {\n            assert(keccak256(bytes(motif)) == keccak256(\"avoir\"));\n        }\n        assert(c.reserve() == 5 && c.avoir() == 0 && c.fonds() == 5);\n        assert(c.depots() == 9 && c.sorties() == 4);\n    }\n    function testFuzz_Cycle(uint32 graine) public {\n        uint64 n = uint64(graine) + 1;\n        c.deposer(n); c.annuler(n); c.retirer(n);\n        assert(c.fonds() == 0 && c.avoir() == 0 && c.reserve() == 0);\n        assert(c.depots() == n && c.sorties() == n);\n    }\n    function invariant_Conservation() public view {\n        assert(c.reserve() + c.avoir() == c.fonds());\n        assert(c.fonds() + c.sorties() == c.depots());\n    }\n}",
          ),
          LessonSection(
            "3. Faire varier les montants et l’ordre des appels",
            "Lance forge test --fuzz-seed 0x1234 avec le compilateur 0.8.30. Le test paramétré répète le même cycle pour plusieurs montants. L’élargissement en uint64 avant l’ajout de 1 permet de tester de 1 à 4 294 967 296 unités. Le test d’invariant varie aussi l’ordre des appels et contrôle les deux égalités après chaque étape. Examine combien de dépôts, d’annulations et de retraits ont effectivement réussi.",
          ),
          LessonSection(
            "4. Isoler une première divergence",
            "Suppose qu’une annulation de 4 après un dépôt de 9 donne (9, 4, 9). On lit 13 unités de droits pour 9 détenues. Le premier invariant échoue dès l’annulation tandis que le second reste vrai. Conserve la suite minimale, les paramètres, la graine et les versions. Rejoue-la en test unitaire après correction. Une campagne finie couvre les traces explorées.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Une caisse vide reçoit 12 unités. On en annule 5 puis on en retire 3. Quel triplet (réserve, avoir, fonds) obtient-on ?",
            ["(7, 5, 9)", "(7, 2, 9)", "(4, 2, 9)"],
            1,
            "L’annulation déplace 5 unités de la réserve vers l’avoir. Le retrait consomme 3 de ces 5 unités. La somme 7 + 2 vaut bien les 9 unités encore détenues.",
          ),
          QuizQuestion(
            "Un rapport indique 500 appels générés dont 500 retraits refusés sur une caisse vide. L’invariant est satisfait. Quelle observation manque pour étayer la conservation lors d’un retrait réussi ?",
            [
              "Le coût du déploiement de la caisse.",
              "Le résultat de 500 retraits supplémentaires sans avoir.",
              "Une séquence dépôt, annulation puis retrait accepté avec lecture des compteurs.",
            ],
            2,
            "Les 500 refus conservent l’état initial. Il faut atteindre un avoir positif et observer sa consommation ainsi que la baisse des fonds et la hausse des sorties.",
          ),
          QuizQuestion(
            "Le modèle autorise désormais un don de 2 unités qui augmente les fonds sans créer d’avoir ni de réservation. Les dons restent dans la caisse. Quelle égalité remplace réserve + avoir = fonds ?",
            [
              "réserve + avoir + dons cumulés = fonds",
              "réserve + avoir = fonds + dons cumulés",
              "réserve + avoir + sorties = fonds",
            ],
            0,
            "Le don ajoute un excédent aux fonds détenus. Avec 5 unités réservées, aucun avoir et 2 de don, on détient 7. Il faut également ajouter les dons aux entrées dans la seconde égalité.",
          ),
        ],
      ),
      ProfessionalModule(
        'Évolution et dépendances',
        'Le bytecode déjà déployé ne se réécrit pas en changeant le fichier source. Un proxy garde son adresse et son stockage mais délègue son comportement à une implémentation remplaçable : la compatibilité des slots, l’initialisation et le pouvoir d’administration deviennent des obligations explicites.',
        r'''// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

// LABORATOIRE LOCAL UNIQUEMENT. Jamais deployable tel quel en production.
contract EducationalProxy {
    // Un immutable est dans le bytecode, pas dans les slots de la logique.
    address public immutable admin;
    // ERC-1967 : uint256(keccak256("eip1967.proxy.implementation")) - 1.
    bytes32 private constant IMPLEMENTATION_SLOT =
        0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
    event Upgraded(address indexed implementation);

    constructor(address first, address owner_, uint256 left_, uint256 right_) {
        admin = msg.sender;
        _install(first);
        // Initialisation atomique DANS le stockage du proxy.
        (bool ok, bytes memory data) = first.delegatecall(
            abi.encodeCall(CounterV1.initialize, (owner_, left_, right_))
        );
        if (!ok) assembly { revert(add(data, 32), mload(data)) }
    }

    function implementation() public view returns (address target) {
        bytes32 slot = IMPLEMENTATION_SLOT;
        assembly { target := sload(slot) }
    }

    function upgradeTo(address next) external {
        require(msg.sender == admin, "ADMIN_ONLY");
        _install(next);
    }

    function _install(address next) private {
        require(next != address(this) && next.code.length != 0, "BAD_TARGET");
        bytes32 slot = IMPLEMENTATION_SLOT;
        assembly { sstore(slot, next) }
        emit Upgraded(next);
    }

    fallback() external {
        address target = implementation();
        // Copie calldata, execute le code cible, propage resultat OU revert.
        // Ce bloc termine l'appel ; aucune reprise du code Solidity ensuite.
        assembly {
            calldatacopy(0, 0, calldatasize())
            let ok := delegatecall(gas(), target, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch ok
            case 0 { revert(0, returndatasize()) }
            default { return(0, returndatasize()) }
        }
    }
}

contract CounterV1 {
    uint256 public left;       // slot 0
    uint256 public right;      // slot 1
    address public owner;     // slot 2, offset 0
    bool public initialized;  // slot 2, offset 20 (packing)

    // Verrouille seulement l'implementation, jamais le stockage du proxy.
    constructor() { initialized = true; }

    function initialize(address owner_, uint256 left_, uint256 right_) external {
        require(!initialized, "ALREADY_INITIALIZED");
        require(owner_ != address(0), "ZERO_OWNER");
        initialized = true;
        owner = owner_;
        left = left_;
        right = right_;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "OWNER_ONLY");
        _;
    }

    function setPair(uint256 left_, uint256 right_) external onlyOwner {
        left = left_;
        right = right_;
    }

    function context() external view returns (address self, address sender) {
        return (address(this), msg.sender);
    }

    function writeThenRevert() external onlyOwner {
        left = 999;
        revert("LAB_REVERT");
    }
}

contract CounterV2 is CounterV1 {
    uint256 public bonus; // slot 3 : ajout apres TOUS les champs de V1

    function setBonus(uint256 value) external onlyOwner { bonus = value; }
}

// VOLONTAIREMENT INCOMPATIBLE : memes types, deux positions inversees.
contract CounterBadLayout {
    uint256 public right;     // slot 0 : lit l'ancien left
    uint256 public left;      // slot 1 : lit l'ancien right
    address public owner;
    bool public initialized;
}
''',
        'Dans une VM locale uniquement, compile UpgradeLab.sol avec Solidity 0.8.30, cible Cancun et optimiseur désactivé. Sépare administrateur A et propriétaire B. Initialise un proxy avec 11 et 22, fais écrire 31 et 47 par B, refuse une seconde initialisation et un upgrade par B, puis installe V2 par A et attends 31, 47 et bonus = 0. Fais fixer bonus à 5 par B. Sur cet état de test, installe CounterBadLayout, observe left = 47 et right = 31 sans écrire, puis restaure V2. Vérifie aussi writeThenRevert, le contexte de l’implémentation directe et un nouveau proxy initialisé à 3 et 4. Livre les reçus, valeurs et slots avant/après, la distinction entre rôles, et une comparaison argumentée entre redéploiement avec migration et proxy. Ne déploie jamais ce proxy éducatif tel quel en production.',
        'Une cible contenant du bytecode peut être incompatible ou malveillante. Permuter deux champs réinterprète les slots existants ; l’upgrade ne déplace pas les valeurs, ne lance pas le constructeur de V2 et ne prouve aucune sûreté de migration.',
        documentTopics: [
          'https://docs.soliditylang.org/en/v0.8.30/introduction-to-smart-contracts.html#delegatecall-and-libraries',
          'https://docs.soliditylang.org/en/v0.8.30/internals/layout_in_storage.html',
          'https://docs.soliditylang.org/en/v0.8.30/contracts.html#creating-contracts',
          'https://eips.ethereum.org/EIPS/eip-1967',
        ],
        sections: [
          LessonSection(
            'Préalables : contrat, appel et données',
            'Reprends uint256, address, bool, require, fonctions external/view et msg.sender. uint256 occupe ici 32 octets ; public génère un lecteur. Une ABI décrit comment encoder les appels et décoder leurs résultats. Le sélecteur de fonction occupe les quatre premiers octets de calldata. fallback reçoit les appels qui ne correspondent à aucune fonction déclarée du proxy. Dans Remix, utiliser l’ABI CounterV1 avec At Address et l’adresse du proxy crée une interface vers cette adresse ; cela ne déploie pas un autre CounterV1. CounterV2 is CounterV1 hérite du code et des champs de V1 ; un modifier onlyOwner contrôle l’appel avant le corps marqué par _;.',
          ),
          LessonSection(
            'Redéploiement, immutabilité et confiance',
            'Compiler une nouvelle source produit un nouveau bytecode ; cela ne remplace pas celui d’une adresse existante. Redéployer crée une autre adresse et un stockage distinct : les clients doivent changer de cible et une éventuelle migration doit être conçue, autorisée et vérifiée. Un upgrade du proxy change seulement son adresse d’implémentation dans un slot réservé. Le bytecode du proxy, celui de V1 et celui de V2 restent identiques ; les prochains appels au proxy utilisent le nouveau code sur les anciennes données. L’administrateur peut ainsi changer les règles après le déploiement : les utilisateurs font confiance à cette autorité et aux futures implémentations.',
          ),
          LessonSection(
            'delegatecall : code cible et contexte du proxy',
            'Un appel ordinaire à V1 exécute son code à l’adresse de V1 dans son propre stockage. Le delegatecall du proxy emprunte le code de V1 mais conserve l’adresse, le stockage et le solde du proxy ; msg.sender et msg.value gardent les valeurs reçues par le proxy. Si B appelle directement le proxy, context renvoie donc l’adresse du proxy et B. Si un autre contrat appelle le proxy, msg.sender reste ce contrat, pas nécessairement l’utilisateur initial ; ce mécanisme ne justifie jamais une autorisation par tx.origin. L’implémentation directe reste un autre contexte : context y renvoie V1 et l’appelant. Aucun Ether n’est requis ici ; le proxy de ce laboratoire n’a pas de fonction payable.',
          ),
          LessonSection(
            'Slots : ce que lit réellement chaque version',
            'Un slot de stockage contient 32 octets et appartient à une adresse. Dans ce code sans disposition personnalisée, left est au slot 0 et right au slot 1. owner occupe les 20 octets de poids faible du slot 2 et initialized est compacté au décalage 20 du même slot. V2 conserve tous ces emplacements par héritage et ajoute bonus au slot 3. Les constantes et immutables ne prennent pas ces slots : admin est inscrit dans le bytecode du proxy. Le pointeur d’implémentation est lu et écrit au slot ERC-1967 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, calculé comme uint256(keccak256("eip1967.proxy.implementation")) - 1. Il ne chevauche pas les slots 0 à 3 de la logique. Ce choix évite les collisions ordinaires, mais une logique déléguée malveillante ou une disposition personnalisée peut viser explicitement ce slot. Consulte la sortie storageLayout du compilateur ; les structures, mappings et tableaux demandent des règles supplémentaires. CounterBadLayout inverse les déclarations : son lecteur right lit l’ancien left au slot 0, et left lit l’ancien right au slot 1. Les octets stockés n’ont pas bougé.',
          ),
          LessonSection(
            'Constructeurs, initialisation unique et migration',
            'Le constructeur de CounterV1 exécute initialized = true uniquement dans l’implémentation créée : ses nombres et son owner restent zéro. Il verrouille donc initialize sur cette adresse directe. Le stockage neuf du proxy contient au contraire false. Le constructeur du proxy installe V1 puis appelle initialize par delegatecall dans la même transaction : le proxy obtient owner, left, right et son verrou une seule fois. Un owner nul provoque un revert et annule la création entière. Il n’existe ainsi pas d’intervalle entre création et initialisation où un tiers pourrait choisir le propriétaire. Un nouvel appel initialize via le proxy échoue, même après V2. Installer V2 n’exécute ni son constructeur ni initialize ; bonus reste d’abord zéro et setBonus est une mutation réservée au propriétaire. Pour une vraie migration, préciser les nouveaux invariants, l’autorité, une version d’initialisation, l’atomicité et le traitement d’un échec ; upgradeTo seul n’offre aucun de ces mécanismes.',
          ),
          LessonSection(
            'Lire le routage et contrôler les autorités',
            'Le constructeur fixe admin à son appelant ; il reçoit séparément owner_. upgradeTo vérifie msg.sender == admin. setPair et setBonus vérifient msg.sender == owner grâce au contexte conservé. B peut donc gérer les valeurs sans pouvoir changer l’implémentation, et A n’est pas automatiquement propriétaire métier. _install refuse une adresse sans code et le proxy lui-même, puis sstore écrit le pointeur et Upgraded journalise le changement. Ces contrôles ne valident ni la disposition ni la logique de la cible. assembly expose ici des opérations EVM : sload lit un slot, calldatacopy copie l’entrée, delegatecall exécute le code cible, returndatacopy copie sa sortie et switch distingue succès/échec. return renvoie les octets ; revert renvoie les mêmes octets d’erreur en annulant les écritures. Le constructeur utilise add(data, 32) et mload(data) pour transmettre le contenu et la longueur du bytes memory renvoyé. writeThenRevert écrit provisoirement 999 puis échoue : le lecteur doit retrouver la valeur précédente. Le revert conserve l’état du contrat, tandis que l’expéditeur d’une transaction consomme tout de même gas et nonce.',
          ),
          LessonSection(
            'Démarche locale guidée et résultats attendus',
            'Crée un seul fichier UpgradeLab.sol contenant tout l’exemple. Choisis le compilateur exact 0.8.30, EVM Cancun, optimiseur désactivé et uniquement une VM locale. Dans Remix VM, déploie CounterV1, CounterV2 et CounterBadLayout ; relève leurs adresses. Depuis le compte A, déploie EducationalProxy(V1, B, 11, 22), où B est un second compte local. Avec l’ABI CounterV1 à l’adresse du proxy, lis 11, 22, B et true ; à l’adresse V1, lis 0, 0, zéro et true. initialize doit échouer sur les deux adresses. Passe au compte B pour setPair(31, 47), puis pour essayer upgradeTo(V2) avec l’ABI du proxy : attends ADMIN_ONLY et les mêmes valeurs. Reviens à A pour cet upgrade ; utilise ensuite l’ABI CounterV2 au même proxy : attends 31, 47 et bonus = 0. B peut fixer bonus à 5 et provoquer LAB_REVERT sans conserver 999. Depuis A, installe CounterBadLayout et utilise son ABI au proxy : attends left = 47, right = 31. Observe seulement, puis restaure V2 avant toute écriture. Un second proxy avec V2, B, 3, 4 doit garder son propre état. Pour chaque transaction, relève statut, données d’erreur et événements ; une lecture seule ne produit pas un reçu de transaction. Le harness Node/EthereumJS du dossier d’accompagnement exécute ces observations sans RPC et conserve aussi les mots des slots.',
          ),
          LessonSection(
            'Limites, dépendances et sources datées',
            'Proxy éducatif, jamais déployable tel quel en production. admin ne peut pas être remplacé ; aucune temporisation, multisignature, validation automatique de compatibilité, migration atomique ni protection générale contre les collisions de sélecteurs n’est fournie. Deux noms de fonction différents peuvent avoir le même sélecteur de quatre octets ; les méthodes publiques du proxy peuvent donc masquer celles d’une implémentation. Une logique déléguée peut écrire dans tout le stockage du proxy. Le retour à V2 n’est observé ici qu’après des lectures sous la mauvaise disposition ; des écritures auraient pu corrompre les données. Les essais déterministes locaux ne constituent ni fuzzing ni audit. Version pédagogique figée : solc 0.8.30, Cancun, EthereumJS VM/EVM 10.1.3 et ethers 6.16.0 ; aucune dépendance Solidity externe, fonds réel ou chaîne publique. Pragma n’installe pas le compilateur. Sources officielles consultées le 11 décembre 2026 : https://docs.soliditylang.org/en/v0.8.30/introduction-to-smart-contracts.html#delegatecall-and-libraries ; https://docs.soliditylang.org/en/v0.8.30/internals/layout_in_storage.html ; https://docs.soliditylang.org/en/v0.8.30/contracts.html#creating-contracts ; https://eips.ethereum.org/EIPS/eip-1967. Les pages Solidity proviennent du dépôt sous GPL-3.0 et leurs exemples gardent leur SPDX ; cette leçon reformule les faits et son laboratoire original est sous MIT. ERC-1967 est sous CC0-1.0. La version figée sert à reproduire l’exercice ; elle ne prétend pas être la dernière version de production.',
          ),
        ],
        questions: [
          QuizQuestion(
            'B appelle context à travers le proxy qui délègue à V1. Que renvoie la logique ?',
            [
              'L’adresse V1 et le proxy comme msg.sender',
              'L’adresse du proxy et B comme msg.sender',
              'L’adresse V1 et A, car A a déployé le proxy',
            ],
            1,
            'delegatecall emprunte seulement le code cible. Il conserve l’adresse et le stockage du proxy ainsi que msg.sender reçu par celui-ci. Un appel direct à V1 utiliserait l’adresse et le stockage de V1.',
          ),
          QuizQuestion(
            'V1 a stocké left = 31 au slot 0 et right = 47 au slot 1. Après installation de CounterBadLayout sans écriture, que lit-on ?',
            [
              'left = 31 et right = 47, car les noms sont conservés',
              'left = 0 et right = 0, car le constructeur est rejoué',
              'left = 47 et right = 31, car le nouveau code lit les slots dans l’ordre inverse',
            ],
            2,
            'L’upgrade change le code consulté, pas les mots stockés. Les nouvelles déclarations réinterprètent les positions existantes ; ni le nom du champ ni un constructeur ne migrent les données.',
          ),
        ],
      ),
      ProfessionalModule(
        'Livraison et revue de contrat',
        'Le livrable comprend compilateur, paramètres, dépendances, bytecode, procédure locale et limites. Une revue indépendante des invariants reste distincte des tests automatiques.',
        "solc --version\nsolc --standard-json < entree.json > sortie.json",
        "Prépare un dossier reproductible pour une compilation et deux déploiements locaux. Relie chaque propriété à un essai, à son résultat et à une limite. Fais relire les hypothèses et les questions ouvertes.",
        'Une analyse automatique sans alerte ne constitue pas une preuve de sûreté pour des actifs réels.',
        documentTopics: [
          "solidity-manual-1a006721605f4ab92a13",
          "solidity-manual-138a3536ae707cd2c7a5",
          "solidity-manual-bcd71e858709ed9fbe34",
          "solidity-manual-6cb27329354fe7c36cf5",
          "solidity-manual-ce321b5d52edffd32e69",
        ],
        sections: [
          LessonSection(
            "1. Préparer une compilation reproductible",
            "Dans un terminal qui accepte les redirections de l’exemple, enregistre ce JSON sous entree.json. Il contient le fichier complet, son nom et les réglages. Utilise solc 0.8.30 et relève la version complète avec le numéro de révision. L’optimiseur est activé avec runs = 200 et la cible EVM est Cancun. Ce contrat ne dépend d’aucune bibliothèque. Pour un projet avec imports, conserve aussi leurs chemins, leurs versions et leur contenu exact.",
            code:
                "{\n  \"language\": \"Solidity\",\n  \"sources\": {\n    \"Quota.sol\": {\n      \"content\": \"// SPDX-License-Identifier: MIT\\npragma solidity 0.8.30; contract Quota { uint256 public places; constructor(uint256 n) { require(n > 0); places = n; } }\"\n    }\n  },\n  \"settings\": {\n    \"evmVersion\": \"cancun\",\n    \"optimizer\": {\"enabled\": true, \"runs\": 200},\n    \"outputSelection\": {\"*\": {\"*\": [\"abi\", \"metadata\", \"evm.bytecode.object\", \"evm.deployedBytecode.object\"]}}\n  }\n}",
          ),
          LessonSection(
            "2. Examiner les diagnostics et les fichiers produits",
            "Lis chaque entrée de errors si cette liste existe dans sortie.json. Une seule entrée de gravité error bloque la livraison, même si le processus termine avec le code 0. Examine et consigne aussi les avertissements. Sous contracts puis Quota.sol puis Quota, archive l’ABI, les métadonnées, le code de création (evm.bytecode.object) et le code d’exécution (evm.deployedBytecode.object).",
          ),
          LessonSection(
            "3. Séparer code et état initial",
            "Dans une VM locale compatible, déploie deux instances à partir de la même compilation avec les arguments 1 puis 6. Le constructeur écrit dans le stockage de chaque instance. Le code d’exécution est le même pour les deux et les lectures de places() donnent 1 et 6. Teste aussi 0, juste sous la borne admise. Le constructeur refuse la création. Conserve les arguments et le résultat de chaque tentative.",
          ),
          LessonSection(
            "4. Expliquer un écart de reproduction",
            "Recompile une fois à entrée identique puis ajoute un espace dans le texte de Quota.sol. Avec les métadonnées par défaut, l’empreinte du source change et peut modifier les octets du code alors que places() lit toujours 6 pour le même argument. Compare les sources exactes et les réglages avant de conclure. Fournis au relecteur les résultats, les problèmes connus du compilateur examinés et la question ouverte du plafond de places. Le constructeur contrôle seulement la borne basse.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux instances du même Quota, compilées ensemble, reçoivent respectivement 3 et 8 à la construction. Qu’observe-t-on en comparant leur code d’exécution et leurs lectures de places() ?",
            [
              "Même code, lectures 3 et 8.",
              "Même code, lectures 8 et 8.",
              "Codes nécessairement différents, lectures 3 et 8.",
            ],
            0,
            "Le constructeur initialise une variable de stockage ordinaire. Chaque instance conserve sa propre valeur, tandis que les instructions du getter restent identiques.",
          ),
          QuizQuestion(
            "solc --standard-json termine avec le code 0 et le JSON contient un avertissement ainsi qu’un diagnostic de gravité error. Pourquoi manque-t-il un livrable exploitable ?",
            [
              "Le code 0 signifie qu’il faut lire les diagnostics uniquement sur la sortie d’erreur.",
              "Le compilateur a simplement omis les arguments du constructeur dans l’ABI.",
              "La compilation a signalé une erreur dans le JSON malgré le code de sortie nul.",
            ],
            2,
            "L’interface JSON standard rapporte les erreurs dans le document de sortie. Il faut corriger le diagnostic, recompiler et vérifier la présence des objets demandés.",
          ),
          QuizQuestion(
            "Une équipe reprend un contrat avec deux bibliothèques importées. Quelles pièces permettent de reproduire la compilation puis de vérifier séparément l’état initial ?",
            [
              "L’ABI finale et le nombre de tests réussis.",
              "Les sources et imports exacts, la version complète de solc, les réglages, les objets produits, les arguments du constructeur et les lectures attendues.",
              "Le seul pragma et le nom des bibliothèques sans leur version.",
            ],
            1,
            "Les entrées exactes déterminent la compilation à comparer. Les arguments et les lectures attendues permettent ensuite de vérifier l’initialisation des instances locales.",
          ),
        ],
      ),
    ],
  ),
  'arduino': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Arduino Uno R3, cœur Arduino AVR Boards dont la version est consignée, '
        'Arduino IDE 2 et moniteur série ; les premiers pas reprennent fonctions, '
        'variables, booléens et conditions du C++ sans autre cours préalable. '
        'Un sketch va dans un dossier portant son nom avec un fichier .ino de '
        'même nom. Verify compile ; Upload transfère seulement si une carte et '
        'un port sont disponibles. La simulation et les tests de logique hôte '
        'restent distincts des mesures électriques du montage Uno R3.',
    reference: 'https://docs.arduino.cc/learn/',
    project: 'Station de mesure et commande basse tension',
    requirements: [
      'Documenter câblage, unités, broches et limites de la carte.',
      'Lire des capteurs et commander des sorties avec états explicites.',
      'Gérer rebond, délais, capteur absent et reprise.',
      'Livrer simulateur ou montage vérifié, mesures et procédure de diagnostic.',
    ],
    modules: [
      ProfessionalModule(
        'Carte et cycle du programme',
        'setup prépare le système et loop répète la logique. La carte choisie définit mémoire, broches et niveaux ; les hypothèses matérielles doivent être explicites.',
        'const unsigned long intervalle = 500UL;\nunsigned long precedent = 0UL;\nbool allumee = false;\nvoid setup() {\n  pinMode(LED_BUILTIN, OUTPUT);\n}\nvoid loop() {\n  const unsigned long maintenant = millis();\n  if (maintenant - precedent >= intervalle) {\n    precedent = maintenant;\n    allumee = !allumee;\n    digitalWrite(LED_BUILTIN, allumee ? HIGH : LOW);\n  }\n}',
        'Compile ce sketch complet pour Uno R3. Prédis les états aux instants 0, 499, 500 et 1000 ms puis compare en simulation ou sur la LED intégrée. Modifie seulement intervalle à 1000UL ; garde les versions, les observations et la méthode de mesure.',
        'Choisir une autre carte sans vérifier broches et tension peut invalider le montage.',
        documentTopics: [
          'arduino-manual-dc95bf66fde8cf2179ff',
          'arduino-manual-b7553b95f1d5072a5d73',
          'arduino-manual-ee03d451956da0fbff96',
        ],
        sections: [
          LessonSection(
            'Les constructions C++ utiles, reprises ici',
            'Une variable nomme une valeur typée. unsigned long est le type '
                'non signé renvoyé par millis ; UL donne ce type à la constante '
                '500UL. const interdit la réaffectation de cette valeur. bool '
                'contient true ou false et ! inverse ce booléen. void indique '
                'qu’une fonction ne renvoie pas de résultat. setup prépare la '
                'broche une fois puis l’environnement rappelle loop ; ne rappelle '
                'pas loop depuis son propre corps. = affecte une valeur, >= compare '
                'et if exécute son bloc seulement si la comparaison est vraie. '
                'Les accolades regroupent les instructions ; le point-virgule '
                'termine les instructions simples. Le ternaire condition ? A : B '
                'choisit HIGH ou LOW selon allumee.',
          ),
          LessonSection(
            'Temps, état et résultat attendu',
            'precedent et allumee, déclarés hors des fonctions, gardent leur '
                'valeur entre les appels de loop. maintenant est une valeur locale '
                'recalculée à chaque passage. La différence non signée mesure '
                'l’intervalle écoulé, y compris un retour du compteur à zéro si '
                'l’observation reste suffisamment fréquente pour ne pas perdre '
                'un tour complet. Dans le modèle avec passages à 0, 499, 500 '
                'et 1000 ms, la sortie reste basse jusqu’au passage à 500, devient '
                'haute puis basse. La boucle n’attend pas sur place. Un retard '
                'd’ordonnancement décale l’observation ; cette logique ne garantit '
                'pas une horloge physique exacte.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi allumee est-elle déclarée hors de loop ?',
            [
              'Pour recommencer à false à chaque passage',
              'Pour garder son état entre les passages de loop',
              'Pour rendre la LED analogique',
            ],
            1,
            'L’état du clignotement doit survivre à chaque appel. Une variable locale réinitialisée à false empêcherait cette alternance.',
          ),
          QuizQuestion(
            'Avec precedent = 0UL et intervalle = 500UL, que se passe-t-il à 499 ms ?',
            [
              'La condition est fausse et loop peut terminer immédiatement',
              'delay attend obligatoirement une milliseconde',
              'Le compteur millis revient à zéro',
            ],
            0,
            '499 - 0 est inférieur à 500. Aucune attente bloquante n’est demandée et la LED conserve son état.',
          ),
        ],
      ),
      ProfessionalModule(
        'Entrées et sorties numériques',
        "Sur l’Uno R3 simulée, le tirage interne fixe le niveau de repos à HIGH. Le bouton virtuel ramène l’entrée à LOW quand on appuie. Le programme traduit ce niveau en une information facile à lire, presse.",
        "void setup() {\n  pinMode(2, INPUT_PULLUP);\n  pinMode(LED_BUILTIN, OUTPUT);\n}\n\nvoid loop() {\n  int niveau = digitalRead(2);\n  bool presse = (niveau == LOW);\n  digitalWrite(LED_BUILTIN, presse ? HIGH : LOW);\n}",
        "Dans Wokwi, dessine le bouton virtuel entre D2 et GND sur l’Uno R3. Désactive le rebond pour cet essai. Relève le niveau lu, presse et le voyant L au repos, pendant deux lectures en appui puis au relâchement.",
        "Sans tirage ni autre source de niveau, une entrée ouverte flotte. Une suite de HIGH observée par hasard ne prouve pas que le repos est défini.",
        documentTopics: [
          "arduino-manual-c34e63d6e06451fdbf02",
          "arduino-manual-659caf1225b034e2b88e",
          "https://docs.wokwi.com/parts/wokwi-pushbutton",
          "arduino-manual-0682d97f26fe30dcbd5e",
        ],
        sections: [
          LessonSection(
            "1. Suivre le niveau de D2",
            "Dans le simulateur Wokwi, prends deux contacts distincts du bouton, 1 et 2, avec l’attribut bounce réglé à 0. Au démarrage, setup active la résistance de tirage par INPUT_PULLUP. Le bouton ouvert laisse D2 à HIGH. Quand le bouton se ferme, le lien virtuel vers GND impose LOW. digitalRead lit ce niveau à chaque tour de loop.",
            code:
                "D2 avec tirage interne ── bouton virtuel ── GND\nOuvert → HIGH     Fermé → LOW",
          ),
          LessonSection(
            "2. Allumer le voyant pendant l’appui",
            "Compare le niveau lu à LOW. Le résultat de == est un booléen, vrai ou faux. Dans presse ? HIGH : LOW, le programme choisit HIGH si presse est vrai et LOW sinon. Le voyant L de la carte simulée s’allume donc pendant l’appui. À la limite, un bouton déjà fermé au premier tour allume aussitôt le voyant. Le programme n’attend aucun changement.",
            code:
                "Tour        1       2       3       4\nD2          HIGH    LOW     LOW     HIGH\npresse      faux    vrai    vrai    faux\nVoyant L    éteint  allumé  allumé  éteint",
          ),
          LessonSection(
            "3. Localiser une inversion",
            "Si le voyant s’allume au repos, regarde d’abord D2. Avec HIGH au repos et LOW en appui, les deux niveaux sont corrects. Vérifie alors le test de presse. Avec LOW en permanence, examine le schéma virtuel. Les bornes 1.l et 1.r d’un même contact restent reliées même quand on relâche le bouton.",
            code: "Repos sur HIGH → (niveau == HIGH) donne vrai par erreur.",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le bouton est déjà maintenu quand loop commence. D2 vaut LOW, LOW, puis HIGH. Quelle suite lit-on sur le voyant L ?",
            [
              "Éteint, allumé, éteint",
              "Allumé, allumé, éteint",
              "Éteint, éteint, allumé",
            ],
            1,
            "Les deux lectures LOW rendent presse vrai, y compris la première. Le retour à HIGH éteint le voyant.",
          ),
          QuizQuestion(
            "Dans le schéma virtuel, D2 est sur 1.l et GND sur 1.r. Pourquoi D2 reste-t-elle à LOW après relâchement ?",
            [
              "INPUT_PULLUP mémorise le dernier appui.",
              "Le test == LOW écrit LOW sur D2.",
              "Les deux bornes appartiennent au même contact.",
            ],
            2,
            "1.l et 1.r sont reliées en permanence. Avec 1.l et 2.l, le bouton ouvert sépare les contacts et le tirage ramène D2 à HIGH.",
          ),
          QuizQuestion(
            "Un autre bouton simulé utilise un tirage vers le bas. Il donne LOW au repos et HIGH en appui. Quelle expression garde le sens de presse ?",
            ["niveau == HIGH", "niveau == LOW", "niveau != HIGH"],
            0,
            "Le nouveau niveau actif est HIGH. Seule la première comparaison vaut vrai pendant l’appui et faux au repos.",
          ),
        ],
      ),
      ProfessionalModule(
        'Temps sans blocage',
        "La fonction millis() permet de mesurer une durée sans suspendre la boucle. Sur l’Uno R3, la différence entre deux instants de type unsigned long reste utilisable à travers le retour à zéro si moins de 2³² millisecondes les séparent.",
        "unsigned long precedent = 0UL;\nconst unsigned long intervalle = 20UL;\nbool allumee = false;\nbool presse = false;\n\nvoid setup() {\n  pinMode(2, INPUT_PULLUP);\n  pinMode(LED_BUILTIN, OUTPUT);\n  digitalWrite(LED_BUILTIN, LOW);\n}\n\nvoid loop() {\n  unsigned long maintenant = millis();\n  presse = (digitalRead(2) == LOW);\n  if (maintenant - precedent >= intervalle) {\n    precedent = maintenant;\n    allumee = !allumee;\n    digitalWrite(LED_BUILTIN, allumee ? HIGH : LOW);\n  }\n}",
        "Injecte les instants 0, 12, 19, 20 et 43 ms comme seuls passages de boucle. Trace le bouton et le voyant. Compare cette trace aux lectures d’une boucle continue dans le simulateur, puis calcule la durée quand le compteur revient à zéro.",
        'delay bloque la boucle et peut empêcher de traiter un événement à temps.',
        documentTopics: [
          "arduino-manual-ee03d451956da0fbff96",
          "arduino-start-266a37c40c1f3654439a",
          "arduino-manual-93f05f6d60094d07956e",
          "arduino-manual-b15a2318abaa283eb666",
          "https://eel.is/c++draft/basic.fundamental",
        ],
        sections: [
          LessonSection(
            "1. Laisser la boucle lire le bouton",
            "Dans Wokwi, imagine un voyant qui change d’état au bout de 20 ms. Un appel à millis() donne le nombre de millisecondes depuis le démarrage. Garde hors de loop l’instant du dernier changement et l’état du voyant. Lis le bouton à chaque tour, même si le changement est encore loin. Un appui de 11 à 15 ms est ainsi visible au tour de 12 ms. Pour ce tableau, on impose exactement cinq passages de boucle aux instants indiqués. Avec une lecture à chaque milliseconde, le voyant changerait aussi à 40 ms. À 43 ms, la durée écoulée serait alors de 3 ms.",
            code:
                "Temps simulé (ms)   0    12   19   20   43\nBouton pressé       non  oui  non  non  non\nDurée avant test    0    12   19   20   23\nVoyant après test   0    0    0    1    0",
          ),
          LessonSection(
            "2. Tester aussi le premier tour en retard",
            "À 19 ms, la durée reste inférieure à 20. À 20 ms, l’égalité suffit et !allumee inverse le voyant. Si la prochaine lecture a lieu à 43 ms, la durée vaut 43 − 20 = 23 ms. On bascule une seule fois et on repart de 43. Le test == 20 manquerait cette échéance. Un delay de 20 ms dès le départ ferait aussi manquer l’appui bref.",
            code: "Prochain changement possible après 43 ms → 43 + 20 = 63 ms",
          ),
          LessonSection(
            "3. Franchir le retour à zéro",
            "Sur l’Uno R3 simulée, unsigned long compte sur 32 bits. Après 4 294 967 295 vient 0. La soustraction de deux instants non signés compte les pas à travers ce passage si la durée réelle reste inférieure à un tour complet. Injecte ces valeurs dans le calcul pour tester la limite. Une comparaison directe à precedent + intervalle échoue si cette somme repasse par zéro.",
            code:
                "Dernier changement = 4 294 967 290 ms\nJusqu’à 0 → 6 ms\nLecture 13 → 6 + 13 = 19 ms → attendre\nLecture 14 → 6 + 14 = 20 ms → basculer",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le dernier changement a eu lieu à 80 ms. Avec un intervalle de 20 ms et deux passages à 99 puis à 103 ms, que contient precedent après le second passage ?",
            ["80 ms", "100 ms", "103 ms"],
            2,
            "99 − 80 donne 19. À 103, la durée vaut 23 ms et la branche affecte l’instant effectivement lu, 103, à precedent.",
          ),
          QuizQuestion(
            "Avec precedent = 4 294 967 290 et un intervalle de 20 ms, pourquoi maintenant >= precedent + intervalle déclenche-t-il déjà à 4 294 967 291 sur 32 bits non signés ?",
            [
              "La somme revient à 14 et la comparaison est déjà vraie.",
              "La différence entre ces deux instants vaut 21 ms.",
              "millis arrête de progresser avant la valeur maximale.",
            ],
            0,
            "La somme dépasse 2³² de 14. L’instant courant est supérieur à 14 alors qu’une seule milliseconde s’est écoulée. Tester la différence évite ce départ anticipé.",
          ),
          QuizQuestion(
            "La station doit aussi relever une mesure toutes les 50 ms. Comment éviter que le clignotement toutes les 20 ms ne repousse constamment la mesure ?",
            [
              "Réinitialiser les deux dates à chaque bascule.",
              "Partager maintenant et garder une date par activité.",
              "N’évaluer la mesure que si la durée du voyant vaut 50.",
            ],
            1,
            "Les dates évoluent séparément. Avec les départs à 0 et les bascules à 20 et 40, la mesure reste due à 50, alors que le voyant n’a attendu que 10 ms.",
          ),
        ],
      ),
      ProfessionalModule(
        'Rebond et machines à états',
        'Un contact mécanique peut produire plusieurs transitions rapprochées. Un état stable validé après une durée définie évite de compter plusieurs appuis.',
        "bool candidat = false, stable = false;\nunsigned long depuis = 0UL;\n\nbool nouvelAppui(bool brut, unsigned long t) {\n  if (brut != candidat) {\n    candidat = brut;\n    depuis = t;\n  }\n  if (candidat == stable || t - depuis < 20UL) return false;\n  stable = candidat;\n  return stable;\n}",
        "Dans le simulateur, rejoue le rebond puis un appui maintenu, un relâchement et un défaut de mesure. Note le candidat, l’état stable, le nouvel appui et le mode de la station à chaque instant.",
        'Comparer seulement la lecture courante à la précédente ne supprime pas le rebond.',
        documentTopics: [
          "arduino-start-e95b94f696087e7491aa",
          "https://raw.githubusercontent.com/arduino/arduino-examples/main/examples/02.Digital/Debounce/Debounce.ino",
        ],
        sections: [
          LessonSection(
            "1. Donner une date à chaque changement brut",
            "L’Uno R3 simulée lit un bouton actif à LOW. Traduis LOW en vrai avant d’appeler nouvelAppui à chaque tour. Le candidat représente la dernière lecture. L’état stable représente la dernière valeur acceptée par la station. Tous deux commencent à faux. Le seuil choisi pour cet exercice vaut 20 ms. Chaque changement brut fait repartir la durée à zéro.",
            code:
                "t (ms)             0   3   6   9   28  29  40\nAppui brut         0   1   0   1    1   1   1\nDernier changement 0   3   6   9    9   9   9",
          ),
          LessonSection(
            "2. Émettre un seul événement",
            "À 28 ms, le candidat tient depuis 19 ms. À 29 ms, les 20 ms sont atteintes et l’état stable devient vrai. La fonction renvoie vrai une seule fois. À 40 ms, candidat et stable sont identiques. Si le relâchement commence à 45 ms et tient jusqu’à 65 ms, stable repasse à faux sans produire d’appui. Compter directement les montées brutes à 3 et 9 ms donnerait deux appuis.",
            code:
                "t (ms)        28   29   40   45   65\nStable         0    1    1    1    0\nNouvel appui   0    1    0    0    0",
          ),
          LessonSection(
            "3. Faire changer la station de mode",
            "Un appui validé fait alterner Arrêt et Mesure. Un défaut simulé impose Alarme et annule la possibilité de reprendre. Après disparition du défaut, exige 20 ms de repos continu, puis un nouvel appui stable pour revenir à Arrêt. Le filtre reste actif à chaque tour. Essaie un appui qui commence 5 ms avant la fin du défaut et se prolonge 50 ms après. La station doit rester en alarme pendant tout cet appui.",
            code:
                "enum Mode { Arret, Mesure, Alarme };\nMode mode = Arret;\nbool pret = false, reposEnCours = false;\nunsigned long debutRepos = 0UL;\n\nvoid avancer(bool brut, unsigned long t, bool defaut) {\n  bool appui = nouvelAppui(brut, t);\n  if (defaut) {\n    mode = Alarme;\n    pret = reposEnCours = false;\n    return;\n  }\n  if (mode == Alarme && !pret) {\n    if (brut) reposEnCours = false;\n    else if (!reposEnCours) {\n      debutRepos = t;\n      reposEnCours = true;\n    } else if (t - debutRepos >= 20UL) pret = true;\n    return;\n  }\n  if (appui) mode = (mode == Arret) ? Mesure : Arret;\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            "Partant du repos, le brut passe à vrai à 5 ms, faux à 8 ms puis vrai à 12 ms. Les lectures suivantes ont lieu à 25, 31 et 32 ms, toujours à vrai. Quand le filtre signale-t-il l’appui ?",
            ["À 32 ms", "À 25 ms", "À 31 ms"],
            0,
            "Le dernier changement date de 12 ms. Les trois durées sont 13, 19 et 20 ms. Seule la dernière atteint le seuil.",
          ),
          QuizQuestion(
            "Le mode alterne entre Arrêt et Mesure à chaque tour d’un appui maintenu. La trace montre stable = 1, 1, 1 et nouvelAppui = 1, 0, 0. Où est l’erreur ?",
            [
              "Le filtre réinitialise depuis à chaque lecture.",
              "Le signal brut reste instable pendant les trois tours.",
              "La transition utilise stable au lieu de l’événement.",
            ],
            2,
            "L’état stable décrit toute la durée de l’appui. La sortie de nouvelAppui marque uniquement le tour qui valide le passage à vrai.",
          ),
          QuizQuestion(
            "Dans une variante, un appui validé et un défaut arrivent ensemble. Le bouton reste ensuite enfoncé quand le défaut disparaît. Quelle suite respecte la priorité et la reprise prévues ?",
            ["Mesure puis Arrêt", "Alarme puis Alarme", "Alarme puis Mesure"],
            1,
            "Le défaut gagne au premier tour. L’appui a déjà été traité par le filtre. Pour revenir à l’arrêt, il faut un relâchement validé puis un autre appui validé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Analogique et conversion',
        "Un convertisseur analogique-numérique (ADC) traduit une tension en un nombre entier. La résolution fixe le nombre de codes possibles. La référence de tension et les points d’étalonnage permettent de relier ces codes à des volts puis à des degrés.",
        "// Extrait de loop sur Uno R3 simulée\nconst float referenceV = 5.0f;\nint brut = analogRead(A0);\nfloat tensionV = brut * referenceV / 1023.0f;",
        "Dans le simulateur, relève 100, 500 et 900 sur A0. Calcule les températures avec les deux points d’étalonnage du cours, puis compare le point central à sa référence. Indique le pas de conversion et une autre cause possible d’écart.",
        'Supposer 5 V et 1023 pour toutes les cartes donne des mesures fausses.',
        documentTopics: [
          "arduino-manual-d7fe2b37ae6578eab150",
          "arduino-manual-86e2270d0199204350e6",
          "arduino-manual-639d540d40290d882477",
          "https://raw.githubusercontent.com/arduino/arduino-examples/main/examples/01.Basics/ReadAnalogVoltage/ReadAnalogVoltage.ino",
          "arduino-manual-bfb20d077a891357af44",
        ],
        sections: [
          LessonSection(
            "1. Distinguer le nombre de codes du dernier code",
            "Le convertisseur analogique-numérique de l’Uno R3 simulée renvoie un entier sur 10 bits. Compte les 1 024 codes possibles, de 0 à 1 023 inclus. Avec une référence idéale de 5 V, un pas représente environ 5 / 1 024 = 4,88 mV. Ce pas décrit la finesse du découpage. Il ne suffit pas à connaître l’incertitude de toute la mesure.",
            code:
                "2¹⁰ = 1 024 codes\nCode minimal = 0     Code maximal = 1 023",
          ),
          LessonSection(
            "2. Choisir une convention d’affichage",
            "Pour afficher 0 V au code 0 et 5 V au code 1 023, l’exemple Arduino ReadAnalogVoltage relie ces deux extrémités par une droite. Multiplie le code par 5,0 puis divise par 1 023. Le suffixe f indique un nombre à virgule. Avec brut / 1023 en nombres entiers, la partie décimale disparaît avant la multiplication. Au maximum, un affichage de 5 V peut aussi signaler une saturation.",
            code:
                "Code     Affichage estimé\n0        0,000 V\n512      512 × 5 / 1 023 ≈ 2,502 V\n1 023    5,000 V",
          ),
          LessonSection(
            "3. Étalonner en degrés et contrôler un troisième point",
            "Le thermomètre fictif associe le code 100 à 0 °C et le code 900 à 80 °C. La pente vaut 80 / (900 − 100) = 0,1 °C par code. Retranche d’abord 100. Au code 500, le modèle donne 40 °C. Face à une référence indépendante de 39,8 °C, l’écart vaut +0,2 °C. Il peut venir du modèle ou de la référence. Au code 901, signale une mesure hors étalonnage.",
            code:
                "bool valide = (brut >= 100 && brut <= 900);\nif (valide) {\n  float temperatureC = (brut - 100) * 0.1f;\n  // Utiliser la température ici.\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le simulateur donne le code 341. Avec l’affichage reliant 0 à 0 V et 1 023 à 5 V, quelle tension obtient-on au centième de volt ?",
            ["0,33 V", "3,41 V", "1,67 V"],
            2,
            "341 représente exactement un tiers de 1 023. Le tiers de 5 V vaut environ 1,67 V.",
          ),
          QuizQuestion(
            "Pour brut = 700 de type int, float v = (brut / 1023) * 5.0f donne 0 V. Quelle opération fait perdre la fraction ?",
            [
              "L’affectation du résultat à un float",
              "La division entre les deux entiers",
              "La multiplication par 5.0f",
            ],
            1,
            "La division entière 700 / 1023 donne 0. Écrire 700 / 1023.0f conserve la fraction avant de passer à l’échelle de 5 V.",
          ),
          QuizQuestion(
            "Un nouveau capteur simulé donne 10 °C au code 200 et 70 °C au code 800. Par interpolation linéaire, que donne le code 350 ?",
            ["25 °C", "15 °C", "35 °C"],
            0,
            "L’écart de 150 codes représente un quart de la plage de 600 codes. Ajoute un quart de 60 °C aux 10 °C de départ.",
          ),
        ],
      ),
      ProfessionalModule(
        'PWM et commande',
        "La modulation de largeur d’impulsion (PWM) fait varier la fraction de chaque période passée à HIGH. Sur la sortie D9 de l’Uno R3 simulée, analogWrite reçoit une consigne entière comprise entre 0 et 255.",
        "int consigne = 0;\n\nvoid setup() {\n  analogWrite(9, 0);\n}\n\n// Un appel par pas de la rampe simulée.\nvoid avancer(int pas) {\n  int demande = consigne + pas;\n  consigne = constrain(demande, 0, 255);\n  analogWrite(9, consigne);\n}\n\nvoid loop() {\n  static unsigned long dernier = 0UL;\n  unsigned long t = millis();\n  if (t - dernier >= 100UL) {\n    dernier = t;\n    avancer(64);\n  }\n}",
        "Dans Wokwi, suis la consigne de D9 pendant cinq pas de 100 ms. Compare les demandes avec les valeurs appliquées. Recommence la simulation et contrôle la valeur avant le premier pas.",
        "Si la somme est rangée dans un octet avant la limitation, une consigne trop grande peut revenir près de zéro. Vérifie la demande avant de réduire le nombre de bits.",
        documentTopics: [
          "arduino-manual-17f4e75ebae0dc0a674f",
          "arduino-manual-81aafbae86134e4e7377",
          "arduino-manual-fd9117cafa4cc7a11e25",
          "arduino-manual-5b9a096bbec3846ba452",
          "arduino-manual-c2cf41c6c6c127d85594",
          "https://eel.is/c++draft/conv.integral",
        ],
        sections: [
          LessonSection(
            "1. Lire une période de PWM",
            "Dans le simulateur, observe une période du signal sur D9. Divise la durée à HIGH par la durée totale pour obtenir le rapport cyclique. Si 1 ms sur 2 se passe à HIGH, le rapport vaut 50 %. Avec 128 sur 255, on demande environ la moitié du temps à HIGH. Le signal alterne encore entre deux niveaux.",
            code:
                "Schéma simplifié sur deux périodes\n0     ____ ____    toujours à LOW\n≈ 128 ‾‾__ ‾‾__    environ la moitié à HIGH\n255   ‾‾‾‾ ‾‾‾‾    toujours à HIGH",
          ),
          LessonSection(
            "2. Faire monter la consigne par paliers",
            "setup fixe d’abord la sortie à 0. Chaque fois que 100 ms se sont écoulées, ajoute 64. La fonction constrain garde une valeur dans la plage donnée. Elle ramène une demande de 256 à 255 et toute demande négative à 0. La consigne reste sur sa borne jusqu’au prochain changement de sens ou au redémarrage du programme.",
            code:
                "Temps idéal (ms)   0   100  200  300  400  500\nDemande            0    64  128  192  256  319\nValeur appliquée   0    64  128  192  255  255",
          ),
          LessonSection(
            "3. Repérer le retour brutal à zéro",
            "Un octet non signé ne contient que les entiers de 0 à 255. Si la demande 256 est rangée dans cet octet avant le contrôle, elle devient 0. Le voyant virtuel s’éteint en pleine montée. L’exemple garde la somme dans un int jusqu’à la limitation. Les pas de cet exercice vont de −255 à 255, donc la somme tient dans ce type sur l’Uno.",
            code:
                "192 + 64 = 256 → limité à 255 dans un int\n192 + 64 = 256 → stocké trop tôt sur 8 bits → 0",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec des passages exactement toutes les 100 ms et un pas de 64, quelles valeurs sont appliquées à 300, 400 et 500 ms ?",
            ["192, 0, 64", "192, 255, 255", "192, 256, 320"],
            1,
            "Le troisième pas atteint 192. Les demandes suivantes, 256 et 319, dépassent toutes deux la borne haute et donnent 255.",
          ),
          QuizQuestion(
            "Une variante stocke 250 + 10 dans un byte avant constrain. Pourquoi la trace indique-t-elle ensuite 4 au lieu de 255 ?",
            [
              "Le rangement sur 8 bits a déjà ramené 260 à 4.",
              "constrain retire toujours 256 si la borne est dépassée.",
              "Le rapport cyclique de D9 remet la variable à zéro.",
            ],
            0,
            "Le byte ne garde que le reste de 260 divisé par 256. La valeur 4 est ensuite dans la plage. Garde 260 dans un int pour effectuer la limitation.",
          ),
          QuizQuestion(
            "Un autre voyant simulé doit recevoir environ 25 % de temps à HIGH, puis rester à LOW. Quelles consignes envoyer sur une sortie PWM 8 bits ?",
            ["25 puis 0", "191 puis 255", "64 puis 0"],
            2,
            "Un quart de 255 vaut 63,75. La consigne entière 64 est proche du quart et 0 maintient la sortie à LOW.",
          ),
        ],
      ),
      ProfessionalModule(
        'Série et protocoles',
        "Sur le port série simulé, les octets d’une commande peuvent arriver en plusieurs fois. Le programme conserve le début de la ligne et attend son délimiteur avant de valider la commande complète.",
        "char ligne[4];\nbyte n = 0;\nbool tropLong = false;\nint valeur = 0;\n\nvoid setup() {\n  Serial.begin(115200);\n  Serial.println(\"PRET\");\n}\n\nvoid loop() {\n  if (Serial.available() == 0) return;\n  int c = Serial.read();\n  if (c < 0) return;\n  if (c != '\\n') {\n    if (n < 4) ligne[n++] = char(c);\n    else tropLong = true;\n    return;\n  }\n  bool ok = !tropLong && n == 4 && ligne[0] == 'L' && ligne[1] == '='\n            && ligne[2] >= '0' && ligne[2] <= '9'\n            && ligne[3] >= '0' && ligne[3] <= '9';\n  if (ok) valeur = 10 * (ligne[2] - '0') + (ligne[3] - '0');\n  Serial.println(ok ? \"OK\" : \"ERREUR\");\n  n = 0;\n  tropLong = false;\n}",
        "Dans le moniteur série du simulateur Uno R3, choisis LF seul comme fin de ligne. Compare L=42, L=99, L=1x et L=420. Sur la trace, sépare le fragment L=4 du chiffre 2 puis de LF pour vérifier quand la consigne change.",
        'Attendre indéfiniment une fin de ligne peut bloquer le reste du système.',
        documentTopics: [
          "arduino-manual-2b37e6dd380e460b94f6",
          "arduino-manual-cd787ec99fc81adb0704",
          "arduino-manual-5ff925900e9fbfb81952",
          "arduino-manual-00d36fa34d50f1a952cf",
          "arduino-manual-83252770d5e8dfd43193",
          "https://docs.wokwi.com/guides/serial-monitor",
          "arduino-start-4fc734f048999ff65924",
          "https://raw.githubusercontent.com/arduino/ArduinoCore-avr/master/libraries/SPI/examples/BarometricPressureSensor/BarometricPressureSensor.ino",
        ],
        sections: [
          LessonSection(
            "1. Délimiter une commande",
            "Dans Wokwi, la station affiche PRET au démarrage. Le port série fonctionne à 115 200 bits par seconde. Pour cet exercice, une ligne contient L, le signe = et deux chiffres, suivis du saut de ligne LF, écrit \\n en C++. Les deux chiffres représentent une valeur de 00 à 99. Les quatre cases de ligne servent à comparer les caractères un par un. Le programme ne traite jamais ce tableau comme une chaîne terminée par zéro.",
            code:
                "Position       0   1   2   3   fin\nOctet          L   =   4   2   LF\nValeur après LF → 10 × 4 + 2 = 42",
          ),
          LessonSection(
            "2. Reprendre au prochain octet",
            "Serial.available indique combien d’octets attendent déjà. S’il n’y en a aucun, ce tour de loop se termine. Sinon, Serial.read en prend un. Le compteur n indique où ranger le suivant. Même avec quatre caractères en mémoire, attends LF avant de changer valeur. Si LF manque, les autres tâches peuvent encore s’exécuter entre les lectures.",
            code:
                "Octets traités   n    valeur    réponse\nL=4              3       0      aucune\n2                4       0      aucune\nLF               0      42      OK\nL=99 puis LF     0      99      OK",
          ),
          LessonSection(
            "3. Rejeter toute la ligne en cas d’erreur",
            "Un cinquième caractère avant LF active tropLong. Ignore la suite jusqu’au délimiteur, puis signale ERREUR et réinitialise le lecteur. Avec L=420, accepter seulement L=42 modifierait la consigne à tort. L=1x échoue au contrôle des chiffres. Si chaque ligne correcte échoue, vérifie si le moniteur ajoute un retour chariot CR juste avant LF. Ce protocole strict le compte comme un caractère supplémentaire.",
            code:
                "Départ à 99 → L=420 puis LF → ERREUR, 99\nL=1x puis LF → ERREUR, 99\nL=07 puis LF → OK, 7",
          ),
          LessonSection(
            "4. Reconnaître le destinataire sur un autre bus",
            "Le port série de cet exercice relie la station au moniteur. Avec deux capteurs I²C virtuels, la station précise une adresse, par exemple 40 ou 41, au début de l’échange. Avec deux capteurs SPI sélectionnés au niveau bas, elle choisit le destinataire par sa ligne de sélection CS et respecte son rythme d’horloge. Les chiffres de L=42 décrivent la consigne de notre protocole.",
            code:
                "I²C → adresse 41 → capteur B\nSPI → CS de A à HIGH, CS de B à LOW → capteur B",
          ),
        ],
        questions: [
          QuizQuestion(
            "La valeur courante est 18. Le lecteur traite L=0, puis 5, puis LF à trois instants distincts. Quelles valeurs observe-t-on après chaque fragment ?",
            ["18, 18, 5", "18, 5, 5", "0, 5, 18"],
            0,
            "L=05 reste en attente tant que la fin de ligne manque. LF déclenche le contrôle des quatre caractères puis remplace 18 par 5.",
          ),
          QuizQuestion(
            "L=123 suivi de LF modifie la consigne à 12. Quelle faute explique que le chiffre 3 soit passé inaperçu ?",
            [
              "Le lecteur a attendu LF pour valider.",
              "Le cinquième caractère a été ignoré sans mémoriser le dépassement.",
              "Le lecteur a remis n à zéro après avoir répondu.",
            ],
            1,
            "Les quatre premières cases forment L=12. Le témoin tropLong est indispensable pour rejeter cette ligne entière tout en restant dans les limites du tableau.",
          ),
          QuizQuestion(
            "Le protocole évolue vers T= suivi de trois chiffres et de LF. Combien de cases faut-il au minimum pour conserver tous les caractères avant LF et les comparer par indice ?",
            ["3", "4", "5"],
            2,
            "T et = occupent deux cases, les chiffres trois autres. LF déclenche l’analyse sans être stocké. Une chaîne de style C demanderait en plus une case pour le zéro final.",
          ),
        ],
      ),
      ProfessionalModule(
        'Interruptions et mémoire partagée',
        "Une interruption suspend brièvement la boucle pour traiter un événement. Sur l’Uno R3 simulée, une courte section de code protégée permet de copier puis d’effacer un compteur partagé sans qu’une autre interruption se glisse entre ces opérations.",
        "#include <util/atomic.h>\n\nvolatile uint16_t enAttente = 0;\nvolatile bool depasse = false;\n\nvoid signaler() {\n  if (enAttente < 65535U) ++enAttente;\n  else depasse = true;\n}\n\nvoid setup() {\n  Serial.begin(115200);\n  pinMode(2, INPUT_PULLUP);\n  attachInterrupt(digitalPinToInterrupt(2), signaler, FALLING);\n}\n\nvoid loop() {\n  uint16_t lot;\n  bool perte;\n  ATOMIC_BLOCK(ATOMIC_RESTORESTATE) {\n    lot = enAttente;\n    perte = depasse;\n    enAttente = 0;\n    depasse = false;\n  }\n  if (perte) Serial.println(\"DEPASSEMENT\");\n  if (lot > 0) Serial.println(lot);\n}",
        "Sur une trace de l’Uno R3 simulée, place trois fronts descendants sans rebond avant une copie puis un quatrième après. Compare les lots avec ceux d’un seul drapeau booléen. Refais le calcul avec un compteur initialement à 65 534.",
        "volatile indique au compilateur que la valeur peut changer en dehors de la boucle. Sur cet AVR, une interruption entre la lecture et la remise à zéro peut encore faire perdre une occurrence.",
        documentTopics: [
          "arduino-manual-6d10a6e13fbf2385f4bb",
          "arduino-manual-43f0fb48e93e7b528a65",
          "arduino-manual-f24753c07d643a15ab49",
          "arduino-manual-9691728a6586a6b4affa",
          "https://avrdudes.github.io/avr-libc/avr-libc-user-manual/group__util__atomic.html",
        ],
        sections: [
          LessonSection(
            "1. Compter les fronts que le programme reçoit",
            "Sur D2 de l’Uno R3 simulée, FALLING désigne le passage de HIGH à LOW. Ce passage peut interrompre brièvement loop pour appeler signaler. Cette petite fonction ajoute 1 au nombre d’événements en attente. Avec trois appels, un simple booléen mis à vrai indiquerait seulement qu’il y en a eu au moins un. Ici, chaque front reçu compte, rebond compris.",
            code:
                "Niveaux D2         HIGH LOW HIGH LOW HIGH LOW\nAppels de signaler    0   1    1   2    2   3\nPremier lot lu après ces appels → 3",
          ),
          LessonSection(
            "2. Prendre le lot en une seule opération logique",
            "uint16_t occupe deux octets. L’AVR de l’Uno les lit en plusieurs étapes. Dans le bloc atomique, une interruption ne peut pas séparer la copie de la remise à zéro. ATOMIC_RESTORESTATE rétablit ensuite l’état précédent des interruptions. Affiche la copie locale après le bloc pour le garder court. Un quatrième appel après ce bloc appartient au lot suivant.",
            code:
                "Sans protection → copie de 3, nouvel appel (4), remise à 0 → un perdu\nAvec protection → copie de 3 et remise à 0, nouvel appel → 1 en attente",
          ),
          LessonSection(
            "3. Signaler la saturation",
            "Le plus grand entier non signé sur 16 bits vaut 65 535. Quand le compteur est plein, le prochain appel laisse la valeur au maximum et lève le témoin depasse. La boucle copie ce témoin avec le compteur. Le message DEPASSEMENT signifie que le nombre exact d’appels du lot est inconnu. Ce mécanisme ne détecte pas les fronts qui n’ont jamais déclenché la fonction.",
            code:
                "Départ           65 534  depasse = faux\nAprès 1 appel    65 535  depasse = faux\nAprès 2 appels   65 535  depasse = vrai",
          ),
        ],
        questions: [
          QuizQuestion(
            "D2 suit HIGH, LOW, LOW, HIGH, LOW avant la première copie. Chaque front descendant est traité. Quel lot lit la boucle à partir de zéro ?",
            [
              "3, car il y a trois niveaux LOW",
              "2, car il y a deux passages de HIGH à LOW",
              "1, car la dernière lecture est LOW",
            ],
            1,
            "Seuls le deuxième et le cinquième échantillon suivent immédiatement un HIGH et valent LOW. Le maintien à LOW ne génère aucun front supplémentaire.",
          ),
          QuizQuestion(
            "Après copie de 7, signaler porte le total à 8, puis loop écrit 0. Pourquoi le huitième événement manque-t-il malgré volatile ?",
            [
              "Le type uint16_t est limité à 7.",
              "Une lecture de volatile remet automatiquement la valeur à zéro.",
              "La copie et l’effacement ont été interrompus entre les deux accès.",
            ],
            2,
            "La remise à zéro a effacé le nouvel incrément. Il faut protéger ensemble les deux opérations, même si chaque accès est visible au compilateur.",
          ),
          QuizQuestion(
            "Un compteur de démonstration sur 8 bits part de 254. Comment appliquer la même politique de saturation à trois appels consécutifs sans lecture intermédiaire ?",
            [
              "Renvoyer 255 et signaler la perte.",
              "Renvoyer 1 sans alerte.",
              "Renvoyer 255 sans alerte.",
            ],
            0,
            "Le premier appel remplit le compteur. Les deux suivants dépassent sa capacité, donc le témoin doit rester vrai jusqu’à la copie.",
          ),
        ],
      ),
      ProfessionalModule(
        'Mémoire et robustesse embarquée',
        "Un tableau de caractères a une capacité fixe. Conserve la longueur du message et réserve une case pour la fin du texte. Au redémarrage, contrôle les réglages enregistrés avant de les réutiliser.",
        "char commande[8] = {};\nbyte longueur = 0;\nbool rejet = false;\n\n// Un appel par caractère ASCII imprimable avant la fin de ligne.\nvoid ajouter(char c) {\n  if (longueur >= sizeof(commande) - 1) {\n    rejet = true;\n    return;\n  }\n  commande[longueur++] = c;\n  commande[longueur] = '\\0';\n}\n\n// Appeler après avoir accepté ou refusé la ligne complète.\nvoid recommencer() {\n  longueur = 0;\n  commande[0] = '\\0';\n  rejet = false;\n}",
        "Dans le simulateur, compare des lignes de 6, 7 et 8 caractères ASCII. Rejoue ensuite un démarrage avec une configuration incohérente et un capteur déclaré absent. Note le motif de chaque refus et l’état retenu.",
        'Écrire trop fréquemment un stockage à endurance limitée réduit sa durée de vie.',
        documentTopics: [
          "arduino-start-6e4770eb77b43560e36e",
          "arduino-manual-fb099778df0228184209",
          "https://raw.githubusercontent.com/arduino/ArduinoCore-avr/master/libraries/EEPROM/README.md",
        ],
        sections: [
          LessonSection(
            "1. Réserver une case pour la fin du texte",
            "L’Uno R3 simulée possède 2 Kio de mémoire de travail, la SRAM. Un tableau char de huit cases occupe huit octets. Pour le lire comme une chaîne de style C, réserve le dernier octet au caractère nul \\0. Après chaque ajout, avance longueur puis place ce zéro à la nouvelle fin du texte. Avec sept caractères ASCII, la dernière case est déjà occupée.",
            code:
                "Indice    0  1  2  3  4  5  6  7\nTexte     M  E  S  U  R  E  1  \\0\nLongueur utile = 7     Capacité = 8 octets",
          ),
          LessonSection(
            "2. Refuser une ligne tronquée",
            "Pour MESURE12, le 2 arrive quand longueur vaut 7. La fonction signale le rejet avant toute écriture. Le reste du texte peut ressembler à une commande connue. À la fin de la ligne, teste donc rejet avant d’interpréter commande. Après la décision, appelle recommencer pour que la ligne suivante démarre vide.",
            code:
                "MESURE   → 6 caractères, place disponible\nMESURE1  → 7 caractères, limite atteinte\nMESURE12 → rejet, aucun ordre exécuté\nLigne suivante OK → longueur 2, rejet faux",
          ),
          LessonSection(
            "3. Vérifier les réglages après redémarrage",
            "La mémoire EEPROM peut conserver des réglages entre deux démarrages. Dans cet exercice, deux octets contiennent un seuil de 0 à 100 et son complément à 255. Vérifie la plage et la somme avant usage. Si une écriture interrompue laisse 45 et 215, leur somme vaut 260. Reprends le seuil par défaut de 40 et signale l’anomalie. Ce contrôle simple laisse passer certaines erreurs doubles. EEPROM.update évite de réécrire un octet identique.",
            code:
                "40 + 215 = 255 → seuil 40 accepté\n100 + 155 = 255 → seuil 100 accepté\n120 + 135 = 255 → seuil hors plage, refus",
          ),
          LessonSection(
            "4. Garder la disponibilité du capteur à part",
            "Dans le scénario de démarrage, le simulateur fournit un booléen présent en plus de la mesure. Si le capteur est absent, affiche INDISPONIBLE et suspends la comparaison au seuil. Une mesure de zéro reste possible quand le capteur est présent. Un zéro seul ne permet donc pas de décider si la mesure manque.",
            code:
                "Présent, valeur 0 → mesure valide\nAbsent, ancienne valeur 0 → mesure indisponible",
          ),
        ],
        questions: [
          QuizQuestion(
            "Après les sept ajouts de MESURE1 dans commande[8], que produit l’ajout d’un huitième caractère avant la fin de ligne ?",
            [
              "La longueur passe à 8 avec une fin de chaîne à l’indice 8.",
              "Le dernier caractère remplace le 1 et le texte est accepté.",
              "La longueur reste à 7 et rejet devient vrai.",
            ],
            2,
            "L’indice 7 est réservé au caractère nul. Le contrôle a lieu avant l’écriture et interdit d’utiliser le préfixe comme commande valide.",
          ),
          QuizQuestion(
            "Au redémarrage, la paire 65 et 215 est relue. Pourquoi la station signale-t-elle une configuration incohérente ?",
            [
              "La somme vaut 280 au lieu de 255.",
              "Le seuil 65 dépasse la borne 100.",
              "Le second octet ne peut jamais dépasser 100.",
            ],
            0,
            "Le seuil 65 est dans la plage, mais son complément attendu vaut 190. La station doit signaler l’écart et utiliser le seuil de repli.",
          ),
          QuizQuestion(
            "Une variante doit stocker simultanément trois chaînes de 12 caractères ASCII chacune. Quel espace minimal réserver pour les trois tableaux, hors compteurs ?",
            ["36 octets", "39 octets", "37 octets"],
            1,
            "Chaque chaîne a sa propre case de terminaison. Il faut donc trois fois 13 octets, soit 39 octets.",
          ),
        ],
      ),
      ProfessionalModule(
        'Intégration et validation du montage',
        "Pour vérifier la station virtuelle, relie chaque résultat attendu à une entrée, à un instant et à une version du programme. Une trace permet de retrouver la première étape qui s’écarte du résultat prévu.",
        "// Fonction de décision pour les entrées injectées par le simulateur.\nint commandeVoyant(bool present, int brut) {\n  if (!present || brut < 100 || brut > 900) return 0;\n  long produit = (brut - 100) * 255L;\n  return int(produit / 800L);\n}",
        "Rassemble le schéma de la station Wokwi, la liste des composants virtuels, les versions connues, le code et le journal des essais. Rejoue le démarrage, les bornes, l’absence du capteur, sa reprise puis 100 cycles. Compare les résultats obtenus aux prévisions.",
        'Une simulation fonctionnelle ne valide pas à elle seule alimentation, câblage et marges physiques.',
        documentTopics: [
          "https://raw.githubusercontent.com/arduino/docs-content/05030db859aca6a949e0e0535fa0dec8678cdaea/content/hardware/uno/boards/uno-rev3/datasheet/en-datasheet.md",
          "https://docs.arduino.cc/hardware/uno-rev3",
          "https://docs.wokwi.com/parts/wokwi-arduino-uno",
          "https://docs.wokwi.com/parts/wokwi-potentiometer",
          "arduino-manual-0c6f6788cc4929e512ec",
          "arduino-manual-7ea9f45a770e0acc271e",
        ],
        sections: [
          LessonSection(
            "1. Relier une entrée à un résultat vérifiable",
            "Dans le simulateur Wokwi, la station représente une Uno R3 avec un potentiomètre virtuel sur A0 et un voyant PWM sur D9. Un indicateur de présence est fourni séparément par le scénario. Au démarrage, la consigne vaut 0. À chaque pas de 100 ms, accepte un code entre 100 et 900 si le capteur est présent. Toute autre situation éteint le voyant et doit apparaître dans le journal.",
            code:
                "A0 et présence → contrôle → commandeVoyant → consigne D9\nJournal → instant, présence, code, état, consigne",
          ),
          LessonSection(
            "2. Calculer les attentes avant le premier essai",
            "Au code 500, retranche 100, multiplie 400 par 255 puis divise 102 000 par 800. La division entière conserve 127. Le L de 255L fait effectuer le produit en entier long, car 102 000 dépasse la capacité d’un int de 16 bits. Le code 100 et une absence donnent tous deux 0 en sortie. Le champ état les distingue.",
            code:
                "ms    présent   code   état attendu    D9\n0     non        —     démarrage        0\n100   oui       100    valide           0\n200   oui       500    valide         127\n300   oui       900    valide         255\n400   oui       901    hors plage       0\n500   non       900    absent           0\n600   oui       300    valide          63",
          ),
          LessonSection(
            "3. Reproduire une anomalie et décrire la portée du test",
            "Si le journal montre encore 255 à 500 ms, vérifie que le programme recalcule et applique la sortie même quand le capteur est absent. Rejoue la même trace après correction. Pour l’essai prolongé, alterne 100 et 900 pendant 100 cycles et attends 50 zéros et 50 valeurs de 255 dans cet ordre alterné. Conserve le premier écart avec la version testée. Wokwi simule une partie du comportement analogique et ne mesure aucune marge électrique réelle.",
            code:
                "Exemple de fiche à compléter\nVersion du code | cycle | entrées | attendu | observé | écart | nouvel essai",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le capteur virtuel est présent et le code d’entrée vaut 700. Quelle consigne entière la fonction calcule-t-elle pour D9 ?",
            ["191", "192", "223"],
            0,
            "(700 − 100) × 255 / 800 donne 191,25. La division des deux entiers positifs garde 191.",
          ),
          QuizQuestion(
            "Le voyant reste éteint pendant deux essais. Le premier injecte 100 avec présence, le second 500 sans présence. Que manque-t-il à un journal qui n’indique que D9 = 0 ?",
            [
              "Le nombre de bits de la sortie seulement",
              "Le code, la présence et le motif de la décision",
              "Une deuxième lecture du même voyant",
            ],
            1,
            "Le minimum valide et l’absence imposent la même consigne. Les entrées et l’état expliquent laquelle des deux branches a produit ce zéro.",
          ),
          QuizQuestion(
            "La version suivante accepte les codes de 200 à 800 inclus. Quelle série teste juste avant, sur et juste après chacune des deux nouvelles bornes ?",
            [
              "100, 200, 300, 700, 800, 900",
              "0, 199, 400, 500, 801, 1 023",
              "199, 200, 201, 799, 800, 801",
            ],
            2,
            "Chaque borne est entourée de ses voisins immédiats. Seuls 199 et 801 sont hors plage dans cette série, ce qui révèle un éventuel décalage d’un code.",
          ),
        ],
      ),
    ],
  ),
  'plc': ProfessionalProgram(
    prerequisites: [],
    environment:
        'CODESYS Development System 3.5, langage Structured Text, programme PLC_PRG et tâche cyclique en mode Simulation. '
        'Consigne la version installée, la cible choisie et la version de la bibliothèque Standard ; la documentation consultée expose Standard 3.5.22.0 sans prouver ta version installée. '
        'Utilise des variables internes pour les entrées et sorties simulées : les canaux d’E/S et les bus de terrain ne sont pas mis à jour dans ce mode. '
        'Le temps réel et les bibliothèques externes peuvent différer d’un automate. Les projets restent pédagogiques ; une simulation ne valide pas une fonction de sécurité machine.',
    reference: 'https://www.plcopen.org/iec-61131-3',
    project: 'Simulation de convoyeur et suivi de lots',
    requirements: [
      'Définir entrées, sorties, cycle, états et conditions de démarrage.',
      'Gérer temporisations, fronts, interverrouillages et défauts.',
      'Tester scénarios, redémarrage, capteur absent et séquences interdites.',
      'Livrer programme simulé, chronogrammes et dossier de fonctionnement.',
    ],
    modules: [
      ProfessionalModule(
        'Cycle automate et image des entrées',
        "Une tâche cyclique relance le programme à intervalles réguliers. Dans le modèle simulé, le programme copie les entrées au début du cycle, calcule une décision puis publie la sortie interne à la fin.",
        "PROGRAM PLC_PRG\nVAR\n  BoutonSim, AutorisationSim : BOOL;\n  ImageBouton, ImageAutorisation : BOOL;\n  Marche, VoyantSim : BOOL;\nEND_VAR\n\nImageBouton := BoutonSim;\nImageAutorisation := AutorisationSim;\nMarche := ImageBouton AND ImageAutorisation;\nVoyantSim := Marche;",
        "En mode Simulation de CODESYS, représente les instants 0, 10, 20 et 30 ms par quatre cycles de PLC_PRG. Pour chaque cycle, note les deux entrées internes, leur copie et le voyant calculé. Compare un appui de 4 à 14 ms à un appui de 4 à 8 ms.",
        'Une impulsion plus courte que l’échantillonnage peut ne jamais être observée par la tâche.',
        documentTopics: [
          "plc-manual-80a238b0b253452b17b0",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_f_task_configuration.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_buscycle_task.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_simulation.html",
        ],
        sections: [
          LessonSection(
            "1. Faire une image des entrées",
            "Utilise une seule tâche en mode Simulation de CODESYS. Dans PLC_PRG, place le bloc VAR dans la partie déclaration et les affectations dans la partie programme. Un BOOL vaut TRUE ou FALSE, que la trace note 1 ou 0. Le signe := copie la valeur de droite dans la variable de gauche. L’image regroupe les deux copies utilisées pour décider pendant ce cycle.",
            code:
                "Début du cycle → copie du bouton et de l’autorisation\nCalcul → les deux copies doivent valoir 1\nFin du programme → VoyantSim reçoit le résultat",
          ),
          LessonSection(
            "2. Suivre un appui entre deux lectures",
            "Suppose une lecture toutes les 10 ms, avec une autorisation toujours vraie. Le bouton devient vrai à 4 ms et repasse à faux à 14 ms. La lecture à 10 ms voit l’appui. Un changement après la copie attend la prochaine lecture pour modifier l’image. Le voyant interne est à jour après la dernière affectation du cycle considéré.",
            code:
                "Début de cycle (ms)    0   10   20   30\nImageBouton            0    1    0    0\nImageAutorisation      1    1    1    1\nVoyantSim en fin       0    1    0    0",
          ),
          LessonSection(
            "3. Expliquer une impulsion manquée",
            "Un appui de 4 à 8 ms tombe entièrement entre deux lectures. Un appui de même durée de 8 à 12 ms traverse celle de 10 ms. Si le journal reste à zéro, compare les instants avant de modifier la formule. Pour un changement daté exactement à 10 ms, précise si le scénario l’applique avant ou après la copie. En simulation, les canaux physiques et les bus restent inactifs.",
            code:
                "Appui de 4 à 8 ms  → images 0, 0, 0\nAppui de 8 à 12 ms → images 0, 1, 0",
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec l’autorisation vraie, le bouton passe à 1 à 7 ms et revient à 0 à 23 ms. Qu’affiche le voyant après les cycles commencés à 0, 10, 20 et 30 ms ?",
            ["0, 1, 1, 0", "0, 0, 1, 1", "1, 1, 0, 0"],
            0,
            "Les copies à 10 et 20 ms ont lieu pendant l’appui. Le voyant reçoit le résultat de chacune de ces copies dans le même cycle.",
          ),
          QuizQuestion(
            "La trace externe du scénario montre un appui de 12 à 16 ms. Les copies à 10 et à 20 ms donnent toutes deux 0. Pourquoi ?",
            [
              "AND efface la valeur copiée dans ImageBouton.",
              "Aucune copie n’a lieu pendant cet appui.",
              "Le voyant conserve obligatoirement la valeur du cycle précédent.",
            ],
            1,
            "Le bouton est encore au repos à 10 ms et déjà relâché à 20 ms. Le calcul reçoit donc deux images identiques.",
          ),
          QuizQuestion(
            "Dans un autre scénario, les lectures commencent à 0 ms et se répètent toutes les 5 ms. À quelles lectures voit-on un bouton actif de 6 à 14 ms ?",
            ["À 5 et 10 ms", "À 10 et 15 ms", "À 10 ms seulement"],
            2,
            "La lecture à 5 ms précède l’appui et celle à 15 ms suit le relâchement. Seule la lecture à 10 ms tombe dans l’intervalle actif.",
          ),
        ],
      ),
      ProfessionalModule(
        'Types et variables IEC',
        "Le type d’une variable détermine les valeurs qu’elle peut contenir. Le programme lui donne aussi une unité et une valeur de départ. Pour chaque donnée, précise si elle doit survivre à un redémarrage à chaud.",
        "PROGRAM PLC_PRG\nVAR\n  Actif : BOOL := FALSE;\n  Delai : TIME := T#250ms;\n  Candidat : DINT := 0;\n  Accepte : BOOL := FALSE;\nEND_VAR\nVAR RETAIN\n  Pieces : INT := 0;\nEND_VAR\n\nAccepte := (Candidat >= 0) AND (Candidat <= 30000);\nIF Accepte THEN\n  Pieces := DINT_TO_INT(Candidat);\nEND_IF;",
        "Prépare une table pour Actif, Delai, Candidat et Pieces dans PLC_PRG simulé. Indique type, unité, source, valeurs admises et comportement attendu au redémarrage à chaud. Compare les valeurs de Pieces avant le premier cycle puis après un cycle avec Candidat à 0.",
        'Une variable rémanente peut conserver un ancien état inattendu après redémarrage.',
        documentTopics: [
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_datatype_integer.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_datatype_bool.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_datatype_time.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_convert_integer.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_preserve_data_with_retain_variables.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_reset_warm.html",
        ],
        sections: [
          LessonSection(
            "1. Donner un sens à chaque valeur",
            "Dans le simulateur CODESYS, Actif indique si le lot est en cours. Delai représente une durée de 250 millisecondes. Candidat reçoit le nombre de pièces proposé par le scénario. Il est déclaré en DINT, un entier signé sur 32 bits, pour vérifier sa valeur avant de la copier vers Pieces, de type INT sur 16 bits.",
            code:
                "Variable   Type   Source            Domaine du projet\nActif      BOOL   scénario          FALSE ou TRUE\nDelai      TIME   réglage           T#250ms\nCandidat   DINT   entrée simulée    entier à vérifier\nPieces     INT    valeur acceptée   0 à 30 000 pièces",
          ),
          LessonSection(
            "2. Vérifier le domaine avant la conversion",
            "Un INT de CODESYS va de −32 768 à 32 767. Notre contrat limite pourtant les lots à 30 000. Avec 12 500, les deux comparaisons sont vraies et DINT_TO_INT conserve le nombre. À 30 000, la borne est encore incluse. À 30 001, le programme refuse la proposition et garde le dernier lot accepté. Une conversion anticipée de 40 000 ferait perdre de l’information.",
            code:
                "Candidat   12 500   30 000   30 001   −1\nAccepte    vrai     vrai     faux     faux\nPieces     12 500   30 000   30 000   30 000",
          ),
          LessonSection(
            "3. Séparer le redémarrage du premier calcul",
            "Après Reset Warm, les variables ordinaires retrouvent leur valeur initiale. Pieces, déclaré RETAIN, garde son contenu. Lis les variables avant le premier cycle. Si Candidat revient à 0, le premier cycle accepte ce zéro et écrase le lot conservé. Pour attendre une proposition explicite, ajoute un booléen NouvelleValeur initialisé à FALSE et exige-le avant la copie. Reset Cold réinitialise aussi une variable RETAIN simple.",
            code:
                "Avant Reset Warm            Actif = TRUE    Pieces = 42\nAprès Reset Warm            Actif = FALSE   Pieces = 42\nAprès un cycle, Candidat 0  Actif = FALSE   Pieces = 0",
          ),
        ],
        questions: [
          QuizQuestion(
            "Pieces vaut 17. Le scénario propose 30 000 au premier cycle puis 30 001 au suivant. Que valent Pieces et Accepte à la fin du second cycle ?",
            ["30 001 et TRUE", "17 et FALSE", "30 000 et FALSE"],
            2,
            "La première proposition est sur la borne incluse. La seconde dépasse la limite du projet. Le refus conserve les 30 000 pièces déjà acceptées.",
          ),
          QuizQuestion(
            "Après Reset Warm, Pieces vaut 42 avant de lancer le programme puis 0 après le premier cycle. Quelle ligne explique cette différence ?",
            [
              "La déclaration de Delai en TIME",
              "La copie de Candidat, réinitialisé à 0 et jugé valide",
              "La comparaison de Candidat à 30 000 qui refuse 0",
            ],
            1,
            "RETAIN a bien conservé 42. Le premier calcul écrit ensuite 0 dans Pieces. Une indication de nouvelle donnée permet de différer cette copie.",
          ),
          QuizQuestion(
            "Le prochain exercice doit représenter un écart signé compris entre −40 000 et +40 000 pièces. Lequel de ces types CODESYS convient ?",
            ["DINT", "INT", "UINT"],
            0,
            "DINT couvre les deux extrémités. INT ne va que de −32 768 à 32 767 et UINT ne représente aucune valeur négative.",
          ),
        ],
      ),
      ProfessionalModule(
        'Logique et interverrouillages',
        'Une commande combine intention et autorisations. Les interverrouillages expriment des conditions explicites et doivent être testés pour chaque combinaison utile.',
        "PROGRAM PLC_PRG\nVAR\n  Demande, LotPret, CapteurDisponible : BOOL;\n  Commande, Defaut : BOOL;\nEND_VAR\n\nCommande := Demande AND LotPret AND CapteurDisponible;\nDefaut := NOT CapteurDisponible;",
        "Dans CODESYS en mode Simulation, fais varier les trois booléens internes et consigne les huit couples Commande et Defaut. Recherche une combinaison qui révélerait un OR à la place du dernier AND.",
        'Un signal d’arrêt ordinaire ne constitue pas automatiquement une fonction de sécurité certifiée.',
        documentTopics: [
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_and.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_not.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_or.html",
        ],
        sections: [
          LessonSection(
            "1. Séparer la demande du défaut",
            "Le convoyeur virtuel reçoit une demande de traitement. Il faut aussi un lot prêt et un capteur disponible. L’interverrouillage est la règle qui exige ces trois conditions ensemble. Avec AND, une seule condition fausse suffit à refuser la demande. Le voyant Defaut a un rôle plus précis. NOT inverse la disponibilité du capteur, même quand personne ne demande de traitement.",
            code:
                "Demande = 1, LotPret = 0, CapteurDisponible = 1\nCommande = 1 AND 0 AND 1 = 0\nDefaut = NOT 1 = 0",
          ),
          LessonSection(
            "2. Examiner toutes les lignes de la table",
            "Chaque entrée vaut 0 ou 1, soit deux possibilités par entrée. On obtient 2 × 2 × 2 = 8 combinaisons. Lis chaque ligne dans l’ordre D pour Demande, L pour LotPret et C pour CapteurDisponible. Seule la dernière ligne autorise la commande. Même à la limite où la demande disparaît au moment de la perte du capteur, le défaut reste visible.",
            code:
                "D L C   Commande   Defaut\n0 0 0      0         1\n0 0 1      0         0\n0 1 0      0         1\n0 1 1      0         0\n1 0 0      0         1\n1 0 1      0         0\n1 1 0      0         1\n1 1 1      1         0",
          ),
          LessonSection(
            "3. Trouver une condition trop permissive",
            "Avec OR, une seule branche vraie suffit. Essaie l’expression erronée ci-dessous avec D = 0, L = 0, C = 1. La seule disponibilité du capteur donne une commande vraie. Reviens aux deux AND reliant les trois conditions et rejoue la ligne puis la table complète. Pour ajouter une deuxième source de demande, groupe les deux demandes avant de vérifier les conditions communes.",
            code:
                "Erreur → (Demande AND LotPret) OR CapteurDisponible\nVariante → (DemandeA OR DemandeB) AND LotPret AND CapteurDisponible",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le lot est prêt, personne ne demande de traitement et le capteur devient indisponible. Quel couple (Commande, Defaut) obtient-on ?",
            ["(0, 0)", "(0, 1)", "(1, 1)"],
            1,
            "La demande fausse empêche la commande. NOT CapteurDisponible devient vrai indépendamment de la demande.",
          ),
          QuizQuestion(
            "La commande vaut 1 pour D = 0, L = 0 et C = 1. Laquelle de ces expressions produit ce résultat erroné ?",
            ["(D AND L) OR C", "D AND (L OR C)", "D AND L AND C"],
            0,
            "Dans la première expression, C suffit à rendre le résultat vrai. Les deux autres imposent D, qui vaut 0 dans cet essai.",
          ),
          QuizQuestion(
            "Deux pupitres virtuels A et B peuvent demander le même lot. Une demande suffit, mais L et C restent obligatoires dans tous les cas. Quelle formule convient ?",
            [
              "A OR (B AND L AND C)",
              "(A AND B) AND L AND C",
              "(A OR B) AND L AND C",
            ],
            2,
            "Les parenthèses réunissent les demandes. Les deux AND appliquent ensuite les mêmes conditions à A et à B. Ainsi A seul ne peut pas autoriser un lot indisponible.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fronts et comptage',
        'Un détecteur de front mémorise l’état précédent. Un comptage doit définir débordement, remise à zéro et événements trop rapprochés.',
        'Front(CLK := Capteur);\nIF Front.Q THEN\n  Compteur := Compteur + 1;\nEND_IF;',
        'Compte des pièces en simulation avec maintien du capteur et impulsions rapprochées.',
        'Compter le niveau haut à chaque cycle compte plusieurs fois une seule pièce.',
        documentTopics: [
          'https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html',
        ],
        sections: [
          LessonSection(
            'Déclarer et appeler une instance R_TRIG',
            'R_TRIG est un bloc fonctionnel qui mémorise son entrée CLK. À chaque '
                'cycle, appelle la même instance avec la valeur courante du capteur. '
                'Sa sortie Q signale le front montant : elle devient vraie quand CLK '
                'passe de FALSE à TRUE, puis redevient fausse au cycle suivant si le '
                'signal reste haut. Déclare une instance par signal à suivre. Ne '
                'compte pas Capteur directement dans IF : cela compterait une fois '
                'par cycle pendant tout le niveau haut.',
            code:
                'VAR\n  Front : R_TRIG;\n  Capteur : BOOL := FALSE;\n  Compteur : DINT := 0;\nEND_VAR\n\nFront(CLK := Capteur);\nIF Front.Q THEN\n  Compteur := Compteur + 1;\nEND_IF;',
          ),
          LessonSection(
            'Vérifier les fronts en simulation',
            'Dans la table de surveillance, prépare puis écris successivement '
                'FALSE, TRUE, TRUE, FALSE et TRUE pour Capteur. Observe Q et '
                'Compteur à chaque cycle : les deux montées doivent produire deux '
                'incréments, pas un incrément à chaque cycle haut. Une impulsion '
                'plus courte que l’échantillonnage de la tâche peut ne pas être vue. '
                'Cette simulation utilise une variable interne et ne prouve pas '
                'qu’un capteur physique respecte les temps nécessaires.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Que signale Q pour une instance R_TRIG appelée à chaque cycle ?',
            [
              'Chaque cycle où CLK reste TRUE',
              'Le passage de CLK de FALSE à TRUE',
              'Le passage de CLK de TRUE à FALSE',
            ],
            1,
            'R_TRIG détecte un front montant. Le niveau maintenu haut ne produit pas un nouveau front à chaque cycle.',
          ),
          QuizQuestion(
            'Pourquoi appeler la même instance Front à chaque cycle ?',
            [
              'Elle doit conserver son état précédent pour comparer CLK',
              'Chaque appel crée automatiquement une nouvelle entrée physique',
              'Pour convertir un BOOL en durée',
            ],
            0,
            'Le bloc fonctionnel garde l’information nécessaire entre ses appels. Une instance nouvelle à chaque cycle perdrait cette continuité.',
          ),
        ],
      ),
      ProfessionalModule(
        'Temporisateurs et séquences',
        'Un temporisateur est une instance à appeler selon le cycle prévu. Son état dépend de ses entrées et de sa mémorisation ; délai et durée doivent être distingués.',
        'Attente(IN := Demande, PT := T#2s);\nPret := Attente.Q;',
        'Crée une séquence avec attente, annulation et redémarrage puis trace les temps.',
        'N’appeler un temporisateur que dans une branche peut empêcher ses mises à jour ou sa remise à zéro.',
        documentTopics: [
          'https://content.helpme-codesys.com/en/libs/Standard/Current/Timer/TON.html',
        ],
        sections: [
          LessonSection(
            'Déclarer et appeler une instance TON',
            'TON est un bloc fonctionnel à état. IN démarre le comptage quand '
                'il vaut TRUE ; PT fixe la durée demandée ; ET expose le temps '
                'écoulé et Q devient TRUE après que IN est resté vrai pendant PT. '
                'Un front descendant de IN remet le compteur de délai à zéro. '
                'Déclare une instance par temporisation et appelle-la à chaque '
                'cycle, y compris quand tu veux qu’elle se réinitialise.',
            code:
                'VAR\n  Attente : TON;\n  Demande : BOOL := FALSE;\n  Pret : BOOL := FALSE;\nEND_VAR\n\nAttente(IN := Demande, PT := T#2s);\nPret := Attente.Q;',
          ),
          LessonSection(
            'Tracer démarrage, annulation et reprise',
            'Dans la simulation, écris TRUE pour Demande et observe ET puis Q '
                'dans la table de surveillance ; avant deux secondes de temps '
                'simulé, Q doit rester faux. Écris ensuite FALSE : ET et Q doivent '
                'revenir à zéro et faux. Réactive Demande et vérifie qu’un nouveau '
                'délai complet est nécessaire. Le rythme de simulation et la tâche '
                'influencent les observations ; ne transforme pas une valeur mesurée '
                'sur un poste inconnu en garantie de temps réel.',
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait TON lorsque IN repasse à FALSE ?',
            [
              'Conserve obligatoirement Q à TRUE',
              'Remet le compteur de délai à zéro',
              'Change PT en durée mesurée',
            ],
            1,
            'Le front descendant de IN réinitialise le délai de TON ; une nouvelle montée commence un nouveau comptage.',
          ),
          QuizQuestion(
            'Pourquoi appeler l’instance Attente à chaque cycle ?',
            [
              'Pour faire progresser ou réinitialiser son état selon IN',
              'Pour accélérer la tâche jusqu’à deux secondes par cycle',
              'Pour remplacer la déclaration du bloc fonctionnel',
            ],
            0,
            'L’appel met à jour l’état interne du bloc à partir de ses entrées. Un appel conditionnel qui disparaît peut empêcher les mises à jour attendues.',
          ),
        ],
      ),
      ProfessionalModule(
        'Machines à états et reprise',
        "Une machine à états mémorise l’étape en cours. Une transition décrit la condition qui fait changer d’étape. Dans ce modèle, un défaut a priorité sur le départ et la fin de traitement.",
        "PROGRAM PLC_PRG\nVAR\n  Etat : INT := 0;\n  Demande, Termine, Defaut, Acquit, EnCours : BOOL;\n  Depart, Reprise : R_TRIG;\nEND_VAR\n\nDepart(CLK := Demande);\nReprise(CLK := Acquit);\nIF Defaut THEN\n  Etat := 99;\nELSE\n  CASE Etat OF\n    0: IF Depart.Q THEN Etat := 1; END_IF;\n    1: IF Termine THEN Etat := 0; END_IF;\n    99: IF Reprise.Q THEN Etat := 0; END_IF;\n    ELSE Etat := 99;\n  END_CASE;\nEND_IF;\nEnCours := (Etat = 1);",
        "Dans le simulateur CODESYS, représente les états 0, 1 et 99 d’un lot. Trace un départ, un défaut, une tentative d’acquittement trop tôt et une reprise. Maintiens la demande pendant la reprise pour vérifier qu’un nouveau départ exige un autre front.",
        "Une demande maintenue peut relancer le traitement dès le retour à l’attente si le programme teste son niveau. Ici, le départ exige une nouvelle montée observée à l’état 0.",
        documentTopics: [
          "plc-manual-3ef628f2bd6ab758040f",
          "plc-manual-cfdd148cb935dad8ccec",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_st_instruction_case.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_st_instruction_if.html",
          "https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html",
        ],
        sections: [
          LessonSection(
            "1. Dessiner les transitions d’un lot",
            "Dans PLC_PRG simulé, Etat garde son numéro d’un cycle à l’autre. Le numéro 0 représente l’attente, 1 le convoyage virtuel et 99 le défaut. Au premier cycle, mets les quatre entrées à FALSE. Puis appelle à chaque cycle les deux instances R_TRIG de la bibliothèque Standard. Leur sortie Q signale le passage de FALSE à TRUE sur leur entrée respective.",
            code:
                "0 → montée de Demande → 1\n1 → Termine vrai → 0\nTout état → Defaut vrai → 99\n99 → défaut disparu et montée de Acquit → 0",
          ),
          LessonSection(
            "2. Appliquer une seule transition par cycle",
            "Le IF traite le défaut en priorité. Sinon, CASE choisit la branche correspondant au numéro d’entrée dans le bloc. Si le lot attend et que Depart.Q et Termine sont vrais ensemble, la branche 0 fait passer à 1. La branche 1 ne sera examinée qu’au prochain cycle. EnCours est calculé après cette décision. Un numéro inconnu passe à 99 par ELSE.",
            code:
                "Cycle             1   2   3\nEtat avant        0   0   1\nDepart.Q          0   1   0\nTermine           0   1   1\nEtat après        0   1   0\nEnCours           0   1   0",
          ),
          LessonSection(
            "3. Essayer un acquittement trop tôt",
            "Un acquittement indique que l’on a pris connaissance du défaut. Au cycle 3 ci-dessous, la montée de Acquit a lieu pendant le défaut. Au cycle 4, le défaut a disparu mais le bouton reste haut. Il faut relâcher puis acquitter au cycle 6. La demande de départ restée haute ne crée aucun nouveau front. Pour redémarrer, elle doit revenir à 0 puis à 1 pendant l’attente.",
            code:
                "Cycle       1   2   3   4   5   6   7   8\nDemande     0   1   1   1   1   1   0   1\nDefaut      0   0   1   0   0   0   0   0\nAcquit      0   0   1   1   0   1   0   0\nTermine     0   0   0   0   0   0   0   0\nEtat après  0   1  99  99  99   0   0   1",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le cycle commence en 0, avec Depart.Q et Termine vrais et Defaut faux. Quelle paire (Etat, EnCours) lit-on après le CASE et le calcul de la sortie ?",
            ["(0, FALSE)", "(1, FALSE)", "(1, TRUE)"],
            2,
            "CASE exécute seulement la branche 0. La transition vers 1 suffit à rendre EnCours vrai au même cycle. La fin sera testée lors du prochain passage en 1.",
          ),
          QuizQuestion(
            "Acquit est monté pendant le défaut et reste à TRUE. Pourquoi l’état reste-t-il à 99 lorsque Defaut repasse à FALSE ?",
            [
              "La montée a déjà été observée, donc Reprise.Q est maintenant faux.",
              "Le CASE ne possède aucune branche 99.",
              "Une nouvelle montée de Demande est obligatoire pour acquitter.",
            ],
            0,
            "Reprise est appelée même pendant le défaut. Une fois la cause disparue, un retour à FALSE puis une montée de Acquit produisent le front attendu.",
          ),
          QuizQuestion(
            "On ajoute l’état 2 pour attendre un reçu après convoyage. Seul l’état 1 doit indiquer EnCours. Quelle modification respecte cette règle ?",
            [
              "Mettre EnCours à vrai dès que Etat est différent de 0.",
              "Passer de 1 à 2 sur Termine, de 2 à 0 sur reçu et garder EnCours := (Etat = 1).",
              "Passer de 1 à 2 sans ajouter la branche 2 au CASE.",
            ],
            1,
            "La branche 2 décrit l’attente du reçu. Sans elle, ELSE enverrait le lot en défaut. Le test Etat = 1 laisse EnCours faux pendant cette attente.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et blocs fonctionnels',
        "Une fonction calcule un résultat à partir des valeurs fournies. Un bloc fonctionnel peut mémoriser des informations entre deux appels. Chaque instance du bloc possède sa propre mémoire.",
        "PROGRAM PLC_PRG\nVAR\n  EntreeA, EntreeB, PassageA, PassageB : BOOL;\n  FrontA, FrontB : R_TRIG;\nEND_VAR\n\nFrontA(CLK := EntreeA);\nFrontB(CLK := EntreeB);\nPassageA := FrontA.Q;\nPassageB := FrontB.Q;",
        "En mode Simulation de CODESYS, crée deux instances R_TRIG de la bibliothèque Standard pour les voies A et B. Pour chaque cycle, note les entrées et les sorties Q. Compare ensuite la trace à celle que donnerait une instance partagée.",
        'Partager une instance pour deux équipements mélange leurs mémoires et temporisations.',
        documentTopics: [
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_obj_function_block.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_obj_function.html",
          "https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html",
        ],
        sections: [
          LessonSection(
            "1. Distinguer un calcul d’une détection de passage",
            "Une fonction peut vérifier si un lot de 12 pièces tient dans une capacité de 15. Les mêmes nombres donnent toujours TRUE. Pour savoir si une pièce vient d’arriver, il faut aussi connaître la lecture précédente. Le bloc fonctionnel R_TRIG conserve cette information. Sa sortie Q vaut TRUE lors du passage de FALSE à TRUE.",
            code:
                "(* Fonction séparée dans le projet simulé *)\nFUNCTION TientDans : BOOL\nVAR_INPUT\n  Pieces, Capacite : UINT;\nEND_VAR\nTientDans := (Pieces <= Capacite);",
          ),
          LessonSection(
            "2. Conserver un historique par voie",
            "Une instance est une copie du bloc avec sa propre mémoire. Déclare FrontA et FrontB dans le programme, puis appelle chaque instance une fois par cycle, avant de lire Q. Commence avec les deux entrées à 0. Au cycle 3, seule B vient de monter. Au cycle 5, les deux voies passent ensemble de 0 à 1 et les deux sorties valent 1.",
            code:
                "Cycle       1   2   3   4   5\nEntreeA     0   1   1   0   1\nEntreeB     0   0   1   0   1\nPassageA    0   1   0   0   1\nPassageB    0   0   1   0   1",
          ),
          LessonSection(
            "3. Reproduire le mélange des historiques",
            "Suppose qu’un même bloc lise A puis B à chaque cycle. Laisse A à 1 et B à 0 pendant deux cycles. L’appel pour B termine chaque cycle en mémorisant 0. Au cycle suivant, A semble donc remonter à 1 alors qu’il est resté haut. Deux instances permettent à A de retrouver sa propre valeur précédente.",
            code:
                "Après un cycle initial à 0 sur les deux voies\nAppels du bloc partagé  A=1   B=0   A=1   B=0\nQ après chaque appel     1     0     1     0\nPassages réels de A      1           0",
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux instances distinctes ont lu (A, B) = (0, 0), puis (1, 0). Au cycle suivant, elles lisent (1, 1). Quels sont PassageA et PassageB ?",
            ["(0, 1)", "(1, 1)", "(1, 0)"],
            0,
            "A reste à 1 après son premier front. B passe de 0 à 1 pour la première fois. Seule l’instance B signale un passage à ce cycle.",
          ),
          QuizQuestion(
            "A reste à 1, B reste à 0 et chaque appel pour A indique un nouveau passage. Quel défaut de programmation peut produire cette trace ?",
            [
              "Deux instances sont appelées une fois par cycle.",
              "Le programme lit la sortie de chaque instance juste après son appel.",
              "Le même détecteur reçoit A puis B à chaque cycle.",
            ],
            2,
            "Chaque appel avec B mémorise 0 dans le détecteur partagé. L’appel suivant avec A retrouve ce 0 et signale une montée artificielle.",
          ),
          QuizQuestion(
            "Une troisième voie C doit détecter ses passages indépendamment. Les trois voies vérifient aussi si un lot tient dans une capacité. Que faut-il ajouter ?",
            [
              "Une nouvelle fonction TientDans et réutiliser FrontA pour C",
              "Une instance FrontC et réutiliser la fonction TientDans",
              "Un appel de FrontB avec C entre deux appels de FrontA",
            ],
            1,
            "C a besoin de son propre état précédent. La fonction de capacité calcule uniquement à partir des deux nombres fournis, donc les trois voies peuvent l’appeler.",
          ),
        ],
      ),
      ProfessionalModule(
        'Analogique et régulation',
        "Vérifie le code brut avant de le convertir en température. La correction dépend de la différence entre la température souhaitée et la température mesurée. Le programme limite ensuite le résultat à la plage de sortie prévue.",
        "PROGRAM PLC_PRG\nVAR\n  Brut : REAL := 500.0;\n  Bas : REAL := 100.0;\n  Haut : REAL := 900.0;\n  Temperature, SortiePct : REAL;\n  Valide : BOOL;\nEND_VAR\n\nValide := (Bas < Haut) AND (Brut >= Bas) AND (Brut <= Haut);\nIF Valide THEN\n  Temperature := (Brut - Bas) * 80.0 / (Haut - Bas);\n  SortiePct := LIMIT(0.0, (50.0 - Temperature) * 3.0, 100.0);\nELSE\n  SortiePct := 0.0;\nEND_IF;",
        "Dans CODESYS en mode Simulation, injecte les codes 100, 500, 900 puis 901 à des pas de 100 ms. Note la validité, la température et la sortie en pourcentage. Refais un essai avec Bas et Haut égaux et indique pourquoi le calcul doit être écarté.",
        'Une valeur de défaut interprétée comme mesure normale peut commander une sortie incohérente.',
        documentTopics: [
          "https://content.helpme-codesys.com/en/libs/Util/3.5.22.0/Mathematical-Functions/LIN_TRAFO.html",
          "https://content.helpme-codesys.com/en/libs/Util/Current/Controller/PID_FIXCYCLE.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_limit.html",
        ],
        sections: [
          LessonSection(
            "1. Vérifier la mesure avant de changer d’unité",
            "Le thermomètre virtuel fournit le code 100 à 0 °C et 900 à 80 °C. Les variables REAL acceptent les décimales. Vérifie d’abord que Haut dépasse Bas et que le code appartient à l’intervalle fermé. À 500, la mesure est à mi-chemin des deux repères. Elle vaut donc 40 °C. Si Bas et Haut sont égaux, la largeur est nulle et le calcul de la division doit être évité.",
            code:
                "Fraction de la plage = (500 − 100) / (900 − 100) = 0,5\nTempérature = 0,5 × 80 °C = 40 °C",
          ),
          LessonSection(
            "2. Calculer une correction proportionnelle",
            "Le modèle vise 50 °C. À chaque pas de 100 ms, retranche la température mesurée de cette cible. Multiplie l’écart par 3 points de pourcentage par degré. LIMIT reçoit dans l’ordre la borne basse, la valeur demandée et la borne haute. La sortie reste entre 0 et 100 %. Quand une borne empêche la sortie de suivre la demande, on parle de saturation.",
            code:
                "Code    °C    Demande calculée   Sortie\n100      0       150 %           100 %\n500     40        30 %            30 %\n600     50         0 %             0 %\n900     80       −90 %             0 %",
          ),
          LessonSection(
            "3. Garder la qualité de la mesure visible",
            "Après un code valide de 500, injecte 901. La variable Temperature garde les 40 °C précédents. Valide passe à FALSE et la sortie revient à 0 % selon la règle de l’exercice. Affiche alors « hors plage ». Ramener d’abord le code 901 à 900 ferait passer le défaut pour une température valide de 80 °C.",
            code:
                "Code 500 → Valide = TRUE,  affichage 40 °C,       sortie 30 %\nCode 901 → Valide = FALSE, affichage hors plage, sortie  0 %",
          ),
          LessonSection(
            "4. Exprimer la période dans la bonne unité",
            "Le calcul proposé utilise uniquement l’écart actuel. Pour une variante avec le bloc PID_FIXCYCLE de la bibliothèque Util, la durée entre deux appels entre dans le calcul du régulateur. Le paramètre CYCLE s’exprime en secondes. Une période prévue de 100 ms correspond à 0,1 s si le bloc est appelé une fois à chaque pas. La simulation ne garantit pas cette cadence en temps réel.",
            code: "100 ms / 1 000 = 0,1 s → CYCLE := 0.1",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le code brut vaut 200 et les repères restent 100 et 900. Quelle correction la station applique-t-elle après LIMIT ?",
            ["120 %", "100 %", "30 %"],
            1,
            "Le code 200 correspond à 10 °C. La demande vaut (50 − 10) × 3 = 120 %. LIMIT la ramène à la borne haute de 100 %.",
          ),
          QuizQuestion(
            "Après un code de 500 puis un code de 901, l’écran montre toujours 40 °C sans alerte, alors que Valide vaut FALSE. Quelle erreur explique l’affichage ?",
            [
              "L’écran lit Temperature sans vérifier Valide.",
              "LIMIT a remplacé 901 par 500.",
              "La branche ELSE a recalculé 40 °C avec 901.",
            ],
            0,
            "Seule la branche valide actualise Temperature. Sa dernière valeur reste en mémoire. L’écran doit lire le booléen de validité avant d’afficher le nombre.",
          ),
          QuizQuestion(
            "Une variante appelle PID_FIXCYCLE une fois tous les deux cycles d’une tâche de 25 ms. Quelle valeur de CYCLE en secondes représente cet intervalle prévu ?",
            ["0.025", "50.0", "0.05"],
            2,
            "Deux cycles de 25 ms donnent 50 ms entre appels. Diviser par 1 000 donne 0,05 s, qui s’écrit 0.05 en Structured Text.",
          ),
        ],
      ),
      ProfessionalModule(
        'Communication et supervision',
        "Pour utiliser une demande reçue, vérifie sa provenance, son type, sa qualité et son âge. Le projet fixe une durée de validité et le comportement à adopter après son expiration.",
        "PROGRAM PLC_PRG\nVAR\n  TrameRecue, QualiteOK, Demande : BOOL := FALSE;\n  AgeDerniereTrame : TIME := T#0ms;\n  DelaiMax : TIME := T#300ms;\n  CommunicationValide, CommandeAutorisee : BOOL;\nEND_VAR\n\nCommunicationValide := TrameRecue AND QualiteOK\n                      AND (AgeDerniereTrame < DelaiMax);\nCommandeAutorisee := CommunicationValide AND Demande;",
        "Dans CODESYS en mode Simulation, utilise des variables internes pour représenter une demande reçue, sa qualité et son âge. Rejoue le démarrage, la réception, une interruption des messages puis le retour d’une demande fausse. Note chaque transition de CommandeAutorisee.",
        'Conserver indéfiniment la dernière commande après perte de liaison peut violer le comportement prévu.',
        documentTopics: [
          "plc-manual-1e4d8cb9f87d9ff08987",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_operator_lt.html",
          "https://reference.opcfoundation.org/Core/Part4/v105/docs/7.11",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_simulation.html",
        ],
        sections: [
          LessonSection(
            "1. Décrire les données que le scénario fournit",
            "Une trame est un message reçu en une fois par la supervision. Ici, le scénario représente une demande booléenne à l’adresse logique 12. Il fournit aussi la qualité et l’instant de réception. Seuls les messages de cette adresse et du type attendu remplacent la dernière demande. TrameRecue devient vrai dès le premier message correspondant et le reste. Le modèle utilise exclusivement des variables internes, sans échange sur un bus.",
            code:
                "À 100 ms → adresse 12, BOOL, demande vraie, qualité bonne\nÀ 160 ms → adresse 13, BOOL, demande fausse → autre donnée\nDernière réception pour l’adresse 12 → 100 ms",
          ),
          LessonSection(
            "2. Calculer l’âge et contrôler la limite",
            "Le scénario calcule AgeDerniereTrame en soustrayant la date locale de réception de l’instant courant. À 350 ms, le message de 100 ms a 250 ms. Le projet exige un âge strictement inférieur à 300 ms. À 400 ms, la valeur reste visible dans l’historique, mais la supervision la marque périmée et retire l’autorisation. Au démarrage, un âge initial de zéro ne prouve pas qu’une trame existe.",
            code:
                "Instant (ms)            0    100   350   399   400\nTrameRecue              0      1     1     1     1\nÂge (ms)                —      0   250   299   300\nCommandeAutorisee       0      1     1     1     0",
          ),
          LessonSection(
            "3. Distinguer la qualité de la fraîcheur",
            "À 450 ms, la supervision reçoit une demande vraie avec une mauvaise qualité. L’âge revient à zéro, mais la valeur reste inutilisable. À 500 ms, une trame de bonne qualité apporte une demande fausse. La communication est alors valide et la commande reste fausse. Affiche ces deux indicateurs séparément pour ne pas confondre une liaison indisponible et un refus volontaire.",
            code:
                "ms    qualité   demande   communication valide   commande\n450   mauvaise     1                0                0\n500   bonne        0                1                0\n550   bonne        1                1                1",
          ),
        ],
        questions: [
          QuizQuestion(
            "À 720 ms, une demande vraie de bonne qualité arrive. Aucun autre message ne suit. Avec la limite stricte de 300 ms, que vaut CommandeAutorisee à 1 019 puis à 1 020 ms ?",
            ["Vrai puis vrai", "Faux puis faux", "Vrai puis faux"],
            2,
            "Les âges successifs sont 299 et 300 ms. La comparaison stricte accepte 299 et refuse 300, même si la demande mémorisée est toujours vraie.",
          ),
          QuizQuestion(
            "Une trame de l’adresse attendue arrive avec une demande vraie et une qualité mauvaise. La commande passe tout de même à vrai parce que l’âge vient de retomber à zéro. Quel test manque ?",
            [
              "Vérifier que Demande vaut FALSE",
              "Exiger QualiteOK en plus de la réception et de l’âge",
              "Remplacer la limite stricte par une limite inclusive",
            ],
            1,
            "Un message récent peut contenir une valeur inutilisable. La supervision doit vérifier la qualité avant d’accepter la demande.",
          ),
          QuizQuestion(
            "Deux adresses A et B ont une limite de 200 ms. A a répondu à 100 ms et B à 270 ms. À 310 ms, quelles données de bonne qualité sont encore fraîches ?",
            ["B seulement", "A et B", "A seulement"],
            0,
            "A a 210 ms et B a 40 ms. Une date par adresse évite que la réception de B ne prolonge artificiellement la validité de A.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests de séquence et dossier automate',
        'Le dossier de validation relie exigences, scénarios, chronogrammes et résultats. Une modification doit être versionnée et revue avec ses effets sur le cycle et les états.',
        "(* Extrait de la partie programme de PLC_PRG simulé.\n   Etat est un INT initialisé à 0. Les autres variables sont des BOOL.\n   Depart et Acquit représentent des impulsions d’un cycle. *)\nIF CapteurBloque OR NOT LiaisonOK THEN\n  Etat := 99;\nELSIF Etat = 99 THEN\n  IF Acquit THEN Etat := 0; END_IF;\nELSIF Arret THEN\n  Etat := 0;\nELSIF (Etat = 0) AND Depart THEN\n  Etat := 1;\nEND_IF;\nEnCours := (Etat = 1);",
        "Établis le dossier de la simulation CODESYS. Pour chaque exigence, fournis l’état initial, les entrées cycle par cycle, l’état et la sortie attendus, les observations et le verdict. Rejoue le scénario de reprise après une modification et conserve les deux versions de la trace.",
        'Un programme compilable ne prouve pas la validité d’une séquence ni d’une fonction de sécurité machine.',
        documentTopics: [
          "https://content.helpme-codesys.com/en/CODESYS%20Test%20Manager/_tm_f_test_manager.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_single_cycle.html",
          "https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_st_instruction_if.html",
        ],
        sections: [
          LessonSection(
            "1. Transformer une exigence en essai",
            "Le scénario utilise trois états internes du convoyeur virtuel. Le numéro 0 indique l’attente, 1 le traitement et 99 le défaut. Avant chaque essai indépendant, fixe l’état initial et toutes les entrées. Par défaut, LiaisonOK vaut TRUE et les autres entrées valent FALSE. CapteurBloque est un diagnostic fourni par le scénario. Les impulsions Depart et Acquit ne durent qu’un cycle.",
            code:
                "Essai   État initial   Entrées modifiées          État final   EnCours\nE1           0         aucune                         0          0\nE2           0         Depart                         1          1\nE3           1         Arret                          0          0\nE4           1         CapteurBloque                 99          0\nE5           1         LiaisonOK à FALSE             99          0\nE6           0         Arret et Depart                0          0",
          ),
          LessonSection(
            "2. Rejouer la reprise sans réinitialiser entre les cycles",
            "Le test suivant commence en 0. À chaque ligne du temps, reprends l’état obtenu au cycle précédent. Au cycle 3, la liaison se perd et l’acquittement simultané est ignoré. Au cycle 4, le seul retour de la liaison maintient le défaut. Au cycle 5, l’acquittement ramène à l’attente. Il faut un nouveau départ au cycle 6 pour reprendre le lot. Arret et CapteurBloque restent faux.",
            code:
                "Cycle         1   2   3   4   5   6\nDepart        0   1   0   0   0   1\nLiaisonOK     1   1   0   1   1   1\nAcquit        0   0   1   0   1   0\nEtat attendu  0   1  99  99   0   1\nEnCours       0   1   0   0   0   1",
          ),
          LessonSection(
            "3. Documenter le premier écart",
            "Dans le simulateur CODESYS, la commande Single Cycle fait avancer d’un cycle l’application en ligne arrêtée sur une étape du programme. Note la version de CODESYS, les bibliothèques, la période prévue et la révision du code. Compare état et sortie après chaque cycle. Dans la trace fictive ci-dessous, la version B quitte le défaut au cycle 4 sans acquittement. Le dernier cycle seul masquerait cette erreur.",
            code:
                "Attendu           0    1   99   99    0    1\nVersion B fictive 0    1   99    0    0    1\nPremier écart     cycle 4, attente prématurée",
          ),
          LessonSection(
            "4. Vérifier la correction",
            "Relie l’écart à l’exigence de reprise sur acquittement. Vérifie la branche de l’état 99, puis rejoue les six cycles depuis les mêmes entrées et compare les deux traces. Reprends aussi les essais E1 à E6 pour repérer une régression, c’est-à-dire une règle qui fonctionnait avant la correction. Une observation manquante garde le statut « à vérifier ».",
            code:
                "Fiche de résultat\nExigence | essai | version | cycle | attendu | obtenu | verdict",
          ),
        ],
        questions: [
          QuizQuestion(
            "Le convoyeur simulé attend en 0 et la liaison est bonne. Depart et Arret valent TRUE au même cycle, sans défaut. Quels résultats l’essai E6 doit-il annoncer ?",
            [
              "Etat = 1 et EnCours = TRUE",
              "Etat = 0 et EnCours = FALSE",
              "Etat = 99 et EnCours = FALSE",
            ],
            1,
            "La branche Arret précède la branche de départ. Une seule branche de la chaîne IF et ELSIF s’exécute, donc l’état reste à 0.",
          ),
          QuizQuestion(
            "On attend les états 0, 1, 99, 99, 0, 1. On relève 0, 1, 99, 0, 0, 1. Quel constat inscrire dans le dossier ?",
            [
              "Écart au cycle 4, le défaut disparaît avant l’acquittement.",
              "Écart au cycle 3, la perte de liaison est ignorée.",
              "Essai réussi, le dernier état est correct.",
            ],
            0,
            "Le troisième état est conforme. Au cycle 4, le programme revient à 0 au lieu de rester en 99. L’égalité des états finaux ne suffit donc pas à valider la séquence.",
          ),
          QuizQuestion(
            "Une nouvelle exigence impose un défaut au troisième cycle consécutif de présence d’une pièce. Quel essai distingue une erreur d’un cycle et vérifie la remise à zéro après interruption ?",
            [
              "Observer uniquement le dernier cycle de 1, 1, 1, 1.",
              "Vérifier que 0, 0, 1 ne déclenche aucun défaut.",
              "Injecter 1, 1, 0, 1, 1, 1 et attendre le premier défaut au cycle 6.",
            ],
            2,
            "La première série s’arrête à deux présences. Le zéro doit annuler ce cumul. Les cycles 4 à 6 forment la première série complète de trois, ce qui teste la frontière et la reprise du comptage.",
          ),
        ],
      ),
    ],
  ),
};
