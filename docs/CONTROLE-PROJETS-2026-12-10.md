# Contrôle ciblé des projets intégrés v8 — 10 décembre 2026

Les fichiers distribués correspondent exactement à la génération v8 approuvée. Le contrôle pédagogique ciblé relève **quatre écarts de consigne ou de raccord**, dont un différé déjà connu, et rappelle un chantier d'environnement déjà déclaré. Aucun fichier de production n'a été modifié. Ce rapport ne prononce aucune acceptation de cours.

Le périmètre comprend les quatre projets backend PHP/Node/Django/ASP.NET, le laboratoire HTML/CSS/React, le catalogue Angular/Vue/Next/Tailwind et la présence de la référence Maison des ateliers RW005. Les consignes sont examinées au regard de la [directive pédagogique active](EXIGENCE-PEDAGOGIQUE.md) : autonomie locale, préalables expliqués, manipulation réellement possible, distinction entre référence testée et travail autonome.

## Résultats vérifiés et preuves réutilisées

La commande suivante n'effectue que des lectures, calcule des empreintes et affiche du JSON. Elle n'extrait rien et ne lance aucun programme de projet :

```powershell
python -B evidence/course-completion-20261210/projects/verify_projects.py
```

Elle a terminé avec le code **0**. Ce code concerne l'intégrité, les identifiants, l'ordre et les ressources documentaires contrôlés ; les écarts pédagogiques restent ouverts. Le [relevé JSON](../evidence/course-completion-20261210/projects/audit.json) conserve la synthèse de cette sortie, transcrite via patch, et le [script](../evidence/course-completion-20261210/projects/verify_projects.py) permet de retrouver les détails.

| Contrôle du 10 décembre | Résultat | Portée |
| --- | --- | --- |
| Index distribué | SHA-256 `36258f9f6b1237f417756feb3b6b47e002cb055ec7ab6dabca6bc005ef5f71b9`, identique à v8 | Identité des octets |
| 13 ZIP | 13 SHA conformes à l'index et à l'avis v8 ; 13 tailles conformes | Pas de divergence catalogue/archive |
| Sources de l'inventaire intégré | 92 fichiers sur 92 aux SHA enregistrés ; aucune divergence | Réutilisation de l'inventaire et des preuves du 9 décembre |
| Associations de projets | 88 IDs enregistrés, aucun absent de l'inventaire | Présence dans le catalogue, sans test Flutter de l'export |
| Ordre ciblé | 17 insertions backend/navigateur/frameworks : prérequis et bornes avant/après respectés | 4 backend, 6 navigateur, 7 nouveaux objets frameworks ; Tailwind existant distinct |
| Supports navigateur | 16 liaisons exemple/compagnon à leur SHA attendu ; 5 PNG et React/React DOM/licences présents | Fichiers utilisables, sans nouveau test navigateur |
| Références backend et navigateur | 34 IDs documentaires trouvés dans les manuels de l'app ; parties référencées présentes | Pas une nouvelle lecture intégrale des manuels ni une validation des URL frameworks |

Les contrôles runtime antérieurs ne sont pas rejoués : index, ZIP et 92 sources sont identiques. Les preuves de référence restent :

- [Avis indépendant v8](../evidence/course-finish-20261209/acceleration/coordinator/resumption-15d218/independent-packaging-final/addenda/v8/final-review-v8.json), qui limite explicitement son verdict aux octets, compagnons et sceaux ; sa rubrique `priorEvidence` renvoie aux revues v6/v7.
- [Reçu du raccord applicatif](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/integration-20261209T151713747380Z/receipt.json) et [reçu des métadonnées finales](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/program-metadata-fix/receipt.json), dont l'inventaire a le SHA `1a53ec5de25b71648646d82a87a6b66b29a74773035e10eb9aca52c5464e431b`.
- [Rapport backend](../evidence/course-finish-20261209/acceleration/web-backend/REPORT.md) : sept tests Node finaux, sept tests Django, contre-revue CRLF et limites PHP/.NET. [Livraison backend](../evidence/course-finish-20261209/acceleration/web-backend/delivery.json) pour les reçus et empreintes des exécutions exactes.
- [Dernière exécution des contrats standards frameworks](../evidence/course-finish-20261209/acceleration/web-frameworks/latest-execution.json) et [rapport frameworks](../evidence/course-finish-20261209/acceleration/web-frameworks/REPORT.md). Ces contrats Node/TypeScript ne prouvent pas les frameworks.
- [Rapport navigateur](../evidence/course-finish-20261209/acceleration/web-browser/REPORT.md) et [livraison navigateur](../evidence/course-finish-20261209/acceleration/web-browser/delivery.json), sans réétiquetage de la police ×2 comme zoom natif.

