# Relais préparé du successeur languages — v02

Auteur exclusif courant : `ses_2e805600c3724f3ba88e90a80f7fabaa`. Coordinateur courant : `ses_dae25ab37ffeN19gAm0hQFXt7V`. Vérificateur courant : `ses_49002a583a4cc6770a0398519e06515a`. Ne réveiller ni l'ancien auteur `ses_905a18ba2e304368aac240283bb52812`, ni les anciens coordinateurs saturés. Les sessions actives doivent être relues dans assignments avant une notification.

Réservation inchangée : seuls `evidence/course-finish-20261207/languages/`, `docs/FINALISATION-COURS-2026-12-07/languages/` et `app/lib/data/curricula/professional_languages.dart`. La production Dart réservée n'a pas changé depuis le relais initial, SHA `92e6f31a5046e7fed8de541ff0d7039a611fa1775f78ad71ea1c77ea577d1b55`. Aucun build, Flutter, pub, Gradle, installation, téléphone, appel payant ou nouvel agent. Les fichiers partagés restent au coordinateur.

## Acquis figés

Le relais initial et son reçu SHA `45c565928e9aae3941791742a90f78385fbcac88dc5f7b073af8eff8e2228947` ont été lus intégralement ; tous leurs SHA ont été vérifiés avant la première écriture. Reçu `successor-v2-intake.json`. Les anciennes preuves et les échecs/timeouts restent intacts.

Les 14 leçons et 14 corrections initiales sont maintenant réellement intégrées par le coordinateur. Les reçus isolés successifs sont sous `integration/first-integrated-*`. Dernier reçu lu ici : `first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`, code 0, 474 contrôles et 69 ajouts au total des lots. Ce n'est pas une acceptation des cours. Ne pas reconstruire un export depuis le seul catalogue baseline : utiliser tous les fichiers du source-manifest approuvé, ou référencer directement ce reçu immuable.

Les neuf corrections natives Java3/Go3/Kotlin3 ont une preuve exacte. Les cinq corrections COBOL sont intégrées mais non exécutées. Rapport `integrated-runs-v2/20261207T114843676001Z/report.json` ; branches fichier présent et vide dans `go-errors/input-branches.json`, absence dans le reçu exact. Les sources testées ont été lues depuis les inventaires immuables intégrés, pas les fichiers d'autres auteurs en écriture.

Les anciens timeouts repris ont des reçus unitaires réussis, notamment le nouveau Go-pro-5. Les sept nouveaux exemples v1 exécutables localement sont maintenant tous prouvés, dont les deux Kotlin. `resume_examples_v2.py` compare le SHA du champ et celui du fichier testé et saute chaque succès exact. La dernière campagne finie `runs-v2/20261207T191152786448Z/report.json` réutilise 17 succès et ajoute seulement Ruby mixin et Kotlin scope avec code 0. Les campagnes annulées par redémarrage ne sont jamais appelées réussies dans leur ensemble.

22 nouvelles leçons complètes sont rédigées dans `proposals/v02/`, sans toucher aux anciennes propositions. Elles couvrent Java3, C#3, Go3, Ruby3, Kotlin4, Lua3 et COBOL3 ; ordre, prérequis, corps sources lus, exemple, exercice, attentes, quiz corrigé et limites sont dans `lessons.v02.json`. Les 22 objets Lesson ont été construits avec le SDK Dart direct et textes exacts contrôlés : `proposal-checks-v02/20261207T122649737782Z/receipt.json`, code 0, 23 vérifications. Pas de pub ni build application.

Remise v02 effectivement reçue par coordinateur et vérificateur : `deliveries/v02-library-20261207T191120639986Z/manifest.json`, SHA `9ad3caf78e27b1e50ade6b16cc4ae20bc9b84fcacfe651f1da5099fbc916a27b`. Ce manifeste fige 11 succès natifs v02 à son instant. La dernière réussite Ruby donne ensuite les 12 exemples v02 exécutables localement ; un supplément distinct doit lier ce nouvel état, sans modifier ce manifeste. Les dix autres sont C#3, Lua3, COBOL3 et le test Kotlin exigeant le JAR coroutines-test 1.8.0 absent.

