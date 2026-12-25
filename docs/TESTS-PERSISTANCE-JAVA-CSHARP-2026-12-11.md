# Tests et persistance Java/C# — candidats du 11 décembre 2026

Trois remplacements bornés sont prêts pour `professional_languages.dart` : **Java 9, C# 9 et C# 10**, sans nouvel ID. Ils ajoutent les préalables et les vrais projets nécessaires aux consignes. **Java est compilé et exécuté ; C# est compilé et publié, mais son chargement de tests est refusé par Windows.** Aucun succès de test C# ni mutant C# détecté n’est revendiqué.

Le travail reste exclusivement dans `evidence/course-completion-20261211/languages-systems-java-csharp-staging/` et ce document. `app` est en lecture seule pour l’auteur ; aucun module voisin, archive, index ou fichier partagé n’est édité. Le staging Solidity antérieur est gelé, sans nouvelle écriture ni exécution. Le successeur d’intégration est `ses_d9c60bf6dffe8eQjD1IG71a6v2` ; il applique chaque bloc après contre-revue.

## Fichiers et intégration

Le [descripteur replacement.json](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/replacement.json) donne pour chaque module le chemin de préimage, le candidat, les SHA-256 et les bornes dans la source capturée. La préimage complète porte SHA-256 `366899530fb8bd63256de0d9a210e0fc6d8b52a3cd2a5bf62a77bd69e67fa80a`.

| ID principal conservé | Ancien bloc SHA-256 | Candidat SHA-256 |
| --- | --- | --- |
| `java-pro-9-1` | `5b8468784c62c7802eebb30a5fd987bc1ee9ad6c655af1275c07672408e4eef8` | `ad4abac7028e7672857d3372690d80a204cbe407ebd34594dc6334f424420aa6` |
| `csharp-pro-9-1` | `ce55e036cb9b145b28d28d56f2d05af8b695af1cd84c0cd99fdcd3ff3c8402a7` | `e95a73833c9addc258895051e884e15b78d9487486b14954afe583ab4fe3907b` |
| `csharp-pro-10-1` | `3ff2f4bdcd05df0d96c42aa41768e45edfe1bf1b05c18f8d3de8cfd3ed755bf5` | `976dced4df77ff87c19a1dc2d473ee22dbd680492f10461a551708dfe0a1c3b0` |

Les [trois candidats](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/candidates/) se substituent chacun à une unique occurrence exacte du bloc ancien. Conserver tous les octets actuels avant et après chaque bloc, notamment le travail Go/Ruby du même fichier. `professional_languages.candidate.dart` est un snapshot de revue : **ne pas copier ce fichier entier en production**. Une divergence du bloc ancien nécessite un rapprochement avant intégration, pas une substitution approximative.

Le code principal **StockTest.java est inchangé octet pour octet**, SHA-256 `c22089e49c20d49cfd6d745d25bebba3177016c92c477f48b19a9a23fd20b2df`, par rapport à l’extraction et aux exécutions de l’autre auteur. Son littéral Dart original est également conservé. Le principal exemple C# 9 reste la démonstration d’origine ; les tests et la classe de bibliothèque complète sont ajoutés dans les sections. C# 10 remplace ses deux commandes vagues par des commandes donnant les projets précis.

Le contrôle Dart autonome charge les trois blocs avec les signatures réelles des modèles, compare tous les champs à `lessons.json` et vérifie le code JUnit inchangé. Il réussit avec le moteur Dart local, sans Flutter ni pub. Ce contrôle ne charge pas l’application entière et ne remplace pas le contrôle d’intégration du parent.

## Java 9 : laboratoire JDBC H2

Les fichiers livrés dans [java/](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/java/) sont `DepotJdbc.java`, `DepotJdbcTest.java`, `JdbcProbe.java`, `StockTest.java`, `dependencies.json` et `run.ps1`. H2 **2.5.252**, entièrement Java, est obtenu depuis l’URL Maven Central indiquée par la documentation officielle H2. Le JAR est conservé dans `java/lib/`, SHA-256 `90b11dc413da82070ef15fc943282c1408e6ffd34fa68998335fea8603b5ff20`. Le lanceur JUnit existant **1.11.4**, Jupiter **5.11.4**, est réutilisé depuis le TEMP déjà vérifié, SHA-256 `b016ef6b1c3454d6d7c2c88ce081dabf289699686af6622d6e4e2e1b54b4a2fc`.

