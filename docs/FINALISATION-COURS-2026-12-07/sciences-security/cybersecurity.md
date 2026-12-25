# Relecture Cybersecurity — sciences-security

- Statut auteur: **in_progress**. Aucun statut ready/completed/accepted n’est déclaré.
- Auteur courant: `ses_da89ba386ffegYSqy8RRFx0AXJ`; coordinateur: `ses_da8ddde6bffetWqgN2Cz4FbCw5`.
- Production avant: `990e771f9a7dcfd8a10e6334d4b56aba22a09f4edb4d8599e3bf0e2dbcceea84`; production après assemblage: `b6e6485fb9db831bf220875813e0e66d4cf0802153b3095988b772b69d81c2b8`.
- Lecture de corps: voir `source-readings/targeted-body-readings.json` (SHA `d383c646d55afb7ef3155386397b0d8daa0e6420378b2798ad131934c6cb1ae3`). Les sommaires et index non lus restent explicitement hors lecture.

## Périmètre et couverture

Parcours autonome de sécurité web défensive autour d’un service de notes fictif local: menace, identité, sessions, autorisations, entrées, DOM, fichiers, journalisation et reprise.

25 IDs de leçons du registre baseline sont conservés dans la matrice; cela documente la relecture des contenus locaux, pas une lecture exhaustive des manuels documentaires.

## Corrections et propositions

10 champs de production ont été sauvegardés avant modification et liés à leurs locateurs. Les nouvelles leçons proposées sont hors production dans `proposals/advanced-lessons.dart` et leur intégration n’est pas revendiquée.

## Preuves et limites

Les scripts de référence sont locaux et défensifs. Ils ne lancent ni Flutter/pub/Gradle, ni simulateur matériel, ni cible réseau. Les sorties et SHA sont ajoutés après exécution. Une note de carnet ou un résultat de test auteur ne vaut pas acceptation indépendante.

## Ouvertures

- Couvrir les autres pertinentes sections de la source, sans confondre sommaire et corps.
- Faire relire les corrections et propositions par le vérificateur indépendant.
- Intégrer les leçons proposées seulement après décision de l’intégrateur et nouveau SHA.
- Exécuter séparément le laboratoire HTTP/browser prévu par le périmètre; la preuve actuelle est standard-library, SQLite mémoire et fichiers temporaires.
- NIST reste une source de passages sélectionnés, pas un manuel hors connexion ni une attestation CSF.
