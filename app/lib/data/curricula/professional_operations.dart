part of '../catalog.dart';

const _operationsPrograms = <String, ProfessionalProgram>{
  'terminal': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Bash 5.x et outils GNU, dans un dossier neuf de laboratoire. '
        'Les premiers pas expliquent terminal, fichier, commande, argument et éditeur sans prérequis. '
        'Enregistre les scripts en UTF-8 avec fins de ligne LF et lance bash nom.sh depuis ce dossier. '
        'Note bash --version et les versions des outils ; macOS, BusyBox et Git Bash diffèrent, '
        'notamment pour permissions, liens, signaux et noms autorisés. Les exercices de droits Unix '
        'exigent un système de fichiers et des identités Unix de laboratoire. '
        'L’application conserve le texte ; les commandes s’exécutent dans ton vrai terminal.',
    reference: 'https://www.gnu.org/software/bash/manual/',
    project: 'Outil de contrôle et archivage de journaux locaux',
    requirements: [
      'Parcourir et sélectionner des fichiers sans ambiguïté de chemins.',
      'Composer des traitements avec entrées, sorties et codes de retour explicites.',
      'Gérer permissions, interruptions et ressources sans perdre les données sources.',
      'Livrer script, jeux de test, aide et procédure de restauration.',
    ],
    modules: [
      ProfessionalModule(
        'Shell et chemins',
        'Le terminal affiche des caractères ; Bash interprète la ligne puis cherche une commande interne ou un programme. '
            'Un argument précise sa demande. pwd montre le dossier courant, mkdir crée un dossier et cd change celui de la session. '
            'Un chemin absolu part de / ; un chemin relatif part du dossier courant. . désigne ce dossier et .. son parent. '
            'Crée un dossier neuf avant de t’y déplacer ; si mkdir ou cd échoue, arrête la manipulation. '
            'Les guillemets gardent le nom avec espaces entier et -- termine les options. '
            'Un lien symbolique est un renvoi vers un chemin : pwd -L suit le chemin logique, pwd -P montre le chemin physique. '
            'Les liens et les règles de casse dépendent du système de fichiers ; ne les déduis pas de l’apparence du nom.',
        'pwd\nmkdir -- "atelier de test"\ncd -- "./atelier de test"\npwd -L\npwd -P\nls -la',
        'Dans un dossier neuf, construis deux niveaux et un dossier frère. Prédis chaque pwd, reviens au parent puis rejoins le même dossier par son chemin absolu noté. Attends le même contenu avec ls -la. Sur Unix, ajoute un lien symbolique et compare pwd -L et pwd -P ; conserve les deux destinations et explique leur différence.',
        'Une commande correcte lancée depuis le mauvais répertoire peut viser un autre fichier que celui prévu.',
        documentTopics: [
          'bash-manual-507186882c279f20a0ed',
          'bash-manual-15219b7ebf6f22deafc4',
        ],
        questions: [
          QuizQuestion(
            'Après cd dans un lien symbolique Unix, pourquoi pwd -L et pwd -P peuvent-ils différer ?',
            [
              'Le premier peut garder le chemin logique ; le second résout la destination physique.',
              'Le premier affiche seulement les fichiers cachés ; le second les fichiers ordinaires.',
              'Le second crée une copie du dossier avant de l’afficher.',
            ],
            0,
            'Le lien fournit un autre chemin vers une destination. Aucun pwd ne copie ni ne déplace les fichiers ; vérifie la destination avant une écriture.',
          ),
        ],
      ),
      ProfessionalModule(
        'Arguments et citations',
        r'Une affectation Bash s’écrit sans espaces autour de =. $nom lit la variable. '
            'Les guillemets doubles permettent cette expansion en conservant un argument ; les simples gardent le texte littéral. '
            'Sans citations, une expansion peut subir découpage puis recherche de noms par motifs : * ne signifie alors plus le caractère étoile. '
            'printf reçoit un format fixe %s\\n puis les données, pour éviter de traiter les données comme un format. '
            'Un nom commençant par - reste un nom : -- termine les options des outils GNU. '
            'Dans un dossier vide, > envoie la sortie de printf dans le fichier nommé à droite. Il crée ce fichier ou en efface le contenu précédent. '
            r'wc -l compte les sauts de ligne. Le format de printf se termine ici par \n, donc tu dois obtenir 1.',
        r'''fichier="rapport du jour.txt"
printf '%s\n' 'Une ligne' > "$fichier"
printf '%s\n' "$fichier"
wc -l -- "$fichier"''',
        'Crée trois fichiers neufs avec espace, crochets et tiret initial. Passe chacun à wc -l -- avec sa variable citée. Attends un seul chemin traité à chaque appel ; compare avec printf "<%s>\\n" pour voir les frontières des arguments. Explique pourquoi des citations ne remplacent pas --.',
        'Une variable non citée peut devenir plusieurs arguments ou déclencher une expansion de noms de fichiers.',
        documentTopics: [
          'bash-manual-fd00ab6882ccaad6e09d',
          'bash-manual-bbe9d14d7cc2de8129f5',
          'bash-manual-2f8ee068591bef209f3f',
          'https://pubs.opengroup.org/onlinepubs/9799919799/utilities/wc.html',
        ],
        questions: [
          QuizQuestion(
            'fichier contient -rapport du jour.txt. Quel appel conserve un seul nom sans le lire comme une option ?',
            [
              r'wc -l $fichier',
              r'wc -l -- "$fichier"',
              r"""wc -l '$fichier'""",
            ],
            1,
            'Les doubles citations lisent la variable en conservant un argument et -- termine les options. Les simples citations passeraient littéralement le dollar et le nom de variable.',
          ),
          QuizQuestion(
            r'Le fichier neuf contient seulement le texte Bonjour, écrit avec printf "%s" "Bonjour" sans \n. Que donne wc -l ?',
            [
              '1, car le fichier contient du texte.',
              '7, car chaque caractère compte.',
              '0, car aucun saut de ligne ne termine le texte.',
            ],
            2,
            r'Le texte occupe des octets mais ne contient aucun saut de ligne. Avec le format "%s\n", printf en ajoute un et le compte passe à 1.',
          ),
        ],
      ),
      ProfessionalModule(
        'Flux et redirections',
        'Chaque processus reçoit une entrée standard (0), une sortie standard (1) et une sortie d’erreur (2). '
            '| relie seulement la sortie standard à l’entrée suivante. > crée ou tronque avant l’exécution ; >> ajoute et < fournit une entrée. '
            'Bash prépare ces redirections de gauche à droite. Si l’ouverture de journal.txt échoue, Bash s’arrête au signe < avant de lancer wc ou de toucher aux deux fichiers suivants. '
            'wc -l compte les sauts de ligne. Ici, printf en écrit un après chaque mot. cat affiche ensuite le contenu des fichiers. '
            '2> sépare les diagnostics. L’ordre compte : > tout.txt 2>&1 rassemble les deux sorties, tandis que 2>&1 > resultat.txt garde l’erreur sur l’ancienne destination. '
            r'Un fichier de résultat présent ou vide ne prouve pas une réussite. Lis immédiatement $? : 0 signifie succès selon le contrat du programme. '
            'Un pipeline prend normalement le statut de sa dernière commande ; pipefail révèle aussi un échec antérieur sans arrêter automatiquement le script.',
        r'''printf '%s\n' 'atelier' 'code' > journal.txt
wc -l < journal.txt > compte.txt 2> diagnostic.txt
statut=$?
printf 'Code : %s\n' "$statut"
cat compte.txt
cat diagnostic.txt''',
        'Lance le bloc complet dans un dossier neuf. Attends le code 0, le nombre 2 dans compte.txt et un diagnostic vide. '
            'Dans un autre dossier vide, lance seulement les trois lignes de wc à printf inclus. Note le diagnostic de Bash dans le terminal, le code non nul et l’absence des deux fichiers de sortie. '
            'Crée maintenant journal.txt vide dans l’éditeur. Refais les trois lignes puis les deux cat. Attends un code 0, un compte de 0 et un diagnostic vide. '
            'Compare ensuite false | wc -l avec et sans pipefail dans des sous-shells. Garde toujours la source et le résultat dans des fichiers distincts.',
        'Rediriger une transformation vers son propre fichier source peut vider la source avant sa lecture.',
        documentTopics: [
          'bash-manual-1f01de9b0c7afec65d86',
          'bash-manual-eb5f7fe5d7ef62916881',
          'bash-manual-6154b9b972e8ff02c457',
          'https://pubs.opengroup.org/onlinepubs/9799919799/utilities/wc.html',
        ],
        questions: [
          QuizQuestion(
            'false | wc -l affiche 0. Sans pipefail, quel statut peut-il avoir ?',
            [
              '1, car zéro ligne est toujours une erreur.',
              '2, car les deux commandes sont comptées.',
              '0, car wc a réussi à compter un flux vide.',
            ],
            2,
            'Le statut vient normalement de la dernière commande. pipefail fait remonter un échec antérieur sans modifier le nombre de lignes ni arrêter automatiquement le script.',
          ),
          QuizQuestion(
            'Dans un dossier vide, où va le diagnostic de wc -l < journal.txt > compte.txt 2> diagnostic.txt lancé depuis un terminal Bash ?',
            [
              'Au terminal, car Bash échoue dès la première redirection.',
              'Dans diagnostic.txt, car 2> s’applique avant toute autre redirection.',
              'Dans compte.txt, avec un compte de zéro ligne.',
            ],
            0,
            'Bash tente d’abord d’ouvrir journal.txt. En cas d’échec, le flux d’erreur pointe encore vers le terminal et wc ne démarre pas. Un fichier vide, lui, peut être ouvert et donne un compte de 0.',
          ),
        ],
      ),
      ProfessionalModule(
        'Recherche et texte',
        'grep -F cherche un texte littéral ; grep -E interprète une expression régulière. '
            'grep renvoie 0 si une ligne correspond, 1 si aucune ne correspond, et une autre valeur en cas d’erreur : absence de correspondance et lecture impossible sont distinctes. '
            'sort classe les lignes selon la locale ; LC_ALL=C fixe ici un tri par octets. uniq -c compte seulement les répétitions adjacentes, donc vient après sort pour compter globalement. '
            'cut -d, -f1 extrait le premier champ séparé par virgule, mais ne comprend pas les citations du CSV général. '
            'sed transforme des lignes et awk traite des champs : vérifie séparateurs et format avant de les employer, sans modifier la source en place.',
        r'''printf '%s\n' 'INFO depart' 'ERROR disque' '' 'ERROR disque' > journal.txt
grep -F -- 'ERROR' journal.txt
printf '%s\n' 'bleu' 'rouge' 'bleu' | LC_ALL=C sort | uniq -c
printf '%s\n' 'capteur,12' 'reserve,0' > mesures.csv
cut -d, -f1 mesures.csv''',
        'Attends deux lignes ERROR, deux bleu et un rouge, puis capteur et reserve. Essaie motif absent et fichier absent en conservant leurs codes. Ajoute accents et ligne vide, fixe la locale et explique les observations. Montre pourquoi "Paris,Lyon",12 ne peut pas être découpé correctement par cut comme un CSV à champs cités.',
        'cut ne comprend pas les règles générales du CSV : une virgule dans un champ cité fausse le découpage.',
        documentTopics: [
          'https://www.gnu.org/software/grep/manual/grep.html#Exit-Status',
          'https://www.gnu.org/software/coreutils/manual/html_node/uniq-invocation.html',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi trier avant uniq -c pour compter toutes les lignes identiques ?',
            [
              'uniq regroupe seulement les répétitions adjacentes.',
              'sort transforme chaque mot en nombre.',
              'uniq ne peut lire que les fichiers compressés.',
            ],
            0,
            'Sans tri, deux lignes identiques séparées restent deux groupes. Le tri dépend de la locale ; fixe celle du contrat lorsque le classement par octets est attendu.',
          ),
        ],
      ),
      ProfessionalModule(
        'Fichiers et sélections fiables',
        'find parcourt une arborescence ; -type f retient les fichiers ordinaires et -name reçoit un motif cité pour empêcher Bash de l’étendre avant find. '
            '-print0 sépare les chemins par l’octet nul, qui ne peut pas faire partie d’un nom Unix. xargs -0 lit cette convention et -r évite un appel vide (option GNU). '
            'Les noms avec espaces, tabulations ou retours à la ligne restent ainsi intacts. Une autre solution, find ... -exec commande {} +, transmet directement des arguments. '
            'Par défaut find ne parcourt pas les répertoires atteints par des liens symboliques ; changer ce choix change le périmètre et le risque de boucle. '
            'Cette sélection est une observation, pas un verrou : les fichiers peuvent changer entre inventaire et traitement. '
            'Un consommateur peut réussir sur une liste partielle si find échoue. Pour le projet, écris d’abord la liste NUL dans un temporaire possédé, '
            'contrôle find puis seulement parcours-la : le script complet de terminal-accel-pipestatus montre ce refus avant traitement.',
        r'''mkdir -- journaux
printf '%s\n' 'INFO un' > 'journaux/rapport du jour.log'
find ./journaux -type f -name '*.log' -print0 | xargs -0 -r wc -l
find ./journaux -type f -name '*.log' -exec wc -l -- {} +''',
        'Compare les deux sélections et leurs contenus. Teste zéro fichier puis deux fichiers dont un nom commence par - ; sous Unix ajoute un retour à la ligne dans un nom. Vérifie les arguments sans parser ls. Explique les différences de total si xargs doit répartir beaucoup de fichiers en plusieurs appels. Exécute ensuite le script de sélection contrôlée de terminal-accel-pipestatus : une entrée absente doit donner un refus non nul sans compte issu d’une liste partielle.',
        'Analyser la présentation de ls pour reconstruire une liste de chemins perd de l’information.',
        documentTopics: [
          'https://www.gnu.org/software/findutils/manual/find.html#Safe-File-Name-Handling',
        ],
        questions: [
          QuizQuestion(
            'Que protège le couple find -print0 et xargs -0 ?',
            [
              'Les permissions du fichier contre toute modification.',
              'Les frontières des chemins, même avec espaces ou retours à la ligne.',
              'Le contenu du fichier contre une coupure du disque.',
            ],
            1,
            'Le séparateur nul n’est pas autorisé dans un nom Unix. Il conserve les arguments, mais ne verrouille ni les chemins ni leurs contenus entre sélection et lecture.',
          ),
        ],
      ),
      ProfessionalModule(
        'Permissions et identité',
        'Sur Unix, les droits r/w/x s’appliquent au propriétaire, au groupe et aux autres. '
            'Pour un dossier, r permet d’énumérer les noms, x de le traverser et w avec x d’y créer ou retirer des entrées. '
            'Le droit d’écriture d’un fichier et celui de suppression de son nom dans le parent sont distincts. '
            'umask retire des permissions des modes demandés à la création ; 077 évite les droits de groupe et des autres pour les nouveaux objets ordinaires. '
            'chmod 700 réserve lecture/écriture/traversée au propriétaire du dossier. id indique ton identité et tes groupes. '
            'Les ACL et les privilèges peuvent modifier l’accès effectif ; Git Bash sur NTFS ne reproduit pas à lui seul un modèle Unix multiutilisateur.',
        'id\numask 077\nmkdir -p -- "./prive"\nchmod 700 -- "./prive"',
        'Après id et ls -ld prive, explique chaque bit. Sur un laboratoire Unix déjà disponible, utilise deux comptes sans privilèges : vérifie lecture autorisée au propriétaire et refus à l’autre, puis différence entre liste et traversée. Ne prétends pas valider le refus si tu es root ou sur un montage qui ignore ces droits ; conserve cette limite et la procédure.',
        'Donner tous les droits à tout le monde peut masquer un problème de configuration et exposer les données.',
        documentTopics: [
          'https://www.gnu.org/software/coreutils/manual/html_node/File-permissions.html',
        ],
        questions: [
          QuizQuestion(
            'À quoi sert x sur un répertoire Unix pour un utilisateur sans privilèges ?',
            [
              'À rendre tous ses fichiers exécutables.',
              'À sauvegarder les noms retirés.',
              'À traverser le répertoire pour atteindre ses entrées.',
            ],
            2,
            'r sert à énumérer les noms et x à traverser. Les droits du parent et du fichier jouent des rôles distincts ; ACL et privilèges doivent aussi être examinés.',
          ),
        ],
      ),
      ProfessionalModule(
        'Processus et signaux',
        r'Un processus possède un PID et un parent. & démarre une tâche en arrière-plan ; $! donne le PID de la dernière tâche lancée ainsi. '
            'wait attend cette tâche et retourne son statut, à conserver avant une autre commande. TERM demande un arrêt ; KILL empêche tout nettoyage. '
            'Ctrl+C envoie normalement INT au groupe de premier plan dans un terminal. trap peut organiser un nettoyage pour EXIT, INT et TERM ; une coupure ou KILL peut encore laisser des fichiers. '
            'jobs, fg et bg concernent le contrôle de tâches du shell interactif ; ps observe les processus du système. '
            'Ne vise que le PID immédiatement créé dans le laboratoire, jamais une sélection globale par nom.',
        r'''sleep 20 &
travail_pid=$!
printf 'PID : %s\n' "$travail_pid"
kill -TERM "$travail_pid"
wait "$travail_pid"
statut=$?
printf 'Code après TERM : %s\n' "$statut"''',
        'Compare une tâche finissant normalement et la tâche interrompue ; sous Bash/Unix cette dernière donne habituellement 143, mais conserve le code réellement observé. Ajoute un trap à un script qui possède son seul temporaire ; montre sa suppression après TERM puis explique la limite de KILL sans viser de processus extérieur.',
        'Un fichier temporaire ou un verrou peut rester présent si l’arrêt forcé intervient avant le nettoyage.',
        documentTopics: [
          'bash-manual-15c082b4b5bf2455919d',
          'bash-manual-b7ae3bbd3faa05e13f62',
        ],
        questions: [
          QuizQuestion(
            r'Après sleep 20 &, que contient $! dans Bash ?',
            [
              'Le PID de la dernière tâche lancée en arrière-plan.',
              'Le code de retour de la commande précédente.',
              'La durée restante de tous les processus.',
            ],
            0,
            r'Conserve le PID immédiatement puis vise seulement cette tâche. wait permet de récupérer son statut ; $? concerne le statut de la dernière commande, pas le PID.',
          ),
        ],
      ),
      ProfessionalModule(
        'Scripts et erreurs',
        'Dans un dossier neuf, enregistre le bloc sous copier.sh et crée source.txt avec une phrase dans l’éditeur. La commande bash copier.sh source.txt copie.txt lancera le premier essai. '
            'La première ligne indique l’interpréteur pour un lancement direct ; bash fichier.sh le choisit explicitement. '
            r'$# compte les arguments, $1 et $2 les lisent. if choisit un chemin selon le code 0 ou non nul d’une commande ; [[ teste une condition Bash. '
            'Dans [[ … ]], -ne signifie « différent » entre deux nombres. ! inverse un test et || se lit « ou ». -f reconnaît un fichier ordinaire, -e une cible existante et -L le lien lui-même, même si sa cible manque. '
            'then ouvre les instructions à exécuter si le test réussit et fi clôt le choix. Avec if ! cp, le message apparaît si la copie échoue. À la fin, cmp compare les deux fichiers octet par octet. '
            r'exit termine le script et >&2 envoie un message sur le flux d’erreur. set -u refuse une variable absente, donc le nombre d’arguments est vérifié avant $1. '
            'set -e possède des exceptions (conditions, listes, pipelines) et ne remplace pas les contrôles explicites. '
            'Ce petit outil suppose un dossier de confiance sans modification concurrente ; il refuse une cible déjà présente, y compris un lien cassé.',
        r'''#!/usr/bin/env bash
set -u
if [[ $# -ne 2 ]]; then
  printf '%s\n' 'Usage : bash copier.sh source copie' >&2
  exit 2
fi
source=$1
copie=$2
if [[ ! -f "$source" || -e "$copie" || -L "$copie" ]]; then
  printf '%s\n' 'Source invalide ou cible déjà présente' >&2
  exit 2
fi
if ! cp -- "$source" "$copie"; then
  printf '%s\n' 'Copie impossible' >&2
  exit 1
fi
cmp -- "$source" "$copie"''',
        'Lance la copie vers copie.txt. Attends 0 et des octets identiques. Relance vers la même cible et vérifie le code 2 et les octets conservés. '
            'Teste une source absente avec une cible neuve, puis un seul argument. Les deux refus doivent donner 2. '
            'Avec la source valide et sans créer le dossier parent nommé inexistant, lance bash copier.sh source.txt inexistant/copie.txt. Attends le diagnostic de cp, le message du script et le code 1. Explique pourquoi ce cas franchit les premiers tests. Ajoute ensuite --help avant le contrôle du nombre d’arguments.',
        'Ignorer un code de retour peut publier un rapport incomplet comme s’il était correct.',
        documentTopics: [
          'bash-manual-b46ad58d30e1379b0311',
          'bash-manual-092c0674e64785abe9f3',
          'bash-manual-55116cc1758d08f35fe1',
          'https://pubs.opengroup.org/onlinepubs/9799919799/utilities/cp.html',
        ],
        questions: [
          QuizQuestion(
            r'Pourquoi tester $# avant de lire $2 avec set -u ?',
            [
              'Pour convertir automatiquement tous les chemins en chemins absolus.',
              'Pour refuser les arguments manquants avec un diagnostic choisi.',
              'Pour empêcher cp de produire une sortie standard.',
            ],
            1,
            'set -u peut interrompre une lecture de paramètre absent. Le contrôle du nombre d’arguments permet d’annoncer le contrat avant d’utiliser les positions.',
          ),
        ],
      ),
      ProfessionalModule(
        'Archives et reprise',
        'tar regroupe les fichiers ; -c crée, -t liste, -x extrait, -z utilise gzip et -f fournit le nom d’archive. '
            'Les fichiers journaux du module de sélection doivent exister et rester stables pendant la capture. '
            'Une archive n’est une preuve de reprise qu’après extraction dans un dossier neuf, comparaison des octets et contrôle des permissions et liens applicables. '
            'Conserve l’archive hors du dossier archivé pour ne pas l’inclure dans elle-même. '
            'Une archive extérieure peut contenir chemins absolus, remontées .. ou liens : examine-la et utilise une extraction isolée sans privilèges, avec des contrôles adaptés au format. '
            'Une somme SHA256 détecte une modification par rapport à une empreinte connue, mais n’authentifie pas seule son origine. '
            'Enregistre le bloc sous archiver-reprendre.sh puis lance bash archiver-reprendre.sh depuis le parent des journaux fictifs. '
            'mktemp -d réserve un dossier neuf : chaque lancement conserve sa propre archive et sa reprise. mkdir sans -p refuse une reprise existante ; '
            '--keep-old-files refuse aussi de remplacer un fichier à l’extraction. Les contrôles explicites arrêtent avant toute annonce de réussite. '
            'En cas d’échec, le dossier affiché reste disponible pour diagnostic ; son existence ne prouve pas une reprise valide.',
        r'''#!/usr/bin/env bash
set -u
if [[ ! -d ./journaux || -L ./journaux ]]; then
  printf '%s\n' 'Dossier journaux ordinaire requis' >&2
  exit 2
fi
atelier=$(mktemp -d './reprise.XXXXXXXX') || exit 1
printf 'Dossier de preuve : %s\n' "$atelier"
archive="$atelier/journaux.tar.gz"
reprise="$atelier/restauration"
tar -czf "$archive" -- journaux || exit 1
tar -tzf "$archive" || exit 1
mkdir -- "$reprise" || exit 1
tar --keep-old-files -xzf "$archive" -C "$reprise" || exit 1
diff -r -- ./journaux "$reprise/journaux" || exit 1
printf '%s\n' 'Reprise des octets vérifiée' ''',
        'Crée journaux avec un fichier fictif puis lance le script : attends code 0 et Reprise des octets vérifiée. Relance-le après modification de ce seul fichier fictif : le nouveau dossier doit différer et l’ancienne archive et l’ancienne reprise doivent garder leurs empreintes. Introduis une différence uniquement dans une reprise et vérifie diff non nul. Dans un autre dossier neuf, tronque une copie de l’archive : tar -tzf doit échouer et empêcher la suite. Teste mkdir sur une reprise existante puis tar --keep-old-files sur un témoin déjà présent : refus et octets conservés. Examine aussi modes et liens sur Unix ; ces contrôles portent sur nos propres archives stables, pas sur la sûreté générale d’une archive extérieure.',
        'Le succès de création d’une archive ne démontre pas que les fichiers attendus y figurent ou seront restaurables.',
        documentTopics: [
          'https://www.gnu.org/software/tar/manual/html_node/Tutorial.html',
          'https://www.gnu.org/software/tar/manual/html_node/Dealing-with-Old-Files.html',
          'https://www.gnu.org/software/coreutils/manual/html_node/mktemp-invocation.html',
        ],
        questions: [
          QuizQuestion(
            'Quelle observation vérifie la reprise des octets attendus ?',
            [
              'Le seul nom .tar.gz de l’archive.',
              'Le code 0 de tar lors de la création seulement.',
              'Une extraction dans un dossier neuf puis comparaison avec les sources stables.',
            ],
            2,
            'La création vérifie une opération différente de la restauration. Compare aussi les modes et liens quand ils font partie du contrat, puis teste une archive endommagée.',
          ),
        ],
      ),
      ProfessionalModule(
        'Livraison et diagnostic shell',
        'Une interface de commande précise arguments, entrée, résultat, diagnostics et codes. '
            'Le projet doit accepter un dossier de journaux et une archive neuve, refuser un chemin invalide ou une cible existante, conserver les sources et vérifier la restauration. '
            'Découpe le traitement en validation, sélection NUL, archive, contrôle puis publication. Un temporaire créé avec mktemp et un trap limitent les restes d’un échec, sans promettre la résistance aux coupures. '
            'bash -n analyse la syntaxe sans exécuter ; bash -x trace les commandes mais peut afficher des données sensibles : n’utilise que les fixtures fictives. '
            'Note locale, version, dépendances et chemins ; ne dépends ni d’un alias ni d’un profil interactif.',
        'bash -n "archiver.sh"\nbash "archiver.sh" --help\n# Tester dans un dossier jetable avec sources conservées.',
        'Livre archiver.sh, --help, fixtures et procédure de restauration. Depuis un dossier neuf, vérifie données usuelles, dossier vide, noms avec espaces, cible préexistante, source absente, archive endommagée et interruption. Compare source et reprise ; distingue code de syntaxe et résultat réel. Les permissions multiutilisateur non testables sur ton système restent un point ouvert avec procédure Unix.',
        'Un script dépendant de la locale ou d’alias interactifs peut changer de comportement hors de la session de développement.',
        documentTopics: [
          'bash-manual-8a850c4b42742e285084',
          'bash-manual-25a6363da8cf18359284',
        ],
        questions: [
          QuizQuestion(
            'bash -n archiver.sh réussit. Quelle vérification reste nécessaire ?',
            [
              'Exécuter les cas du contrat et restaurer réellement les données de test.',
              'Ajouter un alias pour masquer les erreurs.',
              'Compter uniquement les lignes du script.',
            ],
            0,
            'Le contrôle syntaxique ne lance pas la sélection, l’écriture, les refus ou la reprise. Conserve chaque attendu, sortie et code dans le bon environnement.',
          ),
        ],
      ),
    ],
  ),
  'git': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Git 2.28 ou ultérieur (init -b), version exacte notée avec git --version ; Bash et éditeur texte expliqués dans les premiers pas. '
        'Aucun autre cours n’est exigé. Travaille dans des dépôts neufs, avec identité locale fictive et remotes sur disque. '
        'Sauf indication contraire, commence avec un arbre propre et main créé par les premiers pas. '
        'Les réécritures restent sur des branches de laboratoire dont personne ne dépend. '
        'Les commandes s’exécutent sur ordinateur ; le carnet de l’application conserve leur texte.',
    reference: 'https://git-scm.com/docs',
    project: 'Dépôt collaboratif avec corrections, versions et reprise',
    requirements: [
      'Expliquer arbre de travail, index, commits et références.',
      'Construire des changements relisibles et résoudre les conflits avec vérification.',
      'Collaborer sans écraser les contributions et retrouver les objets récupérables.',
      'Livrer historique, version étiquetée et procédure de diagnostic.',
    ],
    modules: [
      ProfessionalModule(
        'Objets et états Git',
        'Git conserve des instantanés choisis, pas une copie automatique de chaque frappe. '
            'L’arbre de travail correspond aux fichiers actuels ; l’index prépare le prochain instantané. git add copie l’état observé à cet instant. '
            'Un blob conserve des octets, un arbre associe noms et objets, et un commit référence un arbre, ses parents et ses métadonnées. '
            'Une branche est une référence mobile vers un commit ; HEAD désigne normalement la branche courante. '
            'diff sans option compare travail et index, --cached compare index et HEAD ; status montre aussi les fichiers non suivis. '
            'Pour un fichier suivi hors conflit, les deux colonnes de git status --short décrivent l’index puis le travail. MM indique une modification à chaque étape. '
            'À la fin des premiers pas, la résolution du conflit est sur destination-tunnel. Garde main à son point de départ pour la future avance rapide. '
            'Dans aventure-git, vérifie avec git status que le travail est propre. Lance git switch -c essais-index main pour créer et rejoindre une branche neuve issue de main. Les commits des deux premiers modules iront sur essais-index.',
        'git status --short\ngit diff\ngit diff --cached',
        'Sur essais-index, ajoute une ligne à aventure.txt et enregistre. Lance git add -- aventure.txt, puis ajoute et enregistre une seconde ligne. '
            'Exécute le bloc. Retrouve MM, la seconde ligne dans git diff et la première dans git diff --cached. '
            'Lance git commit -m "Ajouter la première étape" puis git show HEAD:aventure.txt. Quelle ligne manque encore dans ce commit ? '
            'Sélectionne et valide la seconde avec git add -- aventure.txt puis git commit -m "Ajouter la seconde étape". Vérifie que git status --short est vide. Reste sur essais-index pour la revue locale.',
        'Un fichier modifié après git add ne met pas automatiquement à jour sa version déjà placée dans l’index.',
        documentTopics: [
          'https://git-scm.com/docs/git-add',
          'https://git-scm.com/docs/git-diff',
          'git-manual-2006e081524e7c2812c1',
          'git-manual-3ddc87cb566bcb101604',
        ],
        questions: [
          QuizQuestion(
            'Un fichier affiche MM dans status --short. Que représentent les deux colonnes ?',
            [
              'Deux copies distantes en conflit.',
              'Une modification dans l’index et une autre dans le travail.',
              'Deux nouveaux commits déjà publiés.',
            ],
            1,
            'La première colonne compare l’index à HEAD ; la seconde compare le travail à l’index. Relis les deux diff avant de choisir le prochain commit.',
          ),
        ],
      ),
      ProfessionalModule(
        'Commits et revue locale',
        'Un commit porte une intention cohérente et un contenu que l’on a relu. '
            'git add -p propose des blocs de différences : y sélectionne un bloc, n le laisse et s tente de le découper ; ? affiche l’aide. '
            'Il faut d’abord suivre le fichier, car un fichier neuf non suivi n’offre pas les mêmes blocs. '
            'git diff --cached --check détecte notamment certains défauts d’espaces ; il ne teste pas le comportement du projet. '
            'Relis l’index puis exécute la vérification de contenu avant commit. Un message décrit le changement et sa raison. '
            'Un commit local ne publie rien, et une signature déclarée par user.name ne constitue pas une authentification. '
            'Un chemin passé à Git peut encore être un motif après les citations du shell et --. Pour viser littéralement un nom à crochets, '
            'place --literal-pathspecs avant la sous-commande : git --literal-pathspecs add -- "notes [é1].txt". '
            'Le laboratoire autonome de git-accel-origin-chemins confronte ce nom à un voisin et vérifie l’index avant toute validation.',
        'git add -p\ngit diff --cached --check\ngit diff --cached\ngit commit -m "Valider les quantités reçues"',
        'Dans un fichier suivi d’au moins vingt lignes, modifie deux zones éloignées. Sélectionne un seul bloc avec add -p et confirme par diff --cached et diff. Enregistre deux intentions séparées ; relis chacune avec git show et contrôle les espaces puis le contenu. Refais sans bloc sélectionné : aucune nouvelle version ne doit être inventée. Pour les chemins Unicode à crochets, exécute chemins-litteraux.sh de git-accel-origin-chemins dans son propre dépôt neuf : le voisin doit rester modifié sans entrer dans l’index après la sélection littérale.',
        'Un commit qui mélange plusieurs intentions rend la revue et le retour sur une correction plus difficiles.',
        documentTopics: [
          'https://git-scm.com/docs/git-add#_interactive_mode',
          'https://git-scm.com/docs/git-commit',
          'https://git-scm.com/docs/git#Documentation/git.txt---literal-pathspecs',
        ],
        questions: [
          QuizQuestion(
            'Après add -p, diff --cached contient un seul des deux blocs modifiés. Lequel sera enregistré par commit sans option de chemins ?',
            [
              'Les deux blocs vus dans l’éditeur.',
              'Aucun, car add -p ne peut préparer un commit.',
              'Le bloc présent dans l’index.',
            ],
            2,
            'La sélection partielle change l’index. Le travail peut rester plus récent ; vérifie aussi ce qui n’a pas été sélectionné avant et après le commit.',
          ),
        ],
      ),
      ProfessionalModule(
        'Branches et historique',
        'Créer une branche pose un nom sur le commit courant ; switch la sélectionne et de nouveaux commits feront avancer ce nom. '
            'Après la revue sur essais-index, vérifie que git status --short est vide, puis lance git switch main avant le bloc. Les commits d’exercice restent accessibles sur essais-index. '
            'Les flèches du graphe représentent les parents, donc la causalité, indépendamment des dates et des messages. '
            'HEAD détaché désigne directement un commit : un nouveau commit reste récupérable tant qu’un repère le conserve, mais ne fait avancer aucune branche nommée. '
            'git switch -c nom crée un repère avant de quitter cette exploration. '
            'Un fichier non enregistré peut parfois accompagner switch ; l’état propre utilisé ici évite de confondre branche et modifications locales.',
        'git branch atelier-validation\ngit switch atelier-validation\ngit log --oneline --graph --decorate --all',
        'Le bloc a créé la première branche, atelier-validation. Ajoute un fichier et valide-le sur cette branche. Lance ensuite git switch -c atelier-lecture main pour repartir du même parent. '
            'Ajoute un autre fichier et valide-le. Dessine les deux branches puis compare avec git log --oneline --graph --all. Reviens à main avec git switch main. '
            'Explore ce commit avec git switch --detach HEAD puis crée une branche avec git switch -c exploration avant tout nouveau travail. Termine sur main propre, sans y fusionner les essais.',
        'Le nom de branche ne copie pas les modifications non enregistrées ; certaines peuvent accompagner un changement de branche.',
        documentTopics: [
          'https://git-scm.com/docs/git-branch',
          'https://git-scm.com/docs/git-switch',
          'git-manual-3ddc87cb566bcb101604',
        ],
        questions: [
          QuizQuestion(
            'Que préserve une nouvelle branche créée depuis un commit en HEAD détaché ?',
            [
              'Une référence nommée qui permet de retrouver ce commit.',
              'Une sauvegarde de tous les fichiers non suivis de l’ordinateur.',
              'Le nom du dernier remote contacté.',
            ],
            0,
            'La branche est un repère vers un commit. Elle ne copie ni les fichiers non enregistrés ni les configurations extérieures au dépôt.',
          ),
        ],
      ),
      ProfessionalModule(
        'Fusion et conflits',
        'Depuis une branche courante, merge intègre les commits de l’autre. Une avance rapide déplace seulement la référence ; '
            'une divergence peut créer un commit avec deux parents. En conflit, status indique les chemins non résolus et le fichier conserve les propositions séparées par les marqueurs. '
            'L’exemple des premiers pas a créé destination-pont et destination-tunnel, dont la fusion a été résolue sur destination-tunnel. '
            'Une avance rapide est possible si le commit de main se trouve déjà dans l’histoire de destination-tunnel. Un arbre propre ne garantit pas cette parenté. '
            r'Avant le bloc, lance git merge-base --is-ancestor main destination-tunnel puis lis aussitôt le code avec echo "$?" dans Bash. '
            'Avec 0, poursuis depuis main propre. Avec 1, arrête-toi et examine git log --oneline --graph --all pour retrouver les branches qui ont avancé. Tout autre code signale une erreur, par exemple une branche absente. '
            'Pour une nouvelle fusion conflictuelle, choisis le contenu, enlève les marqueurs, teste, puis add et commit terminent l’opération. '
            'merge --abort abandonne une fusion en cours ; pars d’un arbre propre pour ne pas compliquer la conservation de modifications antérieures.',
        'git switch main\ngit status --short\ngit merge --ff-only destination-tunnel\ngit show HEAD:itineraire.txt\ngit log --oneline --graph --all --decorate',
        'Après le bloc, vérifie que main et destination-tunnel désignent le même commit et que itineraire.txt contient la décision des premiers pas. '
            'Crée ensuite deux branches neuves depuis ce même main. Sur chacune, remplace la même ligne de ce fichier par une destination différente et valide. '
            'Depuis la seconde, tente git merge --ff-only suivi du nom de la première. Après le refus, relance sans --ff-only pour observer le conflit. Essaie git merge --abort puis refais la fusion et résous-la. Vérifie les deux parents avec git show --no-patch --format=%P HEAD et le contenu sans marqueurs.',
        'Une fusion sans conflit textuel peut encore introduire une incompatibilité entre fonctions modifiées séparément.',
        documentTopics: [
          'git-manual-29fa3555e575a8a23241',
          'git-manual-e944548c572e54173c24',
          'git-manual-b1e13547d9c7a13b3874',
          'git-manual-47cd7ae68f5483b0e6aa',
          'bash-manual-15c082b4b5bf2455919d',
        ],
        questions: [
          QuizQuestion(
            'merge --ff-only refuse une divergence. Quelle suite conserve les deux intentions ?',
            [
              'Écraser la branche reçue sans la lire.',
              'Examiner le graphe puis choisir et vérifier une intégration adaptée.',
              'Retirer les fichiers non suivis pour forcer l’avance rapide.',
            ],
            1,
            'Le refus dit que le simple déplacement de référence est impossible. Il demande une décision d’intégration, pas une suppression de travail.',
          ),
          QuizQuestion(
            'Sur main propre, git merge-base --is-ancestor main destination-tunnel renvoie 1. Que sais-tu avant de lancer la fusion ?',
            [
              'Le fichier itineraire.txt contient encore des marqueurs de conflit.',
              'La branche destination-tunnel est introuvable.',
              'Le commit de main ne figure pas dans l’histoire de destination-tunnel.',
            ],
            2,
            'Le test cherche le premier commit parmi les ancêtres du second. Le code 1 exclut cette parenté. Il ne prédit aucun conflit de texte. Une référence inconnue donnerait un code différent de 0 et de 1.',
          ),
        ],
      ),
      ProfessionalModule(
        'Remotes et synchronisation',
        'Un remote est un nom associé à un autre dépôt, même sur le disque local. '
            'init --bare crée un dépôt destiné aux échanges, sans arbre de travail. clone crée un dossier de travail et configure origin ; '
            'le dépôt initial vide doit recevoir un premier commit avant de devenir un point de départ utile au second clone. '
            '-C indique à Git dans quel dossier agir ; les commandes ci-dessous se lancent dans un dossier neuf de collaboration. '
            'push -u publie main et enregistre son amont. fetch récupère objets et références origin/main sans intégrer à main. '
            'HEAD..origin/main désigne les commits accessibles au suivi distant mais pas à HEAD ; diff à trois points compare depuis l’ancêtre commun. '
            'Un push non fast-forward est un refus utile : récupère, relis et intègre au lieu d’écraser le travail reçu.',
        r'''git init --bare --initial-branch=main partage.git
git clone partage.git alice
git -C alice config user.name Alice
git -C alice config user.email alice@example.test
printf '%s\n' 'Version initiale' > alice/carnet.txt
git -C alice add carnet.txt
git -C alice commit -m "Initialiser le carnet"
git -C alice push -u origin main
git clone partage.git bob
git -C bob config user.name Bob
git -C bob config user.email bob@example.test
git -C bob remote -v
git -C bob fetch origin
git -C bob log --oneline HEAD..origin/main''',
        'Après ce bloc, ajoute un fichier distinct et un commit dans chaque clone. Alice pousse d’abord ; attends le refus du push de Bob. Dans Bob, fetch puis log HEAD..origin/main doivent montrer le commit d’Alice sans effacer celui de Bob. Lance merge origin/main, vérifie les deux fichiers puis push. Alice fetch puis merge --ff-only origin/main doit retrouver exactement les deux contributions.',
        'Confondre la branche locale et origin/main conduit à croire qu’une synchronisation a déjà eu lieu.',
        documentTopics: [
          'git-manual-f81f80e0023d67a82474',
          'git-manual-61353a4685be9e82e5a1',
          'git-manual-1fbbe2bd6a6afadb0987',
        ],
        questions: [
          QuizQuestion(
            'Après fetch, origin/main a avancé mais main est inchangée. Quelle conclusion est correcte ?',
            [
              'Le contenu distant a forcément été fusionné dans le travail.',
              'Le dernier commit local a été supprimé.',
              'Les références de suivi ont été actualisées ; l’intégration locale reste à décider.',
            ],
            2,
            'fetch récupère objets et références. Le laboratoire compare les graphes et intègre ensuite le travail reçu sans masquer un push refusé.',
          ),
        ],
      ),
      ProfessionalModule(
        'Rebase et réécriture',
        'Un rebase rejoue les changements d’une branche sur une autre base ; les nouveaux parents changent les identifiants des commits rejoués. '
            'Crée rebase-essai depuis main propre, ajoute un fichier et un commit ; sur main ajoute un autre fichier et un commit. '
            'Reviens à rebase-essai pour le bloc. En conflit, édite et vérifie, add puis rebase --continue ; --abort revient au point de départ et --skip retire le changement courant, ce qui demande une justification. '
            'Le rebase interactif permet aussi de réordonner ou regrouper des commits personnels ; une nouvelle histoire nécessite une nouvelle revue. '
            'Une branche déjà publiée ou utilisée par autrui ne se réécrit pas sans coordination. Même --force-with-lease dépend du suivi observé ; ce n’est pas une protection universelle contre toutes les pertes.',
        'git switch rebase-essai\ngit log --oneline --graph --all\ngit rebase main\ngit log --oneline --graph --all\ngit diff main...rebase-essai',
        'Avant rebase, conserve une branche rebase-avant au même commit. Après, compare parents et contenu. Sur une seconde branche merge-essai créée depuis rebase-avant, intègre main avec merge : attends un contenu équivalent et un graphe différent. Provoque un conflit séparément et teste --abort. Aucun push forcé n’est requis.',
        'Réécrire une branche déjà utilisée par d’autres peut les obliger à réconcilier des historiques divergents.',
        documentTopics: [
          'git-manual-c515ad8056d6cae9488f',
          'git-manual-82f092728d088bb742af',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi un rebase change-t-il généralement les IDs des commits rejoués ?',
            [
              'Leurs parents et donc leur contenu d’objet commit changent.',
              'Git renomme automatiquement tous les fichiers.',
              'Le tag main est un compteur de commandes.',
            ],
            0,
            'L’identité du commit inclut ses liens de parenté. Le contenu final des fichiers peut rester équivalent malgré une histoire différente, qui doit être revue avant partage.',
          ),
        ],
      ),
      ProfessionalModule(
        'Annulation et récupération',
        'revert ajoute un commit qui inverse un changement enregistré ; il préserve l’histoire publiée. '
            'Dans le premier bloc, on crée puis annule un ajout fictif. HEAD désigne le dernier commit réel et --no-edit garde le message proposé. '
            'La seconde expérience crée un commit en HEAD détaché puis retourne sur main : il ne reste plus sous une branche nommée. '
            'reflog montre les mouvements locaux récents ; après ce seul retour, HEAD@{1} désigne ici le commit quitté. '
            'show vérifie son vrai contenu avant branch recuperation. Si d’autres mouvements sont intervenus, lis le reflog et remplace le sélecteur par l’ID réellement observé et contrôlé. '
            'Le reflog expire et les objets peuvent être nettoyés ; il ne protège pas un fichier jamais enregistré, un secret révoqué trop tard ni la perte du disque.',
        r'''printf '%s\n' 'Ajout à annuler' > annulation.txt
git add annulation.txt
git commit -m "Ajouter le témoin"
git revert --no-edit HEAD
git status --short
git switch --detach HEAD
printf '%s\n' 'À retrouver' > retrouve.txt
git add retrouve.txt
git commit -m "Témoin détaché"
git switch main
git reflog --date=iso -5
git show 'HEAD@{1}:retrouve.txt'
git branch recuperation 'HEAD@{1}'
git show recuperation:retrouve.txt''',
        'Sur un main propre de laboratoire, vérifie que revert retire annulation.txt par un nouveau commit ; le commit original reste dans log. Après récupération, retrouve les octets de retrouve.txt sous recuperation alors qu’il est absent sur main. Contrôle qu’aucun ID littéral inventé n’est nécessaire. Ne lance ni expiration ni nettoyage d’objets pour cet exercice.',
        'Le reflog n’est ni une sauvegarde distante ni une garantie de récupération des fichiers jamais enregistrés.',
        documentTopics: [
          'git-manual-e5a1ae8000b553c1bbed',
          'git-manual-7d18a14c376b238aab4a',
        ],
        questions: [
          QuizQuestion(
            'Quel effet distingue revert d’un simple déplacement de référence ?',
            [
              'revert retire tous les reflogs du dépôt.',
              'revert ajoute un commit compensateur dans l’historique.',
              'revert retrouve automatiquement les fichiers jamais enregistrés.',
            ],
            1,
            'Le commit original reste accessible et un nouveau commit inverse son effet. La récupération d’un objet quitté se contrôle séparément par reflog et par son contenu réel.',
          ),
        ],
      ),
      ProfessionalModule(
        'Diagnostic par historique',
        'bisect cherche le premier changement qui fait passer un test de bon à mauvais dans un intervalle choisi. '
            'Le bloc constitue un dépôt séparé : tarif.txt vaut 10, puis devient 12 alors que le contrat exige encore 10. '
            'Les deux commits vides intercalés représentent des évolutions sans effet sur ce contrat. '
            'Le programme de test est grep -qx 10 tarif.txt : -x exige la ligne entière et -q conserve seulement le statut. '
            'bisect start dernier mauvais premier bon initialise les bornes ; run exécute le test à chaque candidat. '
            'Code 0 signifie bon, 1 à 127 sauf 125 signifie mauvais, 125 demande de passer un commit non testable ; une erreur de l’outil doit être séparée du défaut recherché. '
            'log et blame localisent le changement mais ne donnent pas seuls son intention. bisect reset restaure la position initiale.',
        r'''git init -b main diagnostic
git -C diagnostic config user.name Diagnostic
git -C diagnostic config user.email diagnostic@example.test
printf '%s\n' 10 > diagnostic/tarif.txt
git -C diagnostic add tarif.txt
git -C diagnostic commit -m "Tarif conforme"
git -C diagnostic tag bon
git -C diagnostic commit --allow-empty -m "Documentation"
printf '%s\n' 12 > diagnostic/tarif.txt
git -C diagnostic commit -am "Défaut tarifaire"
git -C diagnostic commit --allow-empty -m "Présentation"
git -C diagnostic bisect start HEAD bon
git -C diagnostic bisect run grep -qx 10 tarif.txt
git -C diagnostic bisect log
git -C diagnostic bisect reset
git -C diagnostic log -p -- tarif.txt
git -C diagnostic blame -- tarif.txt''',
        'Attends que bisect désigne le commit Défaut tarifaire. Relie son vrai ID au diff 10 vers 12, conserve le test et le bisect log. Refais manuellement avec start, good bon, bad HEAD puis good/bad après chaque exécution du test ; termine par reset. Explique pourquoi un outil grep absent ou un défaut intermittent invaliderait cette recherche.',
        'Une version qui échoue à compiler pour une autre raison ne prouve pas que le défaut recherché y est présent.',
        documentTopics: [
          'git-manual-783d3e0a9b995bafe730',
          'git-manual-43209f969984044a9612',
        ],
        questions: [
          QuizQuestion(
            'Dans bisect run, que signifie le code 125 du test ?',
            [
              'Le premier mauvais commit a nécessairement été trouvé.',
              'Le test a réussi pour le commit courant.',
              'Le commit courant ne peut pas être classé et doit être passé.',
            ],
            2,
            '0 classe bon ; les codes 1 à 127 sauf 125 classent mauvais. Prépare un test déterministe et distingue une panne de l’outil du défaut recherché.',
          ),
        ],
      ),
      ProfessionalModule(
        'Ignorés, secrets et taille',
        'Les motifs de .gitignore évitent de proposer certains fichiers non suivis ; ils ne retirent ni l’index ni les anciens commits. '
            'git ls-files montre ce qui est suivi et check-ignore -v explique la règle qui ignore un chemin. '
            'Prépare .gitignore avec la ligne configuration.locale et crée ce fichier avec une valeur strictement fictive. '
            'Teste ensuite un fichier déjà suivi avant d’ajouter sa règle : il reste suivi. git rm --cached -- chemin peut retirer seulement son suivi futur, après revue, sans effacer son contenu de travail. '
            'Un vrai secret exposé doit être révoqué ou tourné d’abord ; nettoyer une branche ne supprime pas les clones ni caches. '
            'Les gros binaires répétés gonflent les objets ; mesure avec count-objects -vH et décide d’un stockage adapté avant publication.',
        'git ls-files\ngit check-ignore -v -- "configuration.locale"\ngit status --ignored --short',
        'Teste fichier ignoré non suivi, fichier déjà suivi puis fichier retiré de l’index, en comparant ls-files et status --ignored --short. N’utilise que FAUX_SECRET_SANS_VALEUR. Vérifie avec git show sur l’ancien commit pourquoi l’historique conserve encore cette valeur ; documente séparément révocation et nettoyage coordonné.',
        'Supprimer un fichier dans le dernier commit ne retire pas son contenu des commits précédents.',
        documentTopics: [
          'https://git-scm.com/docs/gitignore',
          'https://git-scm.com/docs/git-check-ignore',
        ],
        questions: [
          QuizQuestion(
            'Un fichier suivi est ajouté à .gitignore. Que devient-il ?',
            [
              'Il reste suivi et ses versions précédentes restent dans l’historique.',
              'Ses objets sont effacés de tous les clones.',
              'Sa valeur est automatiquement révoquée si c’est un secret.',
            ],
            0,
            'Les règles concernent surtout les fichiers non suivis. Retrait de suivi futur, nettoyage d’historique et révocation d’une capacité exposée sont trois actions différentes.',
          ),
        ],
      ),
      ProfessionalModule(
        'Versions et collaboration',
        'Une livraison associe un commit, ses essais et une description des changements. '
            'Un tag annoté crée un objet contenant nom, message et auteur, lié ici au commit courant ; le nom seul ne garantit ni signature ni tests. '
            'git archive exporte les fichiers suivis à ce point, sans le dossier .git, sans les fichiers non suivis et sans les données d’un service extérieur. '
            'Un sous-module reste un dépôt distinct : le superprojet enregistre un gitlink et .gitmodules, pas les fichiers internes comme des fichiers ordinaires. '
            'Pour un dépôt local de laboratoire, protocol.file.allow est un réglage limité à chaque appel : répète -c protocol.file.allow=always sur submodule update après submodule add ; il ne persiste pas et ne doit pas devenir une configuration globale. '
            'Dans un clone neuf, un appel -c protocol.file.allow=never peut d’abord établir le refus attendu, puis l’appel autorisé doit être borné au chemin identifié et comparé au vrai commit de la dépendance. '
            'Réalise le projet avec les deux clones du laboratoire : contributions indépendantes, conflit expliqué, refus de push, correction par revert et récupération contrôlée. '
            'À la revue, une autre personne doit retrouver l’intention et reproduire les observations depuis les consignes. '
            'Si une erreur touche la version, crée une nouvelle version au lieu de déplacer silencieusement le tag déjà communiqué.',
        'git tag -a v0.1.0 -m "Version de laboratoire vérifiée"\ngit show v0.1.0\ngit archive --format=zip --output=livraison-test.zip v0.1.0',
        'Depuis deux clones neufs du remote local, reproduis contributions, conflit, tests, push refusé puis intégration sans perte. Étiquette le résultat vérifié et extrais livraison-test.zip dans un dossier neuf : compare chaque fichier suivi au commit et explique les éléments absents de l’archive. Livre graphe, commandes, codes attendus/obtenus et procédure de reprise ; un tag seul ne valide pas ce projet.',
        'Un nom de tag ne prouve ni l’exécution des tests ni l’identité du contenu d’un binaire construit séparément.',
        documentTopics: [
          'git-manual-bf24bf1d7c67c1bda2d4',
          'https://git-scm.com/docs/git-archive',
          'git-manual-d30b475a39c7ae3b8353',
          'https://git-scm.com/docs/gitsubmodules',
        ],
        questions: [
          QuizQuestion(
            'Que contient git archive pour une version donnée ?',
            [
              'Le reflog et tous les fichiers non suivis du poste.',
              'Les fichiers suivis de l’arbre sélectionné, sous réserve des attributs d’export.',
              'Tous les volumes des services utilisés par le projet.',
            ],
            1,
            'L’archive décrit un arbre versionné. Les données extérieures et l’état local du dépôt exigent d’autres procédures ; compare l’export au commit réellement étiqueté.',
          ),
        ],
      ),
    ],
  ),
  'powershell': ProfessionalProgram(
    prerequisites: [],
    environment:
        r'PowerShell 7.x, version exacte donnée par $PSVersionTable, compte sans droits administrateur et dossiers neufs. '
        'Les premiers pas expliquent commandes, fichiers, variables, objets et pipeline sans autre cours requis. '
        'Enregistre les scripts en UTF-8 puis lance pwsh -NoProfile -File chemin.ps1 ; respecte la stratégie locale, '
        'sans la désactiver globalement. Windows PowerShell 5.1 est un autre environnement : encodages, JSON '
        'et passage des arguments natifs peuvent différer. Pester est facultatif ; garde des assertions exécutables '
        'sans installation. Les essais se font dans PowerShell sur ordinateur, le carnet conserve leur texte.',
    reference: 'https://learn.microsoft.com/powershell/',
    project: 'Inventaire local et rapport JSON reproductible',
    requirements: [
      'Manipuler des objets, types et collections sans parser leur affichage.',
      'Valider paramètres, chemins et erreurs avant d’appliquer les changements.',
      'Exporter et relire un rapport avec encodage et schéma définis.',
      'Livrer aide, tests et comportement prévisible lors d’un échec.',
    ],
    modules: [
      ProfessionalModule(
        'Objets et découverte',
        'Une cmdlet Verbe-Nom reçoit des paramètres et peut produire des objets. '
            'Get-Command trouve les commandes, Get-Help leur syntaxe et Get-Member le type de leurs résultats. '
            'Un objet fichier expose Name, FullName, Length et LastWriteTime ; Length mesure des octets. '
            'Select-Object choisit des propriétés et peut construire une projection, tandis que Format-Table produit des objets de présentation réservés à l’écran. '
            'Une méthode effectue une opération ; une propriété décrit une valeur. Get-Member n’a rien à décrire si aucun objet ne lui arrive : crée un fichier fictif avant l’exploration, plutôt que d’inventer un résultat. '
            'Le fournisseur FileSystem est celui des fichiers ; d’autres fournisseurs, comme Env:, exposent d’autres contrats.',
        'Get-ChildItem -LiteralPath . -File | Get-Member\nGet-ChildItem -LiteralPath . -File | Select-Object Name, Length',
        'Dans le dossier préparé aux premiers pas, compare Get-Member puis Select-Object Name, Length sur message.txt et vide.txt. Attends des objets fichiers puis des projections contenant seulement ces propriétés ; relis les types. Teste aussi un dossier vide et explique l’absence d’entrée pour Get-Member. Ne sérialise pas Format-Table.',
        'Format-Table produit des objets de mise en forme, pas les enregistrements métier attendus pour un export.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/get-member',
        ],
        questions: [
          QuizQuestion(
            'Où placer Format-Table lorsqu’un inventaire doit aussi être exporté en JSON ?',
            [
              'Avant Where-Object pour produire des fichiers plus courts.',
              'Avant Select-Object pour conserver les FileInfo.',
              'À la fin du seul chemin d’affichage.',
            ],
            2,
            'Les objets de présentation ne sont pas le schéma métier. Garde les propriétés structurées pour le calcul et l’export, puis formate uniquement leur vue écran.',
          ),
        ],
      ),
      ProfessionalModule(
        'Pipeline et filtres',
        r'Le pipeline transmet chaque objet ; $_ est l’objet courant à l’intérieur du bloc. '
            'Where-Object évalue la condition entre accolades pour chaque fichier. Ici, Length est un nombre d’octets, donc -gt 0 signifie « strictement supérieur à zéro ». -eq teste l’égalité. '
            'ForEach-Object transforme une entrée et peut produire zéro ou plusieurs sorties. '
            '-Filter de Get-ChildItem est appliqué par le fournisseur : il réduit les objets créés, tandis que Where-Object travaille après leur lecture. '
            'Le motif *.log sélectionne les noms qui finissent par .log. Le filtre suivant laisse passer les fichiers non vides. '
            'Ajoute | Measure-Object -Property Length -Sum à la dernière ligne pour compter les valeurs reçues dans Count et additionner leurs octets dans Sum. '
            'La présentation avec unités ou colonnes n’est pas la valeur numérique ; garde Length comme donnée avant de formater.',
        'Get-ChildItem -LiteralPath . -File -Filter \'*.log\' |\n  Where-Object { \$_.Length -gt 0 } |\n  Select-Object Name, Length',
        'Dans un dossier neuf, crée vide.log vide, puis note.log et note.txt avec du texte. Note leurs tailles avec Get-ChildItem -File | Select-Object Name, Length. '
            'Lance la première ligne du bloc sans la barre finale, puis les deux premières sans la dernière barre. Quels noms disparaissent à chaque étape ? '
            'Lance le bloc entier avec la mesure. Attends Count égal à 1 et Sum égal à la taille de note.log. Recommence avec seulement vide.log. Vérifie que le filtre ne transmet aucun fichier. Si la mesure ne produit aucun objet, consigne cette absence sans lui attribuer une somme. '
            'Avec deux journaux non vides, compare le compte et la somme aux tailles relevées. Remplace enfin -Filter par un premier Where-Object qui teste la propriété Extension. Retrouves-tu les mêmes noms avant le test de taille ?',
        'Une propriété affichée avec une unité ne doit pas être comparée comme du texte si sa valeur réelle est numérique.',
        documentTopics: [
          'powershell-manual-803ea1589e5fcfdddb35',
          'powershell-manual-e867643a88dbd8f1e5fe',
          'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-childitem?view=powershell-7.6',
          'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/measure-object?view=powershell-7.6',
        ],
        questions: [
          QuizQuestion(
            r'Dans Where-Object { $_.Length -gt 0 }, quelle donnée est comparée ?',
            [
              'La propriété numérique Length de l’objet courant.',
              'La largeur de la colonne Length à l’écran.',
              'Le nombre de lettres dans son chemin.',
            ],
            0,
            'Le pipeline conserve les objets. Le filtre n’efface aucun fichier : il choisit seulement les objets transmis à la suite.',
          ),
          QuizQuestion(
            'vide.log, note.log et note.txt mesurent respectivement 0, 6 et 8 octets. Quels Count et Sum obtiens-tu après les deux filtres et la mesure de Length ?',
            [
              'Count vaut 2 et Sum vaut 6.',
              'Count vaut 1 et Sum vaut 6.',
              'Count vaut 2 et Sum vaut 14.',
            ],
            1,
            'Le motif *.log exclut note.txt. La condition sur Length écarte vide.log. Il reste un objet dont la taille est de 6 octets.',
          ),
        ],
      ),
      ProfessionalModule(
        'Variables et interpolation',
        r'L’affectation $nom = valeur conserve une valeur dans la portée courante. '
            r'Les chaînes doubles interpolent les variables ; les simples gardent leur texte. Une propriété dans une chaîne exige une sous-expression $($objet.Propriete), contrairement à un simple nom de variable. '
            '@(...) collecte les sorties dans un tableau, même vide ; .Count en compte les éléments. '
            'Une variable PowerShell contient un objet et son type peut influencer conversion et comparaison : [int]"12" est un entier, "12" reste du texte. '
            'Une conversion ne remplace pas une validation métier ; [int] refuse un texte non numérique mais autorise des nombres hors de ton domaine. '
            r'N’écrase ni $HOME ni les variables automatiques de l’environnement.',
        '\$rapport = "inventaire.json"\n\$fichiers = @(Get-ChildItem -LiteralPath . -File)\n"Nombre : \$(\$fichiers.Count)"',
        'Compose un message contenant dossier, Count et somme des Length. Compare texte simple, interpolation et sous-expression avant exécution ; teste tableau vide, un fichier accentué et plusieurs fichiers. Explique pourquoi le message est une présentation et pourquoi les propriétés numériques doivent rester disponibles pour l’export.',
        'Une propriété écrite directement après une variable dans une chaîne n’est pas forcément évaluée comme une expression.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_quoting_rules',
        ],
        sections: [
          LessonSection(
            'Tester un inventaire sans créer de fichiers',
            'Chaque objet représente un fichier et sa taille en octets. Le premier appel compte zéro fichier. Le deuxième compte un fichier de zéro octet. Le dernier compte deux fichiers pour 12 octets. Remplace les objets par le tableau de Get-ChildItem et vérifie la somme sur un dossier connu.',
            code: r'''function Mesurer-Inventaire([array]$Fichiers) {
  [long]$octets = 0
  foreach ($f in $Fichiers) { $octets += $f.Length }
  [pscustomobject]@{ Nombre = $Fichiers.Count; Octets = $octets }
}
$vide = [pscustomobject]@{ Name = 'été.txt'; Length = 0 }
$note = [pscustomobject]@{ Name = 'note.txt'; Length = 12 }
Mesurer-Inventaire -Fichiers @()
Mesurer-Inventaire -Fichiers @($vide)
Mesurer-Inventaire -Fichiers @($vide, $note)''',
          ),
        ],
        questions: [
          QuizQuestion(
            r'Quelle forme interpole explicitement Count dans une chaîne double ?',
            [
              r'"Nombre : $fichiers.Count"',
              r'"Nombre : $($fichiers.Count)"',
              r"""'Nombre : $($fichiers.Count)'""",
            ],
            1,
            'La sous-expression évalue la propriété avant de l’insérer. Les simples citations restent littérales ; le point écrit après une variable simple n’évalue pas automatiquement le membre dans cette chaîne.',
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et paramètres',
        'function regroupe un traitement nommé ; param déclare ses entrées. [CmdletBinding()] active les paramètres communs des fonctions avancées, '
            '[Parameter(Mandatory)] exige une valeur et [ValidateRange] borne le domaine avant le corps. '
            'Le type peut convertir l’entrée : cela doit être accepté et documenté, ou refusé par une validation plus stricte. '
            'Toute expression non capturée alimente la sortie de succès, même avant return. Utilise Write-Verbose pour les diagnostics facultatifs et conserve uniquement les objets attendus sur le flux de succès. '
            'Une variable locale à la fonction n’est pas automatiquement une configuration globale. '
            'Le contrat ci-dessous accepte des entiers de 0 à 1000 et produit exactement un entier doublé.',
        r'''function Get-Double {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory)]
    [ValidateRange(0, 1000)]
    [int]$Nombre
  )
  Write-Verbose "Calcul du double"
  $Nombre * 2
}
Get-Double -Nombre 6''',
        'Vérifie 0, 6 et 1000 puis les refus -1, 1001 et texte non numérique. Collecte @(Get-Double -Nombre 6 -Verbose).Count : attends un seul objet de succès malgré le diagnostic. Ajoute volontairement une chaîne non capturée pour montrer la pollution, puis corrige-la avec Write-Verbose. Explique conversion et validation.',
        'Un message de diagnostic envoyé sur le flux de succès peut être interprété comme une donnée du résultat.',
        documentTopics: ['powershell-manual-63d2f7b1beba971b6db9'],
        questions: [
          QuizQuestion(
            'Une fonction écrit "début" puis return 12. Que reçoit normalement son flux de succès ?',
            [
              'Seulement 12, car return efface les sorties antérieures.',
              'Aucun objet avant une commande Write-Output explicite.',
              'La chaîne début puis le nombre 12.',
            ],
            2,
            'Une expression non capturée produit une sortie. Utilise un flux de diagnostic adapté et vérifie nombre et type des objets réellement retournés.',
          ),
        ],
      ),
      ProfessionalModule(
        'Collections et absence',
        'Une commande peut renvoyer zéro, un ou plusieurs objets ; @() stabilise le contrat de collection. '
            r'$null représente une absence ; @(), "" et 0 représentent respectivement tableau vide, texte vide et nombre zéro. '
            'if teste une condition, foreach parcourt une collection et les indices commencent à zéro : vérifie Count avant [0]. '
            'Une hashtable @{ cle = valeur } associe des clés à des valeurs ; [ordered] garde l’ordre d’insertion pour la présentation et [pscustomobject] crée des propriétés nommées. '
            'Un tableau se développe dans le pipeline, donc l’enveloppe publique d’un rapport doit porter un champ tableau explicite. '
            'Un objet FileInfo contient aussi des données observées à un instant ; relis le fichier ou rafraîchis l’objet après mutation au lieu de supposer une surveillance permanente.',
        '\$fichiers = @(Get-ChildItem -LiteralPath . -File)\nif (\$fichiers.Count -eq 0) { Write-Verbose "Aucun fichier" }',
        r'Prépare dossiers avec zéro, un et trois fichiers. Retourne pour chacun [pscustomobject]@{ version = 1; fichiers = @(...) }. Attends toujours un objet rapport et un champ fichiers collection. Parcours-le avec foreach, puis teste $null, chaîne vide et zéro séparément. Vérifie que [0] n’est pas demandé quand Count vaut 0.',
        'Une hypothèse de tableau peut échouer quand un appel renvoie un seul objet non enveloppé.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_arrays',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi collecter @(Get-ChildItem ...) pour un contrat de collection ?',
            [
              'Pour garder une forme tableau avec zéro, un ou plusieurs résultats.',
              'Pour transformer automatiquement tous les fichiers en texte.',
              'Pour rendre les objets immuables sur le disque.',
            ],
            0,
            'L’enveloppe stabilise Count et l’export. Elle ne remplace pas les validations de contenu et ne surveille pas les mutations ultérieures des fichiers.',
          ),
        ],
      ),
      ProfessionalModule(
        'Erreurs et programmes natifs',
        'try/catch intercepte les erreurs terminales ; -ErrorAction Stop convertit ici une erreur de cmdlet non terminale pour emprunter catch. '
            'finally effectue le nettoyage prévu même en cas d’erreur gérée, sans garantie face à une coupure du processus. '
            'throw propage un refus et ne doit pas être suivi d’un faux résultat par défaut. '
            r'Une commande native lance un programme distinct. Après son exécution, $LASTEXITCODE indique son code numérique. $? indique seulement si la dernière commande a réussi. Lis le code immédiatement. '
            'Le comportement des erreurs natives dépend de la version et des préférences, donc try seul ne suffit pas. '
            'Les flux succès, erreur, avertissement, verbose, debug et information répondent à des usages distincts ; fusionner 2>&1 peut mélanger ErrorRecord et objets métier. '
            'Dans le bloc, -Raw lit le contenu du fichier en une seule chaîne. Le bloc catch traite une erreur de lecture. '
            'Pour le second essai, pwsh lance un autre processus PowerShell. Dans son propre fichier de script, exit 7 termine ce processus avec le code 7. La console de départ reste ouverte.',
        r'''$chemin = 'message.txt'
try {
  $texte = Get-Content -LiteralPath $chemin -Raw -ErrorAction Stop
  [pscustomobject]@{ chemin = $chemin; texte = $texte }
} catch {
  throw "Lecture impossible : $($_.Exception.Message)"
}''',
        r'Teste message.txt, vide.txt puis un nom absent en modifiant $chemin dans la première ligne avant chaque essai. Seul le chemin absent doit provoquer le refus de lecture. '
            'Enregistre ensuite la seule ligne exit 7 dans un nouveau fichier code-retour.ps1. Dans ta console PowerShell 7, lance pwsh -NoProfile -File ./code-retour.ps1. '
            r'Lis aussitôt $LASTEXITCODE. Remplace 7 par 0 dans le fichier et recommence. Compare les deux codes malgré le même silence à l’écran. Si le processus ou le script ne démarre pas, conserve le diagnostic. '
            'Après le module JSON, reprends le bloc en ajoutant une conversion avec ConvertFrom-Json -ErrorAction Stop et distingue une syntaxe invalide d’une lecture impossible.',
        'Un code de sortie natif non nul ne devient pas automatiquement une exception dans toutes les versions et configurations.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_try_catch_finally',
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_automatic_variables#lastexitcode',
          'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_pwsh?view=powershell-7.6',
          'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-content?view=powershell-7.6',
        ],
        questions: [
          QuizQuestion(
            'Une cmdlet produit une erreur non terminale. Quel paramètre permet ici à catch de l’intercepter ?',
            [
              '-Verbose, qui transforme tous les messages en erreurs.',
              '-ErrorAction Stop sur cette commande.',
              '-Raw, qui supprime les erreurs de lecture.',
            ],
            1,
            'ErrorAction Stop modifie ce traitement d’erreur. Pour un programme natif, contrôle aussi son code immédiatement ; un ancien objet de résultat ne prouve pas une nouvelle lecture réussie.',
          ),
          QuizQuestion(
            'Le processus pwsh lancé avec -File a exécuté exit 7 sans afficher de texte. Où la console de départ retrouve-t-elle ce 7 juste après l’appel ?',
            [
              r'Dans $?, qui contient le code numérique exact.',
              'Dans la longueur du texte produit par le script.',
              r'Dans $LASTEXITCODE, qui conserve le code du programme lancé.',
            ],
            2,
            r'Le processus enfant renvoie un code même si sa sortie est vide. $LASTEXITCODE conserve le nombre 7. La variable $? indique seulement un succès ou un échec.',
          ),
        ],
      ),
      ProfessionalModule(
        'Chemins et fichiers',
        'Un chemin relatif dépend de Get-Location ; Resolve-Path confirme une cible existante et Join-Path assemble selon le fournisseur. '
            '-LiteralPath évite les motifs tels que [abc] quand ce paramètre est disponible. '
            'Test-Path vérifie une observation mais ne réserve pas une cible contre un autre processus. '
            'L’écriture doit fixer encodage et politique d’écrasement : sous PowerShell 7, utf8 signifie UTF-8 sans BOM, tandis que Windows PowerShell 5.1 utilise d’autres valeurs par défaut. '
            'Pour publier un fichier neuf sans remplacement, prépare dans le même dossier une sortie temporaire validée puis utilise une opération qui refuse une destination existante. '
            'Le projet exclut son propre rapport de l’inventaire et ne suit pas automatiquement tous les liens récursifs.',
        r'''$dossier = (Get-Location).Path
$cible = Join-Path -Path $dossier -ChildPath 'message.txt'
Test-Path -LiteralPath $dossier -PathType Container
Get-Item -LiteralPath $cible -ErrorAction Stop
Get-Content -LiteralPath $cible -Raw -ErrorAction Stop''',
        'Crée des noms neufs avec espace et crochets ; compare -Path et -LiteralPath sans modifier d’autre fichier. Dans le projet, exporte vers un nom neuf puis simule une erreur avant publication : le dernier rapport valide doit conserver son empreinte. Teste destination préexistante et destination répertoire, sans te fier à Test-Path comme verrou.',
        'Utiliser un paramètre qui interprète les jokers peut sélectionner un ensemble de fichiers différent du chemin saisi.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.management/get-content',
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_character_encoding',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi employer -LiteralPath pour un fichier nommé rapport[1].txt ?',
            [
              'Pour interdire sa lecture si le fichier est vide.',
              'Pour convertir automatiquement ses octets en ASCII.',
              'Pour traiter les crochets comme une partie du nom.',
            ],
            2,
            'Un paramètre de chemin à jokers peut interpréter [1] comme un motif. LiteralPath protège la sélection, mais ne réserve pas une destination contre un autre processus.',
          ),
        ],
      ),
      ProfessionalModule(
        'JSON et contrats',
        'JSON représente objet, tableau, texte, nombre, booléen et null. '
            'ConvertTo-Json -InputObject reçoit le rapport entier ; -Depth doit couvrir la structure réellement imbriquée. '
            'ConvertFrom-Json relit la syntaxe mais ne valide pas le schéma métier. Vérifie version, présence et type des champs, compte des fichiers et tailles non négatives. '
            'Le champ fichiers reste un tableau même vide ou unique. Si tu sérialises directement un tableau, -NoEnumerate de ConvertFrom-Json sous PowerShell 7 conserve son enveloppe. '
            'Les dates, nombres et noms doivent être comparés comme données ; une forme d’affichage ou une profondeur tronquée ne constitue pas le même contrat. '
            'L’exemple donne une enveloppe versionnée minimale à étendre avec les projections Name et Length déjà apprises.',
        '\$rapport = [pscustomobject]@{ version = 1; fichiers = @() }\n\$json = ConvertTo-Json -InputObject \$rapport -Depth 5\n\$relecture = ConvertFrom-Json -InputObject \$json',
        'Sérialise puis relis des rapports avec zéro, un et plusieurs fichiers. Compare version, noms, tailles et forme tableau. Refuse champ version absent, version inconnue, taille négative, mauvais type et JSON invalide avant publication. Ajoute une structure imbriquée dépassant la profondeur choisie pour observer la perte, puis fixe explicitement Depth et vérifie la relecture.',
        'La profondeur par défaut peut tronquer une structure imbriquée et produire un rapport différent des objets sources.',
        documentTopics: [
          'powershell-manual-31f9fd3fd1420eed9ffc',
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/convertto-json',
        ],
        questions: [
          QuizQuestion(
            'ConvertFrom-Json réussit sur {"version":99,"fichiers":"aucun"}. Le rapport respecte-t-il notre contrat ?',
            [
              'Non : la version et le type du champ doivent aussi être validés.',
              'Oui : toute syntaxe JSON valide est le bon schéma.',
              'Oui : ConvertTo-Json répare automatiquement les champs.',
            ],
            0,
            'Le parsing ne vérifie pas le sens métier. Le rapport exige la version connue et une collection de fichiers aux propriétés contrôlées.',
          ),
        ],
      ),
      ProfessionalModule(
        'Actions contrôlées et tests',
        'Une fonction avancée [CmdletBinding(SupportsShouldProcess)] reçoit -WhatIf et -Confirm. '
            r'Chaque mutation doit être après $PSCmdlet.ShouldProcess(cible, action) ; déclarer le support sans ce contrôle ne suffit pas. '
            '-WhatIf décrit l’action et retourne faux à ce contrôle, sans écrire. Les lectures et validations peuvent quand même s’exécuter. '
            r'Le bloc est un script complet à enregistrer sous ecrire-rapport.ps1 ; $PSCmdlet est fourni par ce contexte avancé, pas par une saisie isolée de la condition. '
            'Utilise uniquement une cible neuve du laboratoire, dans un dossier FileSystem de confiance sans mutation concurrente de ses parents. '
            'Test-Path donne un diagnostic anticipé ; File.Move à deux arguments refuse encore une destination apparue ensuite. '
            'Le temporaire est réservé avec CreateNew dans le même parent, écrit en UTF-8 sans BOM, fermé et relu avant cette publication. '
            'La préférence Stop est locale au script : une exception de méthode .NET doit interrompre ce lancement avec un code non nul, '
            'même si finally a réussi son nettoyage. Un diagnostic seul suivi d’un code 0 n’est pas un refus fiable pour l’appelant. '
            'finally ne supprime que le temporaire réellement créé par ce script. Une prévisualisation n’est ni une transaction ni une garantie sur l’état futur du disque ; '
            'ce protocole ne promet pas la durabilité face à une coupure ni la protection contre le remplacement hostile des dossiers parents.',
        r'''[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$Chemin)
$ErrorActionPreference = 'Stop'
$cible = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Chemin)
$parent = Get-Item -LiteralPath (Split-Path -Parent $cible) -ErrorAction Stop
if (-not $parent.PSIsContainer -or $parent.PSProvider.Name -ne 'FileSystem') {
  throw 'Un dossier FileSystem existant est requis'
}
if (Test-Path -LiteralPath $cible) {
  throw 'La cible doit être neuve'
}
$json = ConvertTo-Json -InputObject ([pscustomobject]@{ version = 1; fichiers = @() }) -Depth 5
if ($PSCmdlet.ShouldProcess($cible, 'Publier le rapport neuf')) {
  $temporaire = Join-Path -Path $parent.FullName -ChildPath ('.rapport-' + [guid]::NewGuid().ToString('N') + '.tmp')
  $possede = $false
  $flux = $null
  try {
    $flux = [System.IO.File]::Open($temporaire, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
    $possede = $true
    $utf8 = New-Object System.Text.UTF8Encoding($false, $true)
    $octets = $utf8.GetBytes($json)
    $flux.Write($octets, 0, $octets.Length)
    $flux.Dispose()
    $flux = $null
    $texte = [System.IO.File]::ReadAllText($temporaire, $utf8)
    $relu = ConvertFrom-Json -InputObject $texte -ErrorAction Stop
    if ($texte -cne $json -or $relu.version -ne 1 -or $relu.fichiers -isnot [array] -or $relu.fichiers.Count -ne 0) {
      throw 'Relecture du rapport différente'
    }
    [System.IO.File]::Move($temporaire, $cible)
  } finally {
    if ($null -ne $flux) { $flux.Dispose() }
    if ($possede -and [System.IO.File]::Exists($temporaire)) {
      [System.IO.File]::Delete($temporaire)
    }
  }
}''',
        'Lance pwsh -NoProfile -File ./ecrire-rapport.ps1 -Chemin "./rapport [é1].json" -WhatIf : aucune cible ni temporaire ne doit apparaître. Puis lance avec -Confirm et refuse, puis accepte dans un autre essai contrôlé ; relis version 1 et fichiers tableau vide, sans BOM. Relance vers le rapport déjà présent et vers un répertoire : refus, empreintes conservées. Teste parent absent et fournisseur Env: refusés avant écriture. Pour éprouver la course, prépare un temporaire fictif et crée la destination juste avant le même appel File.Move : il doit échouer en conservant les deux contenus. Injecte une erreur avant Move dans une copie de test : aucune publication et nettoyage du seul temporaire possédé. Pester est facultatif ; des assertions PowerShell explicites suffisent.',
        'Ajouter SupportsShouldProcess sans entourer les mutations ne rend pas WhatIf efficace.',
        documentTopics: [
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_functions_cmdletbindingattribute#supportsshouldprocess',
          'https://learn.microsoft.com/dotnet/api/system.io.file.move',
          'https://learn.microsoft.com/dotnet/api/system.io.filemode',
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_preference_variables#erroractionpreference',
        ],
        questions: [
          QuizQuestion(
            'Comment WhatIf évite-t-il l’écriture dans notre fonction avancée ?',
            [
              'Il rend tout le disque temporairement non inscriptible.',
              'ShouldProcess retourne faux et la mutation reste dans le bloc conditionnel.',
              'Il annule automatiquement toutes les écritures après leur exécution.',
            ],
            1,
            'Le développeur doit placer chaque mutation derrière ShouldProcess. Des lectures et validations peuvent encore avoir lieu ; la prévisualisation n’est pas une transaction.',
          ),
        ],
      ),
      ProfessionalModule(
        'Modules et livraison PowerShell',
        'Un module script .psm1 regroupe des fonctions ; Export-ModuleMember limite l’interface publique et un manifeste .psd1 décrit version et dépendances. '
            'Import-Module charge le module ; Get-Command -Module et Get-Help permettent de vérifier sa surface et son aide. '
            'Une session -NoProfile révèle les dépendances cachées au profil et aux variables globales. '
            'Le projet produit un inventaire versionné des fichiers directs, ignore son rapport, fixe l’encodage, traite les erreurs et respecte WhatIf. '
            'Le script de lancement doit convertir un échec en code non nul ; sauvegarder le carnet ou obtenir un JSON parsable ne prouve pas que le rapport est complet. '
            'Pour l’atelier de remoting, New-PSSession reçoit HostName, UserName, KeyFilePath, Subsystem et ConnectingTimeout ; Invoke-Command -AsJob, Wait-Job avec délai, Receive-Job et finally forment le contrat observable. '
            'La session et le Job créés par le script sont les seuls objets à nettoyer ; un transport SSH sérialise les propriétés et ne garantit pas les méthodes de l’objet vivant. '
            'PowerShell 7.6, l’hôte SSH, la clé d’hôte et le compte de laboratoire doivent être préparés séparément : une analyse locale, PowerShell 5.1 ou un calcul sans transport ne valide pas ce parcours. '
            'Jobs, remoting et traitements concurrents ont ainsi des contrats de sérialisation et de session à apprendre avant leurs ateliers dédiés.',
        'Get-Help Get-ChildItem -Examples\nGet-Module -ListAvailable\n# Après création du module Inventaire.psm1 :\n# Import-Module ./Inventaire.psm1 -Force\n# Get-Command -Module Inventaire',
        'Livre Inventaire.psm1, manifeste, aide commentée, lanceur et assertions depuis un dossier neuf. Vérifie 0/1/plusieurs fichiers, noms Unicode/crochets, refus d’entrée, cible préexistante, JSON mal formé, WhatIf sans effet et échec d’écriture. Une autre personne doit relire le rapport et reproduire les tests avec la version requise. Distingue preuve 5.1 partielle et validation PowerShell 7.',
        'Un script qui dépend du profil interactif ou d’une variable globale inconnue ne se reproduit pas en automatisation.',
        documentTopics: [
          'powershell-manual-ed8b5bc3f7d77ecfdc3b',
          'https://learn.microsoft.com/en-us/powershell/scripting/security/remoting/ssh-remoting-in-powershell?view=powershell-7.6',
          'https://learn.microsoft.com/powershell/module/microsoft.powershell.core/new-pssession?view=powershell-7.6',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi tester le module dans pwsh -NoProfile ?',
            [
              'Pour activer tous les modules disponibles sur Internet.',
              'Pour ignorer ses paramètres obligatoires.',
              'Pour révéler les dépendances cachées au profil interactif.',
            ],
            2,
            'Le module doit annoncer dépendances, paramètres et fonctions exportées. Une session propre facilite la reproduction et la lecture de son interface réelle.',
          ),
        ],
      ),
    ],
  ),
  'docker': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Docker Engine ou Docker Desktop avec moteur Linux et Compose v2 ; note versions client/serveur, contexte, '
        'architecture et docker compose version. Les premiers pas réexpliquent Bash, dossier, fichier, image et port ; '
        'aucun autre cours n’est requis. Dans Git Bash Windows, export MSYS_NO_PATHCONV=1 évite la conversion '
        'des chemins Linux destinés au conteneur. Utilise des noms neufs, images identifiées et volumes dédiés. '
        'Aucune donnée personnelle ni socket du moteur n’est monté. Un client installé sans serveur accessible '
        'ne permet pas d’exécuter les laboratoires. Les commandes se lancent sur ordinateur.',
    reference: 'https://docs.docker.com/',
    project: 'Service local conteneurisé avec stockage et procédure de reprise',
    requirements: [
      'Construire une image reproductible avec contexte de build maîtrisé.',
      'Configurer processus, réseau et stockage sans dépendre de l’état du poste.',
      'Gérer ressources, identité et configuration selon le besoin.',
      'Livrer tests de démarrage, arrêt, persistance et restauration.',
    ],
    modules: [
      ProfessionalModule(
        'Images et conteneurs',
        'Le client docker envoie ses demandes au moteur ciblé par le contexte ; vérifie docker context show et docker version avant toute création. '
            'Une image fournit des couches de fichiers et une configuration. Un conteneur ajoute une couche inscriptible et exécute un processus principal. '
            'run crée puis démarre, start redémarre une instance existante, stop arrête et rm retire l’instance et sa couche. '
            '--rm retire automatiquement l’instance après la fin, ce qui empêche son inspection ultérieure. '
            'Le tag alpine:3.22 peut encore changer ; l’identifiant ou le digest observé identifie les octets réellement utilisés. '
            'Dans le bloc, le mot après alpine:3.22 choisit le programme à lancer dans le conteneur. echo affiche « Message de laboratoire » puis se termine. '
            'Cherche service-test dans docker container ls --all, y compris après son arrêt. Dans docker inspect, lis State.Status, State.ExitCode et Image. Attends Exited dans la liste, le code 0 et le message dans docker logs.',
        'docker context show\ndocker version\ndocker run --name service-test alpine:3.22 echo "Message de laboratoire"\ndocker image ls\ndocker container ls --all\ndocker inspect service-test\ndocker logs service-test',
        'Choisis deux noms neufs. Dans Bash, lance docker run --name note-a alpine:3.22 sh -c "echo essai > /tmp/note-atelier && cat /tmp/note-atelier". '
            'Les guillemets transmettent une seule instruction au shell du conteneur. Il écrit le texte dans le fichier, puis && demande sa lecture si l’écriture réussit. Attends essai. '
            'Sans monter de volume, lance docker run --name note-b alpine:3.22 cat /tmp/note-atelier. Attends un fichier absent et un code non nul. Compare les champs Image et State.ExitCode des deux instances avec docker inspect. Si les images diffèrent, reprends la comparaison avec le même identifiant et des noms neufs. '
            'Explique à quel moment un nom déjà pris, un moteur inaccessible ou une image introuvable empêcheraient même le lancement de cat.',
        'Une modification effectuée dans un conteneur ne modifie pas l’image qui servira au prochain démarrage.',
        documentTopics: [
          'docker-manual-90d1fe25e67ee49b159a',
          'docker-manual-6909c91d8494533dd1eb',
          'docker-manual-3ff4675e7a529391645c',
          'https://docs.docker.com/reference/cli/docker/container/run/',
        ],
        questions: [
          QuizQuestion(
            'Un conteneur echo est Exited avec code 0. Que peut-on en conclure ?',
            [
              'Son programme principal a terminé normalement ; aucun serveur durable n’était demandé.',
              'Son image a nécessairement été supprimée.',
              'Le moteur ne peut plus lancer de conteneur.',
            ],
            0,
            'Exited décrit l’état de cette instance. Le programme et le code expliquent si cet arrêt est attendu ; ils ne changent pas le cycle de vie des images et volumes.',
          ),
        ],
      ),
      ProfessionalModule(
        'Contexte et Dockerfile',
        'Enregistre le bloc dans Dockerfile et crée à côté message.txt contenant une phrase fictive. '
            'FROM choisit la base ; WORKDIR fixe le dossier interne ; COPY prend un fichier du contexte ; CMD définit la commande par défaut à l’exécution. '
            'Depuis ce seul dossier, docker build -t atelier-message:test . donne un tag avec -t et le dossier courant comme contexte avec le point. '
            'Après réussite, docker run --rm atelier-message:test doit afficher la phrase. '
            '.dockerignore, dans le contexte, peut exclure .git, sorties et faux secrets avant leur envoi au builder. '
            'Un chemin hôte hors contexte n’est pas rendu accessible par COPY ../ ; un bind mount à l’exécution est une opération différente. '
            'Ne mets jamais de vrai secret dans le contexte ni dans ARG, ENV ou une couche supprimée plus tard.',
        'FROM alpine:3.22\nWORKDIR /app\nCOPY message.txt /app/message.txt\nCMD ["cat", "/app/message.txt"]',
        'Construis et lance l’image. Modifie seulement la phrase locale et relance la même image. Attends encore l’ancienne phrase. Reconstruis puis vérifie la nouvelle. '
            'Pour tester une exclusion, laisse message.txt en place et écris son nom seul dans un nouveau .dockerignore à côté de Dockerfile. Relance la construction avec un autre tag neuf. '
            'Attends un échec sur COPY. Le fichier existe sur le poste mais manque au contexte. Retire uniquement cette règle, reconstruis avec le même nouveau tag et vérifie la phrase. Compare avec le refus obtenu quand tu déplaces temporairement message.txt hors du dossier.',
        'Copier tout le dossier peut inclure une configuration locale ou un secret absent du code attendu.',
        documentTopics: [
          'docker-manual-34c3e05cbc78d3133058',
          'docker-manual-17f967b0793f58a92e1a',
          'docker-manual-95f37d3f8d4b14f453fa',
          'docker-manual-f3f373760dc543078cef',
        ],
        questions: [
          QuizQuestion(
            'Quel ensemble définit les fichiers accessibles à COPY lors du build ?',
            [
              'Les volumes actuellement montés par tous les conteneurs.',
              'Le contexte de build après règles d’exclusion applicables.',
              'Tous les fichiers de l’utilisateur connecté.',
            ],
            1,
            'Le dernier argument du build choisit le contexte. .dockerignore en exclut des entrées ; WORKDIR ne donne pas accès à un chemin hôte extérieur.',
          ),
          QuizQuestion(
            'COPY ne demande que message.txt. Pourquoi l’absence de configuration.locale dans /app ne prouve-t-elle pas que .dockerignore fonctionne ?',
            [
              'WORKDIR exclut tous les noms contenant un point.',
              'Docker ajoute automatiquement une règle pour les fichiers .locale.',
              'Même présent dans le contexte, ce fichier ne figure dans aucune instruction de copie.',
            ],
            2,
            'Un fichier accessible pendant la construction peut rester absent de l’image. Exclure puis réadmettre le fichier demandé par COPY permet de comparer deux constructions qui ne diffèrent que par la règle.',
          ),
        ],
      ),
      ProfessionalModule(
        'Couches et dépendances',
        'Le builder réutilise les résultats d’étapes dont les entrées pertinentes n’ont pas changé ; les étapes dépendantes d’une étape invalidée doivent être recalculées. '
            'Un accès réseau dans RUN n’est pas une garantie de contenu constant, même avec le cache. '
            'La présence ou l’absence d’un secret de build ne doit pas être testée en faisant confiance à une étape CACHED : le montage secret n’invalide pas nécessairement le cache de RUN. '
            'Pour éprouver réellement le contrat secret requis, sépare les cas fictif non vide, absent et vide et utilise docker build --no-cache ; conserve le code, les lignes CACHED et l’image effectivement créée. '
            'Pour une application avec dépendances, copie d’abord son manifeste et verrou, installe selon ce verrou, puis copie le code qui change souvent. '
            'Un build multi-étapes garde compilateur et outils dans une étape et copie seulement les artefacts nécessaires dans l’image finale ; chaque étape FROM possède sa propre base. '
            'Le digest de base, les sources, les verrous, le builder et la plateforme participent à la reproduction. '
            'Conserve ces informations et teste les mises à jour volontairement : figer une base ne dispense pas de la maintenir.',
        'docker build --tag atelier-message:test .\ndocker build --tag atelier-message:second .\ndocker image inspect atelier-message:test\ndocker image history atelier-message:test\n# Lire les lignes CACHED et noter la plateforme et la base observées.',
        'Compare deux builds identiques puis un message modifié. Conserve sortie du builder et image IDs, sans supposer une égalité à partir du seul tag. Dans l’atelier multi-étapes, vérifie qu’un fichier propre à l’étape de préparation est absent de la finale ; refais avec un contexte propre et explique chaque dépendance fixée ou encore mutable.',
        'Un cache réussi peut masquer qu’une construction sur une machine propre résoudrait d’autres versions.',
        documentTopics: [
          'docker-manual-90d1fe25e67ee49b159a',
          'https://docs.docker.com/build/cache/invalidation/#build-secrets',
          'https://docs.docker.com/build/building/secrets/',
          'https://docs.docker.com/build/building/multi-stage/',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi un tag de base seul ne fixe-t-il pas les octets d’une future construction ?',
            [
              'Un tag change obligatoirement à chaque seconde.',
              'Le tag représente toujours toutes les architectures identiques.',
              'Le registre peut déplacer ce tag vers un autre contenu.',
            ],
            2,
            'Conserve le digest réellement choisi, la plateforme et les entrées du build. Une base fixée doit aussi être mise à jour et testée volontairement.',
          ),
        ],
      ),
      ProfessionalModule(
        'Processus et signaux',
        'Le conteneur vit tant que son processus principal vit. Le PID 1 a aussi des responsabilités de gestion des processus enfants. '
            'La forme JSON de CMD lance le programme sans shell implicite ; une enveloppe shell doit employer exec pour lui transmettre directement les signaux. '
            'Le bloc ci-dessous est un Dockerfile complet fondé sur nginx, déjà observé aux premiers pas ; enregistre-le dans un autre dossier neuf. '
            'STOPSIGNAL SIGQUIT demande l’arrêt gracieux de nginx ; CMD le garde au premier plan. '
            'Construis avec docker build -t atelier-nginx:signal ., puis lance docker run -d --name signal-test -p 127.0.0.1:8082:80 atelier-nginx:signal. '
            'docker stop --time 10 signal-test attend avant de forcer la fin ; un délai expiré ne démontre pas une fermeture propre.',
        'FROM nginx:alpine\nSTOPSIGNAL SIGQUIT\nCMD ["nginx", "-g", "daemon off;"]',
        'Visite localhost:8082 avant l’arrêt, puis lance stop et inspecte logs et State.ExitCode sans --rm. Attends le message de fermeture et la fin du processus ; refais avec une requête lente de laboratoire et relève ce qui finit ou est interrompu. N’utilise pas un server.js absent ni un shell non expliqué pour conclure aux signaux.',
        'Un shell intermédiaire qui ne relaie pas les signaux peut empêcher le serveur de s’arrêter proprement.',
        documentTopics: [
          'https://docs.docker.com/reference/dockerfile/#cmd',
          'https://docs.docker.com/reference/dockerfile/#stopsignal',
        ],
        questions: [
          QuizQuestion(
            'Quelle propriété de CMD ["nginx", "-g", "daemon off;"] aide à contrôler l’arrêt ?',
            [
              'Le programme est lancé sans shell implicite devant lui.',
              'Docker crée un serveur supplémentaire pour chaque argument.',
              'Le point-virgule est interprété par le shell hôte.',
            ],
            0,
            'La liste JSON passe des arguments à nginx directement. Le programme doit encore traiter son signal d’arrêt et terminer dans le délai testé.',
          ),
        ],
      ),
      ProfessionalModule(
        'Réseau et ports',
        'Une adresse et un port désignent un point d’accès. Dans un conteneur, localhost désigne ce conteneur ; depuis le poste, localhost désigne le poste. '
            'Un réseau bridge nommé fournit ici la résolution du nom web-test aux autres conteneurs du même réseau. '
            'Le serveur nginx écoute sur 80 ; -p 127.0.0.1:8083:80 publie seulement sur la boucle locale du poste. '
            'EXPOSE décrit un port mais ne le publie pas. Le client Alpine du bloc utilise wget pour demander la page par HTTP : -q réduit les messages et -O - écrit la réponse sur la sortie standard. '
            'Ne publie pas une base ou un service interne par habitude ; documente chaque chemin d’accès. '
            'Les différences de routage, pare-feu et versions du moteur doivent rester visibles.',
        'docker network create atelier-net\ndocker run -d --name web-test --network atelier-net -p 127.0.0.1:8083:80 nginx:alpine\ndocker run --rm --network atelier-net alpine:3.22 wget -q -O - http://web-test:80',
        'Attends la page nginx depuis le client du même réseau et depuis localhost:8083 sur le poste. Refais la résolution web-test depuis un réseau distinct : attends un refus ou une absence de résolution selon la configuration, avec délai borné. Reproduis port hôte occupé et mauvais port interne ; distingue DNS, connexion TCP et réponse HTTP.',
        'localhost à l’intérieur d’un conteneur désigne ce conteneur, pas un autre service ni forcément l’hôte.',
        documentTopics: ['docker-manual-5f62fc8d31bf4a82a5f4'],
        questions: [
          QuizQuestion(
            'Le client Alpine du réseau atelier-net veut joindre nginx de web-test. Quelle adresse convient ?',
            [
              'http://localhost:8083 dans ce client.',
              'http://web-test:80 dans ce réseau nommé.',
              'Le chemin local du Dockerfile.',
            ],
            1,
            'Le DNS du bridge nommé résout web-test. localhost désigne le client lui-même ; 8083 est le port publié du poste, distinct du port interne 80.',
          ),
        ],
      ),
      ProfessionalModule(
        'Volumes et persistance',
        'Un volume nommé conserve ses données après retrait de l’instance ; un bind mount expose un chemin choisi de l’hôte. '
            '--mount précise type, source et destination interne. readonly empêche cette instance d’écrire par ce montage. '
            'Un montage masque le contenu déjà présent à sa destination dans l’image ; un volume vide peut recevoir une copie initiale de ce contenu, contrairement à un bind mount. '
            'volume create peut réutiliser un nom existant : choisis un nom neuf, confirmé par volume ls, avant de créer les données fictives. '
            'Le bloc écrit depuis un shell interne sh -c : les apostrophes protègent sa commande du shell hôte ; > redirige le texte dans le volume. '
            'La persistance n’est pas une sauvegarde ; les permissions et la cohérence d’une donnée active exigent leurs contrôles propres.',
        'docker volume create atelier-donnees\ndocker run --rm --mount type=volume,src=atelier-donnees,dst=/data alpine:3.22 sh -c \'printf "%s\\n" "note" > /data/note.txt\'\ndocker run --rm --mount type=volume,src=atelier-donnees,dst=/data,readonly alpine:3.22 cat /data/note.txt\ndocker volume inspect atelier-donnees',
        'Relis note après retrait de la première instance puis tente une écriture depuis un montage readonly : attends un échec et des octets inchangés. Compare avec un bind mount de fixtures fictives et explique son lien au poste. Copie ensuite vers un volume de reprise neuf et compare les octets, sans effacer le volume source.',
        'Supprimer un volume ou écrire seulement dans la couche du conteneur peut faire perdre les données lors du remplacement.',
        documentTopics: [
          'docker-manual-6909c91d8494533dd1eb',
          'docker-manual-8337a589b40fefdefbcd',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi un contenu déjà présent dans /data de l’image peut-il sembler absent après montage ?',
            [
              'Le montage reconstruit automatiquement l’image.',
              'Les noms du volume sont toujours chiffrés.',
              'Le montage masque le contenu sous-jacent à cette destination.',
            ],
            2,
            'L’image reste inchangée. Comprends aussi la copie initiale possible vers un volume vide et vérifie les données réellement montées avant toute suppression.',
          ),
        ],
      ),
      ProfessionalModule(
        'Identité et limites',
        'Les conteneurs Linux partagent un noyau ; ils ne remplacent pas une frontière de machine virtuelle. '
            '--user fixe UID et GID numériques du processus, --cap-drop=ALL retire les capacités Linux, --read-only interdit l’écriture dans la couche racine et --tmpfs ajoute un espace temporaire autorisé. '
            '--memory et --cpus bornent des ressources selon le moteur et le système ; leur présence dans la commande ne prouve pas leur application effective. '
            'Le premier essai utilise cat, qui ne doit rien écrire. Le service du projet doit ensuite annoncer explicitement son port non privilégié et ses répertoires temporaires. '
            'Un volume peut avoir des propriétaires incompatibles avec cet UID ; corrige le besoin précis sans ouvrir tous les droits. '
            'Le socket du moteur et les montages de l’hôte confèrent des capacités à examiner indépendamment de USER.',
        'docker run --rm --user 10001:10001 --read-only --cap-drop=ALL --security-opt no-new-privileges --memory=64m --cpus=0.5 atelier-message:test',
        'Attends le même message avec cette identité réduite. Essaie d’écrire dans /app depuis une instance dédiée : refus attendu. Ajoute uniquement un tmpfs /tmp et vérifie écriture temporaire autorisée mais perdue au remplacement. Pour le projet, justifie chaque exception et vérifie l’UID et les limites dans inspect.',
        'Monter le socket du moteur donne des capacités importantes sur l’environnement hôte, même depuis un conteneur non root.',
        documentTopics: [
          'docker-manual-abab3bc0145a669279f9',
          'https://docs.docker.com/engine/containers/run/#runtime-privilege-and-linux-capabilities',
        ],
        questions: [
          QuizQuestion(
            'Quel effet de --read-only faut-il prévoir dans le service ?',
            [
              'Les écritures nécessaires doivent viser des montages explicitement inscriptibles.',
              'Le processus devient automatiquement non root.',
              'Les volumes existants sont tous transformés en sauvegardes.',
            ],
            0,
            'La couche racine est en lecture seule ; UID, capacités, montages et limites gardent chacun leur contrat. Teste chaque besoin d’écriture réel.',
          ),
        ],
      ),
      ProfessionalModule(
        'Configuration et Compose',
        'Compose v2 lit compose.yaml et décrit des services, réseaux et volumes pour un projet nommé. '
            'YAML utilise les retraits par espaces, des couples clé: valeur et des listes précédées de tirets. '
            'Le fichier ci-dessous décrit un service web autonome ; docker compose -p atelier config valide la configuration résolue, puis up -d --wait --wait-timeout 60 attend l’état prévu. '
            'Le healthcheck exécute un test dans le conteneur ; ici wget contrôle la page locale. '
            'Pour plusieurs services, depends_on avec condition: service_healthy peut attendre la sonde initiale ; il ne remplace pas la reconnexion et les délais applicatifs après une panne ultérieure. '
            '.env sert à l’interpolation du fichier ; environment configure le processus. Un secret Compose est accordé par service et monté comme fichier : n’en fais pas une couche d’image.',
        'services:\n  web:\n    image: nginx:alpine\n    ports: ["127.0.0.1:8084:80"]\n    healthcheck:\n      test: ["CMD", "wget", "-q", "-O", "/dev/null", "http://127.0.0.1:80"]\n      interval: 5s\n      timeout: 2s\n      retries: 6',
        'Enregistre compose.yaml puis contrôle config, up --wait, ps et la page localhost:8084. Casse uniquement le port de la sonde : attends unhealthy et l’échec borné de --wait malgré un processus actif. Corrige et vérifie. Dans l’atelier de dépendance, observe la sonde avant la création du client puis la reconnexion après panne ; utilise seulement des faux secrets.',
        'L’ordre de création ne garantit pas qu’une base est prête à accepter des connexions.',
        documentTopics: [
          'docker-manual-18e603976b25a7c7e5cb',
          'docker-manual-3e5c90dfd72f625ddd20',
          'docker-manual-d59bd3a6c00001a3d0ee',
        ],
        questions: [
          QuizQuestion(
            'Que fait depends_on avec condition: service_healthy au démarrage ?',
            [
              'Il répare toutes les futures pertes de connexion.',
              'Il attend la sonde de la dépendance avant de créer le service dépendant.',
              'Il remplace les tests applicatifs par l’ordre des noms.',
            ],
            1,
            'Cela organise le démarrage selon le healthcheck. Le code applicatif doit encore traiter délais, indisponibilité et reconnexion après les pannes ultérieures.',
          ),
        ],
      ),
      ProfessionalModule(
        'Diagnostic et ressources',
        'logs lit les sorties du programme, inspect expose sa configuration et son état, stats mesure des ressources. '
            'Le service web-test du module réseau doit être créé avant ce bloc. '
            'Observe State.ExitCode, State.Error, OOMKilled, RestartCount, Mounts et NetworkSettings selon le symptôme. '
            'Un code 137 peut provenir d’un SIGKILL sans manquer de mémoire ; rapproche-le de OOMKilled et des événements plutôt que de conclure sur le nombre seul. '
            'Une sonde peut être unhealthy pendant que le processus tourne, et une politique de redémarrage peut boucler sans disponibilité. '
            'Borne les journaux avec --tail ; évite d’y écrire des secrets. Le diagnostic doit conserver une reproduction, une hypothèse et une vérification après correction.',
        'docker logs --tail 50 web-test\ndocker inspect web-test\ndocker stats --no-stream web-test',
        'Reproduis mauvaise configuration, port hôte occupé, sonde défaillante et limite mémoire dans des instances dédiées avec ressources bornées. Pour chaque cas, lie symptôme à l’état observé, conserve le code et montre le retour de la vraie réponse HTTP après correction. Ne provoque pas de charge mémoire sans limite sur le poste.',
        'Une politique de redémarrage peut masquer une boucle de crash tout en laissant le service indisponible.',
        documentTopics: [
          'docker-manual-abab3bc0145a669279f9',
          'docker-manual-ad23e81d1c32e403b1c9',
        ],
        questions: [
          QuizQuestion(
            'Le code 137 suffit-il à prouver une limite mémoire dépassée ?',
            [
              'Oui, c’est toujours la seule cause.',
              'Oui, si le conteneur a un nom.',
              'Non : il faut rapprocher OOMKilled, événements et circonstances.',
            ],
            2,
            '137 peut aussi suivre un SIGKILL d’une autre origine. Mesures, état et reproduction doivent corroborer la cause avant la correction.',
          ),
        ],
      ),
      ProfessionalModule(
        'Livraison et restauration Docker',
        'Une livraison associe source, image identifiable, configuration résolue et données cohérentes. '
            'Le projet sert des fichiers fictifs depuis un volume et expose une sonde ; il doit rester reproductible depuis un dossier neuf. '
            'Sauvegarde les données stables vers une copie indépendante, restaure dans un volume neuf puis rapproche octets et réponse HTTP. '
            'docker image save/load transporte des images ; export/import concerne le système de fichiers d’un conteneur et ne constitue pas une sauvegarde de ses volumes. '
            'Enregistre tags et digests des bases et de la livraison, plateforme, ports et versions du moteur/Compose. '
            'down retire l’environnement Compose mais -v supprime aussi des volumes : le nettoyage doit cibler les seuls objets décidés après la reprise vérifiée.',
        'docker compose config\ndocker compose ps\n# Documenter image, volumes, sauvegarde, test de santé et procédure de retour.',
        'Livre Dockerfile, contexte minimal, compose.yaml, fixtures, sauvegarde et consignes. Teste démarrage, HTTP, arrêt gracieux, remplacement avec persistance, panne de sonde, refus d’écriture et restauration dans un volume neuf. Repars d’une configuration propre et compare les données relues ; indique explicitement les essais qui exigent un moteur absent plutôt que de les présenter comme exécutés.',
        'Sauvegarder seulement l’image n’inclut pas les données présentes dans les volumes.',
        documentTopics: [
          'docker-manual-df08c3633358c0ab51e9',
          'docker-manual-0b1f42e405efb670102b',
        ],
        questions: [
          QuizQuestion(
            'Quelle preuve valide la reprise du jeu de données du service ?',
            [
              'Restauration dans un volume neuf, comparaison des octets et réponse utile du service.',
              'Le seul succès de docker image save.',
              'Le nom du projet dans compose.yaml.',
            ],
            0,
            'L’image, la configuration et les données ont des cycles séparés. La reprise doit utiliser une version compatible avec le format réellement restauré.',
          ),
        ],
      ),
    ],
  ),
  'kubernetes': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Cluster local minikube ou kind déjà disponible, kubectl compatible avec le serveur et namespace atelier réservé. '
        'Note versions client/serveur, runtime, CNI, StorageClass et capacités du cluster. Les premiers pas '
        'réexpliquent terminal, image, conteneur, port et YAML sans exiger un autre cours. '
        'Avant toute mutation, vérifie contexte et namespace. Les manifests signalés comme fragments doivent '
        'être insérés dans le Deployment complet bonjour appris aux premiers pas ; les exemples ne créent '
        'aucun cluster dans l’application. Une politique réseau exige un CNI qui la fait réellement appliquer.',
    reference: 'https://kubernetes.io/docs/home/',
    project:
        'Déploiement observable et récupérable d’un service de laboratoire',
    requirements: [
      'Décrire état désiré, ressources et sélection des objets sans ambiguïté.',
      'Gérer configuration, identité, réseau et stockage.',
      'Vérifier déploiement, disponibilité, diagnostic et limites de ressources.',
      'Livrer manifests, tests de panne et procédure de reprise vérifiée.',
    ],
    modules: [
      ProfessionalModule(
        'État désiré et contexte',
        'L’API conserve les objets décrivant l’état désiré ; les contrôleurs observent et agissent pour s’en rapprocher. '
            'Le scheduler choisit un nœud pour les Pods et le kubelet y fait exécuter les conteneurs par le runtime. '
            'Le plan de contrôle et etcd ont un autre rôle que les nœuds de travail. '
            'Un contexte regroupe cluster, utilisateur et namespace par défaut ; -n remplace explicitement ce dernier pour une commande. '
            'Le namespace n’isole pas à lui seul réseau, nœuds ou toutes les ressources : nodes et StorageClasses ont par exemple une portée cluster. '
            'Reprends le cluster local des premiers pas et l’espace de travail atelier. Lis la première ligne du bloc séparément. Si le contexte affiché ne correspond pas au laboratoire, arrête-toi. '
            'kubectl get namespace atelier demande un objet précis. kubectl -n atelier get pods demande une liste. Une liste vide seule ne permet pas de confirmer que le namespace existe. '
            'Un retour accepted ou configured prouve la prise en compte par l’API, pas la disponibilité de l’application.',
        'kubectl config current-context\nkubectl get namespaces\nkubectl -n atelier get pods',
        'Sur le contexte local confirmé, lance kubectl get nodes puis les deux dernières lignes du bloc. Repère atelier dans la liste des namespaces. '
            'Compare kubectl get namespace atelier à la même demande avec un nom absent de la liste. Si tu es autorisé à lire ces objets, attends NotFound pour le nom absent. Un refus Forbidden laisse son existence indéterminée. '
            'Dessine le trajet de la demande des premiers pas entre API, stockage etcd, contrôleurs, scheduler, kubelet et runtime.',
        'Une commande valide avec un mauvais contexte peut modifier un autre environnement.',
        documentTopics: [
          'https://kubernetes.io/docs/concepts/architecture/',
          'https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/',
          'kubernetes-manual-b410c584b891a8dfa950',
          'kubernetes-manual-0e23a4c206ae0854212e',
          'https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/',
        ],
        questions: [
          QuizQuestion(
            'Que vérifie kubectl config current-context avant apply ?',
            [
              'Que tous les Pods du cluster sont prêts.',
              'Le contexte de connexion sélectionné pour les commandes.',
              'La compatibilité de toutes les données des PVC.',
            ],
            1,
            'Le contexte indique la cible et les réglages de connexion. La disponibilité et la reprise exigent des observations supplémentaires après l’acceptation par l’API.',
          ),
        ],
      ),
      ProfessionalModule(
        'Pods et contrôleurs',
        'Un Pod possède un UID et regroupe un ou plusieurs conteneurs partageant réseau et volumes déclarés. '
            'Un Deployment produit des ReplicaSets, qui maintiennent des Pods suivant son modèle ; les ownerReferences permettent de relier ces objets. '
            'Un Pod supprimé est remplacé par une nouvelle identité, avec une autre couche de fichiers ; il ne ressuscite pas avec ses anciennes écritures. '
            'initContainers terminent leur préparation avant les conteneurs applicatifs. Un sidecar traite un besoin étroitement lié au même cycle de vie, sans rendre tout service voisin membre du même Pod. '
            'Le Deployment bonjour complet existe depuis les premiers pas. '
            'Les travaux finis relèvent de Job/CronJob. Un StatefulSet ajoute un ordinal, un nom réseau et une demande de volume stables ; un DaemonSet maintient une copie sur chaque nœud éligible et n’a pas de champ replicas. Ces contrôleurs ne prouvent ni une sauvegarde ni une capacité multi-nœuds : relève ownerReferences, UID, PVC/PV, nœuds éligibles et événements dans des expériences séparées.',
        'kubectl -n atelier get deployments,replicasets,pods\nkubectl -n atelier describe deployment bonjour\nkubectl -n atelier get pods -l app=bonjour -o yaml',
        'Relie les ownerReferences et le nombre désiré/observé. Note UID et nom d’un Pod de test, supprime uniquement celui du laboratoire puis attends son remplaçant prêt. Compare les identités et la réponse HTTP, puis explique pourquoi des fichiers sans volume ne sont pas une reprise de données. Ne modifie pas seulement un Pod géré pour changer le modèle.',
        'Modifier directement un Pod géré ne change pas nécessairement le modèle utilisé pour le prochain remplacement.',
        documentTopics: [
          'https://kubernetes.io/docs/concepts/workloads/controllers/deployment/',
          'https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/',
          'https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/',
          'https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/',
        ],
        questions: [
          QuizQuestion(
            'Après suppression d’un Pod géré, son remplaçant conserve-t-il nécessairement son UID et ses fichiers de couche interne ?',
            [
              'Oui, c’est la définition d’un ReplicaSet.',
              'Oui, tant que le nom du Deployment ne change pas.',
              'Non, c’est une nouvelle instance issue du modèle.',
            ],
            2,
            'Le contrôleur maintient la demande mais crée une nouvelle identité. Les données persistantes et la vérification de la réponse ont leurs propres contrats.',
          ),
        ],
      ),
      ProfessionalModule(
        'Labels et Services',
        'Un label est une étiquette clé/valeur ; un sélecteur choisit des objets par leurs labels, indépendamment de la ressemblance des noms. '
            'Le Service bonjour sélectionne app=bonjour et expose un port stable. Les EndpointSlices décrivent les destinations et leur disponibilité. '
            'port vise le Service et targetPort le conteneur ; containerPort documente un port sans ouvrir automatiquement une écoute. '
            'Le DNS interne fournit un nom tel que bonjour.atelier.svc.cluster.local ; le suffixe réel dépend du cluster. '
            'Avec le DNS habituel du cluster, le nom court bonjour cherche un Service dans le namespace du Pod client. Depuis un autre namespace, bonjour.atelier précise où le chercher. '
            'ClusterIP sert l’accès interne ; NodePort, LoadBalancer et les contrôleurs Ingress/Gateway répondent à des besoins et dépendances supplémentaires. '
            'port-forward Service choisit un Pod et ouvre un tunnel local ; ce succès ne teste pas le routage réel du Service depuis un autre Pod.',
        'kubectl -n atelier get pods --show-labels\nkubectl -n atelier get services,endpointslices',
        'Relis kubectl -n atelier describe service bonjour et les labels des Pods. Examine les destinations avec kubectl -n atelier get endpointslices -l kubernetes.io/service-name=bonjour -o yaml. '
            'Depuis un Pod client de test dans atelier, demande http://bonjour:80 avec un délai borné. Note la résolution du nom puis la réponse HTTP. Compare au tunnel local. '
            'Sur le seul Service de laboratoire, note la valeur initiale de spec.selector.app. Dans kubectl -n atelier edit service bonjour, remplace uniquement cette valeur par un label absent. Observe la disparition des destinations correspondantes. Rétablis ensuite la valeur bonjour et vérifie les destinations puis la réponse. Garde le sélecteur du Deployment intact.',
        'Deux objets qui ont des noms proches ne sont pas associés si leurs sélecteurs et labels ne correspondent pas.',
        documentTopics: [
          'kubernetes-manual-b553e6b214f2f8f9856d',
          'https://kubernetes.io/docs/concepts/services-networking/service/',
          'kubernetes-manual-251e1881f421421f8c5a',
          'https://kubernetes.io/docs/reference/kubectl/generated/kubectl_edit/',
        ],
        questions: [
          QuizQuestion(
            'Pourquoi un port-forward vers un Service ne teste-t-il pas toute la répartition de trafic interne ?',
            [
              'Il sélectionne un Pod et ouvre un tunnel local vers lui.',
              'Il change tous les labels des Pods.',
              'Il ne peut pas transmettre de requête HTTP.',
            ],
            0,
            'Teste aussi DNS et Service depuis un client interne, puis rapproche EndpointSlices, sélecteur et disponibilité. Le tunnel vérifie un autre trajet.',
          ),
        ],
      ),
      ProfessionalModule(
        'Configuration et secrets',
        'ConfigMap conserve une configuration non sensible et Secret des données qui nécessitent des protections d’accès et de stockage. '
            'Le base64 de data est une représentation réversible, sans chiffrement. N’enregistre aucun vrai secret dans Git, les logs ou ce carnet. '
            'Une variable d’environnement issue d’un objet est capturée au lancement du conteneur ; un changement de l’objet ne réécrit pas le processus. '
            'Un volume projeté peut être actualisé après un délai, mais l’application doit relire le fichier ; un montage subPath n’est pas actualisé de la même façon. '
            'Avec --dry-run=client -o yaml, kubectl prépare la description sans créer l’objet. Dans Bash, > écrit cette description dans message-config.yaml et remplace son contenu si le fichier existe déjà. La ligne apply envoie la description au cluster. '
            'Dans le Pod de l’atelier « Comparer configuration en variable et fichier », env.valueFrom.configMapKeyRef lit la clé message au démarrage. volumes désigne message-config et volumeMounts le rend accessible sous /config. La clé donne son nom au fichier /config/message.',
        'kubectl -n atelier create configmap message-config --from-literal=message=Bonjour --dry-run=client -o yaml > message-config.yaml\nkubectl -n atelier apply -f message-config.yaml\nkubectl -n atelier get configmap message-config',
        'Vérifie que message-config.yaml est un nom libre et lance la première ligne. Relis la clé et la valeur avant de lancer les deux autres lignes. '
            'Avec le Pod configuration-test de l’atelier, compare MESSAGE et /config/message. Change Bonjour en Bonsoir dans le seul fichier message-config.yaml puis applique-le à nouveau. '
            'Note les lectures successives du même Pod. Si le fichier reste inchangé pendant les trois lectures, indique la durée observée. Lance ensuite une copie de la seule partie Pod sous un nom neuf. Réappliquer aussi la partie ConfigMap initiale rétablirait Bonjour. Vérifie que le nouveau processus reçoit Bonsoir. '
            'Après le module sur les permissions, distingue les droits de lecture pour deux identités de laboratoire avec un Secret exclusivement fictif, sans afficher sa valeur.',
        'Une variable d’environnement déjà lue par un processus n’est pas réécrite automatiquement lorsque l’objet source change.',
        documentTopics: [
          'kubernetes-manual-cda989f66c96a06b1aba',
          'kubernetes-manual-0fd74c93e1c6ba13e6c2',
          'kubernetes-manual-0fbeeed9f32d30a554ec',
          'kubernetes-manual-2f29947cfd8e9ec6a406',
          'kubernetes-manual-dca4de5046a83dcbee51',
          'https://kubernetes.io/docs/concepts/configuration/configmap/',
          'https://kubernetes.io/docs/reference/kubectl/generated/kubectl_create/kubectl_create_configmap/',
        ],
        questions: [
          QuizQuestion(
            'Une valeur ConfigMap injectée en variable change dans l’API. Que reçoit le processus déjà lancé ?',
            [
              'La nouvelle valeur automatiquement à chaque lecture de la variable.',
              'Sa valeur de lancement jusqu’à un remplacement adapté du conteneur.',
              'Une valeur chiffrée par base64.',
            ],
            1,
            'Un volume projeté peut suivre un autre mécanisme d’actualisation. L’application doit aussi relire le fichier ; aucune représentation base64 n’est un chiffrement.',
          ),
        ],
      ),
      ProfessionalModule(
        'Sondes et disponibilité',
        'readiness décide si une instance doit recevoir le trafic des Services ; liveness peut provoquer son redémarrage et startup protège un démarrage lent en différant les deux autres sondes jusqu’à sa réussite. '
            'Dans web.yaml, place readinessProbe au même niveau que image dans le conteneur web du Deployment bonjour. Garde les retraits internes du fragment. nginx écoute sur 80 et répond sur /. '
            'Modifier la sonde du modèle lance une mise à jour progressive. Avec une réplique et la stratégie RollingUpdate par défaut, maxUnavailable vaut 25 %, arrondi ici à zéro Pod. L’ancien Pod peut continuer à répondre pendant que le nouveau attend de devenir prêt. '
            'periodSeconds règle la période, timeoutSeconds borne chaque essai et failureThreshold le nombre d’échecs requis. '
            'Sans sonde configurée, Ready ne démontre pas une vérification métier. '
            'Une dépendance extérieure défaillante peut justifier une indisponibilité readiness, sans justifier de tuer un processus sain par liveness. '
            'Teste les seuils avec les temps de l’application réelle plutôt que de les raccourcir pour rendre un démonstrateur plus rapide.',
        'readinessProbe:\n  httpGet:\n    path: /\n    port: 80\n  periodSeconds: 5\n  timeoutSeconds: 2\n  failureThreshold: 3',
        'Applique web.yaml avec la sonde sur / et attends un Pod prêt. Note son nom et son adresse avec kubectl -n atelier get pods -l app=bonjour -o wide. '
            'Change seulement le chemin de la sonde en /absent-exercice, applique à nouveau et compare les deux Pods. Sur le nouveau, cherche l’échec HTTP dans les événements, READY à 0/1 et un compteur RESTARTS stable. '
            'Relie chaque adresse à son état dans les EndpointSlices. Compare avec la réponse réelle du Service. Rétablis / dans web.yaml, applique puis vérifie le retour à un Pod prêt avec kubectl -n atelier rollout status deployment/bonjour --timeout=90s. '
            'Pour l’essai de démarrage lent, relève séparément les événements de startup, readiness et liveness sur un Pod de test prévu à cet effet.',
        'Redémarrer un serveur à chaque panne d’une dépendance extérieure ne répare pas cette dépendance.',
        documentTopics: [
          'kubernetes-manual-fcd9951e5a1305e1ab45',
          'kubernetes-manual-e84992c8cd6b5c4f9367',
          'kubernetes-manual-19c01eae8fd4410ee0bf',
          'https://kubernetes.io/docs/concepts/workloads/controllers/deployment/',
        ],
        questions: [
          QuizQuestion(
            'readiness échoue mais le processus reste sain. Quel effet est attendu ?',
            [
              'Le PVC du Pod est restauré.',
              'Le nœud devient automatiquement NotReady.',
              'Le Pod cesse d’être une destination prête du Service, sans redémarrage imposé par cette sonde.',
            ],
            2,
            'liveness répond à la décision de redémarrage ; readiness au trafic et startup au démarrage. Une sonde choisie pour le mauvais objectif peut amplifier la panne.',
          ),
          QuizQuestion(
            'La nouvelle sonde de bonjour échoue sur /absent-exercice, mais le Service répond encore. Quelle observation explique ce résultat pendant la mise à jour ?',
            [
              'Le nouveau Pod redémarre obligatoirement à chaque échec de readiness.',
              'Le Service teste lui-même /absent-exercice et corrige le chemin.',
              'L’adresse de l’ancien Pod figure encore parmi les destinations prêtes.',
            ],
            2,
            'Chaque Pod possède son propre état de disponibilité. Le Service peut encore joindre l’ancienne réplique pendant que la nouvelle échoue. Compare leurs adresses avant d’attribuer la réponse à la nouvelle version.',
          ),
        ],
      ),
      ProfessionalModule(
        'Ressources et placement',
        'Les requests représentent les ressources demandées pour le placement et les partages ; les limits imposent des bornes selon le runtime. '
            '100m CPU correspond à 0,1 CPU et Mi à des mébioctets. Une limite CPU peut produire du throttling, une limite mémoire peut entraîner une mise à mort mémoire ; Pending demande d’abord de lire les événements du scheduler. '
            'Le fragment s’insère sous le conteneur web du Deployment complet ; vérifie sa consommation réelle avant de reprendre ces valeurs. '
            'nodeSelector, affinités, taints/tolerations et contraintes de répartition participent au placement, sans créer de capacité. '
            'ResourceQuota et LimitRange bornent aussi un namespace ; HPA nécessite des métriques et des requests cohérentes, cible un workload qui expose une sous-ressource scale et ne s’applique pas à un DaemonSet. Pendant un rollout, le maximum de replicas de la HPA ne borne pas nécessairement tous les Pods anciens et nouveaux coexistants : observe le contrôleur et les événements avant de conclure sur la capacité totale. '
            'kubectl top dépend d’une API de métriques disponible et n’est pas une preuve d’historique à lui seul.',
        'resources:\n  requests: {cpu: "100m", memory: "64Mi"}\n  limits: {cpu: "500m", memory: "128Mi"}',
        'Applique les ressources du fragment à la fixture de laboratoire et lis requests/limits dans le Pod créé. Demande ensuite une capacité supérieure à celle du cluster pour provoquer Pending : conserve FailedScheduling, puis corrige. Avec une fixture mémoire bornée seulement, observe OOMKilled et distingue-le d’un simple SIGKILL. Compare au throttling CPU sans prétendre l’inférer d’un code 137.',
        'Une ressource qui reste Pending ne sera pas réparée par une simple augmentation du nombre de réplicas.',
        documentTopics: [
          'https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/',
          'https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/',
        ],
        questions: [
          QuizQuestion(
            'Un Pod reste Pending avec FailedScheduling pour ressources insuffisantes. Quel élément examiner d’abord ?',
            [
              'Requests, capacité disponible et contraintes de placement.',
              'Le seul nombre de lignes dans logs.',
              'Le contenu base64 de tous les Secrets.',
            ],
            0,
            'Le conteneur peut ne jamais avoir commencé. Augmenter les réplicas n’ajoute pas de capacité ; les événements du scheduler situent le refus.',
          ),
        ],
      ),
      ProfessionalModule(
        'Stockage et état',
        'emptyDir suit la durée du Pod, tandis qu’un PVC demande un stockage durable fourni par un PV et éventuellement une StorageClass. '
            'La classe choisit notamment le provisionneur et la politique ; un PVC Pending peut attendre une classe ou le placement de son consommateur. '
            'ReadWriteOnce ne veut pas dire nécessairement un seul Pod, mais un montage en écriture limité à un nœud selon le pilote ; lis les garanties exactes du mode et du CSI utilisés. '
            'Le bloc est un manifest PVC complet : enregistre-le sous donnees.yaml puis apply après avoir identifié la StorageClass par défaut ; sans classe appropriée, définis explicitement le choix. '
            'Un Pod consommateur doit déclarer volume et volumeMount ; une simple création de PVC ne fait écrire aucune donnée. '
            'Retain/Delete, zone, snapshots et sauvegarde applicative déterminent la vraie reprise.',
        'apiVersion: v1\nkind: PersistentVolumeClaim\nmetadata:\n  name: donnees\n  namespace: atelier\nspec:\n  accessModes: [ReadWriteOnce]\n  resources:\n    requests:\n      storage: 1Gi',
        'Observe StorageClasses, crée le PVC puis son Pod consommateur complet dans l’atelier stockage. Écris seulement une fixture, remplace le Pod et compare les octets relus. Sauvegarde ailleurs puis restaure dans un PVC neuf ; documente le reclaimPolicy du PV réel. Ne supprime pas de PVC tant que sa donnée et sa reprise ne sont pas comprises et vérifiées.',
        'La persistance d’un volume ne constitue pas une sauvegarde contre suppression ou corruption des données.',
        documentTopics: [
          'kubernetes-manual-fd9dc566dd7bbf8d5f44',
          'https://kubernetes.io/docs/concepts/storage/persistent-volumes/',
        ],
        questions: [
          QuizQuestion(
            'Que prouve le seul état Bound d’un PVC ?',
            [
              'Que sa sauvegarde hors cluster a été relue.',
              'Que la demande est liée à un volume, sans prouver les données de l’application.',
              'Que tout Pod peut l’écrire simultanément sur tous les nœuds.',
            ],
            1,
            'La liaison répond à un besoin de stockage. Montage, mode d’accès, application, sauvegarde et restauration doivent être vérifiés séparément.',
          ),
        ],
      ),
      ProfessionalModule(
        'Identité et permissions',
        'Un ServiceAccount fournit une identité de workload ; un Role définit des verbes sur des ressources du namespace et un RoleBinding l’accorde à un sujet. '
            'Une ClusterRole a une portée de définition plus large ; l’étendue de l’octroi dépend aussi du binding. '
            'can-i sans --as interroge ton identité courante, pas automatiquement celle du Pod ; l’impersonation --as demande elle-même des permissions. '
            'Le manifest d’atelier crée lecteur et un Role limité à get/list/watch pods, puis son binding. '
            'SecurityContext, compte non root, capacités, seccomp, Pod Security et NetworkPolicy contrôlent d’autres frontières ; RBAC ne filtre pas les connexions réseau. '
            'Le montage automatique d’un jeton API peut être désactivé pour une application qui n’en a pas besoin. Lire Secrets ou créer des Pods peut conférer des pouvoirs supplémentaires.',
        'kubectl auth can-i get pods -n atelier\nkubectl -n atelier get serviceaccounts,roles,rolebindings\n# Après application du manifest RBAC de l’atelier :\nkubectl auth can-i list pods -n atelier --as=system:serviceaccount:atelier:lecteur\nkubectl auth can-i delete pods -n atelier --as=system:serviceaccount:atelier:lecteur',
        'Applique le manifest complet lecteur puis vérifie list autorisé, delete et get secrets refusés pour cette identité. Distingue un refus d’impersonation d’un refus du Role testé. Avec un CNI appliquant les politiques, vérifie aussi une connexion autorisée et une refusée par NetworkPolicy ; une API qui accepte le YAML ne prouve pas l’application réseau.',
        'Pouvoir lire un Secret peut donner accès à des capacités plus larges que la seule lecture de configuration.',
        documentTopics: [
          'kubernetes-manual-e08f561860f8dc75a094',
          'kubernetes-manual-046f111ab8c0d26131b3',
          'https://kubernetes.io/docs/concepts/services-networking/network-policies/',
        ],
        questions: [
          QuizQuestion(
            'can-i list pods sans --as vérifie quelle identité ?',
            [
              'Toujours celle du premier Pod du namespace.',
              'Toujours le ServiceAccount nommé lecteur.',
              'L’identité utilisée par le client kubectl courant.',
            ],
            2,
            'Pour vérifier lecteur, il faut une requête avec cette identité ou une impersonation autorisée. Un refus d’impersonation ne démontre pas le résultat du Role ciblé.',
          ),
        ],
      ),
      ProfessionalModule(
        'Rollouts et diagnostic',
        'Une révision de Deployment concerne son modèle de Pod ; changer seulement replicas ne crée pas la même catégorie de révision. '
            'rollout status attend l’observation et --timeout borne cette attente, sans transformer son expiration en réussite. '
            'get, describe, événements et logs répondent à des questions différentes : un conteneur jamais lancé ne peut pas produire ses propres logs. '
            'Pour plusieurs Pods ou conteneurs, sélectionne explicitement -l, --all-containers ou -c selon le besoin ; logs deployment/bonjour ne prouve pas une lecture de tous les réplicas. '
            'logs --previous peut retrouver le conteneur précédent du même Pod si ses journaux existent encore. '
            'ImagePullBackOff, CrashLoopBackOff, Pending et sonde en échec demandent des diagnostics différents. '
            'rollout undo remet un modèle précédent ; il ne restaure ni PVC ni migration de données.',
        'kubectl -n atelier rollout status deployment/bonjour --timeout=90s\nkubectl -n atelier logs deployment/bonjour --tail=50\nkubectl -n atelier get events --sort-by=.metadata.creationTimestamp\nkubectl -n atelier rollout history deployment/bonjour',
        'Reprends la panne registry.invalid des premiers pas après disponibilité initiale vérifiée. Conserve l’image, les événements du Pod et le timeout ; undo puis vérifie rollout, EndpointSlices et vraie réponse HTTP. Reproduis séparément un processus en échec et lis ses logs précédents. Relie chaque trace au Pod/UID, à la version et au moment observés.',
        'Une modification acceptée par l’API peut rester bloquée par image absente, configuration invalide ou capacité insuffisante.',
        documentTopics: [
          'https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-back-a-deployment',
        ],
        questions: [
          QuizQuestion(
            'Que restaure rollout undo pour un Deployment ?',
            [
              'Un modèle de Pod d’une révision conservée, à vérifier après application.',
              'Les octets antérieurs de chaque PVC.',
              'Le nombre de nœuds du cluster avant la panne.',
            ],
            0,
            'La révision concerne le modèle. Données, capacité et disponibilité réelle gardent leurs contrôles ; un timeout n’est jamais une preuve de réussite.',
          ),
        ],
      ),
      ProfessionalModule(
        'Exploitation et reprise',
        'Le projet assemble manifests versionnés, configuration, identité minimale, sondes, Service, ressources et données de laboratoire. '
            'diff compare l’état voulu au serveur : code 0 signifie aucune différence, 1 des différences et une autre valeur un échec ; ce n’est pas un test de disponibilité. '
            'Un PodDisruptionBudget borne certaines évictions volontaires, sans empêcher les pannes de nœud ; il ne crée pas de capacité. '
            'Sauvegarde des objets, copie des données et sauvegarde du plan de contrôle ont des contrats différents. '
            'Une restauration de fichier ou de PVC doit être relue par l’application ; revenir au manifest ne défait pas une migration de format. '
            'Dans le projet de reprise, les PVC source, copie et restauration sont distincts et les Jobs s’exécutent séquentiellement : attendre la réussite observée d’une étape avant d’appliquer la suivante. Cela montre une chaîne de copie vers un PVC neuf, pas une sauvegarde indépendante du domaine de panne commun ; cohérence des données actives, CSI, stockage séparé et relecture après perte restent des objectifs séparés. '
            'L’exploitation inclut observations, délais, événements, alerte utile, versions compatibles et procédure de retour. '
            'Un laboratoire local à un nœud ne démontre pas à lui seul une haute disponibilité réelle.',
        'kubectl -n atelier diff -f manifests/\nkubectl -n atelier get deployments,pods,services,pvc\n# Consigner versions, restauration des données et tests de disponibilité.',
        'Livre l’environnement complet et reprends depuis ses seules consignes dans atelier. Teste déploiement, disponibilité HTTP, mauvais sélecteur, mauvaise image, sonde, permissions minimales, remplacement et restauration vers un PVC neuf. Note cluster/CNI/stockage, attentes et codes. Pour toute capacité absente, conserve la procédure et le blocage ; ne confonds ni tests de syntaxe ni Pods Ready avec achèvement du projet.',
        'Un statut Ready de chaque Pod ne prouve pas que le parcours utilisateur complet fonctionne.',
        documentTopics: [
          'https://kubernetes.io/docs/tasks/run-application/configure-pdb/',
          'https://kubernetes.io/docs/tasks/debug/debug-application/',
        ],
        questions: [
          QuizQuestion(
            'kubectl diff retourne 1. Que signifie ce résultat selon son contrat ?',
            [
              'La restauration des PVC est terminée.',
              'Des différences ont été trouvées ; cela ne valide pas la disponibilité.',
              'Aucune différence n’existe et tous les Pods sont Ready.',
            ],
            1,
            'diff distingue absence de différence, différence et erreur de commande. Le projet doit encore appliquer la décision puis vérifier les objets, la réponse utile et la reprise.',
          ),
        ],
      ),
    ],
  ),
};
