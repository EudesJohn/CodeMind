# Audit et moteur documentaire

Date de travail : 5 décembre 2026. Directive de référence : demande de l’utilisateur de ce jour. Cette directive remplace l’ancienne proposition de rédiger des cours avec l’IA et le quota arbitraire de cent activités.

**Suite implémentée en 0.8** : [bibliothèque, acquisition par proxy, registre local et limites](IMPLEMENTATION-0.8.md), avec [rapport de livraison et preuves](../LIVRAISON-0.8.md). Les sections d’audit suivantes décrivent l’étape initiale. Les copies documentaires de la bibliothèque ne sont pas des cours approuvés ; aucun professeur IA ni service de production n’est activé.

## Périmètre et ordre de travail

- [x] Auditer les composants, les données pédagogiques, les tests, les interfaces Android, les sauvegardes et les outils du projet existant ; inventaire automatisé complet et lecture ciblée des mécanismes structurants, pas de certification de chaque leçon.
- [x] Produire l’inventaire des cours, références déclarées et PDF fournis, avec empreintes et lacunes documentaires.
- [x] Consulter des sources primaires et des points de découverte ; enregistrer séparément accès constaté et validation de contenu, y compris les accès impossibles.
- [x] Concevoir les contrats, les responsabilités des modules, le stockage, le contrôle éditorial et le RAG documentaire.
- [x] Vérifier les exports et l’outillage d’audit ; spécifier les tests de publication futurs sans prétendre les avoir implémentés.

## Livrables

- [Audit technique et pédagogique](AUDIT-2026-12-05.md) : état observé, constats prioritaires, preuves et limites.
- [Sources effectivement consultées](SOURCES-CONSULTEES.md) : portée de chaque lecture et blocages d’accès.
- [Architecture du moteur](ARCHITECTURE.md) : modules, acquisition, droits, RAG, exploitation et lots de réalisation.
- [Contrats et invariants](CONTRATS.md) : modèles, traçabilité, contrôles de publication et critères d’acceptation.
- [Vérifications et reproduction](VERIFICATION.md) : commandes exécutées, résultats et limites.
- `generated/2026-12-05/` : inventaires JSON/CSV, empreintes et consultations. Les métadonnées et courts contextes locaux ne sont pas des cours importés.

Les phases de restructuration, de RAG et de déploiement restent ouvertes. Le registre, l’acquisition et l’intégration possèdent désormais une réalisation locale décrite dans `IMPLEMENTATION-0.8.md`, sans clôture générale des lots B–H. Aucun contenu n’est approuvé pour publication par ces rapports.

La restructuration des leçons, la publication de ressources, l’activation d’un professeur IA et le déploiement ne font pas partie des modifications de cette première étape. Aucun ancien contenu, brouillon, résultat ou fichier utilisateur ne sera supprimé par l’audit. Aucune fonctionnalité réseau n’est ajoutée à l’application mobile à ce stade.

## Périmètre du contrôle de sécurité statique

Langages : Dart/Flutter pour l’interface et la progression, Kotlin pour les canaux Android, Python et JavaScript pour l’outillage, PowerShell pour la livraison. Le catalogue pédagogique déclaratif est inventorié séparément ; ses données ne constituent pas des instructions à exécuter.

Surfaces examinées : `app/lib/data/progress.dart`, `app/lib/main.dart`, `app/lib/ui/backup_screen.dart`, `app/lib/ui/lesson_screen.dart`, `app/lib/ui/professional_portfolio.dart`, les manifestes et la configuration Android, `MainActivity.kt`, les outils de validation et les dépendances déclarées.

Frontières de confiance : saisies de l’apprenant, sauvegardes JSON importées via le sélecteur Android, contenus HTML de l’aperçu local, messages des canaux Flutter/Android, fichiers PDF fournis, processus de validation sur le poste. Pour le futur moteur : URL externes, redirections, documents, métadonnées de licences, réponses de recherche et passages présentés au modèle sont non fiables par défaut.

Méthode effectivement utilisée : lecture d’architecture, examen des frontières de confiance, des entrées, des erreurs, de la persistance et de la livraison, puis vérification par commandes. Les guides chargés pour cette étape sont `code-review-excellence`, `architecture-patterns` et `verification-before-completion`. Aucune conformité à un référentiel de sécurité ou certification n’est revendiquée. Les fonctions d’authentification et de permissions du futur service restent à concevoir et à tester ; elles ne sont pas présumées présentes dans le prototype local.

La revue de sécurité est statique : pas d’exploitation ni d’envoi de code ou de données utilisateur à un service externe. Les tests Flutter et l’exécution des seules solutions locales de référence sont consignés séparément dans `VERIFICATION.md` ; aucun programme extrait d’un document externe n’a été exécuté. Les correctifs de sécurité de l’application sont différés ; le rapport fournit preuves, gravité contextualisée et procédure de vérification. Les outils d’inventaire sont distincts de l’application examinée.

## Interprétation des résultats

Une URL présente dans le code est une référence déclarée, pas une preuve de consultation. Un HTTP 200 prouve seulement un accès à cette adresse à une date donnée. Une empreinte identifie des octets, pas leur exactitude. Une licence de dépôt ne s’étend pas automatiquement aux sites liés. L’origine éditoriale, les droits et la justesse d’un passage doivent être contrôlés séparément avant publication.

Les dates, auteurs, versions et droits absents restent inconnus avec un motif. Aucun champ manquant ne doit être complété depuis la mémoire interne d’un modèle.
