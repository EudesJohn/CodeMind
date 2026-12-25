# Audit indépendant des cours — 10 décembre 2026

Le relevé du **10 décembre à 19:45:23 UTC** confirme **55 cours en travail, ASP.NET Core bloqué et zéro cours accepté sur 56**. Trois corrections locales sont proposées ci-dessous. La production n’a pas été modifiée par cet audit.

Le contrôle administratif couvre les 56 matrices auteurs et les 56 décisions indépendantes. La relecture pédagogique est partielle, centrée sur les préalables Power BI et une validation JSON Dart. Après clarification de la coordination parallèle, la lecture fine des systèmes et du matériel est exclue ; les quatre consignes backend restent confiées à l’agent d’intégration du parent. Aucune revue exhaustive des 6 795 leçons, exécution Flutter, commande pub/Gradle ou validation Android n’est revendiquée.

## Trois corrections concrètes

| ID | Priorité | Leçons | Défaut vérifiable | Correction bornée | Propriétaire historique |
| --- | --- | --- | --- | --- | --- |
| AUD-01 | P2 | `power-bi-pro-3-1`, `power-bi-pro-5-1` | La consigne de relations emploie `DimDate` avant sa création et son explication. | Préparer la table de dates avant les relations, avec la bonne action Desktop. | data-ai, `ses_669d83c2b893325ab3cb4568bc70c2c8` |
| AUD-02 | P2 | `dart-pro-6-1` | Le texte annonce un contrôle des types de `version` et `centimes`, mais `version: 1.0` passe. | Employer un motif de variable typée pour la version et expliquer sa différence avec le motif constant. | mobile-games, `ses_da88dc751ffeBDduB5y7OeWO79` |
| AUD-03 | P2 | `power-bi-pro-9-1` | Un rapprochement SQL est demandé sans environnement ni préparation SQL pour le jeu Power BI. | Ajouter un petit atelier SQL autonome de contrôle sur les trois ventes, en conservant l’exercice de performance. | data-ai, `ses_669d83c2b893325ab3cb4568bc70c2c8` |

Ces propriétaires sont ceux d’`assignments.json`, pas une nouvelle réservation d’écriture. Les deux premiers constats ont été signalés au parent dès leur vérification.

### AUD-01 — Créer DimDate avant d’en demander les relations

