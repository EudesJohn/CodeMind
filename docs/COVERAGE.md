# Matrice de couverture

## Vérification des éditeurs — sources locales 0.8.3

L’[audit par cours](AUDIT-EDITEURS.md) distingue les 606 espaces de code guidé de six cours, les 5 600 carnets et les 54 exercices à compléter. L’analyse statique est sans anomalie ; la suite complète compte 806 tests Flutter réussis, dont 127 scénarios d’éditeurs couvrant les 56 cours. Ces contrôles ne fournissent pas de moteur général d’exécution aux langages qui n’en ont pas. Le rapport contient le périmètre des essais Android, les preuves et la correction de la perte de saisie pendant une sauvegarde lente.

## Extension 0.8 — bibliothèque documentaire

| Fonction | Implémentation | Limite |
| --- | --- | --- |
| Sources | 56 références de cours ; accès, inconnues et état affichés. | Références générales, sans provenance démontrée des anciennes leçons. |
| Originaux | 16 documents Python, 1 276 passages, sections, versions, empreintes et notices hors connexion. | Copies documentaires, sans validation pédagogique ; autres cours et PDF non importés. |
| Recherche | Passages exacts avec renvoi au contexte et à l’original ; absence explicite de résultat. | Recherche lexicale, sans embeddings ni réponse IA. |
| Suivi documentaire | Favoris, notes et lectures par version ; sauvegarde v1 compatible. | Suivi personnel distinct des XP et des compétences. |
| Acquisition | Proxy système/environnement, mode proxy obligatoire, HTTPS et liste de destinations bornée. | Outillage local, sans crawler mondial ni exposition serveur. |
| Contrôle éditorial | Registre SQLite local, rôles, droits, revues, transitions, transaction et retrait. | Pas d’authentification réseau ni de revue disciplinaire fabriquée. |
| Récupération | Export brut depuis une sauvegarde de démarrage illisible. | Ne répare pas automatiquement un contenu corrompu. |

La chaîne Android du 5 décembre 2026 a terminé avec une analyse sans anomalie, **663 tests Flutter**, **25 tests documentaires**, **900 cas Python/JavaScript/TypeScript** et **400 vérifications Chromium HTML/CSS/React** réussis. L’APK `dist/code-libre-0.8.0-arm64.apk` est compilé et vérifié. Ses sources applicatives et son empreinte ont été contrôlées à la reprise du 6 décembre. La compilation web sans CDN et **six contrôles de la bibliothèque dans Chromium** ont aussi réussi : recherche et lecture hors connexion, notes sans XP, original via le proxy, favoris et notes conservés après rechargement à petite largeur. Aucune ressource externe n’est demandée par la page applicative.

Le 6 décembre, la version **0.8.0+8 a été installée sur le Motorola Edge 2024 / Android 16**, en mise à jour de la 0.6 sans désinstallation. L’empreinte de l’APK installé correspond à l’artefact vérifié ; lancement et affichage de l’activité HTML « Travailler avec les listes » observés. Les fonctions documentaires et la migration détaillée de la progression restent à contrôler sur appareil.

Voir [le périmètre d’implémentation](documentary/IMPLEMENTATION-0.8.md) et [la livraison 0.8](LIVRAISON-0.8.md) pour les preuves et le parcours web. Les sections suivantes conservent les vérifications historiques de leurs versions respectives.

## Extension 0.6 — programmes, pratique et projets

| Fonction | Implémentation | Limite |
| --- | --- | --- |
| Catalogue | 56 cours dans sept catégories ; 5 816 étapes ; 24 parcours de spécialité couvrant chaque cours. | Le catalogue définit le périmètre couvert ; il ne représente pas tous les langages et métiers existants. |
| Programmes | Dix modules, prérequis, environnement, référence et projet pour chaque cours. | Les 53 extensions proposent dix sujets pratiqués en 100 activités ; ce ne sont pas 100 notions nouvelles. |
| Ateliers existants | 100 ateliers distincts Python, JavaScript et TypeScript ; 900 cas de référence sur le poste. | Les vérifications guidées Android restent structurelles. |
| Pratique | 5 300 nouvelles activités ; quiz à trois questions et carnet non vide enregistré requis. | Le contenu du carnet est une déclaration de travail, sans notation automatique de la production. |
| Projets | 168 dossiers à trois jalons : prototype, intégration, livraison et soutenance ; critères et preuves sauvegardés. | Les jalons partagent un même projet de domaine qui s’enrichit ; ils ne représentent pas trois projets indépendants. |
| Revue | Export Markdown par copie, preuves par critère et retours de revue. | L’identité du relecteur et la qualité des preuves ne sont pas vérifiées par un service. |
| Compatibilité | Anciennes leçons et sauvegarde version 1 conservées ; dossiers ajoutés dans un champ optionnel. | L’extension des programmes augmente les compteurs ; les acquis historiques ne sont pas réévalués. |
| Livraison Android | APK `0.6.0+6` ARM64 compilé, signature v2 et métadonnées vérifiées ; 19 177 245 octets. Permission Internet absente. Mise à jour installée sur Motorola Edge 2024 / Android 16 le 5 décembre 2026, empreinte installée identique et affichage de cours observé. | Signature locale de développement ; migration de la progression et vérification complète des interactions sur téléphone encore à effectuer. |

