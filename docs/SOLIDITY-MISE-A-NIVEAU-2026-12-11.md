# Solidity — évolution et dépendances, 11 décembre 2026

Le candidat remplace uniquement le `ProfessionalModule` Solidity 9, « Évolution et dépendances », qui produit la leçon `solidity-pro-9-1`. Il apporte un laboratoire complet sur proxy, `delegatecall`, disposition des slots, initialisation et autorité avant les exercices de mise à niveau. **Tout le travail est en staging ; l’auteur n’écrit pas dans `app`. L’intégration et la contre-revue appartiennent au parent.**

Le [bloc candidat exact](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/module-9.candidate.dart.txt) contient un fichier Solidity complet, huit sections explicatives, deux questions corrigées et une consigne réalisable dans une VM locale. Le [laboratoire exécutable](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/UpgradeLab.sol) est sous MIT et ne dépend d’aucun import Solidity externe. **Ce proxy est éducatif et ne doit jamais être déployé tel quel en production.**

## Intégration bornée

Le [descripteur de remplacement](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/replacement.json) lie l’ancien bloc, le nouveau bloc et une copie de référence du fichier source. Le [reçu de préimage](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/preimage.json) conserve les bornes en octets et les lignes au moment de la capture. Les lignes peuvent changer pendant les travaux parallèles ; le hash du bloc est le critère d’intégration.

| Objet | SHA-256 |
| --- | --- |
| `professional_systems.dart` à la capture du 2026-12-11T05:22:27Z | `858fbb73231f04d832af2ed7bcdef3f2245f4f709ef159a3145aafecbdf9687a` |
| Ancien bloc Solidity 9, 654 octets | `2b1e28b24682750f51af24184973b9beaa1404ad9f84e8500857cae077a6e378` |
| Nouveau bloc Solidity 9, 15 681 octets | `6eafb8449d6c8414fc1b0dc3ee1cc4350c2def30bcd4fe2688e434f60f9be30b` |
| `UpgradeLab.sol`, identique au code embarqué | `235f837466bd6655b9ef18edfd4bcf1bb2577c7712d7f50462c58e165b2b7cc2` |

L’intégrateur recherche **une seule occurrence exacte** de `module-9.before.dart.txt` dans la source actuelle, vérifie son SHA puis lui substitue `module-9.candidate.dart.txt`. Il conserve le préfixe et le suffixe actuels. La copie `professional_systems.candidate.dart` sert exclusivement à la comparaison : ne pas écraser avec elle les changements concurrents du fichier entier. Si l’ancien bloc diffère, rapprocher les modifications avant l’intégration. Aucun ZIP, index ou fichier partagé n’est à modifier pour ce lot.

## Ce que démontre le laboratoire

Le bytecode de chaque contrat déployé reste identique pendant les upgrades. Le proxy change seulement le pointeur qu’il conserve au slot ERC-1967 `0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc`, soit `uint256(keccak256("eip1967.proxy.implementation")) - 1`. Son `admin` est immutable, inscrit dans le bytecode, et ne prend aucun slot ordinaire de la logique.

`delegatecall` exécute le code cible dans le stockage et à l’adresse du proxy ; son solde est aussi celui du proxy. Il conserve les `msg.sender` et `msg.value` reçus par celui-ci. Quand B appelle le proxy, la logique observe B ; quand un autre contrat appelle le proxy, elle observe cet intermédiaire. Cela ne signifie pas que `msg.sender` remonte à l’EOA de `tx.origin`. Un appel direct à V1 s’exécute dans le contexte distinct de V1.

| Champ logique | V1 et V2 | Variante incompatible |
| --- | --- | --- |
| `left` | slot 0 | slot 1 |
| `right` | slot 1 | slot 0 |
| `owner` | slot 2, offset 0, 20 octets | même emplacement |
| `initialized` | slot 2, offset 20, 1 octet | même emplacement |
| `bonus` | absent en V1 ; slot 3 en V2 | aucun lecteur |

Les dispositions sont issues de la véritable sortie `storageLayout` de solc. Les deux champs de contrôle sont compactés dans un même mot de 32 octets. L’upgrade vers la variante incompatible ne déplace aucun mot : le nouveau code en change l’interprétation.

Le constructeur de V1 verrouille l’initialisation de l’implémentation directe. Le proxy neuf commence avec ses propres slots vides ; son constructeur installe V1 puis appelle `initialize` par délégation dans **la même transaction de création**. L’échec de cette initialisation annule la création entière. Une seconde initialisation est refusée, y compris après passage à V2. Le constructeur de V2 ne s’exécute pas dans le proxy à l’upgrade ; le nouveau champ commence à zéro. Ce laboratoire utilise ensuite un setter métier autorisé pour `bonus`, sans prétendre implémenter une migration générale.

