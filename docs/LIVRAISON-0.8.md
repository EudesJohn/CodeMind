# Livraison locale 0.8 — bibliothèque documentaire

Version applicative : **0.8.0+8**. La compilation Android s’est terminée le 5 décembre 2026 ; la reprise du 6 décembre conserve cet artefact et termine la compilation et les parcours web. Les six contrôles de la bibliothèque dans Chromium ont réussi. La version 0.8 a ensuite été installée et lancée sur le téléphone le 6 décembre.

## Fonctionnement intégré

La bibliothèque propose les 56 références de cours et 16 documents originaux du tutoriel Python français, avec 1 276 passages de texte, de code et de titres. Les documents se lisent et se recherchent hors connexion. Chaque capture conserve son édition observée, ses sections, son empreinte et ses notices originales. La recherche ouvre les passages dans leur contexte et permet de retrouver leur ancre dans l’original.

Les favoris, les notes et les lectures terminées sont sauvegardés localement et inclus dans l’export/restauration version 1. Une lecture documentaire n’attribue aucun XP ni verdict de compétence. L’écran de récupération permet d’exporter une sauvegarde illisible sans l’écraser. Les polices nécessaires au corpus et leurs notices sont embarquées pour Android et le web.

L’acquisition utilise le proxy de l’environnement ou du système ; le mode `--require-proxy` interdit un accès direct de secours. Aucun identifiant réseau n’est intégré à l’application. Les originaux ouverts sur le téléphone utilisent le navigateur et le proxy configurés sur cet appareil.

Le [périmètre d’implémentation](documentary/IMPLEMENTATION-0.8.md) détaille aussi le registre SQLite local, les droits par opération et les transitions éditoriales. La bibliothèque documentaire ne transforme pas les cours historiques en formations approuvées.

## Validation Android conservée

La chaîne `tools/verify_delivery.ps1`, dossier `evidence/delivery-0.8/android-attempt-5`, a terminé avec `status: passed` et `stableSources: true`, le 5 décembre de 22 h 46 à 22 h 56. La sortie complète a été récupérée après le redémarrage dans `evidence/delivery-0.8/recovery-2026-12-06/android-validation-output.log`.

| Contrôle de cette exécution | Résultat |
| --- | --- |
| Intégrité du paquet documentaire | Vérifiée |
| Tests Python du moteur documentaire | 25 réussis |
| Analyse Flutter | Aucune anomalie |
| Tests Flutter | 663 réussis |
| Références Python | 300 exemples, 100 ateliers |
| Références JavaScript | 300 cas, 100 ateliers |
| Références TypeScript | 100 solutions en mode strict avec TypeScript 6.0.3, 300 cas exécutés |
| Références HTML/CSS/React | 300 références, 400 vérifications Chromium, aucun échec |
| Compilation Android | `BUILD SUCCESSFUL` |
| Signature APK | Vérification réussie, schéma v2 |

Ces tests contrôlent le logiciel et les solutions locales de référence. Ils ne constituent ni une validation scientifique du corpus, ni une évaluation des productions des apprenants. Les vérifications déjà terminées n’ont pas été relancées à la reprise.

Le 6 décembre, la comparaison avec le relevé des 130 fichiers de la chaîne Android confirme que les sources applicatives sont inchangées ; seul le scénario Chromium `tools/web_validation/smoke_app.mjs` a évolué. Le corpus, les sept polices et les six notices extraits de l’APK correspondent aux fichiers courants. Le rapport de ce contrôle est `evidence/delivery-0.8/recovery-2026-12-06/android-recovery.json`.

## Artefact Android

| Propriété | Valeur vérifiée |
| --- | --- |
| Fichier | `dist/code-libre-0.8.0-arm64.apk` |
| Package | `dev.coderebuild.code_libre` |
| Version | `0.8.0`, code `8` |
| Architecture native | `arm64-v8a` |
| Android minimum | API 24 — Android 7.0 |
| Android cible | API 36 |
| Permission Internet | Absente de l’APK release |
| Taille | 29 192 563 octets |
| SHA-256 | `28d8870e52d1472b63765a0fc472ba3b8f94e095636bdcf7d7c0505f78a9ca91` |

L’empreinte a été recalculée le 6 décembre et correspond au résultat de compilation. La signature reste une clé locale de développement ; aucune publication sur une boutique n’a été effectuée.

## Parcours web

