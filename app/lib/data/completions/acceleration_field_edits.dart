part of '../catalog.dart';

Lesson _withAccelerationFieldEdits(Lesson original) {
  final source =
      _accelerationReplacementLessons[original.id] ??
      _withAccelerationModuleEdit(original);
  switch (source.id) {
    case "plc-pro-4-1":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-2":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-3":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-4":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-5":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-6":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-7":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-8":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-9":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "plc-pro-4-10":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              section.title == "Vérifier les fronts en simulation"
                  ? LessonSection(
                      section.title,
                      "Pour une preuve par cycle, configure une trace de Capteur, Front.Q et Compteur déclenchée par la tâche, ou exécute un cycle à la fois si l’outil le permet. Applique FALSE, TRUE, TRUE, FALSE et TRUE, puis conserve les cinq observations : Q vaut FALSE, TRUE, FALSE, FALSE et TRUE, tandis que Compteur vaut 0,1,1,1 et 2 pour un état initial bas. Le rafraîchissement libre de la table de surveillance peut manquer une impulsion Q d’un seul cycle ; une valeur non vue à l’écran ne prouve pas qu’elle n’a pas existé. Une impulsion physique plus courte que la tâche peut aussi rester non échantillonnée. Variables internes seulement : aucun capteur physique n’est validé.",
                      code: section.code,
                    )
                  : (section),
        ],
      );
    case "powershell-finish-jobs-sessions":
      return _copyAccelerationLesson(
        source,
        sections: [
          for (var index = 0; index < source.sections.length; index++)
            for (final section in [source.sections[index]])
              index == 0
                  ? LessonSection(
                      section.title,
                      "# Recevoir un résultat et nettoyer le travail\n\nUn Job démarre un travail dans un autre processus. L'objet renvoyé immédiatement décrit ce travail ; il ne contient pas encore nécessairement le résultat attendu. `Wait-Job -Timeout 10` attend au maximum dix secondes à partir de cet appel. Si cette borne est dépassée, il ne renvoie aucun objet et le travail peut continuer. `Receive-Job` collecte ses résultats et ses erreurs. Une représentation passée entre processus peut perdre les méthodes de l'objet original : vérifier ses propriétés selon le contrat.\n\nEnregistrer l'exemple sous `example.ps1` en UTF-8, puis le lancer avec un PowerShell 7.6 déjà préparé : `pwsh -NoLogo -NoProfile -File ./example.ps1`. Il produit la valeur 6 seulement après validation et nettoyage. Ce cours conserve le script ; l'exécution se fait dans le terminal indiqué. L'exemple doit être lancé comme fichier, et non collé après une autre instruction : `[CmdletBinding()]` et `param()` déclarent son interface au début.\n\nLes variables sont nommées par `\$nom`. `\$null` marque ici l'absence de travail ou d'erreur. `@()` crée un tableau vide et `@(commande)` conserve un tableau même si la commande renvoie zéro ou un objet. Les indices commencent à zéro : `\$resultats[0]` lit le premier. Le contrôle `Count -ne 1` vérifie d'abord qu'il y a un seul objet. L'opérateur `-or` arrête l'évaluation dès qu'un test vrai suffit ; le premier objet n'est donc pas lu pour un tableau vide dans ce contrôle.\n\n`try` contient les opérations susceptibles d'échouer. Avec `-ErrorAction Stop`, une erreur d'une commande passe au `catch`, qui reçoit l'`ErrorRecord` dans `\$_`. Cet objet conserve les informations de l'erreur ; le script le garde dans `\$erreurTravail`. `throw` produit une erreur et interrompt le chemin normal. La préférence locale `Stop` explicite également la propagation attendue dans ce script. Elle ne modifie pas un profil ni une session extérieure lorsqu'on lance le fichier avec `&` ou `-File`.\n\n`finally` est parcouru à la sortie de ce traitement, avec ou sans erreur. Il utilise seulement l'objet `\$travail` créé par cet appel. Si son état n'est pas `Completed`, `Failed` ou `Stopped`, le script tente `Stop-Job`. Il tente ensuite `Remove-Job -Force` dans un second `try/catch` : une erreur d'arrêt ne doit pas empêcher cette seconde tentative. Ne pas sélectionner et supprimer tous les Jobs de la session ; un autre travail peut appartenir à une autre activité.\n\nL'arrêt et la suppression ont deux rôles : terminer le travail si nécessaire et retirer son enregistrement ainsi que les résultats retenus. Ils n'annulent pas une écriture externe déjà effectuée. Si l'une de ces commandes échoue, cette erreur reste visible et le nettoyage ne peut pas être déclaré réussi. Une fermeture forcée du runtime ou une coupure ne donne pas la même garantie qu'une sortie gérée du script.\n\nAprès le nettoyage, les erreurs correspondantes sont affichées sur le flux d'avertissement. `-WarningAction Continue` évite qu'une préférence d'avertissement `Stop` masque l'erreur du travail. Le script relance d'abord l'erreur du travail si elle existe ; sinon, il relance la première erreur de nettoyage. Sans erreur, il émet la valeur 6. Le flux de succès ne mélange donc pas valeur métier et diagnostic.\n\nDans un dossier de test, conserver un Job témoin avant chaque appel, puis comparer les IDs des Jobs avant/après. Les fixtures complètes fournies couvrent le résultat normal, une erreur volontaire dans le travail, un travail de vingt secondes avec attente d'une seconde et une erreur de contrôle ajoutée après le vrai `Remove-Job`. Cette dernière variante vérifie la priorité des erreurs ; elle ne prouve pas qu'une suppression ayant réellement échoué retire un Job. Ne pas présenter son résultat comme tel. Garder chaque variante et ses sorties sous un nom distinct, puis expliquer pourquoi le Job témoin doit survivre.\n\nAttendus : 6 et aucun nouvel enregistrement dans le cas normal ; erreur originale et aucun résultat métier pour `throw` ; `Delai depasse` et nettoyage ciblé pour le délai. Une panne réelle du nettoyage doit garder son diagnostic. Relier chaque conclusion à la version du runtime, aux codes et aux objets réellement observés ; un contrôle de syntaxe ne lance pas les Jobs.\n",
                      code: section.code,
                    )
                  : (section),
        ],
        example:
            "[CmdletBinding()]\nparam()\n\$ErrorActionPreference = 'Stop'\n\$travail = \$null\n\$erreurTravail = \$null\n\$erreursNettoyage = @()\n\$resultats = @()\ntry {\n    \$travail = Start-Job -ScriptBlock { [pscustomobject]@{ valeur = 2 * 3 } } -ErrorAction Stop\n    \$termine = Wait-Job -Job \$travail -Timeout 10 -ErrorAction Stop\n    if (\$null -eq \$termine) { throw 'Delai depasse' }\n    \$resultats = @(Receive-Job -Job \$travail -ErrorAction Stop)\n    if (\$travail.State -ne 'Completed' -or \$resultats.Count -ne 1 -or\n        \$resultats[0].valeur -ne 6) {\n        throw 'Resultat unique 6 attendu'\n    }\n} catch {\n    \$erreurTravail = \$_\n} finally {\n    if (\$null -ne \$travail) {\n        try {\n            if (\$travail.State -notin @('Completed', 'Failed', 'Stopped')) {\n                Stop-Job -Job \$travail -ErrorAction Stop\n            }\n        } catch {\n            \$erreursNettoyage += \$_\n        }\n        try {\n            Remove-Job -Job \$travail -Force -ErrorAction Stop\n        } catch {\n            \$erreursNettoyage += \$_\n        }\n    }\n}\nforeach (\$erreurNettoyage in \$erreursNettoyage) {\n    Write-Warning -Message ('Nettoyage incomplet : ' + \$erreurNettoyage.Exception.Message) -WarningAction Continue\n}\nif (\$null -ne \$erreurTravail) { throw \$erreurTravail }\nif (\$erreursNettoyage.Count -gt 0) { throw \$erreursNettoyage[0] }\n\$resultats[0].valeur",
        task:
            "Observe état, valeur 6 et représentation désérialisée. Exécute les fixtures normal, throw et timeout dans un PowerShell 7.6 déjà disponible. Relève les IDs de Job avant/après, y compris un témoin sans rapport conservé. Dans la copie identifiée throw_cleanup_error, vérifie que le diagnostic de nettoyage ne remplace pas l’erreur initiale. Une suppression réellement impossible reste un échec visible.",
        independentPractice:
            "Enregistrer example.ps1 puis suivre le projet powershell-jobs et ses quatre fixtures complètes. Attendre 6 seulement après collecte, validation et nettoyage. Pour throw et timeout, garder l’erreur et aucun Job supplémentaire ; le Job témoin doit rester. L’injection après Remove-Job vérifie la priorité des erreurs, pas une suppression réussie malgré un vrai échec de Remove-Job. Conserver version, flux, avertissements, codes et SHA. Les preuves 5.1 et AST ne valident pas PowerShell 7.6.",
      );
    case "git-finish-sous-modules":
      return _copyAccelerationLesson(
        source,
        task:
            "Clone le superprojet vers un chemin neuf, vérifie la dépendance avant/après update et son ID exact. Ajoute un commit dans la bibliothèque, observe que le superprojet ne change pas automatiquement son gitlink, puis mets-le à jour explicitement et teste la dépendance. Pour distinguer URL relative et dossier courant, réalise ensuite git-accel-origin-chemins avec un clone sous copies distantes : compare les deux chemins candidats avant init. Conserve séparément refus transport et source absente ; le nouveau gitlink ne doit pas suivre automatiquement HEAD de la bibliothèque.",
      );
    case "docker-finish-secrets-registre":
      return _copyAccelerationLesson(
        source,
        task:
            "Utilise le projet versionné docker-secret-cases : trois builds séparés avec --no-cache, secrets fictifs non vide/absent/vide hors du contexte et tags neufs. Note les codes réellement observés, les traces de cache et l’ID seulement si l’image a effectivement été créée. Inspecte finale et history sans vrai secret, en expliquant les limites de ces vues. Le registre garde ses propres preuves push/pull/digest et reste ouvert sans environnement autorisé.",
      );
    case "flutter-finish-save-confirmation":
      return _copyAccelerationLesson(
        source,
        task:
            "Extrais le dépôt derrière une interface et remplace la minuterie par un Completer contrôlé dans le test, puis implémente le vrai stockage versionné. Poursuis avec la leçon de réconciliation : une erreur après commit peut imposer une relecture du principal avant tout nouvel ajout ; mounted ne décrit que la durée de vie de l’écran.",
      );
    default:
      return source;
  }
}