L’administrateur A peut changer le code délégué ; le propriétaire B peut changer les données métier. `upgradeTo` refuse les autres appelants avant de toucher au pointeur. Il refuse aussi une adresse sans code et le proxy lui-même. Ces vérifications ne disent rien de la compatibilité ou de l’honnêteté du nouveau code : le test installe délibérément une disposition incompatible pour l’observer.

## Exécution et résultats conservés

Le [reçu détaillé](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/runs/attempt-01/receipt.json) provient de **solc `0.8.30+commit.73712a01.Emscripten.clang`**, optimiseur désactivé, `viaIR: false`, cible et VM **Cancun**. Node est `v26.13.1`, EthereumJS VM/EVM et les autres composants EthereumJS utilisés sont tous `10.1.3`, ethers est `6.16.0`. La [commande EVM](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/commands/evm-attempt-01.json) conserve les heures, l’exécutable, les arguments, le code de sortie **0**, stdout et stderr. La compilation produit **quatre contrats, zéro erreur et zéro avertissement** ; stderr est vide.

**21 transactions signées exécutées, dont 11 réussites et 10 reverts attendus ; 103 assertions réussies, zéro échec.** Les transactions valident soldes et nonces et conservent reçus, données de retour, journaux et traces des appels. Un garde réseau installé dans le processus d’exécution observe zéro tentative. Les 106 instructions `DELEGATECALL` relevées incluent les lectures locales avec checkpoint et les transactions ; ce nombre ne désigne pas 106 transactions. Les clés sont déterministes et réservées à cette VM en mémoire, sans fonds externe.

| Cas réellement exercé | Observation |
| --- | --- |
| Création avec propriétaire nul | `ZERO_OWNER`, création annulée, aucun bytecode proxy conservé |
| Initialisation de création du proxy | `11`, `22`, propriétaire B, `initialized = true` |
| Initialisation répétée via proxy ou directe | `ALREADY_INITIALIZED`, même payload d’erreur, valeurs conservées |
| Upgrade par B ou par un tiers | `ADMIN_ONLY`, slots, rôles, solde et bytecode du proxy inchangés |
| A tente une mutation métier | `OWNER_ONLY` |
| Cible sans code ou égale au proxy | `BAD_TARGET`, état conservé |
| Contexte d’un appel de B via proxy | adresse du proxy et `msg.sender = B` |
| Contexte d’un appel direct à V1 | adresse de V1 ; `left = 0`, `right = 0`, propriétaire nul, initialisation verrouillée |
| `writeThenRevert` après écriture provisoire de 999 | `LAB_REVERT` identique dans la trace interne et le reçu externe ; valeur précédente retrouvée |
| Passage V1 → V2 après valeurs `31`, `47` | valeurs et rôles conservés ; nouveau champ `bonus = 0`, puis 5 après setter par B |
| Passage à `CounterBadLayout` | `left = 47`, `right = 31`, aucun mot de stockage déplacé |
| Retour V2 après observation sans écriture incompatible | `31`, `47`, `bonus = 5` |
| Nouveau proxy à `3`, `4` | adresse et état distincts ; aucune migration automatique |

Les snapshots de refus comparent tous les champs de ce laboratoire, ses quatre slots logiques, le slot de routage, le solde du proxy et son bytecode. Ils ne prétendent pas que l’état global de la chaîne est inchangé : l’expéditeur consomme du gas et son nonce augmente même en cas de revert.

Une seconde preuve utilise directement l’exécutable **Dart 3.10.3** déjà présent dans le SDK local, avec trois modèles minimaux de la même signature que ceux du catalogue. Elle exécute le bloc candidat, compare son contenu à `lesson.json` et vérifie que le code embarqué est exactement celui compilé. Le [reçu Dart](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/dart-command-receipts.json) et la [commande enveloppante](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/commands/dart-candidate.json) enregistrent le code **0**. Aucun lancement Flutter, pub, Gradle ou appareil. Cette vérification ne constitue pas une validation de l’application complète.

## Réutilisation et reproduction

Le [reçu de réutilisation](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/runtime-reuse.json) lie la classe `LocalEVM` inchangée du harness `evidence/course-quality-20261210/solidity/evm-bench.cjs`. Seuls les liens de source, les exports et le répertoire d’écriture sont adaptés dans une copie en staging ; les anciennes campagnes ne sont pas relancées ni écrites. Les reçus antérieurs `receipt-final.json` et `forced-ether-receipt.json` sont lus et liés par SHA.

