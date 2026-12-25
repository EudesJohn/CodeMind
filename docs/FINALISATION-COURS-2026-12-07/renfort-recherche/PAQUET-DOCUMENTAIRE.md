# Quatre lacunes documentaires ciblées — systèmes et sciences

Remise du renfort documentaire, 7 décembre 2026. Statut : **propositions à relire par les auteurs**, sans intégration ni décision d'achèvement de cours.

Les onze matrices systèmes/sciences ont été lues : elles contiennent encore les champs initiaux, sans objectifs détaillés. Les corps et preuves déjà présents ont donc été examinés avant de choisir les lacunes. Les IDs `research-*` ci-dessous appartiennent à ce paquet et ne prétendent pas remplacer les IDs d'objectifs à établir par les auteurs.

| Cours / objectif du paquet | Leçons concernées | Lacune établie | Remise utile |
| --- | --- | --- | --- |
| physics / `research-physics-heat` | `physics-zero-temperature-transfert`, `physics-zero-chaleur-massique`, `physics-pro-8-1` | Volume 2 cité mais corps non acquis; convention du premier principe laissée à annoncer sans être enseignée dans le module professionnel | Deux sources historiques officielles lues par passages; textes précis P01/P02 et correction de collecte P07 |
| physics / `research-physics-electricity` | `physics-zero-courant-tension-resistance`, `physics-zero-loi-ohm`, `physics-pro-9-1` | Explications débutantes présentes; les sources du Volume 2 restent des liens, le manuel local ne couvre que le Volume 1 | Trois corps officiels consultés, locateurs exacts et P03/P07 |
| plc / `research-plc-codesys` | `plc-zero-environnement`, `plc-zero-front`, `plc-zero-temporisation`, `plc-pro-4-1`, `plc-pro-5-1` | Premiers pas CODESYS, manuel local Arduino PLC IDE; version et limites du simulateur insuffisamment raccordées | Contrats CODESYS Simulation, TON et R_TRIG, édition de Standard observée; P04/P05 |
| cybersecurity / `research-cyber-recovery` | `cybersecurity-zero-reprise`, `cybersecurity-pro-10-1` | NIST restait `link_only` après HTTP 406; contrôle de sauvegarde avant emploi et contrôle après restauration peu distingués | Quatre sous-catégories CSF 2.0 effectivement lues et P06 |

Les fichiers exploitables sont [sources.json](../../../evidence/quality-supervision-20261207/research/sources.json), [passages.json](../../../evidence/quality-supervision-20261207/research/passages.json), [gaps-and-deduplication.json](../../../evidence/quality-supervision-20261207/research/gaps-and-deduplication.json) et [proposals.json](../../../evidence/quality-supervision-20261207/research/proposals.json). Ce dernier donne les chemins réservés, SHA initiaux, sélecteurs de champs, anciens et nouveaux textes, justification, sources et vérifications restant à faire. Aucun de ces fichiers réservés n'a été modifié.

## Contrôle préalable des preuves déjà conservées

La recherche a porté sur les réservations des huit auteurs et du vérificateur dans `evidence/course-finish-20261207/`, sur les preuves `quality-execution-0.12` et `quality-review-0.12`, ainsi que sur les registres `tools/manuals/` et `docs/manuals/`. Recherche textuelle bornée aux formats et tailles indiqués dans `gaps-and-deduplication.json`; le gros index systèmes a été consulté séparément. `rg` n'étant pas disponible, le repli Python a été employé.

Résultats utiles :

- La collection XML Volume 2 existe déjà : 8 596 octets, SHA `d3cef6c94ec3905cfc7fb8341fdd4c620dad35984f51bf4298b7c8f8596479fb`. Elle est réutilisée, sans téléchargement supplémentaire.
- Son manifeste ne contient aucun des cinq corps de module sélectionnés. `physics-book` couvre explicitement le Volume 1; les Volumes 2 et 3 sont exclus de cet import historique.
- Les liens CODESYS sont dans les leçons et leurs inventaires. Le manuel `plc-manual` réellement embarqué concerne Arduino PLC IDE et ne prouve pas les menus, la simulation ou la bibliothèque CODESYS.
- `tools/manuals/cybersecurity_sources.json` conserve NIST `link_only`, `offline: false`, et l'échec PDF HTTP 406. Les corps WSTG existants n'ont pas été réacquis.
- Arduino et Solidity possèdent déjà des explications locales de variables, fonctions et bases C++/JavaScript. Ces notions n'ont pas été annoncées absentes sur la seule foi des anciens prérequis externes. Aucune acquisition chimie supplémentaire n'a été justifiée.

