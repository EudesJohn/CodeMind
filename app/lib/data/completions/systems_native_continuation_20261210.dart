part of '../catalog.dart';

final _systemsNativePoisonRepairLesson = Lesson(
  id: "rust-native-poison-repair",
  title: "Réparer un invariant avant de retirer le poison",
  body:
      "Un panic peut interrompre une opération après un débit et avant le crédit. Le mutex libéré peut alors contenir une donnée invalide. Rust signale généralement ce cas par l’empoisonnement, stratégie indicative qui n’est ni un rollback ni un détecteur complet de défauts. Cette application détient un snapshot engagé valide en mémoire et choisit de restaurer cette valeur entière. Le signal de poison n’est retiré qu’après restauration et contrôle de l’invariant, pendant que le garde exclusif existe encore.",
  question: "Que garantit clear_poison à lui seul ?",
  answers: [
    "La réparation des champs métier",
    "La restauration automatique du disque",
    "Le retrait du signal de poison, sans réparation des données",
  ],
  correct: 2,
  explanation:
      "La réparation appartient à la logique applicative. Le mutex ne connaît pas l’invariant métier.",
  starter:
      "use std::sync::{Arc, Mutex};\nuse std::thread;\n\n#[derive(Clone, Copy, Debug, PartialEq, Eq)]\nstruct Balance { left: u32, right: u32 }\nfn valid(value: Balance) -> bool { value.left.checked_add(value.right) == Some(100) }\nfn main() {\n    // This application owns a known valid committed snapshot in memory.\n    // Replacing it is the explicit recovery policy for this exercise only.\n    let committed = Balance { left: 100, right: 0 };\n    let shared = Arc::new(Mutex::new(committed));\n    let worker_copy = Arc::clone(&shared);\n    let worker = thread::spawn(move || {\n        let mut guard = worker_copy.lock().unwrap();\n        guard.left = 50;\n        panic!(\"injected interruption before credit\");\n    });\n    assert!(worker.join().is_err());\n    assert!(shared.is_poisoned());\n    let mut guard = match shared.lock() {\n        Ok(_) => panic!(\"poison expected\"),\n        Err(error) => error.into_inner(),\n    };\n    assert!(!valid(*guard));\n    *guard = committed;\n    assert!(valid(*guard));\n    shared.clear_poison(); // Only after repair, while still holding the lock.\n    drop(guard);\n    assert!(!shared.is_poisoned());\n    assert_eq!(*shared.lock().unwrap(), committed);\n    println!(\"PASS poison: repaired committed snapshot 100 0\");\n}\n",
  solution:
      "use std::sync::{Arc, Mutex};\nuse std::thread;\n\n#[derive(Clone, Copy, Debug, PartialEq, Eq)]\nstruct Balance { left: u32, right: u32 }\nfn valid(value: Balance) -> bool { value.left.checked_add(value.right) == Some(100) }\nfn main() {\n    // This application owns a known valid committed snapshot in memory.\n    // Replacing it is the explicit recovery policy for this exercise only.\n    let committed = Balance { left: 100, right: 0 };\n    let shared = Arc::new(Mutex::new(committed));\n    let worker_copy = Arc::clone(&shared);\n    let worker = thread::spawn(move || {\n        let mut guard = worker_copy.lock().unwrap();\n        guard.left = 50;\n        panic!(\"injected interruption before credit\");\n    });\n    assert!(worker.join().is_err());\n    assert!(shared.is_poisoned());\n    let mut guard = match shared.lock() {\n        Ok(_) => panic!(\"poison expected\"),\n        Err(error) => error.into_inner(),\n    };\n    assert!(!valid(*guard));\n    *guard = committed;\n    assert!(valid(*guard));\n    shared.clear_poison(); // Only after repair, while still holding the lock.\n    drop(guard);\n    assert!(!shared.is_poisoned());\n    assert_eq!(*shared.lock().unwrap(), committed);\n    println!(\"PASS poison: repaired committed snapshot 100 0\");\n}\n",
  task:
      "Compile rustc --edition=2021 -D warnings poison.rs -o poison puis lance dans un environnement déjà équipé. Observe le diagnostic du panic injecté et le résultat de join, puis le message final après réparation. Change la politique pour refuser la récupération et compare les chemins. Ajoute un test où la donnée demeure valide malgré le panic ; une décision explicite d’inspection doit précéder clear_poison.",
  example:
      "use std::sync::{Arc, Mutex};\nuse std::thread;\n\n#[derive(Clone, Copy, Debug, PartialEq, Eq)]\nstruct Balance { left: u32, right: u32 }\nfn valid(value: Balance) -> bool { value.left.checked_add(value.right) == Some(100) }\nfn main() {\n    // This application owns a known valid committed snapshot in memory.\n    // Replacing it is the explicit recovery policy for this exercise only.\n    let committed = Balance { left: 100, right: 0 };\n    let shared = Arc::new(Mutex::new(committed));\n    let worker_copy = Arc::clone(&shared);\n    let worker = thread::spawn(move || {\n        let mut guard = worker_copy.lock().unwrap();\n        guard.left = 50;\n        panic!(\"injected interruption before credit\");\n    });\n    assert!(worker.join().is_err());\n    assert!(shared.is_poisoned());\n    let mut guard = match shared.lock() {\n        Ok(_) => panic!(\"poison expected\"),\n        Err(error) => error.into_inner(),\n    };\n    assert!(!valid(*guard));\n    *guard = committed;\n    assert!(valid(*guard));\n    shared.clear_poison(); // Only after repair, while still holding the lock.\n    drop(guard);\n    assert!(!shared.is_poisoned());\n    assert_eq!(*shared.lock().unwrap(), committed);\n    println!(\"PASS poison: repaired committed snapshot 100 0\");\n}\n",
  chapter: "Approfondissements systèmes : contrats et projets",
  objectives: [
    "Réparer un invariant avant de retirer le poison",
    "Distinguer résultat attendu, compilation et exécution observée",
  ],
  independentPractice:
      "Conçois un état métier avec trois champs et une opération dont les étapes peuvent échouer. Écris la validation, une vraie source de snapshot engagée et une politique de reprise/refus, puis injecte un panic à chaque étape. Ne qualifie pas la récupération de durable sans journal et protocole de disque vérifiés.",
  estimatedMinutes: 90,
  requiresPractice: true,
  supplementaryPractice: false,
  codeLanguage: "Rust",
  documentTopics: [
    "https://doc.rust-lang.org/std/sync/struct.Mutex.html#poisoning",
    "https://doc.rust-lang.org/std/sync/struct.Mutex.html#method.clear_poison",
  ],
  typeChecks: "",
  exercise: null,
  challenge: null,
  browserExercise: null,
  rules: const [],
  sections: [
    LessonSection(
      "Préalables locaux",
      "Arc partage la possession d’une valeur avec comptage atomique de références, pas une autorisation automatique d’écriture. Mutex<T> protège les données via un garde qui déverrouille à sa destruction. lock rend un Result ; PoisonError::into_inner récupère ce garde malgré le signal de poison. clear_poison retire ce signal, sans réparer les données. Balance est Copy pour ces deux entiers ; le snapshot committed est une copie indépendante et connue valide. Les exemples ciblent Rust 1.85 ou ultérieur ; clear_poison est stable depuis 1.77.",
      code: "",
    ),
    LessonSection(
      "Raisonner pas à pas",
      "Le travailleur possède un clone de l’Arc, acquiert le garde, réduit left puis panique. Après join, le parent voit l’échec et récupère le garde depuis Err. valid utilise checked_add pour éviter qu’un dépassement du contrôle d’invariant soit pris pour une égalité correcte. L’ancienne paire 50/0 est invalide pour total 100 ; on la remplace par 100/0, puis clear_poison et drop terminent la récupération. La dernière acquisition doit réussir et retrouver la paire engagée. Le snapshot n’est pas présenté comme une sauvegarde durable.",
      code: "",
    ),
    LessonSection(
      "Erreur et limite à diagnostiquer",
      "into_inner seul donne accès à une donnée potentiellement invalide. clear_poison sans inspection ni réparation cache seulement l’alerte. À l’inverse, l’absence de poison ne prouve pas la validité : certains contextes de panic/exception ne le déclenchent pas. Un panic=abort n’est pas récupéré par join. L’expérience comporte volontairement une sortie du hook de panic sur stderr ; elle ne doit pas être effacée pour inventer un processus sans erreur.",
      code: "",
    ),
    LessonSection(
      "Cas et résultats attendus",
      "Scénario attendu : le thread panique et join rend Err ; lock rend PoisonError, le contenu 50/0 échoue à valid ; restauration 100/0, poison retiré puis lock réussit. Le parent affiche PASS poison: repaired committed snapshot 100 0 et rend 0. Le hook de panic peut produire stderr en parallèle.",
      code: "",
    ),
    LessonSection(
      "Vérification",
      "Le 10 décembre 2026, les octets exacts de ce programme ont été exécutés sous Linux dans le bac officiel play.rust-lang.org, avec Rust 1.100.1 stable, édition 2021, profil debug. Le main a rendu le code 0 avec PASS poison: repaired committed snapshot 100 0 sur stdout ; le diagnostic du panic injecté a été conservé sur stderr. Les métadonnées du compilateur étaient identiques avant et après les essais. L’API n’expose pas -D warnings : le succès distant n’établit pas cette option des commandes locales. L’exécution locale Windows demeure bloquée. Ces essais couvrent les cas livrés, sans prouver tous les ordonnancements, toutes les pannes ni les exercices de construction autonome.",
      code: "",
    ),
    LessonSection(
      "Construire sans modèle",
      "Conçois un état métier avec trois champs et une opération dont les étapes peuvent échouer. Écris la validation, une vraie source de snapshot engagée et une politique de reprise/refus, puis injecte un panic à chaque étape. Ne qualifie pas la récupération de durable sans journal et protocole de disque vérifiés.",
      code: "",
    ),
  ],
  additionalQuestions: [
    QuizQuestion(
      "Que prouvent les essais livrés lorsqu’ils sont exécutés ?",
      [
        "Les cas précis et leurs contrats, sans couvrir tous les environnements",
        "La correction de tout le cours",
        "La sûreté de toutes les futures modifications",
      ],
      0,
      "La revue, les types, les diagnostics et les essais ont des rôles complémentaires. Un attendu ne constitue pas un résultat observé.",
    ),
  ],
);