Lesson _copyAccelerationLesson(
  Lesson source, {
  String? title,
  String? body,
  String? question,
  List<String>? answers,
  int? correct,
  String? explanation,
  String? starter,
  String? solution,
  String? task,
  String? example,
  String? chapter,
  List<String>? objectives,
  List<LessonSection>? sections,
  List<QuizQuestion>? additionalQuestions,
  String? independentPractice,
  int? estimatedMinutes,
  String? typeChecks,
  bool? requiresPractice,
  String? codeLanguage,
  List<String>? documentTopics,
  bool? supplementaryPractice,
}) {
  if (source.reading != null) {
    throw StateError('Unexpected reading replacement');
  }
  return Lesson(
    id: source.id,
    title: title ?? source.title,
    body: body ?? source.body,
    question: question ?? source.question,
    answers: answers ?? source.answers,
    correct: correct ?? source.correct,
    explanation: explanation ?? source.explanation,
    starter: starter ?? source._starter,
    solution: solution ?? source.solution,
    task: task ?? source.task,
    example: example ?? source.example,
    chapter: chapter ?? source.chapter,
    objectives: objectives ?? source.objectives,
    sections: sections ?? source.sections,
    additionalQuestions: additionalQuestions ?? source.additionalQuestions,
    independentPractice: independentPractice ?? source.independentPractice,
    estimatedMinutes: estimatedMinutes ?? source.estimatedMinutes,
    typeChecks: typeChecks ?? source.typeChecks,
    requiresPractice: requiresPractice ?? source.requiresPractice,
    codeLanguage: codeLanguage ?? source.codeLanguage,
    documentTopics: documentTopics ?? source.documentTopics,
    supplementaryPractice:
        supplementaryPractice ?? source.supplementaryPractice,
    rules: source.rules,
    exercise: source.exercise,
    challenge: source.challenge,
    browserExercise: source.browserExercise,
  );
}
