part of '../catalog.dart';

const _accelerationOperationsLessons = <Lesson>[
  Lesson(
    id: "git-accel-origin-chemins",
    title: "Distinguer URL, transport et commit du sous-module",
    body:
        "Une URL de sous-module qui commence par ../ se résout depuis le remote par défaut du superprojet. Dans un clone sans autre suivi, ce remote est origin. Le shell ne choisit pas cette base. Garder les espaces en un argument protège le nom ; cela ne corrige ni une cible absente ni une règle de transport refusée. Le gitlink choisit séparément le commit à récupérer.",
    example:
        "git -C \"clone neuf\" config --file .gitmodules --get-regexp '^submodule\\..*\\.(path|url)\$'\ngit -C \"clone neuf\" submodule init -- \"dep/bibliotheque locale\"\ngit -C \"clone neuf\" config --local --get \"submodule.dep/bibliotheque locale.url\"\ngit -C \"clone neuf\" ls-tree HEAD -- \"dep/bibliotheque locale\"\ngit -C \"clone neuf\" ls-files --stage -- \"dep/bibliotheque locale\"\ngit -C \"clone neuf/dep/bibliotheque locale\" rev-parse HEAD",
    task:
        "Prépare les dépôts avec le projet git-submodule-paths puis relève HEAD source, gitlink HEAD/index et HEAD du sous-module. Utilise le delta de clone éloigné pour départager origin et cwd. Explique les deux refus par l’état réel, le diagnostic et le code. Exécute aussi chemins-litteraux.sh de la section dédiée : les citations et -- ne désactivent pas à eux seuls les motifs Git.",
    question:
        "La bibliothèque source est passée de A à B. Que récupère update sans --remote si le superprojet enregistre encore A ?",
    explanation:
        "Le remote permet de joindre les objets ; le gitlink fixe la version demandée. La preuve compare les IDs de HEAD, de l’index et de la source ; aucun message de commit ne les remplace.",
    chapter: "Approfondissements · Sous-modules et diagnostic",
    codeLanguage: "Bash",
    independentPractice:
        "Construire le dossier, prédire les trois commits, faire le clone éloigné et justifier les refus sans changer de configuration globale. Pour une variante de chemin, conserver les anciennes preuves et utiliser un nom neuf.",
    answers: [
      "A, le commit demandé par le gitlink.",
      "Toujours B, la branche source la plus récente.",
      "Le contenu dépend seulement du nom du dossier clone.",
    ],
    objectives: [
      "Résoudre une URL relative depuis origin avec deux candidats différents",
      "Distinguer refus transport et source absente",
      "Comparer gitlink HEAD/index et checkout malgré HEAD source B",
      "Désigner littéralement un chemin Unicode à crochets dans une commande Git",
    ],
    documentTopics: [
      "git-manual-84a36367542a93230430",
      "https://git-scm.com/docs/git-config#Documentation/git-config.txt-protocolallow",
      "https://git-scm.com/docs/git#Documentation/git.txt---literal-pathspecs",
      "https://git-scm.com/docs/git-restore",
    ],
    correct: 0,
    sections: [
      LessonSection(
        "Chemins, transport et commit : préparer puis observer",
        "# Trois questions pour une dépendance versionnée\n\nUn sous-module est un second dépôt Git. Le superprojet conserve son chemin et son URL dans `.gitmodules`, puis un commit précis sous la forme d'un gitlink. Un `clone` sans initialisation récursive peut donc disposer du gitlink sans disposer des fichiers de cette dépendance. Le nom de branche de la bibliothèque peut avancer sans changer le commit demandé par le superprojet.\n\nPréparer les dépôts selon le projet fourni : bibliothèque au commit A, superprojet enregistrant A, puis bibliothèque avancée au commit B. Le lanceur crée ses dépôts et conserve les commandes Git réelles ; ne pas utiliser un dépôt personnel comme fixture. Pour le bloc d'observation, ouvrir le terminal dans le dossier `labo avec espaces` de cet essai : `clone neuf` y est le chemin relatif du clone déjà récupéré. Un commit enregistre un instantané choisi par `add`; `HEAD` identifie le point actuellement utilisé. Le chemin `dep/bibliotheque locale` contient un espace. Les guillemets le gardent dans un seul argument du shell et `--` termine les options quand la commande le prévoit.\n\nLa première question est le chemin : **quel dépôt l'URL désigne-t-elle ?** Une URL commençant par `./` ou `../` est relative au remote par défaut du superprojet. Pour notre clone, sans autre suivi, il s'agit d'`origin`. Sans remote, Git utilise le superprojet lui-même comme référence. Ne pas généraliser la résolution depuis le dossier courant du terminal à cette URL Git.\n\nPour départager les deux règles, placer le clone sous `copies distantes/clone neuf` alors qu'`origin` vise le superprojet source dans un autre dossier. Calculer avant l'initialisation les deux candidats : le frère de la source et le frère du clone. Ils doivent être différents, et seul le premier doit être la bibliothèque préparée. Lire `.gitmodules`, lancer `submodule init -- \"dep/bibliotheque locale\"`, puis lire l'URL avec `config --local --get \"submodule.dep/bibliotheque locale.url\"`. Cette opération prépare la configuration ; elle ne récupère pas encore le fichier de la bibliothèque.\n\nLa deuxième question est le transport : **l'appel a-t-il le droit d'utiliser une cible locale ?** Dans le seul clone de laboratoire, `git -c protocol.file.allow=never submodule update --init -- \"dep/bibliotheque locale\"` doit refuser le transport. Garder le diagnostic et vérifier que le fichier est absent. Après examen de cette URL locale connue, donner `always` à ce seul appel. L'option `-c` ne réécrit pas un fichier de configuration. Ne pas modifier un réglage global pour résoudre ce cas.\n\nConserver la configuration après `init`, puis la comparer après le refus et après l'appel autorisé. Avec `config --show-origin --show-scope --get-all protocol.file.allow`, la valeur donnée par `-c` doit être de portée `command`, d'origine `command line:`. Dans l'environnement isolé du projet, les lectures sans cet argument donnent 1 sans valeur avant et après. L'initialisation peut écrire une URL dans `.git/config` ; le contrôle de non-persistance de `-c` doit tenir compte de cette opération distincte.\n\nDans un second clone neuf, remplacer uniquement l'URL locale de ce clone par le chemin fictif absent prévu. Un transport autorisé ne crée pas un dépôt qui n'existe pas : l'update doit encore échouer. Comparer code, diagnostic et absence de fichiers, puis garder ce clone séparé. Ne pas modifier `.gitmodules` du superprojet partagé ni effacer le premier refus.\n\nLa troisième question est la version : **quel commit le superprojet demande-t-il ?** Après l'update autorisé du premier clone, comparer `ls-tree HEAD -- chemin`, `ls-files --stage -- chemin` et `rev-parse HEAD` dans le sous-module. Les deux premiers doivent montrer le mode `160000` et A, le troisième A également. Le `HEAD` de la bibliothèque source doit être B et différent de A. Comparer aussi les octets de `version.txt` à `version A` suivi d'un saut de ligne. Les noms de commits et un code 0 ne remplacent pas ces observations.\n\nLe checkout par défaut du sous-module utilise ici un HEAD détaché. Cela convient à la lecture du commit choisi. Créer une branche avant de produire de nouveaux commits à conserver dans ce dépôt. `update --remote` répond à un autre besoin ; il ne doit pas servir à faire disparaître une différence inattendue dans cette expérience.\n\nTravail autonome : dessiner les chemins, prédire A/B et les deux refus, puis retrouver la première commande qui écrit la configuration et celle qui peut récupérer les fichiers. Expliquer pourquoi déplacer les deux dépôts source ensemble peut conserver leur relation relative, alors que déplacer seulement la bibliothèque la casse. Garder code, sorties, IDs et SHA dans le carnet, avec les limites de l'environnement employé.\n",
        code: "",
      ),
      LessonSection(
        "Citations du shell et motifs Git sont deux étapes",
        "Enregistre ce programme autonome sous chemins-litteraux.sh en UTF-8/LF et lance bash chemins-litteraux.sh dans un dossier de laboratoire de confiance. Il crée son dépôt neuf et deux fichiers : notes [é1].txt est la cible exacte, notes 1.txt est son voisin. Les deux sont suivis, puis modifiés. Les guillemets conservent l’argument entier et -- termine les options, mais Git peut encore interpréter [é1] comme un motif de chemin. Le premier add est un contre-exemple volontaire, borné à ces deux fixtures : il sélectionne aussi le voisin, en plus du chemin exact. Le contrôle attend les deux noms avant de retirer seulement ces deux sélections avec restore --staged ; les deux textes de travail restent présents. --literal-pathspecs, placé avant la sous-commande, désactive l’interprétation des motifs pour cet appel seulement. Le second add sélectionne alors exactement la cible. Aucun commit supplémentaire ni réglage global n’est nécessaire. Le dernier show affiche la version de l’index et les cat affichent les deux fichiers. Dans status --short, M doit être dans la colonne de l’index pour la cible et dans celle du travail pour le voisin ; les espaces de ces deux colonnes comptent. Si une assertion échoue, le script s’arrête et conserve son dossier pour diagnostic. N’utilise pas ce contre-exemple dans un dépôt personnel ; la règle de sélection littérale s’applique aussi aux chemins reçus par tes outils.",
        code: r'''#!/usr/bin/env bash
set -eu
atelier=$(mktemp -d './chemins git.XXXXXXXX')
printf 'Dépôt de preuve : %s\n' "$atelier"
cd -- "$atelier"
git init --template= -b main
git config user.name Atelier
git config user.email atelier@example.test
cible='notes [é1].txt'
voisin='notes 1.txt'
printf '%s\n' 'base cible' > "$cible"
printf '%s\n' 'base voisin' > "$voisin"
git --literal-pathspecs add -- "$cible" "$voisin"
git -c commit.gpgsign=false commit -m 'Préparer les deux chemins'
printf '%s\n' 'cible modifiée' > "$cible"
printf '%s\n' 'voisin conservé' > "$voisin"
# Contre-exemple : Git interprète encore les crochets après le shell.
git add -- "$cible"
selection=$(git -c core.quotepath=false diff --cached --name-only)
printf 'Sélection au motif :\n%s\n' "$selection"
test "$selection" = "$(printf '%s\n' "$voisin" "$cible")"
git --literal-pathspecs restore --staged -- "$cible" "$voisin"
git --literal-pathspecs add -- "$cible"
test "$(git -c core.quotepath=false diff --cached --name-only)" = "$cible"
test "$(git --literal-pathspecs diff --name-only -- "$voisin")" = "$voisin"
git show ":$cible"
cat -- "$cible" "$voisin"
git -c core.quotepath=false status --short''',
      ),
    ],
    requiresPractice: true,
    estimatedMinutes: 65,
  ),
  Lesson(
    id: "terminal-accel-pipestatus",
    title: "Conserver les états de chaque commande du pipeline",
    body:
        "Un compteur qui affiche zéro peut avoir reçu un flux vide ou la sortie vide d’un producteur en erreur. pipefail donne un statut global ; PIPESTATUS conserve les états de chaque commande du dernier pipeline. Toute nouvelle commande peut remplacer ces observations. Les copier ensemble avant d’exécuter le diagnostic permet de distinguer absence de correspondance et lecture impossible.",
    example:
        "#!/usr/bin/env bash\n# Contract: Bash 5, GNU grep/wc, one existing trusted fixture file, one pattern.\nset -u\nset -o pipefail\nif [[ \$# -ne 2 ]]; then\n  printf '%s\\n' 'Usage : bash diagnostiquer.sh FICHIER MOTIF' >&2\n  exit 2\nfi\nfichier=\$1\nmotif=\$2\ngrep -F -- \"\$motif\" \"\$fichier\" | wc -l\n# Expand both values before this assignment itself replaces PIPESTATUS and \$?.\ncaptures=( \"\$?\" \"\${PIPESTATUS[@]}\" )\nprintf 'pipeline=%s producteur=%s compteur=%s\\n' \"\${captures[0]}\" \"\${captures[1]}\" \"\${captures[2]}\"\nif [[ \${captures[2]} -ne 0 ]]; then\n  printf '%s\\n' 'Le compteur a echoue' >&2\n  exit 1\nfi\ncase \${captures[1]} in\n  0) exit 0 ;;\n  1) printf '%s\\n' 'Aucune correspondance : observation vide, pas une lecture impossible' >&2; exit 0 ;;\n  *) printf '%s\\n' 'Lecture du producteur impossible' >&2; exit 1 ;;\nesac",
    task:
        "Enregistre diagnostiquer.sh et crée le fichier fictif de deux lignes du projet. Vérifie motif présent, motif absent, source absente et arguments absents. Reproduis le contre-exemple de capture tardive dans un autre script et explique le tableau à un seul zéro. Exécute ensuite selectionner.sh avec un dossier valide puis deux racines dont une absente : aucun compte partiel ne doit être annoncé.",
    question:
        "Après grep absent | wc -l, pourquoi une affectation statut=\$? avant la copie de PIPESTATUS est-elle insuffisante ?",
    explanation:
        "Les expansions de captures=( \"\$?\" \"\${PIPESTATUS[@]}\" ) ont lieu avant l’affectation. On conserve statut global et états individuels ensemble, puis on peut exécuter le diagnostic.",
    chapter: "Approfondissements · Flux et diagnostic",
    codeLanguage: "Bash",
    independentPractice:
        "Modifier seulement les noms fictifs et le motif, prédire chaque statut puis comparer le reçu. Le fichier source doit garder la même empreinte. Expliquer pourquoi set -e ne remplace pas ces contrôles et ne pas transformer une lecture impossible en succès.",
    answers: [
      "Elle supprime la source du fichier.",
      "Cette commande remplace PIPESTATUS avant sa copie.",
      "Elle modifie automatiquement la configuration globale Bash.",
    ],
    objectives: [
      "Copier \$? et PIPESTATUS avant leur remplacement",
      "Distinguer grep 1 et grep 2 malgré wc 0",
      "Définir le code métier du script séparément du pipeline",
      "Valider entièrement une liste NUL avant de traiter les chemins sélectionnés",
    ],
    documentTopics: [
      "bash-manual-2baa2260bd006af7e846",
      "https://www.gnu.org/software/grep/manual/grep.html#Exit-Status",
      "https://www.gnu.org/software/findutils/manual/find.html#Safe-File-Name-Handling",
      "https://www.gnu.org/software/bash/manual/html_node/Process-Substitution.html",
    ],
    correct: 1,
    sections: [
      LessonSection(
        "Lire le script et préparer ses fichiers",
        "# Un zéro peut venir de deux situations\n\nUn pipeline relie la sortie standard d'une commande à l'entrée de la suivante. `grep -F` cherche ici un texte littéral et `wc -l` compte les lignes reçues. Une sortie de zéro peut signifier « aucune ligne ne correspond » ou « grep n'a pas pu lire le fichier ». Le compteur ne sait pas laquelle de ces situations s'est produite.\n\nEnregistrer l'exemple sous `diagnostiquer.sh` en UTF-8 avec fins de ligne LF. Préparer dans un dossier neuf `rapport du jour.log` contenant les lignes `INFO depart` et `ERROR disque`. Lancer le fichier dans Bash 5 : `bash diagnostiquer.sh 'rapport du jour.log' ERROR`. Le premier argument est le fichier et le second le motif. Les guillemets gardent les espaces dans un argument. `--` empêche grep d'interpréter le motif suivant comme une option.\n\nGNU grep retourne 0 pour une correspondance, 1 pour aucune correspondance et 2 pour l'erreur de lecture de cet atelier. `wc` peut retourner 0 dans les trois cas : il a réussi à compter son entrée, même vide. `set -o pipefail` donne au pipeline le statut de la commande non nulle la plus à droite. Cela n'arrête pas à lui seul le script. Cette information globale ne remplace pas tous les états individuels.\n\nBash expose ces derniers dans `PIPESTATUS`, tableau du dernier pipeline de premier plan. Un tableau conserve plusieurs valeurs ; les indices commencent à zéro. Une nouvelle commande, y compris une simple affectation, remplace les états du dernier pipeline. Il faut donc copier les deux informations avant d'exécuter le diagnostic.\n\n`captures=( \"\$?\" \"\${PIPESTATUS[@]}\" )` effectue toutes les expansions avant cette affectation. L'élément 0 reçoit le statut global. Les éléments 1 et 2 reçoivent respectivement celui de grep et celui de wc. `\"\${tableau[@]}\"` conserve chaque élément comme un argument séparé. Le script contrôle ensuite le compteur, puis interprète le producteur avec `case`, qui choisit un bloc selon sa valeur.\n\nTester les cas suivants et relever la sortie standard, l'erreur standard et le code final :\n\n| Entrée | Nombre de lignes | Pipeline / grep / wc | Code du script |\n| --- | --- | --- | --- |\n| motif ERROR dans le fichier préparé | 1 | 0 / 0 / 0 | 0 |\n| motif ABSENT dans le même fichier | 0 | 1 / 1 / 0 | 0, absence expliquée |\n| fichier fictif absent | 0 | 2 / 2 / 0 | 1, lecture impossible |\n| arguments manquants | aucune exécution du pipeline | pas d'état à interpréter | 2, usage |\n\nLe code du script exprime son contrat métier : l'absence de correspondance est une observation valide et une lecture impossible est une erreur. Les états du pipeline restent affichés séparément. Ne pas transformer automatiquement tout code non nul de grep en panne, ni traiter un compteur réussi comme la preuve que la lecture a réussi.\n\nDans un autre fichier de test, placer volontairement `statut=\$?` avant `codes=( \"\${PIPESTATUS[@]}\" )`. Avec une source absente, le statut conservé vaut 2, mais le tableau copié tardivement ne contient plus que le zéro de l'affectation. Garder ce contre-exemple avec son diagnostic initial puis expliquer la correction. Ne pas remplacer le script correct par cette variante.\n\nTravail autonome : changer le nom du fichier et le motif, prévoir les états puis les vérifier. Contrôler que la source garde les mêmes octets. Expliquer pourquoi `set -e`, qui possède ses propres exceptions, ne remplace pas la copie immédiate ni l'interprétation du contrat. Ces essais ne vérifient pas les permissions Unix entre deux utilisateurs ou la durabilité d'une sauvegarde.\n",
        code: "",
      ),
      LessonSection(
        "Une liste NUL conserve les noms, pas le succès du producteur",
        "Enregistre selectionner.sh en UTF-8/LF puis crée journaux avec rapport du jour.log contenant INFO depart et ERROR disque. Lance bash selectionner.sh journaux : attends deux lignes comptées pour ce fichier et code 0. Ajoute un fichier Unicode à crochets et un nom commençant par - ; leurs noms restent entiers. Le script accepte une ou plusieurs racines, sans dédoublonner les recouvrements. Chaque chemin relatif reçoit ./ pour ne pas devenir une option de find. find ne suit pas les liens symboliques avec son comportement par défaut ; ce laboratoire ne permet aucune mutation concurrente de l’arborescence. mktemp réserve un seul fichier, le trap EXIT le retire et INT/TERM choisissent un statut non nul avant ce nettoyage. Les tableaux conservent les racines sans découpage. Le producteur doit finir avec succès avant la boucle : IFS= et read -r -d '' relisent ensuite les noms séparés par NUL, sans retirer leurs espaces ni traiter les antislashs. Chaque wc est aussi contrôlé. Une entrée vide valide donne code 0 sans compte. Lance bash selectionner.sh journaux absent : GNU find peut avoir écrit des noms valides avant de signaler la racine absente ; attends code 1, un diagnostic et aucun compte sur stdout. Les sources doivent garder leurs empreintes. L’absence d’arguments donne code 2. Compare ce résultat à find ./journaux ./absent -type f -print0 | xargs -0 -r wc -l : sans contrôle du producteur, xargs peut réussir sur le sous-ensemble reçu. Une boucle alimentée par < <(find ...) a le même problème si l’on ne vérifie que le statut de la boucle : le code de la substitution de processus n’est pas un élément de son PIPESTATUS. Notre temporaire sépare explicitement la fin du producteur et le début du traitement. Ce contrôle ne verrouille pas les fichiers, ne garantit pas l’absence de reste après KILL et ne rend pas une archive extérieure sûre.",
        code: r'''#!/usr/bin/env bash
set -u
if [[ $# -eq 0 ]]; then
  printf '%s\n' 'Usage : bash selectionner.sh DOSSIER [DOSSIER...]' >&2
  exit 2
fi
racines=()
for dossier in "$@"; do
  [[ "$dossier" == /* ]] || dossier="./$dossier"
  racines+=( "$dossier" )
done
liste=$(mktemp './selection.XXXXXXXX') || exit 1
trap 'rm -f -- "$liste"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
if ! find "${racines[@]}" -type f -name '*.log' -print0 > "$liste"; then
  printf '%s\n' 'Sélection incomplète : aucun fichier traité' >&2
  exit 1
fi
while IFS= read -r -d '' chemin; do
  wc -l -- "$chemin" || exit 1
done < "$liste"''',
      ),
    ],
    requiresPractice: true,
    estimatedMinutes: 55,
  ),
];
