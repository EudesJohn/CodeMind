# COBOL/GnuCOBOL — finalisation auteur en cours

État : **in_progress**. 29 leçons principales relues ; aucune acceptation indépendante ni déclaration de cours terminé.

Départ de zéro ; GnuCOBOL 3.2 format libre : divisions/groupes/PIC/USAGE/signaux/niveaux 88, validation numérique/arrondis/capacité, contrôle/PERFORM/paragraphes, tables/index/SEARCH/SORT, fichiers/statuts/ruptures, STRING/UNSTRING/COPY/REDEFINES, sous-programmes/ABI, bibliothèque intrinsèque/compilation/debug, reprise/idempotence/rapprochement et projet de facturation. JCL/encodages/transactions mainframe nécessitent un environnement identifié et une preuve distincte ; leur difficulté ne ferme pas les objectifs COBOL locaux.

Le débutant commence sans autre cours requis. Les introductions locales expliquent outil, fichier, lancement, valeurs puis contrôle. Les ajouts avancés proposés ont leur emplacement après leurs prérequis ; ils ne sont pas déplacés dans les premiers pas.

La production réservée corrige les exemples/contrats et remplace les questions génériques par des questions propres. Le fichier conserve les dix modules et leurs identifiants historiques ; les nouvelles notions distinctes sont remises en objets Lesson hors app/lib.

Preuves : 0 leçons disposent au moins d’un exemple exact lié à une exécution réussie conservée. Ce compteur ne valide ni leur consigne autonome complète, ni la couverture du cours. Les campagnes échouées ou interrompues restent dans evidence. Les preuves historiques ne sont transférées qu’après comparaison du champ UTF-8 et du fichier testé.

La matrice lisible par machine est `evidence/course-finish-20261207/languages/courses/cobol.json`. Elle conserve chaque objectif, l’ordre actuel, les lectures exactes, les preuves, les états séparés et les lacunes. Les sections des manuels non lues restent listées ; un index ou un corps récupéré n’est pas appelé lecture intégrale.

Projet de référence : Traitement de factures en lots COBOL. Le cahier des charges conserve toutes les exigences du programme :

- Définir dispositions de fichiers, champs numériques et règles de calcul.
- Traiter statuts de fichier, rejets et totaux de contrôle.
- Tester tri, ruptures, arrondis et reprise sans doublons.
- Livrer programme compilable, jeux d’essai et procédure d’exploitation.

Productions fournies : evidence/course-finish-20261207/languages/projects/cobol/factures.cob, evidence/course-finish-20261207/languages/projects/cobol/factures.txt
Essais du projet : aucun reçu final disponible à cette photographie
Revue du projet : en attente de relecture indépendante. Les exigences non démontrées restent ouvertes.

Travaux obligatoires restant visibles :

Procédure du projet : cobc -V ; cobc -x -free -Wall -debug factures.cob -o factures ; ./factures (Linux) ou .\factures.exe (PowerShell)
Résultat attendu du projet : Deux lignes acceptées et deux rejetées ; Lus=000004 Acceptes=000002 Rejetes=000002 ; Centimes=000000001000 ; code 0

Cas de référence : deux factures courantes; chiffres invalides/quantité zéro; fichier vide comptes nuls; fichier absent statut refusé/code1; ligne longue : erreur, pas fin normale

Écarts du projet : GnuCOBOL absent : compiler et exécuter; tri/ruptures par client; sorties persistantes; reprise durable sans doublons; taxes/arrondis/interfaces; dépassements de comptes/total, fichiers indexés, encodages et revue indépendante

- Aucun cobc/runtime GnuCOBOL trouvé dans les chemins existants ; compiler les fichiers exacts avec 3.2, -free -Wall -debug puis relever sorties/statuts/codes.
- Guide programmeur conservé 3.1 RC-1 (2020), manuel outils courant : confronter les contrats exercés au runtime 3.2 au lieu de présenter une édition unique.
- Fichiers indexés/relatifs, intrinsèques, tri fichier et reprise du lot de facturation avec journal durable restent à compléter et exécuter.
- Les nouvelles leçons de proposals/ ne sont pas encore raccordées au cours ; intégration et export/revue requis.
- Les corrections exactes de fragments historiques sont dans proposals/shared-corrections.json ; les champs des fichiers partagés restent inchangés tant que l’intégrateur ne les a pas appliqués.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.

Nouvelles leçons proposées :

- cobol-deep-redefines-validation — Valider une vue numérique avant de l’utiliser. Après cobol-pro-2-1 et cobol-pro-4-1 ; avant import de fichiers
- cobol-deep-search-all-contract — Chercher dans une table triée à clés uniques. Après cobol-pro-6-1 et cobol-pro-8-1
- cobol-deep-string-overflow — Assembler un texte en contrôlant sa capacité. Après cobol-pro-2-1 et cobol-pro-4-1 ; préparation des rapports

SHA de la réservation observé : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Tout changement invalide cette photographie pour une acceptation finale.

Les états practiced/verified de la matrice restent faux tant que la réalisation intégrale demandée par l’objectif n’est pas close : un exemple exécuté est signalé séparément. La remise ready_for_review interviendra après corrections/projets/intégrations suffisants ; completed exige le verdict explicite du vérificateur.
