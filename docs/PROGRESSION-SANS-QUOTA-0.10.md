# Progression par notion, sans quota — 0.10

La progression principale des programmes professionnels générés suit une leçon par notion rédigée. Les manipulations d’un même module partagent le carnet de cette leçon. Le nombre de modules et de leçons dépend du contenu ; aucun minimum de cent activités ni obligation de dix validations par notion n’est ajouté.

## Sélection commune

`Lesson.supplementaryPractice` vaut `false` par défaut. Dans les programmes qui utilisaient dix variantes d’une même notion, l’activité historique `*-pro-<module>-1` devient la leçon principale ; les variantes `2` à `10` portent ce drapeau à `true`.

`Course.lessons` reste le registre complet des activités. `Course.learningLessons` fournit la sélection principale et `Course.supplementaryLessons` les activités au choix. `nextLearningLesson` et `completedLearningLessonCount` calculent la reprise et le compteur depuis cette même sélection.

Cette sélection est utilisée par :

- le contrôleur de reprise et la sélection du premier cours inachevé d’une spécialité ;
- la route, le programme et son bouton de reprise ;
- l’accueil, le parcours visuel et le catalogue ;
- les spécialités, les compteurs par cours et le profil.

Le constructeur de route conserve aussi l’ordre relatif des leçons lorsqu’un chapitre réapparaît : une introduction historique placée entre deux modules garde sa position. Les leçons restent présentes avec un plan documentaire partiel ou indisponible. Lectures et projets documentaires conservent leur suivi propre.

## Carnet et pratique complémentaire

La leçon principale présente la notion, son exemple, son erreur fréquente et sa réalisation autonome. Son carnet réunit les dix manipulations historiques : contrat, lecture commentée, reconstruction, frontière, échec, diagnostic, variante, vérifications, intégration et revue. Ces sous-étapes se choisissent selon les besoins de la production ; elles ne déclenchent pas dix quiz ou dix validations obligatoires.

Le programme propose un interrupteur « Pratique complémentaire », désactivé à l’ouverture. Il affiche les anciennes variantes, identifiées comme facultatives et recherchables avec les mêmes filtres. L’ouverture d’une variante retrouve son code et son carnet. Après sa validation, l’action de reprise mène à la prochaine leçon principale manquante.

## Compatibilité des sauvegardes

Aucun identifiant d’activité n’est supprimé ou renommé. Le format de sauvegarde reste en version 1. Les ensembles `completed`, les erreurs, les brouillons de code et les clés `:practice` ou `:exercise` gardent leurs valeurs ; la fusion des sauvegardes conserve son comportement.

Une ancienne validation de la première activité d’un module compte toujours pour sa leçon principale. Les variantes déjà terminées restent enregistrées. Une variante terminée seule n’invente pas la validation de la leçon principale. Les variantes inachevées ne bloquent plus le module suivant ni le cours suivant d’une spécialité.

Le solde de XP n’est pas recalculé. Toute première validation d’une activité conserve le gain existant de 20 XP, y compris en pratique complémentaire ; refaire la même activité n’accorde pas de second gain. Les missions quotidiennes continuent de suivre les activités et les présentent sous ce nom. Les compteurs de leçons principales utilisent uniquement `learningLessons`.

Les ateliers distincts HTML, CSS et React et les contenus Python, JavaScript et TypeScript restent entièrement dans la progression principale. Leur contenu et leurs identifiants n’ont pas été modifiés par cette correction.

## Vérifications effectuées le 7 décembre 2026

L’analyse Dart ciblée a retourné `No issues found!` sur les neuf fichiers de production attribués et les cinq fichiers de tests ajoutés ou ajustés. Le formateur Dart a été exécuté sur ce même périmètre.

Un audit exécuté avec le SDK Dart seul a chargé les données réelles et contrôlé :

- les 56 cours, leurs identifiants uniques et la partition principale/complémentaire ;
- une leçon principale par module pour les 50 programmes générés concernés ;
- la conservation des anciennes variantes et la présence des dix sous-étapes dans le carnet principal ;
- les 24 spécialités, sans activité complémentaire dans leur sélection principale ;
- 168 routes, soit trois configurations documentaires par cours, avec tous les identifiants principaux dans l’ordre exact ;
- la reprise du premier au deuxième module Git et les compteurs insensibles aux validations complémentaires.

Résultat de cette photographie du catalogue partagé : **6 483 activités enregistrées, dont 1 983 leçons principales et 4 500 activités complémentaires**. Les ajouts pédagogiques concurrents peuvent faire évoluer les totaux du registre et des leçons principales. Les 168 routes vérifiées ne présentent plus d’écart d’ordre. Le premier passage avait détecté 66 écarts, dus au regroupement des introductions et aux plans documentaires partiels ; le contrôle a ensuite été réexécuté après correction avec zéro écart.

Les sources et le résultat détaillé de cet audit local se trouvent dans le répertoire temporaire approuvé, sous les noms `progression-main-audit.dart` et `progression-main-audit.json`. L’exécution depuis `app/` utilise le SDK directement, sans résoudre les dépendances :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages=.dart_tool/package_config.json 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\progression-main-audit.dart'
```

`app/test/core_progression_test.dart` ajoute les scénarios de progression principale, de sauvegarde v1, de brouillons et XP facultatifs, de passage entre cours d’une spécialité, d’accord accueil/catalogue/programme et d’ouverture volontaire d’une ancienne activité. Les tests existants de route comparent maintenant la sélection principale ; les contrôles du registre historique restent distincts de la progression.

**Limite de vérification : les tests Flutter et les interactions graphiques n’ont pas été exécutés dans cette mission.** Leur code a été analysé. Flutter, Gradle, la résolution des dépendances et la construction APK sont réservés à la campagne unique de l’intégrateur. L’audit Dart pur vérifie les données et les routes ; il ne remplace pas les tests du contrôleur Flutter, du stockage ou des écrans.

Les outils d’export et les inventaires générés ne font pas partie des fichiers attribués à cette mission. Tout export qui utilise encore `Course.lessons.length` décrit le registre complet ; il doit utiliser `learningLessons` pour annoncer un nombre de leçons principales.
