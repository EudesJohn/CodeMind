# Code Libre Dev — 0.8.2

Prototype Android indépendant et gratuit, réalisé à partir d'une observation fonctionnelle de l'application Coddy sur le téléphone de l'utilisateur.

La 0.8.2 adapte en français seize blocs de code des lectures de démarrage Python, en conservant les sources originales et leurs licences. Voir [la correction des exemples](../docs/CORRECTION-CODE-FRANCAIS.md).

La priorité documentaire et les limites de provenance sont décrites dans [le périmètre 0.8](../docs/documentary/IMPLEMENTATION-0.8.md). La bibliothèque contient 16 documents Python originaux autorisés hors connexion, 56 références de cours, une recherche de passages, des favoris et des notes. Les anciennes activités restent identifiées comme héritage à documenter. Aucun professeur IA ni serveur multiutilisateur n’est activé. [Le rapport de livraison](../docs/LIVRAISON-0.8.md) rassemble les validations, l’empreinte de l’APK et l’état des essais sur appareil.

## Ce qui fonctionne

- Catalogue de 56 cours et 24 parcours de spécialité couvrant tous les cours.
- 100 ateliers approfondis chacun pour Python, JavaScript et TypeScript, avec trois questions et trois cas de référence par atelier ; 100 ateliers distincts chacun pour HTML, CSS et React, avec vérification dans Chromium.
- Dix modules et 100 activités de pratique pour chacun des 50 autres cours, avec prérequis, environnement et projet. Les activités reprennent dix sujets ; elles ne représentent pas 100 notions distinctes.
- Conservation des 216 leçons historiques des autres cours, dont 54 exercices guidés et six exercices de structure HTML, et ajout de dix-sept lectures de démarrage Python/HTML. Total : 5 833 étapes enregistrables.
- Aperçu HTML / CSS local sur Android, avec JavaScript et réseau désactivés.
- Progression, erreurs à revoir, brouillons et projets enregistrés localement.
- 168 dossiers de projets : trois jalons par cours, avec critères, preuves, retours de revue et copie Markdown.
- Objectifs quotidiens, série d'activité, thèmes gratuits et trois cartes de savoir.

Les ateliers Python, JavaScript et TypeScript utilisent un correcteur structurel sur Android. Leurs solutions sont vérifiées sur le poste de développement ; aucun moteur général de ces langages n’est embarqué. Les nouvelles activités demandent trois réponses correctes et un carnet enregistré, dont la qualité reste à relire. Les autres exemples et procédures ne sont pas tous vérifiés à l’exécution. Les preuves et retours de projets sont déclarés par l’apprenant, sans certification automatique. Voir `../docs/PROGRAMMES.md` et `../docs/EXIGENCE-PEDAGOGIQUE.md` pour le périmètre exact.

## Développement sur ce poste

Depuis `D:\Coddy-Rebuild` :

```powershell
powershell -ExecutionPolicy Bypass -File tools/build_android.ps1
```

Ajouter `-Install` pour installer l'APK sur le téléphone autorisé. Le script utilise Flutter 3.38.4, Java 25, Gradle 9.5.0 et le SDK Android déjà présents, et travaille hors connexion avec leurs caches locaux. Les emplacements peuvent être précisés par paramètres. Les caches nécessaires doivent être disponibles sur une autre machine.

Le script place l’APK dans `dist/code-libre-0.8.2-arm64.apk` à la racine du projet après validation. Cette version cible Android 7.0 / API 24 ou ultérieur sur appareil arm64. Elle utilise une signature de développement et n'est pas une publication Play Store.

La version web utilise un stockage local au navigateur et le téléchargement/import de sauvegardes JSON. `../tools/verify_web.ps1` compile ses ressources sans CDN et exécute les parcours Chromium via le proxy défini dans l’environnement. Le navigateur du téléphone utilise ses propres réglages de proxy pour ouvrir les originaux ; aucun proxy du poste n’est intégré à l’application.

## Vérifications

L’[audit des éditeurs intégrés](../docs/AUDIT-EDITEURS.md) décrit les essais de saisie, sauvegarde, reprise et correction pour chaque cours, ainsi que les limites des éditeurs de code et des carnets. Les scénarios partagés sont dans `test/editor_audit_scenarios.dart` ; `../tools/verify_editors_device.ps1` les exécute dans un paquet Android séparé.

```powershell
D:\tools\flutter\bin\flutter.bat --no-version-check analyze --no-pub
D:\tools\flutter\bin\flutter.bat --no-version-check test --no-pub --reporter expanded
```

Le SDK Flutter doit être autorisé par Git pour l'utilisateur courant ; le script de compilation configure cette exception uniquement dans son propre processus.

## Structure

- `lib/data/catalog.dart` : modèles de cours, quiz et conditions de correction.
- `lib/data/curricula/` : ateliers des trois langages et modules des autres cours.
- `lib/data/professional_curriculum.dart` : plans de travail et démarches de pratique.
- `lib/data/assessment.dart` : jalons et critères de production, preuves et export de dossier.
- `lib/data/progress.dart` : progression, sérialisation et écritures séquentielles.
- `lib/ui/` : parcours, catalogue, entraînement, éditeur et outils.
- `android/app/src/main/kotlin/` : sauvegarde locale Android et aperçu WebView isolé du réseau.
- `test/` : contrôles de correction, persistance et interfaces.

Les captures originales ne font pas partie des ressources de l'application. La matrice des fonctions disponibles et les écarts connus figurent dans `../docs/COVERAGE.md`.
