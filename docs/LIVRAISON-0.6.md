# Livraison 0.6 — programmes et dossiers de projets

## Contenu embarqué

- 56 cours et 24 parcours de spécialité ; chaque cours appartient à au moins un parcours.
- 300 ateliers approfondis existants Python, JavaScript et TypeScript, plus 216 repères historiques conservés.
- 530 modules dans les 53 autres cours, travaillés par 5 300 activités. Total : 5 816 étapes enregistrables.
- Préparation de parcours : prérequis, environnement, références et exigences d’un projet de domaine.
- 168 dossiers de jalons : prototype, intégration, livraison/soutenance. Contrat, production, essais, diagnostic, explication et exigences du domaine sont consignés séparément.
- Preuves et retours de revue sauvegardés localement, copie du dossier en Markdown et conservation du brouillon lorsque le stockage échoue.
- Sauvegarde version 1 conservée, avec champ optionnel `portfolios` ; aucune attribution de compétence ou de XP pour la seule saisie d’un dossier.

## Vérification

Contrôles réalisés le 5 décembre 2026 sur le workspace `D:\Coddy-Rebuild`, après les interruptions du serveur :

- `flutter analyze --no-pub` : **aucune anomalie**.
- `flutter test --no-pub --concurrency=2 --reporter expanded` : **536 tests réussis**, sans échec. Journal local : `evidence/checks/flutter-tests-final.log`.
- Références Python : **300 exemples réussis dans 100 ateliers**.
- Références JavaScript : **300 cas réussis dans 100 ateliers**.
- Références TypeScript : **100 solutions vérifiées en mode strict avec TypeScript 6.0.3**, puis **300 cas exécutés avec succès**.
- Inventaire exporté : **56 cours, 5 816 étapes, 5 300 activités autonomes, 168 dossiers et 24 parcours**. Voir `PROGRAMMES.md`.

Les tests couvrent la conservation des identifiants et sauvegardes, les critères des ateliers, les quiz obligatoires, le carnet requis, les échecs de stockage, les dossiers de projet et leur copie, ainsi que la navigation à petite largeur. Le premier passage avait un échec de scénario : le message de sauvegarde masquait encore un bouton au clic simulé. Le test attend désormais la fin du message ; le passage complet suivant a réussi.

Gradle `assembleRelease` a terminé avec **BUILD SUCCESSFUL**. Le journal local est `evidence/checks/gradle-release.log`. Les empreintes des 65 fichiers de sources et d’outillage relevés avant la fin de compilation n’ont pas changé pendant la validation.

## Artefact vérifié

| Propriété | Résultat constaté |
| --- | --- |
| Fichier | `dist/code-libre-0.6.0-arm64.apk` |
| Package | `dev.coderebuild.code_libre` |
| Version | `0.6.0`, code `6` |
| Architecture native | `arm64-v8a` |
| Android minimum | API 24 — Android 7.0 |
| Android cible | API 36 |
| Signature | Vérification `apksigner` réussie, schéma v2 ; clé locale de développement |
| Permission Internet | Absente de l’APK release, vérifié avec `aapt dump permissions` |
| Taille | 19 177 245 octets |
| SHA-256 | `f5cfbf26ebad8a4f5a1351fbc155d74db1badbf22831a5a441ea0793a960b3c2` |

L’APK est copié dans `dist/` et son empreinte est enregistrée dans `dist/SHA256SUMS.txt`. Le bilan structuré est conservé dans `evidence/checks/delivery-result.json`. Le lanceur `tools/verify_delivery.ps1` reste disponible pour rejouer la chaîne complète dans un nouveau dossier de preuves.

## Limites pédagogiques

Les 100 activités d’un cours approfondissent dix modules ; elles ne satisfont pas l’exigence de 100 leçons substantielles et distinctes pour chacun des 53 cours étendus. Les exemples de ces modules sont des fragments ou procédures et n’ont pas tous été exécutés dans leurs environnements respectifs. Le moteur Android ne compile pas généralement les langages enseignés.

Les preuves et retours de revue sont déclarés par l’apprenant. Leur présence ne prouve ni leur exactitude ni une compétence professionnelle ; une production doit être exécutée, testée et relue. Le standard complet reste suivi dans `EXIGENCE-PEDAGOGIQUE.md`.

## Appareil

Le 5 décembre 2026, le Motorola Edge 2024 sous Android 16 a été reconnu et autorisé par ADB. La version 0.1.0 présente a été mise à jour vers la version **0.6.0, code 6**, avec `adb install -r`, sans désinstallation ni effacement demandé. La commande a retourné `Success`, puis le lancement Android a retourné `Status: ok`.

L’empreinte SHA-256 de l’APK installé a été relue sur le téléphone : elle correspond exactement à celle de l’artefact ci-dessus. Le processus était actif et l’application au premier plan. Les captures locales montrent le programme Next.js avec 103 étapes et 10 chapitres, puis l’atelier Python « Réaffecter sans modifier le passé ». Aucun message AndroidRuntime, Flutter ou libc de niveau erreur/fatal n’a été retourné pour ce processus pendant la période consultée.

Preuves : `evidence/checks/device-install-20261205-115053/install-result.json`, `verification-result.json` dans le même dossier et captures `evidence/prototype/20261205-115146-267663-v060-apres-mise-a-jour.*` et `20261205-115218-495392-v060-preparer-parcours.*`. Le second nom désigne une cible de navigation prévue ; son contenu réel est l’atelier Python, pas l’écran de préparation.

Ce contrôle confirme l’installation et l’affichage de cours. La migration de la progression et l’ensemble des parcours, prérequis et dossiers de projet n’ont pas été vérifiés sur l’appareil. La signature Android utilisée par le projet reste une signature locale de développement.
