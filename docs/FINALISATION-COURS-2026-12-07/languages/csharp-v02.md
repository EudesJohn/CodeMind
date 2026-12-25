# C# — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; C# 12/.NET 8 sans preview : valeurs/références/contrôle, classes/records/interfaces, nullabilité/motifs, génériques/variance/délégués/événements/LINQ, exceptions/IDisposable, bibliothèque standard (texte/Unicode/nombres/dates/fichiers/JSON/réseau), Task/annulation/concurrence, tests/persistance, architecture/publication/profilage et inventaire. Les nouveautés ultérieures des manuels restent identifiées par leur version, sans les confondre avec ce socle.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `csharp-library-json-boundary` — Valider un document JSON avant de changer l’état. Après `csharp-pro-7-1`. Exemple exact exécuté : non. SDK .NET 8 absent ici : procédure et attentes fournies, sans succès runtime revendiqué.
- `csharp-library-decimal-culture` — Choisir une grammaire de montant et sa culture. Après `csharp-pro-7-1`. Exemple exact exécuté : non. Pas de SDK .NET disponible ; les sorties sont des attentes à confirmer.
- `csharp-library-civil-date` — Représenter une date civile sans inventer d’heure. Après `csharp-library-decimal-culture`. Exemple exact exécuté : non. Attentes non exécutées faute de SDK .NET 8 local.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- dotnet --list-sdks ne montre aucun SDK ; compiler et lancer les extraits/projet avec un SDK .NET 8 existant ou provisionné par coordination.
- Compléter System.Text.Json, bibliothèque numérique/temps/texte/HTTP, tests versionnés et persistance ; pas de validation runtime inventée.
- Production d’inventaire complète et suite indépendante encore à livrer ; le cahier des charges n’est pas sa réalisation.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/csharp.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/csharp-before.json`.

Correction v03 demandee apres le premier arret : le tableau de litteraux JSON de `csharp-library-json-boundary` v02 etait du C# invalide (guillemets internes non echappes). Objet retenu par l’integrateur, a remplacer par la v03 distincte, sans modifier les21autres. La compilation reelle de l’ancien tableau a ete refusee ; celle du nouveau tableau et son execution ont rendu les quatre chaines JSON exactes, avec Windows PowerShell/.NET Framework existant. Ce controle partiel ne vaut pas compilation du programme complet System.Text.Json/.NET8, toujours non execute. Preuves et comparaison : `proposals/v03/manifest.v03.json`.