Les sources ciblées ont été capturées avec le client documentaire existant sous `sources-v2/`, octets/date/URL/SHA conservés. Elles ont été lues par plages exactes et les registres de lecture sont dans `checkpoints-v02/*/readings.json`. L'extraction locale a d'abord échoué sur une métadonnée `title` absente des corps ; reçu `sources-v2/preparation-failure-1.json`, puis correction par ID exact. La page OptionParser 3.4 demandée a renvoyé 404 : reçu conservé, elle n'est pas déclarée lue. Les sections générales de manuels restent distinctes des corps précis lus.

Le projet Java v02 est une nouvelle production `projects/v02/java/PretsDurables.java`, `PretsDurablesTest.java` et README. Il persiste décisions, clés de retour et stocks par photographies immuables bornées ; reprend après fermeture ; gère les retours idempotents ; verrouille le dépôt ; refuse corruption/doublons ; exige réouverture après publication incertaine. Preuve `project-runs-v02/20261207T191120598308Z/java/receipt.json` : compilation --release21 code0, exécution code0, 38 assertions. SHA source `e7bc62fd7ddd8319d00ecf602222bf0093fc68a7ac37898cc65c4199b6d50138`, tests `ffb880901345043d2ced12faa1575e5a15aaefbbe109c95d264db254dddf4b83`. Cinq avertissements de ressources non référencées du banc restent dans stderr. Ce projet ne prouve ni JDBC, ni coupure électrique, ni compatibilité runtime21 exact, ni rétention/migration/performance. Les contrats FileChannel/FileLock/Files.move ont été lus dans `project-sources-v02/20261207T191120763814Z/` par plages listées dans README.

## Processus au moment de cette préparation

La campagne des exemples v02 `sh_251eb540e001eyJ7nES35CHIWl` a fini avec code0. Le projet Java `sh_251eade49001DSjdTgVDoIjq58` a fini avec code0. Les notifications de la remise v02 `sh_251eb540b001iLiAL30u19wQ3t` ont fini code0 vers les deux sessions courantes.

Un seul banc de branches adaptées est lancé : `shared_branches_v02.py`, shell `sh_251ed5aaf001YlxLbTHPT8rXaj`, PID `5088`. Il teste zéro/négatif/null/seuil sur les exemples corrigés sans appeler ces variantes identiques à l'original. Attendre sa notification ; pas de copie concurrente. Si un redémarrage l'annule, relire ses reçus unitaires et reprendre uniquement les variantes sans succès au SHA exact.

## Reprise suivante

1. Finaliser le supplément `seal_v02_proof_supplement.py` et notifier la remise effective avec SHA. Il doit photographier les matrices avant évolution et conserver les limites ; aucun cours ready/completed.
2. Lire le résultat du banc de branches, en conserver les échecs, corriger les défauts réels dans un nouveau fichier versionné si une proposition remise est concernée. Lier les variantes à leur transformation et à leur SHA propre, pas au SHA de l'original.
3. Relire la progression complète de chaque cours après intégration v02 ; des exemples exécutés ne valident pas les exercices autonomes, ni l'ordre de tous les prérequis historiques. Les matrices `courses/*.json` et rapports `*-v02.md` restent in_progress.
4. Continuer les objectifs concrets restants : Java JDBC/JUnit et modules/livraison ; C# SDK absent mais projets JSON/persistance/tests encore à enrichir ; Go dépôt/service réel/arrêt/race/fuzz/benchmarks ; Ruby CLI/Bundler et pannes de remplacement ; Kotlin interop multifichier et versions/tests coroutines ; Lua API C/ownership et import/export du moteur ; COBOL fichiers relatifs/tri/reprise de lot durable, GnuCOBOL toujours absent. Les limitations d'outillage ne justifient pas un blocked global ni un périmètre réduit.
5. Seul le coordinateur raccorde les nouveaux objets de `proposals/` dans les fichiers partagés. Ne jamais modifier une livraison figée déjà capturée par lui. Pour une nouvelle correction, livrer chemin/SHA de départ/ID/champ/ancien/nouveau/sources et une nouvelle version.

