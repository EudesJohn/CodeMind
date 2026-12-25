# Lua 5.4 — finalisation auteur en cours

État : **in_progress**. 27 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; Lua 5.4 standard : valeurs/portées/environnements/contrôle, fonctions/closures/retours multiples, tables/séquences/itérateurs, métatables/protocoles, texte/motifs/UTF-8, modules, erreurs/ressources/<close>, coroutines/GC, bibliothèque standard et frontières avec l’hôte/API C, tests/mesures/sérialisation validée et moteur de règles. Les API moteur et Luau demandent un autre contrat explicite.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 0 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/lua.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Moteur de règles et inventaire Lua. Le cahier des charges conserve toutes les exigences du programme :

- Définir tables, règles et états sans dépendances globales cachées.
- Valider données, gérer absences et erreurs explicitement.
- Tester modules, sérialisation et cycles de mise à jour.
- Documenter version, API hôte et limites d’exécution.

Productions fournies : evidence/course-finish-20261207/languages/projects/lua/regles.lua, evidence/course-finish-20261207/languages/projects/lua/test_regles.lua
Essais du projet : aucun reçu final disponible à cette photographie
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : lua -v (5.4 requis) ; lua test_regles.lua depuis le dossier des deux fichiers
Résultat attendu du projet : Regles: isolation, frontieres et refus verifies ; code 0

Cas de référence : instances/copie d’entrée isolées; retrait/épuisement; insuffisance/absence/zéro/négatif/flottant/texte; copie de sortie isolée; construction invalide

Écarts du projet : runtime absent : exécuter; import/export validé et fichiers bornés; cycles/annulation de coroutines; API C/hôte et ressources; allocations/GC/intégration et revue indépendante

- Aucun interpréteur Lua 5.4 trouvé dans PATH, temp OpenCode et outils connus ; exécuter les sources exactes avec un runtime coordonné, sans prétendre à une simulation.
- Compléter l’atelier API C (pile/protection/userdata/ownership) avec préliminaires C expliqués localement et outils hôte.
- Compléter itérateurs/GC/bibliothèque standard, puis production du moteur de règles et campagne de référence.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- lua-deep-close-lifetime — Fermer une ressource de portée et une coroutine abandonnée. Après lua-pro-8-1 et lua-pro-9-1, dans les approfondissements Lua 5.4
- lua-deep-data-without-eval — Valider un format de données sans exécuter son contenu. Après lua-pro-6-1 et lua-pro-8-1, avant le projet de moteur de règles

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
