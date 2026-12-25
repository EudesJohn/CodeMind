# Compléments Go/Ruby du 11 décembre 2026

Quatre remplacements `ProfessionalModule` sont préparés pour Go 5/9 et Ruby 8/10, dans [replacement.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/replacement.json). Ils restent en staging ; le successeur d’intégration `ses_d9c60bf6dffe8eQjD1IG71a6v2` applique seul les blocs. Aucun fichier de l’application, ZIP, index, fixture ou fichier partagé n’a été écrit par cet auteur. Aucun autre agent n’a été créé.

La préimage de `app/lib/data/curricula/professional_languages.dart` porte le SHA-256 `366899530fb8bd63256de0d9a210e0fc6d8b52a3cd2a5bf62a77bd69e67fa80a`. Le candidat complet de lecture porte `8e426d1b3628c68d491392f50d6121c60c86933912f12de13fab95a1c79c85e1`. Ce dernier est une aide de revue : il ne doit pas écraser les changements JDBC/C# d’un autre auteur.

## Contenu proposé

| Module | Lacune constatée sur la préimage | Complément préparé |
| --- | --- | --- |
| Go 5 — Ressources et sérialisation | La correction d’explication du 9 décembre n’était pas appliquée. | Limites de `DisallowUnknownFields` : variantes de casse, clés répétées, remplacement des surrogates UTF-16 isolés par U+FFFD. Distinction explicite entre le petit exemple conservé et les contrôles du dépôt corrigé. |
| Go 9 — Tests, fuzzing et benchmarks | Trois commandes, sans cible, corpus ni lecture du benchmark. | Extraits exacts `FuzzDecode` et `BenchmarkEncode` déjà présents dans `depot_test.go`, signatures, graines, propriété testée, corpus d’échec et rejeu, bornes, mesures et commandes PowerShell isolées. |
| Ruby 8 — JSON et frontières | La correction d’explication du 9 décembre n’était pas appliquée. | Étiquette UTF-8, `valid_encoding?`, distinction avec `force_encoding`, conversion explicite avec `encode`, puis borne sur `bytesize` après conversion. Petit programme distinct préparé. |
| Ruby 10 — Gems, CLI et livraison | `bundle lock --local` supposait un manifeste non enseigné. | Gemfile, gemspec et verrou exacts du projet distribué ; rôle de chacun, versions et plateforme, création du verrou puis consommation `frozen`, installation locale hors des emplacements globaux. |

Les deux entrées de [lesson-field-corrections.json](../evidence/course-finish-20261209/acceleration/languages/proposals/lesson-field-corrections.json) ont été contrôlées : chaque ancien texte est présent exactement une fois, chaque nouveau texte proposé est absent. Le nouveau texte Go précise davantage la portée de l’exemple : celui-ci n’effectue pas le contrôle UTF-8/noms exacts du dépôt complet. Cela évite d’attribuer au petit lecteur une garantie absente de son code.

Les quatre exemples principaux et les quatre quiz sont conservés exactement, ainsi que toutes les sections existantes, les consignes et les pièges. Les ajouts résident dans les principes Go 5/Ruby 8, de nouvelles sections et les liens documentaires. Aucun nouvel identifiant de cours ou de leçon n’est proposé. Le gabarit réel du catalogue doit encore être contrôlé par le parent après intégration.

## Intégration bornée

Chaque entrée de `replacement.json` contient le bloc `old`, le bloc `new`, leur SHA-256, le numéro de module, la leçon principale et les chemins des deux fichiers texte de revue. Le parent doit vérifier la préimage de chaque bloc et une occurrence exacte, puis remplacer uniquement ces quatre blocs. Il peut conserver le reste du fichier courant, y compris les autres corrections réalisées en parallèle.

| Bloc | SHA-256 de préimage | SHA-256 du remplacement |
| --- | --- | --- |
| Go 5 | `a1ab0b591d63064c17b9e81550b9af29d2b4d680a2293650426e7e6c706e8a37` | `1e29548d763f1309e776929645bfa824f2a416757dca253c99802380d4de4c55` |
| Go 9 | `03fac2b91cc1aea34435f56707b42d17c40836da089e1cde0563590470d4cee0` | `6cde8f7b412072b276d0bc618c31b754bc92dd803217d31d80df1b78f2615c3e` |
| Ruby 8 | `1cddd8cf86c78487216cc9f8f6d9be98f54827e2565da13664697a0f306a48e7` | `3b0008da728a4aa25b9a9288c8fe98f0204971ef5a2f150c6e92322946ed9a9e` |
| Ruby 10 | `c336aea9a70d16a124e79c384d99277e8984a75dfa959443b6aafc889e16ad43` | `af560e89f562d8d8df2cca1a63fb539508e31b1b8285831d5e2d5a50bd8da4a6` |

La vérification inverse des quatre remplacements reconstitue la préimage octet pour octet. Les 66 autres modules sont identiques. Les métadonnées des sept programmes et leur ordre restent identiques dans les exports Dart des deux instantanés.

## Programme complet et sources réellement consultées

[project-inputs.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/project-inputs.json) référence les 17 fichiers complets Go/Ruby et leurs SHA. Leur contenu a été comparé directement aux entrées de `app/assets/projects/cours-20261209-languages.zip` : les 17 correspondent exactement. Il n’est donc pas nécessaire de dupliquer ou de réécrire l’archive. Les leçons donnent le chemin exact de chacun des deux dossiers à l’intérieur du téléchargement.

Le projet Go inclut le module, le dépôt, le service, le point d’entrée et les trois fichiers de test. `FuzzDecode` et `BenchmarkEncode` sont repris de `depot_test.go`, lignes 155–163, sans modification et sans demander de les ajouter une seconde fois. La propriété du fuzz reste décrite avec sa portée réelle : « état accepté par decode ⇒ encode sans erreur ». Elle ne prouve pas l’égalité d’un aller-retour ni la publication sur disque. Le benchmark mesure validation, JSON et SHA d’un état à une tâche ; il ne mesure pas le débit HTTP ou l’IO.