Vérifications du 5 décembre 2026 : analyse sans anomalie, **536 tests Flutter réussis**, **900 cas de référence Python/JavaScript/TypeScript réussis** et 100 solutions TypeScript compilées en mode strict. APK : `dist/code-libre-0.6.0-arm64.apk` ; empreinte dans `dist/SHA256SUMS.txt`.

Les vérifications et l’artefact de cette version sont consignés dans `LIVRAISON-0.6.md`. L’exigence de 100 leçons distinctes par langage, l’exécution générale dans Android et la revue pédagogique indépendante restent ouvertes dans `EXIGENCE-PEDAGOGIQUE.md`.

## Extension 0.4 — parcours approfondis

Cette section conserve les observations de la version 0.4 ; elle ne décrit pas les compteurs actuels.

| Fonction | Implémentation actuelle | Limite |
| --- | --- | --- |
| Catalogue | 56 cours, 419 leçons ; deux parcours de 100 leçons : Python et JavaScript. | Les 54 autres cours restent des modules courts, à étendre selon `EXIGENCE-PEDAGOGIQUE.md`. |
| Cours approfondis | 10 chapitres par parcours ; objectifs, explication, solution de référence, raisonnement, erreur fréquente, méthode et variante autonome par leçon. | La quantité ne constitue ni une couverture exhaustive ni un pourcentage de compétence. |
| Quiz | Trois questions corrigées par leçon approfondie ; toutes sont requises avant validation. | Une question de lecture ou un quiz ne remplace pas une réalisation autonome. |
| Ateliers | 100 Python et 100 JavaScript ; signature et constructions demandées, commentaires ignorés. | Contrôle structurel dans Android ; il ne garantit pas la syntaxe ni le résultat à l’exécution. |
| Références exécutables | Trois cas pour chacun des 200 ateliers ; solutions exécutées avec Python et Node sur le poste. | Ce contrôle des solutions rédigées ne fournit pas de moteur d’exécution aux utilisateurs Android. |
| Pratique autonome | 200 consignes distinctes, dont 20 projets de synthèse, et carnet de code/essais sauvegardé par leçon. | Travaux ouverts à exécuter et relire ; aucune note professionnelle automatique. |
| Programme | Recherche par notion, sélection de chapitre, filtre des leçons à terminer, accès direct aux leçons avancées. | Le chemin visuel conserve son organisation initiale ; le programme facilite les grands parcours. |
| Compatibilité | Identifiants existants et sauvegarde version 1 conservés ; brouillons de pratique dans des clés séparées. | Les exercices de certains identifiants ont été enrichis ; les validations historiques restent enregistrées. |
| Livraison Android | APK 0.4.0+4 compilé, signature v2 vérifiée et métadonnées confirmées ; `dist/code-libre-0.4.0-arm64.apk`. | Téléphone absent de la liste ADB : installation et essai réel de cette version non effectués. |

### Vérifications de la version 0.4.0

Exécution complète de `tools/build_android.ps1` le 4 décembre 2026 :

- analyse Flutter : aucune anomalie ;
- tests Flutter : **369 réussis**, y compris navigation dans un programme de 100 leçons, trois questions obligatoires, correction des ateliers, sauvegarde de pratique autonome et écran de 320 × 640 avec clavier ;
- **300 cas Python** dans 100 ateliers et **300 cas JavaScript** dans 100 ateliers exécutés sur le poste ;
- Gradle `assembleRelease` : `BUILD SUCCESSFUL` ;
- signature APK v2 vérifiée ; package `dev.coderebuild.code_libre`, versionName `0.4.0`, versionCode `4` ;
- APK ARM64 : 18 521 885 octets. Empreinte dans `dist/SHA256SUMS.txt` ;
- ADB : aucun appareil connecté. Aucun essai sur téléphone de la version 0.4.0 n’est revendiqué.

