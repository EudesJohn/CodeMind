# Parcours autonomes et ateliers — livraison 0.9

## Périmètre

Cette version poursuit la demande du 6 décembre : commencer chaque cours par une introduction et un mode d’emploi, enseigner ses prérequis sur place et conserver une progression accessible sans terminer un autre cours. Les documents fournis et les manuels embarqués restent consultables ; leurs passages et notices sont réunis dans la Documentation finale.

Les premiers pas couvrent les **56 cours et 488 étapes**. Ils sont relus par groupes : [langages](RELECTURE-LANGAGES-0.9.md), [frameworks et web](RELECTURE-FRAMEWORKS-0.9.md), [disciplines appliquées](RELECTURE-APPLICATIONS-0.9.md). La présence de ces introductions ne constitue pas une validation exhaustive de tous les ateliers historiques.

## Intégration

- Les locateurs documentaires des premiers pas sont conservés dans les leçons et accessibles depuis « Documentation → Repères des premiers pas ». Les liens PDF utilisent un identifiant de chapitre ou une page physique ; les liens de manuels résolvent des identifiants ou titres exacts, sans rapprochement approximatif silencieux.
- La documentation Django donne accès aux rappels Python et HTML déjà référencés dans le registre documentaire. Ces supports restent présentés comme des rappels, sans prétendre qu’un PDF Django a été fourni.
- Les notices ne sont plus répétées au bas de chaque lecture pédagogique. Elles restent accessibles depuis la documentation du cours et la fin du sommaire de chaque manuel.
- Les éditeurs conservent leurs brouillons et leurs identifiants. Les commandes d’édition, la console et les objectifs du défi disposent d’espaces distincts ; les résultats guidés ne sont plus enfermés dans une petite liste défilante. Une erreur du presse-papiers laisse le code disponible.
- L’identité du cours d’un exemple est transmise au laboratoire et à la console, même lorsqu’il diffère du cours sélectionné par l’apprenant.
- Python page physique 8 dispose d’un rendu pleine page qui conserve l’indentation ; le texte original reste inchangé. Voir le [contrôle documentaire](FIDELITE-DOCUMENTS-0.9.md).
- Cette même page propose une reprise du calcul avec ses espaces restaurés, directement transmise au laboratoire. Elle doit afficher 55 ; le rendu du PDF reste accessible pour comparer les deux présentations.
- L’ordre des lectures HTML, CSS, JavaScript, TypeScript et Django est corrigé dans l’index distribué et respecté par le lecteur. Le [relevé des passages](ORDRE-MANUELS-0.9.md) distingue les séquences relues du reste des manuels.
- Le [programme principal](PARCOURS-INTEGRE-0.9.md) affiche les lectures et les projets, après les premiers pas et dans les étapes prévues par le catalogue. Leur lecture et les leçons guidées gardent leurs suivis distincts.

## Vérification de la version intégrée

La campagne de livraison relancée à la demande de l’utilisateur confirme **987 tests Flutter réussis, sans échec**, dans `evidence/delivery-0.9/build-install-r4.log`. L’analyse statique ne signale aucune anomalie ; les 25 tests documentaires, 88 tests d’import, 300 cas Python, 96 essais Python de démarrage, 300 cas JavaScript, 100 solutions TypeScript en mode strict avec 300 cas exécutés, et 400 vérifications Chromium réussissent. Les 17 assets du moteur sont vérifiés dans l’APK. L’export conserve 56 cours, 488 premiers pas, 6 321 étapes et 168 projets. Les corrections des scénarios qui bloquaient la livraison sont décrites dans le [relevé de régressions](QA-REGRESSIONS-0.9.md).

Gradle confirme `BUILD SUCCESSFUL in 4m 57s`. Le contrôle de stabilité du script a ensuite retenu l’artefact parce que Flutter avait régénéré `GeneratedPluginRegistrant.java` pour la configuration release. Une comparaison de toutes les empreintes du relevé initial confirme que seul ce fichier généré a changé ; les autres fichiers suivis dans ce relevé sont identiques. Le fichier `release-r4/result.json` conserve cette interruption ; la vérification complémentaire et l’installation effective sont consignées séparément dans `release-r4/installed-verification.json`.

## APK et installation sur le téléphone

L’[APK ARM64 0.9.0](../dist/code-libre-0.9.0-arm64.apk), version Android `0.9.0+12`, représente **254 029 745 octets**. Sa signature v2 est valide et son certificat est identique à celui de la livraison 0.8.3. Son empreinte SHA-256 est :

```text
249c9dc30563a5aa51a2bf44db7180be9db14e9a2ef00bbd3131cda9b6ac082b
```

La mise à jour du **Motorola Edge 2024** (`ZY22JR5PLH`) a réussi le **6 décembre 2026 à 22 h 05**, avec `adb install -r`, sans désinstallation ni effacement des données. Le gestionnaire de paquets confirme `versionName=0.9.0` et `versionCode=12`. L’empreinte de l’APK réellement installé est identique à celle ci-dessus ; `MainActivity` démarre avec `Status: ok` et reste l’activité au premier plan. La capture `evidence/prototype/20261206-220553-244570-livraison-0-9.png` et son arbre XML montrent l’application ouverte sur l’éditeur d’introduction à React.

Cette vérification confirme la livraison, l’installation et le démarrage de l’artefact. Elle ne constitue pas une relecture exhaustive des contenus pédagogiques ni une inspection de chaque sauvegarde privée du téléphone.

Le rapprochement documentaire intégré de HTML, CSS, JavaScript, TypeScript, PHP, Python et Django a terminé avec **85 étapes, 246 locateurs exacts, aucune ancre manquante et aucune erreur d’intégrité**. Le rapport est conservé dans `evidence/delivery-0.9/documentary-alignment.json`. Ce contrôle identifie les passages ; il ne certifie pas la compréhension ni la couverture de toutes les pages.

Sur le Motorola Edge 2024, les **six essais du moteur Android** réussissent : les quatre langages locaux, l’erreur puis la reprise Python, l’arrêt puis la reprise JavaScript. Le paquet de test est séparé et l’empreinte de l’application utilisateur est conservée. Ces essais ne constituent pas une installation de l’APK de livraison. Les preuves sont dans `evidence/delivery-0.9/android-runtime-r2/`.

## Périmètre d’exécution

Python, JavaScript, TypeScript et SQLite disposent d’un moteur local sur le Web et Android. HTML/CSS disposent d’un aperçu. Les programmes qui nécessitent un compilateur, un serveur de framework, Node.js, le DOM, un paquet externe ou du matériel utilisent l’environnement expliqué dans leur cours. Le moteur TypeScript transforme les annotations et signale la syntaxe ; la vérification complète des types demeure une opération séparée. Les bases SQLite locales à la console sont recréées à chaque lancement.

Le [rapport d’exécution](EXECUTION-0.9.md) précise les autres limites et les contrôles du moteur. La relecture pédagogique de tous les exercices, les usages de bibliothèques absentes et les environnements externes ne doivent pas être déclarés validés par les seuls tests de l’application.
