part of '../catalog.dart';

const _rubyEncodingContract =
    'Une chaîne Ruby associe des octets à un encodage. valid_encoding? vérifie que les octets ont un sens pour cette étiquette. Une même suite peut être valide en ISO-8859-1 et invalide en UTF-8. Par défaut, lire attend de l’UTF-8. Si la source fournit du Latin-1, indique explicitement origine: "ISO-8859-1". Toute autre valeur du paramètre est refusée.\n\n'
    'L’importateur vérifie que raw est une String de 80 octets au plus. Il en fait une copie avec dup. Sur cette copie, force_encoding change l’étiquette et préserve les octets. Le contrôle valid_encoding? précède encode, car une conversion vers le même encodage peut simplement recopier les octets. encode convertit en UTF-8, puis unicode_normalize(:nfc) compose les caractères quand c’est possible.\n\n'
    'Un é occupe un octet en Latin-1 et deux en UTF-8. Après conversion, 40 lettres é occupent donc 80 octets et passent le contrôle. Avec 41 lettres, on atteint 82 octets et le programme refuse le texte. Vérifie avec bytesize. Le nombre de points de code donné par length peut aussi différer du nombre de symboles perçus à l’écran. Le résultat doit contenir du texte non blanc, sans caractère de contrôle. freeze empêche sa modification ultérieure.\n\n'
    'Le dépôt de dépenses impose un autre contrat. Sa méthode add reçoit une chaîne déjà encodée en UTF-8. Elle vérifie l’étiquette, la validité et la taille avant de publier une révision. Si tu importes des données Latin-1, appelle d’abord Etiquette.lire puis transmets son résultat au dépôt.';

const _rubyEncodingExercise =
    'Extrais le projet entier, puis ouvre un terminal dans projects/ruby, le dossier contenant checks.rb et etiquette.rb. Garde les deux dossiers voisins ruby-depot-fix et ruby-depot-regression. Avec Ruby 3.4, lance les deux commandes de la procédure locale.\n\n'
    'Prédis le résultat pour un e suivi d’un accent aigu combinant et pour l’octet E9 déclaré en ISO-8859-1. Compare les octets et l’encodage d’origine avant et après chaque appel. Vérifie la frontière de 40 puis 41 lettres é, la suite UTF-8 invalide C3 28, une origine inconnue, une chaîne vide et une tabulation.\n\n'
    'Dans une copie de travail, retire uniquement la vérification de l’étiquette UTF-8 de la catégorie dans le dépôt. Relance le second essai et explique le premier écart. Restaure le fichier, puis vérifie les quatre contrôles de régression.';

