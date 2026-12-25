# Java — finalisation auteur en cours

État : **in_progress**. 30 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; Java SE 21 sans preview : types/opérateurs/contrôle, méthodes/portées, classes/interfaces/records/égalité, exceptions/ressources, génériques/collections/streams, bibliothèque standard (texte/Unicode/nombres/dates/fichiers/réseau), concurrence/JMM/annulation, tests JUnit, persistance/JDBC/transactions, packages/modules/build/profilage et projet de prêts. Les bibliothèques et adaptateurs supplémentaires exigent leur édition propre ; les frameworks spécialisés ne sont pas implicitement couverts.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 22 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/java.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Gestionnaire de prêts de matériel. Le cahier des charges conserve toutes les exigences du programme :

- Modéliser objets, identités, disponibilités et transitions sans état incohérent.
- Valider les entrées, persister les données et gérer les conflits concurrents.
- Tester règles, erreurs, ressources et persistance.
- Fournir build reproductible, documentation des contrats et mesures de performance.

Productions fournies : evidence/course-finish-20261207/languages/projects/java/Prets.java
Essais du projet : evidence/course-finish-20261207/languages/project-runs/20261207T105301738939Z/java/receipt.json (passed)
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : javac -encoding UTF-8 --release 21 Prets.java ; java -cp . Prets
Résultat attendu du projet : Prets: contrats, refus, concurrence et export verifies ; code 0

Cas de référence : prêt 2 sur 3; rejeu de demande sans double retrait; clé réutilisée avec autre quantité refusée; insuffisance/zéro/matériel absent; retour; conflit concurrent; export UTF-8 et relecture; import doublon/négatif refusé sans mutation

Écarts du projet : identité du prêt et retour idempotent; persister déduplication des demandes après redémarrage; moteur transactionnel et pannes d’écriture; profilage/livraison; revue indépendante

- Exécution sur JVM 25.0.3 avec --release 21 ; essai sur un runtime 21 exact encore absent.
- JAR JUnit 1.11.4 non trouvé ; ateliers JUnit non exécutés dans cette phase.
- Compléter puis exercer texte/Unicode, BigDecimal, dates/horloge, réseau, packages/modules et profils JVM avec leurs corps sources exacts.
- Relier une vraie persistance transactionnelle et conserver la déduplication des demandes après redémarrage ; le projet actuel exporte seulement les stocks.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- java-deep-generic-wildcards — Écrire une fonction générique et choisir ses bornes. Après java-pro-5-1, avant java-pro-6-1 ; chapitre Génériques et collections
- java-deep-record-defensive-copy — Préserver un record qui contient une collection. Après java-pro-5-1 ; reprend les records de java-pro-3-1 après explication de List

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
