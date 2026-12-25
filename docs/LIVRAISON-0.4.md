# Livraison locale 0.4.0

Date : 4 décembre 2026. Application Android indépendante `dev.coderebuild.code_libre`.

## Résultat disponible

- APK ARM64 : `dist/code-libre-0.4.0-arm64.apk`, versionCode 4, 18 521 885 octets.
- 56 cours et 419 leçons dans le catalogue.
- Python : 100 leçons en dix chapitres ; JavaScript : 100 leçons en dix chapitres.
- Chaque nouvelle leçon : objectifs, explication, exemple, raisonnement, erreur fréquente, trois questions corrigées, code à écrire, trois cas de référence et travail autonome.
- Programme consultable par chapitre et par recherche, avec filtre des leçons à terminer.
- Carnet de pratique par leçon, conservé indépendamment du quiz et des XP.

## Vérification effectuée

Commande : `tools/build_android.ps1`.

Analyse sans anomalie, 369 tests Flutter réussis, 300 cas Python et 300 cas JavaScript vérifiés sur les interpréteurs du poste. Compilation release réussie ; signature v2 et métadonnées de version vérifiées. Les empreintes des APK sont conservées dans `dist/SHA256SUMS.txt`.

## Portée de la livraison

Il reste à enrichir les 54 autres cours, dont les autres langages de programmation. Ce résultat ne satisfait donc pas encore la demande globale de 100 leçons approfondies pour chaque langage. Les projets autonomes sont des consignes de réalisation et de vérification, pas des productions de l’apprenant déjà évaluées.

La correction Python/JavaScript dans l’application vérifie les constructions de code demandées. Elle n’exécute pas les programmes saisis sur Android. Les références vérifiées sur le poste ne doivent pas être confondues avec un moteur d’exécution embarqué. Les exemples de navigateur utilisant une simulation doivent être complétés par les travaux demandés dans une vraie page.

Une « maîtrise de 99 % » n’est pas calculée ni certifiée. Les critères d’autonomie à vérifier par projets, exécution, diagnostic et revue sont dans `EXIGENCE-PEDAGOGIQUE.md`.

Le téléphone n’était pas détecté par ADB. L’APK est préparé localement ; cette version n’a pas été installée ni contrôlée sur le téléphone pendant cette étape.
