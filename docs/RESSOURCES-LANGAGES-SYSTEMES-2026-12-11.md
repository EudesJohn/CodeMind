# Ressources ciblées des langages et systèmes — 11 décembre 2026

**Trois manques concrets restent ouverts dans ce lot : procédure et essais Ruby, laboratoire Kotlin de temps virtuel, analyse mémoire C/C++. L'absence d'exécution JUnit a été résolue pendant la mission par l'agent désigné.** Cette recherche fournit les sources officielles lues, les leçons concernées et des critères vérifiables ; elle n'a modifié ni cours, ni archive, ni manifeste partagé.

La mission a été recentrée sur Java, C#, Go, Ruby, Kotlin, Lua, COBOL, C, C++, Rust, Assembly, Verilog, Solidity, Arduino et PLC après découverte d'une autre coordination backend/frameworks. Aucune des lectures préparatoires ASP.NET ne devient un second livrable de ce périmètre. Le [suivi des réservations](SUIVI-LANGAGES-SYSTEMES-2026-12-11.md) conserve les auteurs et leurs tâches ; aucun nouvel agent n'a été créé par cette mission.

Le [premier retour](../evidence/course-completion-20261211/languages-systems-research/PREMIER-RETOUR.md) est conservé comme observation initiale. Le [registre des sources](../evidence/course-completion-20261211/languages-systems-research/sources-plan.json) donne pour les 17 références retenues URL, éditeur, version, sections réellement lues, résultat et droits. Les [liaisons locales](../evidence/course-completion-20261211/languages-systems-research/local-bindings.json) relient 18 IDs de leçon à l'inventaire et gardent les SHA des fichiers de production lus ainsi que les entrées Ruby exactes du ZIP. Les [constats structurés](../evidence/course-completion-20261211/languages-systems-research/findings.json) distinguent les manques ouverts et celui résolu par l'autre agent.

## Priorités raccordées aux leçons

| Priorité et état | Leçons existantes | Manque actuel et action précise | Sources officielles lues |
| --- | --- | --- | --- |
| **P1 — Ruby, ouvert** | `ruby-project-encoding-contract`, `ruby-zero-minitest-contracts`, `ruby-zero-file-block-regression-tests`, `ruby-pro-9-1`, `ruby-pro-10-1` | Le programme `encoding_checks.rb` est dans un dossier frère de `projects/ruby/`, alors que la consigne le lance sans ce chemin. Fournir le chemin exact de la copie corrigée. Exécuter ensuite les seuls cas encore sans preuve dans un environnement permis. Distinguer les 12 contrats par `raise`, les quatre contrôles de dépôt et la vraie régression Minitest ciblée. | Minitest **5.25.4**, README et source `empty_run!`/reporter [R01–R02] ; Ruby **3.4** `encode`/`force_encoding` [R03] ; Bundler **2.6.9** [R04] et syntaxe PowerShell `$Env:` [R05]. |
| **P1 — C/C++, ouvert** | `c-pro-10-1`, `c-native-reserve-rollback`, `c-native-index-project`, `c-pro-8-1`, `cpp-pro-1-1`, `cpp-native-owned-index-project`, `cpp-pro-10-1` | Les succès distants du 10 décembre n'incluent pas ASan/UBSan. Préparer une compilation avec liaison du runtime, puis lancement réel, diagnostics et témoins négatifs. UBSan peut continuer après diagnostic : demander `-fno-sanitize-recover=all` et conserver stderr. Le CLI C de vrais fichiers reste distinct du banc interne déjà réussi. | Clang **18.1.8**, AddressSanitizer et UndefinedBehaviorSanitizer [M01–M02], licence du même tag [M03], source du draft officiel **N4861/C++20** [M04]. |
| **P2 — Kotlin, ouvert** | `kotlin-library-virtual-test-time`, après `kotlin-library-stateflow-state`, `kotlin-library-supervision-failures` et `kotlin-pro-9-1` | Le JAR `coroutines-test-jvm` **1.8.0** et le reçu du laboratoire manquent dans les preuves lues. Préparer classpath et versions exactes ; vérifier faux à 999 ms, encore faux à 1 000 avant `runCurrent`, vrai après. Le README 1.8.0 dit dix secondes, mais `TestBuilders.kt` du même tag fixe 60 secondes : retenir un délai explicite au lieu d'importer ce chiffre erroné. | Tag officiel **1.8.0**, README [K01], `TestCoroutineScheduler.kt` [K02], `TestBuilders.kt` [K03], POM Maven JVM [K04] et licence [K05]. |
| **Acquis — Java/JUnit** | `java-zero-junit-contracts`, `java-pro-9-1` | Six méthodes d'origine réussissent avec Jupiter **5.11.4** / Platform **1.11.4**, deux mutants sont détectés et la découverte vide rend 2. Ne pas rejouer cette campagne. JVM **25.0.3** avec `--release 21` ; la JVM 21 et la transaction JDBC restent des limites distinctes. | Guide officiel **5.11.4** [J01], POM standalone **1.11.4** [J02], EPL-2.0 [J03], puis [nouveaux reçus Java/Ruby](EXECUTION-JAVA-RUBY-2026-12-11.md). |

