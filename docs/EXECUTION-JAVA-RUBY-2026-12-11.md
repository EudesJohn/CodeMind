# Exécution Java / Ruby du 11 décembre 2026

La preuve JUnit Jupiter **5.11.4**, avec Console Standalone **1.11.4**, est acquise pour les deux exemples Java demandés : **six méthodes de test d’origine réussissent**, deux mutants sont détectés, puis les sources restaurées réussissent. L’exécution emploie le JDK JetBrains **25.0.3** existant, avec compilation `--release 21` ; aucune exécution sur une JVM 21 n’est attestée.

La preuve d’exécution Minitest **5.25.4** reste **bloquée par Windows CodeIntegrity**. Le premier appel au Ruby portable fourni (`ruby.exe -v`) a été refusé avant démarrage du processus. Les événements 3077 et 3033, avec leur XML et leur horodatage, sont conservés dans le reçu d’environnement. La version **3.4.13p195** provient uniquement des métadonnées du fichier, pas d’un interpréteur exécuté. Aucun test Ruby n’a été lancé ; aucune réussite ni détection effective de mutant Ruby n’est revendiquée.

Le périmètre contient **deux cours, cinq exemples de leçon**, dont deux exemples exécutés dans **un seul cours Java**. Les répétitions après mutation ou restauration et les activités complémentaires qui reprennent un exemple ne sont pas des cours supplémentaires. Ces tests ne prouvent ni une validation pédagogique complète du cours ni JDBC, transactions, persistance, performances ou grands fichiers.

Tous les éléments nouveaux sont dans [le dossier de preuves](../evidence/course-completion-20261211/languages-systems-test-execution/) et le présent document. Aucun fichier de production n’a été modifié par cet agent. Les preuves antérieures et les réservations des autres agents ont été conservées.

Les sources ont été extraites par le SDK Dart **3.10.3** existant, invoqué directement avec la configuration de packages déjà présente. Aucun appel Flutter, pub ou Gradle n’a été utilisé. Le reçu [extraction-command.json](../evidence/course-completion-20261211/languages-systems-test-execution/extraction-command.json) compare les SHA-256 de **90 fichiers Dart avant et après compilation et extraction** : ils sont identiques. Les fichiers extraits conservent exactement les octets UTF-8 de la valeur Dart de chaque exemple, sans ajout de retour à la ligne.

| Exemple exact | Leçon du catalogue | Méthodes d’origine réellement exécutées | Résultat |
| --- | --- | ---: | --- |
| `BonjourTest.java` | `java-zero-junit-contracts` | 3 | 3 réussites |
| `StockTest.java` | `java-pro-9-1` — Tests et persistance | 3 | 3 réussites |
| `test_prix.rb` | `ruby-zero-minitest-contracts` | 0 | Bloqué ; 3 méthodes attendues, non exécutées |
| `test_fichiers.rb` | `ruby-zero-file-block-regression-tests` | 0 | Bloqué ; 3 méthodes attendues, non exécutées |
| `test_total.rb` | `ruby-pro-9-1` — Tests et coûts | 0 | Bloqué ; 3 méthodes attendues, non exécutées |

Les noms `java-professional-Tests et persistance` et `ruby-professional-Tests et coûts` présents dans le champ `id` du reçu d’extraction sont des étiquettes d’extraction. Les identifiants de leçon enregistrés ci-dessus sont établis séparément dans [mapping-frozen-run/catalogue-lesson-mapping.json](../evidence/course-completion-20261211/languages-systems-test-execution/mapping-frozen-run/catalogue-lesson-mapping.json).

Le premier contrôle complémentaire des identifiants a détecté une modification concurrente de `acceleration_web_backend.dart`. Son reçu est conservé avec `stableAcrossCompilation: false` et n’est pas présenté comme une extraction stable. Le contrôle accepté a utilisé une copie figée de tous les fichiers du catalogue dans TEMP : stabilité vérifiée pendant la copie, puis pendant la compilation. Cette opération confirme que les cinq exemples des leçons enregistrées correspondent aux octets de l’extraction initiale.

