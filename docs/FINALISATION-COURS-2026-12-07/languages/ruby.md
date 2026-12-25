# Ruby — finalisation auteur en cours

État : **in_progress**. 32 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; Ruby 3.4 : objets/expressions/contrôle/méthodes/arguments, tableaux/Hash/Enumerable/blocs/Proc/lambda, classes/modules/mixins/lookup/visibilité, exceptions/ressources/texte/encodages/JSON, bibliothèque standard (temps/fichiers/CLI), tests Minitest 5.25.4, concurrence Thread/Fiber et garanties de l’implémentation, gems/Bundler/coûts/livraison et gestionnaire de dépenses. Les extensions Ractor et bibliothèques supplémentaires demandent leur état/version et leurs propres sources.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 21 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/ruby.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Outil de gestion de dépenses Ruby. Le cahier des charges conserve toutes les exigences du programme :

- Modéliser dépenses, catégories et règles de validation.
- Traiter fichiers, JSON et erreurs sans perte silencieuse.
- Tester transformations, objets et frontières de dépendances.
- Livrer gem ou outil CLI avec dépendances verrouillées et documentation.

Productions fournies : evidence/course-finish-20261207/languages/projects/ruby/depenses.rb, evidence/course-finish-20261207/languages/projects/ruby/test_depenses.rb
Essais du projet : evidence/course-finish-20261207/languages/project-runs/20261207T105301738939Z/ruby/receipt.json (passed)
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : ruby -v ; ruby test_depenses.rb ; ruby depenses.rb exemple.json ; ruby depenses.rb absent.json
Résultat attendu du projet : Huit tests Minitest 5.25.4 sans échec/erreur/skip, assertions réelles conservées. CLI total en centimes sur stdout ; absence : diagnostic stderr et code 1

Cas de référence : total/regroupement; liste vide; validation complète avant mutation; zéro/négatif/texte/flottant/null/hors capacité; doublon/JSON/version; UTF-8 et sauvegarde/relecture; panne de chemin sans perte

Écarts du projet : propriétés de remplacement/durabilité sur plateforme cible; import grand/concurrent et restauration; aide/options/manifeste/verrou Bundler/packaging gem; mesures de coût; revue indépendante

- Manuel local master consulté ; distinguer les sections valables en 3.4 et acquérir les corps stables nécessaires avant figer la couverture.
- Compléter mixins/lookup/visibilité, encodages avancés, temps/CLI, coûts et limites Thread/Fiber/Ractor selon Ruby 3.4.
- Gem/CLI et verrou Bundler du projet doivent être finalisés et éprouvés sans dépendance globale implicite.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- ruby-deep-proc-lambda — Conserver un bloc dans une Proc ou une lambda. Après ruby-pro-3-1 et ruby-zero-methods
- ruby-deep-thread-fiber — Attendre un thread et reprendre une Fiber. Après ruby-pro-9-1 ; approfondissement de concurrence avant livraison

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