Ce fichier prépare la continuité ; il n'affirme pas encore un arrêt de l'auteur. Un transfert exclusif final exige un reçu `writesStopped:true` et la mise à jour de l'affectation par le coordinateur. Préparer avant75réponses et transférer avant85 comme demandé ; aucun successeur ne doit écrire simultanément.

## Arret effectif v02

Les bancs `shared_branches_v02.py` (`sh_251ed5aaf001YlxLbTHPT8rXaj`, ancien PID5088) et `go_multifile_v02.py` (`sh_251f45731001x0IW08oAt53g63`, ancien PID6280) ont ete annules par redemarrage serveur. Ne pas attendre ces shells annules ni leur attribuer une reussite globale. Le recu final inventorie les recus unitaires conserves et leurs SHA. Aucun nouveau lanceur natif n’a ete ouvert apres cette derniere annulation.

Le supplement de preuve remis effectivement aux deux sessions est `deliveries/v02-proof-supplement-20261207T191638202687Z/manifest.json`, SHA `e7078cd946b34142976c2e0762a12a5855deff72c0e17c6525acc34bcaf938b7`. Il porte les12exemplesnatifs v02 passes et le projetJava38assertions. Controle frais de conservation : `custody-v02/20261207T191914587561Z/receipt.json`, SHA `943aaad437e4592fdf017370dfcca5c5e35d8093cca2da21ad56b0fce4788773`,68checks0echec ; ce controle ne rejoue aucun succes natif.

La recherche complementaire a retrouve une vraie preuve historique multifichier de `go-zero-unit-tests` : `evidence/progression-0.10/external/run-go-tests-final/report.json`, corps exacts de main.go/main_test.go conserves. Le banc v02 compare chaque segment et reutilise ce succes seulement si les deux SHA correspondent. Les deux autres ateliers Go n’avaient pas de preuve retrouvee ; leurs essais/regressions restent a reprendre selon les recus unitaires.

Apres ce recu `handoff-v02-stop.json`, auteur arrete : aucune nouvelle ecriture de production/proposition/matrice. Seules les notifications de remise peuvent encore etre journalisees. Transferer la reservation explicitement avant l’ecriture du successeur.

## Amendement v03 autorise explicitement apres l’arret

L’integrateur a confirme un vrai defaut dans le seul objet v02 `csharp-library-json-boundary` : les guillemets internes des JSON avaient perdu leurs antislashs dans le decodage Python. SHA du mauvais exemple `f5af8803891c91c42e853351d026d6eff20d2a3abef49637feb4ccaf6f508659`. L’objet a ete retenu avant integration. Une demande explicite utilisateur a autorise sa correction apres `handoff-v02-stop.json`; aucune autre ancienne proposition n’a ete modifiee.

Correction distincte `proposals/v03/manifest.v03.json`, SHA `8a68d1befbd0a77f78bf4625c7569798b93f10b6452c0d5170a416061daab03c`, exemple SHA `6701f0c685f47ef1e418de766479da3a01f34744dd4e336c37c9c7d30bcc3969`. Quatre litteraux C# ordinaires maintenant echappes sont compiles et executes via le compilateur deja fourni par Windows PowerShell ; l’ancien tableau est reellement refuse. Le programme .NET8/System.Text.Json complet reste non execute. L’objet Lesson Dart v03 a ete construit et ses textes exacts compares avec code0. Aucun SDK installe. Utiliser la v03 a la place de l’objet v02 retenu ;21autres inchanges, succes natifs inchanges.

Le recu d’arret amende `handoff-v03-stop.json` remplace le recu v02 pour la reprise. Auteur de nouveau arrete apres cette correction demandee ; transferer explicitement la reservation avant la prochaine ecriture.
