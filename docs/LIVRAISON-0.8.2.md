# Code Libre Dev 0.8.2 — exemples en français

État : **APK 0.8.2+10 compilé et vérifié le 6 décembre 2026**, ARM64. L’application installée précédemment sur le Motorola Edge 2024 reste la 0.8.1. La demande suivante élargit la vérification aux éditeurs de tous les cours ; cet audit est distinct de cette livraison des exemples français.

APK : [code-libre-0.8.2-arm64.apk](../dist/code-libre-0.8.2-arm64.apk), 29 240 733 octets. SHA-256 : `968118774712e9a695e446d91305d1c74870c315838977e2a2ee22700aaea353`.

## Changement

Les lectures de démarrage Python affichent seize exemples adaptés en français : commentaires, chaînes de documentation, textes affichés, noms de variables pédagogiques et résultats correspondants. Les mots-clés et API conservent leur syntaxe. Une explication française accompagne le diagnostic natif `NameError`.

Chaque adaptation identifie son passage original et son empreinte. Le corpus original et les notices restent consultables. Les lectures et les exercices conservent leurs identifiants, sans modification des sauvegardes ni des points. Le [détail de la correction](CORRECTION-CODE-FRANCAIS.md) précise le périmètre et l’état réel des parcours.

## Contrôles effectués

- Exemples Python : **96 essais réussis**, originaux et adaptations françaises, ainsi qu’un exemple de commentaires exécuté sans invite interactive, avec Python 3.14.8.
- Analyse Flutter : aucune anomalie.
- Suite Flutter complète : **677 tests réussis** ; moteur documentaire : **25 tests réussis**.
- Lecture Python à 320 pixels : les onze introductions, les seize exemples français et la reprise au premier atelier passent dans le scénario ciblé.
- Export du catalogue : 56 cours, 5 833 étapes, 168 dossiers de projets et 24 parcours. Les six parcours approfondis ont chacun 100 ateliers distincts ; les 50 autres restent à compléter.

- Références existantes : 300 essais Python, 300 JavaScript et 300 TypeScript réussis ; les 100 solutions TypeScript passent la compilation stricte avec TypeScript 6.0.3.
- HTML/CSS/React : 300 références et 400 vérifications Chromium sans échec.
- Android : compilation et signature v2 valides ; paquet `dev.coderebuild.code_libre`, version `0.8.2`, code `10` confirmés. Les deux ressources documentaires intégrées à l’APK sont identiques aux sources vérifiées.

Les preuves sont dans [result.json](../evidence/delivery-0.8.2/android-final-1/result.json), [verification.log](../evidence/delivery-0.8.2/android-final-1/verification.log) et [artifact-verification.json](../evidence/delivery-0.8.2/android-final-1/artifact-verification.json). La chaîne a confirmé des sources stables pendant la compilation. Le contrôle des commentaires du catalogue est enregistré dans `evidence/french-lesson-code/catalogue-language-audit.json` ; il ne constitue pas une relecture pédagogique exhaustive.
