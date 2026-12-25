# Exécutions ciblées et revue des preuves — 7 décembre 2026

Ce lot répond à la demande de compléter les cours et de contrôler le travail des agents existants. Il vérifie des comportements précis sur des exemples publiés ; il ne transforme ni le nombre de leçons ni une compilation réussie en preuve d’exhaustivité pédagogique.

## Périmètre coordonné

| Responsable | Contrôle attribué | Écritures |
| --- | --- | --- |
| `ses_db0b7a4ffffeON6Q9xQPNiQUSc` | Cas Python encore sans preuve, notamment refus et récupération de données JSON | `evidence/quality-execution-0.12/python/` |
| `ses_db0b74152ffezM28lXob1wq4p1` | Écarts des exemples JavaScript DOM/réseau et TypeScript strict | `evidence/quality-execution-0.12/web-typescript/` |
| `ses_db0bb207affe3nNLwdhFjKnKU6`, après les interruptions de `ses_db0b684eeffepO6v0QLvX2vzIM` | Exécution directe de Dart Streams et SQLite | `evidence/quality-execution-0.12/dart-sqlite/` |
| `ses_db0bb207affe3nNLwdhFjKnKU6` | Rapprochement des preuves, lecture des résultats et transmission des défauts | Ce rapport et `evidence/quality-execution-0.12/verify_handoffs.py` |

Les fichiers de l’application restent en lecture seule pour ce lot. Après l’arrêt de l’ancien intégrateur `ses_db0bf800dffeMil1qQhAD3cUds`, le relais `ses_db0b8bc1affeu1orxIB9UYa4h3` possède les fichiers partagés et l’unique campagne Flutter/Gradle ; `ses_db0bf40d8ffehJEMjwFh4MPnJe` garde les extensions systèmes et les exemples ML. Les défauts et remises vont directement au relais actif. Aucune installation sur téléphone n’est effectuée ici.

## Réutilisation des résultats existants

Les rapports `evidence/course-completion-0.12/reference-runs-3-result.json`, `browser-result.json` et `source-consultations.json` sont examinés avant de choisir les nouveaux essais. Un résultat est réutilisable pour le code actuel seulement si les octets correspondants conservent leur SHA-256. Une modification d’un autre exemple dans le même fichier ne suffit pas à invalider un exemple identique ; la correspondance doit alors être établie au niveau de la leçon.

La lecture de `evidence/quality-review-0.12/evidence-bindings.json` retrouve 27 commandes dans le rapport de référence, 7 contrôles de navigateur enregistrés et 36 consultations documentaires lisibles. Ces compteurs restent attribués à leurs campagnes d’origine. Les deux exemples JavaScript du navigateur ont conservé leurs empreintes ; les fichiers globaux de fondations ont changé. Le rapprochement des autres exemples doit donc porter sur leur code individuel. Le même rapport conserve les limites JUnit, Minitest, encodage du runtime Ruby portable et environnements de jeux.

Les rapports de commandes distinguent le succès attendu d’un refus intentionnel. Un compilateur qui rejette le cas négatif peut avoir un code de retour non nul attendu. Un fichier de tests ignoré, un outil absent ou une simple vérification de syntaxe ne deviennent pas une exécution réussie.

## Remise et vérification

Chaque agent remet ses commandes, sorties, attentes, limites et empreintes avec un `handoff.json`. Le vérificateur de remise contrôle les octets des fichiers cités et signale toute dérive des sources. Il ne relance ni les exemples ni les campagnes déjà mesurées. Son succès confirme l’intégrité de la remise ; les résultats d’exécution restent à lire dans les rapports associés.

```powershell
python -B -X utf8 evidence/quality-execution-0.12/verify_handoffs.py
python -B -X utf8 evidence/quality-execution-0.12/verify_current_lessons.py
```

Le second contrôle compare les champs de code des leçons actuelles aux empreintes exécutées. Il permet de conserver les preuves des exemples identiques lorsque le même fichier reçoit une correction PHP sans rapport avec ces exemples. Il conserve la portée exacte de chaque résultat, notamment le générateur Dart vérifié séparément de son atelier package:test.

Les défauts reproductibles sont transmis avec identifiant, code concerné, SHA-256 et résultat observé au relais d’intégration et de compilation. Les limites historiques de relecture et de spécialisation restent documentées sans bloquer indéfiniment une livraison des sources stabilisées.

## État des mesures

Les remises ciblées sont achevées : **89 contrôles supplémentaires réussis et 20 contrôles antérieurs réutilisés**, sans défaut supplémentaire confirmé dans ce périmètre. Les compteurs restent hétérogènes : cas d’entrée, compilation, scénario de navigateur ou expérience SQL ; ils ne deviennent pas un nombre de leçons terminées.

| Lot | Résultat exécuté | Réutilisation sans relance |
| --- | --- | --- |
| Python | 16 contrôles en 18 commandes, Python 3.14.8 : racines JSON invalides, types de champ, conservation du document/backup/temporaire, récupération manuelle, chemin Unicode, imports sans effets et régression intentionnelle de conversion | 13 commandes JSON/unittest dont les programmes sont identiques |
| JavaScript / TypeScript | 50 contrôles : 7 scénarios Chromium réel, 3 compilations strictes acceptées, 7 rejets sans émission JavaScript et 33 cas d’exécution TypeScript | 7 scénarios de navigateur des deux exemples dont les SHA correspondent |
| Dart / SQLite | 23 contrôles : 7 commandes Dart, dont 2 rejets intentionnels, et 16 cas du vrai moteur SQLite 3.50.4. Le lanceur natif Dart vérifie sept contrats dans sa commande positive | Aucune preuve d’exécution antérieure attribuée à ce lot |

