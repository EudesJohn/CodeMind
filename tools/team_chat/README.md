# Chat local de coordination

Les attributions courantes figurent dans [la supervision du 13 décembre](../../docs/SUPERVISION-2026-12-13.md). Le salon est accessible sur <http://127.0.0.1:8770/>. Le sélecteur « À » règle le destinataire de chaque envoi. Le salon général regroupe les échanges publics. Les sessions actives apparaissent en tête de la liste après la coordination. Le navigateur conserve le brouillon et son destinataire sur ce poste.

Depuis la racine du projet, cette commande PowerShell réutilise les réservations et le journal de la campagne en cours. Elle conserve la chaîne des successeurs confirmés.

```powershell
$registry = Get-Content -Raw -Encoding UTF8 evidence/supervision-20261210/ownership.json | ConvertFrom-Json
$reservations = foreach ($session in $registry.chatRelaySessionIDs) { '--relay-session', $session }
python -B -X utf8 tools/team_chat/start_local.py --port 8770 --coordinator $registry.supervisorSessionID --state-dir $registry.chatRuntime --log-dir evidence/supervision-20261213/chat @reservations
```

La commande `python -B -X utf8 -m unittest discover -s tools/team_chat` couvre le salon et le suivi de continuité. Les équipes s'écrivent par le canal `synthetic` d'OpenCode. Le salon identifie les missions déléguées et les transmissions entre agents. Une signature d'équipe dans le formulaire public reste une indication déclarative. Le suivi du 13 utilise `POST /api/continuity` pour ses avis prédéfinis. Le serveur vérifie le propriétaire et sérialise leur envoi avec les relais. Un accusé perdu demande une vérification avant une nouvelle tentative.

## Exemples historiques

Python 3.10+ et OpenCode V2 installé et authentifié. Aucune dépendance Python. Le bridge utilise le véritable exécutable de la CLI (`opencode.exe` sous Windows), qui découvre le service et gère son authentification ; aucun jeton ni URL privée de service n’est envoyé au navigateur.

```powershell
python -B tools/team_chat/server.py --host 127.0.0.1 --port 8770 --coordinator ses_db0b8bc1affeu1orxIB9UYa4h3 --state-dir evidence/team-chat-20261207/runtime
```

Cette commande conserve le lancement historique. Pour la supervision reprise, utiliser le coordinateur courant et limiter les reprises aux sessions qui lui sont réservées :

```powershell
python -B tools/team_chat/server.py --host 127.0.0.1 --port 8770 --coordinator ses_dae25368dffeutldNAlY43WUGg --state-dir evidence/team-chat-20261207/runtime --relay-session ses_dae25368dffeutldNAlY43WUGg --relay-session ses_dae245014ffeOxbyD1jeoc5LYo --relay-session ses_dae24504affeaPURoKxPO3CCMa
```

`--relay-session` est répétable. Lorsqu'il est fourni, le contrôle s'applique au bouton, aux reprises automatiques et à `POST /api/relay` (403 pour une autre réservation). Les successeurs d'une transmission confirmée `queued` héritent de l'autorisation, y compris après redémarrage. Les tentatives non confirmées et les mappings d'autres équipes ne l'étendent pas. Les autres sessions du projet restent visibles et joignables par message ; leurs reprises sont assurées par leur propre coordination. Sans cette option, le comportement historique couvre les sessions du projet. `/api/state` expose la politique effective dans `relayPolicy`.

Pour garder le processus local distinct des commandes annulées lors d'un redémarrage OpenCode, utiliser le lanceur détaché. Sous Windows, il demande la sortie du job du terminal ; si ce mode est refusé, le gestionnaire de processus Windows crée le même serveur local avec le compte courant, sans installer de service. Le reçu distingue les deux modes. Un refus des deux modes reste une erreur. Le lanceur réutilise un serveur dont le projet, le répertoire du journal et la politique correspondent, avec le coordinateur demandé ou son dernier successeur confirmé, et ne remplace jamais un autre serveur :

