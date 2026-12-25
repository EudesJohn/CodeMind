# Publication de fichier Linux — remise d’un incrément C17

Un seul candidat, `c-research-durable-index-publication` (`SYS-R01-C`), à insérer après `c-native-index-project`. Le parent reste responsable de la revue et de l’intégration. La lacune traitée est la publication d’un fichier final : elle est distincte de l’engagement d’un index possédé en mémoire et de l’écriture de stdout.

La remise est dans [languages-systems-publication-staging](../evidence/course-completion-20261211/languages-systems-publication-staging/README.md). Le [candidat Lesson](../evidence/course-completion-20261211/languages-systems-publication-staging/lesson.candidate.dart), les [métadonnées et quiz](../evidence/course-completion-20261211/languages-systems-publication-staging/lesson.json) et le [texte pédagogique](../evidence/course-completion-20261211/languages-systems-publication-staging/LESSON.md) sont concrets et autonomes. Les préalables locaux introduisent descripteur, nom de répertoire, `errno`, propriété avant `close`, `ssize_t`, callbacks et sérialisation avant publication. L’exercice indépendant demande un export versionné `WORDS/1` de l’index de mots, borné et testé avec des payloads différents.

Le programme original suit `open répertoire → création exclusive dans ce répertoire → write complet → fsync fichier → close unique → renameat → fsync répertoire → close unique`. Il expose `NOT_PUBLISHED`, `PUBLISHED_NOT_CONFIRMED`, `DURABLE`, garde la première cause, le progrès, et trois diagnostics de nettoyage distincts. Un `close` Linux n’est jamais relancé, y compris sur `EINTR`. Une collision ne donne aucune propriété sur le temporaire existant et n’autorise pas sa suppression. Après `renameat` réussi, aucun retour implicite à l’ancien nom n’est promis ni tenté. Une fermeture de répertoire échouée après sa synchronisation conserve `DURABLE` et un diagnostic distinct ; le CLI signale ce diagnostic avec le code 4.

Les [sept fichiers candidats téléchargeables](../evidence/course-completion-20261211/languages-systems-publication-staging/manifest.json) sont six unités modulaires complètes et une version CLI autonome. `starter`, `solution` et `example` contiennent chacun la version complète ; les sections du candidat contiennent les six fichiers modulaires. [bindings.json](../evidence/course-completion-20261211/languages-systems-publication-staging/bindings.json) relie ces contenus aux fichiers, à leur extraction et aux sources de contexte lues. Le manifest et [verification.json](../evidence/course-completion-20261211/languages-systems-publication-staging/verification.json) rendent le rattachement contrôlable sans outils applicatifs.

## Essais réellement observés

Le poste Windows partagé n’expose aucun `cc`, `gcc` ou `clang` sur son PATH. Les essais ont utilisé l’API officielle Compiler Explorer déjà pratiquée dans les reçus historiques du 10 décembre, avec `cg152` (GCC 15.2 x86-64). Les requêtes ne demandent ni gist, ni shortlink, ni stockage de debug et ne contiennent aucun secret.

Les quatre compilations ont réussi sans diagnostic avec `-std=c17 -Wall -Wextra -Wpedantic -Wconversion -Werror`, sans `NDEBUG`.

| Essai | Résultat observé | Reçu avec requête/réponse et SHA |
| --- | --- | --- |
| Modèle injectable : 19 scénarios + 4 refus d’arguments | Code 0 ; écritures courtes, échec write/fsync/close/rename/sync du répertoire, erreurs combinées et ordre exact contrôlés | [fake](../evidence/course-completion-20261211/languages-systems-publication-staging/runs/fake-20261211T051927249378Z/receipt.json) |
| Filesystem Linux réel : 6 scénarios | Code 0 ; création/remplacement relus exactement, collision intacte, `rename/EISDIR`, vide, répertoire absent | [linux](../evidence/course-completion-20261211/languages-systems-publication-staging/runs/linux-20261211T051929179406Z/receipt.json) |
| CLI avec chemin absent | Code 1 attendu ; état `NOT_PUBLISHED` et diagnostic d’ouverture | [cli](../evidence/course-completion-20261211/languages-systems-publication-staging/runs/cli-20261211T051928391758Z/receipt.json) |
| CLI sans argument | Code 2 attendu ; diagnostic d’usage | [cli-usage](../evidence/course-completion-20261211/languages-systems-publication-staging/runs/cli-usage-20261211T052235465497Z/receipt.json) |

Le noyau distant est `Linux 7.0.0-1021-aws` ; `fstatfs` a rendu `0x01021994`, soit `tmpfs`. Les appels Linux et relectures sont donc réels, sur le filesystem en mémoire du bac. Ils ne constituent pas une campagne sur disque physique persistant. Le banc injectable simule les erreurs ; il ne prétend pas avoir provoqué une panne d’E/S du périphérique. Le mode normal du CLI n’a pas été exécuté avec un répertoire fourni par l’utilisateur : le banc Linux a exercé les succès du protocole avec son propre répertoire jetable.

