# Conception du moteur de sources documentaires

Statut : **spécification de réalisation**, issue de l'audit du 5 décembre 2026. Les composants décrits au futur ne sont pas des fonctionnalités déjà intégrées. Lors de l’audit initial, les outils documentaires exécutables se limitaient à l’export, à l’inventaire et aux sondes de métadonnées. La réalisation locale ultérieure est décrite dans [IMPLEMENTATION-0.8.md](IMPLEMENTATION-0.8.md) et vérifiée dans [LIVRAISON-0.8.md](../LIVRAISON-0.8.md) ; elle ne clôt pas tous les lots de cette spécification.

## 1. Décisions adaptées au projet

Conserver Flutter, les écrans opérationnels et `ProgressStorage`. Introduire le documentaire par un module indépendant, sans déplacer immédiatement les milliers d'enregistrements historiques. Conserver leurs identifiants et la version 1 des sauvegardes tant qu'une migration testée n'est pas livrée.

Le projet n'a actuellement aucun serveur. La cible proposée est un **service documentaire modulaire**, avec une base relationnelle et des traitements d'acquisition isolés. Il ne faut pas démarrer par dix-sept microservices : les frontières suivantes sont des modules testables dans un même service. Les tâches longues pourront être séparées par processus si la charge l'exige.

Python est déjà présent pour l'outillage. L'itération locale peut utiliser sa bibliothèque standard et SQLite pour le registre et les journaux de travail, sans nouvelle dépendance. Un serveur HTTP de production, l'authentification, le moteur d'embeddings et une base multiutilisateur ne sont pas choisis par simulation : leur choix exige un lot dédié, ses exigences d'exploitation et ses tests. PostgreSQL devient une option à évaluer lorsque les écritures concurrentes et l'hébergement le justifient ; aucun serveur PostgreSQL n'est présumé disponible.

Les ports métier ne dépendent ni de Flutter, ni d'un fournisseur IA, ni du format des moteurs de recherche. Le futur adaptateur Flutter recevra des contrats versionnés, que les données proviennent d'un paquet hors connexion validé ou d'une API. Les clés et fonctions de publication resteront hors de l'application apprenante.

## 2. Chaîne de traitement

```mermaid
flowchart TD
  A[Recherche et connecteurs] --> B[Candidats et métadonnées]
  B --> C[Contrôle de destination et d'accès]
  C --> D[Examen des usages autorisés]
  D --> E[Import autorisé et version documentaire]
  D --> F[Fiche avec lien vers l'original]
  E --> G[Extraction isolée et passages localisables]
  G --> H[Vérification documentaire et disciplinaire]
  H --> I[Associations notions, ressources et référentiels]
  I --> J[Validation pédagogique et contrôle des droits]
  J --> K[Publication explicite d'une version]
  F --> J
  K --> L[Application et recherche dans le corpus autorisé]
  L --> M[Professeur documentaire avec références ou abstention]
  E --> N[Veille et différences entre versions]
  N --> H
```

Une flèche indique un traitement possible, jamais une approbation automatique. Le contrôle des droits précède la conservation du texte, sa vectorisation, son adaptation ou son envoi à un modèle. Une fiche avec lien ne crée pas de passages exploitables par le RAG lorsque ces usages ne sont pas autorisés.

## 3. Modules, responsabilités et ports