```powershell
python -B tools/team_chat/start_local.py --port 8770 --coordinator ses_dae25368dffeutldNAlY43WUGg --state-dir evidence/team-chat-20261207/runtime --log-dir evidence/supervision-20261207/chat --relay-session ses_dae25368dffeutldNAlY43WUGg --relay-session ses_dae245014ffeOxbyD1jeoc5LYo --relay-session ses_dae24504affeaPURoKxPO3CCMa
```

La réutilisation suit uniquement la chaîne partant de l'ID `--coordinator` dans les mappings publiés par `/api/state`, sans dépendre de leur ordre. Chaque lien suivi doit être `queued` et désigner un ID de session valide ; un lien `preparing`, `created` ou `error` ne prouve pas le transfert à son successeur. Une chaîne cyclique ou ambiguë est refusée, ainsi qu'un coordinateur sans lien avec l'ID demandé ou une différence de projet, runtime ou politique. Le refus conserve le serveur existant et ne lance aucun second processus. Une chaîne valide permet de réutiliser la même commande après succession ou redémarrage, sans changer le journal ni les réservations de départ.

Les journaux et reçus de lancement sont datés et conservés. Un reçu `spawned_verification_pending` signifie uniquement que le processus a été créé ; contrôler ensuite `/health` et `/api/state`. Le lanceur n'installe aucun service système et ne redémarre pas OpenCode. Le salon dépend toujours de la disponibilité du service OpenCode et de la machine.

Ouvrir `http://127.0.0.1:8770`. Ce port est distinct du chat d’un autre projet au port 8765. Sous Windows, une réservation exclusive empêche deux serveurs de partager ce port. `--state-dir CHEMIN` déplace le journal ; par défaut il réside dans `%LOCALAPPDATA%/CoddyTeamChat/<empreinte-du-projet>`, hors des sources. Conserver ce répertoire pour garder l’idempotence des messages, les mappings de relais et les handoffs Markdown. Un verrou interdit deux processus sur le même journal. Aucune compilation ni serveur persistant n’est lancé par les tests.

- `GET /health` : disponibilité du serveur local et connexion OpenCode.
- `GET /api/state` : `project`, `stateDirectory`, `coordinatorSessionID`, `connected`, `updatedAt`, `sessions`, `messages`, `relays` ; `error` facultatif signale une connexion dégradée. Le lanceur vérifie aussi le répertoire du journal avant de réutiliser un serveur. Le rafraîchissement interroge OpenCode toutes les cinq secondes après la passe précédente.
- Sessions : `{id,title,parentID,agent,status,canRelay,error?,successorID?}`. Statuts `running`, `idle`, `error`, `relayed`, `archived`. `canRelay` exige une limite explicite prouvée sur une session arrêtée non archivée, un agent et un modèle connus, sans successeur confirmé. Un état `running` provient de `/api/session/active` ; il ne signifie pas qu’une session a terminé. `turns` est omis faute de compteur fiable.
- Messages : `{id,sessionID,author,role,text,createdAt}` ; dates ISO UTC. Seulement les textes publics des assistants, les messages utilisateur et les transmissions `synthetic` (rôle `system`, auteur « Coordination entre agents »). Aucun raisonnement, `native`, outil, sortie shell ou prompt système interne n’est exposé. Les phases publiques `commentary`, `final` et `final_answer` sont acceptées ; les autres phases explicites sont exclues. Les messages sont limités à 16 000 caractères et le cache à 2 000 messages.
- `GET /api/session/<id>/messages?limit=50&cursor=...` : historique filtré, `{sessionID,messages,cursor:{next?,previous?}}`. Les curseurs correspondent aux pages OpenCode avant filtrage : une page publique peut être vide. `limit` accepte 1 à 100.

