part of '../catalog.dart';

final _csharpV04 = <Lesson>[
  Lesson.quiz(
    "csharp-library-bounded-stream",
    "Lire un flux avec une limite et une duree de vie explicites",
    "Un Stream est une suite d’octets accessible par une ressource : fichier, mémoire ou connexion. Read reçoit un tableau, un indice de départ et une quantité maximale ; son résultat est la quantité réellement lue. Une lecture peut être courte sans être la dernière. Lorsque la demande contient au moins un octet, zéro annonce qu’aucune donnée supplémentaire n’est attendue. Il faut donc boucler sur le nombre rendu, sans supposer que le tableau est entièrement rempli. Un byte vaut un octet ; sa quantité ne compte pas les caractères d’un texte UTF-8.\n\nLe contrat de LireBorne accepte au plus limite octets et refuse le premier octet de trop. La limite est ici comprise entre 0 et 4096 : limiter aussi ce paramètre empêche une allocation arbitraire et rend limite + 1 sûr dans int. Le tampon de 64 octets est réutilisé. Math.Min prend la plus petite des deux quantités ; demander au plus limite + 1 moins la quantité déjà copiée permet de constater le dépassement sans lire tout le flux. Un flux vide est accepté même pour limite zéro ; un seul octet est alors refusé. Copier en mémoire reste une décision adaptée à ce petit contrat, pas une méthode de traitement de fichiers illimités.\n\nusing var copie crée un objet dont Dispose sera appelé en quittant la portée, par return ou exception. Le MemoryStream temporaire appartient à la fonction, alors que le Stream entree appartient à l’appelant : LireBorne ne le ferme pas. ToArray rend une copie indépendante avant la fermeture du temporaire. Dans la boucle de démonstration, chaque appelant ferme au contraire son propre MemoryStream avec using. Le using qui importe System.IO au début du fichier sélectionne un espace de noms ; il ne ferme aucune ressource. Une IOException signale une panne et ne doit pas devenir un tableau vide « réussi ».\n\nCette lecture n’interprète aucun JSON et ne publie aucun état. Après acquisition bornée, le validateur JSON de la leçon précédente vérifie syntaxe, profondeur, champs et invariants ; l’affectation métier vient seulement après réussite complète. Pour un réseau lent, une limite d’octets ne borne pas le temps : annulation, délais et API asynchrone demandent un contrat séparé.",
    "using System;\nusing System.IO;\n\nstatic byte[] LireBorne(Stream entree, int limite) {\n    if (limite < 0 || limite > 4096) throw new ArgumentOutOfRangeException(nameof(limite));\n    using var copie = new MemoryStream();\n    var bloc = new byte[64];\n    while (true) {\n        int demande = Math.Min(bloc.Length, limite + 1 - (int)copie.Length);\n        int lus = entree.Read(bloc, 0, demande);\n        if (lus == 0) return copie.ToArray();\n        copie.Write(bloc, 0, lus);\n        if (copie.Length > limite) throw new InvalidDataException(\"Trop grand\");\n    }\n}\nforeach (byte[] contenu in new[] { Array.Empty<byte>(), new byte[3], new byte[4] }) {\n    using var entree = new MemoryStream(contenu);\n    try { Console.WriteLine(LireBorne(entree, 3).Length); }\n    catch (InvalidDataException) { Console.WriteLine(\"Refus\"); }\n}\n",
    "Pourquoi LireBorne doit-elle utiliser le nombre rendu par Read ?",
    [
      "Une lecture peut rendre moins que la demande sans être à la fin",
      "Read remplit toujours le tableau entier",
      "using rend les données toujours valides",
    ],
    0,
    "Le résultat de Read borne les octets valides de ce passage. La boucle continue jusqu’au zéro final ou au dépassement constaté.",
    chapter: 'Bibliothèque et ressources externes',
    codeLanguage: "C#",
    objectives: ["Lire un flux avec une limite et une duree de vie explicites"],
    documentTopics: [
      "https://learn.microsoft.com/en-us/dotnet/api/system.io.stream.read?view=net-8.0",
      "https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/using",
    ],
    task:
        "Dans un projet console net8.0/LangVersion12, exécute puis consigne le SDK et les sorties. Teste limite0 avec 0 puis 1 octet (0 puis Refus), limite3 avec 2/3/4 octets (2/3/Refus), limite-1 et4097 (ArgumentOutOfRangeException). Écris un Stream d’essai qui ne rend qu’un octet par Read : les résultats doivent rester identiques. Une panne IOException injectée après deux octets doit se propager sans publication d’état ; prouve que le flux de l’appelant reste utilisable et que le temporaire est fermé. N’utilise pas une taille de fichier lue avant ouverture comme seule protection.",
    independentPractice:
        "Dans un projet console net8.0/LangVersion12, exécute puis consigne le SDK et les sorties. Teste limite0 avec 0 puis 1 octet (0 puis Refus), limite3 avec 2/3/4 octets (2/3/Refus), limite-1 et4097 (ArgumentOutOfRangeException). Écris un Stream d’essai qui ne rend qu’un octet par Read : les résultats doivent rester identiques. Une panne IOException injectée après deux octets doit se propager sans publication d’état ; prouve que le flux de l’appelant reste utilisable et que le temporaire est fermé. N’utilise pas une taille de fichier lue avant ouverture comme seule protection.",
    requiresPractice: true,
    estimatedMinutes: 45,
    sections: [
      LessonSection(
        "Contrat et démarche",
        "Un Stream est une suite d’octets accessible par une ressource : fichier, mémoire ou connexion. Read reçoit un tableau, un indice de départ et une quantité maximale ; son résultat est la quantité réellement lue. Une lecture peut être courte sans être la dernière. Lorsque la demande contient au moins un octet, zéro annonce qu’aucune donnée supplémentaire n’est attendue. Il faut donc boucler sur le nombre rendu, sans supposer que le tableau est entièrement rempli. Un byte vaut un octet ; sa quantité ne compte pas les caractères d’un texte UTF-8.\n\nLe contrat de LireBorne accepte au plus limite octets et refuse le premier octet de trop. La limite est ici comprise entre 0 et 4096 : limiter aussi ce paramètre empêche une allocation arbitraire et rend limite + 1 sûr dans int. Le tampon de 64 octets est réutilisé. Math.Min prend la plus petite des deux quantités ; demander au plus limite + 1 moins la quantité déjà copiée permet de constater le dépassement sans lire tout le flux. Un flux vide est accepté même pour limite zéro ; un seul octet est alors refusé. Copier en mémoire reste une décision adaptée à ce petit contrat, pas une méthode de traitement de fichiers illimités.\n\nusing var copie crée un objet dont Dispose sera appelé en quittant la portée, par return ou exception. Le MemoryStream temporaire appartient à la fonction, alors que le Stream entree appartient à l’appelant : LireBorne ne le ferme pas. ToArray rend une copie indépendante avant la fermeture du temporaire. Dans la boucle de démonstration, chaque appelant ferme au contraire son propre MemoryStream avec using. Le using qui importe System.IO au début du fichier sélectionne un espace de noms ; il ne ferme aucune ressource. Une IOException signale une panne et ne doit pas devenir un tableau vide « réussi ».\n\nCette lecture n’interprète aucun JSON et ne publie aucun état. Après acquisition bornée, le validateur JSON de la leçon précédente vérifie syntaxe, profondeur, champs et invariants ; l’affectation métier vient seulement après réussite complète. Pour un réseau lent, une limite d’octets ne borne pas le temps : annulation, délais et API asynchrone demandent un contrat séparé.",
      ),
      LessonSection("Sortie attendue — non exécutée", "0\n3\nRefus\n"),
      LessonSection(
        "Erreur fréquente",
        "Prendre la capacité du tampon pour le nombre lu, ou retourner un résultat partiel après une IOException.",
      ),
      LessonSection(
        "Pratique autonome",
        "Dans un projet console net8.0/LangVersion12, exécute puis consigne le SDK et les sorties. Teste limite0 avec 0 puis 1 octet (0 puis Refus), limite3 avec 2/3/4 octets (2/3/Refus), limite-1 et4097 (ArgumentOutOfRangeException). Écris un Stream d’essai qui ne rend qu’un octet par Read : les résultats doivent rester identiques. Une panne IOException injectée après deux octets doit se propager sans publication d’état ; prouve que le flux de l’appelant reste utilisable et que le temporaire est fermé. N’utilise pas une taille de fichier lue avant ouverture comme seule protection.",
      ),
      LessonSection(
        "Environnement et commande",
        "Projet console net8.0, LangVersion12 : dotnet run ; uniquement sur poste coordonné ayant le SDK.",
      ),
      LessonSection(
        "Limite",
        "SDK .NET8 toujours absent : exemple et attentes relus, pas de compilation/exécution .NET8 revendiquée.",
      ),
    ],
  ),
];
