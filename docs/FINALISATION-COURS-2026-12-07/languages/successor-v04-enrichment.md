# Relais successeur V04 — lot languages

État : `in_progress`. Ce rapport enrichit uniquement les matrices et preuves du lot; il ne modifie pas `app/lib/data/curricula/professional_languages.dart`.
SHA production vérifié : `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`.
Les matrices V01/V02/V03/V04, livraisons figées et preuves antérieures restent conservées. Aucun succès SHA-identique n’a été rejoué.

## Handoff par cours

### java
- Objectifs V04 détaillés : 1.
- Sources réellement lues dans l’ajout V04 : 0; plages et SHA dans la matrice.
- Exercices documentés : 1; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 2.

### csharp
- Objectifs V04 détaillés : 1.
- Sources réellement lues dans l’ajout V04 : 2; plages et SHA dans la matrice.
- Exercices documentés : 1; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 2.

### go
- Objectifs V04 détaillés : 5.
- Sources réellement lues dans l’ajout V04 : 6; plages et SHA dans la matrice.
- Exercices documentés : 2; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 4.

### ruby
- Objectifs V04 détaillés : 4.
- Sources réellement lues dans l’ajout V04 : 5; plages et SHA dans la matrice.
- Exercices documentés : 2; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 3.

### kotlin
- Objectifs V04 détaillés : 1.
- Sources réellement lues dans l’ajout V04 : 1; plages et SHA dans la matrice.
- Exercices documentés : 2; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 3.

### lua
- Objectifs V04 détaillés : 1.
- Sources réellement lues dans l’ajout V04 : 1; plages et SHA dans la matrice.
- Exercices documentés : 1; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 3.

### cobol
- Objectifs V04 détaillés : 1.
- Sources réellement lues dans l’ajout V04 : 1; plages et SHA dans la matrice.
- Exercices documentés : 1; état conservé séparément entre observé, attendu et contrôle mutant.
- Projet(s) et preuves : 1; limites : 3.

## Limites communes

- Les SDK/runtimes absents (.NET, Lua hôte, GnuCOBOL, JUnit et coroutines-test selon les cas) restent des limites explicites; aucune installation n’a été faite.
- Les preuves de projet ne valident pas à elles seules la couverture pédagogique complète ni les exercices autonomes historiques.
- Une preuve de mutant attendu en échec est un contrôle de sensibilité, pas une réussite de l’original.
- Aucun cours n’est présenté comme prêt pour une décision indépendante.

## Réservation

Seuls `app/lib/data/curricula/professional_languages.dart`, `evidence/course-finish-20261207/languages/` et `docs/FINALISATION-COURS-2026-12-07/languages/` sont concernés. Aucun build Flutter/pub/Gradle/device et aucun nouvel enfant.