| Source extraite | SHA-256 |
| --- | --- |
| `BonjourTest.java` | `4086f0e8c7f5899d3189043315f9223f35446520aef232d44b12e10391232615` |
| `StockTest.java` | `c22089e49c20d49cfd6d745d25bebba3177016c92c477f48b19a9a23fd20b2df` |
| `test_prix.rb` | `0ed2d8257612b80d138922d06af7dfbf2e1b77addb838fd98612d3f565d5ec89` |
| `test_fichiers.rb` | `537b89b7738e99d43f53c44a389e9a62b906bba1763ed47030de0b96f29f6437` |
| `test_total.rb` | `7624e314357e8a71e0b043ad8ebbc8c07f92735bbf9dd9bd78b2ab51d7ed4029` |

Les copies des trois fichiers Dart d’auteur et des fichiers qui assemblent le catalogue sont conservées sous `inputs/catalogue/`. Le reçu `inputs/extraction.json` relie chaque source extraite au SHA-256 de son fichier Dart d’origine. Les empreintes des exécutables Java, javac, Dart et Ruby figurent dans `environment.json`.

Les archives épinglées n’ont pas été trouvées dans les dossiers TEMP et caches consultés. Elles ont donc été téléchargées depuis leurs publications officielles dans `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\coddy-java-ruby-execution-20261211`. [dependencies.json](../evidence/course-completion-20261211/languages-systems-test-execution/dependencies.json) conserve URL, réponse HTTP, taille, date et comparaison d’empreintes.