## Écarts confirmés

### CP-PROJ-001 — Vérification TypeScript demandée mais auxiliaire absent du ZIP

**Priorité haute.** La tâche de `angular-deep-v4-json-unknown-contract` demande `node evidence/course-finish-20261209/acceleration/web-frameworks/compile_contract.mjs`. Le README du projet catalogue, ligne 5, prescrit la même commande. Le ZIP `cours-20261209-web-frameworks.zip` ne contient pas ce fichier et son `LIRE-MOI.md` ne donne pas de remplacement. Les deux sources `shared/catalogue.ts` et `shared/typechecks.ts`, les tests Node et le JavaScript de référence sont bien présents ; c'est l'étape de contrôle statique demandée qui manque.

Preuves : [leçon intégrée](../app/lib/data/completions/acceleration_frameworks.dart), lignes 37–38 ; [README du projet](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/README.md), ligne 5 ; appartenance ZIP vérifiée par `frameworkCompiler` dans la sortie du script. Le [script du dépôt](../evidence/course-finish-20261209/acceleration/web-frameworks/compile_contract.mjs) existe, mais son chemin par défaut de TypeScript dépend en outre d'une installation précise de VS Code sur le poste auteur.

Correction proposée au propriétaire : fournir un auxiliaire portable acceptant explicitement le chemin d'un TypeScript existant, avec sa procédure, ou remplacer ensemble la commande de la leçon et celle du README par une commande utilisable avec les fichiers distribués. Préserver `strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes` et les trois cas négatifs. Vérification attendue : exécuter seulement cette nouvelle procédure depuis une extraction neuve équipée, puis conserver résultat et version ; aucune compilation Angular ne s'en déduit.

### CP-PROJ-002 — Les tâches Node et Django contredisent la procédure autonome distribuée

**Priorité moyenne, contournement déjà fourni.** `nodejs-accel-private-stream-revision` et `django-accel-owner-cancel-outbox` demandent de lancer `run_proofs.py --only nodejs` ou `--only django`. Les README internes reprennent ces commandes, mais `run_proofs.py` n'est pas dans le ZIP backend. Son `LIRE-MOI.md` explique correctement qu'il s'agit d'un outil historique du dépôt et donne les commandes autonomes `node --test service.test.mjs` et `python -B manage.py test bookings --noinput --verbosity 2`, avec sorties/bases neuves.

Preuves : [leçons intégrées backend](../app/lib/data/completions/acceleration_web_backend.dart), lignes 107–108 et 193–194 ; [README Node](../evidence/course-finish-20261209/acceleration/web-backend/projects/node-import/README.md), lignes 16–22 ; [README Django](../evidence/course-finish-20261209/acceleration/web-backend/projects/django-cancellation/README.md), lignes 11–17. Le ZIP contient effectivement `service.test.mjs`, `manage.py`, modèles, migrations, tests et templates : il n'est pas dépourvu de banc exploitable.

Correction proposée : aligner les tâches affichées et les README sur le guide racine, avec le dossier de départ explicite. Pour Node, conserver `BACKEND_NODE_OUTPUT` neuf ; pour Django, conserver le secret, `BACKEND_LAB_TEST_DATABASE` et `BACKEND_LAB_STATE_DIR` neufs. Une base de test ou un état HTTP déjà rempli ne doit pas être réutilisé implicitement. Il suffit de vérifier les commandes adaptées depuis l'extraction ; pas de nouvelle campagne complète sur les sources inchangées.

### CP-PROJ-003 — Quatre raccords de consigne backend restent différés et non accessibles depuis ces modules

**Priorité moyenne, écart déjà déclaré le 9 décembre.** Les quatre propositions ci-dessous sont présentes dans `proposals/edits.json` du ZIP ; la production garde exactement le texte initial de `ProfessionalModule.assignment`. Aucun des quatre IDs historiques n'est associé à un ZIP dans l'index.

| Proposition | Module/leçon historique | Projet ajouté ultérieurement |
| --- | --- | --- |
| `php-accel-project-assignment` | `php-pro-6-1` | `php-accel-orders-owner-transaction` |
| `nodejs-accel-project-assignment` | `nodejs-pro-3-1` | `nodejs-accel-private-stream-revision` |
| `django-accel-project-assignment` | `django-pro-7-1` | `django-accel-owner-cancel-outbox` |
| `aspnet-core-accel-project-assignment` | `aspnet-core-pro-7-1` | `aspnet-core-accel-resource-owner-revision` |