Les fiches [Java/JUnit](../evidence/course-completion-20261211/languages-systems-research/JAVA-JUNIT.md), [Ruby](../evidence/course-completion-20261211/languages-systems-research/RUBY-PROCEDURES.md), [mémoire C/C++](../evidence/course-completion-20261211/languages-systems-research/MEMOIRE-C-CPP.md) et [Kotlin](../evidence/course-completion-20261211/languages-systems-research/KOTLIN-TEMPS.md) contiennent les dossiers de départ, commandes préparées, attendus, erreurs à observer et limites. Aucun attendu de ces fiches n'est présenté comme une exécution de cette recherche.

## Ruby : correction de navigation directement utilisable

Le ZIP distribué `cours-20261209-languages.zip`, SHA `ccd75e18fe2af25c7257fd0cc5b14863449babed0b30a7a3b5f4215995810396`, contient `projects/ruby/checks.rb`, `projects/ruby-depot-regression/encoding_checks.rb` et `projects/ruby-depot-fix/lib/depenses_durables.rb`. **Il ne contient pas `projects/ruby/encoding_checks.rb`.** L'erreur est une procédure de lancement, pas l'absence de toute ressource.

Depuis `projects/ruby/` après extraction, la consigne à proposer au propriétaire est :

```powershell
ruby checks.rb
ruby ../ruby-depot-regression/encoding_checks.rb ../ruby-depot-fix/lib/depenses_durables.rb
```

Depuis `projects/ruby-depot-fix/`, le vrai test Minitest nouveau peut être sélectionné par `--name test_utf8_encoding_boundary_refuses_latin1_without_publication`. La fiche Ruby donne sa procédure, versions et compteur attendu. Ne pas annoncer que `checks.rb` est une suite Minitest : il utilise directement des exceptions.

Le reçu v04 historique atteste **11 tests et 81 assertions** sur ses anciens fichiers. La [campagne du 11 décembre](EXECUTION-JAVA-RUBY-2026-12-11.md) confirme au contraire le blocage de Ruby par CodeIntegrity avant démarrage ; ses neuf méthodes de leçon attendues n'ont pas été exécutées. L'acquisition de la gem 5.25.4 n'est pas une installation ni un lancement réussi. Les deux observations coexistent, chacune attachée à ses octets et à sa date.

Le source officiel Minitest montre qu'une exécution vide non filtrée peut réussir et que des tests ignorés ne rendent pas nécessairement le processus non nul. Les reçus doivent donc conserver **tests découverts, assertions, échecs, erreurs et ignorés**, en plus du code. Un compteur vide ne ferme pas ce manque.

## Préserver les corrections et recherches déjà satisfaites