Cette recherche ne prétend pas couvrir tous les caches ni empêcher une acquisition concurrente ultérieure. Les SHA des éléments inspectés sont conservés dans la fiche de déduplication.

## 1. Physique — chaleur, énergie interne et convention de signe

Sources officielles : *University Physics Volume 2*, Samuel J. Ling, Jeff Sanny, William Moebs, OpenStax / Rice University, instantané du 2 décembre 2024 au commit `9364cbc32511afea3d4695e70a88687ffc1a3696`.

- [§1.4 Heat Transfer, Specific Heat, and Calorimetry — m58387](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58387/index.cnxml) : définition `fs-id1170902183417`, énergie d'état `fs-id1170903884019`, hypothèses de capacité thermique `fs-id1170904006751`, formule dans la note `fs-id1170904244740`.
- [§3.3 First Law of Thermodynamics — m58397](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58397/index.cnxml) : chaleur positive reçue dans `fs-id1172100560107`; travail positif fourni par le système dans `fs-id1172098797330`.

Les corps consultés définissent la chaleur comme un transfert dû à une différence de température et distinguent ce transfert de l'énergie interne. L'approximation de capacité thermique est donnée sans changement de phase ni travail, avec un coefficient dépendant du matériau et de sa phase. Le premier principe utilise la différence `Q - W` et précise le sens de chaque signe.

**Adaptation pédagogique proposée**, distincte du texte source : pour un système fermé, avec variations des énergies cinétique et potentielle négligées, choisir explicitement `ΔU = Q - W`, `Q > 0` reçu et `W > 0` fourni. Expliquer le `U` de l'énergie interne avant de l'utiliser, car `U` désignera ailleurs une tension. Définir `ΔT = T_finale - T_initiale`, la masse et les unités avant `Q = m × c × ΔT`.

P01/P02 rendent les signes observables : solide de 0,50 kg, `c = 900 J/(kg·K)` supposé constant, variation +10 K puis -10 K donnent respectivement +4 500 J et -4 500 J. Un bilan distinct `Q = +120 J`, `W = +30 J` donne +90 J; un travail reçu de 30 J donne `W = -30 J`, donc +150 J. Ce sont des résultats attendus calculables, sans expérience ni simulation revendiquée.

Les premiers pas thermiques existent déjà et ne sont pas à recréer. La valeur 900 est cohérente avec leur exemple d'aluminium. L'ancien exemple à 4180 donne correctement 8360 J; la proposition ne le présente pas comme une erreur scientifique et n'attribue pas 4180 à une table qui indique 4186 pour l'eau à 15 °C.

Limites : ces passages ne ferment pas les changements de phase, les capacités variables, les systèmes ouverts, les moteurs ou l'entropie. Les acquisitions des corps entiers sont distinctes d'une future intégration documentaire hors connexion.

## 2. Physique — courant, tension et modèle ohmique

Même ouvrage, mêmes auteurs, même commit historique et mêmes droits.

