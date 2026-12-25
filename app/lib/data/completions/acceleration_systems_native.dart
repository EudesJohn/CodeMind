part of '../catalog.dart';

final _systemsNativeProposals = <Lesson>[
  Lesson(
    id: "c-native-reserve-rollback",
    title: "Agrandir un propriétaire sans perdre son ancienne allocation",
    body:
        "Un vecteur sépare le stockage possédé, le nombre d’éléments initialisés et la capacité. reserve agrandit seulement la capacité. Il ne crée pas de valeurs lisibles. realloc peut rendre une autre adresse ; en cas de réussite, tous les anciens accès au stockage doivent être réexaminés. Pour une taille strictement positive, son échec laisse l’allocation précédente vivante. Conserver le résultat dans un pointeur candidat évite de perdre le seul propriétaire. Avant de multiplier une capacité par sizeof, vérifie la borne par une division. Cette API n’appelle jamais realloc avec zéro.",
    question: "Pourquoi ne pas affecter directement realloc à data ?",
    answers: [
      "Pour garder l’allocation précédente si la taille positive est refusée",
      "Parce que realloc ne déplace jamais le stockage",
      "Pour rendre les nouvelles cases initialisées",
    ],
    correct: 0,
    explanation:
        "Le résultat NULL ne libère pas ici l’ancien bloc. Un pointeur candidat préserve le propriétaire et permet de rendre l’échec sans changer l’objet.",
    starter:
        "#include <assert.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n\n/* A positive-size resize callback: same failure contract as realloc. */\ntypedef void *(*Resize)(void *, size_t);\ntypedef struct { int *data; size_t size, capacity; } Vector;\n\nstatic int reserve(Vector *vector, size_t count, Resize resize) {\n    int *candidate;\n    if (count <= vector->capacity) return 1;\n    if (count > SIZE_MAX / sizeof *vector->data) return 0;\n    candidate = resize(vector->data, count * sizeof *vector->data);\n    if (candidate == NULL) return 0;\n    vector->data = candidate;\n    vector->capacity = count;\n    return 1;\n}\nstatic void *refuse(void *old, size_t bytes) {\n    (void)old; (void)bytes;\n    return NULL; /* Does not free or alter old; deterministic injection. */\n}\nint main(void) {\n    Vector vector = {NULL, 0, 0};\n    int *saved;\n    assert(reserve(&vector, 0, refuse) == 1);\n    if (!reserve(&vector, 2, realloc)) return 1;\n    vector.data[0] = 7;\n    vector.size = 1;\n    saved = vector.data;\n    assert(reserve(&vector, 4, refuse) == 0);\n    assert(vector.data == saved && vector.size == 1 && vector.capacity == 2);\n    assert(vector.data[0] == 7);\n    assert(reserve(&vector, SIZE_MAX, realloc) == 0);\n    printf(\"%zu %zu %d\\n\", vector.size, vector.capacity, vector.data[0]);\n    free(vector.data);\n    vector = (Vector){NULL, 0, 0};\n    assert(vector.data == NULL && vector.size == 0);\n    return 0;\n}\n",
    solution:
        "#include <assert.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n\n/* A positive-size resize callback: same failure contract as realloc. */\ntypedef void *(*Resize)(void *, size_t);\ntypedef struct { int *data; size_t size, capacity; } Vector;\n\nstatic int reserve(Vector *vector, size_t count, Resize resize) {\n    int *candidate;\n    if (count <= vector->capacity) return 1;\n    if (count > SIZE_MAX / sizeof *vector->data) return 0;\n    candidate = resize(vector->data, count * sizeof *vector->data);\n    if (candidate == NULL) return 0;\n    vector->data = candidate;\n    vector->capacity = count;\n    return 1;\n}\nstatic void *refuse(void *old, size_t bytes) {\n    (void)old; (void)bytes;\n    return NULL; /* Does not free or alter old; deterministic injection. */\n}\nint main(void) {\n    Vector vector = {NULL, 0, 0};\n    int *saved;\n    assert(reserve(&vector, 0, refuse) == 1);\n    if (!reserve(&vector, 2, realloc)) return 1;\n    vector.data[0] = 7;\n    vector.size = 1;\n    saved = vector.data;\n    assert(reserve(&vector, 4, refuse) == 0);\n    assert(vector.data == saved && vector.size == 1 && vector.capacity == 2);\n    assert(vector.data[0] == 7);\n    assert(reserve(&vector, SIZE_MAX, realloc) == 0);\n    printf(\"%zu %zu %d\\n\", vector.size, vector.capacity, vector.data[0]);\n    free(vector.data);\n    vector = (Vector){NULL, 0, 0};\n    assert(vector.data == NULL && vector.size == 0);\n    return 0;\n}\n",
    task:
        "Compile reserve_demo.c avec cc -std=c17 -Wall -Wextra -Wconversion -Werror reserve_demo.c -o reserve-demo. Exécute, puis ajoute une seconde réservation réussie à 4, initialise la case 1 avant de la lire et actualise les assertions. Conserve séparément l’échec injecté à 4, le cas capacité zéro et la demande SIZE_MAX refusée avant multiplication.",
    example:
        "#include <assert.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n\n/* A positive-size resize callback: same failure contract as realloc. */\ntypedef void *(*Resize)(void *, size_t);\ntypedef struct { int *data; size_t size, capacity; } Vector;\n\nstatic int reserve(Vector *vector, size_t count, Resize resize) {\n    int *candidate;\n    if (count <= vector->capacity) return 1;\n    if (count > SIZE_MAX / sizeof *vector->data) return 0;\n    candidate = resize(vector->data, count * sizeof *vector->data);\n    if (candidate == NULL) return 0;\n    vector->data = candidate;\n    vector->capacity = count;\n    return 1;\n}\nstatic void *refuse(void *old, size_t bytes) {\n    (void)old; (void)bytes;\n    return NULL; /* Does not free or alter old; deterministic injection. */\n}\nint main(void) {\n    Vector vector = {NULL, 0, 0};\n    int *saved;\n    assert(reserve(&vector, 0, refuse) == 1);\n    if (!reserve(&vector, 2, realloc)) return 1;\n    vector.data[0] = 7;\n    vector.size = 1;\n    saved = vector.data;\n    assert(reserve(&vector, 4, refuse) == 0);\n    assert(vector.data == saved && vector.size == 1 && vector.capacity == 2);\n    assert(vector.data[0] == 7);\n    assert(reserve(&vector, SIZE_MAX, realloc) == 0);\n    printf(\"%zu %zu %d\\n\", vector.size, vector.capacity, vector.data[0]);\n    free(vector.data);\n    vector = (Vector){NULL, 0, 0};\n    assert(vector.data == NULL && vector.size == 0);\n    return 0;\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Agrandir un propriétaire sans perdre son ancienne allocation",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Sans modèle ligne par ligne, ajoute push avec croissance géométrique bornée. Exige size<=capacity, aucune lecture non initialisée, état intact si l’allocation échoue et destruction répétable après remise à vide. Teste vide, croissance et refus injecté ; explique le coût amorti et l’invalidation des accès.",
    estimatedMinutes: 50,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C",
    documentTopics: [
      "gnu-c-2df0ccbcda44f74be4d6",
      "gnu-c-5ac5b4825472d0446254",
      "https://sourceware.org/glibc/manual/latest/html_node/Changing-Block-Size.html",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Les structures, ->, NULL, sizeof, size_t, malloc/free, fonctions et assert ont été expliqués dans ce cours. typedef donne un nom à un type : Resize est un pointeur vers une fonction qui reçoit un ancien stockage et un nombre d’octets. reserve reçoit ce comportement en paramètre ; refuse l’implémente pour l’essai négatif, realloc pour la vraie allocation. void* transporte ici une adresse d’objet, pas un pointeur de fonction. | IDs : c-zero-structures, c-zero-owned-allocation, c-zero-separate-compilation, c-pro-1-1, c-pro-5-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "reserve retourne immédiatement si la capacité suffit. La garde count > SIZE_MAX/sizeof *data empêche la multiplication hors plage. candidate reçoit ensuite l’adresse provisoire. Aucun champ n’est modifié sur NULL. Sur réussite, data puis capacity sont engagés ; size reste inchangé. La copie saved est utilisée seulement dans la branche où le redimensionnement échoue. free termine la propriété, puis le propriétaire est remis à vide.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "vector->data = realloc(...) perdrait l’ancien propriétaire à l’échec. Lire les nouvelles cases sans les écrire lit des valeurs indéterminées. Copier la structure d’un propriétaire vivant ne duplique pas l’allocation ; deux destructions seraient invalides. Remettre un seul pointeur à NULL ne répare pas les alias.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Version de référence : stdout 1 2 7 puis LF, code 0. count=0 sur vecteur vide : succès sans appel de refuse. count=4 avec refuse : retour 0, même pointeur, taille 1, capacité 2, valeur 7. SIZE_MAX : retour 0 sans demande excessive au système. Une vraie panne mémoire n’est pas revendiquée par l’injection.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Sans modèle ligne par ligne, ajoute push avec croissance géométrique bornée. Exige size<=capacity, aucune lecture non initialisée, état intact si l’allocation échoue et destruction répétable après remise à vide. Teste vide, croissance et refus injecté ; explique le coût amorti et l’invalidation des accès.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "c-native-decimal-contract",
    title: "Décoder des octets avec une sortie préservée à l’erreur",
    body:
        "Un parseur n’est pas obligé de recevoir une chaîne terminée par zéro : une adresse et une longueur suffisent. Son contrat doit décider quels octets, signes et bornes sont admis. Ici le format est un signe moins facultatif suivi d’au moins un chiffre ASCII, sans espaces ni signe plus. Le domaine -32767..32767 est volontairement représentable par tout int conforme, même sur une cible où int n’a que seize bits de plage minimale. Cette limite décrit notre format d’échange ; elle ne réduit pas la plage du langage. La sortie est écrite seulement après validation de tous les octets.",
    question: "Quand le programme doit-il écrire *out ?",
    answers: [
      "Après avoir validé tous les octets et la plage",
      "À chaque chiffre même si le suivant est invalide",
      "Dès que le premier octet est un chiffre",
    ],
    correct: 0,
    explanation:
        "Une variable candidate locale garde l’état partiel. L’écriture finale seule établit la garantie de sortie inchangée à l’échec.",
    starter:
        "#include <assert.h>\n#include <stddef.h>\n#include <stdio.h>\nstatic int parse(const char *text, size_t length, int *out) {\n    size_t i = 0;\n    int negative = 0, value = 0;\n    if (length == 0) return 0;\n    if (text[0] == '-') { negative = 1; i = 1; }\n    if (i == length) return 0;\n    for (; i < length; ++i) {\n        int digit;\n        if (text[i] < '0' || text[i] > '9') return 0;\n        digit = text[i] - '0';\n        if (value > (32767 - digit) / 10) return 0;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return 1;\n}\nint main(void) {\n    int value = 9;\n    assert(parse(\"-32767\", 6, &value) && value == -32767);\n    assert(parse(\"0\", 1, &value) && value == 0);\n    assert(!parse(\"32768\", 5, &value) && value == 0);\n    assert(!parse(\"-\", 1, &value) && value == 0);\n    assert(!parse(\"12x\", 3, &value) && value == 0);\n    assert(!parse(\"\", 0, &value) && value == 0);\n    puts(\"PASS parse: bounds, zero, invalid input keeps output\");\n    return 0;\n}\n",
    solution:
        "#include <assert.h>\n#include <stddef.h>\n#include <stdio.h>\nstatic int parse(const char *text, size_t length, int *out) {\n    size_t i = 0;\n    int negative = 0, value = 0;\n    if (length == 0) return 0;\n    if (text[0] == '-') { negative = 1; i = 1; }\n    if (i == length) return 0;\n    for (; i < length; ++i) {\n        int digit;\n        if (text[i] < '0' || text[i] > '9') return 0;\n        digit = text[i] - '0';\n        if (value > (32767 - digit) / 10) return 0;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return 1;\n}\nint main(void) {\n    int value = 9;\n    assert(parse(\"-32767\", 6, &value) && value == -32767);\n    assert(parse(\"0\", 1, &value) && value == 0);\n    assert(!parse(\"32768\", 5, &value) && value == 0);\n    assert(!parse(\"-\", 1, &value) && value == 0);\n    assert(!parse(\"12x\", 3, &value) && value == 0);\n    assert(!parse(\"\", 0, &value) && value == 0);\n    puts(\"PASS parse: bounds, zero, invalid input keeps output\");\n    return 0;\n}\n",
    task:
        "Compile parse_demo.c en C17 avec avertissements élevés, sans NDEBUG. Ajoute les cas -0, 32767, -32768, 12 suivi d’un NUL dans une longueur 3 et une entrée commençant par espace. Pour chaque refus, initialise out à une sentinelle puis vérifie qu’elle demeure intacte.",
    example:
        "#include <assert.h>\n#include <stddef.h>\n#include <stdio.h>\nstatic int parse(const char *text, size_t length, int *out) {\n    size_t i = 0;\n    int negative = 0, value = 0;\n    if (length == 0) return 0;\n    if (text[0] == '-') { negative = 1; i = 1; }\n    if (i == length) return 0;\n    for (; i < length; ++i) {\n        int digit;\n        if (text[i] < '0' || text[i] > '9') return 0;\n        digit = text[i] - '0';\n        if (value > (32767 - digit) / 10) return 0;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return 1;\n}\nint main(void) {\n    int value = 9;\n    assert(parse(\"-32767\", 6, &value) && value == -32767);\n    assert(parse(\"0\", 1, &value) && value == 0);\n    assert(!parse(\"32768\", 5, &value) && value == 0);\n    assert(!parse(\"-\", 1, &value) && value == 0);\n    assert(!parse(\"12x\", 3, &value) && value == 0);\n    assert(!parse(\"\", 0, &value) && value == 0);\n    puts(\"PASS parse: bounds, zero, invalid input keeps output\");\n    return 0;\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Décoder des octets avec une sortie préservée à l’erreur",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Construis sans recopier un parseur pour un champ quantité de 0 à 1000. Compare une interface qui rend un code d’erreur détaillé à ce booléen. Écris les obligations pour vide, borne exacte, dépassement, signe et octet inconnu ; préserve encore out lors de chaque refus.",
    estimatedMinutes: 50,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C",
    documentTopics: [
      "gnu-c-bc6b52affba18bd76d03",
      "gnu-c-c0cc40cbda558bbf47c5",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Fonctions, adresses, const, tableaux, longueurs size_t et comparaisons sont acquis. out doit désigner un int vivant ; text désigne length octets lisibles. Un pointeur non nul n’est pas une preuve de validité. Le parseur n’ajoute ni allocation ni bibliothèque de conversion cachée. | IDs : c-zero-functions-pointers, c-zero-bounded-strings, c-pro-1-1, c-pro-3-1, c-pro-6-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "L’accumulateur reste positif. Pour un chiffre d entre 0 et 9, value <= (32767-d)/10 garantit que value*10+d reste représentable. On applique le signe à la fin ; on n’évalue jamais une négation de INT_MIN. Le retour 0/1 porte la réussite et *out porte la valeur, ce qui évite de confondre une erreur et le nombre zéro.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Calculer value*10 avant la garde peut déjà déclencher un dépassement signé. Accepter un préfixe numérique puis ignorer x transformerait 12x en succès. Employer strlen sur une plage non terminée sortirait du contrat. Les conversions et la validation de format restent deux responsabilités distinctes.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Le programme affiche PASS parse: bounds, zero, invalid input keeps output, code 0 si toutes les assertions passent. -32767 et 0 réussissent ; 32768, -, 12x et l’entrée de longueur zéro échouent sans changer la dernière sortie 0. NUL ne termine pas la recherche : à l’intérieur de la longueur, il est un octet invalide.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Construis sans recopier un parseur pour un champ quantité de 0 à 1000. Compare une interface qui rend un code d’erreur détaillé à ce booléen. Écris les obligations pour vide, borne exacte, dépassement, signe et octet inconnu ; préserve encore out lors de chaque refus.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "c-native-index-project",
    title:
        "Construire une bibliothèque et importer sans écraser l’ancien index",
    body:
        "Ce projet relie allocation, décodage, fichiers et modules. int_index.h décrit le propriétaire et ses opérations ; int_index.c les définit ; main.c utilise l’API ; test_index.c la met en défaut. L’import remplace l’index entier, il n’ajoute pas directement dans l’état existant. Il prépare un candidat, valide les lignes et engage le résultat seulement au succès. Un retour d’erreur conserve pointeur, longueur et données de l’ancien index. Cette garantie ne remet pas le flux à sa position de départ et n’est pas une transaction de fichier sur disque.",
    question:
        "Quel état l’import préserve-t-il lorsqu’une ligne est invalide ?",
    answers: [
      "L’ancien index en mémoire ; le flux peut avoir avancé",
      "La position du flux et le fichier sur disque automatiquement",
      "Seulement sa longueur, pas ses données",
    ],
    correct: 0,
    explanation:
        "Le candidat isole les modifications mémoire jusqu’au succès. Les lectures du flux sont des effets déjà réalisés et ne sont pas annulées.",
    starter:
        "#include \"int_index.h\"\n#include <stdint.h>\n#include <stdlib.h>\n\nstatic void *system_resize(void *context, void *old, size_t bytes) {\n    (void)context;\n    return realloc(old, bytes);\n}\nstatic void system_release(void *context, void *old) {\n    (void)context;\n    free(old);\n}\nconst IndexAllocator index_system_allocator = {NULL, system_resize, system_release};\n\nvoid index_destroy(IntIndex *index, const IndexAllocator *allocator) {\n    allocator->release(allocator->context, index->data);\n    index->data = NULL;\n    index->len = 0;\n    index->cap = 0;\n}\n\nIndexStatus index_reserve(IntIndex *index, size_t capacity,\n                          const IndexAllocator *allocator) {\n    int *next;\n    if (capacity <= index->cap) return INDEX_OK;\n    if (capacity > SIZE_MAX / sizeof *index->data) return INDEX_LIMIT;\n    /* bytes is positive. On failure realloc leaves the old object alive. */\n    next = allocator->resize(allocator->context, index->data,\n                             capacity * sizeof *index->data);\n    if (next == NULL) return INDEX_MEMORY;\n    index->data = next;\n    index->cap = capacity;\n    return INDEX_OK;\n}\n\nIndexStatus index_push(IntIndex *index, int value, const IndexAllocator *allocator) {\n    IndexStatus status;\n    if (index->len == index->cap) {\n        const size_t max = SIZE_MAX / sizeof *index->data;\n        size_t capacity;\n        if (index->len == max) return INDEX_LIMIT;\n        capacity = index->cap == 0 ? 4 :\n                   (index->cap > max / 2 ? max : index->cap * 2);\n        status = index_reserve(index, capacity, allocator);\n        if (status != INDEX_OK) return status;\n    }\n    index->data[index->len] = value;\n    ++index->len;\n    return INDEX_OK;\n}\n\nIndexStatus index_parse(const char *text, size_t len, int *out) {\n    size_t pos = 0;\n    int negative = 0;\n    int value = 0;\n    if (len == 0) return INDEX_FORMAT;\n    if (text[0] == '-') { negative = 1; pos = 1; }\n    if (pos == len) return INDEX_FORMAT;\n    for (; pos < len; ++pos) {\n        int digit;\n        if (text[pos] < '0' || text[pos] > '9') return INDEX_FORMAT;\n        digit = text[pos] - '0';\n        if (value > (32767 - digit) / 10) return INDEX_FORMAT;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return INDEX_OK;\n}\n\nIndexStatus index_import(FILE *stream, IntIndex *out, size_t max_items,\n                         const IndexAllocator *allocator) {\n    IntIndex candidate = {NULL, 0, 0};\n    IndexStatus status = INDEX_OK;\n    char line[16];\n    size_t used = 0;\n    int ch;\n    if (max_items > 1024) return INDEX_LIMIT;\n    for (;;) {\n        ch = fgetc(stream);\n        if (ch == EOF && ferror(stream)) { status = INDEX_IO; break; }\n        if (ch == EOF && used == 0) break;\n        if (ch == '\\n' || ch == EOF) {\n            int value;\n            size_t length = used;\n            /* CR is a line ending only when followed by LF. */\n            if (ch == '\\n' && length > 0 && line[length - 1] == '\\r') --length;\n            status = index_parse(line, length, &value);\n            if (status != INDEX_OK) break;\n            if (candidate.len == max_items) { status = INDEX_LIMIT; break; }\n            status = index_push(&candidate, value, allocator);\n            if (status != INDEX_OK) break;\n            used = 0;\n            if (ch == EOF) break;\n        } else {\n            if (used == sizeof line) { status = INDEX_LIMIT; break; }\n            line[used++] = (char)ch;\n        }\n    }\n    if (status == INDEX_OK) {\n        /* Only commit after parsing and allocation succeeded. */\n        index_destroy(out, allocator);\n        *out = candidate;\n    } else {\n        index_destroy(&candidate, allocator);\n    }\n    return status;\n}\n\nstatic int compare_ints(const void *left, const void *right) {\n    const int a = *(const int *)left;\n    const int b = *(const int *)right;\n    return (a > b) - (a < b);\n}\nvoid index_sort(IntIndex *index) {\n    if (index->len > 1) qsort(index->data, index->len, sizeof *index->data, compare_ints);\n}\nconst char *index_status_name(IndexStatus status) {\n    switch (status) {\n        case INDEX_OK: return \"ok\";\n        case INDEX_MEMORY: return \"memory\";\n        case INDEX_LIMIT: return \"limit\";\n        case INDEX_FORMAT: return \"format\";\n        case INDEX_IO: return \"io\";\n    }\n    return \"unknown\";\n}\n",
    solution:
        "#include \"int_index.h\"\n#include <stdint.h>\n#include <stdlib.h>\n\nstatic void *system_resize(void *context, void *old, size_t bytes) {\n    (void)context;\n    return realloc(old, bytes);\n}\nstatic void system_release(void *context, void *old) {\n    (void)context;\n    free(old);\n}\nconst IndexAllocator index_system_allocator = {NULL, system_resize, system_release};\n\nvoid index_destroy(IntIndex *index, const IndexAllocator *allocator) {\n    allocator->release(allocator->context, index->data);\n    index->data = NULL;\n    index->len = 0;\n    index->cap = 0;\n}\n\nIndexStatus index_reserve(IntIndex *index, size_t capacity,\n                          const IndexAllocator *allocator) {\n    int *next;\n    if (capacity <= index->cap) return INDEX_OK;\n    if (capacity > SIZE_MAX / sizeof *index->data) return INDEX_LIMIT;\n    /* bytes is positive. On failure realloc leaves the old object alive. */\n    next = allocator->resize(allocator->context, index->data,\n                             capacity * sizeof *index->data);\n    if (next == NULL) return INDEX_MEMORY;\n    index->data = next;\n    index->cap = capacity;\n    return INDEX_OK;\n}\n\nIndexStatus index_push(IntIndex *index, int value, const IndexAllocator *allocator) {\n    IndexStatus status;\n    if (index->len == index->cap) {\n        const size_t max = SIZE_MAX / sizeof *index->data;\n        size_t capacity;\n        if (index->len == max) return INDEX_LIMIT;\n        capacity = index->cap == 0 ? 4 :\n                   (index->cap > max / 2 ? max : index->cap * 2);\n        status = index_reserve(index, capacity, allocator);\n        if (status != INDEX_OK) return status;\n    }\n    index->data[index->len] = value;\n    ++index->len;\n    return INDEX_OK;\n}\n\nIndexStatus index_parse(const char *text, size_t len, int *out) {\n    size_t pos = 0;\n    int negative = 0;\n    int value = 0;\n    if (len == 0) return INDEX_FORMAT;\n    if (text[0] == '-') { negative = 1; pos = 1; }\n    if (pos == len) return INDEX_FORMAT;\n    for (; pos < len; ++pos) {\n        int digit;\n        if (text[pos] < '0' || text[pos] > '9') return INDEX_FORMAT;\n        digit = text[pos] - '0';\n        if (value > (32767 - digit) / 10) return INDEX_FORMAT;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return INDEX_OK;\n}\n\nIndexStatus index_import(FILE *stream, IntIndex *out, size_t max_items,\n                         const IndexAllocator *allocator) {\n    IntIndex candidate = {NULL, 0, 0};\n    IndexStatus status = INDEX_OK;\n    char line[16];\n    size_t used = 0;\n    int ch;\n    if (max_items > 1024) return INDEX_LIMIT;\n    for (;;) {\n        ch = fgetc(stream);\n        if (ch == EOF && ferror(stream)) { status = INDEX_IO; break; }\n        if (ch == EOF && used == 0) break;\n        if (ch == '\\n' || ch == EOF) {\n            int value;\n            size_t length = used;\n            /* CR is a line ending only when followed by LF. */\n            if (ch == '\\n' && length > 0 && line[length - 1] == '\\r') --length;\n            status = index_parse(line, length, &value);\n            if (status != INDEX_OK) break;\n            if (candidate.len == max_items) { status = INDEX_LIMIT; break; }\n            status = index_push(&candidate, value, allocator);\n            if (status != INDEX_OK) break;\n            used = 0;\n            if (ch == EOF) break;\n        } else {\n            if (used == sizeof line) { status = INDEX_LIMIT; break; }\n            line[used++] = (char)ch;\n        }\n    }\n    if (status == INDEX_OK) {\n        /* Only commit after parsing and allocation succeeded. */\n        index_destroy(out, allocator);\n        *out = candidate;\n    } else {\n        index_destroy(&candidate, allocator);\n    }\n    return status;\n}\n\nstatic int compare_ints(const void *left, const void *right) {\n    const int a = *(const int *)left;\n    const int b = *(const int *)right;\n    return (a > b) - (a < b);\n}\nvoid index_sort(IntIndex *index) {\n    if (index->len > 1) qsort(index->data, index->len, sizeof *index->data, compare_ints);\n}\nconst char *index_status_name(IndexStatus status) {\n    switch (status) {\n        case INDEX_OK: return \"ok\";\n        case INDEX_MEMORY: return \"memory\";\n        case INDEX_LIMIT: return \"limit\";\n        case INDEX_FORMAT: return \"format\";\n        case INDEX_IO: return \"io\";\n    }\n    return \"unknown\";\n}\n",
    task:
        "Enregistre l’exemple principal dans int_index.c. Les sections fournissent int_index.h, main.c et test_index.c. Place les quatre fichiers dans le même dossier. Compile séparément le banc et le programme de tri selon les commandes ci-dessous. Compare les résultats du tri sur un fichier valide, un fichier vide, un chemin absent et une ligne contenant ?. Essaie ensuite les deux limites de longueur et de nombre de valeurs. Garde les sorties et les codes de retour, y compris en cas d’échec de tmpfile ou de fclose.",
    example:
        "#include \"int_index.h\"\n#include <stdint.h>\n#include <stdlib.h>\n\nstatic void *system_resize(void *context, void *old, size_t bytes) {\n    (void)context;\n    return realloc(old, bytes);\n}\nstatic void system_release(void *context, void *old) {\n    (void)context;\n    free(old);\n}\nconst IndexAllocator index_system_allocator = {NULL, system_resize, system_release};\n\nvoid index_destroy(IntIndex *index, const IndexAllocator *allocator) {\n    allocator->release(allocator->context, index->data);\n    index->data = NULL;\n    index->len = 0;\n    index->cap = 0;\n}\n\nIndexStatus index_reserve(IntIndex *index, size_t capacity,\n                          const IndexAllocator *allocator) {\n    int *next;\n    if (capacity <= index->cap) return INDEX_OK;\n    if (capacity > SIZE_MAX / sizeof *index->data) return INDEX_LIMIT;\n    /* bytes is positive. On failure realloc leaves the old object alive. */\n    next = allocator->resize(allocator->context, index->data,\n                             capacity * sizeof *index->data);\n    if (next == NULL) return INDEX_MEMORY;\n    index->data = next;\n    index->cap = capacity;\n    return INDEX_OK;\n}\n\nIndexStatus index_push(IntIndex *index, int value, const IndexAllocator *allocator) {\n    IndexStatus status;\n    if (index->len == index->cap) {\n        const size_t max = SIZE_MAX / sizeof *index->data;\n        size_t capacity;\n        if (index->len == max) return INDEX_LIMIT;\n        capacity = index->cap == 0 ? 4 :\n                   (index->cap > max / 2 ? max : index->cap * 2);\n        status = index_reserve(index, capacity, allocator);\n        if (status != INDEX_OK) return status;\n    }\n    index->data[index->len] = value;\n    ++index->len;\n    return INDEX_OK;\n}\n\nIndexStatus index_parse(const char *text, size_t len, int *out) {\n    size_t pos = 0;\n    int negative = 0;\n    int value = 0;\n    if (len == 0) return INDEX_FORMAT;\n    if (text[0] == '-') { negative = 1; pos = 1; }\n    if (pos == len) return INDEX_FORMAT;\n    for (; pos < len; ++pos) {\n        int digit;\n        if (text[pos] < '0' || text[pos] > '9') return INDEX_FORMAT;\n        digit = text[pos] - '0';\n        if (value > (32767 - digit) / 10) return INDEX_FORMAT;\n        value = value * 10 + digit;\n    }\n    *out = negative ? -value : value;\n    return INDEX_OK;\n}\n\nIndexStatus index_import(FILE *stream, IntIndex *out, size_t max_items,\n                         const IndexAllocator *allocator) {\n    IntIndex candidate = {NULL, 0, 0};\n    IndexStatus status = INDEX_OK;\n    char line[16];\n    size_t used = 0;\n    int ch;\n    if (max_items > 1024) return INDEX_LIMIT;\n    for (;;) {\n        ch = fgetc(stream);\n        if (ch == EOF && ferror(stream)) { status = INDEX_IO; break; }\n        if (ch == EOF && used == 0) break;\n        if (ch == '\\n' || ch == EOF) {\n            int value;\n            size_t length = used;\n            /* CR is a line ending only when followed by LF. */\n            if (ch == '\\n' && length > 0 && line[length - 1] == '\\r') --length;\n            status = index_parse(line, length, &value);\n            if (status != INDEX_OK) break;\n            if (candidate.len == max_items) { status = INDEX_LIMIT; break; }\n            status = index_push(&candidate, value, allocator);\n            if (status != INDEX_OK) break;\n            used = 0;\n            if (ch == EOF) break;\n        } else {\n            if (used == sizeof line) { status = INDEX_LIMIT; break; }\n            line[used++] = (char)ch;\n        }\n    }\n    if (status == INDEX_OK) {\n        /* Only commit after parsing and allocation succeeded. */\n        index_destroy(out, allocator);\n        *out = candidate;\n    } else {\n        index_destroy(&candidate, allocator);\n    }\n    return status;\n}\n\nstatic int compare_ints(const void *left, const void *right) {\n    const int a = *(const int *)left;\n    const int b = *(const int *)right;\n    return (a > b) - (a < b);\n}\nvoid index_sort(IntIndex *index) {\n    if (index->len > 1) qsort(index->data, index->len, sizeof *index->data, compare_ints);\n}\nconst char *index_status_name(IndexStatus status) {\n    switch (status) {\n        case INDEX_OK: return \"ok\";\n        case INDEX_MEMORY: return \"memory\";\n        case INDEX_LIMIT: return \"limit\";\n        case INDEX_FORMAT: return \"format\";\n        case INDEX_IO: return \"io\";\n    }\n    return \"unknown\";\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Construire une bibliothèque et importer sans écraser l’ancien index",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Depuis ce cahier des charges et sans la solution, réalise un index de mots possédés : longueur maximale par mot, politique de doublons, tri, recherche et destruction. Chaque chaîne doit avoir un propriétaire unique. Ajoute une source de lecture injectable pour produire une erreur après quelques octets ; prouve le maintien de l’ancien index. Livrer API, tests, coût des opérations et comparaison à ce modèle entier. L’index de mots, la concurrence et les analyses mémoire restent des étapes distinctes à faire.",
    estimatedMinutes: 100,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C",
    documentTopics: [
      "gnu-c-2df0ccbcda44f74be4d6",
      "gnu-c-22fbd287cc1827c77551",
      "https://sourceware.org/glibc/manual/latest/html_node/Changing-Block-Size.html",
      "https://pubs.opengroup.org/onlinepubs/9799919799/functions/fgetc.html",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Réserve/croissance et parseur borné viennent des ateliers précédents. #ifndef/#define empêche de redéclarer l’en-tête dans une même unité. const IndexAllocator* emprunte une stratégie qui doit rester cohérente pour allocation et destruction. qsort reçoit un comparateur à deux pointeurs d’objets ; (a>b)-(a<b) évite a-b qui pourrait déborder. | IDs : c-native-reserve-rollback, c-native-decimal-contract, c-zero-file-status, c-zero-separate-compilation, c-pro-7-1, c-pro-8-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "L’invariant est len<=cap et [0,len) initialisé. fgetc renvoie int et EOF doit être distingué de ferror. LF termine une ligne ; CR est retiré uniquement juste avant LF. Le tampon contient jusqu’à 16 octets sans nécessiter de NUL. Une ligne vide est invalide mais un fichier vide décrit un index vide. index_destroy remet l’objet à vide et peut être répété. L’engagement détruit l’ancien propriétaire puis transfère les trois champs du candidat ; aucune autre copie vivante n’est gardée.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Les fichiers d’entrée ne sont jamais écrits par ce projet. Une erreur de fermeture après import dans main entraîne la destruction du résultat local et un retour d’échec. La bibliothèque n’inclut pas la fermeture d’un flux emprunté dans sa garantie. L’injection teste la panne de l’allocateur, pas un épuisement système réel. Les erreurs de lecture en cours et de sortie n’ont pas été injectées dans le banc livré ; ne pas annoncer leur couverture.",
        code: "",
      ),
      LessonSection(
        "Interface publique : int_index.h",
        "Enregistre exactement ce fichier séparé de l’implémentation. enum donne des noms distincts aux états ok/memory/limit/format/io. Le contexte void* de l’allocateur est une donnée empruntée, pas un propriétaire du vecteur.",
        code:
            "#ifndef NATIVE_INT_INDEX_H\n#define NATIVE_INT_INDEX_H\n#include <stddef.h>\n#include <stdio.h>\n\n/* Zero initialized -> valid empty owner. No shallow copies of live owners.\n   p[0..len) initialized; len <= cap; cap==0 iff data==NULL.\n   The allocator must have realloc/free semantics for its own allocations. */\ntypedef void *(*IndexResize)(void *context, void *old, size_t bytes);\ntypedef void (*IndexRelease)(void *context, void *old);\ntypedef struct {\n    void *context;\n    IndexResize resize;\n    IndexRelease release;\n} IndexAllocator;\ntypedef struct {\n    int *data;\n    size_t len;\n    size_t cap;\n} IntIndex;\ntypedef enum {\n    INDEX_OK, INDEX_MEMORY, INDEX_LIMIT, INDEX_FORMAT, INDEX_IO\n} IndexStatus;\n\nextern const IndexAllocator index_system_allocator;\nvoid index_destroy(IntIndex *index, const IndexAllocator *allocator);\nIndexStatus index_reserve(IntIndex *index, size_t capacity,\n                          const IndexAllocator *allocator);\nIndexStatus index_push(IntIndex *index, int value, const IndexAllocator *allocator);\n/* Strict ASCII decimal, optional minus; [-32767,32767] portable int domain.\n   Returns FORMAT for syntax/range, leaves *out intact on failure.\n   text is a readable array of len bytes; out points to a live int. */\nIndexStatus index_parse(const char *text, size_t len, int *out);\n/* Replacement, not append: out is unchanged on every returned failure.\n   Stream is borrowed and consumed; caller closes it. max_items <= 1024.\n   Each line <=16 bytes before LF, CRLF accepted; empty file is empty index.\n   Read errors, blank lines, NULs, excessive lines and overlong lines fail. */\nIndexStatus index_import(FILE *stream, IntIndex *out, size_t max_items,\n                         const IndexAllocator *allocator);\nvoid index_sort(IntIndex *index);\nconst char *index_status_name(IndexStatus status);\n#endif\n",
      ),
      LessonSection(
        "Programme CLI : main.c",
        "argc compte les arguments, argv contient leurs textes ; le chemin est argv[1] seulement après argc==2. fopen rb conserve les octets. main ferme le flux qu’il a ouvert et vérifie fflush pour la sortie.",
        code:
            "#include \"int_index.h\"\n#include <stdio.h>\n\nint main(int argc, char **argv) {\n    IntIndex index = {NULL, 0, 0};\n    IndexStatus status;\n    FILE *file;\n    size_t i;\n    if (argc != 2) { fputs(\"usage: int-index FILE\\n\", stderr); return 2; }\n    file = fopen(argv[1], \"rb\");\n    if (file == NULL) { fputs(\"error: open\\n\", stderr); return 1; }\n    status = index_import(file, &index, 1024, &index_system_allocator);\n    if (fclose(file) != 0 && status == INDEX_OK) status = INDEX_IO;\n    if (status != INDEX_OK) {\n        fprintf(stderr, \"error: %s\\n\", index_status_name(status));\n        index_destroy(&index, &index_system_allocator);\n        return 1;\n    }\n    index_sort(&index);\n    for (i = 0; i < index.len; ++i) {\n        if (printf(\"%d\\n\", index.data[i]) < 0) {\n            index_destroy(&index, &index_system_allocator);\n            return 1;\n        }\n    }\n    index_destroy(&index, &index_system_allocator);\n    return fflush(stdout) == 0 ? 0 : 1;\n}\n",
      ),
      LessonSection(
        "Banc : test_index.c",
        "Le faux allocateur refuse l’appel numéro fail_on sans libérer old. live compte ses blocs vivants ; ce compteur n’est pas un détecteur universel de fuite. tmpfile fournit un vrai flux temporaire. Les assertions restent actives.",
        code:
            "#include \"int_index.h\"\n#include <assert.h>\n#include <stdint.h>\n#include <stdlib.h>\n#include <string.h>\n\ntypedef struct { size_t calls, fail_on, live; } Faults;\nstatic void *fault_resize(void *context, void *old, size_t bytes) {\n    Faults *faults = context;\n    void *result;\n    const int was_null = old == NULL;\n    ++faults->calls;\n    if (faults->calls == faults->fail_on) return NULL;\n    result = realloc(old, bytes);\n    if (result != NULL && was_null) ++faults->live;\n    return result;\n}\nstatic void fault_release(void *context, void *old) {\n    Faults *faults = context;\n    if (old != NULL) { assert(faults->live != 0); --faults->live; }\n    free(old);\n}\nstatic IndexStatus import_bytes(const char *text, size_t bytes, IntIndex *out,\n                               size_t max, const IndexAllocator *allocator) {\n    FILE *file = tmpfile();\n    IndexStatus status;\n    assert(file != NULL);\n    assert(fwrite(text, 1, bytes, file) == bytes);\n    assert(fflush(file) == 0);\n    rewind(file);\n    status = index_import(file, out, max, allocator);\n    assert(fclose(file) == 0);\n    return status;\n}\nint main(void) {\n    Faults faults = {0, 0, 0};\n    IndexAllocator allocator = {&faults, fault_resize, fault_release};\n    IntIndex out = {NULL, 0, 0};\n    int parsed = 77;\n    int *saved;\n    size_t saved_calls;\n    size_t i;\n    const char good[] = \"3\\r\\n-2\\n0\\n3\";\n    const char bad_nul[] = {'1', '\\0', '2', '\\n'};\n    assert(index_parse(\"-32767\", 6, &parsed) == INDEX_OK && parsed == -32767);\n    assert(index_parse(\"32767\", 5, &parsed) == INDEX_OK && parsed == 32767);\n    assert(index_parse(\"32768\", 5, &parsed) == INDEX_FORMAT && parsed == 32767);\n    assert(index_parse(\"-\", 1, &parsed) == INDEX_FORMAT);\n    assert(index_parse(\"+1\", 2, &parsed) == INDEX_FORMAT);\n    assert(index_parse(\" 1\", 2, &parsed) == INDEX_FORMAT);\n    assert(index_push(&out, 9, &allocator) == INDEX_OK);\n    saved = out.data;\n    faults.fail_on = faults.calls + 1;\n    assert(index_reserve(&out, 8, &allocator) == INDEX_MEMORY);\n    assert(out.data == saved && out.len == 1 && out.cap == 4 && out.data[0] == 9);\n    faults.fail_on = 0;\n    saved_calls = faults.calls;\n    assert(index_reserve(&out, SIZE_MAX, &allocator) == INDEX_LIMIT);\n    assert(faults.calls == saved_calls && out.data == saved);\n    assert(import_bytes(\"1\\n?\\n\", 4, &out, 10, &allocator) == INDEX_FORMAT);\n    assert(out.data == saved && out.len == 1 && out.data[0] == 9);\n    assert(import_bytes(bad_nul, sizeof bad_nul, &out, 10, &allocator) == INDEX_FORMAT);\n    assert(import_bytes(\"\\n\", 1, &out, 10, &allocator) == INDEX_FORMAT);\n    assert(import_bytes(\"1\\n2\\n\", 4, &out, 1, &allocator) == INDEX_LIMIT);\n    assert(import_bytes(\"00000000000000000\\n\", 18, &out, 10, &allocator) == INDEX_LIMIT);\n    /* One failure at each allocation point of this import (capacity 4 then 8). */\n    for (i = 1; i <= 2; ++i) {\n        faults.fail_on = faults.calls + i;\n        assert(import_bytes(\"1\\n2\\n3\\n4\\n5\\n\", 10, &out, 10, &allocator) == INDEX_MEMORY);\n        assert(out.data == saved && out.len == 1 && out.data[0] == 9 && faults.live == 1);\n    }\n    faults.fail_on = 0;\n    assert(import_bytes(good, sizeof good - 1, &out, 10, &allocator) == INDEX_OK);\n    assert(out.len == 4 && faults.live == 1);\n    index_sort(&out);\n    assert(out.data[0] == -2 && out.data[1] == 0 && out.data[2] == 3 && out.data[3] == 3);\n    assert(import_bytes(\"\", 0, &out, 0, &allocator) == INDEX_OK && out.len == 0);\n    index_destroy(&out, &allocator);\n    index_destroy(&out, &allocator);\n    assert(out.data == NULL && out.len == 0 && out.cap == 0 && faults.live == 0);\n    puts(\"PASS C: parse bounds, rollback, allocation failures, sort, empty, destroy\");\n    return 0;\n}\n",
      ),
      LessonSection(
        "Cas et résultats attendus",
        'Garde les assertions actives pour les deux essais de refus d’allocation. Le banc doit afficher PASS C et terminer avec le code 0. Ces commandes pour un terminal Bash créent une entrée de neuf octets. La première ligne se termine par CR puis LF, la dernière se termine juste après le chiffre 3. Le tri doit afficher −2, 0, 3, 3 sur quatre lignes. Un fichier vide doit produire une sortie vide avec le code 0.',
        code:
            r'''cc -std=c17 -Wall -Wextra -Wconversion -Werror int_index.c test_index.c -o test-index && ./test-index
printf '3\r\n-2\n0\n3' > normal.bin
cc -std=c17 -Wall -Wextra -Wconversion -Werror int_index.c main.c -o int-index && ./int-index normal.bin''',
      ),
      LessonSection(
        'Distinguer une ligne trop longue et une ligne de trop',
        'Essaie 16 zéros suivis de LF, puis 15 zéros suivis de CR et LF. Les deux donnent la valeur 0. Avec 16 zéros avant CR et LF, le CR occupe un dix-septième octet avant LF et déclenche error: limit. Pour tester le nombre de valeurs, prépare 1 024 lignes contenant chacune un zéro. Elles sont acceptées. Ajoute une ligne valide pour obtenir error: limit. Une ligne contenant ? produit error: format et un fichier absent produit error: open. Ces trois erreurs renvoient le code 1. Sans chemin, le programme indique son usage et renvoie 2.',
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Depuis ce cahier des charges et sans la solution, réalise un index de mots possédés : longueur maximale par mot, politique de doublons, tri, recherche et destruction. Chaque chaîne doit avoir un propriétaire unique. Ajoute une source de lecture injectable pour produire une erreur après quelques octets ; prouve le maintien de l’ancien index. Livrer API, tests, coût des opérations et comparaison à ce modèle entier. L’index de mots, la concurrence et les analyses mémoire restent des étapes distinctes à faire.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "cpp-pro-1-1",
    title: "Valeurs, types et initialisation",
    body:
        "auto copie = nom construit une valeur std::string indépendante. const auto& reference = nom désigne le même objet chaîne, dont la vie doit continuer ; const limite l’écriture par cette référence. std::string_view observe un stockage de caractères avec une longueur capturée, sans le posséder. Elle n’est pas une référence au conteneur std::string et n’actualise pas sa taille lorsque ce conteneur change. Une opération comme += peut invalider le stockage observé. On lit donc l’ancienne vue avant la mutation et on construit une nouvelle vue après celle-ci.",
    question: "Que conserve une string_view construite avant nom += suffixe ?",
    answers: [
      "Sa plage et sa longueur capturées, sous réserve de validité du stockage",
      "Un abonnement à toutes les futures tailles de nom",
      "Une copie propriétaire des caractères",
    ],
    correct: 0,
    explanation:
        "La vue ne possède pas la chaîne. Le nouveau contenu de nom n’actualise pas automatiquement sa longueur ni son adresse.",
    starter:
        "#include <cassert>\n#include <iostream>\n#include <string>\n#include <string_view>\n\nint main() {\n    std::string nom{\"atelier\"};\n    auto copie = nom;\n    const auto& reference = nom;\n    {\n        std::string_view avant{nom};\n        std::cout << avant << \" | \" << avant.size() << '\\n';\n        assert(avant == \"atelier\" && avant.size() == 7);\n    } // The old view is no longer used when the owner is modified.\n    nom += \"-1\";\n    const std::string_view apres{nom};\n    std::cout << copie << \" | \" << reference << \" | \" << apres << '\\n';\n    assert(copie == \"atelier\" && reference == \"atelier-1\" && apres == \"atelier-1\");\n}\n",
    solution:
        "#include <cassert>\n#include <iostream>\n#include <string>\n#include <string_view>\n\nint main() {\n    std::string nom{\"atelier\"};\n    auto copie = nom;\n    const auto& reference = nom;\n    {\n        std::string_view avant{nom};\n        std::cout << avant << \" | \" << avant.size() << '\\n';\n        assert(avant == \"atelier\" && avant.size() == 7);\n    } // The old view is no longer used when the owner is modified.\n    nom += \"-1\";\n    const std::string_view apres{nom};\n    std::cout << copie << \" | \" << reference << \" | \" << apres << '\\n';\n    assert(copie == \"atelier\" && reference == \"atelier-1\" && apres == \"atelier-1\");\n}\n",
    task:
        "Compile views.cpp avec c++ -std=c++20 -Wall -Wextra -Wpedantic -Werror views.cpp -o views puis exécute. Remplace le suffixe -1 par une chaîne très longue, sans réutiliser avant après mutation. Prédis séparément la copie, la référence et la nouvelle vue. Recommence avec un nom vide en adaptant les assertions de longueur.",
    example:
        "#include <cassert>\n#include <iostream>\n#include <string>\n#include <string_view>\n\nint main() {\n    std::string nom{\"atelier\"};\n    auto copie = nom;\n    const auto& reference = nom;\n    {\n        std::string_view avant{nom};\n        std::cout << avant << \" | \" << avant.size() << '\\n';\n        assert(avant == \"atelier\" && avant.size() == 7);\n    } // The old view is no longer used when the owner is modified.\n    nom += \"-1\";\n    const std::string_view apres{nom};\n    std::cout << copie << \" | \" << reference << \" | \" << apres << '\\n';\n    assert(copie == \"atelier\" && reference == \"atelier-1\" && apres == \"atelier-1\");\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Valeurs, types et initialisation",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Conçois une fonction qui retourne soit une std::string possédée, soit une vue sur une source reçue. Écris les deux contrats de durée de vie et refuse la variante qui retournerait une vue vers une chaîne locale. Teste source vide, ASCII, puis UTF-8 en expliquant le compte d’octets.",
    estimatedMinutes: 40,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C++",
    documentTopics: [
      "cpp-reference-481684c3d4c2d60a5d59",
      "cpp-reference-71a769e88a6b2ef3e475",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Les variables, std::string, blocs, références et durées de vie ont été enseignés localement. size() compte ici les octets de texte ASCII. Le bloc intérieur termine tous les usages de avant avant le +=. Une référence vers l’objet nom reste liée à cet objet vivant ; un changement du stockage interne n’en fait pas une référence vers les anciens caractères. | IDs : cpp-zero-string-values, cpp-zero-references-functions, cpp-zero-block-lifetime",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "copie possède sa propre chaîne. reference lit l’objet nom. avant est une paire conceptuelle adresse/longueur vers les sept caractères initiaux, lue seulement avant modification. Après +=, apres capture le stockage et la longueur courants. Aucun accès à avant n’est nécessaire pour expliquer pourquoi son ancienne longueur n’aurait pas augmenté. Une vue vers une chaîne locale détruite serait expirée même si son type est const.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Promettre atelier-1 depuis la vue initiale confond conteneur et plage. Réserver plus de capacité pourrait éviter certaines réallocations mais ne mettrait pas à jour la longueur de la vue. Le succès de compilation et un essai sur une petite chaîne ne prouvent pas une durée de vie correcte.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Référence : atelier | 7 sur la première ligne ; atelier | atelier-1 | atelier-1 sur la seconde, code 0. Si le suffixe change, la copie reste atelier et référence/apres reflètent le nouveau nom entier. Ces sorties sont des attentes à vérifier ; l’exécution native était bloquée lors de la rédaction.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Conçois une fonction qui retourne soit une std::string possédée, soit une vue sur une source reçue. Écris les deux contrats de durée de vie et refuse la variante qui retournerait une vue vers une chaîne locale. Teste source vide, ASCII, puis UTF-8 en expliquant le compte d’octets.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "cpp-native-from-chars",
    title: "Vérifier la consommation complète et le domaine avec from_chars",
    body:
        "from_chars analyse une plage [first,last) et rend deux informations : ec décrit la conversion et ptr indique le premier caractère non consommé. Le succès de conversion ne suffit pas à valider tout le champ : 12x peut produire le nombre 12 avec ptr encore placé sur x. Notre contrat quantité exige un entier non signé de 0 à 1000, aucun espace ni signe plus, et la consommation complète. Une variable locale candidate préserve la sortie si le format ou le domaine est refusé.",
    question: "Pourquoi vérifier ptr en plus de ec ?",
    answers: [
      "Pour refuser le texte restant après un préfixe numérique valide",
      "Pour libérer la chaîne",
      "Pour imposer une allocation supplémentaire",
    ],
    correct: 0,
    explanation:
        "ec peut indiquer une conversion réussie tandis que ptr s’arrête avant last. Le contrat de champ entier exige la consommation totale.",
    starter:
        "#include <cassert>\n#include <charconv>\n#include <iostream>\n#include <string_view>\n#include <system_error>\nbool quantity(std::string_view text, unsigned& output) {\n    if (text.empty()) return false;\n    unsigned candidate{};\n    const auto result = std::from_chars(text.data(), text.data() + text.size(), candidate);\n    if (result.ec != std::errc{} || result.ptr != text.data() + text.size() || candidate > 1000)\n        return false;\n    output = candidate;\n    return true;\n}\nint main() {\n    unsigned value{9};\n    assert(quantity(\"0\", value) && value == 0);\n    assert(quantity(\"1000\", value) && value == 1000);\n    for (const auto text : {\"1001\", \"12x\", \"+1\", \" 1\", \"\", \"999999999999999999999999\"})\n        assert(!quantity(text, value) && value == 1000);\n    std::cout << \"PASS quantity: full parse, numeric domain, unchanged output\\n\";\n}\n",
    solution:
        "#include <cassert>\n#include <charconv>\n#include <iostream>\n#include <string_view>\n#include <system_error>\nbool quantity(std::string_view text, unsigned& output) {\n    if (text.empty()) return false;\n    unsigned candidate{};\n    const auto result = std::from_chars(text.data(), text.data() + text.size(), candidate);\n    if (result.ec != std::errc{} || result.ptr != text.data() + text.size() || candidate > 1000)\n        return false;\n    output = candidate;\n    return true;\n}\nint main() {\n    unsigned value{9};\n    assert(quantity(\"0\", value) && value == 0);\n    assert(quantity(\"1000\", value) && value == 1000);\n    for (const auto text : {\"1001\", \"12x\", \"+1\", \" 1\", \"\", \"999999999999999999999999\"})\n        assert(!quantity(text, value) && value == 1000);\n    std::cout << \"PASS quantity: full parse, numeric domain, unchanged output\\n\";\n}\n",
    task:
        "Compile parse_demo.cpp en C++20 et lance sans NDEBUG. Ajoute 0007, -1, 1000 suivi d’un NUL et une quantité non représentable. À chaque refus, vérifie que output conserve la sentinelle ; distingue le refus du format, la valeur hors type et la borne métier.",
    example:
        "#include <cassert>\n#include <charconv>\n#include <iostream>\n#include <string_view>\n#include <system_error>\nbool quantity(std::string_view text, unsigned& output) {\n    if (text.empty()) return false;\n    unsigned candidate{};\n    const auto result = std::from_chars(text.data(), text.data() + text.size(), candidate);\n    if (result.ec != std::errc{} || result.ptr != text.data() + text.size() || candidate > 1000)\n        return false;\n    output = candidate;\n    return true;\n}\nint main() {\n    unsigned value{9};\n    assert(quantity(\"0\", value) && value == 0);\n    assert(quantity(\"1000\", value) && value == 1000);\n    for (const auto text : {\"1001\", \"12x\", \"+1\", \" 1\", \"\", \"999999999999999999999999\"})\n        assert(!quantity(text, value) && value == 1000);\n    std::cout << \"PASS quantity: full parse, numeric domain, unchanged output\\n\";\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Vérifier la consommation complète et le domaine avec from_chars",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Écris depuis zéro un parseur de ligne nom:quantité avec noms ASCII de 1 à 16 lettres. Le résultat doit posséder le nom pour survivre à la ligne temporaire. Teste séparateur absent, nom vide, doublon de séparateur, zéro, mille, mille-un et suffixe inconnu.",
    estimatedMinutes: 50,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C++",
    documentTopics: [
      "cpp-reference-d0947841a1d01588e08c",
      "cpp-reference-f40fb6edd730feb61720",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Les vues de chaînes et leurs durées de vie viennent de la correction précédente ; unsigned décrit un entier non signé et &output un accès modifiable à l’objet de l’appelant. std::errc{} est la valeur sans erreur de conversion. charconv fournit from_chars et system_error fournit errc. La plage vide est refusée avant l’arithmétique sur data(). | IDs : cpp-pro-1-1, cpp-pro-2-1, cpp-zero-handled-exceptions",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "result.ec doit être sans erreur et result.ptr==last. Les deux conditions répondent à des questions différentes. La comparaison candidate>1000 vérifie ensuite une règle métier. output=candidate intervient uniquement après les trois tests. Cette API traite les erreurs attendues par bool et n’a pas besoin de lancer une exception.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Ne vérifier que ec accepterait un préfixe numérique invalide pour le format complet. Ajouter un trim silencieux changerait le contrat d’acceptation. from_chars n’ignore pas les espaces initiaux et ne reconnaît pas le signe plus de l’entier non signé.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "0 et 1000 réussissent. 1001, 12x, +1, espace1, vide et très grand entier échouent sans changer output=1000. stdout : PASS quantity: full parse, numeric domain, unchanged output ; code 0 si assertions vraies.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Écris depuis zéro un parseur de ligne nom:quantité avec noms ASCII de 1 à 16 lettres. Le résultat doit posséder le nom pour survivre à la ligne temporaire. Teste séparateur absent, nom vide, doublon de séparateur, zéro, mille, mille-un et suffixe inconnu.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "cpp-native-owned-index-project",
    title: "Importer des objets possédés avec une garantie forte ciblée",
    body:
        "Le projet conserve des Row composées d’une std::string possédée et d’une quantité bornée. parse emprunte la ligne via string_view mais transforme le nom retenu en std::string. replace construit un vector candidat ; tout refus de format, limite, doublon, lecture ou allocation avant swap laisse l’ancien vector intact. Le swap final est vérifié noexcept pour les allocateurs standard utilisés ici. La garantie concerne l’index en mémoire, pas la position du flux ni une sauvegarde résistante aux pannes.",
    question: "Pourquoi parse construit-il std::string depuis la vue du nom ?",
    answers: [
      "Pour que la Row possède ses caractères après réutilisation de line",
      "Pour prolonger automatiquement toute vue existante",
      "Parce que string_view est toujours propriétaire",
    ],
    correct: 0,
    explanation:
        "La copie du nom établit un propriétaire indépendant. La Row ne conserve aucune vue dans le tampon de lecture.",
    starter:
        "#include <algorithm>\n#include <cassert>\n#include <charconv>\n#include <cstddef>\n#include <iostream>\n#include <sstream>\n#include <stdexcept>\n#include <string>\n#include <string_view>\n#include <system_error>\n#include <utility>\n#include <vector>\n\n// Complete C++20 lab. No view/reference to a local line is retained.\nstruct Row {\n    std::string name;\n    unsigned quantity;\n    bool operator==(const Row&) const = default;\n};\nstruct FormatError : std::runtime_error { using std::runtime_error::runtime_error; };\nstruct LimitError : std::runtime_error { using std::runtime_error::runtime_error; };\n\nRow parse(std::string_view line) {\n    const auto separator = line.find(':');\n    if (separator == std::string_view::npos || separator == 0 || separator > 16)\n        throw FormatError{\"name\"};\n    for (std::size_t i = 0; i < separator; ++i) {\n        const char c = line[i];\n        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')))\n            throw FormatError{\"name\"};\n    }\n    const auto text = line.substr(separator + 1);\n    if (text.empty()) throw FormatError{\"quantity\"};\n    unsigned value{};\n    const auto [end, error] = std::from_chars(text.data(), text.data() + text.size(), value);\n    if (error != std::errc{} || end != text.data() + text.size() || value > 1000)\n        throw FormatError{\"quantity\"};\n    return Row{std::string{line.substr(0, separator)}, value};\n}\n\n// Memory transaction: old rows stay intact on any exception before swap.\n// The borrowed stream is consumed, not rewound. No filesystem transaction.\nvoid replace(std::istream& input, std::vector<Row>& rows, std::size_t max_rows = 64) {\n    if (max_rows > 64) throw LimitError{\"max rows\"};\n    std::vector<Row> candidate;\n    std::string line;\n    for (;;) {\n        const auto ch = input.get();\n        if (ch == std::char_traits<char>::eof()) {\n            if (input.bad() || (!input.eof() && input.fail())) throw std::runtime_error{\"read\"};\n            if (line.empty()) break;\n        }\n        if (ch == '\\n' || ch == std::char_traits<char>::eof()) {\n            if (ch == '\\n' && !line.empty() && line.back() == '\\r') line.pop_back();\n            Row row = parse(line);\n            if (candidate.size() == max_rows) throw LimitError{\"rows\"};\n            if (std::any_of(candidate.begin(), candidate.end(),\n                            [&row](const Row& old) { return old.name == row.name; }))\n                throw FormatError{\"duplicate\"};\n            candidate.push_back(std::move(row));\n            line.clear();\n            if (ch == std::char_traits<char>::eof()) break;\n        } else {\n            if (line.size() == 32) throw LimitError{\"line bytes\"};\n            line.push_back(static_cast<char>(ch));\n        }\n    }\n    std::sort(candidate.begin(), candidate.end(),\n              [](const Row& a, const Row& b) { return a.name < b.name; });\n    static_assert(noexcept(rows.swap(candidate))); // std::allocator<Row>, no custom allocator.\n    rows.swap(candidate);\n} // candidate now owns and releases the former rows.\n\nstatic void tests() {\n    std::vector<Row> rows{{\"old\", 9}};\n    const auto old = rows;\n    for (const std::string input : {\"a:1\\na:2\\n\", \"a:1001\\n\", \"a:2x\\n\", \"a:+1\\n\", \"a: 1\\n\", \"\\n\", \":1\\n\"}) {\n        std::istringstream stream{input};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const FormatError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\nb:2\\n\"};\n        bool refused = false;\n        try { replace(stream, rows, 1); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{std::string(33, 'x')};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\n\"};\n        stream.setstate(std::ios::badbit); // Deterministic stream error, no OS failure claimed.\n        bool refused = false;\n        try { replace(stream, rows); } catch (const std::runtime_error&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"z:1000\\r\\na:0\"};\n        replace(stream, rows);\n        assert((rows == std::vector<Row>{{\"a\", 0}, {\"z\", 1000}}));\n    }\n    {\n        std::istringstream stream{\"\"};\n        replace(stream, rows, 0);\n        assert(rows.empty());\n    }\n    std::cout << \"PASS C++: owned rows, strict parse, limits, rollback, stream error, empty\\n\";\n}\n\nint main(int argc, char** argv) {\n    if (argc == 2 && std::string_view{argv[1]} == \"--test\") { tests(); return 0; }\n    if (argc != 1) { std::cerr << \"usage: document-index [--test]\\n\"; return 2; }\n    try {\n        std::vector<Row> rows;\n        replace(std::cin, rows);\n        for (const auto& row : rows) std::cout << row.name << ':' << row.quantity << '\\n';\n        std::cout.flush();\n        return std::cout ? 0 : 1;\n    } catch (const std::exception& error) {\n        std::cerr << \"error: \" << error.what() << '\\n';\n        return 1;\n    }\n}\n",
    solution:
        "#include <algorithm>\n#include <cassert>\n#include <charconv>\n#include <cstddef>\n#include <iostream>\n#include <sstream>\n#include <stdexcept>\n#include <string>\n#include <string_view>\n#include <system_error>\n#include <utility>\n#include <vector>\n\n// Complete C++20 lab. No view/reference to a local line is retained.\nstruct Row {\n    std::string name;\n    unsigned quantity;\n    bool operator==(const Row&) const = default;\n};\nstruct FormatError : std::runtime_error { using std::runtime_error::runtime_error; };\nstruct LimitError : std::runtime_error { using std::runtime_error::runtime_error; };\n\nRow parse(std::string_view line) {\n    const auto separator = line.find(':');\n    if (separator == std::string_view::npos || separator == 0 || separator > 16)\n        throw FormatError{\"name\"};\n    for (std::size_t i = 0; i < separator; ++i) {\n        const char c = line[i];\n        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')))\n            throw FormatError{\"name\"};\n    }\n    const auto text = line.substr(separator + 1);\n    if (text.empty()) throw FormatError{\"quantity\"};\n    unsigned value{};\n    const auto [end, error] = std::from_chars(text.data(), text.data() + text.size(), value);\n    if (error != std::errc{} || end != text.data() + text.size() || value > 1000)\n        throw FormatError{\"quantity\"};\n    return Row{std::string{line.substr(0, separator)}, value};\n}\n\n// Memory transaction: old rows stay intact on any exception before swap.\n// The borrowed stream is consumed, not rewound. No filesystem transaction.\nvoid replace(std::istream& input, std::vector<Row>& rows, std::size_t max_rows = 64) {\n    if (max_rows > 64) throw LimitError{\"max rows\"};\n    std::vector<Row> candidate;\n    std::string line;\n    for (;;) {\n        const auto ch = input.get();\n        if (ch == std::char_traits<char>::eof()) {\n            if (input.bad() || (!input.eof() && input.fail())) throw std::runtime_error{\"read\"};\n            if (line.empty()) break;\n        }\n        if (ch == '\\n' || ch == std::char_traits<char>::eof()) {\n            if (ch == '\\n' && !line.empty() && line.back() == '\\r') line.pop_back();\n            Row row = parse(line);\n            if (candidate.size() == max_rows) throw LimitError{\"rows\"};\n            if (std::any_of(candidate.begin(), candidate.end(),\n                            [&row](const Row& old) { return old.name == row.name; }))\n                throw FormatError{\"duplicate\"};\n            candidate.push_back(std::move(row));\n            line.clear();\n            if (ch == std::char_traits<char>::eof()) break;\n        } else {\n            if (line.size() == 32) throw LimitError{\"line bytes\"};\n            line.push_back(static_cast<char>(ch));\n        }\n    }\n    std::sort(candidate.begin(), candidate.end(),\n              [](const Row& a, const Row& b) { return a.name < b.name; });\n    static_assert(noexcept(rows.swap(candidate))); // std::allocator<Row>, no custom allocator.\n    rows.swap(candidate);\n} // candidate now owns and releases the former rows.\n\nstatic void tests() {\n    std::vector<Row> rows{{\"old\", 9}};\n    const auto old = rows;\n    for (const std::string input : {\"a:1\\na:2\\n\", \"a:1001\\n\", \"a:2x\\n\", \"a:+1\\n\", \"a: 1\\n\", \"\\n\", \":1\\n\"}) {\n        std::istringstream stream{input};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const FormatError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\nb:2\\n\"};\n        bool refused = false;\n        try { replace(stream, rows, 1); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{std::string(33, 'x')};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\n\"};\n        stream.setstate(std::ios::badbit); // Deterministic stream error, no OS failure claimed.\n        bool refused = false;\n        try { replace(stream, rows); } catch (const std::runtime_error&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"z:1000\\r\\na:0\"};\n        replace(stream, rows);\n        assert((rows == std::vector<Row>{{\"a\", 0}, {\"z\", 1000}}));\n    }\n    {\n        std::istringstream stream{\"\"};\n        replace(stream, rows, 0);\n        assert(rows.empty());\n    }\n    std::cout << \"PASS C++: owned rows, strict parse, limits, rollback, stream error, empty\\n\";\n}\n\nint main(int argc, char** argv) {\n    if (argc == 2 && std::string_view{argv[1]} == \"--test\") { tests(); return 0; }\n    if (argc != 1) { std::cerr << \"usage: document-index [--test]\\n\"; return 2; }\n    try {\n        std::vector<Row> rows;\n        replace(std::cin, rows);\n        for (const auto& row : rows) std::cout << row.name << ':' << row.quantity << '\\n';\n        std::cout.flush();\n        return std::cout ? 0 : 1;\n    } catch (const std::exception& error) {\n        std::cerr << \"error: \" << error.what() << '\\n';\n        return 1;\n    }\n}\n",
    task:
        "Compile index.cpp avec c++ -std=c++20 -Wall -Wextra -Wpedantic -Werror index.cpp -o document-index. Lance ./document-index --test. Fournis ensuite sur stdin z:1000 CR LF a:0 sans LF final. Essaie vide, doublon, quantité invalide et longue ligne. Modifie uniquement le test de flux pour activer exceptions(badbit) et vérifie que l’état précédent reste intact lorsque le flux lance directement.",
    example:
        "#include <algorithm>\n#include <cassert>\n#include <charconv>\n#include <cstddef>\n#include <iostream>\n#include <sstream>\n#include <stdexcept>\n#include <string>\n#include <string_view>\n#include <system_error>\n#include <utility>\n#include <vector>\n\n// Complete C++20 lab. No view/reference to a local line is retained.\nstruct Row {\n    std::string name;\n    unsigned quantity;\n    bool operator==(const Row&) const = default;\n};\nstruct FormatError : std::runtime_error { using std::runtime_error::runtime_error; };\nstruct LimitError : std::runtime_error { using std::runtime_error::runtime_error; };\n\nRow parse(std::string_view line) {\n    const auto separator = line.find(':');\n    if (separator == std::string_view::npos || separator == 0 || separator > 16)\n        throw FormatError{\"name\"};\n    for (std::size_t i = 0; i < separator; ++i) {\n        const char c = line[i];\n        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')))\n            throw FormatError{\"name\"};\n    }\n    const auto text = line.substr(separator + 1);\n    if (text.empty()) throw FormatError{\"quantity\"};\n    unsigned value{};\n    const auto [end, error] = std::from_chars(text.data(), text.data() + text.size(), value);\n    if (error != std::errc{} || end != text.data() + text.size() || value > 1000)\n        throw FormatError{\"quantity\"};\n    return Row{std::string{line.substr(0, separator)}, value};\n}\n\n// Memory transaction: old rows stay intact on any exception before swap.\n// The borrowed stream is consumed, not rewound. No filesystem transaction.\nvoid replace(std::istream& input, std::vector<Row>& rows, std::size_t max_rows = 64) {\n    if (max_rows > 64) throw LimitError{\"max rows\"};\n    std::vector<Row> candidate;\n    std::string line;\n    for (;;) {\n        const auto ch = input.get();\n        if (ch == std::char_traits<char>::eof()) {\n            if (input.bad() || (!input.eof() && input.fail())) throw std::runtime_error{\"read\"};\n            if (line.empty()) break;\n        }\n        if (ch == '\\n' || ch == std::char_traits<char>::eof()) {\n            if (ch == '\\n' && !line.empty() && line.back() == '\\r') line.pop_back();\n            Row row = parse(line);\n            if (candidate.size() == max_rows) throw LimitError{\"rows\"};\n            if (std::any_of(candidate.begin(), candidate.end(),\n                            [&row](const Row& old) { return old.name == row.name; }))\n                throw FormatError{\"duplicate\"};\n            candidate.push_back(std::move(row));\n            line.clear();\n            if (ch == std::char_traits<char>::eof()) break;\n        } else {\n            if (line.size() == 32) throw LimitError{\"line bytes\"};\n            line.push_back(static_cast<char>(ch));\n        }\n    }\n    std::sort(candidate.begin(), candidate.end(),\n              [](const Row& a, const Row& b) { return a.name < b.name; });\n    static_assert(noexcept(rows.swap(candidate))); // std::allocator<Row>, no custom allocator.\n    rows.swap(candidate);\n} // candidate now owns and releases the former rows.\n\nstatic void tests() {\n    std::vector<Row> rows{{\"old\", 9}};\n    const auto old = rows;\n    for (const std::string input : {\"a:1\\na:2\\n\", \"a:1001\\n\", \"a:2x\\n\", \"a:+1\\n\", \"a: 1\\n\", \"\\n\", \":1\\n\"}) {\n        std::istringstream stream{input};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const FormatError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\nb:2\\n\"};\n        bool refused = false;\n        try { replace(stream, rows, 1); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{std::string(33, 'x')};\n        bool refused = false;\n        try { replace(stream, rows); } catch (const LimitError&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"a:1\\n\"};\n        stream.setstate(std::ios::badbit); // Deterministic stream error, no OS failure claimed.\n        bool refused = false;\n        try { replace(stream, rows); } catch (const std::runtime_error&) { refused = true; }\n        assert(refused && rows == old);\n    }\n    {\n        std::istringstream stream{\"z:1000\\r\\na:0\"};\n        replace(stream, rows);\n        assert((rows == std::vector<Row>{{\"a\", 0}, {\"z\", 1000}}));\n    }\n    {\n        std::istringstream stream{\"\"};\n        replace(stream, rows, 0);\n        assert(rows.empty());\n    }\n    std::cout << \"PASS C++: owned rows, strict parse, limits, rollback, stream error, empty\\n\";\n}\n\nint main(int argc, char** argv) {\n    if (argc == 2 && std::string_view{argv[1]} == \"--test\") { tests(); return 0; }\n    if (argc != 1) { std::cerr << \"usage: document-index [--test]\\n\"; return 2; }\n    try {\n        std::vector<Row> rows;\n        replace(std::cin, rows);\n        for (const auto& row : rows) std::cout << row.name << ':' << row.quantity << '\\n';\n        std::cout.flush();\n        return std::cout ? 0 : 1;\n    } catch (const std::exception& error) {\n        std::cerr << \"error: \" << error.what() << '\\n';\n        return 1;\n    }\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Importer des objets possédés avec une garantie forte ciblée",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Depuis le cahier des charges, sépare parser.hpp/parser.cpp, index et CLI. Ajoute recherche par nom puis un export dans un fichier temporaire avec politique de remplacement propre à l’OS. Teste les erreurs d’ouverture, d’écriture, de flush, de fermeture et de renommage. Fournis une revue des garanties exactes et un benchmark documenté ; aucune transaction disque ni synchronisation concurrente n’est acquise par le présent import.",
    estimatedMinutes: 100,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "C++",
    documentTopics: [
      "cpp-reference-a892fb5cd58adc74accf",
      "cpp-reference-19f57963cf64901790f9",
      "cpp-reference-481684c3d4c2d60a5d59",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Structures, copie/déplacement, RAII, vector, itérateurs, exceptions et parseur précédent sont acquis. Une lambda est une petite fonction : [&row] capture la Row courante par référence, (const Row& old) son entrée et return old.name==row.name son résultat. any_of demande si un élément convient. std::move autorise le transfert de la Row locale ; aucun alias de ses caractères n’est conservé. auto [end,error] décompose les deux champs du résultat. | IDs : cpp-native-from-chars, cpp-pro-3-1, cpp-pro-4-1, cpp-pro-5-1, cpp-pro-7-1, cpp-pro-8-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "input.get rend un int_type pour distinguer EOF des octets. bad() et l’échec sans eof() signalent une erreur avant engagement. La ligne est bornée à 32 octets avant LF, donc les 16 lettres, le séparateur et le nombre restent contrôlés. Les doublons sont cherchés dans le candidat et le tri utilise l’ordre strict a.name<b.name. RAII détruit le candidat lors de l’exception. Après swap, ce candidat détient l’ancien index et le libère à sa sortie de portée.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "RAII libère une ressource mais ne rend pas une écriture de fichier durable. Une Row qui conservait string_view vers line deviendrait fragile au prochain clear/append. Une garantie forte pour rows ne promet pas que le flux ne bouge pas. Avec un allocateur personnalisé non compatible, les règles de swap doivent être revues ; la static_assert livrée ne prouve que le cas actuel.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "--test doit annoncer PASS C++: owned rows, strict parse, limits, rollback, stream error, empty avec code 0. Entrée normale : a:0 puis z:1000. Vide : aucune ligne. Doublon ou mauvais nombre : diagnostic error et code 1. Les essais à mémoire insuffisante, la chaîne des causes d’E/S et la concurrence ne sont pas exécutés par ce banc.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Depuis le cahier des charges, sépare parser.hpp/parser.cpp, index et CLI. Ajoute recherche par nom puis un export dans un fichier temporaire avec politique de remplacement propre à l’OS. Teste les erreurs d’ouverture, d’écriture, de flush, de fermeture et de renommage. Fournis une revue des garanties exactes et un benchmark documenté ; aucune transaction disque ni synchronisation concurrente n’est acquise par le présent import.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "rust-native-owned-index-project",
    title: "Séparer octets, texte, règles métier et engagement de l’index",
    body:
        "Un import fiable traite plusieurs contrats : limite des octets, validité UTF-8, syntaxe des lignes, domaine des nombres, unicité des noms, puis remplacement de l’état. Le projet utilise seulement std. Les chaînes du candidat sont possédées ; elles restent utilisables après destruction du tampon lu. Result conserve Format(ligne), Duplicate(ligne), Limit et Io(kind) sans transformer un refus attendu en panic. La possession et le compilateur évitent certains accès mémoire invalides mais ne prouvent pas la logique du format.",
    question: "Pourquoi transformer name en chaîne possédée dans Row ?",
    answers: [
      "Pour que la ligne finale survive au tampon d’entrée sans emprunt expiré",
      "Pour rendre toutes les allocations infaillibles",
      "Pour ignorer UTF-8",
    ],
    correct: 0,
    explanation:
        "Le candidat doit survivre à text et bytes. Une String possède ses caractères alors que &str ne les possède pas.",
    starter:
        "// Rust 2021, standard library only. Compile and test commands in README.md.\nuse std::io::{self, Read, Write};\n\n#[derive(Debug, PartialEq, Eq)]\nstruct Row { name: String, quantity: u32 }\n#[derive(Debug, PartialEq, Eq)]\nenum ImportError { Limit, Format(usize), Duplicate(usize), Io(io::ErrorKind) }\n\nfn parse(text: &str) -> Result<Vec<Row>, ImportError> {\n    if text.len() > 4096 { return Err(ImportError::Limit); }\n    let mut candidate: Vec<Row> = Vec::new();\n    if text.is_empty() { return Ok(candidate); }\n    for (index, raw) in text.split_inclusive('\\n').enumerate() {\n        let line_number = index + 1;\n        let line = if let Some(without_lf) = raw.strip_suffix('\\n') {\n            without_lf.strip_suffix('\\r').unwrap_or(without_lf)\n        } else { raw };\n        if line.len() > 32 || candidate.len() == 64 { return Err(ImportError::Limit); }\n        let (name, number) = line.split_once(':').ok_or(ImportError::Format(line_number))?;\n        if name.is_empty() || name.len() > 16 || !name.bytes().all(|b| b.is_ascii_alphabetic())\n            || number.is_empty() || !number.bytes().all(|b| b.is_ascii_digit()) {\n            return Err(ImportError::Format(line_number));\n        }\n        let quantity = number.parse::<u32>().map_err(|_| ImportError::Format(line_number))?;\n        if quantity > 1000 { return Err(ImportError::Format(line_number)); }\n        if candidate.iter().any(|row| row.name == name) { return Err(ImportError::Duplicate(line_number)); }\n        candidate.push(Row { name: name.to_owned(), quantity });\n    }\n    candidate.sort_by(|a, b| a.name.cmp(&b.name));\n    Ok(candidate)\n}\n\nfn replace(reader: impl Read, rows: &mut Vec<Row>) -> Result<(), ImportError> {\n    let mut bytes = Vec::new();\n    // Reads at most limit+1 before detecting excess; does not trust metadata.\n    reader.take(4097).read_to_end(&mut bytes).map_err(|e| ImportError::Io(e.kind()))?;\n    if bytes.len() > 4096 { return Err(ImportError::Limit); }\n    let text = std::str::from_utf8(&bytes).map_err(|_| ImportError::Format(1))?;\n    let candidate = parse(text)?;\n    *rows = candidate; // Commit only after all fallible validation is over.\n    Ok(())\n}\n\nfn main() {\n    let mut rows = Vec::new();\n    let result = replace(io::stdin().lock(), &mut rows);\n    if let Err(error) = result { eprintln!(\"error: {error:?}\"); std::process::exit(1); }\n    let mut output = io::stdout().lock();\n    for row in rows {\n        if writeln!(output, \"{}:{}\", row.name, row.quantity).is_err() { std::process::exit(1); }\n    }\n    if output.flush().is_err() { std::process::exit(1); }\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    struct Broken;\n    impl Read for Broken {\n        fn read(&mut self, _: &mut [u8]) -> io::Result<usize> { Err(io::Error::from(io::ErrorKind::Other)) }\n    }\n    #[test]\n    fn import_owns_names_and_sorts() {\n        let source = String::from(\"z:1000\\r\\na:0\");\n        let mut rows = Vec::new();\n        replace(source.as_bytes(), &mut rows).unwrap();\n        drop(source);\n        assert_eq!(rows, vec![Row {name: \"a\".into(), quantity: 0}, Row {name: \"z\".into(), quantity: 1000}]);\n    }\n    #[test]\n    fn errors_keep_previous_owner() {\n        let mut rows = vec![Row { name: \"old\".into(), quantity: 9 }];\n        for text in [\"a:1\\na:2\\n\", \"a:+1\\n\", \"a: 1\\n\", \"a:1001\\n\", \"a:1x\\n\", \"\\n\", \":1\\n\", \"a:1\\r\"] {\n            assert!(replace(text.as_bytes(), &mut rows).is_err());\n            assert_eq!(rows[0].name, \"old\");\n            assert_eq!(rows[0].quantity, 9);\n        }\n        assert!(replace(&[0xff][..], &mut rows).is_err());\n        assert_eq!(replace(Broken, &mut rows), Err(ImportError::Io(io::ErrorKind::Other)));\n        assert_eq!(rows[0].name, \"old\");\n    }\n    #[test]\n    fn limits_and_empty_are_distinct() {\n        let mut rows = vec![Row {name: \"old\".into(), quantity: 9}];\n        assert_eq!(replace(&vec![b'0'; 4097][..], &mut rows), Err(ImportError::Limit));\n        assert_eq!(rows[0].name, \"old\");\n        replace(&b\"\"[..], &mut rows).unwrap();\n        assert!(rows.is_empty());\n    }\n}\n",
    solution:
        "// Rust 2021, standard library only. Compile and test commands in README.md.\nuse std::io::{self, Read, Write};\n\n#[derive(Debug, PartialEq, Eq)]\nstruct Row { name: String, quantity: u32 }\n#[derive(Debug, PartialEq, Eq)]\nenum ImportError { Limit, Format(usize), Duplicate(usize), Io(io::ErrorKind) }\n\nfn parse(text: &str) -> Result<Vec<Row>, ImportError> {\n    if text.len() > 4096 { return Err(ImportError::Limit); }\n    let mut candidate: Vec<Row> = Vec::new();\n    if text.is_empty() { return Ok(candidate); }\n    for (index, raw) in text.split_inclusive('\\n').enumerate() {\n        let line_number = index + 1;\n        let line = if let Some(without_lf) = raw.strip_suffix('\\n') {\n            without_lf.strip_suffix('\\r').unwrap_or(without_lf)\n        } else { raw };\n        if line.len() > 32 || candidate.len() == 64 { return Err(ImportError::Limit); }\n        let (name, number) = line.split_once(':').ok_or(ImportError::Format(line_number))?;\n        if name.is_empty() || name.len() > 16 || !name.bytes().all(|b| b.is_ascii_alphabetic())\n            || number.is_empty() || !number.bytes().all(|b| b.is_ascii_digit()) {\n            return Err(ImportError::Format(line_number));\n        }\n        let quantity = number.parse::<u32>().map_err(|_| ImportError::Format(line_number))?;\n        if quantity > 1000 { return Err(ImportError::Format(line_number)); }\n        if candidate.iter().any(|row| row.name == name) { return Err(ImportError::Duplicate(line_number)); }\n        candidate.push(Row { name: name.to_owned(), quantity });\n    }\n    candidate.sort_by(|a, b| a.name.cmp(&b.name));\n    Ok(candidate)\n}\n\nfn replace(reader: impl Read, rows: &mut Vec<Row>) -> Result<(), ImportError> {\n    let mut bytes = Vec::new();\n    // Reads at most limit+1 before detecting excess; does not trust metadata.\n    reader.take(4097).read_to_end(&mut bytes).map_err(|e| ImportError::Io(e.kind()))?;\n    if bytes.len() > 4096 { return Err(ImportError::Limit); }\n    let text = std::str::from_utf8(&bytes).map_err(|_| ImportError::Format(1))?;\n    let candidate = parse(text)?;\n    *rows = candidate; // Commit only after all fallible validation is over.\n    Ok(())\n}\n\nfn main() {\n    let mut rows = Vec::new();\n    let result = replace(io::stdin().lock(), &mut rows);\n    if let Err(error) = result { eprintln!(\"error: {error:?}\"); std::process::exit(1); }\n    let mut output = io::stdout().lock();\n    for row in rows {\n        if writeln!(output, \"{}:{}\", row.name, row.quantity).is_err() { std::process::exit(1); }\n    }\n    if output.flush().is_err() { std::process::exit(1); }\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    struct Broken;\n    impl Read for Broken {\n        fn read(&mut self, _: &mut [u8]) -> io::Result<usize> { Err(io::Error::from(io::ErrorKind::Other)) }\n    }\n    #[test]\n    fn import_owns_names_and_sorts() {\n        let source = String::from(\"z:1000\\r\\na:0\");\n        let mut rows = Vec::new();\n        replace(source.as_bytes(), &mut rows).unwrap();\n        drop(source);\n        assert_eq!(rows, vec![Row {name: \"a\".into(), quantity: 0}, Row {name: \"z\".into(), quantity: 1000}]);\n    }\n    #[test]\n    fn errors_keep_previous_owner() {\n        let mut rows = vec![Row { name: \"old\".into(), quantity: 9 }];\n        for text in [\"a:1\\na:2\\n\", \"a:+1\\n\", \"a: 1\\n\", \"a:1001\\n\", \"a:1x\\n\", \"\\n\", \":1\\n\", \"a:1\\r\"] {\n            assert!(replace(text.as_bytes(), &mut rows).is_err());\n            assert_eq!(rows[0].name, \"old\");\n            assert_eq!(rows[0].quantity, 9);\n        }\n        assert!(replace(&[0xff][..], &mut rows).is_err());\n        assert_eq!(replace(Broken, &mut rows), Err(ImportError::Io(io::ErrorKind::Other)));\n        assert_eq!(rows[0].name, \"old\");\n    }\n    #[test]\n    fn limits_and_empty_are_distinct() {\n        let mut rows = vec![Row {name: \"old\".into(), quantity: 9}];\n        assert_eq!(replace(&vec![b'0'; 4097][..], &mut rows), Err(ImportError::Limit));\n        assert_eq!(rows[0].name, \"old\");\n        replace(&b\"\"[..], &mut rows).unwrap();\n        assert!(rows.is_empty());\n    }\n}\n",
    task:
        "Avec Rust déjà disponible, relève rustc -vV. Compile rustc --edition=2021 -D warnings index.rs -o index puis rustc --edition=2021 -D warnings --test index.rs -o index-tests. Lance les tests. Envoie z:1000 CR LF a:0 sur stdin et compare la sortie. Compile séparément borrow_fail.rs : l’usage de la vue après push_str doit être refusé ; déplace sa dernière lecture avant la mutation pour corriger le conflit.",
    example:
        "// Rust 2021, standard library only. Compile and test commands in README.md.\nuse std::io::{self, Read, Write};\n\n#[derive(Debug, PartialEq, Eq)]\nstruct Row { name: String, quantity: u32 }\n#[derive(Debug, PartialEq, Eq)]\nenum ImportError { Limit, Format(usize), Duplicate(usize), Io(io::ErrorKind) }\n\nfn parse(text: &str) -> Result<Vec<Row>, ImportError> {\n    if text.len() > 4096 { return Err(ImportError::Limit); }\n    let mut candidate: Vec<Row> = Vec::new();\n    if text.is_empty() { return Ok(candidate); }\n    for (index, raw) in text.split_inclusive('\\n').enumerate() {\n        let line_number = index + 1;\n        let line = if let Some(without_lf) = raw.strip_suffix('\\n') {\n            without_lf.strip_suffix('\\r').unwrap_or(without_lf)\n        } else { raw };\n        if line.len() > 32 || candidate.len() == 64 { return Err(ImportError::Limit); }\n        let (name, number) = line.split_once(':').ok_or(ImportError::Format(line_number))?;\n        if name.is_empty() || name.len() > 16 || !name.bytes().all(|b| b.is_ascii_alphabetic())\n            || number.is_empty() || !number.bytes().all(|b| b.is_ascii_digit()) {\n            return Err(ImportError::Format(line_number));\n        }\n        let quantity = number.parse::<u32>().map_err(|_| ImportError::Format(line_number))?;\n        if quantity > 1000 { return Err(ImportError::Format(line_number)); }\n        if candidate.iter().any(|row| row.name == name) { return Err(ImportError::Duplicate(line_number)); }\n        candidate.push(Row { name: name.to_owned(), quantity });\n    }\n    candidate.sort_by(|a, b| a.name.cmp(&b.name));\n    Ok(candidate)\n}\n\nfn replace(reader: impl Read, rows: &mut Vec<Row>) -> Result<(), ImportError> {\n    let mut bytes = Vec::new();\n    // Reads at most limit+1 before detecting excess; does not trust metadata.\n    reader.take(4097).read_to_end(&mut bytes).map_err(|e| ImportError::Io(e.kind()))?;\n    if bytes.len() > 4096 { return Err(ImportError::Limit); }\n    let text = std::str::from_utf8(&bytes).map_err(|_| ImportError::Format(1))?;\n    let candidate = parse(text)?;\n    *rows = candidate; // Commit only after all fallible validation is over.\n    Ok(())\n}\n\nfn main() {\n    let mut rows = Vec::new();\n    let result = replace(io::stdin().lock(), &mut rows);\n    if let Err(error) = result { eprintln!(\"error: {error:?}\"); std::process::exit(1); }\n    let mut output = io::stdout().lock();\n    for row in rows {\n        if writeln!(output, \"{}:{}\", row.name, row.quantity).is_err() { std::process::exit(1); }\n    }\n    if output.flush().is_err() { std::process::exit(1); }\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    struct Broken;\n    impl Read for Broken {\n        fn read(&mut self, _: &mut [u8]) -> io::Result<usize> { Err(io::Error::from(io::ErrorKind::Other)) }\n    }\n    #[test]\n    fn import_owns_names_and_sorts() {\n        let source = String::from(\"z:1000\\r\\na:0\");\n        let mut rows = Vec::new();\n        replace(source.as_bytes(), &mut rows).unwrap();\n        drop(source);\n        assert_eq!(rows, vec![Row {name: \"a\".into(), quantity: 0}, Row {name: \"z\".into(), quantity: 1000}]);\n    }\n    #[test]\n    fn errors_keep_previous_owner() {\n        let mut rows = vec![Row { name: \"old\".into(), quantity: 9 }];\n        for text in [\"a:1\\na:2\\n\", \"a:+1\\n\", \"a: 1\\n\", \"a:1001\\n\", \"a:1x\\n\", \"\\n\", \":1\\n\", \"a:1\\r\"] {\n            assert!(replace(text.as_bytes(), &mut rows).is_err());\n            assert_eq!(rows[0].name, \"old\");\n            assert_eq!(rows[0].quantity, 9);\n        }\n        assert!(replace(&[0xff][..], &mut rows).is_err());\n        assert_eq!(replace(Broken, &mut rows), Err(ImportError::Io(io::ErrorKind::Other)));\n        assert_eq!(rows[0].name, \"old\");\n    }\n    #[test]\n    fn limits_and_empty_are_distinct() {\n        let mut rows = vec![Row {name: \"old\".into(), quantity: 9}];\n        assert_eq!(replace(&vec![b'0'; 4097][..], &mut rows), Err(ImportError::Limit));\n        assert_eq!(rows[0].name, \"old\");\n        replace(&b\"\"[..], &mut rows).unwrap();\n        assert!(rows.is_empty());\n    }\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Séparer octets, texte, règles métier et engagement de l’index",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Recrée le programme depuis son format, puis ajoute un chemin CLI à la place de stdin et une interface de bibliothèque sans process::exit. Écris un lecteur qui échoue après une première ligne et prouve que l’ancien index ne change pas. Ajoute export versionné, lecture après export et revue des limites. La sérialisation riche, le service concurrent, l’arrêt des travailleurs et la durabilité sur disque restent à réaliser séparément.",
    estimatedMinutes: 100,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Rust",
    documentTopics: [
      "rust-book-42797440e462fcabd515",
      "rust-book-4250d9db9253e84e23a8",
      "rust-book-1f69ddeb3f664a853bf6",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "String, &str, Vec, structures, match, Result, ? et traits sont acquis. derive(Debug,PartialEq,Eq) demande au compilateur les opérations d’affichage de diagnostic et d’égalité utilisées dans les tests. impl Read accepte un lecteur de n’importe quel type implémentant ce trait. map_err(|e| ...) transforme une erreur avec une closure, petite fonction anonyme. iter().any teste un prédicat sur des emprunts. to_owned copie un &str dans une String possédée. | IDs : rust-pro-3-1, rust-pro-4-1, rust-pro-5-1, rust-pro-6-1, rust-pro-7-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "take(4097) emprunte la consommation du lecteur et lit au plus limite+1 octets, sans faire confiance à une taille de fichier annoncée. from_utf8 refuse les octets invalides avant parse. split_inclusive conserve LF, ce qui permet de ne retirer CR que dans CRLF. split_once emprunte les deux champs. Les noms ASCII sont validés par octets ; une lettre Unicode est refusée par ce format précis. Le candidat est trié avant *rows=candidate. ? propage chaque erreur avant ce dernier engagement.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "read_to_string non borné pourrait allouer bien plus que la limite métier. unwrap dans le chemin de production convertirait un refus attendu en arrêt. Les unwrap des tests signalent une violation des attentes du banc. Les allocations std peuvent encore avorter en manque de mémoire ; cette version ne promet pas une récupération OOM ni une validation détaillée du numéro de ligne UTF-8 invalide.",
        code: "",
      ),
      LessonSection(
        "Diagnostic de compilation négatif",
        "Ce fichier est volontairement refusé et ne doit pas être exécuté. L’emprunt partagé est encore utilisé après la demande de mutation.",
        code:
            "// Compile-fail lab: must be refused with an overlapping-borrow diagnostic.\nfn main() {\n    let mut text = String::from(\"atelier\");\n    let view: &str = &text;\n    text.push_str(\"-1\");\n    println!(\"{view}\");\n}\n",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Trois tests livrés : import_owns_names_and_sorts, errors_keep_previous_owner, limits_and_empty_are_distinct. Entrée normale : a:0 puis z:1000 ; vide : aucune ligne ; octet 0xff : Format(1), code 1 ; doublon à la deuxième ligne : Duplicate(2), code 1. borrow_fail doit échouer à la compilation sur le conflit d’emprunts, pas être lancé. Les résultats restent attendus jusqu’à une campagne Rust possible.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Recrée le programme depuis son format, puis ajoute un chemin CLI à la place de stdin et une interface de bibliothèque sans process::exit. Écris un lecteur qui échoue après une première ligne et prouve que l’ancien index ne change pas. Ajoute export versionné, lecture après export et revue des limites. La sérialisation riche, le service concurrent, l’arrêt des travailleurs et la durabilité sur disque restent à réaliser séparément.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "rust-native-future-poll",
    title: "Construire une Future et observer Pending puis Ready",
    body:
        "Une Future est une valeur représentant un calcul qui peut être incomplet. La créer ne lance pas un travail indépendant : un conducteur doit appeler poll ou un exécuteur doit la faire progresser. Poll::Pending signifie qu’elle n’a pas fini ; Poll::Ready contient sa sortie. Le Context fournit un Waker pour demander un nouvel examen lorsque le travail peut avancer. Dans ce premier laboratoire, deux appels manuels explicitement ordonnés servent de conducteur déterministe ; ils ne constituent pas un runtime réseau.",
    question: "Quel composant fait progresser la Future ?",
    answers: [
      "Le conducteur ou l’exécuteur qui appelle poll",
      "Sa seule création",
      "Le mot clé mut sans aucun appel",
    ],
    correct: 0,
    explanation:
        "La future est inerte tant qu’aucun poll ne l’examine. Une notification invite à un prochain poll, elle n’exécute pas le calcul.",
    starter:
        "// Rust 2021. First manual Future, no runtime or I/O dependency.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::task::{Context, Poll, Wake, Waker};\n\nstruct Notification;\nimpl Wake for Notification { fn wake(self: Arc<Self>) {} }\nstruct YieldOnce { yielded: bool }\nimpl Future for YieldOnce {\n    type Output = u32;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<u32> {\n        let state = self.get_mut(); // YieldOnce is Unpin, it contains only bool.\n        if state.yielded { Poll::Ready(7) }\n        else {\n            state.yielded = true;\n            context.waker().wake_by_ref();\n            Poll::Pending\n        }\n    }\n}\nfn main() {\n    let waker = Waker::from(Arc::new(Notification));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(YieldOnce { yielded: false });\n    assert!(future.as_mut().poll(&mut context).is_pending());\n    assert_eq!(future.as_mut().poll(&mut context), Poll::Ready(7));\n    // Manual deterministic two-step driver; never repoll after Ready.\n    println!(\"Pending puis Ready(7)\");\n}\n",
    solution:
        "// Rust 2021. First manual Future, no runtime or I/O dependency.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::task::{Context, Poll, Wake, Waker};\n\nstruct Notification;\nimpl Wake for Notification { fn wake(self: Arc<Self>) {} }\nstruct YieldOnce { yielded: bool }\nimpl Future for YieldOnce {\n    type Output = u32;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<u32> {\n        let state = self.get_mut(); // YieldOnce is Unpin, it contains only bool.\n        if state.yielded { Poll::Ready(7) }\n        else {\n            state.yielded = true;\n            context.waker().wake_by_ref();\n            Poll::Pending\n        }\n    }\n}\nfn main() {\n    let waker = Waker::from(Arc::new(Notification));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(YieldOnce { yielded: false });\n    assert!(future.as_mut().poll(&mut context).is_pending());\n    assert_eq!(future.as_mut().poll(&mut context), Poll::Ready(7));\n    // Manual deterministic two-step driver; never repoll after Ready.\n    println!(\"Pending puis Ready(7)\");\n}\n",
    task:
        "Compile yield_once.rs avec rustc --edition=2021 -D warnings yield_once.rs -o yield-once puis lance. Prédis le premier Poll, la mutation de yielded et le second Poll avant chaque appel. Remplace la sortie 7 par 0 puis actualise l’assertion. Ne fais pas de troisième poll après Ready : le contrat général d’une Future ne le garantit pas.",
    example:
        "// Rust 2021. First manual Future, no runtime or I/O dependency.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::task::{Context, Poll, Wake, Waker};\n\nstruct Notification;\nimpl Wake for Notification { fn wake(self: Arc<Self>) {} }\nstruct YieldOnce { yielded: bool }\nimpl Future for YieldOnce {\n    type Output = u32;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<u32> {\n        let state = self.get_mut(); // YieldOnce is Unpin, it contains only bool.\n        if state.yielded { Poll::Ready(7) }\n        else {\n            state.yielded = true;\n            context.waker().wake_by_ref();\n            Poll::Pending\n        }\n    }\n}\nfn main() {\n    let waker = Waker::from(Arc::new(Notification));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(YieldOnce { yielded: false });\n    assert!(future.as_mut().poll(&mut context).is_pending());\n    assert_eq!(future.as_mut().poll(&mut context), Poll::Ready(7));\n    // Manual deterministic two-step driver; never repoll after Ready.\n    println!(\"Pending puis Ready(7)\");\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Construire une Future et observer Pending puis Ready",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Écris une Future qui produit 9 après trois étapes explicites, avec un état enum. Dessine chaque transition et place la notification seulement lorsque le prochain poll peut avancer. Sépare un conducteur de tests déterministe d’un exécuteur qui attend réellement une notification.",
    estimatedMinutes: 50,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Rust",
    documentTopics: [
      "rust-book-b92c88713c1d29e02dca",
      "rust-book-df758b68c7147dfaaba2",
      "https://doc.rust-lang.org/std/task/trait.Wake.html",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Les traits et types associés sont acquis : impl Future for YieldOnce choisit Output=u32. Self désigne le type de cette implémentation. Pin<&mut Self> porte le contrat de stabilité du pointeur pour des futures qui peuvent dépendre de leur adresse. YieldOnce ne contient que bool et est Unpin ; get_mut est donc sûr. Box::pin alloue et conserve la future derrière un pointeur épinglé ; as_mut fournit l’emprunt requis. Arc possède de manière partagée la Notification ; Wake permet de construire Waker sans code unsafe. | IDs : rust-pro-6-1, rust-pro-8-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "Le type associé Output nomme le résultat de Ready. Le bool garde l’état entre appels. La notification indique au conducteur qu’une nouvelle étape est possible, mais elle ne lance pas elle-même poll. L’implémentation de Wake ne consomme pas les données de la future ; son Arc ne contient que l’objet de notification. Aucun polling en boucle serrée n’est nécessaire pour ce scénario de deux étapes.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Confondre Pending et une erreur conduirait à abandonner un calcul encore valide. Un Waker ne rend pas la fonction poll préemptible. Épingler une Box stabilise la valeur pointée pour son contrat ; Unpin autorise les accès sûrs de notre type sans champs autoréférents. Ce laboratoire ne généralise pas à toute structure contenant des pointeurs internes.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Le premier poll retourne Pending après yielded=true et une notification. Le second retourne Ready(7). stdout : Pending puis Ready(7), code 0. Le Waker de Notification est volontairement sans effet : les deux appels du pilote sont explicites ; ce modèle ne sert pas à attendre des événements extérieurs.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Écris une Future qui produit 9 après trois étapes explicites, avec un état enum. Dessine chaque transition et place la notification seulement lorsque le prochain poll peut avancer. Sépare un conducteur de tests déterministe d’un exécuteur qui attend réellement une notification.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "rust-pro-9-1",
    title: "Async et annulation",
    body:
        "MiniExec est le petit exécuteur pédagogique de ce laboratoire, version de source livrée avec le cours, sans dépendance externe. Le programme cible Rust stable 1.85 ou ultérieur, édition 2021, et utilise seulement std ; la documentation consultée est identifiée séparément, sa version n’est pas celle d’un compilateur exécuté. run_for possède une future épinglée, attend ses notifications et abandonne à une échéance entre deux poll. Replace prépare un candidat puis l’engage au poll suivant. Détruire la future entre ces étapes conserve l’ancien index. Les effets déjà engagés ne seraient pas annulés par drop.",
    question: "Que garantit drop après Pending dans ce Replace précis ?",
    answers: [
      "Le candidat est détruit et target conserve son ancienne valeur avant engagement",
      "Toutes les opérations extérieures sont automatiquement annulées",
      "Le système interrompt toute instruction longue",
    ],
    correct: 0,
    explanation:
        "Cette garantie vient de la séparation préparation/engagement. Elle n’est pas un rollback universel des effets déjà produits.",
    starter:
        "// MiniExec: a standard-library-only teaching executor, no I/O reactor.\n// Rust 2021, minimum documented lab baseline Rust 1.85, no dependencies.\n// A bounded CPU-only Future with a prepare step and a later commit step.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::sync::atomic::{AtomicBool, Ordering};\nuse std::task::{Context, Poll, Wake, Waker};\nuse std::thread;\nuse std::time::{Duration, Instant};\n\nstruct ThreadWake { thread: thread::Thread, notified: AtomicBool }\nimpl Wake for ThreadWake {\n    fn wake(self: Arc<Self>) { self.wake_by_ref(); }\n    fn wake_by_ref(self: &Arc<Self>) {\n        self.notified.store(true, Ordering::Release);\n        self.thread.unpark();\n    }\n}\n\n// On timeout the boxed future is dropped. Already applied external effects\n// would not be undone; this particular future commits only in its last poll.\nfn run_for<F: Future>(future: F, timeout: Duration) -> Option<F::Output> {\n    let start = Instant::now();\n    let signal = Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) });\n    let waker = Waker::from(Arc::clone(&signal));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(future);\n    loop {\n        if start.elapsed() >= timeout { return None; }\n        if !signal.notified.swap(false, Ordering::Acquire) {\n            thread::park_timeout(Duration::from_millis(1));\n            continue;\n        }\n        match future.as_mut().poll(&mut context) {\n            Poll::Ready(value) => return Some(value),\n            Poll::Pending => thread::park_timeout(Duration::from_millis(1)),\n        }\n    }\n}\n\nstruct Replace<'a> {\n    target: &'a mut Vec<u32>,\n    input: &'a str,\n    prepared: Option<Vec<u32>>,\n    done: bool,\n}\nimpl<'a> Replace<'a> {\n    fn new(target: &'a mut Vec<u32>, input: &'a str) -> Self {\n        Self { target, input, prepared: None, done: false }\n    }\n}\nimpl Future for Replace<'_> {\n    type Output = Result<(), &'static str>;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<Self::Output> {\n        let this = self.get_mut(); // Fields are Unpin; no self-referential pointer.\n        assert!(!this.done, \"poll after Ready violates this Future contract\");\n        if let Some(candidate) = this.prepared.take() {\n            *this.target = candidate;\n            this.done = true;\n            return Poll::Ready(Ok(()));\n        }\n        if this.input.len() > 128 { this.done = true; return Poll::Ready(Err(\"limit\")); }\n        let mut candidate = Vec::new();\n        if !this.input.is_empty() {\n            for field in this.input.split(',') {\n                if field.is_empty() || !field.bytes().all(|b| b.is_ascii_digit()) {\n                    this.done = true; return Poll::Ready(Err(\"format\"));\n                }\n                match field.parse::<u32>() {\n                    Ok(n) => candidate.push(n),\n                    Err(_) => { this.done = true; return Poll::Ready(Err(\"range\")); }\n                }\n            }\n        }\n        this.prepared = Some(candidate);\n        context.waker().wake_by_ref(); // Ask the executor for another poll.\n        Poll::Pending // Cancellation point before target is changed.\n    }\n}\n\nfn main() {\n    let mut values = vec![9];\n    assert_eq!(run_for(async { Replace::new(&mut values, \"1,2\").await }, Duration::from_secs(1)), Some(Ok(())));\n    println!(\"{values:?}\");\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    #[test]\n    fn drop_between_prepare_and_commit_keeps_previous_value() {\n        let mut values = vec![9];\n        let waker = Waker::from(Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) }));\n        let mut context = Context::from_waker(&waker);\n        {\n            let mut future = Box::pin(Replace::new(&mut values, \"1,2\"));\n            assert!(future.as_mut().poll(&mut context).is_pending());\n        }\n        assert_eq!(values, vec![9]);\n    }\n    #[test]\n    fn retry_is_replacement_not_duplicate_append() {\n        let mut values = vec![9];\n        for _ in 0..2 {\n            assert_eq!(run_for(Replace::new(&mut values, \"1,2\"), Duration::from_secs(1)), Some(Ok(())));\n            assert_eq!(values, vec![1, 2]);\n        }\n        assert_eq!(run_for(Replace::new(&mut values, \"?\"), Duration::from_secs(1)), Some(Err(\"format\")));\n        assert_eq!(values, vec![1, 2]);\n    }\n    #[test]\n    fn zero_deadline_never_polls() {\n        let mut values = vec![9];\n        assert_eq!(run_for(Replace::new(&mut values, \"1\"), Duration::ZERO), None);\n        assert_eq!(values, vec![9]);\n    }\n}\n",
    solution:
        "// MiniExec: a standard-library-only teaching executor, no I/O reactor.\n// Rust 2021, minimum documented lab baseline Rust 1.85, no dependencies.\n// A bounded CPU-only Future with a prepare step and a later commit step.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::sync::atomic::{AtomicBool, Ordering};\nuse std::task::{Context, Poll, Wake, Waker};\nuse std::thread;\nuse std::time::{Duration, Instant};\n\nstruct ThreadWake { thread: thread::Thread, notified: AtomicBool }\nimpl Wake for ThreadWake {\n    fn wake(self: Arc<Self>) { self.wake_by_ref(); }\n    fn wake_by_ref(self: &Arc<Self>) {\n        self.notified.store(true, Ordering::Release);\n        self.thread.unpark();\n    }\n}\n\n// On timeout the boxed future is dropped. Already applied external effects\n// would not be undone; this particular future commits only in its last poll.\nfn run_for<F: Future>(future: F, timeout: Duration) -> Option<F::Output> {\n    let start = Instant::now();\n    let signal = Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) });\n    let waker = Waker::from(Arc::clone(&signal));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(future);\n    loop {\n        if start.elapsed() >= timeout { return None; }\n        if !signal.notified.swap(false, Ordering::Acquire) {\n            thread::park_timeout(Duration::from_millis(1));\n            continue;\n        }\n        match future.as_mut().poll(&mut context) {\n            Poll::Ready(value) => return Some(value),\n            Poll::Pending => thread::park_timeout(Duration::from_millis(1)),\n        }\n    }\n}\n\nstruct Replace<'a> {\n    target: &'a mut Vec<u32>,\n    input: &'a str,\n    prepared: Option<Vec<u32>>,\n    done: bool,\n}\nimpl<'a> Replace<'a> {\n    fn new(target: &'a mut Vec<u32>, input: &'a str) -> Self {\n        Self { target, input, prepared: None, done: false }\n    }\n}\nimpl Future for Replace<'_> {\n    type Output = Result<(), &'static str>;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<Self::Output> {\n        let this = self.get_mut(); // Fields are Unpin; no self-referential pointer.\n        assert!(!this.done, \"poll after Ready violates this Future contract\");\n        if let Some(candidate) = this.prepared.take() {\n            *this.target = candidate;\n            this.done = true;\n            return Poll::Ready(Ok(()));\n        }\n        if this.input.len() > 128 { this.done = true; return Poll::Ready(Err(\"limit\")); }\n        let mut candidate = Vec::new();\n        if !this.input.is_empty() {\n            for field in this.input.split(',') {\n                if field.is_empty() || !field.bytes().all(|b| b.is_ascii_digit()) {\n                    this.done = true; return Poll::Ready(Err(\"format\"));\n                }\n                match field.parse::<u32>() {\n                    Ok(n) => candidate.push(n),\n                    Err(_) => { this.done = true; return Poll::Ready(Err(\"range\")); }\n                }\n            }\n        }\n        this.prepared = Some(candidate);\n        context.waker().wake_by_ref(); // Ask the executor for another poll.\n        Poll::Pending // Cancellation point before target is changed.\n    }\n}\n\nfn main() {\n    let mut values = vec![9];\n    assert_eq!(run_for(async { Replace::new(&mut values, \"1,2\").await }, Duration::from_secs(1)), Some(Ok(())));\n    println!(\"{values:?}\");\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    #[test]\n    fn drop_between_prepare_and_commit_keeps_previous_value() {\n        let mut values = vec![9];\n        let waker = Waker::from(Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) }));\n        let mut context = Context::from_waker(&waker);\n        {\n            let mut future = Box::pin(Replace::new(&mut values, \"1,2\"));\n            assert!(future.as_mut().poll(&mut context).is_pending());\n        }\n        assert_eq!(values, vec![9]);\n    }\n    #[test]\n    fn retry_is_replacement_not_duplicate_append() {\n        let mut values = vec![9];\n        for _ in 0..2 {\n            assert_eq!(run_for(Replace::new(&mut values, \"1,2\"), Duration::from_secs(1)), Some(Ok(())));\n            assert_eq!(values, vec![1, 2]);\n        }\n        assert_eq!(run_for(Replace::new(&mut values, \"?\"), Duration::from_secs(1)), Some(Err(\"format\")));\n        assert_eq!(values, vec![1, 2]);\n    }\n    #[test]\n    fn zero_deadline_never_polls() {\n        let mut values = vec![9];\n        assert_eq!(run_for(Replace::new(&mut values, \"1\"), Duration::ZERO), None);\n        assert_eq!(values, vec![9]);\n    }\n}\n",
    task:
        "Enregistre async_cancel.rs sans autre crate. Compile rustc --edition=2021 -D warnings async_cancel.rs -o async-cancel et rustc --edition=2021 -D warnings --test async_cancel.rs -o async-tests. Lance les tests et le programme. Trace le test de drop après Pending, l’échéance zéro et les deux remplacements identiques. Ajoute un test qui abandonne avant le premier poll, puis un champ numérique hors plage. Aucun réseau ni délai réel d’E/S ne doit être simulé par un message inventé.",
    example:
        "// MiniExec: a standard-library-only teaching executor, no I/O reactor.\n// Rust 2021, minimum documented lab baseline Rust 1.85, no dependencies.\n// A bounded CPU-only Future with a prepare step and a later commit step.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::sync::atomic::{AtomicBool, Ordering};\nuse std::task::{Context, Poll, Wake, Waker};\nuse std::thread;\nuse std::time::{Duration, Instant};\n\nstruct ThreadWake { thread: thread::Thread, notified: AtomicBool }\nimpl Wake for ThreadWake {\n    fn wake(self: Arc<Self>) { self.wake_by_ref(); }\n    fn wake_by_ref(self: &Arc<Self>) {\n        self.notified.store(true, Ordering::Release);\n        self.thread.unpark();\n    }\n}\n\n// On timeout the boxed future is dropped. Already applied external effects\n// would not be undone; this particular future commits only in its last poll.\nfn run_for<F: Future>(future: F, timeout: Duration) -> Option<F::Output> {\n    let start = Instant::now();\n    let signal = Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) });\n    let waker = Waker::from(Arc::clone(&signal));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(future);\n    loop {\n        if start.elapsed() >= timeout { return None; }\n        if !signal.notified.swap(false, Ordering::Acquire) {\n            thread::park_timeout(Duration::from_millis(1));\n            continue;\n        }\n        match future.as_mut().poll(&mut context) {\n            Poll::Ready(value) => return Some(value),\n            Poll::Pending => thread::park_timeout(Duration::from_millis(1)),\n        }\n    }\n}\n\nstruct Replace<'a> {\n    target: &'a mut Vec<u32>,\n    input: &'a str,\n    prepared: Option<Vec<u32>>,\n    done: bool,\n}\nimpl<'a> Replace<'a> {\n    fn new(target: &'a mut Vec<u32>, input: &'a str) -> Self {\n        Self { target, input, prepared: None, done: false }\n    }\n}\nimpl Future for Replace<'_> {\n    type Output = Result<(), &'static str>;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<Self::Output> {\n        let this = self.get_mut(); // Fields are Unpin; no self-referential pointer.\n        assert!(!this.done, \"poll after Ready violates this Future contract\");\n        if let Some(candidate) = this.prepared.take() {\n            *this.target = candidate;\n            this.done = true;\n            return Poll::Ready(Ok(()));\n        }\n        if this.input.len() > 128 { this.done = true; return Poll::Ready(Err(\"limit\")); }\n        let mut candidate = Vec::new();\n        if !this.input.is_empty() {\n            for field in this.input.split(',') {\n                if field.is_empty() || !field.bytes().all(|b| b.is_ascii_digit()) {\n                    this.done = true; return Poll::Ready(Err(\"format\"));\n                }\n                match field.parse::<u32>() {\n                    Ok(n) => candidate.push(n),\n                    Err(_) => { this.done = true; return Poll::Ready(Err(\"range\")); }\n                }\n            }\n        }\n        this.prepared = Some(candidate);\n        context.waker().wake_by_ref(); // Ask the executor for another poll.\n        Poll::Pending // Cancellation point before target is changed.\n    }\n}\n\nfn main() {\n    let mut values = vec![9];\n    assert_eq!(run_for(async { Replace::new(&mut values, \"1,2\").await }, Duration::from_secs(1)), Some(Ok(())));\n    println!(\"{values:?}\");\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    #[test]\n    fn drop_between_prepare_and_commit_keeps_previous_value() {\n        let mut values = vec![9];\n        let waker = Waker::from(Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) }));\n        let mut context = Context::from_waker(&waker);\n        {\n            let mut future = Box::pin(Replace::new(&mut values, \"1,2\"));\n            assert!(future.as_mut().poll(&mut context).is_pending());\n        }\n        assert_eq!(values, vec![9]);\n    }\n    #[test]\n    fn retry_is_replacement_not_duplicate_append() {\n        let mut values = vec![9];\n        for _ in 0..2 {\n            assert_eq!(run_for(Replace::new(&mut values, \"1,2\"), Duration::from_secs(1)), Some(Ok(())));\n            assert_eq!(values, vec![1, 2]);\n        }\n        assert_eq!(run_for(Replace::new(&mut values, \"?\"), Duration::from_secs(1)), Some(Err(\"format\")));\n        assert_eq!(values, vec![1, 2]);\n    }\n    #[test]\n    fn zero_deadline_never_polls() {\n        let mut values = vec![9];\n        assert_eq!(run_for(Replace::new(&mut values, \"1\"), Duration::ZERO), None);\n        assert_eq!(values, vec![9]);\n    }\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Async et annulation",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Construis sans suivre la solution une opération avec un effet extérieur simulé par un journal en mémoire, une clé d’idempotence et un point d’annulation documenté. Teste abandon avant préparation, après préparation et après engagement. Pour un vrai service, choisis ensuite un runtime nommé et une version/dépendances explicites, puis vérifie délais, annulation et reprise sur ses vraies E/S. Ce service externe demeure un objectif ouvert du parcours.",
    estimatedMinutes: 90,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Rust",
    documentTopics: [
      "rust-book-a5eb51d451a59c7fcea1",
      "rust-book-b92c88713c1d29e02dca",
      "https://doc.rust-lang.org/std/future/trait.Future.html",
      "https://doc.rust-lang.org/std/task/trait.Wake.html",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Future/Poll/Context/Waker/Pin sont acquis dans l’étape précédente. Une durée 'a relie les emprunts de target et input à la vie de Replace sans prolonger ces données. Option<Vec<u32>> porte un candidat absent ou prêt ; take le déplace en laissant None. AtomicBool échange le drapeau de notification ; Release à l’écriture et Acquire à la lecture rendent la notification visible. Cette synchronisation porte le drapeau, pas une permission de partager target sans protection. thread::park_timeout reçoit ici une durée demandée d’une milliseconde et peut revenir plus tôt, notamment sur notification ou réveil parasite. L’ordonnancement et la granularité de la plateforme peuvent retarder la reprise ; cette durée n’est pas une borne réelle garantie entre deux contrôles. Instant mesure une durée monotone. | IDs : rust-native-future-poll, rust-native-owned-index-project, rust-pro-8-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "run_for est le point de conduite, appelé depuis un main ordinaire. async { Replace::new(...).await } produit une future dont await délègue à la future intérieure ; main n’est pas déclaré async. ThreadWake positionne le drapeau et réveille le thread. Le conducteur ne repoll que si une notification est disponible. Replace valide au plus 128 octets, garde le Vec dans prepared, notifie puis rend Pending. Le second poll transfère le candidat dans target et rend Ready. Le bool done interdit de repoll après la fin. L’annulation par destruction libère le candidat et termine les emprunts.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Un calcul long dans poll bloque le conducteur. MiniExec ne fournit ni réacteur de sockets, ni parallélisme, ni fairness entre tâches, ni support des appels imbriqués ; ne l’utilise pas comme runtime serveur. Une reprise par remplacement est idempotente pour ce Vec, pas pour une écriture réseau ou un paiement. Le drapeau évite de repoll toutes les millisecondes une future silencieuse ; un timeout de park ne constitue pas une notification.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "main attend [1, 2], code 0. Les trois tests livrés vérifient : drop après préparation laisse [9] ; deux reprises réussies donnent toujours [1,2] sans doublon ; durée zéro donne None et laisse [9]. La mauvaise entrée ? donne Some(Err(format)) en conservant [1,2]. L’échéance est observée entre deux poll ; un poll long, la préemption et la granularité d’attente peuvent retarder ce contrôle. MiniExec ne garantit pas une échéance de temps réel et ne préempte pas le code en cours.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Construis sans suivre la solution une opération avec un effet extérieur simulé par un journal en mémoire, une clé d’idempotence et un point d’annulation documenté. Teste abandon avant préparation, après préparation et après engagement. Pour un vrai service, choisis ensuite un runtime nommé et une version/dépendances explicites, puis vérifie délais, annulation et reprise sur ses vraies E/S. Ce service externe demeure un objectif ouvert du parcours.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "assembly-native-bounded-search",
    title: "Chercher un octet nul sans sortir d’une plage",
    body:
        "Une longueur explicite permet de chercher même si aucun zéro n’existe dans le tampon. find_zero_scalar reçoit l’adresse dans rdi et le nombre d’octets dans rsi sous System V AMD64. rax est à la fois l’indice courant et le résultat. Le contrat retourne le premier indice d’un octet nul, sinon n. NULL est admis seulement avec n=0. Le propriétaire du tampon doit garantir les n octets lisibles ; la routine ne peut pas vérifier une adresse arbitraire. Ce traitement d’octets n’est pas un décompte de caractères Unicode.",
    question: "Pourquoi comparer l’indice à n avant cmp byte [rdi+rax],0 ?",
    answers: [
      "Pour éviter toute lecture dans le cas vide et à la borne exclue",
      "Parce que jae est un saut signé",
      "Pour rendre lisible un pointeur quelconque",
    ],
    correct: 0,
    explanation:
        "La comparaison protège les bornes logiques fournies ; elle ne valide pas le stockage extérieur. Le cas n=0 quitte avant le premier accès.",
    starter:
        "; NASM elf64 / System V AMD64: pointer rdi, byte count rsi, index rax.\n; NULL accepted only for count zero; readable [p,p+n), no writes.\nbits 64\nglobal find_zero_scalar\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    solution:
        "; NASM elf64 / System V AMD64: pointer rdi, byte count rsi, index rax.\n; NULL accepted only for count zero; readable [p,p+n), no writes.\nbits 64\nglobal find_zero_scalar\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    task:
        "Crée scalar.asm et scalar_test.c séparément. Sous Linux x86-64 déjà équipé : nasm -f elf64 scalar.asm -o scalar.o ; puis cc -std=c17 -Wall -Wextra -Werror scalar_test.c scalar.o -o scalar-test. Exécute après réussite. Ajoute {0,0} et {1,2,3}, en donnant leur longueur correcte, puis un sous-tampon qui commence au deuxième octet.",
    example:
        "; NASM elf64 / System V AMD64: pointer rdi, byte count rsi, index rax.\n; NULL accepted only for count zero; readable [p,p+n), no writes.\nbits 64\nglobal find_zero_scalar\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Chercher un octet nul sans sortir d’une plage",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Implémente find_byte(ptr,n,octet) avec le troisième argument dans dl et la même convention de retour. Écris une référence C locale et compare vide, premier, dernier, absent et plusieurs occurrences. Décris précisément les registres modifiés et le nombre d’octets lus.",
    estimatedMinutes: 50,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Assembly",
    documentTopics: [
      "nasm-manual-41763b0b760222ed0ac2",
      "nasm-manual-623cd0b118dfff1ee6d3",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Registres, cmp/jae, accès byte, incrément, étiquettes locales NASM et call/ret sont acquis. La comparaison non signée protège la borne avant lecture ; écrire eax efface le haut de rax et établit l’indice 0. Le harnais C minimal ci-dessous est expliqué dans cette leçon. L’environnement est Linux x86-64 ELF64/System V, jamais Windows x64 par défaut. | IDs : assembly-zero-registers, assembly-zero-array-scaled-addressing, assembly-zero-sysv-c-caller-stack-alignment, assembly-pro-5-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "À l’entrée de chaque tour : 0<=rax<=rsi et tous les indices avant rax ont été examinés sans zéro. Si rax>=n, le résultat n signifie absent ; sinon la lecture est dans la plage. Un zéro rend immédiatement l’indice courant, donc le premier. Seul rax est modifié ; aucun registre préservé ni pile ne change. Une position juste après la plage peut être calculée, mais n’est jamais lue.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Un strlen sans borne imposerait un zéro accessible et ne répondrait pas au même contrat. Décrémenter n=0 avant le test créerait un compte immense. Le code de sortie Unix tronqué à huit bits ne vérifie pas un résultat size_t : le harnais compare sa valeur complète.",
        code: "",
      ),
      LessonSection(
        "Petit appelant C complet : scalar_test.c",
        "#include annonce les types/outils. size_t est le type des longueurs, const unsigned char* l’adresse d’octets lus seulement, extern annonce la routine assembleur. assert compare le retour à l’attente, puts écrit une ligne et main rend le code de fin. sizeof, NULL et les tableaux sont expliqués ici pour ce harnais, sans imposer un autre cours.",
        code:
            "#include <assert.h>\n#include <stddef.h>\n#include <stdio.h>\n/* Linux x86-64 System V; find_zero.asm assembled as elf64 separately. */\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nint main(void) {\n    const unsigned char bytes[] = {4, 0, 7};\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(find_zero_scalar(bytes, 3) == 1);\n    assert(find_zero_scalar(bytes, 1) == 1); /* Absent, return length. */\n    assert(find_zero_scalar(bytes + 2, 1) == 1);\n    puts(\"PASS scalar: empty, found, absent, sub-buffer\");\n    return 0;\n}\n",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "NULL/0 retourne 0 sans lire. {4,0,7}/3 retourne 1. Le même tampon limité à 1 retourne 1, sentinelle d’absence égale à la longueur. {7}/1 retourne 1. stdout : PASS scalar: empty, found, absent, sub-buffer ; code 0.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Implémente find_byte(ptr,n,octet) avec le troisième argument dans dl et la même convention de retour. Écris une référence C locale et compare vide, premier, dernier, absent et plusieurs occurrences. Décris précisément les registres modifiés et le nombre d’octets lus.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "assembly-pro-9-1",
    title: "SIMD et mesure",
    body:
        "SSE2 fournit des registres xmm de 128 bits : seize voies d’un octet dans cet atelier. La routine vectorisée cherche un zéro dans seize octets à la fois. movdqu charge un bloc non aligné, pcmpeqb compare chaque octet à zéro, pmovmskb transforme les bits de signe des seize résultats en masque, et bsf choisit le premier bit actif seulement après test du masque non nul. Le chargement n’est autorisé que lorsqu’il reste au moins seize octets dans la plage. Le reste est lu par la boucle scalaire déjà comprise.",
    question: "Quelle condition autorise le movdqu de seize octets ?",
    answers: [
      "n-indice >= 16 et le contrat de stockage lisible fourni par l’appelant",
      "Un seul octet restant suffit",
      "Le fait d’utiliser movdqu dispense des bornes",
    ],
    correct: 0,
    explanation:
        "L’absence de contrainte d’alignement ne dispense jamais de disposer des seize octets lisibles.",
    starter:
        "; NASM, System V AMD64, ELF64. size_t find_zero_*(const unsigned char*, size_t)\n; Return first index whose byte is zero, else n. NULL accepted iff n==0.\n; Caller supplies a live readable [p,p+n) object (no pointer overflow).\n; Finder routines: no write/call/stack allocation; clobber rax/rcx/rdx/xmm0/xmm1.\n; All SysV callee-saved GPRs and rsp preserved. SSE2 version needs SSE2.\nbits 64\nglobal find_zero_scalar\nglobal find_zero_sse2\nglobal probe_preserved\nglobal mutant_truncate\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\n\nfind_zero_sse2:\n    xor eax, eax\n    pxor xmm0, xmm0\n.blocks:\n    mov rcx, rsi\n    sub rcx, rax              ; Remaining bytes, with invariant rax<=n.\n    cmp rcx, 16\n    jb .tail\n    movdqu xmm1, [rdi + rax]  ; Exactly 16 valid bytes, no alignment promise.\n    pcmpeqb xmm1, xmm0        ; Equal bytes become 0xff; others zero.\n    pmovmskb edx, xmm1        ; Bit j corresponds to byte j, 0..15.\n    test edx, edx\n    jnz .found\n    add rax, 16\n    jmp .blocks\n.found:\n    bsf edx, edx             ; Input known nonzero, low matching bit.\n    add rax, rdx\n    ret\n.tail:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .tail\n.done:\n    ret\n\n; Third arg rdx = function ptr with the exact two-argument System V contract.\n; Return 1 iff rbx/rbp/r12-r15 survive a normal return. Caller checks the\n; numeric function result separately. Cannot safely recover a corrupted rsp.\nprobe_preserved:\n    push rbx\n    push rbp\n    push r12\n    push r13\n    push r14\n    push r15\n    sub rsp, 8               ; Entry rsp%16=8; six pushes leave 8; now 0.\n    mov rbx, 0x112233440000000b\n    mov rbp, 0x2233445500000016\n    mov r12, 0x3344556600000021\n    mov r13, 0x445566770000002c\n    mov r14, 0x5566778800000037\n    mov r15, 0x6677889900000042\n    call rdx\n    xor eax, eax\n    mov r10, 0x112233440000000b\n    cmp rbx, r10\n    jne .restore\n    mov r10, 0x2233445500000016\n    cmp rbp, r10\n    jne .restore\n    mov r10, 0x3344556600000021\n    cmp r12, r10\n    jne .restore\n    mov r10, 0x445566770000002c\n    cmp r13, r10\n    jne .restore\n    mov r10, 0x5566778800000037\n    cmp r14, r10\n    jne .restore\n    mov r10, 0x6677889900000042\n    cmp r15, r10\n    jne .restore\n    mov eax, 1\n.restore:\n    add rsp, 8\n    pop r15\n    pop r14\n    pop r13\n    pop r12\n    pop rbp\n    pop rbx\n    ret\n\n; Negative test only: violates SysV by losing rbx's high 32 bits.\n; Never call directly from C: probe_preserved restores its own caller's rbx.\nmutant_truncate:\n    mov ebx, ebx\n    xor eax, eax\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    solution:
        "; NASM, System V AMD64, ELF64. size_t find_zero_*(const unsigned char*, size_t)\n; Return first index whose byte is zero, else n. NULL accepted iff n==0.\n; Caller supplies a live readable [p,p+n) object (no pointer overflow).\n; Finder routines: no write/call/stack allocation; clobber rax/rcx/rdx/xmm0/xmm1.\n; All SysV callee-saved GPRs and rsp preserved. SSE2 version needs SSE2.\nbits 64\nglobal find_zero_scalar\nglobal find_zero_sse2\nglobal probe_preserved\nglobal mutant_truncate\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\n\nfind_zero_sse2:\n    xor eax, eax\n    pxor xmm0, xmm0\n.blocks:\n    mov rcx, rsi\n    sub rcx, rax              ; Remaining bytes, with invariant rax<=n.\n    cmp rcx, 16\n    jb .tail\n    movdqu xmm1, [rdi + rax]  ; Exactly 16 valid bytes, no alignment promise.\n    pcmpeqb xmm1, xmm0        ; Equal bytes become 0xff; others zero.\n    pmovmskb edx, xmm1        ; Bit j corresponds to byte j, 0..15.\n    test edx, edx\n    jnz .found\n    add rax, 16\n    jmp .blocks\n.found:\n    bsf edx, edx             ; Input known nonzero, low matching bit.\n    add rax, rdx\n    ret\n.tail:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .tail\n.done:\n    ret\n\n; Third arg rdx = function ptr with the exact two-argument System V contract.\n; Return 1 iff rbx/rbp/r12-r15 survive a normal return. Caller checks the\n; numeric function result separately. Cannot safely recover a corrupted rsp.\nprobe_preserved:\n    push rbx\n    push rbp\n    push r12\n    push r13\n    push r14\n    push r15\n    sub rsp, 8               ; Entry rsp%16=8; six pushes leave 8; now 0.\n    mov rbx, 0x112233440000000b\n    mov rbp, 0x2233445500000016\n    mov r12, 0x3344556600000021\n    mov r13, 0x445566770000002c\n    mov r14, 0x5566778800000037\n    mov r15, 0x6677889900000042\n    call rdx\n    xor eax, eax\n    mov r10, 0x112233440000000b\n    cmp rbx, r10\n    jne .restore\n    mov r10, 0x2233445500000016\n    cmp rbp, r10\n    jne .restore\n    mov r10, 0x3344556600000021\n    cmp r12, r10\n    jne .restore\n    mov r10, 0x445566770000002c\n    cmp r13, r10\n    jne .restore\n    mov r10, 0x5566778800000037\n    cmp r14, r10\n    jne .restore\n    mov r10, 0x6677889900000042\n    cmp r15, r10\n    jne .restore\n    mov eax, 1\n.restore:\n    add rsp, 8\n    pop r15\n    pop r14\n    pop r13\n    pop r12\n    pop rbp\n    pop rbx\n    ret\n\n; Negative test only: violates SysV by losing rbx's high 32 bits.\n; Never call directly from C: probe_preserved restores its own caller's rbx.\nmutant_truncate:\n    mov ebx, ebx\n    xor eax, eax\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    task:
        "Enregistre find_zero.asm et le harnais test_find.c ci-dessous. Assemble nasm -f elf64 find_zero.asm -o find_zero.o puis compile cc -std=c17 -Wall -Wextra -Werror test_find.c find_zero.o -o test-find. Le harnais lit CPUID feuille 1, EDX bit 26 via __get_cpuid/bit_SSE2 et ne sélectionne la variante que si SSE2 est disponible. Lance seulement dans Linux x86-64. Essaie les longueurs 15,16,17 et zéro placé aux indices 0,15,16 selon la longueur.",
    example:
        "; NASM, System V AMD64, ELF64. size_t find_zero_*(const unsigned char*, size_t)\n; Return first index whose byte is zero, else n. NULL accepted iff n==0.\n; Caller supplies a live readable [p,p+n) object (no pointer overflow).\n; Finder routines: no write/call/stack allocation; clobber rax/rcx/rdx/xmm0/xmm1.\n; All SysV callee-saved GPRs and rsp preserved. SSE2 version needs SSE2.\nbits 64\nglobal find_zero_scalar\nglobal find_zero_sse2\nglobal probe_preserved\nglobal mutant_truncate\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\n\nfind_zero_sse2:\n    xor eax, eax\n    pxor xmm0, xmm0\n.blocks:\n    mov rcx, rsi\n    sub rcx, rax              ; Remaining bytes, with invariant rax<=n.\n    cmp rcx, 16\n    jb .tail\n    movdqu xmm1, [rdi + rax]  ; Exactly 16 valid bytes, no alignment promise.\n    pcmpeqb xmm1, xmm0        ; Equal bytes become 0xff; others zero.\n    pmovmskb edx, xmm1        ; Bit j corresponds to byte j, 0..15.\n    test edx, edx\n    jnz .found\n    add rax, 16\n    jmp .blocks\n.found:\n    bsf edx, edx             ; Input known nonzero, low matching bit.\n    add rax, rdx\n    ret\n.tail:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .tail\n.done:\n    ret\n\n; Third arg rdx = function ptr with the exact two-argument System V contract.\n; Return 1 iff rbx/rbp/r12-r15 survive a normal return. Caller checks the\n; numeric function result separately. Cannot safely recover a corrupted rsp.\nprobe_preserved:\n    push rbx\n    push rbp\n    push r12\n    push r13\n    push r14\n    push r15\n    sub rsp, 8               ; Entry rsp%16=8; six pushes leave 8; now 0.\n    mov rbx, 0x112233440000000b\n    mov rbp, 0x2233445500000016\n    mov r12, 0x3344556600000021\n    mov r13, 0x445566770000002c\n    mov r14, 0x5566778800000037\n    mov r15, 0x6677889900000042\n    call rdx\n    xor eax, eax\n    mov r10, 0x112233440000000b\n    cmp rbx, r10\n    jne .restore\n    mov r10, 0x2233445500000016\n    cmp rbp, r10\n    jne .restore\n    mov r10, 0x3344556600000021\n    cmp r12, r10\n    jne .restore\n    mov r10, 0x445566770000002c\n    cmp r13, r10\n    jne .restore\n    mov r10, 0x5566778800000037\n    cmp r14, r10\n    jne .restore\n    mov r10, 0x6677889900000042\n    cmp r15, r10\n    jne .restore\n    mov eax, 1\n.restore:\n    add rsp, 8\n    pop r15\n    pop r14\n    pop r13\n    pop r12\n    pop rbp\n    pop rbx\n    ret\n\n; Negative test only: violates SysV by losing rbx's high 32 bits.\n; Never call directly from C: probe_preserved restores its own caller's rbx.\nmutant_truncate:\n    mov ebx, ebx\n    xor eax, eax\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "SIMD et mesure",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Rédige une variante de recherche d’octet arbitraire en expliquant sa diffusion dans les seize voies. Avant d’optimiser, fournis une preuve de bornes et tous les tests différentiels. Reprends benchmark.c après les tests ; répète plusieurs fois sur une machine identifiée, permute l’ordre scalaire/SSE2, compare absent/premier/dernier et garde les résultats bruts. Aucun gain chiffré ne doit être inventé.",
    estimatedMinutes: 90,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Assembly",
    documentTopics: [
      "nasm-manual-1ae93c306bfdafae10e2",
      "nasm-manual-41763b0b760222ed0ac2",
      "LLVM emmintrin.h 23:3072-3088,3445-3460,4271-4285; cpuid.h bit_SSE2",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "La recherche scalaire, les bits, masques, tableaux et l’ABI System V sont acquis. pxor xmm0,xmm0 crée seize octets nuls. Une comparaison vraie produit 0xff dans sa voie ; bit j du masque correspond à l’octet j du bloc. bsf sur zéro n’a pas de résultat utilisable pour ce contrat, d’où le test préalable. Le fichier joint contient aussi probe_preserved et son mutant, expliqués par la leçon projet suivante. | IDs : assembly-native-bounded-search, assembly-pro-8-1",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "L’invariant rax<=n rend n-rax sans sous-dépassement. Un bloc avance de 16 seulement s’il est entièrement accessible dans la longueur logique. movdqu évite une précondition d’alignement mais ne rend pas valides les octets hors plage. Le masque donne une position relative de 0 à 15 ; add rax,rdx obtient l’indice absolu. rax,rcx,rdx,xmm0,xmm1 sont volatiles ici. Sous Windows l’ensemble de registres et les arguments diffèrent : le fichier reste System V.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Lire seize octets pour un reste de un octet peut franchir une page inaccessible même si le premier octet est valide. Oublier xmm1 dans le contrat masquerait une modification réelle. Un petit nombre d’instructions ne prouve pas un gain : appel, taille et placement des zéros changent le coût. SSE2 disponible ne prouve pas que tout AVX serait disponible ou que l’OS l’a activé.",
        code: "",
      ),
      LessonSection(
        "Harnais Linux : test_find.c",
        "mmap réserve deux pages ; mprotect rend la seconde inaccessible. Les tampons se terminent exactement à sa frontière. Une lecture hors borne en fin peut donc faire échouer réellement le test. assert reste actif ; memcpy/memcmp conservent et comparent les octets autour de chaque appel.",
        code:
            "/* Linux x86-64 SysV harness. This is deliberately not a Windows ABI test. */\n#define _GNU_SOURCE\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/mman.h>\n#include <unistd.h>\n#if !defined(__x86_64__) || !defined(__linux__)\n#error This harness requires Linux x86-64.\n#endif\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\nextern int probe_preserved(const unsigned char *, size_t, Finder);\nextern size_t mutant_truncate(const unsigned char *, size_t);\n\nstatic size_t reference(const unsigned char *bytes, size_t count) {\n    size_t i = 0;\n    while (i < count && bytes[i] != 0) ++i;\n    return i;\n}\nstatic void check(Finder finder, unsigned char *buffer, size_t count) {\n    unsigned char before[80];\n    size_t zero;\n    assert(count <= sizeof before);\n    memset(buffer, 0xa5, count);\n    memcpy(before, buffer, count);\n    assert(finder(buffer, count) == count);\n    assert(memcmp(before, buffer, count) == 0);\n    assert(probe_preserved(buffer, count, finder) == 1);\n    assert(memcmp(before, buffer, count) == 0);\n    for (zero = 0; zero < count; ++zero) {\n        buffer[zero] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == reference(buffer, count));\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n        buffer[zero] = 0xa5;\n    }\n    if (count >= 2) {\n        buffer[0] = 0;\n        buffer[count - 1] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == 0);\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n    }\n}\nint main(void) {\n    unsigned int eax, ebx, ecx, edx;\n    int sse2;\n    long page_raw = sysconf(_SC_PAGESIZE);\n    size_t page, count;\n    unsigned char *mapping;\n    assert(page_raw > 0);\n    page = (size_t)page_raw;\n    assert(page <= SIZE_MAX / 2 && page >= 80);\n    sse2 = __get_cpuid(1, &eax, &ebx, &ecx, &edx) && (edx & bit_SSE2) != 0;\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(probe_preserved(NULL, 0, mutant_truncate) == 0);\n    if (sse2) assert(find_zero_sse2(NULL, 0) == 0);\n    mapping = mmap(NULL, page * 2, PROT_READ | PROT_WRITE,\n                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);\n    assert(mapping != MAP_FAILED);\n    assert(mprotect(mapping + page, page, PROT_NONE) == 0);\n    /* End exactly at guard page: overreading a final 16-byte block faults.\n       All offsets/lengths 0..80 cover aligned and unaligned starting points. */\n    for (count = 0; count <= 80; ++count) {\n        unsigned char *start = mapping + page - count;\n        check(find_zero_scalar, start, count);\n        if (sse2) check(find_zero_sse2, start, count);\n    }\n    assert(munmap(mapping, page * 2) == 0);\n    printf(\"PASS assembly: scalar, %s, lengths 0..80, guard page, registers\\n\",\n           sse2 ? \"SSE2\" : \"SSE2 skipped by CPUID\");\n    return 0;\n}\n",
      ),
      LessonSection(
        "Mesure après correction : benchmark.c",
        "clock_gettime(CLOCK_MONOTONIC) mesure une durée, pas des cycles CPU. Un checksum volatile consomme les résultats ; il ne remplace pas les tests. Le fichier fixe les tailles et répétitions. Les résultats dépendent de la cible, de l’OS et du compilateur, à relever avec leurs versions.",
        code:
            "#define _POSIX_C_SOURCE 200809L\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <time.h>\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nstatic volatile size_t checksum;\nstatic double seconds(void) {\n    struct timespec time;\n    if (clock_gettime(CLOCK_MONOTONIC, &time) != 0) exit(1);\n    return (double)time.tv_sec + (double)time.tv_nsec / 1000000000.0;\n}\nstatic void measure(const char *name, Finder finder, const unsigned char *bytes,\n                    size_t count, size_t repeats) {\n    size_t i;\n    double start, elapsed;\n    for (i = 0; i < 1000; ++i) checksum += finder(bytes, count);\n    start = seconds();\n    for (i = 0; i < repeats; ++i) checksum += finder(bytes, count);\n    elapsed = seconds() - start;\n    printf(\"%s,n=%zu,repeats=%zu,seconds=%.9f\\n\", name, count, repeats, elapsed);\n}\nint main(void) {\n    unsigned int a, b, c, d;\n    unsigned char bytes[4096];\n    size_t i;\n    const size_t sizes[] = {0, 1, 15, 16, 17, 4096};\n    const int sse2 = __get_cpuid(1, &a, &b, &c, &d) && (d & bit_SSE2) != 0;\n    for (i = 0; i < sizeof bytes; ++i) bytes[i] = 1;\n    for (i = 0; i < sizeof sizes / sizeof sizes[0]; ++i) {\n        const size_t n = sizes[i];\n        assert(find_zero_scalar(bytes, n) == n);\n        if (sse2) assert(find_zero_sse2(bytes, n) == n);\n        measure(\"scalar\", find_zero_scalar, bytes, n, 20000);\n        if (sse2) measure(\"sse2\", find_zero_sse2, bytes, n, 20000);\n    }\n    printf(\"checksum=%zu\\n\", checksum);\n    return 0;\n}\n",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Pour chaque longueur 0..80, la variante rend le même premier indice que la référence C ; aucun zéro donne n. À n=15, aucun chargement vectoriel ; à n=16, un bloc ; à n=17, un bloc plus au plus un octet de reste. Plusieurs zéros doivent rendre le premier. Le harnais attend PASS assembly: scalar, SSE2, lengths 0..80, guard page, registers lorsque CPUID autorise SSE2. Aucune mesure de vitesse n’est fournie avant lancement du benchmark.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Rédige une variante de recherche d’octet arbitraire en expliquant sa diffusion dans les seize voies. Avant d’optimiser, fournis une preuve de bornes et tous les tests différentiels. Reprends benchmark.c après les tests ; répète plusieurs fois sur une machine identifiée, permute l’ordre scalaire/SSE2, compare absent/premier/dernier et garde les résultats bruts. Aucun gain chiffré ne doit être inventé.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
  Lesson(
    id: "assembly-native-abi-project",
    title: "Mettre le contrat ABI et le harnais à l’épreuve d’un mutant",
    body:
        "Une routine correcte numériquement peut corrompre son appelant si elle tronque un registre à préserver. probe_preserved sauve rbx,rbp,r12-r15, y place des sentinelles 64 bits à moitié haute non nulle, appelle la routine puis compare les 64 bits. Le mutant fait mov ebx,ebx : il conserve les 32 bits bas mais efface les hauts. Le harnais doit le refuser. Le contrat testé comprend aussi l’absence d’écriture et le premier zéro, avec des cas multiples et une page inaccessible après le tampon.",
    question:
        "Pourquoi choisir des sentinelles dont les 32 bits hauts sont non nuls ?",
    answers: [
      "Pour détecter une écriture 32 bits qui tronque un registre préservé de 64 bits",
      "Pour changer l’ABI en Windows",
      "Pour rendre tous les pointeurs valides",
    ],
    correct: 0,
    explanation:
        "En x86-64, une écriture 32 bits remet les bits hauts à zéro. Des sentinelles uniquement 32 bits ne détecteraient pas cette classe de violation.",
    starter:
        "/* Linux x86-64 SysV harness. This is deliberately not a Windows ABI test. */\n#define _GNU_SOURCE\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/mman.h>\n#include <unistd.h>\n#if !defined(__x86_64__) || !defined(__linux__)\n#error This harness requires Linux x86-64.\n#endif\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\nextern int probe_preserved(const unsigned char *, size_t, Finder);\nextern size_t mutant_truncate(const unsigned char *, size_t);\n\nstatic size_t reference(const unsigned char *bytes, size_t count) {\n    size_t i = 0;\n    while (i < count && bytes[i] != 0) ++i;\n    return i;\n}\nstatic void check(Finder finder, unsigned char *buffer, size_t count) {\n    unsigned char before[80];\n    size_t zero;\n    assert(count <= sizeof before);\n    memset(buffer, 0xa5, count);\n    memcpy(before, buffer, count);\n    assert(finder(buffer, count) == count);\n    assert(memcmp(before, buffer, count) == 0);\n    assert(probe_preserved(buffer, count, finder) == 1);\n    assert(memcmp(before, buffer, count) == 0);\n    for (zero = 0; zero < count; ++zero) {\n        buffer[zero] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == reference(buffer, count));\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n        buffer[zero] = 0xa5;\n    }\n    if (count >= 2) {\n        buffer[0] = 0;\n        buffer[count - 1] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == 0);\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n    }\n}\nint main(void) {\n    unsigned int eax, ebx, ecx, edx;\n    int sse2;\n    long page_raw = sysconf(_SC_PAGESIZE);\n    size_t page, count;\n    unsigned char *mapping;\n    assert(page_raw > 0);\n    page = (size_t)page_raw;\n    assert(page <= SIZE_MAX / 2 && page >= 80);\n    sse2 = __get_cpuid(1, &eax, &ebx, &ecx, &edx) && (edx & bit_SSE2) != 0;\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(probe_preserved(NULL, 0, mutant_truncate) == 0);\n    if (sse2) assert(find_zero_sse2(NULL, 0) == 0);\n    mapping = mmap(NULL, page * 2, PROT_READ | PROT_WRITE,\n                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);\n    assert(mapping != MAP_FAILED);\n    assert(mprotect(mapping + page, page, PROT_NONE) == 0);\n    /* End exactly at guard page: overreading a final 16-byte block faults.\n       All offsets/lengths 0..80 cover aligned and unaligned starting points. */\n    for (count = 0; count <= 80; ++count) {\n        unsigned char *start = mapping + page - count;\n        check(find_zero_scalar, start, count);\n        if (sse2) check(find_zero_sse2, start, count);\n    }\n    assert(munmap(mapping, page * 2) == 0);\n    printf(\"PASS assembly: scalar, %s, lengths 0..80, guard page, registers\\n\",\n           sse2 ? \"SSE2\" : \"SSE2 skipped by CPUID\");\n    return 0;\n}\n",
    solution:
        "/* Linux x86-64 SysV harness. This is deliberately not a Windows ABI test. */\n#define _GNU_SOURCE\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/mman.h>\n#include <unistd.h>\n#if !defined(__x86_64__) || !defined(__linux__)\n#error This harness requires Linux x86-64.\n#endif\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\nextern int probe_preserved(const unsigned char *, size_t, Finder);\nextern size_t mutant_truncate(const unsigned char *, size_t);\n\nstatic size_t reference(const unsigned char *bytes, size_t count) {\n    size_t i = 0;\n    while (i < count && bytes[i] != 0) ++i;\n    return i;\n}\nstatic void check(Finder finder, unsigned char *buffer, size_t count) {\n    unsigned char before[80];\n    size_t zero;\n    assert(count <= sizeof before);\n    memset(buffer, 0xa5, count);\n    memcpy(before, buffer, count);\n    assert(finder(buffer, count) == count);\n    assert(memcmp(before, buffer, count) == 0);\n    assert(probe_preserved(buffer, count, finder) == 1);\n    assert(memcmp(before, buffer, count) == 0);\n    for (zero = 0; zero < count; ++zero) {\n        buffer[zero] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == reference(buffer, count));\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n        buffer[zero] = 0xa5;\n    }\n    if (count >= 2) {\n        buffer[0] = 0;\n        buffer[count - 1] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == 0);\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n    }\n}\nint main(void) {\n    unsigned int eax, ebx, ecx, edx;\n    int sse2;\n    long page_raw = sysconf(_SC_PAGESIZE);\n    size_t page, count;\n    unsigned char *mapping;\n    assert(page_raw > 0);\n    page = (size_t)page_raw;\n    assert(page <= SIZE_MAX / 2 && page >= 80);\n    sse2 = __get_cpuid(1, &eax, &ebx, &ecx, &edx) && (edx & bit_SSE2) != 0;\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(probe_preserved(NULL, 0, mutant_truncate) == 0);\n    if (sse2) assert(find_zero_sse2(NULL, 0) == 0);\n    mapping = mmap(NULL, page * 2, PROT_READ | PROT_WRITE,\n                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);\n    assert(mapping != MAP_FAILED);\n    assert(mprotect(mapping + page, page, PROT_NONE) == 0);\n    /* End exactly at guard page: overreading a final 16-byte block faults.\n       All offsets/lengths 0..80 cover aligned and unaligned starting points. */\n    for (count = 0; count <= 80; ++count) {\n        unsigned char *start = mapping + page - count;\n        check(find_zero_scalar, start, count);\n        if (sse2) check(find_zero_sse2, start, count);\n    }\n    assert(munmap(mapping, page * 2) == 0);\n    printf(\"PASS assembly: scalar, %s, lengths 0..80, guard page, registers\\n\",\n           sse2 ? \"SSE2\" : \"SSE2 skipped by CPUID\");\n    return 0;\n}\n",
    task:
        "Construis les deux fichiers find_zero.asm et test_find.c de la leçon précédente, avec assertions actives. Exige probe_preserved(NULL,0,mutant_truncate)==0 et ==1 pour les routines normales. Ne passe jamais le mutant directement à C : la sonde restaure elle-même le vrai rbx de son appelant. Lis le désassemblage de l’objet et repère les constantes 64 bits, le call indirect et la restauration de rsp. Ajoute ensuite un mutant qui écrit uniquement quand il trouve zéro ; le test de tampon doit échouer.",
    example:
        "/* Linux x86-64 SysV harness. This is deliberately not a Windows ABI test. */\n#define _GNU_SOURCE\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/mman.h>\n#include <unistd.h>\n#if !defined(__x86_64__) || !defined(__linux__)\n#error This harness requires Linux x86-64.\n#endif\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\nextern int probe_preserved(const unsigned char *, size_t, Finder);\nextern size_t mutant_truncate(const unsigned char *, size_t);\n\nstatic size_t reference(const unsigned char *bytes, size_t count) {\n    size_t i = 0;\n    while (i < count && bytes[i] != 0) ++i;\n    return i;\n}\nstatic void check(Finder finder, unsigned char *buffer, size_t count) {\n    unsigned char before[80];\n    size_t zero;\n    assert(count <= sizeof before);\n    memset(buffer, 0xa5, count);\n    memcpy(before, buffer, count);\n    assert(finder(buffer, count) == count);\n    assert(memcmp(before, buffer, count) == 0);\n    assert(probe_preserved(buffer, count, finder) == 1);\n    assert(memcmp(before, buffer, count) == 0);\n    for (zero = 0; zero < count; ++zero) {\n        buffer[zero] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == reference(buffer, count));\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n        buffer[zero] = 0xa5;\n    }\n    if (count >= 2) {\n        buffer[0] = 0;\n        buffer[count - 1] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == 0);\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n    }\n}\nint main(void) {\n    unsigned int eax, ebx, ecx, edx;\n    int sse2;\n    long page_raw = sysconf(_SC_PAGESIZE);\n    size_t page, count;\n    unsigned char *mapping;\n    assert(page_raw > 0);\n    page = (size_t)page_raw;\n    assert(page <= SIZE_MAX / 2 && page >= 80);\n    sse2 = __get_cpuid(1, &eax, &ebx, &ecx, &edx) && (edx & bit_SSE2) != 0;\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(probe_preserved(NULL, 0, mutant_truncate) == 0);\n    if (sse2) assert(find_zero_sse2(NULL, 0) == 0);\n    mapping = mmap(NULL, page * 2, PROT_READ | PROT_WRITE,\n                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);\n    assert(mapping != MAP_FAILED);\n    assert(mprotect(mapping + page, page, PROT_NONE) == 0);\n    /* End exactly at guard page: overreading a final 16-byte block faults.\n       All offsets/lengths 0..80 cover aligned and unaligned starting points. */\n    for (count = 0; count <= 80; ++count) {\n        unsigned char *start = mapping + page - count;\n        check(find_zero_scalar, start, count);\n        if (sse2) check(find_zero_sse2, start, count);\n    }\n    assert(munmap(mapping, page * 2) == 0);\n    printf(\"PASS assembly: scalar, %s, lengths 0..80, guard page, registers\\n\",\n           sse2 ? \"SSE2\" : \"SSE2 skipped by CPUID\");\n    return 0;\n}\n",
    chapter: "Approfondissements systèmes : contrats et projets",
    objectives: [
      "Mettre le contrat ABI et le harnais à l’épreuve d’un mutant",
      "Justifier les chemins normal, limite et refusé avec des observations conservées",
    ],
    independentPractice:
        "Livre une bibliothèque de deux routines texte/tableaux avec en-tête C, contrat d’adresses, tailles, registres et retours. Ajoute deux mutants de harnais (troncature et écriture), gardes mémoire et comparaison à une référence. Documente build, symboles, désassemblage et mesures. Les routines de tableaux, les appels système à écritures partielles et la revue de toutes les règles ABI demeurent des objectifs distincts au-delà de cette recherche d’octet.",
    estimatedMinutes: 100,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Assembly",
    documentTopics: [
      "nasm-manual-41763b0b760222ed0ac2",
      "https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/e1ce098331da5dbd66e1ffc74162380bcc213236/x86-64-ABI/low-level-sys-info.tex",
    ],
    supplementaryPractice: false,
    exercise: null,
    challenge: null,
    browserExercise: null,
    rules: const [],
    sections: [
      LessonSection(
        "Préalables locaux et vocabulaire",
        "Le cours a repris localement le minimum de C. typedef nomme ici un pointeur Finder vers une fonction à deux arguments ; les parenthèses (*Finder) distinguent ce type d’une fonction retournant un pointeur. Le troisième argument de probe arrive dans rdx ; call rdx appelle cette fonction. Les six push préservent les sentinelles de l’appelant ; sub rsp,8 donne l’alignement 16 avant call, puis add et six pop rétablissent la pile. | IDs : assembly-native-bounded-search, assembly-pro-9-1, assembly-zero-sysv-c-caller-stack-alignment",
        code: "",
      ),
      LessonSection(
        "Raisonner sur le contrat",
        "À l’entrée de probe, rsp modulo 16 vaut 8. Six empilements de huit octets laissent ce modulo à 8 ; sub 8 l’amène à 0 avant call. La routine appelée voit de nouveau 8. Le code compare rbx et les autres à des constantes chargées dans r10, volatile. Il remet chaque registre de l’appelant à sa valeur originale avant ret. Les comparaisons mémoire entourent aussi les appels via sonde ; une écriture conditionnelle ne doit pas être invisible.",
        code: "",
      ),
      LessonSection(
        "Erreurs à diagnostiquer",
        "Des sentinelles chargées via ebx/r12d ne couvriraient pas les moitiés hautes. Une sentinelle égale à zéro peut laisser passer une corruption vers zéro. Cette sonde exige un retour normal et ne récupère pas un rsp corrompu. Elle ne contrôle pas à elle seule DF, les bits de contrôle MXCSR, l’unwind, les agrégats et les flottants : lire la psABI pour ces contrats reste nécessaire.",
        code: "",
      ),
      LessonSection(
        "Cas et résultats attendus",
        "Les fonctions normales doivent retourner 1 depuis probe_preserved. Le mutant tronquant doit retourner 0, même si son bas de registre semble correct. Les appels normaux doivent rendre le premier zéro et laisser tous les octets intacts. Une page inaccessible transforme un dépassement de fin en défaut visible ; elle ne prouve pas l’absence de toute lecture illégale possible. Les sorties natives sont encore à obtenir dans un environnement Linux équipé.",
        code: "",
      ),
      LessonSection(
        "Vérifier la production",
        "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
        code: "",
      ),
      LessonSection(
        "Construction autonome",
        "Livre une bibliothèque de deux routines texte/tableaux avec en-tête C, contrat d’adresses, tailles, registres et retours. Ajoute deux mutants de harnais (troncature et écriture), gardes mémoire et comparaison à une référence. Documente build, symboles, désassemblage et mesures. Les routines de tableaux, les appels système à écritures partielles et la revue de toutes les règles ABI demeurent des objectifs distincts au-delà de cette recherche d’octet.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle limite de vérification faut-il conserver ?",
        [
          "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
          "Une compilation réussie garantit tous les cas",
          "Le quiz remplace les essais",
        ],
        0,
        "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
      ),
    ],
  ),
];
