# Remise ciblée à l'auteur systèmes

7 décembre 2026 — destinataire : `ses_353c96c9a17242b29e9861b2bc0ca386`. Le [paquet initial](PAQUET-DOCUMENTAIRE.md) couvre déjà la simulation CODESYS et les sciences. Ce complément ajoute deux objectifs documentaires et les locateurs de réemploi Arduino/Solidity demandés pendant la mission. Aucun téléchargement des références Arduino ou Solidity déjà locales n'a été effectué.

Les données exploitables sont dans [systems-supplement.json](../../../evidence/quality-supervision-20261207/research/systems-supplement.json) : URL exactes, dates UTC, octets/SHA des quatre nouvelles réponses, éditions, locateurs, limites de droits, chemins et SHA des parties locales, IDs et SHA des dix-sept sections réutilisées.

P04/P05 ont été recalées après la reprise de l'auteur sur le SHA `babcbeb48451a492f480704faf588bb83f0fd9b7001107e894a4e9fdae32e22e` de `professional_systems.dart`. Le bloc PLC a été relu à partir de sa ligne 796 : les champs ciblés sont encore identiques. Le premier contrôle sur l'ancien SHA avait donc correctement signalé une proposition à recaler, sans défaut des sources documentaires. Recontrôler les champs à l'application puisque l'auteur poursuit ses modifications.

## ABI x86-64 System V et syscall Linux

Objectif proposé `research-assembly-abi`, leçons `assembly-pro-5-1` et `assembly-pro-7-1`. Les preuves d'auteur contenaient des liens psABI; les corps NASM consultés ne remplacent pas le supplément d'ABI. La recherche préalable n'a retrouvé aucun corps TeX correspondant dans les corpus inspectés.

Source : *System V Application Binary Interface — AMD64 Architecture Processor Supplement (With LP64 and ILP32 Programming Models)*, édition source au commit `e1ce098331da5dbd66e1ffc74162380bcc213236`, commit daté du 12 mars 2025. Les trois fichiers officiels consultés sont :