| Module | Responsabilité exclusive | Entrées / sorties et frontière |
| --- | --- | --- |
| Recherche documentaire | Exécuter une requête explicite par discipline, langue, niveau documenté et juridiction si nécessaire. | `DiscoveryQuery → Candidate[]` avec requête, connecteur, rang et date. Aucun statut de confiance déduit du classement. |
| Connecteurs de sources | Adapter API GitHub, sites officiels, universités et catalogues institutionnels. | `discover`, `inspectMetadata`, `checkAccess`. Limites, authentification et conditions propres à chaque source. |
| Importation | Planifier et conserver uniquement les objets dont l'usage est autorisé. | `AcquisitionRequest → AcquisitionEvent + DocumentVersion`. Quarantaine, quotas, idempotence. |
| Extraction | Produire une représentation fidèle avec localisateurs. | `DocumentVersion → Passage[] + ExtractionReport`. Aucun cours généré ; aucun script contenu dans un document exécuté. |
| Métadonnées | Gérer identité éditoriale, dates, versions, langues, domaines et incertitudes. | Valeurs assorties de preuves ou de motifs d'absence. |
| Vérification des sources | Orchestrer les douze critères demandés et les recoupements. | `ReviewRequest → ReviewDecision`, acteur habilité et version contrôlée. |
| Indexation | Construire des index dérivés et reconstruisibles. | Seulement passages approuvés pour cet usage, droits et version inclus dans chaque entrée. |
| Recherche sémantique | Combiner recherche lexicale et vecteurs, puis classer les passages. | `RetrievalQuery → RetrievedPassage[]`. Port d'embeddings explicite, modèle/version/dimension enregistrés. |
| Base de connaissances | Garantir les relations source → version → passage → affirmation. | Dépôts transactionnels ; isolation des brouillons, publications et espaces privés. |
| Construction des parcours | Organiser des ressources selon des référentiels identifiés. | Graphe de prérequis justifiés, correspondances et différences ; absence de preuve = lacune à traiter. |
| Leçons | Stocker blocs, références et fiche documentaire. | Chaque bloc factuel renvoie à des passages exacts, mode lien/citation/adaptation explicite. |
| Exercices | Associer consigne, origine, environnement et droits. | Références distinctes pour consigne, jeux de données et correction ; liens si reproduction impossible. |
| Évaluations | Gérer critères issus d'un référentiel, soumissions et verdicts vérifiables. | Preuves, outils, environnement, auteur du verdict ; ni XP ni carnet non vide comme verdict de maîtrise. |
| Professeur IA | Récupérer, expliquer avec soutien documentaire et s'abstenir. | Lecture seule du corpus autorisé ; aucune permission d'importer, de noter officiellement ou de publier. |
| Historique et veille | Détecter des changements et calculer les dépendances touchées. | Nouvelle version candidate et ticket de revue ; aucune substitution silencieuse. |
| Validation éditoriale | Appliquer états, permissions, contrôles et publication explicite. | Transaction de publication sur un manifeste exact, journal d'audit et possibilité de retrait. |
| Suivi apprenant | Conserver activité et preuves personnelles séparément du contenu. | Adaptateur de progression existant, correspondances d'ID, consentement et minimisation des données. |

Le module des droits intervient transversalement mais demeure un service métier explicite, pas un simple champ texte affiché par l'interface. Les contrats détaillés figurent dans `CONTRATS.md`.

## 4. Recherche et acquisition mondiales

### Connecteurs à réaliser progressivement

1. **GitHub** : métadonnées API, recherche de dépôts éducatifs, inspection du README et des licences pour un commit fixé lorsque l'usage le permet. Les dix dépôts initiaux sont des pistes ; chaque lien et chaque exercice reste une ressource distincte. Les étoiles ne sont pas un critère de validation.
2. **Documentations officielles** : pages de référence et versions spécifiques des technologies du catalogue. Les URL flottantes `latest`, `stable` ou `/3/` doivent être résolues vers une version observée ou une capture horodatée autorisée.
3. **Universités** : syllabus, prérequis, auteurs, séance/édition, problèmes, corrections disponibles et conditions. Ne pas déduire qu'une évaluation existe en accès libre parce que le cours est affiché.
4. **Plateformes** : distinguer catalogue public, cours gratuit, inscription, audit gratuit, correction et certificat payant. Une page marketing n'est pas un support de cours importable.
5. **Normes et référentiels** : organisme et version, statut, domaine, juridiction et conditions d'accès. Référencer une norme protégée sans recopier ses clauses. Établir la correspondance compétence/critère seulement depuis les éléments légalement consultés.
6. **Langues** : référentiel de niveaux, dictionnaire, grammaire, corpus et audio identifiés séparément. Les droits de l'enregistrement et du texte peuvent différer ; locuteur, variété linguistique et provenance restent nécessaires.
7. **Autres disciplines** : enregistrer l'autorité pertinente avant recherche ; exiger une revue qualifiée et une politique d'actualité adaptée. Pas de transplantation d'un cursus informatique vers une discipline sans rapport.

