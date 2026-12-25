# go — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Restaurer un état borné et refuser une histoire corrompue | TestCorruptionAndBoundedRecovery : checksum, troncature, taille, trou, doublon tâche/clé, champ inconnu, version et null ; TestCancellationLockAndCapacity. | Chaque corruption refuse Open sans retourner une ancienne version ; aucun verrou laissé par une ouverture refusée. Capacité128 reprise128 ; création129 refusée, ancien rejeu accepté. Exécuté sur les cas liés. |
| Persister ensemble la tâche et la décision de rejeu | TestRestartAndDurableReplay et TestConcurrentSameKey ; rejouer après Close/Open, changer le contenu de la même clé, lancer16 appels identiques. | Une seule tâche et révision ; rejeu=true après reprise ; contenu différent/conflit ID refusés ;16 appels sans erreur. Exécuté sur les cas liés. |
| Distinguer échec avant publication et accusé perdu | TestFailuresBeforeAndAfterPublication, points before_publish et after_publish ; rouvrir puis rejouer. | Avant publication : état0 et dépôt réutilisable ; après : état mémoire0, dépôt indisponible, reprise état1 et rejeu=true sans nouvelle révision. Exécuté sur les cas liés. |
| Servir HTTP localement et attendre un arrêt borné | TestHTTPContracts et vrai listener TestRealServerAndBoundedStop, requête normale puis handler bloqué. | Création201/rejeu200/conflit409 ; entrées400, trop grand413 ; titre120 octets accepté/122 refusé ; arrêt normal nil, bloqué DeadlineExceeded dans la borne du banc. Exécuté sur les cas liés. |
| Exercer le décodeur par fuzzing borné et mesurer une opération | FuzzDecode :3s,1worker ; BenchmarkEncode :100itérations, allocations mesurées. | Fuzz code0,42exécutions observées ; benchmark code0,12137ns/op,741B/op,8allocs/op dans cette observation. Exécuté sur les cas liés. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources-v04/go-file.go` SHA `d77653afbcbec5256b56aee25dce3df3ed001f964c9b245b848a5d378884bcb3`, lignes [[403, 438]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/go-file_posix.go` SHA `2e93ac5f812cd7184d3ac3a2eb9a51583911a6261cf9c27772fa7dfedcbe514f`, lignes [[160, 170]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/go-stream.go` SHA `065501364e4954cf1c8f1887900248d4c0983593b8c058b2fe7997d9635b793d`, lignes [[29, 80]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/go-decode.go` SHA `1632161a34c8286722716a48ba0b5e0c3d117a2e017e79ace676403808a16e6e`, lignes [[24, 102]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/go-io.go` SHA `3945d328a9072e4f5970b7d4bc0eb834eec29fd22889a1ed9f3fb76ad41c3274`, lignes [[458, 481]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/go-server.go` SHA `10c0a1fa7cc5224c949f57b7054e025bede1a6d0662fef90473d799ee95e405b`, lignes [[3086, 3122], [3256, 3314]] seulement.

## Preuves et limites

- go-v04-bounded-recovery : Revue indépendante et extension du périmètre du cours encore ouvertes.
  Preuve `evidence/course-finish-20261207/languages/project-runs-v04/20261207T195224294778Z/go/receipt.json`, SHA `c515c6daea637e53ea4018669031b0ab1d37bd051e0f9e676eb381bc0a6a5a53`.
- go-v04-durable-dedup : Revue indépendante et extension du périmètre du cours encore ouvertes.
  Preuve `evidence/course-finish-20261207/languages/project-runs-v04/20261207T195224294778Z/go/receipt.json`, SHA `c515c6daea637e53ea4018669031b0ab1d37bd051e0f9e676eb381bc0a6a5a53`.
- go-v04-publication-failures : Coupure électrique, entrée du répertoire, rétention/migration et écrivain hostile non éprouvés ; revue indépendante ouverte.
  Preuve `evidence/course-finish-20261207/languages/project-runs-v04/20261207T195224294778Z/go/receipt.json`, SHA `c515c6daea637e53ea4018669031b0ab1d37bd051e0f9e676eb381bc0a6a5a53`.
- go-v04-service-stop : Signal Windows Ctrl+C et exécutable lancé interactivement non éprouvés ; IO bloquantes non annulables, TLS/authentification/déploiement ouverts.
  Preuve `evidence/course-finish-20261207/languages/project-runs-v04/20261207T195224294778Z/go/receipt.json`, SHA `c515c6daea637e53ea4018669031b0ab1d37bd051e0f9e676eb381bc0a6a5a53`.
- go-v04-fuzz-cost : Le timeout initial est conservé ; -race non exécuté : cgo0, aucun C compatible dans PATH. Mesure ponctuelle non représentative, fuzzing non exhaustif.
  Preuve `evidence/course-finish-20261207/languages/go-tools-v04/20261207T200150428707Z/receipt.json`, SHA `29eb40e82482da8e1b7a37e9c482c8352011422520eba98b7c22541360fe7623`.
  Preuve `evidence/course-finish-20261207/languages/project-runs-v04/20261207T195224294778Z/go/receipt.json`, SHA `c515c6daea637e53ea4018669031b0ab1d37bd051e0f9e676eb381bc0a6a5a53`.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/go.json`.