Le pilote est découvert par le service JDBC du JAR. `DriverManager.getConnection` ouvre une session `Connection` vers `jdbc:h2:file:` et un chemin temporaire de base ; aucun serveur H2, réseau ou pilote natif n’est lancé. Le schéma V1 comprend `stock(id,n)`, `mouvement(id,article,quantite)` et `schema_version(id,v)`. Les clés uniques et contraintes sont expliquées ; la ligne initiale est `clavier`, quantité 3, version 1. `PreparedStatement` sépare texte SQL fixe et paramètres typés, et le code contrôle le nombre de lignes modifiées.

Le retrait ouvre une transaction par `setAutoCommit(false)`, débite le stock puis insère son journal. `commit` n’intervient qu’après ces deux réussites. Réutiliser une clé du journal provoque une **vraie erreur H2 SQLState 23505 sur la seconde écriture** ; `rollback` annule le débit provisoire et le code propage l’erreur. Les refus et une nouvelle tentative valide sont testés après réouverture. La fermeture explicite de la transaction ne repose pas sur les effets implicites de `Connection.close`.

La migration V2 ajoute `libelle`, remplit ses valeurs et passe la version à 2. Le cours explique une limite essentielle de H2 : **`ALTER TABLE` confirme une transaction ouverte**, donc la DDL ne doit pas être présentée comme annulable avec la transaction métier. Elle est effectuée séparément ; le backfill des données et la version sont ensuite validés ensemble dans une transaction DML. Un test construit l’état intermédiaire « colonne présente, libellés nuls, version 1 », puis vérifie le rejeu. Une version inconnue est refusée. Le protocole suppose un seul migrateur et le schéma contrôlé de l’exercice.

Le [reçu Java](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/java-runs/receipt.json) et les XML JUnit conservent les résultats réels :

| Campagne | Tests découverts | Échecs | Code |
| --- | ---: | ---: | ---: |
| Sources initiales, dont les 3 tests StockTest inchangés | 11 | 0 | 0 |
| Mutant `rollback` remplacé par `commit` dans le helper d’erreur | 11 | 1 attendu | 1 |
| Mutant backfill de migration omis | 11 | 2 attendus | 1 |
| Sources restaurées | 11 | 0 | 0 |
| Contrôle suite vide avec `--fail-if-no-tests` | 0 | sans assertion | 2 |

Les **8 tests JDBC** couvrent commit et réouverture, rollback après erreur de seconde écriture, frontières/refus, paramètre contenant du SQL, migration et conservation, reprise après DDL seule, version inconnue et démonstration du commit implicite DDL. Il y a **44 exécutions de méthodes** avec les deux mutants et la restauration, dont trois échecs volontairement attendus. Ce nombre ne désigne pas 44 tests distincts.

Deux processus JVM successifs, `JdbcProbe creer` puis `JdbcProbe rouvrir`, retrouvent **stock=2, version=2, journal=1 et `clavier (migre)`**. Ce contrôle dépasse une simple réutilisation de connexion ; il ne simule pas une coupure électrique.

Le compilateur et le runtime utilisés sont ceux de **JetBrains JDK 25.0.3** déjà installé dans Android Studio JBR. `javac -encoding UTF-8 --release 21` produit des classes de version majeure **65**. L’exécution a lieu sur JVM 25.0.3 ; aucune exécution sur une JVM 21 exacte n’est revendiquée. Les sources finales du dossier `java-runs/restored/` sont identiques aux sources livrées. Le premier `DepotJdbc.java` de baseline avait seulement des fins de ligne Windows CRLF ; les deux hashes et l’égalité du texte normalisé sont consignés dans `input-attestation.json`. StockTest est identique en bytes dans toutes les campagnes pertinentes.

Une reproduction Windows avec les dépendances disponibles s’effectue depuis un dossier neuf :

```powershell
.\java\run.ps1 -JavaHome 'CHEMIN_JDK_AUTORISE' -JUnitJar 'CHEMIN_JUNIT_1.11.4.jar' -Output 'DOSSIER_NEUF'
```

Le script compile, exécute JUnit avec rapports et garde, puis lance les deux JVM du probe. Les chemins de JDK et JAR sont des entrées explicites ; aucune installation globale n’est demandée. Dans les sections du module, les commandes détaillées utilisent le séparateur Windows `;`, avec l’alternative Unix `:` expliquée.

## C# 9 et 10 : projet de tests et cible supportée

Le laboratoire [csharp/](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/csharp/) contient une bibliothèque `src/Inventory`, une console `src/Inventory.Demo` et un vrai projet `tests/Inventory.Tests`. Le test référence la bibliothèque de production avec `ProjectReference` ; il ne duplique pas la méthode à tester. Les sept méthodes MSTest fournies vérifient courant, retrait exact, zéro, insuffisance, quantité négative, stock initial invalide et concurrence sur une instance partagée.