Le projet Ruby inclut la bibliothèque, la CLI, la suite, le Gemfile, la gemspec et le verrou. Les versions du verrou sont `json 2.9.1`, `optparse 0.6.0`, `minitest 5.25.4`, `Bundler 2.6.9`, plateforme `x64-mingw-ucrt`, Ruby 3.4 ; la référence historique visait Ruby 3.4.13. Le ZIP fournit les sources et les manifestes, pas un cache de gems. La procédure isolée exige un cache local compatible déjà vérifié et s’arrête explicitement s’il manque. Elle utilise `GEM_HOME`, `GEM_PATH`, `BUNDLE_PATH`, `BUNDLE_DISABLE_SHARED_GEMS`, `BUNDLE_FROZEN` et `bundle install --local`. Aucune installation n’a été effectuée dans cette mission.

[sources.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/sources.json) conserve les URL, dates de consultation, SHA des réponses, localisateurs et explications originales pour treize sources officielles :

- Sources du tag Go `go1.22.12`, minimum compatible du cours : `encoding/json/decode.go`, `stream.go`, `testing/testing.go` et `cmd/go/alldocs.go`.
- [Tutoriel officiel Go sur le fuzzing](https://go.dev/doc/tutorial/fuzz#fuzz_test), notamment les graines, signatures, corpus et commandes de rejeu.
- [Ruby 3.4, String](https://docs.ruby-lang.org/en/3.4/String.html), méthodes `valid_encoding?`, `encoding`, `encode`, `force_encoding`, `bytesize`.
- [Référence RubyGems des spécifications](https://guides.rubygems.org/specification-reference/#add_dependency).
- Manuels officiels Bundler 2.6.9 déjà présents dans la distribution privée existante : `bundle-lock.1.ronn` lignes 1–42, `bundle-config.1.ronn` lignes 187–211, 233–239, 281–286, `gemfile.5.ronn` lignes 515–542. Ils ont été lus sans lancer Ruby. Les URL de la documentation 2.6 restent fournies ; les tentatives GitHub échouées sont consignées, sans les annoncer comme consultations réussies.
- Manuels de cette même version : `bundle-install.1.ronn` lignes 87–113 et 131–138, `bundle-check.1.ronn` lignes 1–19, `bundle-exec.1.ronn` lignes 8–19 et 39–73. Ils fondent les commandes d’installation locale, de vérification et d’activation, notamment la nécessité de `frozen` pour empêcher les mises à jour implicites du verrou.

Aucun corps de manuel tiers n’est publié dans l’application ou les candidats. Les textes ajoutés sont des explications françaises originales ; les exemples de projets sont déjà présents dans le dépôt. Les manuels restent à leurs URL externes ou dans leur distribution locale existante.

## Vérifications et limites d’exécution

[verification/receipt.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/verification/receipt.json) atteste deux exécutions du SDK Dart direct, codes 0 : tous les blocs des instantanés avant/après compilent avec les définitions des quatre classes réelles. Aucun Flutter, pub, Gradle ou appareil n’a été utilisé. Le contrôle compare ensuite les champs compilés, les blocs et les fichiers du ZIP. [powershell-parser.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/verification/powershell-parser.json) atteste zéro erreur de syntaxe pour les deux procédures ; il ne constitue pas une exécution Go/Ruby.

[evidence-bindings.json](../evidence/course-completion-20261211/languages-systems-go-ruby-staging/evidence-bindings.json) rattache les preuves conservées à leurs octets exacts :

- L’exemple Go 5 reste identique au SHA exécuté `c3ded7bc3f782c90422c85e1f387068f000b18567ddcfbe673fc9f64a46f36f9` ; le reçu historique observe les cinq sorties attendues.
- L’exemple Ruby 8 reste identique au SHA exécuté `d3e6ed8c2bd8139191b21c288945d0699a0becc91e2c270fb60a4f83271e07ba` ; le reçu observe `[200]`, `[]`, `Refus`.
- Le dépôt Go historique a des tests code 0, un microbenchmark `12137 ns/op`, `741 B/op`, `8 allocs/op`, et un fuzzing de 42 entrées code 0. Sa bibliothèque est antérieure au correctif des noms exacts ; ces succès restent attachés à cette ancienne préimage. Le refus `-race` faute de cgo et le premier timeout fuzz restent conservés.
- La suite Ruby historique dédiée a `11 runs, 81 assertions`, code 0. La bibliothèque et les tests diffèrent du correctif UTF-8 distribué ; ce succès n’est pas transféré au correctif. Les manifestes identiques restent exploitables comme preuves de versions et de résolution locale.

Le Go installé est présent, mais un reçu du 9 décembre atteste le blocage Windows de l’exécutable de test. La compilation seule du dépôt corrigé a ensuite expiré. Ruby est bloqué par le contrôle d’application, confirmé indépendamment le 11 décembre avec événement Code Integrity 3077. Aucun exécutable bloqué n’a été relancé, déplacé ou renommé. Zéro nouvelle exécution native Go/Ruby, zéro installation globale. Le nouvel exemple Ruby `encodage.rb`, les régressions corrigées et les procédures isolées sont préparés, avec attentes explicites, et ne sont pas déclarés exécutés.

Le parent peut intégrer ces quatre compléments pédagogiques après revue des blocs. Il lui reste à vérifier le raccord au catalogue réel et les identifiants/ordre après ses autres intégrations. Aucune acceptation complète d’un cours ni gel final n’est déduit de cette remise.
