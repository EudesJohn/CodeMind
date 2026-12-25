# Implémentation locale 0.8 — 5 décembre 2026

Cette version relie la conception documentaire à une application utilisable. Elle ne transforme pas les cours historiques en contenus validés et ne clôt pas les lots de production de l’architecture.

## Fonctionnement livré dans le code

- Bibliothèque accessible depuis l’accueil, le guide, le programme, les activités et le menu Plus.
- 56 fiches de références générales issues de l’inventaire, avec distinction entre accès observé, droits inconnus et absence de validation. Un lien général n’est jamais présenté comme une source passage par passage.
- 16 documents du tutoriel Python français, capturés sur le site original : 1 276 blocs de texte, code et titres. Aucune nouvelle explication, traduction, consigne ou correction pédagogique n’est créée pour ce corpus.
- Lecture hors connexion par sections de l’original ; ouverture des passages retrouvés dans leur contexte, lien vers l’ancre de l’original, version observée et empreinte du HTML.
- Recherche lexicale dans les textes autorisés. Les résultats sont des passages exacts. Une recherche sans soutien produit un état vide explicite ; aucun fournisseur IA n’est appelé.
- Favoris, notes et lectures terminées conservés localement, exportés et fusionnés avec les sauvegardes version 1. Les notes locales non vides restent prioritaires. Une lecture terminée ne donne aucun XP ni verdict de compétence et reste attachée à la version capturée.
- Notices de copyright et de licence originales consultables dans l’application. Les images, la mise en page et les liens internes de prose ne sont pas reproduits ; la transformation est affichée.
- Export des données brutes depuis l’écran d’erreur de démarrage, sans décodage ni écrasement de la sauvegarde illisible.
- Adaptateurs Android et web pour le stockage, les fichiers de sauvegarde et l’ouverture d’originaux ; aperçu web en iframe sandboxée, politique CSP et suppression des destinations de navigation dans sa copie d’affichage.
- Polices embarquées pour les caractères de l’interface et du corpus, y compris les symboles et les noms japonais présents dans les exemples originaux. Notices intégrales accessibles depuis Plus → Licences de l’application. Le moteur web dirige les éventuels secours de glyphes inconnus vers le même serveur que l’application, sans requête automatique vers Google Fonts.

## Acquisition, proxy et reproduction

`tools/documentary/network.py` respecte le proxy de l’environnement ou du système. `--require-proxy` refuse toute consultation ou redirection qui sortirait sans proxy. Aucun accès direct de secours ni désactivation de TLS n’est ajouté. Les destinations sont une liste HTTPS explicite ; les adresses IP privées sont refusées. La résolution distante est confiée au proxy configuré : ce composant local n’est pas une barrière SSRF pour un service public.

La première acquisition est explicite et bornée à l’index, aux seize chapitres et aux notices du tutoriel Python. Trois consultations au maximum s’exécutent en parallèle. Le texte de l’accord PSF v2 examiné est fixé par empreinte dans l’outil ; un changement bloque l’acquisition des chapitres jusqu’à nouvelle revue. Les octets bruts sont conservés localement par empreinte et les captures antérieures ne sont pas supprimées. Aucune instruction issue d’un document n’est exécutée.

```powershell
python tools/documentary/build_library.py --refresh --require-proxy
python tools/documentary/build_library.py --verify
python -m unittest discover -s tools/documentary -v
```

Sans `--refresh`, la construction utilise la capture locale existante et ne contacte aucun serveur. Le paquet embarqué est autonome et versionné ; ses empreintes globales, notices et passages sont vérifiées à la construction et à la lecture Flutter. Ces empreintes détectent des altérations, elles n’authentifient pas un éditeur externe.

Sur Android, les originaux s’ouvrent via le navigateur de l’appareil, qui utilise sa propre configuration réseau. Le proxy du poste n’est pas transmis au téléphone. Les paramètres et secrets du proxy ne sont pas inclus dans l’APK, les sources ou les rapports de test.

## Registre éditorial local

`tools/documentary/registry.py` utilise SQLite, sans dépendance supplémentaire :

- versions immuables identifiées par empreinte et création idempotente ;
- rôles locaux séparés pour acquisition, droits, documentation, revue, pédagogie et publication ;
- décisions de droits par opération et douze critères de revue, toujours liés à la version exacte ;
- transitions ordonnées, révision attendue et transaction `BEGIN IMMEDIATE` à la publication ;
- manifeste exact et journal ; retrait sans effacement de l’historique ;
- invalidation des revues et retrait lors d’un changement de droits ;
- sauvegarde SQLite et restauration vérifiée par les tests.

La base appartient à l’opérateur local. Elle n’est pas un service authentifié et ne doit pas être exposée à des clients distants. L’application apprenante ne possède aucune opération de publication. Les captures réellement acquises sont inscrites en **brouillon**, avec leurs décisions de droits, sans revue disciplinaire ni promotion automatique. Leur copie documentaire dans la bibliothèque est distincte d’une publication de cours approuvé.

## Limites conservées

Le corpus hors connexion couvre le tutoriel Python, pas tous les cours du catalogue. Les autres références sont des liens à examiner. Les PDF fournis ne sont ni importés, ni envoyés à un modèle ; leurs droits restent inconnus.

Le professeur RAG, les embeddings, les évaluations indépendantes, la validation disciplinaire des cours historiques, les rôles authentifiés côté serveur, la veille hébergée, la synchronisation et la signature de production restent à réaliser. Le terminal général et les services sociaux de la référence ne sont pas implémentés. Une copie documentaire et des tests logiciels ne valent pas accréditation.

Les commandes de livraison sont `tools/build_android.ps1` et `tools/verify_web.ps1`. Le second test navigue réellement dans Chromium avec `HTTPS_PROXY`/`HTTP_PROXY`/`ALL_PROXY`, autorise l’accès local au serveur de test et utilise le proxy pour les originaux externes. `tools/verify_delivery.ps1` conserve le journal, les empreintes des sources avant la chaîne Android et l’empreinte de l’APK obtenu ; une modification des sources pendant l’exécution invalide son bilan. Les résultats effectifs, captures et limites matérielles sont suivis dans [le rapport de livraison 0.8](../LIVRAISON-0.8.md).