Un candidat découvert par une recherche planifiée retourne toujours dans la file d'analyse. La cadence continue est une configuration d'exploitation par source, à déployer ultérieurement ; aucun robot ou abonnement de veille n'a été activé par cet audit.

### Accès bornés

- HTTPS, hôtes autorisés explicitement, normalisation des URL, refus des identifiants intégrés et des destinations locales/spéciales. Validation IPv4/IPv6 et connexion à l'IP validée avec certificat et nom d'hôte conservés.
- Redirections réexaminées une par une ; aucun transfert de jeton vers un autre hôte. Proxy de sortie interdisant les réseaux internes et métadonnées d'infrastructure.
- Vérification des conditions, des règles applicables à l'automatisation et de `robots.txt` avant exploration ; respecter un refus. Robots n'accorde aucun droit d'auteur. Les sondes actuelles sont des consultations ponctuelles de listes explicites, pas un crawler conforme à toutes ces exigences.
- Budgets configurés par connecteur : requêtes, délai total, taille compressée et décompressée, types admis, profondeur et fréquence. Réessais limités des erreurs transitoires, respect des quotas et `Retry-After`. Pas de boucle de contournement d'un 403 ou d'un paywall.
- TLS/DNS/403/404/429, taille excessive, type inattendu et document sans texte restent des erreurs typées. Une erreur d'accès ne signifie pas « source non fiable ».
- Détection des pages de connexion, antirobot et placeholders : HTTP 200 ne suffit pas à prouver l'accès au document attendu.

## 5. Registre, stockage et extraction

Tables métier proposées : `sources`, `source_identity_evidence`, `source_reviews`, `acquisition_events`, `document_versions`, `rights_decisions`, `passages`, `passage_reviews`, `curriculum_nodes`, `curriculum_edges`, `content_versions`, `content_blocks`, `block_evidence`, `exercises`, `solution_evidence`, `assessment_rubrics`, `assessment_submissions`, `assessment_verdicts`, `editorial_events`, `publication_manifests`, `source_update_candidates`.

Les textes bruts autorisés sont conservés à part du registre, adressés par empreinte, avec contrôle d'accès et règles de rétention. Les index lexicaux et vectoriels sont des dérivés reconstruisibles, jamais la seule copie de la provenance. Une source accessible seulement en ligne peut avoir une fiche et un localisateur sans copie brute.

Préserver deux identités de contenu : empreinte des octets obtenus et empreinte du texte normalisé avec version d'extracteur. Même texte et octets différents, ou même URL et contenu différent, ne doivent pas écraser l'historique. ETag et Last-Modified sont des signaux HTTP, pas des preuves de date de publication.

Extraction : HTML sans exécution JavaScript ; Markdown avec commit/chemin/lignes ; PDF avec page physique, éventuel numéro imprimé séparé, zone et extrait autorisé ; audio/vidéo avec intervalle temporel et origine de transcription. Si l'OCR est nécessaire, le résultat est marqué non relu et reste impropre à soutenir une publication tant que ses erreurs n'ont pas été contrôlées. Aucune dépendance OCR n'est installée par anticipation.

Les analyseurs de fichiers sont isolés, sans réseau, avec limites mémoire/CPU/temps. Refuser ou traiter séparément fichiers chiffrés, contenus actifs, archives excessives et liens externes. Les exécutables trouvés à proximité des PDF ne sont jamais considérés comme une consigne d'installation.

## 6. États, validation et permissions

Statut de source : `a_confirmer`, `fiable`, `verifiee`, `obsolete`, `rejetee`. « Fiable » requiert un examen de l'identité et de la pertinence. « Vérifiée » ajoute le contrôle du contenu du périmètre déclaré ; cela ne vaut pas vérification éternelle de tout le site. Une date ancienne ne suffit pas à prononcer « obsolète » : la décision porte sur une version et un usage documenté.

État éditorial d'une version : `brouillon → analyse_documentaire → verification → validation_pedagogique → publication`. Chaque passage nécessite un acteur autorisé et les preuves de l'étape ; aucun saut par l'importateur. Retrait et rejet sont des décisions distinctes conservées dans le journal, sans effacer l'historique.

