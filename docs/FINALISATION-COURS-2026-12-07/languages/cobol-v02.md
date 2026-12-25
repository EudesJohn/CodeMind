# COBOL/GnuCOBOL — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; GnuCOBOL 3.2 format libre : divisions/groupes/PIC/USAGE/signaux/niveaux 88, validation numérique/arrondis/capacité, contrôle/PERFORM/paragraphes, tables/index/SEARCH/SORT, fichiers/statuts/ruptures, STRING/UNSTRING/COPY/REDEFINES, sous-programmes/ABI, bibliothèque intrinsèque/compilation/debug, reprise/idempotence/rapprochement et projet de facturation. JCL/encodages/transactions mainframe nécessitent un environnement identifié et une preuve distincte ; leur difficulté ne ferme pas les objectifs COBOL locaux.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `cobol-library-numval-capacity` — Séparer texte numérique, arrondi et capacité. Après `cobol-deep-redefines-validation`. Exemple exact exécuté : non. Guide consulté 3.1 RC-1 ; cible d’exercice GnuCOBOL 3.2 non disponible. Résultats attendus, non observés.
- `cobol-library-calendar-validation` — Valider une date avant un calcul de calendrier. Après `cobol-library-numval-capacity`. Exemple exact exécuté : non. Programme à compiler et exécuter sur GnuCOBOL 3.2 ; aucune sortie native observée dans ce lot.
- `cobol-library-indexed-status` — Retrouver un enregistrement par une clé de fichier. Après `cobol-pro-8-1`. Exemple exact exécuté : non. Moteur indexé et runtime absents ; sorties attendues, aucune exécution revendiquée.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Aucun cobc/runtime GnuCOBOL trouvé dans les chemins existants ; compiler les fichiers exacts avec 3.2, -free -Wall -debug puis relever sorties/statuts/codes.
- Guide programmeur conservé 3.1 RC-1 (2020), manuel outils courant : confronter les contrats exercés au runtime 3.2 au lieu de présenter une édition unique.
- Fichiers indexés/relatifs, intrinsèques, tri fichier et reprise du lot de facturation avec journal durable restent à compléter et exécuter.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/cobol.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/cobol-before.json`.
