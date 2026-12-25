part of '../catalog.dart';

// Reviewed subset of operations/deliveries/v1-original; three gaps remain in integration/operations-1/plan.json.
final _operationsCompletionLessons = <String, List<Lesson>>{
  'terminal': [
    Lesson(
      id: "terminal-finish-conditions-boucles",
      title: "Décider et parcourir sans découper les chemins",
      body:
          "if exécute une branche selon le statut de sa commande de test. [[ -f \"\$chemin\" ]] reconnaît un fichier ordinaire ; -r teste l’accès en lecture observé. for nom in ... parcourt les arguments indiqués et affecte chaque valeur à nom. do commence le corps et done le termine. Cette boucle peut parcourir zéro élément ; elle ne crée aucun fichier. Les citations gardent un chemin par élément. Une condition vraie retourne 0, ce qui ne veut pas dire que le nombre lui-même doit être zéro. Un test d’existence ne verrouille pas la suite.",
      example:
          "for chemin in \"message.txt\" \"nom absent.txt\"; do\n  if [[ -f \"\$chemin\" ]]; then\n    printf 'Fichier : %s\\n' \"\$chemin\"\n  else\n    printf 'Absent ou autre type : %s\\n' \"\$chemin\" >&2\n  fi\ndone",
      task:
          "Crée message.txt puis lance le bloc, ajoute un fichier avec espaces et remplace une cible par un dossier. Dans une copie de la boucle, retire les deux mots entre in et le point-virgule : cette liste vide ne doit effectuer aucune itération. Explique les sorties et le code de l’ensemble.",
      chapter:
          "Approfondissements · Décider et parcourir sans découper les chemins",
      codeLanguage: "Bash",
      question: "Quel statut choisit then dans if commande ; then ?",
      explanation:
          "if utilise le statut, distinct de la sortie transportée. Une commande peut réussir avec une sortie vide.",
      independentPractice:
          "Crée message.txt puis lance le bloc, ajoute un fichier avec espaces et remplace une cible par un dossier. Dans une copie de la boucle, retire les deux mots entre in et le point-virgule : cette liste vide ne doit effectuer aucune itération. Explique les sorties et le code de l’ensemble. Résultat attendu : Une sortie normale pour le fichier, un diagnostic pour l’absence ou le dossier, aucune itération pour la liste vide ; aucune source modifiée.",
      answers: [
        "0, statut de réussite de la commande.",
        "Toute sortie textuelle non vide.",
        "Uniquement le nombre 1 affiché.",
      ],
      correct: 0,
      objectives: ["Décider et parcourir sans découper les chemins"],
      documentTopics: [
        "bash-manual-b46ad58d30e1379b0311",
        "bash-manual-d74f199e177fa5aa74c8",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Le ; sépare ici la liste de l’instruction do. Chaque condition choisit une sortie ; >&2 conserve le diagnostic séparé. elif ajoute une condition et else le cas restant. && ne lance la commande droite que si la gauche réussit ; || la lance si la gauche échoue. Ne remplace pas tout if par une chaîne a && b || c : si b échoue, c se lance aussi.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Une sortie normale pour le fichier, un diagnostic pour l’absence ou le dossier, aucune itération pour la liste vide ; aucune source modifiée.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "terminal-finish-fonctions-arguments",
      title: "Fonctions, paramètres et portée",
      body:
          "Une fonction regroupe des commandes sous un nom et s’exécute dans le shell appelant. Ses arguments deviennent \$1, \$2 et \"\$@\" pendant l’appel ; \$# les compte. local garde une variable dans la portée dynamique de la fonction. return quitte la fonction avec un statut, tandis que printf produit ses données sur stdout. exit terminerait le shell entier. Les accolades doivent être séparées des commandes par espaces ou retours à la ligne.",
      example:
          "annoncer() {\n  local etiquette=\$1\n  shift\n  printf '%s\\n' \"\$etiquette\"\n  printf '<%s>\\n' \"\$@\"\n}\nannoncer 'Chemins' 'rapport du jour.txt' '-initial.txt' '' ",
      task:
          "Ajoute un contrôle du nombre d’arguments retournant 2 sans étiquette ; vérifie un chemin, un nom avec espaces et un argument vide. Appelle une seconde fonction qui retourne 7 et distingue donnée et statut.",
      chapter: "Approfondissements · Fonctions, paramètres et portée",
      codeLanguage: "Bash",
      question: "Quelle forme conserve chaque argument séparément ?",
      explanation:
          "Dans les citations doubles, @ développe un argument par paramètre. Le nombre d’arguments et les arguments vides font partie du contrat.",
      independentPractice:
          "Ajoute un contrôle du nombre d’arguments retournant 2 sans étiquette ; vérifie un chemin, un nom avec espaces et un argument vide. Appelle une seconde fonction qui retourne 7 et distingue donnée et statut. Résultat attendu : Arguments distincts et argument vide visibles entre chevrons ; refus sans étiquette, portée locale non conservée après l’appel.",
      answers: ["\"\$*\"", "\"\$@\"", "\$* sans guillemets"],
      correct: 1,
      objectives: ["Fonctions, paramètres et portée"],
      documentTopics: [
        "bash-manual-05e6388ae733e1c9ee46",
        "bash-manual-15c082b4b5bf2455919d",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "shift retire le premier argument de la liste locale de l’appel. \"\$@\" transmet chaque argument restant, y compris un texte vide, contrairement à \"\$*\" qui les rassemble. Le contrat de cette démonstration exige au moins une étiquette ; une fonction de livraison doit valider ce prérequis avant de lire \$1. Une substitution \$(commande) capture stdout et retire les retours à la ligne finaux : n’en fais pas un format pour toute liste de chemins.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Arguments distincts et argument vide visibles entre chevrons ; refus sans étiquette, portée locale non conservée après l’appel.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "terminal-finish-tableaux-lecture",
      title: "Tableaux et lecture de lignes",
      body:
          "Un tableau indexé Bash conserve plusieurs valeurs sous un nom ; ses indices commencent à zéro. \"\${chemins[@]}\" développe ses éléments séparément et \${#chemins[@]} en donne le nombre. read -r lit sans interpréter les barres obliques inverses ; IFS= conserve les espaces de début et fin. Une boucle qui lit un fichier par redirection garde ici son compteur dans le shell courant. Le dernier fragment sans retour à la ligne exige un traitement explicite ; une liste binaire de chemins demande un séparateur nul et non ce format de lignes.",
      example:
          "chemins=('rapport du jour.txt' '-initial.txt')\nprintf 'Nombre : %s\\n' \"\${#chemins[@]}\"\nfor chemin in \"\${chemins[@]}\"; do printf '<%s>\\n' \"\$chemin\"; done\nprintf '%s\\n' '  espace conservé  ' 'barre\\inverse' > lignes.txt\ncompte=0\nwhile IFS= read -r ligne || [[ -n \$ligne ]]; do\n  printf '<%s>\\n' \"\$ligne\"\n  compte=\$((compte + 1))\ndone < lignes.txt\nprintf 'Lignes : %s\\n' \"\$compte\"",
      task:
          "Teste tableau vide, deux chemins puis fichier de lignes vide, ligne vide et fragment final sans saut de ligne. Compare les espaces et le compteur avant/après. Refais avec une boucle dans un pipeline pour expliquer la portée.",
      chapter: "Approfondissements · Tableaux et lecture de lignes",
      codeLanguage: "Bash",
      question: "Pourquoi IFS= et read -r sont-ils utilisés ensemble ici ?",
      explanation:
          "La lecture n’évalue pas les données comme commandes. Le format ligne ne peut pas représenter sans ambiguïté tous les noms Unix.",
      independentPractice:
          "Teste tableau vide, deux chemins puis fichier de lignes vide, ligne vide et fragment final sans saut de ligne. Compare les espaces et le compteur avant/après. Refais avec une boucle dans un pipeline pour expliquer la portée. Résultat attendu : Aucun découpage des éléments, espaces et backslashes conservés ; compte conforme pour les trois frontières décrites.",
      answers: [
        "Pour trier les lignes.",
        "Pour exécuter les lignes lues.",
        "Pour conserver espaces et backslashes comme données.",
      ],
      correct: 2,
      objectives: ["Tableaux et lecture de lignes"],
      documentTopics: [
        "bash-manual-176d047729ab4d32166a",
        "bash-manual-d74f199e177fa5aa74c8",
        "bash-manual-1ffa9f12d5a3f4957614",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "La syntaxe \$((...)) effectue une arithmétique entière. La condition || accepte un dernier fragment non vide quand read atteint EOF sans nouvelle ligne. Mettre la boucle à droite d’un pipeline peut la placer dans un sous-shell et perdre le compteur final. L’arithmétique Bash n’est ni une validation de donnée hostile ni un calcul à précision arbitraire.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Aucun découpage des éléments, espaces et backslashes conservés ; compte conforme pour les trois frontières décrites.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "terminal-finish-environnement-texte",
      title: "Environnement, locale et transformation de texte",
      body:
          "PATH est la liste des dossiers où Bash cherche les programmes ; type -a révèle aussi alias, fonctions et commandes internes. export transmet une variable aux processus enfants ; une affectation devant une commande règle seulement cet appel. Les fichiers de profil dépendent du mode interactif/login et ne doivent pas cacher les dépendances du projet. sed s/ancien/nouveau/ remplace par défaut la première correspondance par ligne ; awk sépare les champs et peut calculer un agrégat. Les deux ont une grammaire distincte des citations Bash.",
      example:
          "type -a printf\nprintf '%s\\n' 'capteur,12' 'reserve,0' > mesures.csv\nLC_ALL=C sed 's/capteur/sonde/' mesures.csv > mesures-copie.csv\nLC_ALL=C awk -F, '{ total += \$2 } END { print total + 0 }' mesures.csv\ncat mesures-copie.csv",
      task:
          "Teste zéro ligne, nombres positifs/nuls puis un champ invalide : constate pourquoi le programme minimal ne le refuse pas et ajoute une validation avant somme. Compare locale contrôlée et profil absent.",
      chapter:
          "Approfondissements · Environnement, locale et transformation de texte",
      codeLanguage: "Bash",
      question:
          "Pourquoi placer la règle awk entre apostrophes dans cet exemple ?",
      explanation:
          "Les deux interpréteurs n’utilisent pas le dollar dans le même contexte. Les citations déterminent quel interpréteur reçoit le texte.",
      independentPractice:
          "Teste zéro ligne, nombres positifs/nuls puis un champ invalide : constate pourquoi le programme minimal ne le refuse pas et ajoute une validation avant somme. Compare locale contrôlée et profil absent. Résultat attendu : Somme 12 sur les données définies ; fichier source inchangé ; donnée invalide refusée par la version complétée, pas silencieusement transformée en zéro.",
      answers: [
        "Pour laisser \$2 à awk sans expansion par Bash.",
        "Pour rendre le CSV chiffré.",
        "Pour exporter une fonction Bash.",
      ],
      correct: 0,
      objectives: ["Environnement, locale et transformation de texte"],
      documentTopics: [
        "bash-manual-d655ad0ca883141771f3",
        "bash-manual-2ff422ba10a4948c14de",
        "https://www.gnu.org/software/gawk/manual/html_node/Getting-Started.html",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "La virgule est un séparateur suffisant seulement pour ces fixtures sans champs cités. Dans awk, \$2 est le deuxième champ et non une variable Bash grâce aux apostrophes. Le résultat attendu vaut 12 ; la source conserve capteur,12. Utilise un vrai parseur pour CSV à citations et des bornes pour les entrées numériques.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Somme 12 sur les données définies ; fichier source inchangé ; donnée invalide refusée par la version complétée, pas silencieusement transformée en zéro.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'git': [
    Lesson(
      id: "git-finish-stash-worktree",
      title: "Mettre de côté et ouvrir un autre arbre de travail",
      body:
          "stash conserve temporairement un état de travail et d’index dans des objets locaux ; les fichiers non suivis demandent -u, les ignorés ne sont pas pris par ce choix. apply remet les changements en gardant le stash ; pop essaie de les remettre puis retire l’entrée en cas de réussite. Un conflit demande une décision de contenu. Un worktree est un autre arbre relié au même dépôt et aux mêmes objets, avec son index et sa position propres. Git évite normalement de sélectionner la même branche dans deux worktrees simultanément.",
      example:
          "printf '%s\\n' 'note provisoire' > provisoire.txt\ngit stash push -u -m \"Interruption de laboratoire\"\ngit stash list\ngit stash show -p --include-untracked 'stash@{0}'\ngit stash apply --index 'stash@{0}'\ngit worktree add -b correctif-labo ../correctif-labo main\ngit worktree list",
      task:
          "Compare contenu et état avant stash puis après apply. Dans le worktree, crée et enregistre un fichier ; retrouve son commit depuis le dépôt principal. Teste le refus de retrait avec une modification, conserve-la puis enlève seulement le worktree propre.",
      chapter:
          "Approfondissements · Mettre de côté et ouvrir un autre arbre de travail",
      codeLanguage: "Bash",
      question:
          "Pourquoi préférer apply pour cette première reprise de stash ?",
      explanation:
          "Le contrôle précède un éventuel drop ciblé. Un stash local ne remplace pas une sauvegarde du disque.",
      independentPractice:
          "Compare contenu et état avant stash puis après apply. Dans le worktree, crée et enregistre un fichier ; retrouve son commit depuis le dépôt principal. Teste le refus de retrait avec une modification, conserve-la puis enlève seulement le worktree propre. Résultat attendu : Note retrouvée, stash encore listé après apply ; index et fichiers distincts, objets partagés et refus du retrait sale.",
      answers: [
        "Il supprime tout travail non suivi.",
        "Il conserve l’entrée pendant la vérification.",
        "Il publie le stash sur origin.",
      ],
      correct: 1,
      objectives: ["Mettre de côté et ouvrir un autre arbre de travail"],
      documentTopics: [
        "git-manual-e159bd152c24bbafbad3",
        "https://git-scm.com/docs/git-stash",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Pars d’un main propre et d’un chemin ../correctif-labo neuf. Le stash reste après apply pour contrôle ; ne le retire qu’après avoir vérifié la reprise. Le worktree crée correctif-labo depuis main sans emporter les modifications de l’arbre initial. git worktree remove refuse normalement un arbre sale : ce refus protège le travail.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Note retrouvée, stash encore listé après apply ; index et fichiers distincts, objets partagés et refus du retrait sale.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "git-finish-attributs-hooks",
      title: "Attributs de texte et vérifications locales",
      body:
          "Une règle .gitattributes associe des attributs à des chemins versionnés. text et eol fixent une politique de normalisation des fins de ligne, distincte de l’encodage et du format métier. Les règles peuvent modifier ce que le dépôt conserve ; une renormalisation doit être relue avant commit et ne doit pas mélanger une correction fonctionnelle. Un hook local est un programme exécuté à une étape Git ; il n’est pas automatiquement distribué comme une règle versionnée et peut être contourné selon l’opération. Il complète la revue et les vérifications partagées.",
      example:
          "printf '%s\\n' '*.sh text eol=lf' > .gitattributes\ngit add .gitattributes\ngit check-attr text eol -- verifier.sh\ngit diff --cached --check\ngit config --show-origin core.hooksPath",
      task:
          "Crée un script LF et une copie CRLF avec un éditeur. Observe les octets indexés et le diff après politique explicite. Teste un commit accepté et un refus par le hook local ; compare avec la vérification lancée directement pour montrer les limites du hook.",
      chapter:
          "Approfondissements · Attributs de texte et vérifications locales",
      codeLanguage: "Bash",
      question: "Que démontre check-attr eol -- verifier.sh ?",
      explanation:
          "L’attribut, l’existence du fichier, sa compilation et ses effets sont des observations différentes.",
      independentPractice:
          "Crée un script LF et une copie CRLF avec un éditeur. Observe les octets indexés et le diff après politique explicite. Teste un commit accepté et un refus par le hook local ; compare avec la vérification lancée directement pour montrer les limites du hook. Résultat attendu : Attributs text/eol lisibles ; normalisation contrôlée, refus pertinent et vérification reproductible indépendante du hook.",
      answers: [
        "Que le script a été exécuté.",
        "Que toutes les machines appliqueront un hook.",
        "L’attribut applicable à ce chemin.",
      ],
      correct: 2,
      objectives: ["Attributs de texte et vérifications locales"],
      documentTopics: [
        "git-manual-3e840ce0124bf37f4084",
        "https://git-scm.com/docs/githooks",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Le nom verifier.sh peut être vérifié avant sa création : check-attr lit la politique applicable, sans prouver qu’un fichier existe. config peut retourner 1 si hooksPath n’est pas défini ; ce n’est pas un échec du contrôle d’attribut. Prépare un hook de laboratoire qui refuse un marqueur interdit fictif et ne l’installe que dans le dépôt isolé. Aucun hook reçu d’un dépôt inconnu ne doit être exécuté pour comprendre cette notion.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Attributs text/eol lisibles ; normalisation contrôlée, refus pertinent et vérification reproductible indépendante du hook.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "git-finish-bundle-objets",
      title: "Transport hors ligne et contrôle des objets",
      body:
          "Un bundle contient des références et des objets Git transportables sans serveur actif. Un bundle complet de références peut être cloné, mais ne capture pas automatiquement arbre sale, fichiers ignorés, hooks, configuration ou reflog. Un bundle incrémental peut exiger des objets déjà présents ; verify annonce ces prérequis. fsck vérifie la cohérence des objets accessibles selon ses options, pas la correction fonctionnelle du programme.",
      example:
          "git bundle create ../atelier.bundle --all\ngit bundle verify ../atelier.bundle\ngit clone ../atelier.bundle ../reprise-bundle\ngit -C ../reprise-bundle log --oneline --all\ngit -C ../reprise-bundle fsck --full",
      task:
          "Avant capture, laisse un fichier non suivi fictif et documente son exclusion ; compare l’ID de main et les octets suivis dans la reprise. Teste un bundle tronqué séparé et un incrémental dont la base manque, sans altérer le bundle valide.",
      chapter:
          "Approfondissements · Transport hors ligne et contrôle des objets",
      codeLanguage: "Bash",
      question: "Quel élément exige une sauvegarde complémentaire au bundle ?",
      explanation:
          "Le contrat doit annoncer ce qui a effectivement été enregistré et capturé ; --all ne veut pas dire tous les fichiers du poste.",
      independentPractice:
          "Avant capture, laisse un fichier non suivi fictif et documente son exclusion ; compare l’ID de main et les octets suivis dans la reprise. Teste un bundle tronqué séparé et un incrémental dont la base manque, sans altérer le bundle valide. Résultat attendu : Objets et références attendus retrouvés, fichier non suivi absent, contrôles négatifs refusés et origin pointant vers le bundle.",
      answers: [
        "Un fichier non suivi encore jamais commité.",
        "Un commit accessible depuis main inclus.",
        "L’arbre référencé par le tag inclus.",
      ],
      correct: 0,
      objectives: ["Transport hors ligne et contrôle des objets"],
      documentTopics: [
        "git-manual-262ef4535c086cb43962",
        "git-manual-e1b97b9f14f1eff41dc5",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Les deux chemins de sortie doivent être neufs et hors dépôt. --all choisit les références disponibles ; relève précisément lesquelles sont dans le bundle avec list-heads. Le clone recrée son propre état de suivi depuis ces références, pas les identités locales ni les secrets de configuration.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Objets et références attendus retrouvés, fichier non suivi absent, contrôles négatifs refusés et origin pointant vers le bundle.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "git-finish-sous-modules",
      title: "Dépendance versionnée dans un sous-module",
      body:
          "Un sous-module est un dépôt distinct dont le superprojet enregistre un commit précis par un gitlink et une configuration de chemin/URL dans .gitmodules. Un clone du superprojet peut demander init/update avant de disposer de ses fichiers. Mettre à jour le dépôt imbriqué puis enregistrer le gitlink sont deux opérations distinctes. Une URL transportée par un projet est une entrée à examiner ; le protocole file est utilisé ici seulement pour les dépôts locaux fictifs identifiés.",
      example:
          "git -c protocol.file.allow=always submodule add ../bibliotheque dep/bibliotheque\ngit diff --cached --submodule\ngit commit -m \"Fixer la dépendance de laboratoire\"\ngit submodule status\ngit -c protocol.file.allow=always submodule update --init --recursive",
      task:
          "Clone le superprojet vers un chemin neuf, vérifie la dépendance avant/après update et son ID exact. Ajoute un commit dans la bibliothèque, observe que le superprojet ne change pas automatiquement son gitlink, puis mets-le à jour explicitement et teste la dépendance.",
      chapter: "Approfondissements · Dépendance versionnée dans un sous-module",
      codeLanguage: "Bash",
      question: "Que versionne le superprojet pour le sous-module ?",
      explanation:
          "L’indépendance des historiques rend la mise à jour explicite et impose de vérifier les deux productions.",
      independentPractice:
          "Clone le superprojet vers un chemin neuf, vérifie la dépendance avant/après update et son ID exact. Ajoute un commit dans la bibliothèque, observe que le superprojet ne change pas automatiquement son gitlink, puis mets-le à jour explicitement et teste la dépendance. Résultat attendu : ID de dépendance stable, initialisation distincte, nouveau gitlink seulement après choix et commit du superprojet.",
      answers: [
        "Le profil du shell de chaque contributeur.",
        "Un commit précis du dépôt imbriqué.",
        "Tous ses futurs commits automatiquement.",
      ],
      correct: 1,
      objectives: ["Dépendance versionnée dans un sous-module"],
      documentTopics: [
        "git-manual-d30b475a39c7ae3b8353",
        "https://git-scm.com/docs/gitsubmodules",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Prépare d’abord ../bibliotheque avec un commit, puis le superprojet propre. Le réglage de protocole ne s’applique qu’à cet appel connu. Ne généralise pas ce réglage à des URL reçues d’un dépôt inconnu. Le contenu du sous-module peut être en HEAD détaché : crée une branche avant de produire un travail que tu souhaites conserver. Dans un clone neuf, vérifie .gitmodules et ses URL locales avant git -c protocol.file.allow=always submodule update --init --recursive. Le -c vaut pour cet appel seulement et doit être répété sur chaque opération locale qui exige ce transport ; ne change aucune configuration globale. Pour observer un refus déterministe dans ce seul clone, utilise d’abord -c protocol.file.allow=never ; relève le diagnostic, puis effectue l’appel limité autorisé et compare le vrai commit de la dépendance.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "ID de dépendance stable, initialisation distincte, nouveau gitlink seulement après choix et commit du superprojet.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'powershell': [
    Lesson(
      id: "powershell-finish-controle-types",
      title: "Conditions, boucles et contrats de types",
      body:
          "if sélectionne un bloc quand sa condition est vraie ; foreach attribue chaque élément d’une collection à une variable. Les comparaisons -eq, -gt et -lt diffèrent du signe = d’affectation. Avec une collection à gauche, certaines comparaisons renvoient les éléments correspondants, pas seulement un booléen. -contains teste l’appartenance et -is vérifie un type ; les chaînes utilisent souvent une comparaison sans casse, tandis que -ceq distingue la casse. Les conversions implicites dépendent notamment de l’opérande gauche : annonce les types avant de comparer.",
      example:
          "\$quantites = @(0, 2, 5)\nforeach (\$quantite in \$quantites) {\n  if (\$quantite -gt 0) { \$quantite * 2 }\n}\n\$quantites -contains 2\n'Hibou' -ceq 'hibou'\n12 -is [int]",
      task:
          "Teste tableau vide, zéro et nombre négatif refusé. Compare un scalaire et une collection avec -eq. Écris une boucle while à trois essais maximum pour une dépendance fictive ; conserve le refus après la borne.",
      chapter: "Approfondissements · Conditions, boucles et contrats de types",
      codeLanguage: "PowerShell",
      question:
          "Quel opérateur vérifie l’appartenance d’une valeur à une collection ?",
      explanation:
          "Le contrat d’appartenance, le test de type et l’affectation ont trois rôles distincts.",
      independentPractice:
          "Teste tableau vide, zéro et nombre négatif refusé. Compare un scalaire et une collection avec -eq. Écris une boucle while à trois essais maximum pour une dépendance fictive ; conserve le refus après la borne. Résultat attendu : Résultats prédits et types observés ; aucune boucle sans limite ni validation négative perdue.",
      answers: ["-contains", "= seul", "-is [int] pour toute valeur"],
      correct: 0,
      objectives: ["Conditions, boucles et contrats de types"],
      documentTopics: [
        "https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_comparison_operators",
        "https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_foreach",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "La boucle émet seulement 4 et 10 sur le flux de succès. Les trois expressions suivantes émettent True, False et True. Un traitement de rapport doit séparer ces observations plutôt que de mélanger booléens et enregistrements dans sa sortie publique. switch traite plusieurs cas et while répète tant qu’une condition reste vraie ; prévois une condition de sortie et une borne pour une attente.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Résultats prédits et types observés ; aucune boucle sans limite ni validation négative perdue.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "powershell-finish-pipeline-avance",
      title: "Fonction de pipeline et portée explicite",
      body:
          "Une fonction avancée peut recevoir les objets par ValueFromPipeline. begin s’exécute une fois pour préparer, process une fois par entrée et end une fois pour finaliser. Un paramètre typé est lié avant le corps et sa validation appartient au contrat public. Une variable locale de fonction ne doit pas être une dépendance globale cachée. Splatting transmet les paramètres d’une hashtable avec @nom sans assembler une commande textuelle ni Invoke-Expression.",
      example:
          "function Get-Total {\n  [CmdletBinding()]\n  param([Parameter(ValueFromPipeline)][ValidateRange(0,1000)][int]\$Nombre)\n  begin { \$total = 0 }\n  process { \$total += \$Nombre }\n  end { [pscustomobject]@{ total = \$total } }\n}\n0, 2, 5 | Get-Total\n\$options = @{ Nombre = 6 }\nGet-Total @options",
      task:
          "Vérifie deux appels successifs sans accumulation cachée, zéro entrée, 0 et 1000 puis -1 refusé. Collecte les objets de succès et contrôle leur nombre. Ajoute Write-Verbose dans process puis confirme que le schéma de succès ne change pas.",
      chapter: "Approfondissements · Fonction de pipeline et portée explicite",
      codeLanguage: "PowerShell",
      question: "Quel bloc traite chaque entrée de pipeline ?",
      explanation:
          "begin prépare et end finalise. Les paramètres de liaison et les sorties doivent être vérifiés comme une interface.",
      independentPractice:
          "Vérifie deux appels successifs sans accumulation cachée, zéro entrée, 0 et 1000 puis -1 refusé. Collecte les objets de succès et contrôle leur nombre. Ajoute Write-Verbose dans process puis confirme que le schéma de succès ne change pas. Résultat attendu : Un rapport par appel, total déterministe, refus hors domaine et aucune dépendance au profil.",
      answers: ["end", "process", "Le manifeste .psd1"],
      correct: 1,
      objectives: ["Fonction de pipeline et portée explicite"],
      documentTopics: [
        "powershell-manual-63d2f7b1beba971b6db9",
        "https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_splatting",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Le premier appel produit un seul objet total 7, pas trois totaux intermédiaires. Le second utilise le paramètre nommé via la hashtable et produit total 6. Documente aussi ce que tu attends si aucun objet ne traverse : une fonction avec paramètres de pipeline a un cycle à observer dans la version ciblée.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Un rapport par appel, total déterministe, refus hors domaine et aucune dépendance au profil.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "powershell-finish-jobs-sessions",
      title: "Travail en arrière-plan et objets sérialisés",
      body:
          "Start-Job démarre un processus de travail local ; l’objet Job décrit son état, pas encore le résultat métier. Wait-Job attend et peut borner l’attente ; Receive-Job collecte sorties et erreurs. Par défaut, la réception consomme les résultats, -Keep permet leur relecture. Les objets qui traversent un processus sont sérialisés et peuvent perdre des méthodes ; ne les confonds pas avec les objets vivants d’un ThreadJob dans le même processus. La fermeture de la session parente peut terminer ses travaux : ce mécanisme n’est pas un ordonnanceur durable.",
      example:
          "\$travail = Start-Job -ScriptBlock { [pscustomobject]@{ valeur = 2 * 3 } }\n\$termine = Wait-Job -Job \$travail -Timeout 10\nif (\$null -eq \$termine) { Stop-Job \$travail; throw 'Délai dépassé' }\n\$resultat = Receive-Job -Job \$travail -ErrorAction Stop\n\$resultat.valeur\nRemove-Job -Job \$travail",
      task:
          "Observe état, valeur 6 et type désérialisé. Crée un Job qui throw puis un qui dépasse la borne courte : distingue erreur distante, timeout et résultat vide. Vérifie qu’aucun Job du laboratoire ne reste actif après la procédure.",
      chapter:
          "Approfondissements · Travail en arrière-plan et objets sérialisés",
      codeLanguage: "PowerShell",
      question: "Que donne immédiatement Start-Job ?",
      explanation:
          "État et sortie métier sont deux observations. Il faut attendre, recevoir et traiter les erreurs.",
      independentPractice:
          "Observe état, valeur 6 et type désérialisé. Crée un Job qui throw puis un qui dépasse la borne courte : distingue erreur distante, timeout et résultat vide. Vérifie qu’aucun Job du laboratoire ne reste actif après la procédure. Résultat attendu : Résultat normal collecté, erreur propagée, attente bornée et nettoyage ciblé ; tests PowerShell 7 à conserver séparément de 5.1.",
      answers: [
        "Le résultat final déjà vérifié.",
        "Un fichier JSON sur le disque.",
        "Un objet décrivant le travail lancé.",
      ],
      correct: 2,
      objectives: ["Travail en arrière-plan et objets sérialisés"],
      documentTopics: [
        "powershell-manual-527771d701b9995feaf8",
        "powershell-manual-bab7f8fa54e1104a0dbd",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Les variables appelantes ne sont pas automatiquement partagées ; utilise des paramètres ou les mécanismes documentés. Le nettoyage vise ce Job précis. Une concurrence de plusieurs producteurs exige une stratégie d’écriture et des limites ; elle ne rend pas une publication de fichier atomique par magie.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Résultat normal collecté, erreur propagée, attente bornée et nettoyage ciblé ; tests PowerShell 7 à conserver séparément de 5.1.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'docker': [
    Lesson(
      id: "docker-finish-multi-etapes",
      title: "Séparer préparation et image finale",
      body:
          "Un FROM ... AS preparation nomme une étape de build. Un second FROM repart d’une autre base ; COPY --from=preparation importe seulement le résultat choisi. Les fichiers laissés uniquement dans la première étape ne sont pas automatiquement présents dans la finale. Ce laboratoire transforme un message avec tr plutôt que d’exiger un compilateur ou une application encore inconnue. Une construction reproductible doit encore fixer les bases, sources, plateforme et outils ; le multi-étapes ne suffit pas à cette garantie.",
      example:
          "FROM alpine:3.22 AS preparation\nWORKDIR /travail\nCOPY message.txt .\nRUN tr 'a-z' 'A-Z' < message.txt > resultat.txt\nFROM alpine:3.22\nCOPY --from=preparation /travail/resultat.txt /message.txt\nUSER 10001:10001\nCMD [\"cat\", \"/message.txt\"]",
      task:
          "Construis, exécute et inspecte la finale ; compare un message modifié puis un contexte sans message.txt. Conserve les traces du cache et la preuve d’absence du fichier source interne dans la finale.",
      chapter: "Approfondissements · Séparer préparation et image finale",
      codeLanguage: "Dockerfile",
      question: "Que fait le second FROM sans lien de copie explicite ?",
      explanation:
          "Les transferts entre étapes sont explicites. Le cache et le contenu distribué ont des cycles distincts.",
      independentPractice:
          "Construis, exécute et inspecte la finale ; compare un message modifié puis un contexte sans message.txt. Conserve les traces du cache et la preuve d’absence du fichier source interne dans la finale. Résultat attendu : BONJOUR pour la fixture ASCII, COPY absent refusé ; image finale distincte des étapes de préparation, digests et limites documentés.",
      answers: [
        "Il repart d’une base distincte.",
        "Il concatène automatiquement tous les répertoires de préparation.",
        "Il efface les caches du moteur.",
      ],
      correct: 0,
      objectives: ["Séparer préparation et image finale"],
      documentTopics: ["https://docs.docker.com/build/building/multi-stage/"],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Crée message.txt contenant bonjour et enregistre ce Dockerfile dans un contexte neuf. build -t atelier-multi:test . doit préparer le résultat. run --rm affiche BONJOUR. Inspecte ensuite /travail/message.txt dans la finale : il doit être absent. Les étapes intermédiaires peuvent rester dans le cache du builder ; absence dans l’image finale ne signifie pas effacement de tous les caches.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "BONJOUR pour la fixture ASCII, COPY absent refusé ; image finale distincte des étapes de préparation, digests et limites documentés.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "docker-finish-secrets-registre",
      title: "Secrets de build et identité au registre",
      body:
          "Un registre stocke des images ; tag donne un nom déplaçable et digest désigne un contenu. pull récupère, tag ajoute un nom local et push publie vers une cible autorisée. Aucun registre distant n’est modifié dans ce laboratoire. Une authentification réelle doit passer par un mécanisme approprié et un gestionnaire de credentials, sans mot de passe dans la ligne conservée. BuildKit peut monter un secret seulement pour l’instruction RUN qui le demande ; ARG/ENV ou COPY ne sont pas adaptés à cette confidentialité.",
      example:
          "# syntax=docker/dockerfile:1\nFROM alpine:3.22\nRUN --mount=type=secret,id=jeton,required=true test -s /run/secrets/jeton\nCMD [\"echo\", \"Contrôle de présence terminé\"]",
      task:
          "Écris la commande exacte dans ton carnet et teste secret présent, absent et vide. Inspecte la finale et history sans exposer de vrai secret. Pour un registre local déjà autorisé, documente push/pull et compare le digest ; sinon garde cette partie ouverte.",
      chapter: "Approfondissements · Secrets de build et identité au registre",
      codeLanguage: "Dockerfile",
      question: "Quel mécanisme faut-il éviter pour un secret de build ?",
      explanation:
          "Les couches et métadonnées peuvent conserver la donnée. Le programme exécuté doit également éviter de l’écrire ou de l’afficher.",
      independentPractice:
          "Teste fichier fictif non vide, montage absent et fichier vide dans des constructions distinctes avec docker build --no-cache. Le premier doit réussir ; les deux autres doivent échouer lorsque RUN est réellement exécutée. Conserve le code, les traces CACHED éventuelles, le tag et l’image effectivement créée ; une étape de cache réutilisée n’a pas relu le secret. Inspecte la finale et history sans vrai secret. Le scénario d’un registre local autorisé garde ses propres preuves push/pull/digest et reste ouvert sans cet environnement.",
      answers: [
        "Un fichier fictif isolé pour le test.",
        "ARG/ENV puis suppression du fichier dans une couche ultérieure.",
        "Un montage BuildKit limité à RUN.",
      ],
      correct: 1,
      objectives: ["Secrets de build et identité au registre"],
      documentTopics: [
        "docker-manual-31be6e019b8430333bb3",
        "https://docs.docker.com/build/building/secrets/",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Crée un fichier jeton-fictif.txt strictement sans valeur réelle. Depuis ce dossier, lance « docker build --secret id=jeton,src=jeton-fictif.txt -t atelier-secret:test . » : le dernier argument point choisit le contexte. Le test n’affiche ni ne copie le contenu. Une instruction de build pourrait malgré tout publier un secret par ses propres sorties : le montage ne corrige pas un programme qui l’exfiltre.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Succès seulement pour fichier fictif non vide ; refus du secret requis absent et vide. Aucune publication distante non autorisée.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "docker-finish-dependance-compose",
      title: "Deux services et disponibilité initiale",
      body:
          "Un service Compose utilise le nom du service comme nom DNS sur le réseau de projet. Le client ci-dessous attend le healthcheck de web puis réalise une requête depuis le réseau interne. service_healthy organise ce démarrage ; il ne relance pas automatiquement le client fini après chaque future panne. Le client wget possède son propre délai et code : le processus créé, la sonde et le résultat utile restent trois observations.",
      example:
          "services:\n  web:\n    image: nginx:alpine\n    healthcheck:\n      test: [\"CMD\", \"wget\", \"-q\", \"-O\", \"/dev/null\", \"http://127.0.0.1/\"]\n      interval: 3s\n      timeout: 2s\n      retries: 10\n  client:\n    image: alpine:3.22\n    depends_on:\n      web:\n        condition: service_healthy\n    command: [\"wget\", \"-T\", \"5\", \"-q\", \"-O\", \"-\", \"http://web:80/\"]",
      task:
          "Teste le fichier normal puis la sonde vers une page absente, puis un nom DNS de client incorrect. Observe quel stade empêche ou fait échouer le client ; corrige une seule cause à la fois.",
      chapter: "Approfondissements · Deux services et disponibilité initiale",
      codeLanguage: "YAML",
      question: "Dans le client, pourquoi http://web:80 convient-il ?",
      explanation:
          "Le nom de service relie les conteneurs de ce réseau. Aucune publication hôte n’est nécessaire pour cette requête interne.",
      independentPractice:
          "Teste le fichier normal puis la sonde vers une page absente, puis un nom DNS de client incorrect. Observe quel stade empêche ou fait échouer le client ; corrige une seule cause à la fois. Résultat attendu : Réponse nginx dans le cas normal, échec de sonde avant création du client ou échec wget borné selon la panne choisie.",
      answers: [
        "Parce que 80 est toujours un port du poste.",
        "Parce que Compose publie tout réseau sur Internet.",
        "Parce que web est résolu sur le réseau du projet.",
      ],
      correct: 2,
      objectives: ["Deux services et disponibilité initiale"],
      documentTopics: [
        "docker-manual-3e5c90dfd72f625ddd20",
        "docker-manual-4a5e9b2dd94b494726db",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Enregistre dans un dossier neuf ; compose -p dependance-reference config puis up --abort-on-container-exit --exit-code-from client permet de relier le code final à ce client. Ne confonds pas cet arrêt de démonstration avec une politique de service durable. Conserve les logs du client et le code de sa requête.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Réponse nginx dans le cas normal, échec de sonde avant création du client ou échec wget borné selon la panne choisie.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
  'kubernetes': [
    Lesson(
      id: "kubernetes-finish-configuration-complete",
      title: "Comparer configuration en variable et fichier",
      body:
          "Après un ConfigMap, ce Pod complet consomme la même clé de deux façons : variable MESSAGE au lancement et fichier monté sous /config. Le programme répète trois observations bornées, suffisamment espacées pour une mise à jour de laboratoire ; le délai d’actualisation réel du volume dépend du kubelet. Un Secret aurait un autre besoin de protection, mais la représentation base64 seule n’en garantit pas le chiffrement.",
      example:
          "apiVersion: v1\nkind: ConfigMap\nmetadata: {name: message-config, namespace: atelier}\ndata: {message: Bonjour}\n---\napiVersion: v1\nkind: Pod\nmetadata: {name: configuration-test, namespace: atelier}\nspec:\n  restartPolicy: Never\n  containers:\n    - name: observation\n      image: busybox:1.37\n      command: [sh, -c, 'for i in 1 2 3; do echo \"\$MESSAGE\"; cat /config/message; sleep 45; done']\n      env:\n        - name: MESSAGE\n          valueFrom:\n            configMapKeyRef: {name: message-config, key: message}\n      volumeMounts:\n        - {name: configuration, mountPath: /config, readOnly: true}\n  volumes:\n    - name: configuration\n      configMap: {name: message-config}",
      task:
          "Compare variable et fichier avant/après une modification fictive. Relance un Pod avec un nom neuf après modification : la variable doit alors prendre la nouvelle valeur. Teste clé absente et observe les événements avant démarrage.",
      chapter:
          "Approfondissements · Comparer configuration en variable et fichier",
      codeLanguage: "YAML",
      question:
          "Quelle valeur du même processus peut changer sans recréer le conteneur dans cette expérience ?",
      explanation:
          "Il faut encore que le programme relise le fichier. Le montage subPath et les objets immuables ont d’autres limites à examiner.",
      independentPractice:
          "Compare variable et fichier avant/après une modification fictive. Relance un Pod avec un nom neuf après modification : la variable doit alors prendre la nouvelle valeur. Teste clé absente et observe les événements avant démarrage. Résultat attendu : Variable ancienne dans le même processus, fichier éventuellement actualisé après délai observé ; variable nouvelle au prochain lancement ; clé manquante diagnostiquée.",
      answers: [
        "Le fichier projeté relu après actualisation.",
        "La variable injectée au démarrage automatiquement.",
        "Le nom du namespace dans le manifeste local seulement.",
      ],
      correct: 0,
      objectives: ["Comparer configuration en variable et fichier"],
      documentTopics: [
        "kubernetes-manual-cda989f66c96a06b1aba",
        "kubernetes-manual-0fd74c93e1c6ba13e6c2",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Les trois itérations et le sleep se déroulent dans le conteneur de laboratoire ; ils ne sont pas un délai à faire attendre à l’application de cours. Applique le fichier, attends le Pod et lis logs en suivi. Modifie seulement message dans le ConfigMap par un second apply. Si la mise à jour dépasse la durée d’observation, note cette limite puis augmente volontairement le nombre borné d’observations ; n’invente pas une actualisation immédiate.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Variable ancienne dans le même processus, fichier éventuellement actualisé après délai observé ; variable nouvelle au prochain lancement ; clé manquante diagnostiquée.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "kubernetes-finish-rbac-complet",
      title: "Créer et vérifier un octroi RBAC minimal",
      body:
          "Un Role porte des règles additives dans un namespace. Le RoleBinding relie ce rôle à un sujet ; il ne crée pas une règle de refus qui annulerait d’autres octrois. Le ServiceAccount lecteur ci-dessous peut lire les Pods dans atelier si aucun autre octroi n’élargit cette identité. Il ne doit pas obtenir les Secrets ni la suppression des Pods par ce rôle. La requête de contrôle doit utiliser la bonne identité.",
      example:
          "apiVersion: v1\nkind: ServiceAccount\nmetadata:\n  name: lecteur\n  namespace: atelier\nautomountServiceAccountToken: false\n---\napiVersion: rbac.authorization.k8s.io/v1\nkind: Role\nmetadata:\n  name: lecture-pods\n  namespace: atelier\nrules:\n  - apiGroups: [\"\"]\n    resources: [pods]\n    verbs: [get, list, watch]\n---\napiVersion: rbac.authorization.k8s.io/v1\nkind: RoleBinding\nmetadata:\n  name: lecteur-pods\n  namespace: atelier\nsubjects:\n  - kind: ServiceAccount\n    name: lecteur\n    namespace: atelier\nroleRef:\n  apiGroup: rbac.authorization.k8s.io\n  kind: Role\n  name: lecture-pods",
      task:
          "Vérifie list pods autorisé, delete pods et get secrets refusés. Contrôle aussi un autre namespace. Si une permission inattendue existe, examine tous les bindings qui s’ajoutent pour le même sujet.",
      chapter: "Approfondissements · Créer et vérifier un octroi RBAC minimal",
      codeLanguage: "YAML",
      question:
          "Une règle RBAC de lecture des Pods peut-elle annuler un autre octroi plus large ?",
      explanation:
          "Diagnostiquer un octroi implique les bindings et rôles de cette identité ; l’absence de règle explicite dans ce seul fichier ne démontre pas toute la politique.",
      independentPractice:
          "Vérifie list pods autorisé, delete pods et get secrets refusés. Contrôle aussi un autre namespace. Si une permission inattendue existe, examine tous les bindings qui s’ajoutent pour le même sujet. Résultat attendu : Résultats conformes à la somme des règles effectivement actives, identité et portée explicites, aucun Secret affiché.",
      answers: [
        "Oui, le nom lecteur est prioritaire.",
        "Non, les permissions RBAC sont additives.",
        "Oui, le namespace efface toutes les autres règles.",
      ],
      correct: 1,
      objectives: ["Créer et vérifier un octroi RBAC minimal"],
      documentTopics: [
        "kubernetes-manual-e08f561860f8dc75a094",
        "kubernetes-manual-046f111ab8c0d26131b3",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "Lis apiGroups, resources et verbs puis le sujet/namespace du binding. Applique dans le cluster local. can-i --as=system:serviceaccount:atelier:lecteur exige que ton identité ait le droit d’impersonation ; un refus de cette capacité n’est pas encore la réponse sur le Role lecteur.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "Résultats conformes à la somme des règles effectivement actives, identité et portée explicites, aucun Secret affiché.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
    Lesson(
      id: "kubernetes-finish-jobs-chronologie",
      title: "Travaux finis, répétition et idempotence",
      body:
          "Un Job cherche à obtenir un nombre de terminaisons réussies et peut relancer un travail défaillant. Le programme doit donc supporter une répétition ou disposer d’une déduplication : un Job ne promet pas un effet externe exactement une fois. Un CronJob crée des Jobs selon un calendrier ; fuseau, concurrence, échéance manquée et historique doivent être explicités. Le laboratoire commence par une action sans effet extérieur qui affiche un résultat déterministe.",
      example:
          "apiVersion: batch/v1\nkind: Job\nmetadata: {name: calcul-test, namespace: atelier}\nspec:\n  backoffLimit: 1\n  activeDeadlineSeconds: 60\n  template:\n    spec:\n      restartPolicy: Never\n      containers:\n        - name: calcul\n          image: busybox:1.37\n          command: [sh, -c, 'echo 6']",
      task:
          "Applique, attends condition=complete avec un timeout puis rapproche logs et état. Dans un fichier séparé, termine par 7 : observe le Job échoué et les tentatives bornées. Construis ensuite un CronJob sans effet externe, spécifie concurrencyPolicy et timeZone selon la version compatible, et observe deux Jobs réels.",
      chapter: "Approfondissements · Travaux finis, répétition et idempotence",
      codeLanguage: "YAML",
      question:
          "Pourquoi un Job qui écrit à l’extérieur doit-il penser aux doublons ?",
      explanation:
          "Le contrôleur et le système extérieur ne constituent pas une transaction unique. L’idempotence et les identifiants d’opération relèvent du contrat du programme.",
      independentPractice:
          "Applique, attends condition=complete avec un timeout puis rapproche logs et état. Dans un fichier séparé, termine par 7 : observe le Job échoué et les tentatives bornées. Construis ensuite un CronJob sans effet externe, spécifie concurrencyPolicy et timeZone selon la version compatible, et observe deux Jobs réels. Résultat attendu : 6 et Job Complete pour le succès, échec conservé et borne observée ; l’exercice CronJob reste ouvert tant que ses deux occurrences ne sont pas observées.",
      answers: [
        "Parce qu’un redémarrage ou une relance peut répéter une action.",
        "Parce que les labels chiffrent les écritures.",
        "Parce que Complete garantit exactement une écriture.",
      ],
      correct: 0,
      objectives: ["Travaux finis, répétition et idempotence"],
      documentTopics: [
        "https://kubernetes.io/docs/concepts/workloads/controllers/job/",
        "https://kubernetes.io/docs/concepts/workloads/controllers/cron-jobs/",
      ],
      sections: [
        LessonSection(
          'Comprendre et lire le bloc',
          "backoffLimit borne des échecs et activeDeadlineSeconds la durée totale ; ni l’un ni l’autre n’atteste le résultat métier sans lecture de la sortie. Une reprise de commande doit considérer les Jobs déjà existants : choisir un nom neuf pour une nouvelle expérience.",
        ),
        LessonSection(
          'Résultat à vérifier',
          "6 et Job Complete pour le succès, échec conservé et borne observée ; l’exercice CronJob reste ouvert tant que ses deux occurrences ne sont pas observées.",
        ),
      ],
      requiresPractice: true,
      estimatedMinutes: 45,
    ),
  ],
};