Le tooling existant est celui de `coddy-solidity-20261210-forced-cancun` dans `%LOCALAPPDATA%\Temp\opencode`. Sa provenance npm antérieure et le lock vérifié sont conservés par référence ; les **4 135 fichiers** répertoriés sont revérifiés par SHA-256 avant le travail, sans installation de paquet. Les versions et licences sont dans [tooling-reuse.json](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/tooling-reuse.json).

Depuis le dossier de staging, une contre-revue peut créer une **nouvelle** campagne avec ces commandes PowerShell ; les noms doivent être inédits pour conserver les preuves précédentes :

```powershell
node run-command.cjs evm-review upgrade-bench.cjs review-01
node run-command.cjs verify-review verify-delivery.cjs review-01 evm-review receipt-review.json
```

La première commande charge le tooling déjà présent via `tooling-location.json`, compile puis exécute la VM en mémoire. Elle ne télécharge rien et n’ouvre aucun RPC. Ne relance pas `prepare.cjs` par-dessus le staging existant : son refus protège la préimage et les reçus de consultation. Le module explique aussi une procédure manuelle dans Remix VM ; l’exécution attestée ici est celle d’EthereumJS, pas une session de l’interface Remix.

## Sources réellement consultées et licences

Les [six reçus HTTP](../evidence/course-completion-20261211/languages-systems-solidity-upgrade/official-source-receipts.json) du **11 décembre 2026** enregistrent réponses 200, URL finales, versions, heures, taille et SHA-256 des copies conservées. Les pages ont également été lues pour rédiger l’explication.

- [Solidity 0.8.30, Delegatecall and Libraries](https://docs.soliditylang.org/en/v0.8.30/introduction-to-smart-contracts.html#delegatecall-and-libraries) : code cible, adresse, stockage, solde, `msg.sender` et `msg.value`.
- [Solidity 0.8.30, Layout of State Variables in Storage](https://docs.soliditylang.org/en/v0.8.30/internals/layout_in_storage.html) : slots, packing, héritage et sortie `storageLayout`.
- [Solidity 0.8.30, Creating Contracts et immutables](https://docs.soliditylang.org/en/v0.8.30/contracts.html#creating-contracts) : constructeur exécuté à la création, code de création distinct du runtime, immutables inscrits dans le code.
- [ERC-1967, Final, créé le 24 avril 2019](https://eips.ethereum.org/EIPS/eip-1967) : slot du pointeur, événement de mise à niveau, collisions de sélecteurs et limites du stockage délégué ; **CC0-1.0**, auteurs Santiago Palladino, Francisco Giordano et Hadrien Croubois.
- [README du tag Solidity v0.8.30](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/README.md) et [LICENSE.txt](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/LICENSE.txt) : **GPL-3.0 du dépôt Solidity**, sans licence documentaire distincte relevée dans ces fichiers ; les exemples des pages gardent leur SPDX propre. Le cours reformule les faits, sans reprendre le code d’un exemple du manuel.

`UpgradeLab.sol`, le rédacteur de candidat et le nouveau banc de tests portent SPDX MIT. Le runner copié du projet conserve son origine et n’est pas relicencié. Dans les `package.json` utilisés, EthereumJS VM, EVM, block, tx, util et statemanager 10.1.3 déclarent **MPL-2.0** ; common 10.1.3 et ethers 6.16.0 déclarent MIT. solc-js 0.8.30 déclare MIT pour son paquet, distinct de la licence GPL-3.0 du projet Solidity et de ses sources. Le fichier de provenance conserve ces licences constatées. Le choix pédagogique de 0.8.30 est une version reproductible, sans affirmation qu’il s’agisse de la dernière version recommandée pour un système de production.

## Limites de la preuve

L’administration est fixe, sans transfert de rôle, multisignature ni délai. Le proxy expose des méthodes publiques dont les sélecteurs peuvent masquer ceux d’une implémentation ; ce n’est ni une implémentation transparente ni UUPS de production. Le contrôle `code.length` ne valide pas la cible. Une logique déléguée malveillante peut écrire explicitement dans le slot ERC-1967 ou modifier tout autre état du proxy. Ce slot évite les collisions avec les champs ordinaires de cet exemple ; il n’est pas une barrière de sécurité contre l’assembly ou une disposition personnalisée.

Le retour V2 après la variante incompatible n’est vérifié qu’en l’absence d’écriture sous celle-ci. Un vrai changement de schéma exige migration, versionnement d’initialisation, atomicité, permissions et invariants ; aucun mécanisme général de migration n’est fourni ici. Les tests sont déterministes, sans fuzzing, audit ni démonstration formelle. Aucune sûreté financière, aucun comportement de réseau public, aucun déploiement de production ni complétude du cours Solidity n’est affirmé. La contre-revue indépendante et l’intégration du seul bloc restent à effectuer par le parent.