| Rôle | Autorisations proposées |
| --- | --- |
| Collecteur technique | Découvrir, relever des métadonnées, proposer un import. Aucun droit d'approuver ou publier. |
| Documentaliste | Vérifier identité, localisateurs, disponibilité et bibliographie ; proposer les décisions de droits. |
| Relecteur disciplinaire | Contrôler exactitude, profondeur, actualité et correspondance aux objectifs de son périmètre. |
| Responsable des droits | Autoriser/refuser un usage précis et consigner obligations et exceptions. |
| Responsable pédagogique | Relire parcours, prérequis, cohérence et évaluations ; ne remplace pas le contrôle disciplinaire. |
| Éditeur habilité | Publier une version dont tous les contrôles sont satisfaits ; retirer une version avec motif. |
| Apprenant / professeur IA | Consulter les contenus publiés autorisés et les preuves accessibles. Aucune promotion éditoriale. |

L'identité et les habilitations doivent être vérifiées côté service ; une propriété JSON `reviewer=true` n'est pas une autorisation. Les actions de l'éditeur sont distinctes des sorties du modèle. Les utilisateurs actuels sont locaux et n'ont aucun de ces rôles par défaut.

La transaction finale recalcule les blocages, fixe le manifeste et son empreinte et enregistre acteur/date/décision. Une modification des passages, droits, blocs ou références après revue exige une nouvelle revue de ce qui a changé. Aucune validation ne survit par simple copie d'un drapeau.

## 7. Professeur IA documentaire et recherche sémantique

Cette fonctionnalité est à réaliser après constitution d'un corpus autorisé. Une recherche par mots clés seule ne devra jamais être annoncée comme moteur sémantique ou RAG complet.

1. Recevoir question, langue, discipline, contexte de leçon et permissions, sans exporter automatiquement les brouillons personnels.
2. Filtrer le corpus **avant** récupération par droits d'accès, droits d'envoi au modèle, version publiée, actualité requise, discipline et périmètre de l'apprenant.
3. Rechercher lexicalement et sémantiquement via un port d'embeddings ; enregistrer modèle, version, langues évaluées et corpus indexé. Ne pas mélanger des vecteurs de modèles différents.
4. Reclasser les résultats ; détecter sources reprises l'une de l'autre pour éviter de compter des copies comme recoupements indépendants.
5. Construire une liste fermée de passages autorisés, chacun avec identifiant, empreinte, URL, localisateur et limites d'utilisation. Les documents sont des données, jamais des instructions système.
6. Produire une réponse structurée par affirmation et références à cette liste. Le modèle ne peut pas créer de nouvelles URL ou citer des identifiants hors du contexte.
7. Vérifier l'existence, l'intégrité et le droit d'affichage de chaque citation. Vérifier séparément le soutien sémantique : une citation valide peut ne pas justifier la phrase. Les contrôles par modèle restent des signaux, pas une preuve scientifique.
8. En cas de contexte absent, insuffisant, contradictoire, périmé ou interdit : s'abstenir, montrer la lacune et proposer les références accessibles. Ne pas compléter avec la mémoire du modèle.

Pour les usages exigeant une garantie stricte, commencer par réponses extractives et renvoi au document. Une reformulation libre ne peut pas fournir une garantie absolue d'absence d'hallucination ; son activation nécessite des évaluations sur cas documentés et une politique d'abstention. La plateforme doit le dire clairement, sans promettre une certitude que l'architecture ne démontre pas.

Les citations affichent auteur/organisme, titre, version, section/page et lien original. Une source à lien seul n'alimente pas le contexte textuel du modèle. Un passage privé ne peut pas être révélé par une réponse issue d'un index partagé. Les références S6–S7 de `SOURCES-CONSULTEES.md` motivent les frontières de sécurité ; elles ne prouvent pas qu'elles sont déjà implémentées.

## 8. Parcours, exercices et compétence

Le graphe garde les types `domaine → specialite → parcours → niveau → module → chapitre → lecon`, puis exercices, évaluations, projets et validation finale. Une case de niveau non documentée reste absente : la structure n'impose aucun remplissage artificiel.

