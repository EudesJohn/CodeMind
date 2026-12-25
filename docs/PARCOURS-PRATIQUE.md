# Extension des parcours de pratique — 0.5 et dossiers 0.6

Reprise du 5 décembre 2026. L’extension conserve les cursus Python, JavaScript et TypeScript déjà rédigés ainsi que les identifiants des leçons antérieures. Elle complète les plans de travail des 53 autres cours.

## Contenu intégré

Les 53 cours possèdent chacun dix modules rédigés pour leur sujet. Un module contient un principe, un exemple, une consigne autonome et un piège à examiner. Le plan du cours indique les prérequis, l’environnement, la documentation et le projet final avec ses exigences.

| Famille | Cours concernés | Modules | Activités |
| --- | --- | ---: | ---: |
| Web | HTML, CSS, React, Next.js, PHP, Angular, Vue, Tailwind CSS, Node.js, Django, ASP.NET Core | 110 | 1 100 |
| Langages | Java, C#, Go, Ruby, Kotlin, Lua, COBOL Programming | 70 | 700 |
| Systèmes et matériel | C, C++, Rust, Assembly, Verilog, Solidity, Arduino, PLC Programming | 80 | 800 |
| Mobile et jeux | Swift, SwiftUI, Dart, Flutter, C# for Unity, Godot, Pygame, GDScript, Roblox, Luau | 100 | 1 000 |
| Données et IA | SQLite, PostgreSQL, R, Excel, Power BI, Machine Learning, AI Prompts, AI Engineering, PySpark | 90 | 900 |
| Exploitation | Terminal, Git, PowerShell, Docker, Kubernetes | 50 | 500 |
| Sciences et sécurité | Physics, Chemistry, Cybersecurity | 30 | 300 |
| **Total** | **53 cours** | **530** | **5 300** |

Chaque module propose les mêmes dix démarches, appliquées à son sujet : définir le contrat, expliquer l’exemple, reconstruire sans copier, explorer une frontière, traiter un échec, diagnostiquer un défaut, réaliser une variante, construire les vérifications, intégrer au projet et soutenir la solution.

Il s’agit de **100 activités par cours sur dix sujets**, et non de 100 notions distinctes. Les questions de principe et de risque sont réutilisées entre les activités d’un même module. Le compteur ne doit donc pas être interprété comme le nombre de leçons substantielles ou d’évaluations indépendantes exigées dans `EXIGENCE-PEDAGOGIQUE.md`.

## Parcours dans l’application

1. Choisir un cours puis ouvrir **Programme**. La recherche et le filtre de chapitre permettent d’atteindre directement les activités.
2. Le bouton **Préparer ce parcours** affiche prérequis, environnement, projet, exigences et référence technique.
3. Lire le cours et répondre aux trois questions. Ce quiz seul ne termine pas une activité de pratique.
4. Réaliser le travail dans l’environnement indiqué, puis consigner sa production, ses essais et ses résultats dans **Pratique**.
5. Enregistrer le carnet. Après réussite du quiz, un carnet non vide permet de terminer l’activité. Un échec de stockage empêche la validation et l’attribution des XP.
6. Depuis **Programme**, ouvrir **Projets et preuves** (icône dossier). Chaque cours comporte trois jalons d’un projet de domaine : prototype, intégration, livraison et soutenance.
7. Consigner les preuves par critère, puis **Copier pour une revue** afin d’obtenir un dossier Markdown. Une fermeture normale sauvegarde les modifications ; si l’écriture échoue, l’écran reste ouvert.

L’écran indique **Activité enregistrée** et précise que le travail est déclaré, sans correction automatique de sa qualité. Le premier enregistrement de réussite rapporte 20 XP ; la répétition ne multiplie pas les gains. Fermer un brouillon enregistre les notes sans déclarer l’activité terminée.

## Compatibilité et contenu historique

Les 216 leçons des anciens modules courts restent présentes, dont les six exercices HTML et les 54 exercices guidés des cours « À découvrir ». Elles précèdent les nouvelles activités dans chaque cours. Les trois cursus approfondis contiennent 300 ateliers. Avec les 5 300 activités ajoutées, le catalogue contient donc **5 816 étapes enregistrables**.

Le format de sauvegarde reste en version 1. Les carnets utilisent les clés `identifiant:practice`, séparées du code et des réponses guidées. Les validations déjà stockées restent conservées.

Les dossiers de projets utilisent le champ optionnel `portfolios`, indexé par cours et jalon. Les anciennes sauvegardes sans ce champ restent lisibles. Enregistrer des preuves ne donne pas de XP et n’ajoute pas de validation de leçon. Les retours de revue restent des notes déclarées, sans vérification de leur auteur ou de leur qualité.

Le catalogue de la version 0.6 possède **24 parcours de spécialité** couvrant chacun des 56 cours. `PROGRAMMES.md` donne l’inventaire généré depuis le contenu embarqué ; trois dossiers par cours donnent **168 dossiers** au total.

## Limites et suite pédagogique

Les exemples des 53 plans sont des fragments ou des procédures contextualisés. Ils n’ont pas tous été compilés ou exécutés sur leurs environnements respectifs. Les procédures matérielles, les modèles physiques et les calculs chimiques demandent leurs propres vérifications ; les activités scientifiques livrées sont théoriques ou simulées.

Les 900 cas Python, JavaScript et TypeScript sont contrôlés séparément sur le poste de développement. Cela ne fournit aucun moteur général d’exécution dans l’application Android. Les ateliers Android de ces trois langages restent à correction structurelle.

L’exigence de 100 leçons substantielles par langage reste à satisfaire pour les 53 autres cours. Les dix modules et leurs activités donnent une trame de pratique utilisable ; ils doivent encore être enrichis en explications, exercices distincts, solutions exécutables et évaluations indépendantes. Le suivi de progression ne démontre pas une maîtrise professionnelle.

Les résultats des commandes et la disponibilité de l’APK sont consignés dans `COVERAGE.md` après leur vérification.
