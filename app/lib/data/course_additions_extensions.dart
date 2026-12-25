part of 'catalog.dart';

// Frozen v2 and v3 submissions share each course list to preserve every ID.
final _extensionLessonInsertions = <String, List<_LessonInsertion>>{
  "html": [
    _LessonInsertion.after(
      "html-pro-7-10",
      _webExtensionLessons["html"]![0],
      prerequisites: ["html-zero-formulaire", "html-pro-6-1", "html-pro-7-1"],
    ),
    _LessonInsertion.after(
      "html-pro-10-10",
      _webV3Proposals["html"]![0],
      prerequisites: [
        "html-deep-v2-submitted-values",
        "html-pro-7-9",
        "html-pro-9-4",
        "html-pro-10-9",
      ],
    ),
    _LessonInsertion.after(
      "html-deep-v3-server-feedback",
      _webV3Proposals["html"]![1],
      prerequisites: [
        "html-deep-v3-server-feedback",
        "html-pro-3-3",
        "html-pro-4-1",
        "html-pro-4-4",
        "html-pro-8-2",
        "html-pro-9-5",
      ],
    ),
  ],
  "css": [
    _LessonInsertion.after(
      "css-pro-3-10",
      _webExtensionLessons["css"]![0],
      prerequisites: ["css-pro-2-1", "css-pro-3-1"],
    ),
    _LessonInsertion.after(
      "css-final-var-invalid-computed",
      _webExtensionLessons["css"]![1],
      prerequisites: ["css-pro-1-8", "css-pro-10-1"],
    ),
    _LessonInsertion.after(
      "css-pro-10-10",
      _webV3Proposals["css"]![0],
      prerequisites: [
        "css-pro-2-6",
        "css-pro-2-8",
        "css-pro-3-2",
        "css-pro-3-3",
        "css-pro-10-9",
      ],
    ),
    _LessonInsertion.after(
      "css-deep-v3-text-spacing",
      _webV3Proposals["css"]![1],
      prerequisites: [
        "css-deep-v3-text-spacing",
        "css-pro-5-3",
        "css-pro-5-8",
        "css-pro-6-6",
        "css-pro-6-8",
        "css-pro-8-1",
        "css-pro-8-10",
        "css-pro-10-1",
      ],
    ),
  ],
  "react": [
    _LessonInsertion.after(
      "react-final-hydration-contract",
      _webExtensionLessons["react"]![0],
      prerequisites: ["react-pro-3-1", "react-pro-4-1"],
    ),
    _LessonInsertion.after(
      "react-deep-v2-portal-events",
      _webExtensionLessons["react"]![1],
      prerequisites: ["react-pro-7-1", "react-deep-v2-portal-events"],
    ),
    _LessonInsertion.after(
      "react-pro-10-10",
      _webV3Proposals["react"]![0],
      prerequisites: [
        "react-pro-4-6",
        "react-pro-6-4",
        "react-pro-7-7",
        "react-pro-7-8",
        "react-pro-7-9",
        "react-pro-7-10",
      ],
    ),
    _LessonInsertion.after(
      "react-deep-v3-revision-conflict",
      _webV3Proposals["react"]![1],
      prerequisites: [
        "react-deep-v3-revision-conflict",
        "react-pro-5-3",
        "react-pro-5-5",
        "react-pro-5-7",
        "react-pro-7-4",
        "react-pro-7-5",
        "react-pro-8-6",
        "react-pro-8-10",
        "react-pro-10-3",
      ],
    ),
  ],
  "nextjs": [
    _LessonInsertion.after(
      "nextjs-pro-2-1",
      _webExtensionLessons["nextjs"]![0],
      prerequisites: ["nextjs-pro-1-1", "nextjs-pro-2-1"],
    ),
  ],
  "php": [
    _LessonInsertion.after(
      "php-pro-8-1",
      _webExtensionLessons["php"]![0],
      prerequisites: ["php-pro-2-1", "php-pro-3-1"],
    ),
    _LessonInsertion.after(
      "php-deep-v2-generator-laziness",
      _webExtensionLessons["php"]![1],
      prerequisites: ["php-pro-3-1", "php-pro-4-1"],
    ),
  ],
  "angular": [
    _LessonInsertion.after(
      "angular-pro-5-1",
      _webExtensionLessons["angular"]![0],
      prerequisites: [
        "angular-zero-typescript-classe",
        "angular-pro-4-1",
        "angular-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "angular-deep-v2-http-subscription",
      _webV3Proposals["angular"]![0],
      prerequisites: [
        "angular-deep-v2-http-subscription",
        "angular-zero-typescript-classe",
      ],
    ),
    _LessonInsertion.after(
      "angular-deep-v3-subject-pipe-distinct",
      _webV3Proposals["angular"]![1],
      prerequisites: ["angular-deep-v3-subject-pipe-distinct"],
    ),
    _LessonInsertion.after(
      "angular-deep-v3-debounce-silence",
      _webV3Proposals["angular"]![2],
      prerequisites: [
        "angular-deep-v3-subject-pipe-distinct",
        "angular-deep-v3-debounce-silence",
      ],
    ),
  ],
  "vue": [
    _LessonInsertion.after(
      "vue-pro-4-1",
      _webExtensionLessons["vue"]![0],
      prerequisites: ["vue-zero-reactivite", "vue-pro-4-1"],
    ),
  ],
  "tailwindcss": [
    _LessonInsertion.after(
      "tailwindcss-pro-9-1",
      _webExtensionLessons["tailwindcss"]![0],
      prerequisites: ["tailwindcss-pro-1-1", "tailwindcss-pro-9-1"],
    ),
  ],
  "nodejs": [
    _LessonInsertion.after(
      "nodejs-final-stream-pipeline-cancellation",
      _webExtensionLessons["nodejs"]![0],
      prerequisites: ["nodejs-zero-fichier-asynchrone", "nodejs-pro-3-1"],
    ),
    _LessonInsertion.after(
      "nodejs-pro-9-1",
      _webExtensionLessons["nodejs"]![1],
      prerequisites: ["nodejs-pro-2-1", "nodejs-pro-9-1"],
    ),
    _LessonInsertion.after(
      "nodejs-deep-v2-incremental-utf8",
      _webExtensionLessons["nodejs"]![2],
      prerequisites: [
        "nodejs-final-stream-pipeline-cancellation",
        "nodejs-deep-v2-incremental-utf8",
      ],
    ),
  ],
  "django": [
    _LessonInsertion.after(
      "django-pro-3-1",
      _webExtensionLessons["django"]![0],
      prerequisites: [
        "django-zero-python-fonctions-imports",
        "django-zero-liste-gabarit",
        "django-pro-3-1",
      ],
    ),
  ],
  "aspnet-core": [
    _LessonInsertion.after(
      "aspnet-core-pro-2-1",
      _webExtensionLessons["aspnet-core"]![0],
      prerequisites: ["aspnet-core-pro-1-1", "aspnet-core-pro-2-1"],
    ),
  ],
  "powershell": [
    _LessonInsertion.after(
      "powershell-finish-jobs-sessions",
      _operationsExtensionLessons["powershell"]![0],
      prerequisites: ["powershell-finish-jobs-sessions"],
    ),
  ],
  "kubernetes": [
    _LessonInsertion.after(
      "kubernetes-finish-jobs-chronologie",
      _operationsExtensionLessons["kubernetes"]![0],
      prerequisites: [
        "kubernetes-finish-jobs-chronologie",
        "kubernetes-pro-7-1",
      ],
    ),
    _LessonInsertion.after(
      "kubernetes-finish-stockage-controleurs",
      _operationsExtensionLessons["kubernetes"]![1],
      prerequisites: [
        "kubernetes-finish-stockage-controleurs",
        "kubernetes-pro-8-1",
      ],
    ),
  ],
};