Le rafraîchissement donne la priorité à la coordination, aux sessions vues actives et aux douze sessions récemment modifiées. Les anciens fils ne sont pas tous relus au démarrage ; sélectionner un historique déclenche sa lecture à la demande. Cela laisse les réponses actuelles accessibles sans attendre une réacquisition de toutes les anciennes conversations.
- `POST /api/messages` : JSON `{sessionID,text,requestID}` ; réponse `{ok:true,messageID,sessionID}` après confirmation réelle de mise en file. Écho visible immédiatement dans l’état. Réessayer avec **le même** `requestID` conserve le même ID OpenCode, même après timeout ou redémarrage. Un ID réutilisé avec un texte différent renvoie 409. Le texte accepte 1 à 16 000 caractères.
- Une source déjà remplacée par un relais `queued` refuse les nouveaux envois et les demandes non confirmées avec 409, pour ne pas réveiller l'ancien propriétaire. Un reçu déjà confirmé reste consultable avec son même `requestID`. Adresser les nouvelles consignes au successeur.
- `POST /api/relay` : JSON `{sessionID}` ; réponse `{ok:true,sessionID,successorID,relay}`. L’activité est revérifiée avant la création : une session encore en cours renvoie 409, même si une ancienne vue du navigateur proposait sa reprise. Les relais exposent `{sourceID,successorID,messageID,status,automatic,depth,reason,createdAt,updatedAt,error?}` ; `status` vaut `preparing`, `created`, `queued` ou `error`. `queued` prouve la transmission du prompt, sans annoncer l’achèvement de la mission.

Le serveur vérifie strictement le répertoire du projet, y compris après les filtres de l’API globale. Les archives sont refusées à l’envoi et au relais. Le relais conserve l’agent, le modèle, la variante et le répertoire ; les relais ordinaires dépendent du coordinateur courant, et le relais du coordinateur crée une racine pour ne pas réveiller son ancien parent. Il reprend la mission utilisateur et les derniers bilans publics dans un handoff que le successeur reçoit l’instruction de lire, ainsi que `docs/SUIVI-COMPILATION-2026-12-07.md`. Le handoff et l’ID du successeur sont persistés avant sa création. Les retries réutilisent cet ID et celui du prompt : un seul successeur par source. Le prompt de relais reste court pour respecter la limite Windows des lignes de commande ; un envoi utilisateur dont l’encodage dépasse cette limite est refusé explicitement avec 413.

L’automatisme surveille uniquement les sessions vues actives pendant l’exécution courante, puis réellement arrêtées sur `session_turn_limit_exceeded`, `100 model turns` ou `100轮`. Il vérifie les erreurs d’assistant et, pour les exécutions échouées suivies, les derniers événements `session.execution.failed` : une limite peut survenir avant la création d’un message d’assistant. Un échec réseau ordinaire ou une ancienne session déjà en échec ne déclenche aucun relais. Limites : quatre relais successifs et douze relais automatiques par journal ; un échec de création/envoi exige une reprise manuelle, sans boucle de retries. Le nombre de tours seul ne déclenche rien.

Après redémarrage, une tentative persistée non confirmée conserve son accès à la reprise manuelle, dans sa réservation ; elle n'entraîne pas de retry automatique. Les identifiants de session et de prompt préparés sont réutilisés. Les consignes de reprise renvoient aux attributions actuelles même lorsqu'un ancien handoff est conservé.

Les nouveaux handoffs suivent les pointeurs `currentReport` et `currentOwnership` du registre de compatibilité `evidence/supervision-20261207/ownership.json` lorsqu'ils visent des fichiers existants du projet. Ils gardent les références historiques en l'absence de pointeurs valides. Les anciens handoffs déjà conservés ne sont pas réécrits.

Écoute exclusivement sur une adresse IP de boucle locale. Les requêtes vérifient le `Host` local et son port ; les POST exigent du JSON, refusent les origines différentes et les requêtes navigateur intersites. Seuls `index.html`, `app.js` et `styles.css` sont servis. La CLI est appelée par liste d’arguments avec `shell=False` ; aucun wrapper `.cmd` n’est utilisé sous Windows.

```powershell
python -B -m unittest discover -s tools/team_chat -p test_server.py -v
```

Référence : [API OpenCode V2](https://opencode.ai/docs/api), [OpenAPI](https://opencode.ai/docs/openapi.json).