final _rubyAccelerationLessons = <Lesson>[
  Lesson(
    id: "ruby-project-encoding-contract",
    title: "Convertir une origine déclarée avant de borner le texte",
    body: _rubyEncodingContract,
    question: "Que fait force_encoding sur une String ?",
    answers: [
      "Il change l’étiquette d’encodage sans transcoder ses octets",
      "Il convertit toujours les octets vers UTF-8",
      "Il garantit le respect de la borne après conversion",
    ],
    correct: 0,
    explanation:
        "La conversion réelle est encode ; elle peut changer la taille, qui doit être contrôlée après conversion selon le contrat métier.",
    starter: "",
    solution:
        "# FICHIER etiquette.rb\n# frozen_string_literal: true\n\nmodule Etiquette\n  class Refus < StandardError; end\n\n  # Les octets ne portent pas leur encodage. L'appelant fournit le contrat\n  # d'origine ; force_encoding l'etiquette, encode le convertit reellement.\n  def self.lire(raw, origine: \"UTF-8\")\n    raise Refus, \"Octets attendus\" unless raw.is_a?(String)\n    raise Refus, \"Origine inconnue\" unless [\"UTF-8\", \"ISO-8859-1\"].include?(origine)\n    raise Refus, \"Taille brute\" if raw.bytesize > 80\n    text = raw.dup.force_encoding(origine)\n    raise Refus, \"Encodage invalide\" unless text.valid_encoding?\n    utf8 = text.encode(Encoding::UTF_8).unicode_normalize(:nfc)\n    if utf8.empty? || utf8.match?(/\\A[[:space:]]*\\z/) || utf8.match?(/[[:cntrl:]]/) || utf8.bytesize > 80\n      raise Refus, \"Libelle invalide\"\n    end\n    utf8.freeze\n  rescue EncodingError => error\n    raise Refus, \"Conversion impossible\", cause: error\n  end\nend\n\n\n# FICHIER checks.rb\n# frozen_string_literal: true\nrequire_relative \"etiquette\"\n\ncount = 0\ncas = lambda do |name, &action|\n  action.call\n  count += 1\n  puts \"OK #{name}\"\nend\nrefus = lambda do |raw, **opts|\n  rejected = false\n  begin\n    Etiquette.lire(raw, **opts)\n  rescue Etiquette::Refus\n    rejected = true\n  end\n  raise \"Refus attendu\" unless rejected\nend\ncas.call(\"nfc\") { raise unless Etiquette.lire(\"Cafe\\u0301\") == \"Café\" }\ncas.call(\"latin1-conversion\") { raise unless Etiquette.lire(\"Caf\\xE9\".b, origine: \"ISO-8859-1\") == \"Café\" }\ncas.call(\"original-intact\") do\n  raw = \"Caf\\xE9\".b\n  before = raw.dup\n  Etiquette.lire(raw, origine: \"ISO-8859-1\")\n  raise unless raw == before && raw.encoding == Encoding::BINARY\nend\ncas.call(\"80-octets\") { raise unless Etiquette.lire(\"é\" * 40).bytesize == 80 }\ncas.call(\"expansion-conversion-refusee\") { refus.call(\"\\xE9\".b * 41, origine: \"ISO-8859-1\") }\ncas.call(\"refus-utf8\") { refus.call(\"\\xC3\\x28\".b) }\ncas.call(\"refus-81-octets\") { refus.call(\"a\" * 81) }\ncas.call(\"refus-origine\") { refus.call(\"ok\", origine: \"Windows-1252\") }\ncas.call(\"refus-vide\") { refus.call(\"\") }\ncas.call(\"refus-controle\") { refus.call(\"A\\tB\") }\ncas.call(\"frozen\") do\n  text = Etiquette.lire(\"Café\")\n  raised = false\n  begin; text << \"!\"; rescue FrozenError; raised = true; end\n  raise unless raised\nend\ncas.call(\"points-et-graphemes\") do\n  text = \"👨‍👩‍👧‍👦\"\n  raise unless text.length == 7 && text.scan(/\\X/).length == 1\nend\nputs \"#{count} contrats verifies\"\n",
    task: _rubyEncodingExercise,
    example:
        "# FICHIER etiquette.rb\n# frozen_string_literal: true\n\nmodule Etiquette\n  class Refus < StandardError; end\n\n  # Les octets ne portent pas leur encodage. L'appelant fournit le contrat\n  # d'origine ; force_encoding l'etiquette, encode le convertit reellement.\n  def self.lire(raw, origine: \"UTF-8\")\n    raise Refus, \"Octets attendus\" unless raw.is_a?(String)\n    raise Refus, \"Origine inconnue\" unless [\"UTF-8\", \"ISO-8859-1\"].include?(origine)\n    raise Refus, \"Taille brute\" if raw.bytesize > 80\n    text = raw.dup.force_encoding(origine)\n    raise Refus, \"Encodage invalide\" unless text.valid_encoding?\n    utf8 = text.encode(Encoding::UTF_8).unicode_normalize(:nfc)\n    if utf8.empty? || utf8.match?(/\\A[[:space:]]*\\z/) || utf8.match?(/[[:cntrl:]]/) || utf8.bytesize > 80\n      raise Refus, \"Libelle invalide\"\n    end\n    utf8.freeze\n  rescue EncodingError => error\n    raise Refus, \"Conversion impossible\", cause: error\n  end\nend\n\n\n# FICHIER checks.rb\n# frozen_string_literal: true\nrequire_relative \"etiquette\"\n\ncount = 0\ncas = lambda do |name, &action|\n  action.call\n  count += 1\n  puts \"OK #{name}\"\nend\nrefus = lambda do |raw, **opts|\n  rejected = false\n  begin\n    Etiquette.lire(raw, **opts)\n  rescue Etiquette::Refus\n    rejected = true\n  end\n  raise \"Refus attendu\" unless rejected\nend\ncas.call(\"nfc\") { raise unless Etiquette.lire(\"Cafe\\u0301\") == \"Café\" }\ncas.call(\"latin1-conversion\") { raise unless Etiquette.lire(\"Caf\\xE9\".b, origine: \"ISO-8859-1\") == \"Café\" }\ncas.call(\"original-intact\") do\n  raw = \"Caf\\xE9\".b\n  before = raw.dup\n  Etiquette.lire(raw, origine: \"ISO-8859-1\")\n  raise unless raw == before && raw.encoding == Encoding::BINARY\nend\ncas.call(\"80-octets\") { raise unless Etiquette.lire(\"é\" * 40).bytesize == 80 }\ncas.call(\"expansion-conversion-refusee\") { refus.call(\"\\xE9\".b * 41, origine: \"ISO-8859-1\") }\ncas.call(\"refus-utf8\") { refus.call(\"\\xC3\\x28\".b) }\ncas.call(\"refus-81-octets\") { refus.call(\"a\" * 81) }\ncas.call(\"refus-origine\") { refus.call(\"ok\", origine: \"Windows-1252\") }\ncas.call(\"refus-vide\") { refus.call(\"\") }\ncas.call(\"refus-controle\") { refus.call(\"A\\tB\") }\ncas.call(\"frozen\") do\n  text = Etiquette.lire(\"Café\")\n  raised = false\n  begin; text << \"!\"; rescue FrozenError; raised = true; end\n  raise unless raised\nend\ncas.call(\"points-et-graphemes\") do\n  text = \"👨‍👩‍👧‍👦\"\n  raise unless text.length == 7 && text.scan(/\\X/).length == 1\nend\nputs \"#{count} contrats verifies\"\n",
    chapter: "Projets : contrats et publication",
    objectives: ["Convertir une origine déclarée avant de borner le texte"],
    independentPractice: _rubyEncodingExercise,
    estimatedMinutes: 60,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Ruby",
    documentTopics: [
      "https://docs.ruby-lang.org/en/3.4/String.html#method-i-force_encoding",
      "https://docs.ruby-lang.org/en/3.4/String.html#method-i-valid_encoding-3F",
      "https://docs.ruby-lang.org/en/3.4/String.html#method-i-encode",
      "https://docs.ruby-lang.org/en/3.4/String.html#method-i-unicode_normalize",
      "https://docs.ruby-lang.org/en/3.4/File.html#method-c-expand_path",
    ],
    supplementaryPractice: false,
    rules: const [],
    exercise: null,
    challenge: null,
    browserExercise: null,
    additionalQuestions: const [
      QuizQuestion(
        'Que devient une suite de 41 octets E9 déclarée en Latin-1 dans Etiquette.lire ?',
        [
          'Elle est tronquée à 40 lettres',
          'Elle est acceptée car 41 est inférieur à 80',
          'Elle est refusée après conversion',
        ],
        2,
        'Chaque é devient deux octets en UTF-8. Les 82 octets obtenus dépassent la limite, même si la taille de départ était conforme.',
      ),
    ],
    sections: [
      LessonSection(
        "Contrat et préalables locaux",
        _rubyEncodingContract,
        code: "",
      ),
      LessonSection(
        "Erreur fréquente",
        "Contrôler uniquement la taille à l’entrée laisse passer 80 lettres é en Latin-1 qui occuperaient 160 octets après conversion en UTF-8.",
        code: "",
      ),
      LessonSection("Exercice autonome", _rubyEncodingExercise, code: ""),
      LessonSection(
        "Attentes et vérification",
        "Le premier script doit valider 12 contrats. Le second vérifie que le dépôt refuse la catégorie Latin-1, ne publie aucune révision après ce refus, retrouve le total de 100 à la réouverture et accepte une catégorie UTF-8 de 80 octets pour atteindre 101.",
        code: "",
      ),
      LessonSection(
        "Procédure locale",
        "Depuis projects/ruby, chaque chemin commençant par ../ remonte dans projects. La deuxième commande fournit le fichier de bibliothèque en argument au script. Celui-ci résout le chemin depuis le dossier courant avec File.expand_path.",
        code: '''ruby checks.rb
ruby ../ruby-depot-regression/encoding_checks.rb ../ruby-depot-fix/lib/depenses_durables.rb''',
      ),
      LessonSection(
        "Si le test ne démarre pas",
        "Vérifie la version avec ruby -v et le dossier courant avec ruby -e \"puts Dir.pwd\". Une erreur de chargement de fichier empêche les contrôles de s’exécuter. Note le diagnostic avant de modifier la conversion.",
        code: "",
      ),
    ],
  ),
];
