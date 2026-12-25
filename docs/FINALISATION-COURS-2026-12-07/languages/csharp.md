# C# — finalisation auteur en cours

État : **in_progress**. 28 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; C# 12/.NET 8 sans preview : valeurs/références/contrôle, classes/records/interfaces, nullabilité/motifs, génériques/variance/délégués/événements/LINQ, exceptions/IDisposable, bibliothèque standard (texte/Unicode/nombres/dates/fichiers/JSON/réseau), Task/annulation/concurrence, tests/persistance, architecture/publication/profilage et inventaire. Les nouveautés ultérieures des manuels restent identifiées par leur version, sans les confondre avec ce socle.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 0 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/csharp.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Gestionnaire d’inventaire C#. Le cahier des charges conserve toutes les exigences du programme :

- Modéliser identifiants, mouvements et invariants de stock.
- Gérer null, erreurs, ressources, fichiers et conversions.
- Traiter concurrence, annulation et persistance avec tests.
- Livrer build, documentation et mesures de coût.

Productions fournies : evidence/course-finish-20261207/languages/projects/csharp/Inventaire.csproj, evidence/course-finish-20261207/languages/projects/csharp/Program.cs
Essais du projet : aucun reçu final disponible à cette photographie
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : dotnet --list-sdks ; Sur poste coordonné avec SDK .NET 8 : dotnet run --project Inventaire.csproj
Résultat attendu du projet : Annulation observee puis 1 ; code 0 ; aucun fichier ne-doit-pas-exister.json créé

Cas de référence : deux retraits concurrents; jeton annulé avant export; quantités invalides et import à ajouter aux essais

Écarts du projet : SDK absent : compiler et exécuter; import JSON strict/versionné et migrations; suite normale/limites/refus/IO/restauration; ne pas promettre atomicité universelle de File.Move; profilage/publication; revue indépendante

- dotnet --list-sdks ne montre aucun SDK ; compiler et lancer les extraits/projet avec un SDK .NET 8 existant ou provisionné par coordination.
- Compléter System.Text.Json, bibliothèque numérique/temps/texte/HTTP, tests versionnés et persistance ; pas de validation runtime inventée.
- Production d’inventaire complète et suite indépendante encore à livrer ; le cahier des charges n’est pas sa réalisation.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- csharp-deep-delegates-events — Transmettre une fonction et gérer un abonnement. Après csharp-pro-5-1, avant csharp-pro-6-1 pour expliquer les lambdas utilisées par LINQ
- csharp-deep-variance — Choisir les conversions sûres d’un type générique. Après csharp-deep-delegates-events et csharp-pro-5-1

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