La leçon explique pourquoi `private readonly object verrou = new()` doit désigner **le même objet** pour toutes les opérations sur un Stock, et pourquoi contrôle de quantité et diminution appartiennent à une seule section critique. Elle décrit l’équivalent `Monitor` et la libération par `finally` de `lock(object)` en C# 12, l’interdiction d’`await` dans ce bloc et la différence entre synchronisation locale, transaction et coordination de processus.

Le test concurrent organise le départ de deux participants avec des attentes bornées, puis attend la fin des deux tâches avant de comparer un succès et un stock final de un. Il n’impose pas le nom du gagnant et n’est pas une exploration exhaustive des entrelacements. Le mutant de retrait remplace uniquement `n -= quantite` par `n += quantite` dans une copie ; les trois échecs attendus sont nommés, mais **ils ne sont pas observés sur ce poste** à cause du refus de chargement.

Tous les projets ciblent **net10.0**, avec **C# 12**, Nullable, avertissements traités comme erreurs et SDK **10.0.405** fixé par `global.json`. Le runtime du SDK est **10.0.16**. La [politique officielle Microsoft consultée](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core) indique, au 11 décembre 2026, .NET 8 hors support depuis le **10 novembre 2026** et .NET 10 LTS supporté jusqu’au **14 novembre 2028**, sous réserve de rester à jour des correctifs. Le laboratoire utilise ainsi une cible supportée. Il ne modifie ni ne valide l’ancien `Inventaire.csproj` du projet distribué ; son éventuelle migration est du ressort de l’intégration coordonnée.

Le SDK portable existant `backend-dotnet10-v8jk9oeg/runtime/dotnet.exe` est réutilisé, sans téléchargement d’un nouveau SDK ni modification globale du PATH. Son binaire porte SHA-256 `64a0b49be5cce1c90c1d980fc195eb851be503fc6c66a314df5ccfd06308b0cd`. La SHA-512 de son archive est revérifiée contre les métadonnées officielles Microsoft nouvellement consultées, et cinq composants utilisés correspondent aux octets de l’archive : hôte, MSBuild, compilateur Roslyn, CoreLib et console VSTest.

Les dépendances de tests officielles sont **MSTest.TestFramework 3.6.4**, **MSTest.TestAdapter 3.6.4**, **Microsoft.NET.Test.Sdk 17.12.0**. Les trois `packages.lock.json` sont livrés. Treize paquets directs/transitifs du projet de tests sont liés à leur contenu dans le cache isolé, à leur source NuGet officielle et à leurs licences de nuspec. Le `contentHash` NuGet du verrou et la SHA-512 brute d’une archive signée sont enregistrés séparément ; ils ne sont pas présentés comme équivalents.

`tests.runsettings` définit `TreatNoTestsAsError=true`. La procédure exige la découverte des sept noms et, dans un environnement autorisé, les compteurs TRX `total=7`, `executed=7`, `passed=7`, `failed=0`. Le contrôle de filtre vide et le lancement du mutant font partie des commandes à réaliser dans cet environnement ; ils restent non exécutés ici.

## Résultat C# réellement observé

| Étape | Résultat réel |
| --- | --- |
| Identification du SDK 10.0.405 | exécutée, code 0 |
| Restauration NuGet tests et console | exécutée, code 0, cache isolé |
| Compilation bibliothèque/tests et console | exécutée, code 0, zéro avertissement et erreur |
| Publication de la console dépendante du framework | exécutée, code 0 |
| Restauration verrouillée et compilation du mutant | exécutées, code 0 |
| Découverte `--list-tests` | **refus de chargement, 0 test découvert**, malgré code CLI 0 |
| Assertions MSTest, filtre vide, mutant, lancement console | **non exécutés après le refus** |