La compilation web release sans CDN a réussi le 6 décembre (`Built build/web`, 337 secondes). Le répertoire livré est `app/build/web`. La sortie complète et les empreintes des fichiers sont conservées dans `evidence/delivery-0.8/recovery-2026-12-06/`.

Le premier scénario exécuté sur cette compilation a confirmé la bibliothèque, la recherche et la lecture hors connexion ainsi que la sauvegarde du texte exact des notes sans XP. Il a échoué en lisant l’adresse du nouvel onglet avant sa navigation. Ce résultat reste conservé dans `evidence/delivery-0.8/web-final-20261206` ; le statut global `failed` de ce dossier n’indique pas un échec de compilation.

Le passage définitif, sans reconstruction supplémentaire, a terminé avec **six contrôles réussis**, aucune erreur de page et aucune ressource externe demandée par l’application. Le rapport est `evidence/delivery-0.8/web-browser-final-4-20261206/report.json` :

| Parcours Chromium | Résultat |
| --- | --- |
| Bibliothèque à 390 × 844 | 16 documents affichés, aucune dépendance à un CDN |
| Recherche et lecture en mode hors connexion | Passage retrouvé et ouvert dans son contexte |
| Notes et favori | Texte exact enregistré ; XP et leçons terminées toujours à zéro |
| Ouverture de l’original | Documentation Python chargée dans un nouvel onglet avec le proxy configuré |
| Rechargement et largeur de 320 × 640 | Favori conservé, filtre actif, un document affiché |
| Réouverture des notes | Texte exact restauré, y compris symboles, emoji et caractères japonais |

Les cinq captures du même dossier montrent la bibliothèque, le passage hors connexion, la provenance, le favori et la note restaurée. La surveillance des requêtes couvre la page applicative ; l’onglet de l’original externe est contrôlé séparément par son adresse et son titre. La configuration du navigateur impose le proxy pour les destinations externes et autorise seulement le serveur de test local hors proxy. Le bilan consolidé est conservé dans `evidence/delivery-0.8/recovery-2026-12-06/delivery-result.json`.

Les échecs précédents ont identifié des défauts du scénario : correspondance partielle du libellé d’enregistrement avec celui du retour, saisie avant activation de l’éditeur Flutter et recherche de contrôles appartenant à un écran en cours de fermeture. Le scénario emploie désormais les noms exacts et attend les états effectifs de l’interface. Le texte de contrôle contient aussi des symboles, un emoji et des caractères japonais pour vérifier le fonctionnement sans polices externes.

## Appareil et suites

Après un premier contrôle sans téléphone connecté, le Motorola Edge 2024 sous Android 16 a été détecté et autorisé le 6 décembre. À la demande de l’utilisateur, la version **0.6.0, code 6**, a été mise à jour vers **0.8.0, code 8**, avec `adb install -r`. La commande a retourné `Success`, sans désinstallation ni réinitialisation. Les dates de première installation relevées avant et après la mise à jour sont identiques.

L’empreinte de l’APK installé a été recalculée sur le téléphone et correspond exactement à l’artefact local ci-dessus. Le lancement a retourné `Status: ok`, avec un processus actif et notre application au premier plan. La capture montre l’activité HTML « Travailler avec les listes », avec son bandeau documentaire et ses onglets ; l’arbre UI relève également l’affichage du quiz.

Preuves : `evidence/delivery-0.8/device-install-20261206-084739/installation-result.json`, relevés de package avant/après et sortie de lancement dans le même dossier ; capture et arbre UI `evidence/prototype/20261206-084847-096049-v080-installation.*`.

Ce contrôle confirme la mise à jour, l’identité de l’APK, le lancement et l’affichage d’un cours. La conservation détaillée des acquis, les notes, la bibliothèque, les sauvegardes et l’ouverture des originaux n’ont pas été vérifiées sur cet appareil pendant l’installation. Les erreurs graphiques de négociation de format présentes dans le journal Android n’ont pas empêché l’affichage observé ; aucun message d’erreur Flutter ou AndroidRuntime n’a été relevé dans cette consultation du journal du processus.

Le corpus hors connexion couvre le tutoriel Python. Les autres références et les PDF fournis ne sont pas des formations intégralement acquises et relues. Le professeur RAG, les évaluations fondées sur des référentiels, les revues disciplinaires, les rôles serveur authentifiés, la veille hébergée, la synchronisation et la signature de production restent ouverts. Cette livraison décrit l’application locale 0.8, sans déclarer l’université numérique complète terminée.
