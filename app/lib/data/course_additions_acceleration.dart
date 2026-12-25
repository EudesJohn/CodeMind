part of 'catalog.dart';

final _accelerationInsertions = <String, List<_LessonInsertion>>{
  "python": [
    _LessonInsertion.after(
      "py-pathlib",
      _pythonRecoveryLessons[0],
      prerequisites: ["py-strings", "py-pathlib"],
    ),
    _LessonInsertion.after(
      "py-json-export",
      _pythonRecoveryLessons[1],
      prerequisites: ["py-json-export", "py-types", "py-guards"],
    ),
    _LessonInsertion.after(
      "py-sqlite",
      _pythonRecoveryLessons[2],
      prerequisites: ["py-types", "py-sqlite"],
    ),
    _LessonInsertion.after(
      "py-project-migration",
      _pythonRecoveryLessons[3],
      prerequisites: ["py-sqlite", "py-atomic", "py-project-migration"],
    ),
    _LessonInsertion.after(
      "python-recovery-sqlite-migrate",
      _pythonRecoveryLessons[4],
      prerequisites: [
        "py-sqlite",
        "python-recovery-sqlite-migrate",
        "py-atomic",
      ],
    ),
    _LessonInsertion.after(
      "py-project-release",
      _pythonRecoveryLessons[5],
      prerequisites: [
        "python-recovery-utf8-bytes",
        "python-recovery-json-untrusted",
        "python-recovery-sqlite-integer-range",
        "python-recovery-sqlite-migrate",
        "python-recovery-sqlite-backup",
        "py-cli",
        "py-unit-test",
        "py-project-release",
      ],
    ),
  ],
  "html": [
    _LessonInsertion.after(
      "html-project-v3-editorial-site",
      _webBrowserAccelerationLessons["html"]![0],
      prerequisites: [
        "html-pro-4-1",
        "html-pro-4-5",
        "html-pro-4-6",
        "html-project-v3-editorial-site",
      ],
    ),
    _LessonInsertion.after(
      "html-deep-accel-responsive-selection",
      _webBrowserAccelerationLessons["html"]![1],
      prerequisites: [
        "html-deep-accel-responsive-selection",
        "html-pro-9-1",
        "html-pro-9-2",
      ],
    ),
  ],
  "css": [
    _LessonInsertion.after(
      "css-project-v3-readable-catalogue",
      _webBrowserAccelerationLessons["css"]![0],
      prerequisites: [
        "css-project-v3-readable-catalogue",
        "css-pro-5-2",
        "css-pro-5-3",
      ],
    ),
    _LessonInsertion.after(
      "css-deep-accel-grid-minimum-content",
      _webBrowserAccelerationLessons["css"]![1],
      prerequisites: [
        "css-deep-accel-grid-minimum-content",
        "css-pro-1-6",
        "css-pro-1-8",
        "css-pro-10-1",
      ],
    ),
  ],
  "react": [
    _LessonInsertion.after(
      "react-project-v3-reservation-service",
      _webBrowserAccelerationLessons["react"]![0],
      prerequisites: [
        "react-project-v3-reservation-service",
        "react-pro-2-5",
        "react-pro-3-1",
        "react-pro-4-1",
      ],
    ),
    _LessonInsertion.after(
      "react-deep-accel-identity-reorder",
      _webBrowserAccelerationLessons["react"]![1],
      prerequisites: ["react-deep-accel-identity-reorder", "react-pro-8-5"],
    ),
  ],
  "php": [
    _LessonInsertion.after(
      "php-pro-10-1",
      _webBackendAccelerationLessons["php"]![0],
      prerequisites: ["php-pro-5-1", "php-pro-6-1", "php-pro-7-1"],
    ),
  ],
  "nodejs": [
    _LessonInsertion.after(
      "nodejs-pro-10-1",
      _webBackendAccelerationLessons["nodejs"]![0],
      prerequisites: [
        "nodejs-pro-2-1",
        "nodejs-pro-3-1",
        "nodejs-pro-6-1",
        "nodejs-pro-7-1",
        "nodejs-pro-10-1",
      ],
    ),
  ],
  "django": [
    _LessonInsertion.after(
      "django-pro-10-1",
      _webBackendAccelerationLessons["django"]![0],
      prerequisites: [
        "django-pro-2-1",
        "django-pro-5-1",
        "django-pro-6-1",
        "django-pro-7-1",
      ],
    ),
  ],
  "aspnet-core": [
    _LessonInsertion.after(
      "aspnet-core-pro-10-1",
      _webBackendAccelerationLessons["aspnet-core"]![0],
      prerequisites: [
        "aspnet-core-pro-2-1",
        "aspnet-core-pro-6-1",
        "aspnet-core-pro-7-1",
      ],
    ),
  ],
  "c": [
    _LessonInsertion.after(
      "c-pro-5-1",
      _systemsNativeProposals[0],
      prerequisites: [
        "c-zero-structures",
        "c-zero-owned-allocation",
        "c-zero-separate-compilation",
        "c-pro-1-1",
        "c-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "c-pro-6-1",
      _systemsNativeProposals[1],
      prerequisites: [
        "c-zero-functions-pointers",
        "c-zero-bounded-strings",
        "c-pro-1-1",
        "c-pro-3-1",
        "c-pro-6-1",
      ],
    ),
    _LessonInsertion.after(
      "c-pro-8-1",
      _systemsNativeProposals[2],
      prerequisites: [
        "c-native-reserve-rollback",
        "c-native-decimal-contract",
        "c-zero-file-status",
        "c-zero-separate-compilation",
        "c-pro-7-1",
        "c-pro-8-1",
      ],
    ),
    _LessonInsertion.after(
      "c-native-index-project",
      _systemsPublicationLesson20261211,
      prerequisites: [
        "c-native-index-project",
        "c-pro-5-1",
        "c-pro-7-1",
        "c-pro-8-1",
      ],
    ),
  ],
  "cpp": [
    _LessonInsertion.after(
      "cpp-pro-2-1",
      _systemsNativeProposals[4],
      prerequisites: [
        "cpp-pro-1-1",
        "cpp-pro-2-1",
        "cpp-zero-handled-exceptions",
      ],
    ),
    _LessonInsertion.after(
      "cpp-pro-8-1",
      _systemsNativeProposals[5],
      prerequisites: [
        "cpp-native-from-chars",
        "cpp-pro-3-1",
        "cpp-pro-4-1",
        "cpp-pro-5-1",
        "cpp-pro-7-1",
        "cpp-pro-8-1",
      ],
    ),
  ],
  "rust": [
    _LessonInsertion.before(
      "rust-native-future-poll",
      _systemsNativePoisonRepairLesson,
      prerequisites: ["rust-pro-8-1"],
    ),
    _LessonInsertion.after(
      "rust-pro-7-1",
      _systemsNativeProposals[6],
      prerequisites: [
        "rust-pro-3-1",
        "rust-pro-4-1",
        "rust-pro-5-1",
        "rust-pro-6-1",
        "rust-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "rust-pro-8-1",
      _systemsNativeProposals[7],
      prerequisites: ["rust-pro-6-1", "rust-pro-8-1"],
    ),
  ],
  "assembly": [
    _LessonInsertion.after(
      "assembly-pro-6-1",
      _systemsNativeProposals[9],
      prerequisites: [
        "assembly-zero-registers",
        "assembly-zero-array-scaled-addressing",
        "assembly-zero-sysv-c-caller-stack-alignment",
        "assembly-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "assembly-pro-9-1",
      _systemsNativeProposals[11],
      prerequisites: [
        "assembly-native-bounded-search",
        "assembly-pro-9-1",
        "assembly-zero-sysv-c-caller-stack-alignment",
      ],
    ),
  ],
  "csharp": [
    _LessonInsertion.after(
      "csharp-library-json-boundary",
      _csharpV04[0],
      prerequisites: [
        "csharp-pro-5-1",
        "csharp-pro-7-1",
        "csharp-library-json-boundary",
      ],
    ),
    _LessonInsertion.after(
      "csharp-library-bounded-stream",
      _csharpAccelerationLessons[0],
      prerequisites: [
        "csharp-pro-5-1",
        "csharp-pro-7-1",
        "csharp-library-json-boundary",
        "csharp-library-bounded-stream",
      ],
    ),
  ],
  "kotlin": [
    _LessonInsertion.after(
      "kotlin-library-java-platform-boundary",
      _kotlinAccelerationLessons[0],
      prerequisites: [
        "kotlin-pro-3-1",
        "kotlin-pro-6-1",
        "kotlin-pro-7-1",
        "kotlin-library-java-platform-boundary",
      ],
    ),
  ],
  "java": [
    _LessonInsertion.after(
      "java-library-clock-calendar",
      _javaAccelerationLessons[0],
      prerequisites: [
        "java-pro-3-1",
        "java-pro-6-1",
        "java-library-unicode-units",
        "java-library-decimal-rounding",
        "java-library-clock-calendar",
      ],
    ),
  ],
  "go": [
    _LessonInsertion.after(
      "go-library-time-clock",
      _goAccelerationLessons[0],
      prerequisites: [
        "go-pro-3-1",
        "go-zero-table-file-tests",
        "go-library-utf8-runes",
        "go-library-time-clock",
      ],
    ),
  ],
  "ruby": [
    _LessonInsertion.after(
      "ruby-library-encoding-boundary",
      _rubyAccelerationLessons[0],
      prerequisites: [
        "ruby-pro-4-1",
        "ruby-pro-7-1",
        "ruby-library-encoding-boundary",
      ],
    ),
  ],
  "lua": [
    _LessonInsertion.after(
      "lua-pro-7-1",
      _luaAccelerationLessons[0],
      prerequisites: [
        "lua-pro-3-1",
        "lua-pro-4-1",
        "lua-pro-6-1",
        "lua-pro-7-1",
        "lua-library-utf8-boundary",
        "lua-library-closure-iterator",
      ],
    ),
  ],
  "cobol": [
    _LessonInsertion.after(
      "cobol-library-indexed-status",
      _cobolAccelerationLessons[0],
      prerequisites: [
        "cobol-zero-pictures",
        "cobol-zero-conditions",
        "cobol-zero-perform",
        "cobol-zero-line-sequential-file-status",
        "cobol-library-indexed-status",
      ],
    ),
  ],
  "swift": [
    _LessonInsertion.after(
      "swift-pro-10-10",
      _mobileAccelerationLessons["swift"]![0],
      prerequisites: [
        "swift-zero-structures",
        "swift-zero-handled-errors",
        "swift-finish-initializer-invariant",
        "swift-pro-7-1",
      ],
    ),
  ],
  "swiftui": [
    _LessonInsertion.after(
      "swiftui-pro-10-10",
      _mobileAccelerationLessons["swiftui"]![0],
      prerequisites: [
        "swiftui-finish-async-prerequisite",
        "swiftui-finish-observation-owner",
        "swiftui-pro-7-1",
        "swiftui-pro-8-1",
      ],
    ),
  ],
  "dart": [
    _LessonInsertion.after(
      "dart-pro-10-10",
      _mobileAccelerationLessons["dart"]![0],
      prerequisites: [
        "dart-zero-maps",
        "dart-zero-functions",
        "dart-finish-constructor-paths",
      ],
    ),
    _LessonInsertion.after(
      "dart-accel-uri-query-values",
      _mobileAccelerationLessons["dart"]![1],
      prerequisites: [
        "dart-zero-functions",
        "dart-zero-conditions",
        "dart-zero-future-errors",
      ],
    ),
    _LessonInsertion.after(
      "dart-accel-utc-calendar-boundary",
      _mobileBomReplacementLessons["dart"]![0],
      prerequisites: [
        "dart-zero-maps",
        "dart-finish-constructor-paths",
        "dart-finish-records-boundaries",
        "dart-pro-6-1",
      ],
    ),
    _LessonInsertion.after(
      "dart-accel-schema-migration-strict",
      _mobileBomReplacementLessons["dart"]![1],
      prerequisites: [
        "dart-zero-futures",
        "dart-zero-future-errors",
        "dart-accel-schema-migration-strict",
      ],
    ),
  ],
  "flutter": [
    _LessonInsertion.after(
      "flutter-pro-10-10",
      _mobileBomReplacementLessons["flutter"]![0],
      prerequisites: [
        "flutter-finish-future-prerequisite",
        "flutter-finish-save-confirmation",
        "flutter-pro-5-1",
        "flutter-pro-6-1",
      ],
    ),
  ],
  "git": [
    _LessonInsertion.after(
      "git-finish-sous-modules",
      _accelerationOperationsLessons[0],
      prerequisites: ["git-finish-sous-modules", "git-pro-5-1"],
    ),
  ],
  "terminal": [
    _LessonInsertion.after(
      "terminal-pro-4-1",
      _accelerationOperationsLessons[1],
      prerequisites: [
        "terminal-pro-3-1",
        "terminal-pro-4-1",
        "terminal-finish-tableaux-lecture",
      ],
    ),
  ],
  "sqlite": [
    _LessonInsertion.before(
      "sqlite-pro-1-1",
      _sqliteV5Lessons[0],
      prerequisites: ["sqlite-zero-table", "sqlite-zero-integrite"],
    ),
    _LessonInsertion.before(
      "sqlite-v3-numeric-contracts",
      _sqliteV5Lessons[1],
      prerequisites: ["sqlite-v3-text-functions", "sqlite-pro-3-1"],
    ),
    _LessonInsertion.after(
      "sqlite-v5-collations",
      _sqliteV5Lessons[2],
      prerequisites: ["sqlite-v5-collations", "sqlite-pro-3-1"],
    ),
    _LessonInsertion.after(
      "sqlite-pro-6-1",
      _sqliteV5Lessons[3],
      prerequisites: ["sqlite-pro-6-1", "sqlite-zero-integrite"],
    ),
    _LessonInsertion.after(
      "sqlite-v5-deferred-fk",
      _sqliteV5Lessons[4],
      prerequisites: ["sqlite-v5-deferred-fk"],
    ),
    _LessonInsertion.after(
      "sqlite-pro-7-1",
      _sqliteV5Lessons[5],
      prerequisites: ["sqlite-pro-7-1", "sqlite-v5-deferred-fk"],
    ),
    _LessonInsertion.after(
      "sqlite-v5-python-driver",
      _sqliteV5Lessons[6],
      prerequisites: ["sqlite-v5-python-driver", "sqlite-v5-collations"],
    ),
    _LessonInsertion.after(
      "sqlite-v5-fts5-contract",
      _sqliteV5Lessons[7],
      prerequisites: [
        "sqlite-v5-python-driver",
        "sqlite-finish-recursive-termination",
      ],
    ),
    _LessonInsertion.after(
      "sqlite-pro-9-1",
      _sqliteV5Lessons[8],
      prerequisites: [
        "sqlite-pro-9-1",
        "sqlite-v5-python-driver",
        "sqlite-pro-6-1",
      ],
    ),
  ],
  "machine-learning": [
    _LessonInsertion.after(
      "machine-learning-zero-reference",
      _machineLearningV3PrerequisiteLessons[0],
      prerequisites: [
        "machine-learning-zero-reference",
        "machine-learning-zero-controle-forme",
      ],
    ),
    _LessonInsertion.after(
      "machine-learning-zero-tester-mesure",
      _machineLearningV3PrerequisiteLessons[1],
      prerequisites: [
        "machine-learning-zero-tester-mesure",
        "machine-learning-v3-linear-combination",
      ],
    ),
    _LessonInsertion.before(
      "machine-learning-finish-mlp-optimization",
      _machineLearningV3PrerequisiteLessons[2],
      prerequisites: [
        "machine-learning-zero-tester-mesure",
        "machine-learning-v3-linear-combination",
      ],
    ),
  ],
  "excel": [
    _LessonInsertion.after(
      "excel-pro-7-1",
      _excelV3PrerequisiteLessons[0],
      prerequisites: ["excel-pro-7-1"],
    ),
  ],
  "angular": [
    _LessonInsertion.before(
      "angular-deep-v2-http-subscription",
      _frameworkLessons["angular"]![0],
      prerequisites: [
        "angular-zero-typescript-classe",
        "angular-pro-4-1",
        "angular-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "angular-pro-10-10",
      _frameworkLessons["angular"]![1],
      prerequisites: [
        "angular-deep-v4-json-unknown-contract",
        "angular-deep-v2-http-subscription",
        "angular-pro-6-1",
        "angular-pro-10-1",
      ],
    ),
  ],
  "vue": [
    _LessonInsertion.before(
      "vue-pro-4-1",
      _frameworkLessons["vue"]![0],
      prerequisites: [
        "vue-zero-environnement-local",
        "vue-zero-reactivite",
        "vue-pro-3-1",
      ],
    ),
    _LessonInsertion.after(
      "vue-pro-10-10",
      _frameworkLessons["vue"]![1],
      prerequisites: [
        "vue-local-v4-http-promises",
        "vue-pro-5-1",
        "vue-pro-6-1",
        "vue-pro-10-1",
      ],
    ),
  ],
  "nextjs": [
    _LessonInsertion.before(
      "next-routes",
      _frameworkLessons["nextjs"]![0],
      prerequisites: ["nextjs-zero-route-json", "nextjs-zero-tests-api"],
    ),
    _LessonInsertion.after(
      "nextjs-pro-10-10",
      _frameworkLessons["nextjs"]![1],
      prerequisites: [
        "nextjs-deep-v4-query-parameters-repeat",
        "nextjs-zero-client-etat",
        "nextjs-pro-6-1",
      ],
    ),
  ],
  "tailwindcss": [
    _LessonInsertion.after(
      "tailwindcss-pro-10-10",
      _frameworkLessons["tailwindcss"]![1],
      prerequisites: [
        "tailwindcss-deep-v2-theme-source",
        "tailwindcss-pro-6-1",
        "tailwindcss-pro-7-1",
        "tailwindcss-pro-10-1",
      ],
    ),
  ],
  "verilog": [
    _LessonInsertion.after(
      "verilog-pro-7-1",
      _systemsHardwareLessons[0],
      prerequisites: [
        "verilog-zero-clock",
        "verilog-zero-width-signedness-four-state-time",
        "verilog-pro-6-1",
        "verilog-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "verilog-pro-4-1",
      hardwareV3Lessons[0],
      prerequisites: ["verilog-pro-2-1", "verilog-pro-3-1", "verilog-pro-4-1"],
    ),
    _LessonInsertion.after(
      "verilog-pro-10-1",
      hardwareV3Lessons[1],
      prerequisites: [
        "verilog-pro-8-1",
        "verilog-pro-9-1",
        "verilog-pro-10-1",
        "verilog-hw-datapath-pipeline",
      ],
    ),
  ],
  "solidity": [
    _LessonInsertion.after(
      "solidity-pro-8-1",
      _systemsHardwareLessons[1],
      prerequisites: [
        "solidity-zero-caller",
        "solidity-zero-mapping-presence",
        "solidity-zero-transaction-events",
        "solidity-zero-external-call-revert-contract-tests",
        "solidity-pro-6-1",
        "solidity-pro-8-1",
      ],
    ),
    _LessonInsertion.after(
      "solidity-pro-7-1",
      hardwareV3Lessons[2],
      prerequisites: [
        "solidity-zero-conditions",
        "solidity-zero-storage-memory-calldata-experiment",
        "solidity-pro-2-1",
        "solidity-pro-3-1",
        "solidity-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "solidity-pro-9-1",
      hardwareV3Lessons[3],
      prerequisites: [
        "solidity-pro-5-1",
        "solidity-pro-8-1",
        "solidity-pro-9-1",
        "solidity-hw-bounded-abi",
      ],
    ),
  ],
  "arduino": [
    _LessonInsertion.after(
      "arduino-pro-5-1",
      _systemsHardwareLessons[2],
      prerequisites: [
        "arduino-zero-conditions",
        "arduino-zero-appui-stable",
        "arduino-pro-3-1",
        "arduino-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "arduino-pro-7-1",
      hardwareV3Lessons[4],
      prerequisites: [
        "arduino-zero-conditions",
        "arduino-pro-6-1",
        "arduino-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "arduino-pro-9-1",
      hardwareV3Lessons[5],
      prerequisites: [
        "arduino-pro-8-1",
        "arduino-pro-9-1",
        "arduino-hw-bounded-serial-pwm",
      ],
    ),
    _LessonInsertion.after(
      "arduino-hw-atomic-config",
      _hardwarePersistenceLessons20261211[0],
      prerequisites: [
        "arduino-zero-conditions",
        "arduino-pro-6-1",
        "arduino-pro-8-1",
        "arduino-pro-9-1",
        "arduino-hw-bounded-serial-pwm",
        "arduino-hw-atomic-config",
      ],
    ),
  ],
  "plc": [
    _LessonInsertion.after(
      "plc-pro-7-1",
      _systemsHardwareLessons[3],
      prerequisites: [
        "plc-zero-logique",
        "plc-zero-arret-prioritaire",
        "plc-zero-front",
        "plc-zero-temporisation",
        "plc-pro-6-1",
        "plc-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "plc-pro-8-1",
      hardwareV3Lessons[6],
      prerequisites: [
        "plc-pro-2-1",
        "plc-pro-4-1",
        "plc-pro-7-1",
        "plc-pro-8-1",
      ],
    ),
    _LessonInsertion.after(
      "plc-pro-9-1",
      hardwareV3Lessons[7],
      prerequisites: [
        "plc-pro-6-1",
        "plc-pro-7-1",
        "plc-pro-9-1",
        "plc-hw-scaled-regulator",
      ],
    ),
    _LessonInsertion.after(
      "plc-hw-register-freshness-restart",
      _hardwarePersistenceLessons20261211[1],
      prerequisites: [
        "plc-zero-variables",
        "plc-zero-cycle",
        "plc-zero-arret-prioritaire",
        "plc-zero-front",
        "plc-pro-2-1",
        "plc-pro-4-1",
        "plc-pro-7-1",
        "plc-hw-conveyor-scan-trace",
        "plc-hw-scaled-regulator",
        "plc-hw-register-freshness-restart",
      ],
    ),
  ],
  "unity": [
    _LessonInsertion.before(
      "unity-pro-6-1",
      _gamesAccelerationLessons["unity"]![0],
      prerequisites: [
        "unity-zero-regle-score",
        "unity-zero-tests-regles-scene",
        "unity-finish-csharp-collections-states",
        "unity-finish-instance-state",
      ],
    ),
  ],
  "godot": [
    _LessonInsertion.before(
      "godot-pro-9-1",
      _gamesAccelerationLessons["godot"]![0],
      prerequisites: [
        "godot-finish-dictionary-prerequisite",
        "godot-finish-restore-staging",
        "godot-pro-8-1",
      ],
    ),
  ],
  "gdscript": [
    _LessonInsertion.before(
      "gdscript-pro-5-1",
      _gamesAccelerationLessons["gdscript"]![0],
      prerequisites: [
        "gdscript-finish-shared-containers",
        "gdscript-finish-typed-containers",
        "gdscript-pro-4-1",
      ],
    ),
  ],
  "pygame": [
    _LessonInsertion.before(
      "pygame-pro-9-1",
      _gamesAccelerationLessons["pygame"]![0],
      prerequisites: [
        "pygame-zero-pause-reprise",
        "pygame-zero-regles-partie-tests",
        "pygame-finish-save-migration",
      ],
    ),
  ],
  "roblox": [
    _LessonInsertion.before(
      "roblox-pro-9-1",
      _gamesAccelerationLessons["roblox"]![0],
      prerequisites: [
        "roblox-zero-fonctions",
        "roblox-zero-conditions",
        "roblox-pro-2-1",
        "roblox-pro-7-1",
        "roblox-finish-pure-update",
      ],
    ),
  ],
  "luau": [
    _LessonInsertion.before(
      "luau-finish-coroutine-protocol",
      _gamesAccelerationLessons["luau"]![0],
      prerequisites: [
        "luau-zero-tables",
        "luau-zero-protected-checks",
        "luau-finish-freeze-boundary",
        "luau-finish-utf8-bytes",
      ],
    ),
  ],
  "physics": [
    _LessonInsertion.after(
      "physics-pro-8-1",
      _scienceAccelerationLessons["physics"]![0],
      prerequisites: ["physics-pro-5-1", "physics-pro-8-1"],
    ),
    _LessonInsertion.after(
      "physics-deep-first-law-signs",
      _scienceAccelerationLessons["physics"]![1],
      prerequisites: ["physics-deep-first-law-signs"],
    ),
    _LessonInsertion.after(
      "physics-pro-9-1",
      _scienceAccelerationLessons["physics"]![2],
      prerequisites: ["physics-pro-9-1", "physics-zero-loi-ohm"],
    ),
    _LessonInsertion.after(
      "physics-accel-kirchhoff",
      _scienceAccelerationLessons["physics"]![3],
      prerequisites: ["physics-accel-kirchhoff"],
    ),
    _LessonInsertion.after(
      "physics-accel-power",
      _scienceAccelerationLessons["physics"]![4],
      prerequisites: ["physics-accel-power", "physics-pro-2-1"],
    ),
    _LessonInsertion.after(
      "physics-pro-10-1",
      _scienceAccelerationLessons["physics"]![5],
      prerequisites: [
        "physics-pro-6-1",
        "physics-pro-7-1",
        "physics-pro-10-1",
        "physics-accel-waves",
      ],
    ),
  ],
  "cybersecurity": [
    _LessonInsertion.after(
      "cybersecurity-pro-10-1",
      _scienceAccelerationLessons["cybersecurity"]![0],
      prerequisites: ["cybersecurity-pro-4-1", "cybersecurity-pro-10-1"],
    ),
    _LessonInsertion.after(
      "cybersecurity-pro-9-1",
      _scienceAccelerationLessons["cybersecurity"]![1],
      prerequisites: [
        "cybersecurity-pro-4-1",
        "cybersecurity-pro-5-1",
        "cybersecurity-pro-9-1",
      ],
    ),
    _LessonInsertion.after(
      "cybersecurity-pro-6-1",
      _scienceAccelerationLessons["cybersecurity"]![2],
      prerequisites: [
        "cybersecurity-pro-3-1",
        "cybersecurity-pro-5-1",
        "cybersecurity-pro-6-1",
      ],
    ),
  ],
  "chemistry": [
    _LessonInsertion.before(
      "chemistry-pro-9-1",
      _scienceAccelerationLessons["chemistry"]![0],
      prerequisites: [
        "chemistry-pro-5-1",
        "chemistry-pro-6-1",
        "chemistry-pro-8-1",
      ],
    ),
  ],
};

final _accelerationReplacementLessons = <String, Lesson>{
  "tailwindcss-deep-v2-theme-source": _frameworkLessons["tailwindcss"]![0],
  "sqlite-select": _sqliteDiscoveryV5[0],
  "sqlite-where": _sqliteDiscoveryV5[1],
  "sqlite-join": _sqliteDiscoveryV5[2],
};