## Reproduction et SHA

Depuis la racine du staging :

```sh
python tools/verify_delivery.py
python tools/run_compiler_explorer.py fake
python tools/run_compiler_explorer.py linux
python tools/run_compiler_explorer.py cli
python tools/run_compiler_explorer.py cli-usage
python tools/verify_delivery.py --seal
```

La première commande contrôle l’inventaire reçu sans réseau. Les essais suivants créent de nouveaux dossiers de preuve ; `--seal` les vérifie et écrit le nouvel inventaire. Pour uniquement vérifier la remise originale, exécuter la première commande seule.

Les commandes natives Linux, le relevé des versions et le cas normal du CLI sont dans le README. Le vérificateur extrait les champs du candidat, vérifie les sections complètes, reconstruit chaque source envoyée et contrôle les octets des captures et des fichiers actuels. Chaque requête distante est conservée intégralement avec sa réponse, ses codes et les métadonnées du compilateur.

SHA-256 de la version complète du CLI, identique aux trois champs de code et aux deux requêtes CLI :

`f6c86ff5acecb6b0755eb649a4507e9042bc91486e52a02c7b31025f5b149693`

SHA-256 de l’unité compilée du banc Linux :

`bf801cbbc760a42fee2ef8e9ac49797e7b1af02b9a3b365c741e580fdb26a0f2`

Le SHA du candidat final et celui du manifest sont enregistrés dans `verification.json`, qui ne s’inclut pas dans son propre inventaire.

## Amendement pédagogique avant intégration

Le gel amendé complète les commandes de la consigne avec `-o test-linux` et `-o publish-demo`, et donne aussi la commande du CLI autonome `publish_complete.c`. La section destinée à l’élève « Sources complètes et exercice » décrit les fichiers, le README, le manifest et l’exercice. Les détails du moteur Dart, des champs internes et des chemins de preuves sont réservés à ce rapport de remise ; ils ont été retirés du texte produit.

La correction `PUB-REVIEW-01` distingue aussi les retours dès les préalables : `open`/`openat` rendent un descripteur non négatif ou `-1` ; `write` rend un nombre d’octets positif ou nul ou `-1` ; `fsync`/`close`/`renameat`/`unlinkat` rendent 0 ou `-1`. Le code C utilisait déjà correctement ces contrats et reste identique. La consigne distingue les six fichiers modulaires et le septième fichier autonome. L’avis indépendant est conservé dans `evidence/course-completion-20261211/languages-systems-research/publication-review.json` ; cet amendement ne modifie pas son historique.

Les sept fichiers de `programs/`, les quatre dossiers `runs/`, les captures documentaires et les outils restent identiques au gel reçu. Les reçus des essais décrits ci-dessus sont conservés exactement, sans nouvelle compilation ni exécution distante. Seuls les textes et leurs rattachements SHA sont amendés. Le contrôle local `python tools/verify_delivery.py` vérifie les 92 liaisons sur le gel amendé. La contre-revue indépendante a donné un avis favorable sur le code et les preuves dans le contrat Linux déclaré, avec la correction pédagogique ci-dessus requise avant intégration ; elle ne vaut pas intégration applicative.

## Sources et limites

Les pages officielles Linux man-pages 6.19 `open(2)`, `write(2)`, `fsync(2)`, `close(2)` et `rename(2)` ont été réellement consultées. [consulted.json](../evidence/course-completion-20261211/languages-systems-publication-staging/sources/consulted.json) conserve neuf passages brefs retrouvés dans les cinq réponses HTTP 200, les URL, dates UTC et SHA. La documentation est reformulée et le code est original ; aucune copie intégrale de manuel n’est importée dans le candidat. Le premier essai de repérage automatique des citations a refusé une normalisation HTML qui insérait des espaces dans le texte des fonctions ; la normalisation a été corrigée puis les neuf passages ont été retrouvés.

Contrat limité à un répertoire privé Linux préexistant, un écrivain, noms stables et filesystem local acceptant `fsync` du répertoire. NFS est exclu : un RPC de renommage peut échouer après l’effet côté serveur. Les attributs de l’ancien fichier ne sont pas recopiés ; le nouveau fichier demande le mode `0600` filtré par `umask`. La suppression du temporaire d’un appel avorté n’est pas synchronisée et sa persistance après coupure n’est pas promise. Aucune coupure machine, interruption de processus, reprise après panne, concurrence ni validation sur Windows n’a été exécutée.

Cette remise ne modifie pas l’application, le catalogue partagé, les fixtures/index partagés ni un ZIP distribué ; aucun Flutter/pub/Gradle/appareil ni sous-agent n’a été utilisé. Elle ne prononce aucune acceptation du cours entier.