- [§9.1 Electrical Current — m58729](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58729/index.cnxml) : débit de charge `fs-id1170903024076`; note de définition et unité `fs-id1170903046329`; sens conventionnel dans les paragraphes `fs-id1170901641945` et `fs-id1170902940482`.
- [§7.2 Electric Potential and Potential Difference — m58430](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58430/index.cnxml) : tension entre deux points `fs-id1167584979364`; distinction tension/énergie `fs-id1167584822721`.
- [§9.4 Ohm's Law — m58732](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58732/index.cnxml) : caractère empirique et domaine ohmique `fs-id1170902129518`; relation `V = IR` dans `fs-id1170904225551`; composant non ohmique dans `fs-id1170902152787`.

**Adaptation de liaison aux leçons existantes** : avant une division, nommer charge, durée et énergie; relier `C/s` à l'ampère et `J/C` au volt. Une tension compare deux bornes. Annoncer le sens conventionnel du courant et le distinguer du déplacement des électrons dans un métal. Le rapport `U/I` sur un point avec `I ≠ 0` ne démontre pas une résistance constante sur plusieurs points. La relation ohmique exige un domaine de proportionnalité.

Les leçons `physics-zero-courant-tension-resistance` et `physics-zero-loi-ohm` enseignent déjà ces préliminaires, y compris les refus de division par zéro. P03 ajoute des locateurs correspondant aux corps réellement lus; il ne demande pas une nouvelle leçon identique. La convention positive choisie pour l'énergie reçue du composant reste distincte de la variation signée d'énergie potentielle d'une charge dans le manuel.

Limites : ces trois corps sélectionnés ne documentent pas complètement les bilans de Kirchhoff, la puissance électrique et les ondes réunis dans `physics-pro-9-1`. Aucun branchement électrique, appareil de mesure ou modèle numérique nouveau n'est éprouvé.

## 3. PLC — CODESYS, TON et R_TRIG

Les corps officiels consultés sont :

- [Testing in Simulation Mode](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_testing_in_simulation_mode.html), corps et étapes d'activation, connexion et déconnexion.
- [Command: Simulation](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_simulation.html), notamment le tableau des différences avec un automate physique : temps réel, architecture, bibliothèques externes et E/S.
- [TON (FB)](https://content.helpme-codesys.com/en/libs/Standard/Current/Timer/TON.html), déclaration et tableau `InOut` de `IN`, `PT`, `Q`, `ET`.
- [R_TRIG (FB)](https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html), déclaration et interface `CLK`/`Q`.
- [File and Project Information](https://content.helpme-codesys.com/en/libs/Standard/Current/info.html), édition de bibliothèque.

Les pages Essentials portent des dates de modification du 27 novembre 2026. `Standard/Current/info.html` donne `ProjectInformation.Version = 3.5.22.0`. Le même tableau contient aussi `FileHeader.version = 2.0.0.0` et `productProfile = CODESYS V3.5 SP16 Patch 3` : ces champs ne doivent pas être confondus avec la version de bibliothèque ni présentés comme une version installée effectivement testée.

**Adaptation factuelle proposée** : nommer CODESYS Development System 3.5, Structured Text, `PLC_PRG`, la tâche cyclique et la bibliothèque Standard dans l'environnement du parcours. Activer Simulation hors connexion après correction des erreurs de compilation, puis Login. Relever les versions réellement utilisées. Les variables internes représentent la maquette; les canaux d'E/S ne sont pas mis à jour et aucun télégramme de bus n'est envoyé en simulation. Les bibliothèques externes et le comportement temporel peuvent différer du contrôleur.

Pour TON, déclarer une instance, expliquer `IN`, la durée `PT`, la sortie `Q` et le temps écoulé `ET`, puis appeler l'instance à chaque passage. Un retour de `IN` à faux réinitialise le comptage; `Q` exige `IN` vrai et le délai atteint. Pour R_TRIG, expliquer la mémoire par instance, `CLK` et le front montant. Les premiers pas contiennent déjà ces notions : P04/P05 raccordent l'environnement et les références vérifiées.

Essais à laisser à l'auteur : deux fronts dans `FALSE, TRUE, TRUE, FALSE, TRUE`; attente TON interrompue avant `PT`, retour faux, puis nouvelle attente complète. Aucune installation, compilation ST ou simulation n'a été lancée ici.

**Droits** : aucune licence de redistribution intégrale CODESYS n'a été établie. Le paquet conserve quatre citations très courtes, des métadonnées, des liens et des adaptations factuelles originales. Il ne propose pas d'importer ces pages complètes ou leurs images. Le manuel Arduino PLC IDE déjà présent conserve sa propre édition et sa propre portée.

## 4. Cybersécurité — sauvegarde avant reprise et contrôle après reprise

Source officielle : National Institute of Standards and Technology (2024), *The NIST Cybersecurity Framework (CSF) 2.0*, NIST CSWP 29, 26 février 2024, [DOI 10.6028/NIST.CSWP.29](https://doi.org/10.6028/NIST.CSWP.29), [PDF officiel](https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf).

Le PDF a été reçu par HTTPS avec validation TLS et proxy configuré, en demandant `Accept: application/pdf`. Réponse du 7 décembre 2026 à 19:02:38 UTC : **1 518 858 octets, 32 pages, SHA-256 `3c31f46fee98cac0c4323453e5109291a213b4de7fef8c058af9bf67f717433c`**. Le corps complet n'est pas archivé dans le paquet. La couverture, le résumé et les passages de l'annexe A ci-dessous ont été effectivement consultés; une extraction automatique des pages ne vaut pas lecture intégrale du PDF.

| Locateur exact | Page imprimée / page PDF | Sens du passage lu |
| --- | --- | --- |
| `PR.DS-11` | 20 / 25 | Créer, protéger, maintenir et tester les sauvegardes |
| `RS.AN-06` | 22 / 27 | Enregistrer les actions d'investigation et préserver l'intégrité et la provenance des enregistrements |
| `RC.RP-03` | 23 / 28 | Vérifier l'intégrité des sauvegardes et actifs de restauration avant emploi |
| `RC.RP-05` | 23 / 28 | Vérifier les actifs restaurés, rétablir systèmes/services et confirmer le fonctionnement normal |

**Adaptation pédagogique proposée** : conserver deux décisions séparées dans le dossier de laboratoire. D'abord déterminer si la sauvegarde peut être utilisée, puis vérifier le contenu, les droits et le service après restauration. Une trace datée doit identifier les actions et leur origine. L'exercice débutant de copie `note.html` reste une première manipulation valide pour sa portée; il ne devient pas un test de restauration de serveur par la présence d'une citation NIST.

P06 propose le texte exact pour `cybersecurity-pro-10-1` et les sous-catégories à raccorder. Un futur essai de sauvegarde altérée refusée, puis de copie valide restaurée dans un emplacement de travail distinct, est une adaptation de laboratoire à éprouver par l'auteur. Le CSF décrit des résultats attendus et ne prescrit ni cette procédure ni un algorithme de hachage.

Droits : la [politique NIST Technical Series](https://www.nist.gov/open/license#techpubs) a été lue. Elle distingue les œuvres d'employés NIST et les contributions de tiers, accorde les droits mondiaux de réimpression et d'adaptation dans la mesure des droits NIST et demande l'attribution. Mention à conserver avec les citations : **Republished courtesy of the National Institute of Standards and Technology.** Les textes français sont identifiés comme adaptations du 7 décembre 2026, sans approbation NIST. Aucune licence Creative Commons n'est inventée.

## Défaut de sélection de la collecte physique et correction exacte

Dans `sciences-security/collect_sources.py`, la sélection cherche `title = ''.join(node.itertext()).strip()` pour chaque module du sommaire. Or les éléments sont par exemple `<col:module document="m58387"/>` : ils n'ont pas de titre enfant ni de texte. La sélection reste donc vide malgré le téléchargement réussi du sommaire.

P07 fournit un remplacement borné par la table de cinq IDs contrôlés, avec vérification de leur présence dans le sommaire déjà acquis. La correction concerne le fichier réservé de l'auteur; elle est seulement proposée ici. Les autres objectifs de sa liste initiale — mécanismes thermiques, Kirchhoff, moteurs et entropie — restent ouverts tant que les corps correspondants ne sont pas consultés. Ce paquet ne réduit pas le périmètre demandé.

## Conservation, vérifications et suite pour les propriétaires

Toutes les écritures de cette mission sont de nouveaux fichiers sous `evidence/quality-supervision-20261207/research/` et le présent dossier. Les octets conservés sont ceux des passages sélectionnés dans `passages.json`; les réponses complètes ont été reçues et hachées en mémoire, sans archivage intégral. `bodySha256` et `bodyBytes` ne désignent donc ni une copie locale intégrale ni une empreinte d'extrait. Les huit paragraphes OpenStax retenus portent leur propre longueur UTF-8 et leur SHA.

Le script [probe_official_sources.py](../../../evidence/quality-supervision-20261207/research/probe_official_sources.py), créé via patch, ne modifie aucun fichier de travail. Il utilise le mécanisme réseau existant, des domaines HTTPS explicites, des limites de 256 Kio par page et 2 Mio pour le PDF. L'exécution documentée a obtenu onze sources, sans erreur d'acquisition. Les trois recherches web initiales HTTP 402, l'URL FAQ NIST 404 et les autres échecs de repli restent distincts des consultations réussies.

Les propriétaires peuvent lier les passages aux objectifs de leurs matrices, relire les propositions sur les SHA courants et réaliser les essais proposés. Le coordinateur possède les modifications de fondations et de registres partagés. La documentation et ses lectures restent distinctes de l'explication, de la pratique, de l'exécution, de l'intégration hors connexion et de l'acceptation indépendante. **Aucun cours n'est déclaré terminé par cette remise.**