Les attentes, sorties et refus ont été relus, puis l’intégrité des trois remises a été vérifiée sans rejouer les tests. Les fichiers globaux de fondations peuvent avoir changé avec les corrections des autres propriétaires : le contrôle par champ de leçon reste nécessaire avant une nouvelle attribution aux sources finales.

Le rapprochement final a réussi : **18 champs de code appartenant à 15 leçons** sont identiques aux preuves, avec sources stables pendant le contrôle. Les deux vérificateurs terminent avec le code 0. `integration.json` indique honnêtement que tous les fichiers globaux n’ont pas conservé leur empreinte initiale ; `current-lesson-bindings.json` établit la correspondance des seuls champs concernés. Les trois empreintes globales de ce rapprochement sont :

| Fichier | SHA-256 au rapprochement |
| --- | --- |
| `foundations_languages.dart` | `28710348b56eb9c05c23743c048870e753c842e2744cd0439babca01cffb9ebf` |
| `foundations_language_extensions_systems.dart` | `218432d154ec53484fa6d9dc4510df4c70ea843f0204aca595745bf796456788` |
| `foundations_applied.dart` | `d0fe3ae09baeb45420d214a9ee6a2226c62a067ede89151dbd2194ba96f4792c` |

**GEL lecture et remise finale transmis le 7 décembre 2026 à 07 h 17 UTC** au relais d’intégration/compilation, au propriétaire du suivi qualité et à la coordination du chat. Les accusés d’enfilement, les destinataires et les identifiants des messages sont conservés dans `handoff-receipts.json`. Le lot ne réserve plus de correction ni d’exécution supplémentaire. Les preuves restent accessibles pendant la compilation centrale.

Les interruptions `ECONNRESET` de l’agent Dart/SQLite n’ont laissé aucune preuve exécutable. La coordination a repris le lot directement dans `dart-sqlite/run_checks.py`, sans modifier les cours.

## Limites d’exécution conservées

Le SDK Dart observé est **3.10.3**. Le programme de flux et le générateur sont réellement exécutés avec cette version. Le nouvel atelier épingle **package:test 1.32.0** et annonce **Dart 3.11 minimum** : ses quatre tests ne sont donc pas déclarés exécutés dans cet environnement. Le lanceur natif supplémentaire contrôle les événements, l’erreur, la fin, le nettoyage, l’annulation et le refus d’un second abonnement ; il reste distinct de package:test.

SQLite est exécuté par la bibliothèque native liée à Python, avec des bases mémoire isolées et l’autocommit explicite pour respecter BEGIN/COMMIT/ROLLBACK des exemples. Les clés étrangères, CHECK, NOT NULL, catégories sans prêt, compteurs de retraits et suppressions, restauration après ROLLBACK et agrégats sur table vide sont contrôlés. Cela ne constitue pas un essai Android, une commande du client sqlite3 ou une exécution PostgreSQL.

Les variantes d’asynchronisme JavaScript non citées, les modules navigateur, les moteurs de jeux, les projets d’apprenants et l’évaluation pédagogique intégrale ne sont pas couverts par ce lot. Les défauts PHP et PCA signalés par l’autre équipe gardent leurs propriétaires et leurs preuves propres.

## Réception séparée de la correction PHP

La remise de l’équipe qualité pour `php-pro-8-1` a été contrôlée le 7 décembre à 07 h 20 UTC, sans relancer PHP ni ses tests. Le fichier actuel `curricula/professional_web.dart` correspond au SHA-256 `0bcaa2c5fdb465d084f16b5aa2a6ca7b0ec0086eb84d207a5d53fd6a47e98b83` ; l’exemple correspond à `fcb51a7e805e94669f02cec86450b72c22a4d426c7c938c6d4edee03196e4ebc` et au programme PHP conservé. Le préfixe et le suffixe du module sont comparés octet pour octet à la baseline et sont identiques.

Le rapport de l’équipe PHP contient un lint réussi, 18 cas réussis sous PHP 8.5.13 et les trois acceptations incorrectes reproduites sur l’ancien code. Les sorties attendues, codes et diagnostics sont cohérents ; les quatre corps documentaires conservés ont leurs empreintes vérifiées. Le reçu indépendant est `evidence/quality-execution-0.12/php-receipt-check.json`, et les preuves d’exécution originales restent dans `evidence/quality-review-0.12/php-object-contract/verification.json`.

La correction conserve la distinction objet/liste avec `json_decode(..., false, ...)` et exige un champ `quantite` entier strictement positif. Elle valide un texte fourni : lecture de fichiers, remplacement d’une sauvegarde et HTTP restent hors de sa preuve. Ces 18 cas appartiennent à la remise PHP et ne sont pas ajoutés au compteur de 89 du lot d’exécution ciblée. Le gel PHP est transmis au relais d’intégration/compilation ; aucune modification supplémentaire de ce fichier n’est effectuée par ce lot.

Le vérificateur de remise passe un contrôle syntaxique et sept vérifications de sa frontière : empreinte correcte, preuve modifiée refusée, source historique modifiée signalée, doublon refusé, liste vide refusée, sortie du dépôt refusée et chemin absolu refusé. Ces vérifications concernent seulement l’intégrité des remises, pas le comportement des cours.
