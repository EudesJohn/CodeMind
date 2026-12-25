# Code Libre Dev 0.8.1 — début des cours

État : **APK 0.8.1+9 compilé, vérifié et installé le 6 décembre 2026**. La chaîne complète a terminé avec `status: passed` et `stableSources: true`. La mise à jour de la 0.8.0 vers la 0.8.1 a réussi sur le Motorola Edge 2024 à la demande de l’utilisateur.

APK : [dist/code-libre-0.8.1-arm64.apk](../dist/code-libre-0.8.1-arm64.apk), ARM64, 29 238 047 octets. SHA-256 : `6a6443862c98906d6e855772acb1885a10ab054d7a091b545b81b8a8a47bd048`.

## Changement livré dans les sources

Python commence par onze lectures expliquées avant son premier atelier. HTML commence par six lectures avant l’exercice sur les titres. Les extraits et exemples sont tirés des originaux Python et MDN, inclus hors connexion, avec attribution, versions et notices. Les dix-sept lectures n’attribuent pas de XP.

La reprise recherche la première étape non terminée et conserve les anciennes sauvegardes. Les repères avancés de HTML, CSS, Java, Flutter et PostgreSQL se placent auprès des chapitres concernés. Le [détail du périmètre et des sources](CORRECTION-DEBUT-COURS.md) distingue ces corrections d’une révision de l’ensemble des formations.

## Vérifications de la livraison

- Analyse Flutter : aucune anomalie.
- Suite Flutter complète : **675 tests réussis**, comprenant les nouvelles lectures, leur enchaînement, l’ancienne progression et la reprise après un échec de sauvegarde.
- Bibliothèque documentaire : dix-neuf documents et 1 623 passages ; les vingt-cinq tests documentaires passent.
- Exemples Python de démarrage : quarante-huit essais réussis avec Python 3.14.8, comparaison des espaces normalisée.
- Ateliers existants : 300 exemples Python, 300 cas JavaScript et 300 cas TypeScript réussis. Les 100 solutions TypeScript passent aussi le compilateur 6.0.3 en mode strict.
- Références HTML/CSS/React : 300 références et 400 vérifications Chromium, sans échec.
- Android : compilation réussie, signature APK v2 valide et métadonnées `dev.coderebuild.code_libre`, version `0.8.1`, code `9` confirmées.
- [Aperçu local des dix-sept lectures](../evidence/delivery-0.8.1/course-opening-preview.html) vérifié hors connexion dans Chromium à 320 pixels, sans débordement de page ni erreur JavaScript. Il présente les mêmes textes avec une mise en page distincte de l’application.

Les résultats complets sont dans [result.json](../evidence/delivery-0.8.1/android-final-1/result.json), [verification.log](../evidence/delivery-0.8.1/android-final-1/verification.log) et [artifact-verification.json](../evidence/delivery-0.8.1/android-final-1/artifact-verification.json). Le contrôle final confirme que les sources correspondent au relevé de compilation et que la bibliothèque intégrée à l’APK est identique au corpus vérifié. Aucune nouvelle compilation n’est nécessaire si ces sources restent identiques.

Le site Flutter web 0.8.1 complet n’a pas été recompilé ni vérifié dans cette livraison Android ; l’aperçu local ci-dessus est un document distinct.

## Appareil

Le Motorola Edge 2024 a été reconnecté puis mis à jour avec `adb install -r`, résultat `Success`. Le paquet installé annonce `0.8.1`, code `9`, et son empreinte correspond à l’APK validé. La date de première installation (`2026-12-04 11:37:03`) est conservée ; aucune désinstallation ni remise à zéro des données n’a été effectuée. Le lancement retourne `Status: ok`, le processus est actif et l’activité est au premier plan.

Les preuves sont dans [installed.json](../evidence/delivery-0.8.1/device-install/installed.json). La capture `evidence/prototype/20261206-103815-450128-v081-installed.*` montre Python avec 111 leçons, « Découvrir Python » comme prochaine étape et les 60 points existants. Elle confirme le démarrage de l’application après mise à jour ; elle ne remplace pas une vérification exhaustive de toutes les données utilisateur.