**Sources actuelles :** [professional_data.dart:465](../app/lib/data/curricula/professional_data.dart#L465), préparation différée [ligne 478](../app/lib/data/curricula/professional_data.dart#L478), environnement des mesures [ligne 437](../app/lib/data/curricula/professional_data.dart#L437).

Le module 3 demande les relations `DimDate[Date] → FaitReservation[Date]` et `DimDate[Date] → FaitOffre[Date]`, puis « Construis le modèle ». Le module 1 indique lui-même que DimDate sera expliquée dans « Ratios et temps », module 5. Les dix premiers pas Power BI et les deux ajouts de consolidation ne fournissent pas une création antérieure. L’inventaire intégré place bien le module 3 avant le 5 : le défaut n’est pas seulement l’ordre du fichier.

Préparation proposée au début du module 3 : **Modélisation → Nouvelle table**, puis `DimDate = CALENDAR(DATE(2026,1,1), DATE(2026,12,31))`. Expliquer les bornes incluses, les 365 dates de 2026, l’unicité et le type Date ; marquer la table sur sa colonne Date pour le calcul classique `TOTALYTD` utilisé ensuite. Créer les deux relations seulement après ce contrôle. Le module 5 peut alors réutiliser cette table pour les mesures sans demander de la recréer. La distinction **Nouvelle table / Nouvelle mesure** doit être explicite, puisque l’environnement actuel donne uniquement le mode de saisie des mesures.

**Vérification attendue :** depuis un nouveau `reservations.pbix`, retrouver 365 dates, deux relations actives de dimension vers faits, revenu 25 au 1er janvier et 5 au 2 ; vérifier ensuite le cumul 25 puis 30. Aucun résultat Desktop/DAX n’a été exécuté pendant cet audit.

**Référence consultée :** [Microsoft Learn — Design guidance for date tables](https://learn.microsoft.com/en-us/power-bi/guidance/model-date-tables), sections « Generate with DAX » et exigences de la table de dates : `CALENDAR` crée une table calculée, distincte d’une mesure. Ce préalable applique aussi la directive locale [EXIGENCE-PEDAGOGIQUE.md:15](EXIGENCE-PEDAGOGIQUE.md#L15).

### AUD-02 — Le motif constant ne vérifie pas le type de version

**Sources actuelles :** [professional_mobile.dart:502](../app/lib/data/curricula/professional_mobile.dart#L502), parseur [ligne 506](../app/lib/data/curricula/professional_mobile.dart#L506), explication de consolidation [ligne 1608](../app/lib/data/curricula/professional_mobile.dart#L1608).

Le texte affirme : « Un motif de Map vérifie ici la présence et les types des champs version et centimes ». Le code utilise `{'version': 1, 'centimes': int montant}`. Or le motif constant `1` compare par égalité : un JSON dont la version est `1.0` est décodé en `double`, puis accepté. Le motif `int montant`, lui, refuse bien `centimes: 0.0`. Cette asymétrie enseigne une garantie de typage que l’exemple n’établit pas.

Le parseur exact a été recopié dans [probe_dart_version.dart](../evidence/course-completion-20261210/audit/probe_dart_version.dart), puis sa présence textuelle dans la source a été vérifiée. L’exécution directe avec **Dart 3.10.3 / Windows x64**, sans Flutter ni pub, a produit :

| Entrée | Exemple actuel | Candidat avec version typée |
| --- | --- | --- |
| `{"version":1,"centimes":0}` | accepte 0 | accepte 0 |
| `{"version":1.0,"centimes":0}` | accepte 0, version décodée `double` | refuse |
| `{"version":true,"centimes":0}` | refuse | refuse |
| `{"version":2,"centimes":0}` | refuse | refuse |
| `{"version":1,"centimes":0.0}` | refuse | refuse |
| `{"version":1,"centimes":-1}` | refuse | refuse |

Correction proposée pour respecter le contrôle de type annoncé : `{'version': int version, 'centimes': int montant} when version == 1 && montant >= 0`. Ajouter le cas `version: 1.0` à la consigne et expliquer la différence entre motif constant et motif de variable typée. Si l’acceptation de toute valeur numérique égale à 1 est voulue, il faut au contraire corriger l’affirmation pédagogique ; l’audit ne considère pas cette convention comme une faute du langage Dart.

**Preuve et empreintes :** [dart-probe-result.json](../evidence/course-completion-20261210/audit/dart-probe-result.json). **Référence consultée :** [Dart — Pattern types, Constant et Variable](https://dart.dev/language/pattern-types#constant) : le motif constant correspond à `1 == number`, le motif de variable typée exige le type déclaré.

### AUD-03 — Fournir les préliminaires de la contre-vérification SQL

**Source actuelle :** [professional_data.dart:508](../app/lib/data/curricula/professional_data.dart#L508), `power-bi-pro-9-1` : « Réduis une mesure lente et rapproche tous les indicateurs avec une requête SQL indépendante. »

Ce travail est obligatoire dans le carnet du module. L’environnement Power BI décrit Desktop et DAX ; le jeu est saisi dans trois tables du PBIX. La consigne ne fournit ni moteur SQL, ni connexion, ni table SQL ni requête de départ correspondant à ces données. Les premiers pas commencent explicitement sans SQL et enseignent Power Query, DAX et relations. Le débutant peut donc mesurer une visualisation, puis se trouve devant une dépendance supplémentaire non préparée au moment où elle est exigée.

Correction proposée : ajouter dans ce module une courte préparation SQL locale, distincte de DAX et de Power Query. Expliquer ouverture d’une base de laboratoire, `CREATE TABLE`, `INSERT`, `SELECT`, `SUM`, `COUNT`, `GROUP BY` et grain des jointures sur ces trois seules ventes. Conserver l’optimisation et le rapprochement demandés. Un candidat autonome est fourni dans [probe_bi_control.sql](../evidence/course-completion-20261210/audit/probe_bi_control.sql) : il agrège séparément ventes et offre avant de les joindre pour éviter de doubler la capacité.

**Attendus du candidat :** Bois = revenu 25, 2 inscriptions, 4 places, taux 0,5 ; Terre = 5, 1, 2, 0,5 ; global = 30, 3, 6, 0,5. L’exécution du candidat dans SQLite mémoire vérifie seulement ces contrôles SQL, jamais la mesure DAX ni la performance Desktop. Références de l’atelier à rattacher : [SQLite SELECT](https://www.sqlite.org/lang_select.html), [agrégats](https://www.sqlite.org/lang_aggfunc.html) et directive [d’autonomie du cours](EXIGENCE-PEDAGOGIQUE.md#L5).

## Statut réel des matrices et des avis indépendants

[inspect_state.py](../evidence/course-completion-20261210/audit/inspect_state.py) relit les 56 fichiers auteurs et leurs 56 décisions. Le [relevé avec empreintes](../evidence/course-completion-20261210/audit/state-snapshot.json) conserve les résultats : 56 décisions `pending`, zéro signature finale, zéro `finalSourceHashes` et aucune autorisation `canMarkCompleted`. Les 56 références `authorManifest.sha256` des anciennes décisions ne correspondent plus aux manifestes auteurs actuels. Elles ne valent donc pas acceptation de leur version actuelle.

Les empreintes auteurs et revues du suivi du 9 décembre à 15:11 UTC correspondent toujours aux fichiers relus. Son bilan **55/1/0 est donc confirmé**, malgré son ancienneté. Les matrices utilisent des booléens et des chaînes d’état différentes selon le lot ; le script conserve ces valeurs brutes et n’en déduit aucun pourcentage de maîtrise. Les huit lots couvrent exactement 56 IDs uniques.

Les empreintes de production de l’inventaire final du 9 décembre à 15:22 UTC correspondent toutes aux sources au moment du relevé. Ses comptes restent utilisables : **6 795 leçons enregistrées, dont 2 295 principales et 4 500 complémentaires**. Cette égalité est une preuve d’identité des sources, pas une lecture pédagogique de ces leçons.

Un avis plus récent que le document d’intégration existe : [contre-revue du raccord réel, 9 décembre 15:32 UTC](../evidence/course-finish-20261209/acceleration/coordinator/resumption-15d218/independent-web-final/integrated-assets-20261209T151713747380Z/final-review-v1.json). Son verdict est favorable pour les octets inspectés ; **`courseAcceptance=false`, `courseCompletion=false`, `globalFreeze=false`**. Il confirme notamment la présence de l’index et des 13 ZIP v8, les 88 associations et la correction des imports Angular/Vue et des champs Tailwind. Ces anciens défauts d’intégration ne sont donc pas réémis ici comme défauts actuels. L’[avis packaging v8](../evidence/course-finish-20261209/acceleration/coordinator/resumption-15d218/independent-packaging-final/addenda/v8/final-review-v8.json) a le même périmètre borné.

La dernière adoption historique de coordination est [celle du 9 décembre à 22:41 UTC](../evidence/course-finish-20261209/acceleration/coordinator/resumption-eb1c425/adoption.json), session `ses_eb1c425df2daefe026a92deb72e3c387`. Les propriétaires auteurs restent ceux du registre ; la répartition du renfort du 10 décembre est explicitée dans [RESERVATIONS.md](../evidence/course-completion-20261210/RESERVATIONS.md). L’audit n’a interrogé ni réveillé les agents et ne conclut pas sur leur activité en direct.

Les quatre consignes backend du registre [not-integrated.json](../evidence/course-finish-20261209/acceleration/coordinator/resumption-0adfabe6/not-integrated.json) étaient réellement différées dans l’état lu. Le parent en a confié l’intégration à un agent dédié pendant cet audit. Elles ne sont ni corrigées ici ni comptées comme un nouvel incident. La couverture restante des manuels, des projets et des environnements est un chantier de formation distinct des trois corrections locales ci-dessus.