Preuves : [registre explicite des éléments non intégrés](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/not-integrated.json) ; [propositions exactes](../evidence/course-finish-20261209/acceleration/web-backend/proposals/edits.json) ; [source des modules](../app/lib/data/curricula/professional_web.dart). Le [lookup des projets](../app/lib/data/lesson_projects.dart), lignes 31–45, est par ID exact ; le [bouton](../app/lib/ui/lesson_project_button.dart), lignes 175–176, est masqué sans association. Cette conséquence est établie par lecture de source, sans test d'interface Flutter.

Impact : les quatre nouvelles leçons et leur export existent, mais les exercices historiques ne guident pas vers ces références. Correction proposée au propriétaire : intégrer les ajouts après contre-vérification du texte, ou orienter explicitement vers la leçon finale concernée. Ajouter une association d'asset au module seulement si les fichiers y sont nécessaires. Respecter les prérequis : le petit import Node borné ne remplace pas l'import volumineux, et le dépôt ASP.NET mémoire ne remplace pas EF Core ni la persistance.

### CP-PROJ-004 — Le protocole commun demande un démontage Next sans fournir sa manipulation

**Priorité moyenne ; constat statique de consigne, pas résultat runtime Next.** La ligne « Retrait pendant lecture » du tableau commun du README exige le retrait puis le remontage pour Angular, Vue et Next. Les parents Angular et Vue fournissent chacun un bouton de retrait/remontage. La fixture Next fournit une seule page, qui rend toujours `<Catalogue />`, sans deuxième route, lien de navigation ni commande de retrait. Son bouton « Annuler » appelle le lecteur ; il ne démonte pas le composant et ne vérifie donc pas le nettoyage de `useEffect` au démontage.

Preuves : [tableau d'essais](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/README.md), lignes 39–49 ; [parent Angular](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/angular/src/app.ts), [parent Vue](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/vue/src/App.vue), [page Next](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/next/app/page.js) et [composant Next](../evidence/course-finish-20261209/acceleration/web-frameworks/projects/catalogue/next/app/Catalogue.js), lignes 8–13 et 20–21. ID concerné : `nextjs-project-v4-routed-catalogue-contract`.

Correction proposée : fournir un parent client avec affichage conditionnel, ou une seconde route et un vrai lien, puis décrire la séquence lente → retrait → remontage. Si cette manipulation devient une construction autonome à réaliser, la nommer comme telle au lieu de la présenter comme un contrôle immédiatement disponible dans la référence. La validation finale exige ensuite le vrai runtime Next.

## CP-PROJ-005 — Environnement et preuves encore nécessaires avant acceptation

Ce point reprend des limites honnêtement déclarées ; ce n'est ni une corruption de ZIP ni une nouvelle régression. Le README frameworks suppose un laboratoire déjà préparé. Les versions directes sont fixées (Angular 21.0.0/TypeScript 5.9.3, Vue 3.5.13/Vite 6.1.0, Next 16.0.10/React 19.2.3, Tailwind/CLI 4.1.0), mais aucun verrou transitif n'est distribué et les frameworks n'ont pas été compilés/exécutés dans la campagne auteur. Les essais standards sous Node 26.13.1/TypeScript 6.0.3 ne prouvent pas cet environnement framework. Le CSS Tailwind produit est volontairement absent avant compilation.

Le projet PHP reste préparé sans exécution dans cette campagne, le runtime historique étant bloqué ; ASP.NET reste non compilé faute de SDK, et son stockage mémoire conserve une portée d'apprentissage limitée. Les leçons et README l'annoncent. L'état actuel de ces runtimes n'a pas été resondé dans ce contrôle.

Pour satisfaire l'autonomie débutant, fournir une étape d'environnement concrète liée aux versions choisies, ou livrer réellement le laboratoire annoncé, puis recueillir les reçus manquants dans ces environnements. Préparer l'environnement ne signifie pas demander de terminer un autre cours. Les cahiers des charges, les variantes autonomes et les cas normaux/frontières/refus sont présents dans les projets consultés ; leur existence ne remplace ni leur exécution par l'apprenant ni une revue indépendante.

## Limites de cette remise

Seuls ce document et les nouveaux fichiers de `evidence/course-completion-20261210/projects/` ont été écrits, via patch. Aucun Flutter, pub, Gradle, téléchargement, installation, sous-agent, serveur ou test runtime de projet n'a été lancé. Les empreintes autorisent la réutilisation des preuves antérieures ; elles ne valident pas l'export sur Android, le téléchargement Web, les interactions Flutter, un framework non exécuté ou la complétude d'un cours. Le contrôle est ciblé et ne cherche pas à solder les 56 formations.