| Dépendance | Publication officielle / contrôle | SHA-256 |
| --- | --- | --- |
| JUnit Console Standalone 1.11.4 | [Maven Central](https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-console-standalone/1.11.4/junit-platform-console-standalone-1.11.4.jar), vérifié contre le fichier `.jar.sha256` officiel | `b016ef6b1c3454d6d7c2c88ce081dabf289699686af6622d6e4e2e1b54b4a2fc` |
| Minitest 5.25.4 | [RubyGems](https://rubygems.org/gems/minitest-5.25.4.gem), vérifié contre [l’API de cette version](https://rubygems.org/api/v2/rubygems/minitest/versions/5.25.4.json) | `9cf2cae25ac4dfc90c988ebc3b917f53c054978b673273da1bd20bcb0778f947` |

Le manifeste du JAR et la commande réelle `engines` attestent Jupiter 5.11.4, distinct de la plateforme 1.11.4. Le [guide officiel 5.11.4](https://docs.junit.org/5.11.4/user-guide/#running-tests-console-launcher) a été consulté pour le lanceur et ses rapports. L’archive Minitest a seulement été acquise et contrôlée ; aucune gem n’a été installée. Un `GEM_HOME` dédié est réservé dans TEMP, sans installation globale ni modification du PATH système.

| Scénario Java | Tests découverts | Échecs | Code de sortie |
| --- | ---: | ---: | ---: |
| Original `BonjourTest` | 3 | 0 | 0 |
| Original `StockTest` | 3 | 0 | 0 |
| Mutant `BonjourTest`, `quantite * 4` → `quantite + 4` | 3 | 2 : `deuxRegles`, `zero` | 1 |
| Mutant `StockTest`, `stock - demande` → `stock + demande` | 3 | 2 : `courant`, `limite` | 1 |
| `BonjourTest` restauré aux octets d’origine | 3 | 0 | 0 |
| `StockTest` restauré aux octets d’origine | 3 | 0 | 0 |
| Solution d’exercice : cas zéro de `Solidaire` ajouté dans `zero` | 3 | 0 | 0 |
| Contrôle dans un dossier sans test avec `--fail-if-no-tests` | 0 | Sans test | 2 |

Les mutants provoquent les diagnostics précis attendus : 12 contre 7 et 0 contre 4 pour `BonjourTest`, 5 contre 9 et 0 contre 4 pour `StockTest`. Les méthodes de refus restent réussies. Le total de campagne est **21 exécutions de méthodes**, comprenant les reprises et **quatre échecs intentionnels** ; le nombre distinct de méthodes des exemples d’origine reste **six**. Aucun test n’est sauté. Les classes compilées ont la version majeure **65**, correspondant à Java 21, alors que les propriétés JVM des rapports indiquent bien Java 25.

Chaque scénario sous `java-runs/` conserve le source, les classes compilées, les commandes avec leur dossier courant, sorties et codes de retour, ainsi que les rapports XML JUnit. [java-runs/summary.json](../evidence/course-completion-20261211/languages-systems-test-execution/java-runs/summary.json) est le récapitulatif ; les XML constituent les rapports du vrai lanceur.

Pour Ruby, [ruby-staging/plan.json](../evidence/course-completion-20261211/languages-systems-test-execution/ruby-staging/plan.json) conserve les commandes préparées pour un interpréteur approuvé et quatre variantes ciblées : multiplication remplacée par addition, refus de `prix` remplacé par zéro, attente incorrecte d’annulation d’écriture après exception, refus de `total` remplacé par zéro. Leurs SHA-256 sont enregistrés et leur statut est `executed: false`. Les neuf méthodes attendues dans les trois exemples ne sont pas comptées comme des tests exécutés.

La politique Windows n’a été ni désactivée ni contournée. Le binaire bloqué n’a pas été relancé, renommé ou remplacé pour éviter le refus. `environment.json` conserve les événements système ; la phrase française recopiée dans `initialProbeObservation` porte un défaut d’encodage PowerShell, tandis que les messages système anglais et leur XML restent lisibles et font foi pour le blocage.

Aucun défaut du code ou de la consigne de production n’est confirmé par cette campagne. Il n’y a donc pas de correction candidate à intégrer. La variante Java d’exercice et les mutants restent dans le staging. L’écart de version du JDK et le refus d’exécuter Ruby sont des limites d’environnement documentées ; ils ne sont pas présentés comme des défauts des leçons.

Depuis `D:\Coddy-Rebuild`, cette commande vérifie les empreintes, le document, les sources d’origine encore présentes et les rapports XML sans relancer Java ni Ruby :

```powershell
python -B -X utf8 evidence/course-completion-20261211/languages-systems-test-execution/verify_java_ruby.py inspect
```

Pour reproduire toute la campagne Java dans un **nouveau dossier de preuves**, en conservant la campagne reçue :

```powershell
python -B -X utf8 evidence/course-completion-20261211/languages-systems-test-execution/verify_java_ruby.py java --output evidence/course-completion-20261211/languages-systems-test-execution/java-rerun-01
```

Le dossier de sortie doit ne pas exister. Le collecteur vérifie l’empreinte du JAR avant compilation et sépare les sources originales, mutées et restaurées. Les commandes exactes reproductibles figurent aussi dans chaque `compile.json` et `execution.json`.

Les commandes Ruby dans `ruby-staging/plan.json` sont des préparations pour un futur environnement autorisé : `<APPROVED_RUBY_EXE>` reste un emplacement à renseigner avec un interpréteur dont l’exécution est permise. Elles fixent la gem locale 5.25.4, `GEM_HOME`, `GEM_PATH`, `--verbose` et la graine `20261211`. Elles ne constituent pas une instruction de relancer le binaire refusé sur cette machine.

Les reçus à transmettre sont [attestation.json](../evidence/course-completion-20261211/languages-systems-test-execution/attestation.json), [manifest-sha256.json](../evidence/course-completion-20261211/languages-systems-test-execution/manifest-sha256.json), `java-runs/summary.json`, `environment.json`, `dependencies.json` et `inputs/extraction.json`. Le statut global reste partiel : JUnit vérifié sur le JDK disponible, exécution Ruby non acquise et JVM 21 non exécutée.
