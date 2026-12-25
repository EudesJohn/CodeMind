# Intégration vérifiée des contenus du 9 décembre 2026

Les 82 insertions du renfort du 9 décembre et leurs corrections revues sont maintenant intégrées dans les sources applicatives. Les 13 ZIP v8 sont présents dans `app/assets/projects/`, avec un index reliant les fichiers de projet à 88 leçons. Cette disponibilité dans les sources précède la prochaine compilation Android. L'APK 0.10.0+13 installé le 7 décembre reste une livraison historique distincte.

La coordination des contenus est `ses_0adfabe6ed367e6250aa97d07403f613`, reprise autorisée de `ses_15d218f3b6e70593d6edd4aad125e93e`. Les auteurs, leurs fichiers `curricula/` et leurs preuves gardent leurs propriétaires. La supervision et l'unique campagne Android restent à `ses_dae25368dffeutldNAlY43WUGg`.

## Résultats établis

| Contrôle | Résultat et périmètre |
| --- | --- |
| Staging Dart formaté | 82 insertions, 23 déclarations et 14 161 contrôles réussis. Les 6 713 leçons courantes sont comparées avec les seuls remplacements attendus. |
| Identifiants et ordre | Les 6 548 identifiants historiques restent présents dans leur ordre ; aucun renommage ni suppression. Les prérequis et bornes d'insertion sont vérifiés. |
| Raccord réel du catalogue | 13 895 contrôles Dart réussis ; 6 795 leçons enregistrées, dont 2 295 principales et 4 500 complémentaires. Tous les champs chargés et l'ordre correspondent au staging revu. |
| Paquets distribués | v8 : 13 ZIP, 520 entrées, 494 liaisons aux sources et 88 associations de leçons. Index, tailles, CRC, SHA-256 et compagnons contre-vérifiés indépendamment. |
| Fichiers extraits | Neuf routes HTTP répondent 200, le JavaScript RW005 servi porte son SHA corrigé et les serveurs sont fermés. Les deux ZIP de serveurs testés sont ceux distribués. |
| Contrats d'export | Dix contrôles source passent, sans test ignoré maintenant que les assets sont présents. Ces contrôles ne lancent pas Flutter ou Android. |
| Tests centraux préparés | Les tests widget d'export sont copiés à l'identique dans `app/test/`. La fixture explicite ajoute les 82 IDs et neuf IDs Web/Angular v3 déjà intégrés mais jusque-là omis ; son contrôle Dart ne trouve plus de manque ni d'excès pour les 56 cours. |
| Intégrité des remises | 1 557 artefacts des douze manifestes vérifiés. Seule la déviation historique du journal Operations, déjà déclarée et contre-relue, diffère ; aucune divergence inexpliquée. |

Les corrections comprennent l'ordre Luau, les imports d'exemples Angular/Vue, les treize champs Tailwind, la consigne PLC Q, les trois leçons mobile V2 qui conservent les octets avec BOM, les consignes SQL autonomes avant le pilote Python et les bornes Sciences SCI-006/007/008. Les modèles et exemples conservent leurs preuves d'exécution propres ; un modèle Python ne devient pas une exécution de PLC, RTL ou moteur de jeu.

Le contrôle de cohérence après raccord a aussi identifié les anciennes métadonnées des trois modules C++/Rust/Assembly, malgré leurs leçons corrigées. Le raccord commun des programmes est corrigé séparément : le contrôle réel trouve désormais zéro différence entre programmes publics et leçons, et les 13 895 vérifications de champs et d'ordre passent toujours. Le nouvel inventaire est exporté depuis ces deux fichiers finaux, sans modification des `curricula/` auteurs.

## Preuves et provenance

Le dossier [resumption-0adfabe6](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/) conserve scripts, sorties, copies avant écriture, sceaux et notes de vérification. Les principales preuves sont :

- [Adoption de coordination](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/adoption.json).
- [Sceaux des corrections Sciences et SQLite](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/seal-verification.json).
- [Staging final](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/stage-run-20261209T150118202543Z/receipt.json).
- [Raccord applicatif et inventaire](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/integration-20261209T151713747380Z/receipt.json).
- [Avis indépendant des ZIP v8](../evidence/course-finish-20261209/acceleration/coordinator/resumption-15d218/independent-packaging-final/addenda/v8/final-review-v8.json).
- [Correction et vérification des métadonnées publiques](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/program-metadata-fix/receipt.json).
- [Notes d'erreurs, corrections et variantes conservées](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/VERIFICATION-NOTES.md).

L'index distribué porte le SHA-256 `36258f9f6b1237f417756feb3b6b47e002cb055ec7ab6dabca6bc005ef5f71b9`. Les paquets antérieurs et la variante v9 sont conservés hors des assets ; seules les archives v8 signées sont raccordées. Les sceaux Sciences/SQLite sont ceux de la coordination, avec `authorFreezeClaimed=false`, sans fausse attribution de gel à leurs auteurs.

La déviation Operations concerne une insertion passée dans `worklog.jsonl`, contraire au protocole append-only. Le snapshot initial de 5 415 octets est récupéré séparément à son SHA original. Les 323 autres artefacts de ce lot sont identiques. Cette récupération ne transforme pas le journal courant en journal historiquement conforme ; les reçus et l'addendum restent accessibles.

## Travaux encore ouverts

Le suivi des matrices, régénéré le 9 décembre à 15:11 UTC, compte **55 cours en travail, un cours bloqué et aucun cours entièrement accepté sur 56**. Les nouvelles insertions et les revues techniques ne réduisent pas leur périmètre de formation. Sources non encore parcourues, exercices autonomes, projets et environnements manquants restent dans les matrices des propriétaires.

Les quatre ajouts de consigne de module backend ciblant `curricula/professional_web.dart` restent différés à leur propriétaire ; les quatre nouvelles leçons backend et leur ZIP sont bien intégrés. Le [registre des éléments non intégrés](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/not-integrated.json) les distingue de l'incrément validé et des autres objectifs de formation.

L'export réel sur Android, le sélecteur et ses fournisseurs de fichiers, les interactions Flutter et le téléchargement Web restent à éprouver selon leur périmètre. Les quatre contrats JVM du verrou d'export, déjà contre-relus, utilisent des doubles de test et ne valident pas un fournisseur Android réel. Les tests widget copiés attendent la campagne Flutter centrale.

La prochaine livraison attend la contre-revue du raccord final et un gel explicitement délimité avec inventaire et empreintes. Le responsable Android conserve les adaptations de version, la préservation du livrable historique et la campagne unique. Aucun Flutter, pub, Gradle ni installation n'a été lancé par cette reprise de coordination.