Le [diagnostic de découverte](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/commands/csharp-discovery.json) rapporte : `Une stratégie de contrôle d’application a bloqué ce fichier. (0x800711C7)` lors du chargement de `Inventory.Tests.dll`. Le code 0 du pilote ne remplace pas le contenu du diagnostic. Le [reçu final C#](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/csharp-runs/receipt-final.json) consigne `discoverySucceeded=false`, zéro test effectivement découvert/exécuté et zéro mutant détecté. Le reçu brut initial est préservé ; son ancien drapeau `discoverySucceeded` reflétait seulement le code CLI et est explicitement corrigé dans cette interprétation finale, sans nouvel essai.

Aucun contrôle Windows n’a été désactivé ou contourné ; le binaire refusé n’a pas été déplacé, renommé ou lancé sous un autre runner. Aucun nouveau chargement .NET n’a eu lieu après ce refus. Les sources et projets sont livrés pour contre-revue et future exécution autorisée. Le script `csharp/verify.ps1 -Dotnet CHEMIN_ABSOLU -Work DOSSIER_NEUF` prépare une copie propre et un cache isolé, restaure en mode verrouillé et exige les sept noms ainsi que les compteurs. **Sa syntaxe est vérifiée, son exécution complète n’est pas revendiquée sur ce poste.**

`dotnet publish --self-contained false` prépare ici une sortie dépendante d’un runtime .NET compatible. Il ne lance pas l’application. Un lancement futur autorisé de `publish/Inventory.Demo.dll` doit encore constater les deux lignes `1`, `1`. Aucune mesure de performance n’est déduite de la compilation.

## Sources, licences et preuves

Les [14 reçus de consultation initiaux](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/official-source-receipts.json) et les [4 reçus additionnels](../evidence/course-completion-20261211/languages-systems-java-csharp-staging/additional-source-receipts.json) conservent les réponses, URL finales, heures du **11 décembre 2026**, tailles, versions et SHA. Les pages ont été réellement lues pour les comportements enseignés :

- Oracle Java SE 21 : [`DriverManager`](https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/DriverManager.html), [`Connection`](https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/Connection.html), [`PreparedStatement`](https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/PreparedStatement.html). Les conditions Oracle des spécifications/documentations s’appliquent ; le cours reformule les faits et ne reprend aucun de leurs exemples.
- [Guide JUnit 5.11.4](https://docs.junit.org/5.11.4/user-guide/) : assertions, découverte, rapports et garde suite vide ; JUnit sous **EPL-2.0**.
- H2 [Cheat Sheet](https://h2database.com/html/cheatSheet.html), [Commands / ALTER TABLE ADD](https://h2database.com/html/commands.html#alter_table_add), [licence](https://h2database.com/html/license.html) : version 2.5.252, JDBC embarqué et commit DDL ; **MPL-2.0 ou EPL-1.0**. Le JAR original non modifié conserve ses notices et aucune garantie de l’éditeur n’est ajoutée.
- Microsoft [`lock`](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/lock), [guide MSTest](https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-csharp-with-mstest), [`dotnet test` VSTest](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-test-vstest), [`dotnet publish`](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-publish), [support .NET](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core). Documentation dotnet/docs sous **CC-BY-4.0** ; programmes originaux de ce laboratoire sous **MIT**. Le guide courant montre d’autres versions de MSTest ; les versions 3.6.4/17.12.0 choisies ici sont vérifiées séparément sur les nuspec officiels, sans prétendre être les plus récentes.
- [Métadonnées officielles .NET 10](https://builds.dotnet.microsoft.com/dotnet/release-metadata/10.0/releases.json) pour le SDK existant, et [licence MSTest v3.6.4](https://raw.githubusercontent.com/microsoft/testfx/v3.6.4/LICENSE), **MIT**. Les licences transitives constatées sont conservées dans `input-attestation.json`.

Pour H2, Maven Central ne publie ici qu’un checksum `.sha1` : il est comparé à l’artefact obtenu en HTTPS, tandis qu’une **SHA-256 locale explicite** fixe les octets livrés. Le premier essai de consultation `.sha256` a renvoyé 404 et reste dans les reçus ; aucune signature PGP indépendante n’est déclarée vérifiée. La provenance JUnit antérieure est réutilisée et son SHA-256 est à nouveau contrôlé.

Chaque commande significative conserve argv, cwd, stdout, stderr, code et durée dans `commands/`. Les premières enveloppes de campagnes ont été interrompues après 120 secondes ; une erreur de décodage dans leur gestion de timeout a empêché leurs reçus extérieurs. `interruption.json` conserve ce fait et les résultats des étapes déjà terminées restent intacts. La reprise a réutilisé uniquement les commandes aux mêmes argv/cwd et exécuté les étapes manquantes, sans réécrire les preuves antérieures. Ce défaut d’orchestration n’est pas masqué comme une exécution réussie.

Les limites demeurent : pas de garantie de disque physique ou de coupure électrique, pas de moteur de production autre que H2, pas de migration concurrente, pas de fuzzing, pas d’audit de sécurité ni de cours entier accepté. Aucun Flutter/pub/Gradle, appareil ou service distant du programme n’est exécuté. L’intégration des trois seuls blocs et la contre-revue restent à effectuer par le successeur.
