part of '../catalog.dart';

final _goAccelerationLessons = <Lesson>[
  Lesson(
    id: "go-project-boundary-units",
    title: "Tester les unités du texte et la date UTC à la frontière",
    body:
        "Ce banc prolonge les leçons UTF-8 et temps par des contrats d’import précis. Prefixe reçoit un tableau d’octets et un nombre de points de code. Elle refuse d’abord plus de 80 octets, une limite hors 0..20 et l’UTF-8 invalide. Elle convertit ensuite en []rune, coupe au nombre demandé, puis reconstruit une string. Les tableaux de tests placent le refus au même niveau que le succès ; ils ne remplacent pas un refus par une chaîne vide considérée comme valide.\n\nUne rune est un point de code, pas un signe affiché. Le préfixe d’un point de e suivi d’un accent renvoie e ; une famille composée d’emoji peut contenir plusieurs points. À l’inverse, U+FFFD écrit correctement en UTF-8 est une donnée valide. utf8.Valid distingue des octets mal formés de ce caractère de remplacement réel. Une conversion préalable permissive pourrait perdre cette distinction ; le contrôle doit donc porter sur les octets d’origine. La borne en octets précède l’allocation des runes.\n\nDateUTC reçoit le texte et un time.Time fourni par l’appelant. La grammaire exige exactement YYYY-MM-DD ; time.Parse vérifie ensuite le calendrier. Parse accepte l’année0000, mais ce domaine la refuse explicitement. En l’absence de fuseau dans le format, Parse choisit UTC. La date de comparaison vient de now.UTC, puis time.Date reconstruit minuit de ce jour ; on ne soustrait pas arbitrairement 24 heures dans un fuseau local. Les tests fixent un instant dont la date locale -08 diffère de la date UTC et vérifient la politique annoncée.\n\nLe module n’a aucune dépendance externe. go test compile puis exécute un programme de tests ; la compilation seule ne démontre aucune assertion. Ici le contrôle d’application Windows a bloqué cet exécutable après compilation. Le reçu conserve cet échec et les attentes demeurent non observées. Aucun outil manquant n’est installé pour contourner ce résultat.",
    question: "Pourquoi valider les octets avant de convertir en runes ?",
    answers: [
      "Pour conserver la distinction entre UTF-8 mal formé et U+FFFD valide",
      "Parce que len compte toujours les graphèmes",
      "Pour rendre toute entrée ASCII",
    ],
    correct: 0,
    explanation:
        "Une conversion permissive peut produire le caractère de remplacement et masquer l’origine invalide. Le contrat se décide avant cette perte d’information.",
    starter: "",
    solution:
        "// FICHIER contrats.go\npackage contrats\n\nimport (\n\t\"errors\"\n\t\"strings\"\n\t\"time\"\n\t\"unicode/utf8\"\n)\n\nvar ErrInput = errors.New(\"entree invalide\")\n\n// Prefixe borne les octets avant toute conversion. La limite porte sur les\n// points de code, pas sur les graphemes ou sur une largeur d'affichage.\nfunc Prefixe(raw []byte, points int) (string, error) {\n\tif len(raw) > 80 || points < 0 || points > 20 || !utf8.Valid(raw) {\n\t\treturn \"\", ErrInput\n\t}\n\trunes := []rune(string(raw))\n\tif len(runes) > points {\n\t\trunes = runes[:points]\n\t}\n\treturn string(runes), nil\n}\n\n// DateUTC exige exactement YYYY-MM-DD, sans tolerance de separateur, puis\n// compare la date civile UTC de l'horloge fournie. Aucun appel cache a Now.\nfunc DateUTC(text string, now time.Time) (time.Time, error) {\n\tif len(text) != 10 || text[4] != '-' || text[7] != '-' {\n\t\treturn time.Time{}, ErrInput\n\t}\n\tfor i, char := range []byte(text) {\n\t\tif i != 4 && i != 7 && (char < '0' || char > '9') {\n\t\t\treturn time.Time{}, ErrInput\n\t\t}\n\t}\n\tdate, err := time.Parse(time.DateOnly, text)\n\tif err != nil || strings.HasPrefix(text, \"0000-\") {\n\t\treturn time.Time{}, ErrInput\n\t}\n\tutc := now.UTC()\n\ttoday := time.Date(utc.Year(), utc.Month(), utc.Day(), 0, 0, 0, 0, time.UTC)\n\tif date.After(today) {\n\t\treturn time.Time{}, ErrInput\n\t}\n\treturn date, nil\n}\n\n\n// FICHIER contrats_test.go\npackage contrats\n\nimport (\n\t\"errors\"\n\t\"strings\"\n\t\"testing\"\n\t\"time\"\n)\n\nfunc TestPrefixe(t *testing.T) {\n\tcases := []struct {\n\t\tname string\n\t\traw []byte\n\t\tpoints int\n\t\twant string\n\t\trefus bool\n\t}{\n\t\t{\"accent\", []byte(\"école\"), 2, \"éc\", false},\n\t\t{\"astral\", []byte(\"😀A\"), 1, \"😀\", false},\n\t\t{\"combining-is-not-grapheme\", []byte(\"e\\u0301X\"), 1, \"e\", false},\n\t\t{\"replacement-valid\", []byte(\"\\uFFFD\"), 1, \"\\uFFFD\", false},\n\t\t{\"empty\", []byte{}, 0, \"\", false},\n\t\t{\"80-bytes\", []byte(strings.Repeat(\"é\", 40)), 20, strings.Repeat(\"é\", 20), false},\n\t\t{\"81-bytes\", []byte(strings.Repeat(\"é\", 40)+\"x\"), 20, \"\", true},\n\t\t{\"malformed\", []byte{0xC3, 0x28}, 1, \"\", true},\n\t\t{\"truncated\", []byte{0xE2, 0x82}, 1, \"\", true},\n\t\t{\"negative\", []byte(\"abc\"), -1, \"\", true},\n\t\t{\"too-many-points\", []byte(\"abc\"), 21, \"\", true},\n\t}\n\tfor _, tc := range cases { t.Run(tc.name, func(t *testing.T) {\n\t\tgot, err := Prefixe(tc.raw, tc.points)\n\t\tif tc.refus { if !errors.Is(err, ErrInput) { t.Fatalf(\"refus attendu: %v\", err) }; return }\n\t\tif err != nil || got != tc.want { t.Fatalf(\"got %q %v want %q\", got, err, tc.want) }\n\t}) }\n}\n\nfunc TestDateUTC(t *testing.T) {\n\t// A cet instant, la date locale -08 est encore le 29 fevrier, l'UTC le 1 mars.\n\tnow := time.Date(2024, 2, 29, 16, 0, 0, 0, time.FixedZone(\"test\", -8*3600))\n\tfor _, text := range []string{\"2024-02-29\", \"2024-03-01\", \"0001-01-01\"} {\n\t\tt.Run(\"valid-\"+text, func(t *testing.T) { if _, err := DateUTC(text, now); err != nil { t.Fatal(err) } })\n\t}\n\tfor _, text := range []string{\"2023-02-29\", \"2024-03-02\", \"2024-2-29\", \"2024/02/29\", \"0000-01-01\", \"2024-01-01junk\", \" 2024-01-01\"} {\n\t\tt.Run(\"refus-\"+text, func(t *testing.T) { if _, err := DateUTC(text, now); !errors.Is(err, ErrInput) { t.Fatalf(\"refus attendu %v\", err) } })\n\t}\n}\n",
    task:
        "Depuis les trois fichiers du module, configure GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off et GOWORK=off, puis go test -v -count=1 -timeout=25s ./... sur un poste coordonné autorisant ses programmes de test. Prédis éc, 😀, e et U+FFFD pour les cas correspondants. Vérifie exactement 80 puis81octets, séquence tronquée et limite négative. Pour DateUTC, accepte2024-02-29 et2024-03-01 avec l’horloge fixée, refuse2023-02-29, le futur, les séparateurs non prévus et0000. Ajoute un cas indépendant de ton service ; conserve un échec d’environnement distinct d’une assertion fausse. Ne relance pas ici le même blocage Windows.",
    example:
        "// FICHIER contrats.go\npackage contrats\n\nimport (\n\t\"errors\"\n\t\"strings\"\n\t\"time\"\n\t\"unicode/utf8\"\n)\n\nvar ErrInput = errors.New(\"entree invalide\")\n\n// Prefixe borne les octets avant toute conversion. La limite porte sur les\n// points de code, pas sur les graphemes ou sur une largeur d'affichage.\nfunc Prefixe(raw []byte, points int) (string, error) {\n\tif len(raw) > 80 || points < 0 || points > 20 || !utf8.Valid(raw) {\n\t\treturn \"\", ErrInput\n\t}\n\trunes := []rune(string(raw))\n\tif len(runes) > points {\n\t\trunes = runes[:points]\n\t}\n\treturn string(runes), nil\n}\n\n// DateUTC exige exactement YYYY-MM-DD, sans tolerance de separateur, puis\n// compare la date civile UTC de l'horloge fournie. Aucun appel cache a Now.\nfunc DateUTC(text string, now time.Time) (time.Time, error) {\n\tif len(text) != 10 || text[4] != '-' || text[7] != '-' {\n\t\treturn time.Time{}, ErrInput\n\t}\n\tfor i, char := range []byte(text) {\n\t\tif i != 4 && i != 7 && (char < '0' || char > '9') {\n\t\t\treturn time.Time{}, ErrInput\n\t\t}\n\t}\n\tdate, err := time.Parse(time.DateOnly, text)\n\tif err != nil || strings.HasPrefix(text, \"0000-\") {\n\t\treturn time.Time{}, ErrInput\n\t}\n\tutc := now.UTC()\n\ttoday := time.Date(utc.Year(), utc.Month(), utc.Day(), 0, 0, 0, 0, time.UTC)\n\tif date.After(today) {\n\t\treturn time.Time{}, ErrInput\n\t}\n\treturn date, nil\n}\n\n\n// FICHIER contrats_test.go\npackage contrats\n\nimport (\n\t\"errors\"\n\t\"strings\"\n\t\"testing\"\n\t\"time\"\n)\n\nfunc TestPrefixe(t *testing.T) {\n\tcases := []struct {\n\t\tname string\n\t\traw []byte\n\t\tpoints int\n\t\twant string\n\t\trefus bool\n\t}{\n\t\t{\"accent\", []byte(\"école\"), 2, \"éc\", false},\n\t\t{\"astral\", []byte(\"😀A\"), 1, \"😀\", false},\n\t\t{\"combining-is-not-grapheme\", []byte(\"e\\u0301X\"), 1, \"e\", false},\n\t\t{\"replacement-valid\", []byte(\"\\uFFFD\"), 1, \"\\uFFFD\", false},\n\t\t{\"empty\", []byte{}, 0, \"\", false},\n\t\t{\"80-bytes\", []byte(strings.Repeat(\"é\", 40)), 20, strings.Repeat(\"é\", 20), false},\n\t\t{\"81-bytes\", []byte(strings.Repeat(\"é\", 40)+\"x\"), 20, \"\", true},\n\t\t{\"malformed\", []byte{0xC3, 0x28}, 1, \"\", true},\n\t\t{\"truncated\", []byte{0xE2, 0x82}, 1, \"\", true},\n\t\t{\"negative\", []byte(\"abc\"), -1, \"\", true},\n\t\t{\"too-many-points\", []byte(\"abc\"), 21, \"\", true},\n\t}\n\tfor _, tc := range cases { t.Run(tc.name, func(t *testing.T) {\n\t\tgot, err := Prefixe(tc.raw, tc.points)\n\t\tif tc.refus { if !errors.Is(err, ErrInput) { t.Fatalf(\"refus attendu: %v\", err) }; return }\n\t\tif err != nil || got != tc.want { t.Fatalf(\"got %q %v want %q\", got, err, tc.want) }\n\t}) }\n}\n\nfunc TestDateUTC(t *testing.T) {\n\t// A cet instant, la date locale -08 est encore le 29 fevrier, l'UTC le 1 mars.\n\tnow := time.Date(2024, 2, 29, 16, 0, 0, 0, time.FixedZone(\"test\", -8*3600))\n\tfor _, text := range []string{\"2024-02-29\", \"2024-03-01\", \"0001-01-01\"} {\n\t\tt.Run(\"valid-\"+text, func(t *testing.T) { if _, err := DateUTC(text, now); err != nil { t.Fatal(err) } })\n\t}\n\tfor _, text := range []string{\"2023-02-29\", \"2024-03-02\", \"2024-2-29\", \"2024/02/29\", \"0000-01-01\", \"2024-01-01junk\", \" 2024-01-01\"} {\n\t\tt.Run(\"refus-\"+text, func(t *testing.T) { if _, err := DateUTC(text, now); !errors.Is(err, ErrInput) { t.Fatalf(\"refus attendu %v\", err) } })\n\t}\n}\n",
    chapter: "Projets : contrats et publication",
    objectives: ["Tester les unités du texte et la date UTC à la frontière"],
    independentPractice:
        "Depuis les trois fichiers du module, configure GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off et GOWORK=off, puis go test -v -count=1 -timeout=25s ./... sur un poste coordonné autorisant ses programmes de test. Prédis éc, 😀, e et U+FFFD pour les cas correspondants. Vérifie exactement 80 puis81octets, séquence tronquée et limite négative. Pour DateUTC, accepte2024-02-29 et2024-03-01 avec l’horloge fixée, refuse2023-02-29, le futur, les séparateurs non prévus et0000. Ajoute un cas indépendant de ton service ; conserve un échec d’environnement distinct d’une assertion fausse. Ne relance pas ici le même blocage Windows.",
    estimatedMinutes: 65,
    typeChecks: "",
    requiresPractice: true,
    codeLanguage: "Go",
    documentTopics: [
      "https://pkg.go.dev/unicode/utf8#Valid",
      "https://pkg.go.dev/time#Parse",
      "https://pkg.go.dev/time#Time.UTC",
    ],
    supplementaryPractice: false,
    rules: const [],
    exercise: null,
    challenge: null,
    browserExercise: null,
    additionalQuestions: const [],
    sections: [
      LessonSection(
        "Contrat et préalables locaux",
        "Ce banc prolonge les leçons UTF-8 et temps par des contrats d’import précis. Prefixe reçoit un tableau d’octets et un nombre de points de code. Elle refuse d’abord plus de 80 octets, une limite hors 0..20 et l’UTF-8 invalide. Elle convertit ensuite en []rune, coupe au nombre demandé, puis reconstruit une string. Les tableaux de tests placent le refus au même niveau que le succès ; ils ne remplacent pas un refus par une chaîne vide considérée comme valide.\n\nUne rune est un point de code, pas un signe affiché. Le préfixe d’un point de e suivi d’un accent renvoie e ; une famille composée d’emoji peut contenir plusieurs points. À l’inverse, U+FFFD écrit correctement en UTF-8 est une donnée valide. utf8.Valid distingue des octets mal formés de ce caractère de remplacement réel. Une conversion préalable permissive pourrait perdre cette distinction ; le contrôle doit donc porter sur les octets d’origine. La borne en octets précède l’allocation des runes.\n\nDateUTC reçoit le texte et un time.Time fourni par l’appelant. La grammaire exige exactement YYYY-MM-DD ; time.Parse vérifie ensuite le calendrier. Parse accepte l’année0000, mais ce domaine la refuse explicitement. En l’absence de fuseau dans le format, Parse choisit UTC. La date de comparaison vient de now.UTC, puis time.Date reconstruit minuit de ce jour ; on ne soustrait pas arbitrairement 24 heures dans un fuseau local. Les tests fixent un instant dont la date locale -08 diffère de la date UTC et vérifient la politique annoncée.\n\nLe module n’a aucune dépendance externe. go test compile puis exécute un programme de tests ; la compilation seule ne démontre aucune assertion. Ici le contrôle d’application Windows a bloqué cet exécutable après compilation. Le reçu conserve cet échec et les attentes demeurent non observées. Aucun outil manquant n’est installé pour contourner ce résultat.",
        code: "",
      ),
      LessonSection(
        "Erreur fréquente",
        "Présenter un préfixe de points de code comme une découpe sans rupture des graphèmes.",
        code: "",
      ),
      LessonSection(
        "Exercice autonome",
        "Depuis les trois fichiers du module, configure GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off et GOWORK=off, puis go test -v -count=1 -timeout=25s ./... sur un poste coordonné autorisant ses programmes de test. Prédis éc, 😀, e et U+FFFD pour les cas correspondants. Vérifie exactement 80 puis81octets, séquence tronquée et limite négative. Pour DateUTC, accepte2024-02-29 et2024-03-01 avec l’horloge fixée, refuse2023-02-29, le futur, les séparateurs non prévus et0000. Ajoute un cas indépendant de ton service ; conserve un échec d’environnement distinct d’une assertion fausse. Ne relance pas ici le même blocage Windows.",
        code: "",
      ),
      LessonSection(
        "Attentes et vérification",
        "Attentes définies dans 21 sous-cas ; tests non exécutés : Windows bloque contrats.test.exe après compilation.",
        code: "",
      ),
      LessonSection(
        "Procédure locale",
        "go test -v -count=1 -timeout=25s ./...",
        code: "",
      ),
      LessonSection(
        "Limites restantes",
        "Compilation atteinte avant blocage natif ; aucune assertion Go nouvelle déclarée réussie. Race/fuzz/benchmark historiques inchangés.",
        code: "",
      ),
    ],
  ),
];