Les avertissements de dépréciation Kotlin/Gradle existants n’ont pas empêché la compilation. La signature reste celle de développement locale du prototype.

## Historique 0.1

Cette matrice distingue l'observation de Coddy de notre propre implémentation. « Implémenté » ne signifie pas copie exacte ni parité complète.

| Fonction | Notre version 0.1 | Vérification |
| --- | --- | --- |
| Navigation principale | Sept destinations ; palette sombre, chemin à nœuds et cartes inspirés des écrans observés. Icônes créées avec les ressources standard de Flutter. | Test de navigation à 320 × 640, sans exception de mise en page. Comparaison sur téléphone à compléter. |
| Catalogue | Recherche et sélection de HTML, CSS, Python, JavaScript. | Test de recherche et de changement de parcours. |
| Leçons | 15 fiches originales et leurs quiz : 6 HTML, 3 CSS, 3 Python, 3 JavaScript. | Identifiants uniques, réponses valides et tests d'interaction. |
| Correction HTML | 6 exercices avec contrôle de l'arbre HTML et des attributs ; résultats par condition. | Modèles incomplets refusés et solutions valides acceptées ; cas de commentaires, ordre, indentation et parenté. |
| Éditeur HTML | Saisie, réinitialisation confirmée, solution consultable, brouillon sauvegardé en quittant l'écran. | Sauvegarde des brouillons testée au niveau du contrôleur. Validation réelle sur téléphone à compléter. |
| Aperçu web | WebView Android locale, JavaScript désactivé, fichiers et accès réseau bloqués. | Implémentation native ; validation réelle sur téléphone à compléter. |
| Exécution Python / JavaScript | Pas de moteur d'exécution dans la version 0.1. Les modules correspondants sont explicitement des fiches et quiz. | Ne pas annoncer une compilation ou une exécution générale de ces langages. |
| Progression | Sauvegarde locale confirmée par Android avant publication de l'état ; 20 XP à la première validation d'une leçon. | Tests de redémarrage du contrôleur, écritures concurrentes et échec de stockage. |
| Entraînement | Reprise des leçons ayant enregistré une erreur ; suppression de l'erreur après validation. | Test d'échec puis de réussite d'un quiz. |
| Missions et série | Objectifs locaux de 1, 2 et 3 leçons distinctes par jour ; série selon les dates locales. | Changement de jour, expiration de série et passage d'année testés. |
| Personnalisation | Quatre couleurs d'interface gratuites et enregistrées. | Persistance du choix testée avec les écritures concurrentes. |
| Projets | Création, édition HTML / CSS, aperçu local, enregistrement et suppression confirmée. | Stockage testé ; parcours complet sur appareil à compléter. |
| Cartes de savoir | Trois cartes originales, révélation sans quota, collection locale et quiz. | Persistance de la collection testée ; interface sur appareil à compléter. |
| Profil | Statistiques réelles de l'installation locale. | Aucun faux utilisateur ou classement prérempli. |
| Guide | Recherche dans les quinze fiches locales. | État sans résultat testé. |
| Gratuité | Aucun achat, publicité, abonnement ni quota d'énergie dans le prototype. | Inspection du code et des dépendances ; permission réseau de la version release à vérifier dans l'APK. |
| Terminal, entretien, amis, escouades, classement en ligne, notifications, certificats, IA | À construire. | Les fonctions non disponibles sont signalées ; aucun résultat réseau fictif. |
| Export, restauration externe et synchronisation | À construire. | La désinstallation peut effacer les données locales. |

## Vérifications automatiques du 4 décembre 2026

- `flutter analyze --no-pub` : aucune anomalie lors du dernier passage avant correction du sélecteur de liste ; passage final à relancer après modifications.
- `flutter test --no-pub --reporter expanded` : **25 tests réussis** après correction du contrôle de la deuxième entrée d'une liste.
- La compilation APK et les vérifications sur le téléphone sont encore en cours au moment de cette rédaction.

## Écarts visuels connus

La typographie, les illustrations, les icônes tridimensionnelles, les animations, la géométrie exacte du chemin et les événements temporaires de Coddy ne sont pas reproduits à l'identique. La version 0.1 sert de base fonctionnelle testable. Les captures originales restent locales et ne sont pas intégrées aux ressources de l'APK.