L'ancien défaut C++ `string_view` est encore visible dans un fichier de base, mais le chemin réellement appliqué par `professional_curriculum.dart` appelle `_withAccelerationProgramEdits`, qui le remplace par la lecture avant mutation et la reconstruction de la vue après mutation. Cette correction est acquise en source. L'analyse mémoire et l'exécution du `views.cpp` exact restent des preuves distinctes à obtenir ; le rapport ne demande pas une seconde correction identique.

Le [bilan systèmes du 10 décembre](COMPLEMENTS-SYSTEMES-2026-12-10.md) conserve les succès C/C++/Rust distants, les cinq refus de compilation C++ attendus et les essais Solidity locaux. Les huit [cahiers de recherche systèmes](../evidence/course-quality-20261210/research/systems-native-hardware/REPORT.md) sont déjà sourcés. La mission n'a pas refait les recherches sur EEPROM AVR, rétention PLC, handshake CDC ou surplus EVM, ni rejoué les compilateurs.

Les autres limites restent héritées et ne sont pas de nouvelles sondes de cette recherche : SDK .NET 8 des projets C#, interpréteur Lua 5.4 et GnuCOBOL absents dans les pièces lues ; exécutions récentes Go refusées par Windows ; NASM non exécuté ; simulation Verilog arrêtée après CodeIntegrity. Les auteurs matériel et publication travaillent dans leurs réservations du 11 décembre. Aucun « manquant » générique n'annule leurs preuves ou leurs remises.

La recherche ciblée de projets 0.11 ne sert pas à réémettre Angular Homes, TypeScript DOM, Docker, Blink ou Flutter comme demandes à refaire : le présent lot n'a pas contrôlé leur nouvel état ni acquis leurs manuels. Les projets historiques et les corrections ultérieures conservent leurs propriétaires.

## Contre-revue indépendante de publication Linux

Une mission complémentaire a demandé la revue de `languages-systems-publication-staging/`, candidat `c-research-durable-index-publication`, après `c-native-index-project`. L'avis est uniquement dans [publication-review.json](../evidence/course-completion-20261211/languages-systems-research/publication-review.json). **Son verdict est lié au SHA précis qui y figure** ; il ne vaut ni adoption automatique du staging ni acceptation du cours.

Le code/API, les deux bancs complets, le CLI, le générateur, le vérificateur, les requêtes et les réponses ont été lus. Le rapprochement indépendant initial retrouve les 37 fichiers du manifeste, 77 liaisons de fichiers/champs et quatre unités amalgamées exactes, sans lancer le vérificateur auteur qui réécrit son reçu. Les réponses conservées distinguent 19 scénarios injectés et quatre refus d'arguments, six scénarios Linux sur **tmpfs**, puis les seuls refus du CLI absent/usage. Aucune nouvelle compilation n'a été rejouée par le contre-lecteur.

La lecture des cinq pages Linux man-pages **6.19** a été renouvelée par `webfetch` pour vérifier les contrats : création exclusive, écriture courte, synchronisation du répertoire, `close/EINTR` propre à Linux et réserve NFS de `rename`. Les trois états de publication, la première cause et les diagnostics de nettoyage sont distincts. Le défaut d'explication des retours `open/openat` constaté pendant la revue a été signalé directement au parent et à l'auteur, avec fichier, ligne et correction de portée. Les suites et changements de verdict sont enregistrés dans le même avis.

L'auteur a corrigé cette phrase et clarifié les commandes et les six fichiers modulaires. L'addendum reçoit un **avis favorable borné** sur le manifeste `3db01a96cf3ae914b05e78aede8305523603721a7ce1a2e398956695b5a46824`, candidat `14c3cb8df8ea586f22f3e2eaf6bdfe9b426ecb0104d113ace60f1dfea4a112e8`. Les sept fichiers C et les quatre reçus natifs restent identiques aux octets déjà revus. L'intégration et ses contrôles applicatifs appartiennent au successeur `ses_d9c60bf6dffe8eQjD1IG71a6v2` ; cet avis ne les anticipe pas.

