# Kotlin/JVM — finalisation auteur en cours

État : **in_progress**. 29 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; Kotlin/JVM avec JDK 21 : valeurs/contrôle/fonctions/lambdas/extensions, nullabilité/conversions, classes/data/sealed/égalité, génériques/variance/projections, collections/séquences/fonctions de portée, bibliothèque standard/texte/nombres/temps/fichiers, erreurs/use, coroutines/Flow/annulation/état partagé/tests de temps, interop Java, build et catalogue. Android, Native et JS sont des cibles distinctes, pas des preuves implicites pour JVM. kotlinx.coroutines exige sa version propre.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 18 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/kotlin.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Gestionnaire de catalogue Kotlin. Le cahier des charges conserve toutes les exigences du programme :

- Définir modèle, nullabilité et règles de domaine explicites.
- Transformer des collections sans mutation accidentelle.
- Gérer fichiers, erreurs et concurrence structurée.
- Livrer tests, build et documentation de l’environnement.

Productions fournies : evidence/course-finish-20261207/languages/projects/kotlin/Catalogue.kt
Essais du projet : evidence/course-finish-20261207/languages/project-runs/20261207T105301738939Z/kotlin/receipt.json (passed)
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : kotlinc Catalogue.kt -jvm-target 21 -include-runtime -d catalogue.jar ; java -jar catalogue.jar
Résultat attendu du projet : Catalogue: cas courants, frontieres et refus verifies ; code 0

Cas de référence : retrait courant; insuffisance/absence/zéro; export/relecture et épuisement

Écarts du projet : interop Java réelle; coroutines/Flow avec édition cohérente; temps virtuel/pannes/doublons/capacité/conflit concurrent; livraison projet et revue indépendante

- Leçon partagée kotlin-zero-suspension-scope-cancellation exige 1.11.0 ; seul le JAR 1.8.0 existant est disponible. Les essais 1.8.0 ne sont pas transférables à cette exigence.
- Temps virtuel kotlinx-coroutines-test, échecs frères/supervision, Flow partagé et état mutable encore à expliquer/exercer au-delà des exemples actuels.
- Bibliothèque standard/interop et projet catalogue complet avec persistance restent à finaliser.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- kotlin-deep-variance-projections — Déclarer un producteur et projeter une entrée générique. Après kotlin-pro-6-1 ; approfondit T avant Flow<T>
- kotlin-deep-scope-functions — Choisir le résultat d’une fonction de portée. Après kotlin-pro-3-1 et kotlin-pro-4-1

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
