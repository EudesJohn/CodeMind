part of '../catalog.dart';

ProfessionalProgram _withAccelerationProgramEdits(
  String courseId,
  ProfessionalProgram base,
) {
  if (courseId == "cpp") {
    return ProfessionalProgram(
      prerequisites: base.prerequisites,
      environment: base.environment,
      reference: base.reference,
      project: base.project,
      requirements: base.requirements,
      modules: [
        for (var index = 0; index < base.modules.length; index++)
          index == 0
              ? ProfessionalModule(
                  "Valeurs, types et initialisation",
                  "auto copie = nom construit une valeur std::string indépendante. const auto& reference = nom désigne le même objet chaîne, dont la vie doit continuer ; const limite l’écriture par cette référence. std::string_view observe un stockage de caractères avec une longueur capturée, sans le posséder. Elle n’est pas une référence au conteneur std::string et n’actualise pas sa taille lorsque ce conteneur change. Une opération comme += peut invalider le stockage observé. On lit donc l’ancienne vue avant la mutation et on construit une nouvelle vue après celle-ci.",
                  "#include <cassert>\n#include <iostream>\n#include <string>\n#include <string_view>\n\nint main() {\n    std::string nom{\"atelier\"};\n    auto copie = nom;\n    const auto& reference = nom;\n    {\n        std::string_view avant{nom};\n        std::cout << avant << \" | \" << avant.size() << '\\n';\n        assert(avant == \"atelier\" && avant.size() == 7);\n    } // The old view is no longer used when the owner is modified.\n    nom += \"-1\";\n    const std::string_view apres{nom};\n    std::cout << copie << \" | \" << reference << \" | \" << apres << '\\n';\n    assert(copie == \"atelier\" && reference == \"atelier-1\" && apres == \"atelier-1\");\n}\n",
                  "Compile views.cpp avec c++ -std=c++20 -Wall -Wextra -Wpedantic -Werror views.cpp -o views puis exécute. Remplace le suffixe -1 par une chaîne très longue, sans réutiliser avant après mutation. Prédis séparément la copie, la référence et la nouvelle vue. Recommence avec un nom vide en adaptant les assertions de longueur.",
                  "Promettre atelier-1 depuis la vue initiale confond conteneur et plage. Réserver plus de capacité pourrait éviter certaines réallocations mais ne mettrait pas à jour la longueur de la vue. Le succès de compilation et un essai sur une petite chaîne ne prouvent pas une durée de vie correcte.",
                  documentTopics: [
                    "cpp-reference-481684c3d4c2d60a5d59",
                    "cpp-reference-71a769e88a6b2ef3e475",
                  ],
                  sections: [
                    LessonSection(
                      "Préalables locaux et vocabulaire",
                      "Les variables, std::string, blocs, références et durées de vie ont été enseignés localement. size() compte ici les octets de texte ASCII. Le bloc intérieur termine tous les usages de avant avant le +=. Une référence vers l’objet nom reste liée à cet objet vivant ; un changement du stockage interne n’en fait pas une référence vers les anciens caractères. | IDs : cpp-zero-string-values, cpp-zero-references-functions, cpp-zero-block-lifetime",
                      code: "",
                    ),
                    LessonSection(
                      "Raisonner sur le contrat",
                      "copie possède sa propre chaîne. reference lit l’objet nom. avant est une paire conceptuelle adresse/longueur vers les sept caractères initiaux, lue seulement avant modification. Après +=, apres capture le stockage et la longueur courants. Aucun accès à avant n’est nécessaire pour expliquer pourquoi son ancienne longueur n’aurait pas augmenté. Une vue vers une chaîne locale détruite serait expirée même si son type est const.",
                      code: "",
                    ),
                    LessonSection(
                      "Erreurs à diagnostiquer",
                      "Promettre atelier-1 depuis la vue initiale confond conteneur et plage. Réserver plus de capacité pourrait éviter certaines réallocations mais ne mettrait pas à jour la longueur de la vue. Le succès de compilation et un essai sur une petite chaîne ne prouvent pas une durée de vie correcte.",
                      code: "",
                    ),
                    LessonSection(
                      "Cas et résultats attendus",
                      "Référence : atelier | 7 sur la première ligne ; atelier | atelier-1 | atelier-1 sur la seconde, code 0. Si le suffixe change, la copie reste atelier et référence/apres reflètent le nouveau nom entier. Ces sorties sont des attentes à vérifier ; l’exécution native était bloquée lors de la rédaction.",
                      code: "",
                    ),
                    LessonSection(
                      "Vérifier la production",
                      "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
                      code: "",
                    ),
                    LessonSection(
                      "Construction autonome",
                      "Conçois une fonction qui retourne soit une std::string possédée, soit une vue sur une source reçue. Écris les deux contrats de durée de vie et refuse la variante qui retournerait une vue vers une chaîne locale. Teste source vide, ASCII, puis UTF-8 en expliquant le compte d’octets.",
                      code: "",
                    ),
                  ],
                  questions: [
                    QuizQuestion(
                      "Que conserve une string_view construite avant nom += suffixe ?",
                      [
                        "Sa plage et sa longueur capturées, sous réserve de validité du stockage",
                        "Un abonnement à toutes les futures tailles de nom",
                        "Une copie propriétaire des caractères",
                      ],
                      0,
                      "La vue ne possède pas la chaîne. Le nouveau contenu de nom n’actualise pas automatiquement sa longueur ni son adresse.",
                    ),
                    QuizQuestion(
                      "Quelle limite de vérification faut-il conserver ?",
                      [
                        "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
                        "Une compilation réussie garantit tous les cas",
                        "Le quiz remplace les essais",
                      ],
                      0,
                      "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
                    ),
                  ],
                )
              : base.modules[index],
      ],
    );
  }
  if (courseId == "rust") {
    return ProfessionalProgram(
      prerequisites: base.prerequisites,
      environment: base.environment,
      reference: base.reference,
      project: base.project,
      requirements: base.requirements,
      modules: [
        for (var index = 0; index < base.modules.length; index++)
          index == 8
              ? ProfessionalModule(
                  "Async et annulation",
                  "MiniExec est le petit exécuteur pédagogique de ce laboratoire, version de source livrée avec le cours, sans dépendance externe. Le programme cible Rust stable 1.85 ou ultérieur, édition 2021, et utilise seulement std ; la documentation consultée est identifiée séparément, sa version n’est pas celle d’un compilateur exécuté. run_for possède une future épinglée, attend ses notifications et abandonne à une échéance entre deux poll. Replace prépare un candidat puis l’engage au poll suivant. Détruire la future entre ces étapes conserve l’ancien index. Les effets déjà engagés ne seraient pas annulés par drop.",
                  "// MiniExec: a standard-library-only teaching executor, no I/O reactor.\n// Rust 2021, minimum documented lab baseline Rust 1.85, no dependencies.\n// A bounded CPU-only Future with a prepare step and a later commit step.\nuse std::future::Future;\nuse std::pin::Pin;\nuse std::sync::Arc;\nuse std::sync::atomic::{AtomicBool, Ordering};\nuse std::task::{Context, Poll, Wake, Waker};\nuse std::thread;\nuse std::time::{Duration, Instant};\n\nstruct ThreadWake { thread: thread::Thread, notified: AtomicBool }\nimpl Wake for ThreadWake {\n    fn wake(self: Arc<Self>) { self.wake_by_ref(); }\n    fn wake_by_ref(self: &Arc<Self>) {\n        self.notified.store(true, Ordering::Release);\n        self.thread.unpark();\n    }\n}\n\n// On timeout the boxed future is dropped. Already applied external effects\n// would not be undone; this particular future commits only in its last poll.\nfn run_for<F: Future>(future: F, timeout: Duration) -> Option<F::Output> {\n    let start = Instant::now();\n    let signal = Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) });\n    let waker = Waker::from(Arc::clone(&signal));\n    let mut context = Context::from_waker(&waker);\n    let mut future = Box::pin(future);\n    loop {\n        if start.elapsed() >= timeout { return None; }\n        if !signal.notified.swap(false, Ordering::Acquire) {\n            thread::park_timeout(Duration::from_millis(1));\n            continue;\n        }\n        match future.as_mut().poll(&mut context) {\n            Poll::Ready(value) => return Some(value),\n            Poll::Pending => thread::park_timeout(Duration::from_millis(1)),\n        }\n    }\n}\n\nstruct Replace<'a> {\n    target: &'a mut Vec<u32>,\n    input: &'a str,\n    prepared: Option<Vec<u32>>,\n    done: bool,\n}\nimpl<'a> Replace<'a> {\n    fn new(target: &'a mut Vec<u32>, input: &'a str) -> Self {\n        Self { target, input, prepared: None, done: false }\n    }\n}\nimpl Future for Replace<'_> {\n    type Output = Result<(), &'static str>;\n    fn poll(self: Pin<&mut Self>, context: &mut Context<'_>) -> Poll<Self::Output> {\n        let this = self.get_mut(); // Fields are Unpin; no self-referential pointer.\n        assert!(!this.done, \"poll after Ready violates this Future contract\");\n        if let Some(candidate) = this.prepared.take() {\n            *this.target = candidate;\n            this.done = true;\n            return Poll::Ready(Ok(()));\n        }\n        if this.input.len() > 128 { this.done = true; return Poll::Ready(Err(\"limit\")); }\n        let mut candidate = Vec::new();\n        if !this.input.is_empty() {\n            for field in this.input.split(',') {\n                if field.is_empty() || !field.bytes().all(|b| b.is_ascii_digit()) {\n                    this.done = true; return Poll::Ready(Err(\"format\"));\n                }\n                match field.parse::<u32>() {\n                    Ok(n) => candidate.push(n),\n                    Err(_) => { this.done = true; return Poll::Ready(Err(\"range\")); }\n                }\n            }\n        }\n        this.prepared = Some(candidate);\n        context.waker().wake_by_ref(); // Ask the executor for another poll.\n        Poll::Pending // Cancellation point before target is changed.\n    }\n}\n\nfn main() {\n    let mut values = vec![9];\n    assert_eq!(run_for(async { Replace::new(&mut values, \"1,2\").await }, Duration::from_secs(1)), Some(Ok(())));\n    println!(\"{values:?}\");\n}\n\n#[cfg(test)]\nmod tests {\n    use super::*;\n    #[test]\n    fn drop_between_prepare_and_commit_keeps_previous_value() {\n        let mut values = vec![9];\n        let waker = Waker::from(Arc::new(ThreadWake { thread: thread::current(), notified: AtomicBool::new(true) }));\n        let mut context = Context::from_waker(&waker);\n        {\n            let mut future = Box::pin(Replace::new(&mut values, \"1,2\"));\n            assert!(future.as_mut().poll(&mut context).is_pending());\n        }\n        assert_eq!(values, vec![9]);\n    }\n    #[test]\n    fn retry_is_replacement_not_duplicate_append() {\n        let mut values = vec![9];\n        for _ in 0..2 {\n            assert_eq!(run_for(Replace::new(&mut values, \"1,2\"), Duration::from_secs(1)), Some(Ok(())));\n            assert_eq!(values, vec![1, 2]);\n        }\n        assert_eq!(run_for(Replace::new(&mut values, \"?\"), Duration::from_secs(1)), Some(Err(\"format\")));\n        assert_eq!(values, vec![1, 2]);\n    }\n    #[test]\n    fn zero_deadline_never_polls() {\n        let mut values = vec![9];\n        assert_eq!(run_for(Replace::new(&mut values, \"1\"), Duration::ZERO), None);\n        assert_eq!(values, vec![9]);\n    }\n}\n",
                  "Enregistre async_cancel.rs sans autre crate. Compile rustc --edition=2021 -D warnings async_cancel.rs -o async-cancel et rustc --edition=2021 -D warnings --test async_cancel.rs -o async-tests. Lance les tests et le programme. Trace le test de drop après Pending, l’échéance zéro et les deux remplacements identiques. Ajoute un test qui abandonne avant le premier poll, puis un champ numérique hors plage. Aucun réseau ni délai réel d’E/S ne doit être simulé par un message inventé.",
                  "Un calcul long dans poll bloque le conducteur. MiniExec ne fournit ni réacteur de sockets, ni parallélisme, ni fairness entre tâches, ni support des appels imbriqués ; ne l’utilise pas comme runtime serveur. Une reprise par remplacement est idempotente pour ce Vec, pas pour une écriture réseau ou un paiement. Le drapeau évite de repoll toutes les millisecondes une future silencieuse ; un timeout de park ne constitue pas une notification.",
                  documentTopics: [
                    "rust-book-a5eb51d451a59c7fcea1",
                    "rust-book-b92c88713c1d29e02dca",
                    "https://doc.rust-lang.org/std/future/trait.Future.html",
                    "https://doc.rust-lang.org/std/task/trait.Wake.html",
                  ],
                  sections: [
                    LessonSection(
                      "Préalables locaux et vocabulaire",
                      "Future/Poll/Context/Waker/Pin sont acquis dans l’étape précédente. Une durée 'a relie les emprunts de target et input à la vie de Replace sans prolonger ces données. Option<Vec<u32>> porte un candidat absent ou prêt ; take le déplace en laissant None. AtomicBool échange le drapeau de notification ; Release à l’écriture et Acquire à la lecture rendent la notification visible. Cette synchronisation porte le drapeau, pas une permission de partager target sans protection. thread::park_timeout reçoit ici une durée demandée d’une milliseconde et peut revenir plus tôt, notamment sur notification ou réveil parasite. L’ordonnancement et la granularité de la plateforme peuvent retarder la reprise ; cette durée n’est pas une borne réelle garantie entre deux contrôles. Instant mesure une durée monotone. | IDs : rust-native-future-poll, rust-native-owned-index-project, rust-pro-8-1",
                      code: "",
                    ),
                    LessonSection(
                      "Raisonner sur le contrat",
                      "run_for est le point de conduite, appelé depuis un main ordinaire. async { Replace::new(...).await } produit une future dont await délègue à la future intérieure ; main n’est pas déclaré async. ThreadWake positionne le drapeau et réveille le thread. Le conducteur ne repoll que si une notification est disponible. Replace valide au plus 128 octets, garde le Vec dans prepared, notifie puis rend Pending. Le second poll transfère le candidat dans target et rend Ready. Le bool done interdit de repoll après la fin. L’annulation par destruction libère le candidat et termine les emprunts.",
                      code: "",
                    ),
                    LessonSection(
                      "Erreurs à diagnostiquer",
                      "Un calcul long dans poll bloque le conducteur. MiniExec ne fournit ni réacteur de sockets, ni parallélisme, ni fairness entre tâches, ni support des appels imbriqués ; ne l’utilise pas comme runtime serveur. Une reprise par remplacement est idempotente pour ce Vec, pas pour une écriture réseau ou un paiement. Le drapeau évite de repoll toutes les millisecondes une future silencieuse ; un timeout de park ne constitue pas une notification.",
                      code: "",
                    ),
                    LessonSection(
                      "Cas et résultats attendus",
                      "main attend [1, 2], code 0. Les trois tests livrés vérifient : drop après préparation laisse [9] ; deux reprises réussies donnent toujours [1,2] sans doublon ; durée zéro donne None et laisse [9]. La mauvaise entrée ? donne Some(Err(format)) en conservant [1,2]. L’échéance est observée entre deux poll ; un poll long, la préemption et la granularité d’attente peuvent retarder ce contrôle. MiniExec ne garantit pas une échéance de temps réel et ne préempte pas le code en cours.",
                      code: "",
                    ),
                    LessonSection(
                      "Vérifier la production",
                      "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
                      code: "",
                    ),
                    LessonSection(
                      "Construction autonome",
                      "Construis sans suivre la solution une opération avec un effet extérieur simulé par un journal en mémoire, une clé d’idempotence et un point d’annulation documenté. Teste abandon avant préparation, après préparation et après engagement. Pour un vrai service, choisis ensuite un runtime nommé et une version/dépendances explicites, puis vérifie délais, annulation et reprise sur ses vraies E/S. Ce service externe demeure un objectif ouvert du parcours.",
                      code: "",
                    ),
                  ],
                  questions: [
                    QuizQuestion(
                      "Que garantit drop après Pending dans ce Replace précis ?",
                      [
                        "Le candidat est détruit et target conserve son ancienne valeur avant engagement",
                        "Toutes les opérations extérieures sont automatiquement annulées",
                        "Le système interrompt toute instruction longue",
                      ],
                      0,
                      "Cette garantie vient de la séparation préparation/engagement. Elle n’est pas un rollback universel des effets déjà produits.",
                    ),
                    QuizQuestion(
                      "Quelle limite de vérification faut-il conserver ?",
                      [
                        "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
                        "Une compilation réussie garantit tous les cas",
                        "Le quiz remplace les essais",
                      ],
                      0,
                      "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
                    ),
                  ],
                )
              : base.modules[index],
      ],
    );
  }
  if (courseId == "assembly") {
    return ProfessionalProgram(
      prerequisites: base.prerequisites,
      environment: base.environment,
      reference: base.reference,
      project: base.project,
      requirements: base.requirements,
      modules: [
        for (var index = 0; index < base.modules.length; index++)
          index == 8
              ? ProfessionalModule(
                  "SIMD et mesure",
                  "SSE2 fournit des registres xmm de 128 bits : seize voies d’un octet dans cet atelier. La routine vectorisée cherche un zéro dans seize octets à la fois. movdqu charge un bloc non aligné, pcmpeqb compare chaque octet à zéro, pmovmskb transforme les bits de signe des seize résultats en masque, et bsf choisit le premier bit actif seulement après test du masque non nul. Le chargement n’est autorisé que lorsqu’il reste au moins seize octets dans la plage. Le reste est lu par la boucle scalaire déjà comprise.",
                  "; NASM, System V AMD64, ELF64. size_t find_zero_*(const unsigned char*, size_t)\n; Return first index whose byte is zero, else n. NULL accepted iff n==0.\n; Caller supplies a live readable [p,p+n) object (no pointer overflow).\n; Finder routines: no write/call/stack allocation; clobber rax/rcx/rdx/xmm0/xmm1.\n; All SysV callee-saved GPRs and rsp preserved. SSE2 version needs SSE2.\nbits 64\nglobal find_zero_scalar\nglobal find_zero_sse2\nglobal probe_preserved\nglobal mutant_truncate\nsection .text\nfind_zero_scalar:\n    xor eax, eax\n.loop:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .loop\n.done:\n    ret\n\nfind_zero_sse2:\n    xor eax, eax\n    pxor xmm0, xmm0\n.blocks:\n    mov rcx, rsi\n    sub rcx, rax              ; Remaining bytes, with invariant rax<=n.\n    cmp rcx, 16\n    jb .tail\n    movdqu xmm1, [rdi + rax]  ; Exactly 16 valid bytes, no alignment promise.\n    pcmpeqb xmm1, xmm0        ; Equal bytes become 0xff; others zero.\n    pmovmskb edx, xmm1        ; Bit j corresponds to byte j, 0..15.\n    test edx, edx\n    jnz .found\n    add rax, 16\n    jmp .blocks\n.found:\n    bsf edx, edx             ; Input known nonzero, low matching bit.\n    add rax, rdx\n    ret\n.tail:\n    cmp rax, rsi\n    jae .done\n    cmp byte [rdi + rax], 0\n    je .done\n    inc rax\n    jmp .tail\n.done:\n    ret\n\n; Third arg rdx = function ptr with the exact two-argument System V contract.\n; Return 1 iff rbx/rbp/r12-r15 survive a normal return. Caller checks the\n; numeric function result separately. Cannot safely recover a corrupted rsp.\nprobe_preserved:\n    push rbx\n    push rbp\n    push r12\n    push r13\n    push r14\n    push r15\n    sub rsp, 8               ; Entry rsp%16=8; six pushes leave 8; now 0.\n    mov rbx, 0x112233440000000b\n    mov rbp, 0x2233445500000016\n    mov r12, 0x3344556600000021\n    mov r13, 0x445566770000002c\n    mov r14, 0x5566778800000037\n    mov r15, 0x6677889900000042\n    call rdx\n    xor eax, eax\n    mov r10, 0x112233440000000b\n    cmp rbx, r10\n    jne .restore\n    mov r10, 0x2233445500000016\n    cmp rbp, r10\n    jne .restore\n    mov r10, 0x3344556600000021\n    cmp r12, r10\n    jne .restore\n    mov r10, 0x445566770000002c\n    cmp r13, r10\n    jne .restore\n    mov r10, 0x5566778800000037\n    cmp r14, r10\n    jne .restore\n    mov r10, 0x6677889900000042\n    cmp r15, r10\n    jne .restore\n    mov eax, 1\n.restore:\n    add rsp, 8\n    pop r15\n    pop r14\n    pop r13\n    pop r12\n    pop rbp\n    pop rbx\n    ret\n\n; Negative test only: violates SysV by losing rbx's high 32 bits.\n; Never call directly from C: probe_preserved restores its own caller's rbx.\nmutant_truncate:\n    mov ebx, ebx\n    xor eax, eax\n    ret\nsection .note.GNU-stack noalloc noexec nowrite progbits\n",
                  "Enregistre find_zero.asm et le harnais test_find.c ci-dessous. Assemble nasm -f elf64 find_zero.asm -o find_zero.o puis compile cc -std=c17 -Wall -Wextra -Werror test_find.c find_zero.o -o test-find. Le harnais lit CPUID feuille 1, EDX bit 26 via __get_cpuid/bit_SSE2 et ne sélectionne la variante que si SSE2 est disponible. Lance seulement dans Linux x86-64. Essaie les longueurs 15,16,17 et zéro placé aux indices 0,15,16 selon la longueur.",
                  "Lire seize octets pour un reste de un octet peut franchir une page inaccessible même si le premier octet est valide. Oublier xmm1 dans le contrat masquerait une modification réelle. Un petit nombre d’instructions ne prouve pas un gain : appel, taille et placement des zéros changent le coût. SSE2 disponible ne prouve pas que tout AVX serait disponible ou que l’OS l’a activé.",
                  documentTopics: [
                    "nasm-manual-1ae93c306bfdafae10e2",
                    "nasm-manual-41763b0b760222ed0ac2",
                    "LLVM emmintrin.h 23:3072-3088,3445-3460,4271-4285; cpuid.h bit_SSE2",
                  ],
                  sections: [
                    LessonSection(
                      "Préalables locaux et vocabulaire",
                      "La recherche scalaire, les bits, masques, tableaux et l’ABI System V sont acquis. pxor xmm0,xmm0 crée seize octets nuls. Une comparaison vraie produit 0xff dans sa voie ; bit j du masque correspond à l’octet j du bloc. bsf sur zéro n’a pas de résultat utilisable pour ce contrat, d’où le test préalable. Le fichier joint contient aussi probe_preserved et son mutant, expliqués par la leçon projet suivante. | IDs : assembly-native-bounded-search, assembly-pro-8-1",
                      code: "",
                    ),
                    LessonSection(
                      "Raisonner sur le contrat",
                      "L’invariant rax<=n rend n-rax sans sous-dépassement. Un bloc avance de 16 seulement s’il est entièrement accessible dans la longueur logique. movdqu évite une précondition d’alignement mais ne rend pas valides les octets hors plage. Le masque donne une position relative de 0 à 15 ; add rax,rdx obtient l’indice absolu. rax,rcx,rdx,xmm0,xmm1 sont volatiles ici. Sous Windows l’ensemble de registres et les arguments diffèrent : le fichier reste System V.",
                      code: "",
                    ),
                    LessonSection(
                      "Erreurs à diagnostiquer",
                      "Lire seize octets pour un reste de un octet peut franchir une page inaccessible même si le premier octet est valide. Oublier xmm1 dans le contrat masquerait une modification réelle. Un petit nombre d’instructions ne prouve pas un gain : appel, taille et placement des zéros changent le coût. SSE2 disponible ne prouve pas que tout AVX serait disponible ou que l’OS l’a activé.",
                      code: "",
                    ),
                    LessonSection(
                      "Harnais Linux : test_find.c",
                      "mmap réserve deux pages ; mprotect rend la seconde inaccessible. Les tampons se terminent exactement à sa frontière. Une lecture hors borne en fin peut donc faire échouer réellement le test. assert reste actif ; memcpy/memcmp conservent et comparent les octets autour de chaque appel.",
                      code:
                          "/* Linux x86-64 SysV harness. This is deliberately not a Windows ABI test. */\n#define _GNU_SOURCE\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <sys/mman.h>\n#include <unistd.h>\n#if !defined(__x86_64__) || !defined(__linux__)\n#error This harness requires Linux x86-64.\n#endif\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\nextern int probe_preserved(const unsigned char *, size_t, Finder);\nextern size_t mutant_truncate(const unsigned char *, size_t);\n\nstatic size_t reference(const unsigned char *bytes, size_t count) {\n    size_t i = 0;\n    while (i < count && bytes[i] != 0) ++i;\n    return i;\n}\nstatic void check(Finder finder, unsigned char *buffer, size_t count) {\n    unsigned char before[80];\n    size_t zero;\n    assert(count <= sizeof before);\n    memset(buffer, 0xa5, count);\n    memcpy(before, buffer, count);\n    assert(finder(buffer, count) == count);\n    assert(memcmp(before, buffer, count) == 0);\n    assert(probe_preserved(buffer, count, finder) == 1);\n    assert(memcmp(before, buffer, count) == 0);\n    for (zero = 0; zero < count; ++zero) {\n        buffer[zero] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == reference(buffer, count));\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n        buffer[zero] = 0xa5;\n    }\n    if (count >= 2) {\n        buffer[0] = 0;\n        buffer[count - 1] = 0;\n        memcpy(before, buffer, count);\n        assert(finder(buffer, count) == 0);\n        assert(memcmp(before, buffer, count) == 0);\n        assert(probe_preserved(buffer, count, finder) == 1);\n        assert(memcmp(before, buffer, count) == 0);\n    }\n}\nint main(void) {\n    unsigned int eax, ebx, ecx, edx;\n    int sse2;\n    long page_raw = sysconf(_SC_PAGESIZE);\n    size_t page, count;\n    unsigned char *mapping;\n    assert(page_raw > 0);\n    page = (size_t)page_raw;\n    assert(page <= SIZE_MAX / 2 && page >= 80);\n    sse2 = __get_cpuid(1, &eax, &ebx, &ecx, &edx) && (edx & bit_SSE2) != 0;\n    assert(find_zero_scalar(NULL, 0) == 0);\n    assert(probe_preserved(NULL, 0, mutant_truncate) == 0);\n    if (sse2) assert(find_zero_sse2(NULL, 0) == 0);\n    mapping = mmap(NULL, page * 2, PROT_READ | PROT_WRITE,\n                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);\n    assert(mapping != MAP_FAILED);\n    assert(mprotect(mapping + page, page, PROT_NONE) == 0);\n    /* End exactly at guard page: overreading a final 16-byte block faults.\n       All offsets/lengths 0..80 cover aligned and unaligned starting points. */\n    for (count = 0; count <= 80; ++count) {\n        unsigned char *start = mapping + page - count;\n        check(find_zero_scalar, start, count);\n        if (sse2) check(find_zero_sse2, start, count);\n    }\n    assert(munmap(mapping, page * 2) == 0);\n    printf(\"PASS assembly: scalar, %s, lengths 0..80, guard page, registers\\n\",\n           sse2 ? \"SSE2\" : \"SSE2 skipped by CPUID\");\n    return 0;\n}\n",
                    ),
                    LessonSection(
                      "Mesure après correction : benchmark.c",
                      "clock_gettime(CLOCK_MONOTONIC) mesure une durée, pas des cycles CPU. Un checksum volatile consomme les résultats ; il ne remplace pas les tests. Le fichier fixe les tailles et répétitions. Les résultats dépendent de la cible, de l’OS et du compilateur, à relever avec leurs versions.",
                      code:
                          "#define _POSIX_C_SOURCE 200809L\n#include <assert.h>\n#include <cpuid.h>\n#include <stdint.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <time.h>\nextern size_t find_zero_scalar(const unsigned char *, size_t);\nextern size_t find_zero_sse2(const unsigned char *, size_t);\ntypedef size_t (*Finder)(const unsigned char *, size_t);\nstatic volatile size_t checksum;\nstatic double seconds(void) {\n    struct timespec time;\n    if (clock_gettime(CLOCK_MONOTONIC, &time) != 0) exit(1);\n    return (double)time.tv_sec + (double)time.tv_nsec / 1000000000.0;\n}\nstatic void measure(const char *name, Finder finder, const unsigned char *bytes,\n                    size_t count, size_t repeats) {\n    size_t i;\n    double start, elapsed;\n    for (i = 0; i < 1000; ++i) checksum += finder(bytes, count);\n    start = seconds();\n    for (i = 0; i < repeats; ++i) checksum += finder(bytes, count);\n    elapsed = seconds() - start;\n    printf(\"%s,n=%zu,repeats=%zu,seconds=%.9f\\n\", name, count, repeats, elapsed);\n}\nint main(void) {\n    unsigned int a, b, c, d;\n    unsigned char bytes[4096];\n    size_t i;\n    const size_t sizes[] = {0, 1, 15, 16, 17, 4096};\n    const int sse2 = __get_cpuid(1, &a, &b, &c, &d) && (d & bit_SSE2) != 0;\n    for (i = 0; i < sizeof bytes; ++i) bytes[i] = 1;\n    for (i = 0; i < sizeof sizes / sizeof sizes[0]; ++i) {\n        const size_t n = sizes[i];\n        assert(find_zero_scalar(bytes, n) == n);\n        if (sse2) assert(find_zero_sse2(bytes, n) == n);\n        measure(\"scalar\", find_zero_scalar, bytes, n, 20000);\n        if (sse2) measure(\"sse2\", find_zero_sse2, bytes, n, 20000);\n    }\n    printf(\"checksum=%zu\\n\", checksum);\n    return 0;\n}\n",
                    ),
                    LessonSection(
                      "Cas et résultats attendus",
                      "Pour chaque longueur 0..80, la variante rend le même premier indice que la référence C ; aucun zéro donne n. À n=15, aucun chargement vectoriel ; à n=16, un bloc ; à n=17, un bloc plus au plus un octet de reste. Plusieurs zéros doivent rendre le premier. Le harnais attend PASS assembly: scalar, SSE2, lengths 0..80, guard page, registers lorsque CPUID autorise SSE2. Aucune mesure de vitesse n’est fournie avant lancement du benchmark.",
                      code: "",
                    ),
                    LessonSection(
                      "Vérifier la production",
                      "Recopie les fichiers indiqués dans un dossier neuf. Ne lance le binaire qu’après compilation réussie. Garde version, commande, sortie, erreur et code de retour. Un refus du système d’exécution est une limite d’environnement, pas un résultat du programme. Les contrôles du carnet et le quiz ne compilent pas ces langages.",
                      code: "",
                    ),
                    LessonSection(
                      "Construction autonome",
                      "Rédige une variante de recherche d’octet arbitraire en expliquant sa diffusion dans les seize voies. Avant d’optimiser, fournis une preuve de bornes et tous les tests différentiels. Reprends benchmark.c après les tests ; répète plusieurs fois sur une machine identifiée, permute l’ordre scalaire/SSE2, compare absent/premier/dernier et garde les résultats bruts. Aucun gain chiffré ne doit être inventé.",
                      code: "",
                    ),
                  ],
                  questions: [
                    QuizQuestion(
                      "Quelle condition autorise le movdqu de seize octets ?",
                      [
                        "n-indice >= 16 et le contrat de stockage lisible fourni par l’appelant",
                        "Un seul octet restant suffit",
                        "Le fait d’utiliser movdqu dispense des bornes",
                      ],
                      0,
                      "L’absence de contrainte d’alignement ne dispense jamais de disposer des seize octets lisibles.",
                    ),
                    QuizQuestion(
                      "Quelle limite de vérification faut-il conserver ?",
                      [
                        "La compilation ne prouve pas les chemins d’exécution et les contrats non testés",
                        "Une compilation réussie garantit tous les cas",
                        "Le quiz remplace les essais",
                      ],
                      0,
                      "Les résultats attendus constituent des obligations à vérifier, distinctes d’une exécution réellement observée.",
                    ),
                  ],
                )
              : base.modules[index],
      ],
    );
  }
  return base;
}

// Modules are now corrected before either programme or Lesson projection.
Lesson _withAccelerationModuleEdit(Lesson source) => source;