- [low-level-sys-info.tex](https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/e1ce098331da5dbd66e1ffc74162380bcc213236/x86-64-ABI/low-level-sys-info.tex), paragraphes registres/pile/paramètres : lignes 457-465, 517-541, 717-723 et tableau 747-756. Reçu le 7 décembre à 19:20:47 UTC, 105 138 octets, SHA `2d42f2ab76b99a3b8456e6bc07e18314e85991119f72db90ca1175328e27b705`.
- [kernel.tex](https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/e1ce098331da5dbd66e1ffc74162380bcc213236/x86-64-ABI/kernel.tex), fichier entier de 67 lignes, surtout Calling Conventions 23-46. Même consultation à 19:20:47 UTC, 2 740 octets, SHA `f4756c5f1103de96e0f91fc663d7f089b06789d9a8d796ec0b3e5097f368f1c7`.
- [abi.tex](https://gitlab.com/x86-psABIs/x86-64-ABI/-/raw/e1ce098331da5dbd66e1ffc74162380bcc213236/x86-64-ABI/abi.tex), titre, éditeurs et notice de droits. 4 899 octets, SHA `b99c6a8bb93ce39ec8c27aca67ee524a5b8eef9afec47fe5b245d96a5176eeac`.

**Adaptation pour les leçons** :

| Contrat | Fonction utilisateur System V AMD64 | Linux `syscall` x86-64 |
| --- | --- | --- |
| Arguments entiers simples | `rdi, rsi, rdx, rcx, r8, r9` | `rdi, rsi, rdx, r10, r8, r9` |
| Numéro d'opération | Cible de `call` | Numéro dans `rax` |
| Registres à préserver par une fonction ordinaire | `rbx`, `rbp`, `r12` à `r15`, avec `rsp` rétabli | L'instruction détruit `rcx` et `r11`, résultat dans `rax` |
| Pile | Cas ordinaire : `rsp` multiple de 16 juste avant `call`, donc `rsp + 8` multiple de 16 à l'entrée | Jusqu'à six arguments; aucun argument directement sur la pile |
| Erreur | Contrat de la fonction ou du wrapper libc | Retour brut `rax` dans `[-4095, -1]` : `-errno` |

La table simplifie les arguments entiers simples LP64, pas les agrégats ou les flottants. Expliquer les registres et la pile avant le harnais C. La précision introduite par le commit est utile : les bits excédentaires hors de la représentation du type INTEGER sont non spécifiés. Une entrée `int` ne garantit donc pas une extension correcte de ses 64 bits; utiliser la largeur du type ou étendre explicitement si le calcul le demande.

La red zone de 128 octets concerne le code utilisateur et les temporaires non conservés au travers d'autres appels. L'annexe Linux, explicitement informative, distingue les règles internes du noyau. Aucun de ces contrats n'est celui du compilateur Windows x64 par défaut ou d'ARM. Aucune exécution assembleur nouvelle n'est revendiquée.

**Droits** : `abi.tex` indique CC BY 4.0 pour les changements Intel, sans établir cette licence pour tout le corpus. Cette remise conserve des liens et adaptations factuelles; elle ne propose pas l'import intégral des sources ou d'un PDF. Le commit constitue l'édition vérifiable : la macro de numéro de version définie ailleurs n'a pas été résolue.

## Arduino Uno R3 / AVR et atomicité

Objectif proposé `research-arduino-avr-atomic`, lié à `arduino-pro-3-1`, `arduino-pro-5-1`, `arduino-pro-6-1` et `arduino-pro-8-1`.

Les corps suivants sont **déjà locaux**, lus dans cette mission, sans acquisition supplémentaire :

| Besoin | ID documentaire exact | Partie sous `app/assets/manuals/parts/` |
| --- | --- | --- |
| `int` sur Uno/ATmega 16 bits | `arduino-manual-0c6f6788cc4929e512ec` | `arduino-manual-2f2ebca186b40c88d82f.json` |
| `millis` type et retour à zéro | `arduino-manual-ee03d451956da0fbff96`, `arduino-manual-4f05e9ec071689af1e4b`, `arduino-manual-b15a2318abaa283eb666` | `arduino-manual-8b5beaa79ac287ffe0ce.json` |
| ADC Uno R3 10 bits, référence et pas | `arduino-manual-d7fe2b37ae6578eab150` | `arduino-manual-3185a58559497d867f1b.json` |
| PWM broches/fréquences, plage 0–255 | `arduino-manual-17f4e75ebae0dc0a674f`, `arduino-manual-fd9117cafa4cc7a11e25` | même partie analogique |
| `volatile` multi-octets | `arduino-manual-9691728a6586a6b4affa` | `arduino-manual-7da938c6f28205e1e54e.json` |
| ISR : durée, `millis`, `delay` | `arduino-manual-6d10a6e13fbf2385f4bb` | `arduino-manual-d563b46289d700d97cc3.json` |

Édition : Arduino `reference-en`, commit `b367b025a1eba4c78ec9ebe0f5766349f6d11c1c`, référence historique du 11 avril 2025, capturée le 6 décembre 2026 à 21:56:37 UTC. Licence déclarée CC BY-SA 3.0; notices et crédits d'origine à conserver. Les URL exactes et tous les SHA sont dans le JSON du complément, sans recopier ces corps déjà embarqués.

Le nouveau passage manquant est le **contrat détaillé de restauration de l'état d'interruption**, qui précise l'exemple Arduino existant. Source officielle : [avr-libc 2.3.0, util/atomic.h](https://raw.githubusercontent.com/avrdudes/avr-libc/befdbf15a46bb91241a9462bc17f3ad6ae16cc43/include/util/atomic.h), tag `avr-libc-2_3_0-release`, commit `befdbf15a46bb91241a9462bc17f3ad6ae16cc43`. Reçu le 7 décembre à 19:20:47 UTC, 10 363 octets, SHA `f53dbac92ea7075e3ce3ece200513ef057380d983e05ef994f1a746666d73f83`.

Passages effectivement lus : lignes 100-104 (`volatile` n'assure pas l'atomicité), 132-142 (contre-exemple de lecture interrompue pendant le passage de 0x100 à 0xFF), 181-185 (état d'interruption inconnu), 230-245 (`ATOMIC_RESTORESTATE`). La [page de manuel](https://avrdudes.github.io/avr-libc/avr-libc-user-manual/group__util__atomic.html) montre aussi ce contrat et s'identifie AVR-LibC 2.3.0; le reçu instrumenté porte sur l'en-tête figé.

**Adaptation proposée** : copier une variable partagée dans une section courte `ATOMIC_BLOCK(ATOMIC_RESTORESTATE)`, puis traiter ou afficher la copie après le bloc. Déclarer cette copie avant le bloc pour qu'elle reste dans la portée voulue. L'ancien état de SREG est restauré, plutôt que de toujours réactiver les interruptions. Le bloc peut comporter plusieurs instructions : ne pas reprendre comme explication la phrase locale « Atomic operations are single MCU operations ».

La référence ADC distingue le pas idéal `Vref/1024` du recalage d'extrémités `brut × Vref/1023`; annoncer le modèle de calcul. La soustraction unsigned pour `millis` ne retrouve pas une durée réelle contenant plusieurs tours complets. Les largeurs, capacités, broches et timers cités concernent Uno R3/AVR et ne se généralisent pas aux Uno R4/SAMD. Le cœur et les outils installés restent à relever et tester.

Droits de l'en-tête : BSD à trois clauses, copyright 2007 Dean Camera, notice et trois conditions lues lignes 1-29. Conserver la notice entière en cas de reproduction du code de la bibliothèque. Les explications de cette remise sont des adaptations factuelles et ne recopient pas ce code. Aucune compilation AVR ou mesure matérielle effectuée.

## Solidity 0.8.30 — réemploi intégral des preuves locales utiles

Tous les besoins demandés ont des corps locaux dans `solidity-manual`; aucun nouveau téléchargement. Édition 0.8.30, révision `73712a01b2de56d9ad91e3b6936f85c90cb7de36`, capture du 6 décembre 2026 à 21:40:12 UTC, licence déclarée GPL-3.0. Les paragraphes suivants ont été lus; le JSON donne les SHA des parties et des textes exacts.

| Besoin | ID documentaire | Partie sous `app/assets/manuals/parts/` |
| --- | --- | --- |
| Transactions | `solidity-manual-ae090aacabbd46205773` | `solidity-manual-2111ffe238514736df8f.json` |
| Gas | `solidity-manual-454986fa6157167f790a` | même partie |
| Unités wei/gwei/ether | `solidity-manual-0dde560063fb771c54d6` | `solidity-manual-563abc566075acfdfeda.json` |
| Fonctions `abi.encode/decode/encodeCall` | `solidity-manual-655b59b990881f76c915` | même partie |
| Sélecteur et arguments ABI | `solidity-manual-ed502103a0d3249aad23`, `solidity-manual-76d2cb088fea8d196771` | `solidity-manual-4c3ae668349c656117a0.json` |
| Appels externes | `solidity-manual-ce05a423b9ee33a623f1` | `solidity-manual-563abc566075acfdfeda.json` |
| Réentrance et Checks-Effects-Interactions | `solidity-manual-ac0dc41be69b9c29895a` | `solidity-manual-4c3ae668349c656117a0.json` |

Points à enseigner dans l'ordre : données et unités, transaction et état, ABI et arguments, appel externe/transfert de contrôle, puis invariants et réentrance. Un appel contrat-vers-contrat est un message dans la transaction et non une nouvelle transaction signée. L'atomicité de la transaction n'empêche pas un rappel pendant un appel externe. Les exemples documentaires historiques `send`/`transfer` doivent rester contextualisés; leur présence ne constitue pas une validation du projet de réservation. Fixer le compilateur réellement testé, sans confondre `pragma ^0.8.24` et une campagne explicitement exécutée en 0.8.30.

## Simulation ST déjà remise

Les cinq reçus CODESYS sont dans [sources.json](../../../evidence/quality-supervision-20261207/research/sources.json), les quatre citations courtes dans [passages.json](../../../evidence/quality-supervision-20261207/research/passages.json), et les adaptations P04/P05 dans [proposals.json](../../../evidence/quality-supervision-20261207/research/proposals.json). Voir la section PLC du paquet initial pour l'édition `Standard 3.5.22.0`, le mode Simulation, l'absence de mise à jour des canaux d'E/S, et les procédures TON/R_TRIG. Les droits d'import intégral CODESYS ne sont pas établis et aucun simulateur n'a été installé ou exécuté.

Les quinze nouvelles réponses officielles de l'ensemble du renfort ont des URL, dates, octets et SHA. Leurs corps complets n'ont pas été archivés : les passages sélectionnés et les adaptations constituent le paquet conservé. Aucun manuel entier supplémentaire n'a été acquis, aucun fichier des auteurs n'a été modifié, aucun statut de cours n'a été fermé.
