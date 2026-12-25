# Go — finalisation auteur en cours

État : **in_progress**. 32 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; contrat Go 1.22+, version exacte consignée : types/contrôle/fonctions, erreurs/panic/recover, slices/maps/pointeurs/structs/interfaces/génériques, packages/modules, bibliothèque standard (texte/UTF-8/temps/fichiers/JSON/HTTP), goroutines/canaux/context/mutex/modèle mémoire, tests/fuzzing/race/benchmarks, persistance/arrêt du service et projet de suivi de tâches.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 18 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/go.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Service de suivi de tâches Go. Le cahier des charges conserve toutes les exigences du programme :

- Définir contrats, types, erreurs et interfaces simples.
- Traiter HTTP, fichiers et annulation avec ressources bornées.
- Éviter courses de données et fuites de goroutines.
- Livrer tests, détection de courses, mesures et binaire reproductible.

Productions fournies : evidence/course-finish-20261207/languages/projects/go/service.go, evidence/course-finish-20261207/languages/projects/go/service_test.go
Essais du projet : evidence/course-finish-20261207/languages/project-runs/20261207T105301738939Z/go/receipt.json (passed)
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : go test -v -count=1 service.go service_test.go ; go test -race -count=1 service.go service_test.go (compilateur C compatible requis) ; go test -bench=. -benchmem service.go service_test.go
Résultat attendu du projet : TestContratsHTTP, TestConflitConcurrent et TestAnnulationSansMutation réussis ; code 0

Cas de référence : HTTP 201; corps vide/champ absent/null/inconnu/id invalide; deux documents JSON; titre 120/121 octets; corps >2048 octets; conflit concurrent; annulation sans mutation

Écarts du projet : dépôt persistant et restauration; vrai serveur/configuration/délais/santé/arrêt borné; race/fuzzing/benchmark exécutés; module et exécutable livrable; revue indépendante

- Détecteur de courses et outil C compatible non exécutés ; conserver go test -race et son contexte exact.
- Compléter et exercer UTF-8/runes, temps/horloge, panic/recover, mémoire Go et bibliothèque de fichiers avec sources précises.
- Service de référence en mémoire : dépôt persistant, configuration/serveur réel, santé et arrêt borné à terminer.
- Fuzzing borné et mesures représentatives non exécutés dans cette remise.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- go-deep-generic-constraint — Paramétrer une fonction avec une contrainte de type. Après go-pro-4-1 ; avant les approfondissements de bibliothèque

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