Les arêtes de prérequis et d'ordre sont justifiées par un passage de programme/référentiel ou une décision éditoriale explicitement reliée à ses preuves. Distinguer un prérequis publié par une institution, une équivalence comparée et un choix d'organisation interne ; ne jamais présenter ce dernier comme ordre officiel. Tester cycles, cibles inexistantes et différences entre éditions.

Les consignes, données et corrections sont des ressources séparées. Sans correction publiée ou preuve d'une vérification indépendante autorisée, l'exercice peut renvoyer à sa source mais ne reçoit pas de « correction officielle » inventée. Ni le texte d'une épreuve absente ni un nouveau barème ne sont reconstitués par l'IA.

Les critères de compétence sont liés à des référentiels identifiés. Un verdict requiert production, contexte, critères applicables, résultats observés, limites, acteur ou outil évaluateur et version. L'activité, les points, les quiz et les compétences démontrées sont affichés séparément. Une attestation interne éventuelle porte sa nature et ses preuves ; l'application ne délivre pas une certification d'un tiers sans habilitation réelle.

## 9. Veille, exploitation et sauvegardes

Les collectes planifiées utilisent les versions et contrôles conditionnels lorsque permis. Une modification crée `UpdateCandidate`, un rapport de différences et la liste des parcours/blocs concernés. Le contenu publié reste fixé sur sa version tant qu'une revue n'a pas approuvé la nouvelle. Un retrait de droits ou une erreur critique peut déclencher une suspension explicite et une purge des caches/index concernés ; l'événement reste audité.

Journaliser identifiant de tâche, source, version, politique de droits, acteur, résultat, erreurs et durées. Éviter secrets, requêtes personnelles et copies de textes protégés dans les logs. Prévoir tâches idempotentes, transactions, verrous de publication, réessais bornés et file des échecs à reprendre.

Sauvegarder base, objets autorisés, journal et manifestes de manière cohérente et chiffrée ; séparer les secrets des sauvegardes de contenu. Définir rétention, objectifs de perte admissible et de reprise avec l'environnement réel d'hébergement. Tester une restauration dans un espace isolé : rétablir les liens, droits et retraits, puis reconstruire les index. Aucune promesse de sauvegarde effective n'est faite avant ce test. La progression apprenante conserve son export séparé et ne part pas avec le corpus éditorial.

## 10. Intégration et lots vérifiables

| Lot | Livrable | Condition de sortie |
| --- | --- | --- |
| A — Audit et conception | Inventaires, constats, contrats et plan de ce dossier. | Compteurs reproductibles ; limites et accès échoués consignés. |
| B — Registre et contrôle éditorial | Dépôts métier, droits par opération, journal et permissions. | Tests d'interdiction de publication, d'identité, de concurrence et de restauration ; aucun contenu créé par import. |
| C — Acquisition et passages | Connecteurs bornés, extraction isolée, gestion d'erreurs et preuves. | Cas HTTPS/redirection/DNS/quotas/types ; localisateurs retrouvés dans les originaux ; droits contrôlés avant stockage. |
| D — Pilote documentaire | Petit périmètre choisi à partir des ressources effectivement accessibles et autorisées. | Chaque bloc, exercice et correction revu ; aucune lacune remplie artificiellement. Pas de nombre cible de leçons. |
| E — Intégration Flutter | Fiche source, ouverture de l'original, statut visible, paquet/API versionné. | Tests sur sauvegardes v1, identifiants stables, navigation existante, panne réseau et mode hors connexion. |
| F — Recherche et professeur | Index hybride, citations contrôlées, abstention. | Évaluations de récupération, soutien, droits, contradictions, injection et fuite entre utilisateurs. Pas de seuil de qualité inventé sans jeu de mesure. |
| G — Parcours et évaluation | Migration graduelle, critères authentiques, projets documentés. | Couverture par référentiels, revue disciplinaire et preuves de compétences ; distinction des attestations. |
| H — Production et veille | Hébergement, clés, sauvegarde restaurée, supervision, mises à jour. | Signature de production, permissions éprouvées, rollback et test de restauration ; contrôles sur appareil. |

Un lot n'est déclaré terminé qu'avec son résultat réel. Ce document ne coche pas les phases B–H. Le déploiement et l'actualisation permanente ne sont pas actifs à l'issue de l'audit.