## Carte de `documentTopics` en staging

Le complément demandé en fin de mission est remis dans [languages-systems-source-map](../evidence/course-completion-20261211/languages-systems-source-map/README.md) : **42 champs proposés, 14 modules sans rattachement établi**, avec l'objectif, le titre, l'ID exact, les sources locales et leurs SHA/droits. Les douze modules réservés aux réécritures sont exclus. Les deux fragments de base Rust9/Assembly9 déjà remplacés ne reçoivent aucune référence en doublon.

Le scanner retrouve 62 champs vides dans les fichiers de base, dont ces deux fragments inactifs, donc 60 manques effectifs conformes à l'audit. Quatre des 60 sont dans les exclusions ; 56 manques restants sont effectivement examinés. Les 42 propositions viennent de 90 corps de sections locales, 35 parties dont les SHA correspondent à l'index, et quatre références officielles déjà consultées. Les limites partielles restent écrites ; cppreference est nommé comme source secondaire. Les 14 modules `unmapped` ne sont pas remplis par une page générale.

Le [patch proposé](../evidence/course-completion-20261211/languages-systems-source-map/document-topics.proposed.patch) n'a pas été appliqué. Son générateur protège chaque préimage de module, conserve en mémoire tous les octets hors ajout de champ et doit être relancé par le parent après stabilisation des remplacements. Les 287 contrôles de la remise portent sur les identités, les locateurs, les exclusions et ce périmètre de changement ; ils ne compilent pas le catalogue et n'établissent aucune exhaustivité pédagogique. Aucun accès réseau neuf ou programme cible n'a été nécessaire à cette carte.

## Consultations, droits et vérifications réellement effectuées

Les 17 références de recherche ont été lues par l'outil web `webfetch` le **11 décembre 2026**, sur les seuls passages indiqués dans le registre. Les grandes réponses JUnit et Ruby ont été relues aux sections utiles dans la sortie conservée par l'outil. Les cinq pages Linux de contre-revue sont listées dans l'avis indépendant.

Le collecteur local optionnel a refusé ses **17 tentatives avant HTTP**, faute de route proxy configurée alors qu'il exigeait `require_proxy=True`. [http-receipts.json](../evidence/course-completion-20261211/languages-systems-research/http-receipts.json) conserve ces échecs. Aucune connexion directe de remplacement, réponse HTTP 200 ou empreinte de corps n'est fabriquée pour cette collecte. Les lectures réussies viennent de `webfetch` ; le rapport n'affirme pas un nouveau cache de manuels. Le PDF N4861 non lisible par l'outil a été remplacé par le source officiel versionné ; les pages Bundler rendues vides ont été remplacées par le source au tag 2.6.9 ; les timeouts Maven restent explicites.

Les notices effectivement consultées sont **EPL-2.0 pour JUnit**, **MIT pour Minitest**, **Apache-2.0 pour coroutines**, et **Apache-2.0 avec LLVM exception** au tag 18.1.8. Toute copie future conserve les notices et dépendances applicables. Pour les pages Ruby, Bundler, PowerShell, le draft C++ et Linux man-pages, ce livrable se limite aux références et explications originales ; aucun droit général de copie de manuel complet n'est déduit de l'accès public. Aucune page complète ou archive de dépendances n'est distribuée par cette recherche.

Les contrôles exécutés ici sont la lecture et les empreintes de fichiers/ZIP/JSON/XML. Le reçu Java/Ruby de l'autre auteur a été rapproché par les **117 fichiers de son manifeste** et les sept rapports Jupiter, sans rejouer Java ni Ruby. Cette attribution remplace le manque JUnit initial par son résultat réel. Les scripts de collecte/lecture et les résultats restent dans la réservation de recherche. Aucun Flutter, pub, Gradle, programme cible, installation de paquet ou modification de production n'a été exécuté par cette mission ; aucune formation n'est marquée acceptée.
