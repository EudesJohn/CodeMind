part of '../catalog.dart';

final _excelV3PrerequisiteLessons = <Lesson>[
  Lesson(
    id: "excel-finish-powerquery-m-contract",
    title: "Lire une transformation M et isoler ses rejets",
    chapter:
        "Notions et pratique · Lire une transformation M et isoler ses rejets",
    body:
        "Power Query utilise le langage M pour décrire des transformations. let nomme les étapes et in choisit le résultat. #table crée ici trois lignes locales : les accolades décrivent les listes, les guillemets le texte. Dans Données > Requête vide > Éditeur avancé, remplace le code par le bloc complet. Table.AddColumn ajoute Essai ; each évalue l’expression pour la ligne courante et [MontantBrut] lit sa colonne. Number.FromText avec fr-FR interprète la virgule décimale. try sans otherwise rend un record : HasError indique le refus ; Value existe en cas de succès et Error décrit l’erreur en cas de refus. Table.SelectRows conserve seulement les lignes dont HasError est vrai. La source reste intacte et Rejets est un diagnostic, pas le total des ventes. Les informations de la documentation ne constituent pas une exécution native ; conserve les champs réellement observés dans ton éditeur.",
    example:
        "let\n  Source = #table({\"Id\", \"MontantBrut\"}, {{1, \"10,5\"}, {2, \"inconnu\"}, {3, \"0\"}}),\n  Parse = Table.AddColumn(Source, \"Essai\", each try Number.FromText([MontantBrut], \"fr-FR\")),\n  Rejets = Table.SelectRows(Parse, each [Essai][HasError])\nin\n  Rejets",
    codeLanguage: "M",
    question: "La table Rejets est-elle la table de ventes complète ?",
    explanation:
        "Une requête de diagnostic ne répare ni ne remplace les données brutes.",
    task:
        "Exécute le bloc dans le vrai éditeur Power Query. Vérifie Id=2 et brut=inconnu dans Rejets. Crée une requête admise à partir de Parse : filtre HasError=false, puis ajoute le montant depuis Essai[Value] et fixe son type number avant chargement. Développe les Error du diagnostic pour conserver raison et détail. Remplace inconnu par 5,0 dans une copie : attends zéro rejet, trois admis et total 15,5. Conserve les versions, tables, sorties et erreurs exactes ; ne présente pas les attentes comme des observations.",
    documentTopics: [
      "https://learn.microsoft.com/en-us/powerquery-m/m-spec-error-handling",
      "https://learn.microsoft.com/en-us/power-query/error-handling",
      "https://learn.microsoft.com/en-us/power-query/dealing-with-errors",
    ],
    answers: [
      "Non, c’est seulement le diagnostic de conversion.",
      "Oui, les lignes numériques ont été supprimées de la source.",
      "Oui, le montant inconnu vaut zéro.",
    ],
    correct: 0,
    objectives: ["Lire une transformation M et isoler ses rejets"],
    sections: [
      LessonSection(
        'Comprendre le calcul',
        "Parse conserve MontantBrut et le résultat structuré de try. [Essai][HasError] accède au champ HasError du record Essai. Pour les lignes admises, filtre HasError=false avant de lire [Essai][Value]. Pour les rejets, développe Error en Reason,Message,Detail ; les textes précis peuvent dépendre de l’édition et de la langue. Aucun otherwise 0 ne masque la donnée invalide.",
      ),
      LessonSection(
        'Résultats attendus',
        "Base : un rejet (Id=2,MontantBrut=inconnu), deux admis de montants 10,5 et 0, total 10,5. Après correction en 5,0 : zéro rejet, trois admis, total 15,5. Value n’est lu que sur les succès ; Error n’est développé que sur les refus. Ces attentes demandent une exécution native encore ouverte.",
      ),
    ],
    independentPractice:
        "Exécute le bloc dans le vrai éditeur Power Query. Vérifie Id=2 et brut=inconnu dans Rejets. Crée une requête admise à partir de Parse : filtre HasError=false, puis ajoute le montant depuis Essai[Value] et fixe son type number avant chargement. Développe les Error du diagnostic pour conserver raison et détail. Remplace inconnu par 5,0 dans une copie : attends zéro rejet, trois admis et total 15,5. Conserve les versions, tables, sorties et erreurs exactes ; ne présente pas les attentes comme des observations.\nBase : un rejet (Id=2,MontantBrut=inconnu), deux admis de montants 10,5 et 0, total 10,5. Après correction en 5,0 : zéro rejet, trois admis, total 15,5. Value n’est lu que sur les succès ; Error n’est développé que sur les refus. Ces attentes demandent une exécution native encore ouverte.",
    requiresPractice: true,
    estimatedMinutes: 40,
  ),
];
