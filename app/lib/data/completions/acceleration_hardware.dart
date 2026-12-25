part of '../catalog.dart';

const _systemsHardwareLessons = <Lesson>[
  Lesson(
    id: "verilog-hw-fifo-contract",
    title: "FIFO de quatre octets : données, frontières et reset",
    body:
        "Une FIFO conserve les données dans leur ordre d’arrivée : premier entré, premier sorti. Un compteur seul ne suffit pas à vérifier cet ordre. Le projet construit quatre cases de huit bits, un pointeur d’écriture, un pointeur de lecture et un compteur qui représente 0 à 4. Il n’utilise qu’une horloge. Tu vas définir le contrat avant de lire le programme, puis comparer les octets réellement sortis et le nombre d’éléments.\n\nUn transfert d’entrée se produit au front montant si in_valid et in_ready valent tous deux 1. Un transfert de sortie utilise out_valid et out_ready. Les décisions utilisent l’occupation avant ce front. Politique publiée : pleine + offre + sortie demandée accepte seulement la sortie ; vide + offre + sortie demandée accepte seulement l’entrée, sans passage direct. Entre les bornes, les deux événements peuvent réussir ensemble. Le producteur doit conserver son offre et sa donnée pendant qu’il attend; s’il retire une offre non acceptée, elle n’a jamais été enfilée.\n\nReset est synchrone actif haut. Il masque les acceptations quand il est haut et remet pointeurs/compteur à zéro au front. Le contenu ancien de la mémoire reste inaccessible quand la file est vide ; il n’est pas effacé confidentiellement. Le banc change les entrées au front descendant et lit après le front montant et un délai simulé pour observer les mises à jour non bloquantes. Aucun objectif de synthèse, rapport temporel ou CDC n’est déclaré accompli par cet essai.",
    question:
        "Vide, offre et sortie demandées ensemble : que permet ce contrat ?",
    answers: [
      "Les deux avec passage direct",
      "L’entrée seulement",
      "La sortie seulement",
    ],
    correct: 1,
    explanation:
        "out_valid était faux avant le front : seul le push est accepté.",
    starter:
        "// Écrire la production depuis le README puis comparer au programme complet de référence.",
    solution:
        "// FILE: projects/verilog/fifo4.sv\n// Original educational implementation: one clock, four bytes, no bypass.\nmodule fifo4(\n  input wire clk, reset,\n  input wire in_valid, output wire in_ready, input wire [7:0] in_data,\n  output wire out_valid, input wire out_ready, output wire [7:0] out_data,\n  output reg [2:0] count\n);\n  reg [7:0] memory [0:3];\n  reg [1:0] rd, wr;\n  wire push = in_valid && in_ready;\n  wire pop = out_valid && out_ready;\n\n  // Decisions use the occupancy BEFORE the active edge.\n  // Full+push+pop: pop only. Empty+push+pop: push only (no bypass).\n  assign in_ready = !reset && (count < 3'd4);\n  assign out_valid = !reset && (count != 3'd0);\n  assign out_data = out_valid ? memory[rd] : 8'd0;\n\n  always @(posedge clk) begin\n    if (reset) begin\n      rd <= 2'd0;\n      wr <= 2'd0;\n      count <= 3'd0;\n    end else begin\n      if (push) begin\n        memory[wr] <= in_data;\n        wr <= wr + 2'd1;\n      end\n      if (pop) rd <= rd + 2'd1;\n      case ({push, pop})\n        2'b10: count <= count + 3'd1;\n        2'b01: count <= count - 3'd1;\n        default: count <= count;\n      endcase\n    end\n  end\nendmodule\n\n\n// FILE: projects/verilog/fifo_tb.sv\n`timescale 1ns/1ps\nmodule fifo_tb;\n  reg clk = 0, reset = 1, in_valid = 0, out_ready = 0;\n  reg [7:0] in_data = 0;\n  wire in_ready, out_valid;\n  wire [7:0] out_data;\n  wire [2:0] count;\n  fifo4 dut(.*);\n  always #5 clk = ~clk;\n\n  reg [7:0] reference_data [0:511];\n  integer head = 0, tail = 0, occupied = 0, cycles = 0;\n  integer k;\n  reg accept_in, accept_out;\n  reg [7:0] observed;\n\n  task step(input reg rst, input reg offer, input reg take,\n            input reg [7:0] value);\n    begin\n      @(negedge clk);\n      reset = rst; in_valid = offer; out_ready = take; in_data = value;\n      #1;\n      if (in_ready !== (!rst && occupied < 4)) \$fatal(1, \"ready cycle=%0d\", cycles);\n      if (out_valid !== (!rst && occupied != 0)) \$fatal(1, \"valid cycle=%0d\", cycles);\n      accept_in = offer && in_ready;\n      accept_out = take && out_valid;\n      observed = out_data;\n      if (out_valid && out_data !== reference_data[head])\n        \$fatal(1, \"order cycle=%0d got=%h expected=%h\", cycles, out_data, reference_data[head]);\n      if (rst) begin\n        head = 0; tail = 0; occupied = 0;\n      end else begin\n        if (accept_out) begin head = head + 1; occupied = occupied - 1; end\n        if (accept_in) begin\n          reference_data[tail] = value;\n          tail = tail + 1; occupied = occupied + 1;\n        end\n      end\n      @(posedge clk); #1;\n      if (count !== occupied) \$fatal(1, \"count cycle=%0d\", cycles);\n      if (occupied < 0 || occupied > 4) \$fatal(1, \"oracle range\");\n      if (out_valid && out_data !== reference_data[head]) \$fatal(1, \"new head cycle=%0d\", cycles);\n      \$display(\"TRACE cycle=%0d reset=%b push=%b pop=%b in=%0d consumed=%0d count=%0d\",\n               cycles, rst, accept_in, accept_out, value, accept_out ? observed : 0, count);\n      cycles = cycles + 1;\n    end\n  endtask\n\n  initial begin\n    // Initial reset is sampled at time 5; first directed step is at time 10.\n    step(1, 1, 1, 8'hff);\n    step(0, 1, 1, 8'd10); // empty: push only\n    step(0, 1, 0, 8'd20);\n    step(0, 1, 0, 8'd30);\n    step(0, 1, 0, 8'd40);\n    step(0, 1, 0, 8'd99); // full: no transfer\n    step(0, 1, 1, 8'd99); // full: consume 10, reject 99\n    step(0, 1, 1, 8'd50); // interior: consume 20, enqueue 50\n    step(0, 0, 1, 8'd0);  // consume 30\n    step(0, 0, 1, 8'd0);  // consume 40\n    step(0, 0, 1, 8'd0);  // consume 50\n    step(0, 0, 1, 8'd0);  // empty: nothing\n    step(0, 1, 0, 8'd71);\n    step(0, 0, 0, 8'd0);  // backpressure preserves 71\n    step(1, 1, 1, 8'd80); // flush nonempty queue; no transfers\n    step(0, 1, 0, 8'd81);\n    step(0, 0, 1, 8'd0);  // only 81 remains\n    for (k = 0; k < 128; k = k + 1)\n      step(k == 63, (k % 3) != 0, (k % 5) != 0, k[7:0]);\n    repeat (4) step(0, 0, 1, 8'd0);\n    if (occupied != 0) \$fatal(1, \"not drained\");\n    \$display(\"FIFO_TARGET_PASS cycles=%0d\", cycles);\n    \$finish;\n  end\n  initial begin #20000; \$fatal(1, \"watchdog\"); end\nendmodule\n",
    task:
        "Prédis ce qui arrive quand une entrée et une sortie sont demandées ensemble sur une file vide, puis sur une file pleine. Vérifie le reset d’une file non vide et le maintien de la tête quand le consommateur attend. Dans une copie, remplace la lecture de memory[rd] par memory[wr]. Repère le premier cycle en échec, puis rétablis la lecture initiale.",
    example:
        "// FILE: projects/verilog/fifo4.sv\n// Original educational implementation: one clock, four bytes, no bypass.\nmodule fifo4(\n  input wire clk, reset,\n  input wire in_valid, output wire in_ready, input wire [7:0] in_data,\n  output wire out_valid, input wire out_ready, output wire [7:0] out_data,\n  output reg [2:0] count\n);\n  reg [7:0] memory [0:3];\n  reg [1:0] rd, wr;\n  wire push = in_valid && in_ready;\n  wire pop = out_valid && out_ready;\n\n  // Decisions use the occupancy BEFORE the active edge.\n  // Full+push+pop: pop only. Empty+push+pop: push only (no bypass).\n  assign in_ready = !reset && (count < 3'd4);\n  assign out_valid = !reset && (count != 3'd0);\n  assign out_data = out_valid ? memory[rd] : 8'd0;\n\n  always @(posedge clk) begin\n    if (reset) begin\n      rd <= 2'd0;\n      wr <= 2'd0;\n      count <= 3'd0;\n    end else begin\n      if (push) begin\n        memory[wr] <= in_data;\n        wr <= wr + 2'd1;\n      end\n      if (pop) rd <= rd + 2'd1;\n      case ({push, pop})\n        2'b10: count <= count + 3'd1;\n        2'b01: count <= count - 3'd1;\n        default: count <= count;\n      endcase\n    end\n  end\nendmodule\n\n\n// FILE: projects/verilog/fifo_tb.sv\n`timescale 1ns/1ps\nmodule fifo_tb;\n  reg clk = 0, reset = 1, in_valid = 0, out_ready = 0;\n  reg [7:0] in_data = 0;\n  wire in_ready, out_valid;\n  wire [7:0] out_data;\n  wire [2:0] count;\n  fifo4 dut(.*);\n  always #5 clk = ~clk;\n\n  reg [7:0] reference_data [0:511];\n  integer head = 0, tail = 0, occupied = 0, cycles = 0;\n  integer k;\n  reg accept_in, accept_out;\n  reg [7:0] observed;\n\n  task step(input reg rst, input reg offer, input reg take,\n            input reg [7:0] value);\n    begin\n      @(negedge clk);\n      reset = rst; in_valid = offer; out_ready = take; in_data = value;\n      #1;\n      if (in_ready !== (!rst && occupied < 4)) \$fatal(1, \"ready cycle=%0d\", cycles);\n      if (out_valid !== (!rst && occupied != 0)) \$fatal(1, \"valid cycle=%0d\", cycles);\n      accept_in = offer && in_ready;\n      accept_out = take && out_valid;\n      observed = out_data;\n      if (out_valid && out_data !== reference_data[head])\n        \$fatal(1, \"order cycle=%0d got=%h expected=%h\", cycles, out_data, reference_data[head]);\n      if (rst) begin\n        head = 0; tail = 0; occupied = 0;\n      end else begin\n        if (accept_out) begin head = head + 1; occupied = occupied - 1; end\n        if (accept_in) begin\n          reference_data[tail] = value;\n          tail = tail + 1; occupied = occupied + 1;\n        end\n      end\n      @(posedge clk); #1;\n      if (count !== occupied) \$fatal(1, \"count cycle=%0d\", cycles);\n      if (occupied < 0 || occupied > 4) \$fatal(1, \"oracle range\");\n      if (out_valid && out_data !== reference_data[head]) \$fatal(1, \"new head cycle=%0d\", cycles);\n      \$display(\"TRACE cycle=%0d reset=%b push=%b pop=%b in=%0d consumed=%0d count=%0d\",\n               cycles, rst, accept_in, accept_out, value, accept_out ? observed : 0, count);\n      cycles = cycles + 1;\n    end\n  endtask\n\n  initial begin\n    // Initial reset is sampled at time 5; first directed step is at time 10.\n    step(1, 1, 1, 8'hff);\n    step(0, 1, 1, 8'd10); // empty: push only\n    step(0, 1, 0, 8'd20);\n    step(0, 1, 0, 8'd30);\n    step(0, 1, 0, 8'd40);\n    step(0, 1, 0, 8'd99); // full: no transfer\n    step(0, 1, 1, 8'd99); // full: consume 10, reject 99\n    step(0, 1, 1, 8'd50); // interior: consume 20, enqueue 50\n    step(0, 0, 1, 8'd0);  // consume 30\n    step(0, 0, 1, 8'd0);  // consume 40\n    step(0, 0, 1, 8'd0);  // consume 50\n    step(0, 0, 1, 8'd0);  // empty: nothing\n    step(0, 1, 0, 8'd71);\n    step(0, 0, 0, 8'd0);  // backpressure preserves 71\n    step(1, 1, 1, 8'd80); // flush nonempty queue; no transfers\n    step(0, 1, 0, 8'd81);\n    step(0, 0, 1, 8'd0);  // only 81 remains\n    for (k = 0; k < 128; k = k + 1)\n      step(k == 63, (k % 3) != 0, (k % 5) != 0, k[7:0]);\n    repeat (4) step(0, 0, 1, 8'd0);\n    if (occupied != 0) \$fatal(1, \"not drained\");\n    \$display(\"FIFO_TARGET_PASS cycles=%0d\", cycles);\n    \$finish;\n  end\n  initial begin #20000; \$fatal(1, \"watchdog\"); end\nendmodule\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "verilog · Projet de référence local",
    objectives: [
      "Définir les acceptations à partir des valeurs avant le front.",
      "Préserver les octets et l’ordre avec deux pointeurs circulaires.",
      "Chercher une régression qui préserve le compteur mais corrompt la tête.",
    ],
    sections: [
      LessonSection(
        "Préliminaires locaux du projet",
        "Un module décrit un composant; une instance en crée un exemplaire. wire relie un signal, reg peut être affecté par un bloc. [7:0] contient huit bits; [1:0] suffit pour les adresses 0..3 et déborde modulo quatre. [2:0] permet de représenter 4. assign décrit une relation continue; always @(posedge clk) met à jour l’état au front montant; <= programme une mise à jour non bloquante. input/output fixent le sens du port. Le tableau memory[0:3] contient quatre octets. Ces constructions sont reprises dans ce cours, aucun C ou C++ n’est requis.",
        code: "",
      ),
      LessonSection(
        "Quatre combinaisons de transfert",
        "case choisit un chemin selon le couple {push,pop}, concaténation de deux bits. Aucun événement garde count; entrée seule ajoute 1; sortie seule enlève 1; les deux conservent count mais avancent les deux pointeurs. À la frontière pleine, in_ready était faux : le pop n’accorde pas rétroactivement une place à ce même front.",
        code: "",
      ),
      LessonSection(
        "L’oracle doit conserver les données",
        "Le tableau reference_data garde les valeurs acceptées. Le banc compare la tête avant le front, après mise à jour et le compteur. Les cinq premières sorties sont 10,20,30,40,50; 99 n’est jamais accepté. Reset détruit la visibilité de 71, puis 81 est le seul nouvel octet. Les 128 stimuli déterministes font tourner les pointeurs. !== détecte aussi une sortie x/z inattendue.",
        code: "",
      ),
      LessonSection(
        "Procédure et limite de preuve",
        "Suis les commandes de projects/verilog/README.md. Compile avec iverilog -g2012 -gstrict-expr-width -Wall -s fifo_tb, puis lance vvp après une compilation réussie. Avec Icarus Verilog 13.0, le banc affiche FIFO_TARGET_PASS cycles=149 à 1 496 ns. L’erreur de pointeur est détectée dès le cycle 1 et l’incrément de trop au cycle 7. Le délai maximal de 20 000 ns concerne le temps simulé. La limite de 10 s concerne le processus lancé sur le poste.",
        code: "",
      ),
      LessonSection(
        "Préciser l’unité de temps de la FIFO",
        "Dans une copie de projects/verilog/fifo4.sv du ZIP, insère cette ligne juste avant la déclaration du module fifo4, à la ligne 2. Le premier caractère est un accent grave. Comme dans fifo_tb.sv, l’unité vaut une nanoseconde et la précision vaut une picoseconde. Le délai #5 du banc représente donc 5 ns. Recompile les deux fichiers avec la commande du README et l’option -Wall. L’avertissement sur l’unité de temps disparaît. La FIFO ne contient aucun délai et la trace reste identique jusqu’à FIFO_TARGET_PASS cycles=149.",
        code: "`timescale 1ns/1ps",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Pleine, offre et sortie demandées ensemble ?",
        [
          "Pop seulement, la nouvelle offre doit être retentée",
          "Push et pop obligatoires",
          "Ni push ni pop",
        ],
        0,
        "in_ready est faux lorsque le compteur avant front vaut quatre.",
      ),
      QuizQuestion(
        "Quel contrôle révèle memory[wr] utilisé par erreur comme sortie ?",
        [
          "Le seul compteur",
          "La comparaison de tête avec les octets de la file oracle",
          "Le nom du module",
        ],
        1,
        "Le compteur peut rester exact alors que la mauvaise adresse restitue les données dans le mauvais ordre.",
      ),
    ],
    independentPractice:
        "Ajoute deux resets espacés et des octets 0/255. Dessine les pointeurs après chaque acceptation; explique pourquoi le cas simultané intérieur conserve le compteur mais déplace les deux pointeurs.",
    estimatedMinutes: 65,
    typeChecks:
        "Le carnet conserve une production, pas une note automatique. Le modèle Python est exécuté séparément; les programmes du langage cible restent non exécutés. Les mots-clés et un PASS de modèle ne prouvent pas une compilation cible.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Verilog",
    documentTopics: [
      "iverilog-manual-6a1d41e2072d7a60f78e",
      "iverilog-manual-29ba6eb4f05e900b58cc",
      "iverilog-manual-1f00c706ccc4ddfc8585",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "solidity-hw-reservation-rollback",
    title: "Réservation locale : retrait refusé, reprise et réentrance",
    body:
        "La réservation vaut exactement 7 wei simulés par adresse. Une réservation active contribue au totalLocked. L’annulation retire ce montant des réservations et l’ajoute aux crédits sans appeler le bénéficiaire. Le retrait remet le crédit à zéro avant l’interaction extérieure. Un destinataire peut exécuter du code quand il reçoit l’Ether : il peut refuser ou rappeler le contrat avant la fin de l’appel. Nous devons tester ces deux comportements.\n\nTrois états sont distincts : Absent par défaut, Reserved et Cancelled. Annuler deux fois est refusé. Réserver après annulation reste permis et ne doit pas effacer un crédit antérieur. Le verrou entered est partagé par les trois mutations. Après l’appel call, false provoque revert TransferFailed : cela restaure le crédit, l’agrégat, le solde et le verrou de cet appel de retrait. L’annulation précédente reste acquise; une transaction ultérieure refusée ne rembobine pas l’histoire de la VM.\n\nLe banc déploie un contrat et deux acteurs ne manipulant que 14 wei simulés fournis au test. Alice refuse d’abord de recevoir son remboursement puis réessaie avec un callback réentrant. Le banc exige l’erreur exacte, un unique paiement, le statut Cancelled et le crédit attendu. Bob doit encore pouvoir annuler et retirer. Ces scénarios ne constituent pas un audit financier; compilateur, EVM, coûts et fuzzing restent à vérifier.",
    question:
        "Après un retrait refusé puis capturé par le banc, quel crédit attend-on ?",
    answers: [
      "Zéro même si l’Ether n’est pas parti",
      "Les 7 wei de crédit, agrégat et balance restaurés",
      "Une nouvelle réservation active",
    ],
    correct: 1,
    explanation:
        "Le revert annule l’appel de retrait; l’annulation antérieure reste Cancelled et sa créance subsiste.",
    starter:
        "// Écrire la production depuis le README puis comparer au programme complet de référence.",
    solution:
        "// FILE: projects/solidity/Reservation.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\n// Educational local-VM project. No upgrade, yield, or deployment to a public chain.\ncontract Reservation {\n    uint256 public constant PRICE = 7 wei;\n    enum State { Absent, Reserved, Cancelled }\n    struct Booking { uint256 amount; State state; }\n    mapping(address => Booking) public bookings;\n    mapping(address => uint256) public credits;\n    uint256 public totalLocked;\n    uint256 public totalCredits;\n    bool private entered;\n\n    error Reentrant();\n    error WrongDeposit();\n    error AlreadyReserved();\n    error NotReserved();\n    error NoCredit();\n    error TransferFailed();\n    event Reserved(address indexed owner, uint256 amount);\n    event Cancelled(address indexed owner, uint256 credit);\n    event Withdrawn(address indexed owner, uint256 amount);\n\n    modifier guarded() {\n        if (entered) revert Reentrant();\n        entered = true;\n        _;\n        entered = false;\n    }\n\n    function reserve() external payable guarded {\n        if (bookings[msg.sender].state == State.Reserved) revert AlreadyReserved();\n        if (msg.value != PRICE) revert WrongDeposit();\n        bookings[msg.sender] = Booking(msg.value, State.Reserved);\n        totalLocked += msg.value;\n        emit Reserved(msg.sender, msg.value);\n    }\n\n    function cancel() external guarded {\n        Booking storage booking = bookings[msg.sender];\n        if (booking.state != State.Reserved) revert NotReserved();\n        uint256 amount = booking.amount;\n        booking.amount = 0;\n        booking.state = State.Cancelled;\n        totalLocked -= amount;\n        credits[msg.sender] += amount;\n        totalCredits += amount;\n        emit Cancelled(msg.sender, amount);\n    }\n\n    function withdraw() external guarded {\n        uint256 amount = credits[msg.sender];\n        if (amount == 0) revert NoCredit();\n        credits[msg.sender] = 0;\n        totalCredits -= amount;\n        (bool ok,) = payable(msg.sender).call{value: amount}(\"\");\n        if (!ok) revert TransferFailed();\n        emit Withdrawn(msg.sender, amount);\n    }\n}\n\n\n// FILE: projects/solidity/ReservationTest.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\nimport \"./Reservation.sol\";\n\ncontract TestActor {\n    Reservation public immutable vault;\n    bool public rejecting;\n    bool public attacking;\n    bool public reentryBlocked;\n    uint256 public callbacks;\n    constructor(Reservation target) { vault = target; }\n    function mode(bool rejectTransfer, bool reenter) external {\n        rejecting = rejectTransfer; attacking = reenter;\n    }\n    function reserve() external payable { vault.reserve{value: msg.value}(); }\n    function cancel() external { vault.cancel(); }\n    function withdraw() external { vault.withdraw(); }\n    receive() external payable {\n        if (rejecting) revert(\"Recipient rejected\");\n        callbacks += 1;\n        if (attacking) {\n            try vault.withdraw() { revert(\"Reentry succeeded\"); }\n            catch (bytes memory cause) {\n                require(cause.length == 4 && bytes4(cause) == Reservation.Reentrant.selector,\n                        \"Wrong reentry refusal\");\n                reentryBlocked = true;\n            }\n        }\n    }\n}\n\ncontract ReservationTest {\n    event TargetChecksPassed(address vault);\n\n    function refusal(address actor, bytes memory request, bytes4 expected) private {\n        (bool ok, bytes memory cause) = actor.call(request);\n        require(!ok, \"Expected failure\");\n        require(cause.length == 4 && bytes4(cause) == expected, \"Wrong failure\");\n    }\n\n    function check(Reservation vault, uint256 locked, uint256 credit, uint256 balance) private view {\n        require(vault.totalLocked() == locked, \"Locked\");\n        require(vault.totalCredits() == credit, \"Credits\");\n        require(address(vault).balance == balance, \"Balance\");\n        require(locked + credit <= balance, \"Solvency\");\n    }\n\n    // Use only 14 simulated wei. Each invocation creates a fresh target and actors.\n    function test() external payable returns (bool) {\n        require(msg.value == 14 wei, \"Send exactly 14 simulated wei\");\n        Reservation vault = new Reservation();\n        TestActor alice = new TestActor(vault);\n        TestActor bob = new TestActor(vault);\n        refusal(address(alice), abi.encodeCall(TestActor.cancel, ()), Reservation.NotReserved.selector);\n        refusal(address(alice), abi.encodeCall(TestActor.reserve, ()), Reservation.WrongDeposit.selector);\n        (bool badDeposit, bytes memory badCause) = address(alice).call{value: 6 wei}(\n            abi.encodeCall(TestActor.reserve, ()));\n        require(!badDeposit && badCause.length == 4\n                && bytes4(badCause) == Reservation.WrongDeposit.selector, \"Six-wei refusal\");\n        require(address(this).balance == 14 && address(vault).balance == 0\n                && address(alice).balance == 0, \"Bad deposit changed balances\");\n        alice.reserve{value: 7 wei}();\n        bob.reserve{value: 7 wei}();\n        check(vault, 14, 0, 14);\n        // State check precedes amount check: duplicate reserve with zero still means AlreadyReserved.\n        refusal(address(alice), abi.encodeCall(TestActor.reserve, ()), Reservation.AlreadyReserved.selector);\n        alice.cancel();\n        check(vault, 7, 7, 14);\n        require(vault.credits(address(alice)) == 7, \"Alice credit\");\n        refusal(address(alice), abi.encodeCall(TestActor.cancel, ()), Reservation.NotReserved.selector);\n        alice.mode(true, false);\n        refusal(address(alice), abi.encodeCall(TestActor.withdraw, ()), Reservation.TransferFailed.selector);\n        check(vault, 7, 7, 14);\n        require(vault.credits(address(alice)) == 7 && address(alice).balance == 0, \"Refusal rollback\");\n        (uint256 amount, Reservation.State state) = vault.bookings(address(alice));\n        require(amount == 0 && state == Reservation.State.Cancelled, \"Booking changed on failure\");\n        alice.mode(false, true);\n        alice.withdraw();\n        check(vault, 7, 0, 7);\n        require(vault.credits(address(alice)) == 0 && address(alice).balance == 7, \"Alice paid once\");\n        require(alice.reentryBlocked() && alice.callbacks() == 1, \"Reentry not checked\");\n        refusal(address(alice), abi.encodeCall(TestActor.withdraw, ()), Reservation.NoCredit.selector);\n        bob.cancel();\n        bob.withdraw();\n        check(vault, 0, 0, 0);\n        require(address(bob).balance == 7 && bob.callbacks() == 1, \"Bob paid once\");\n        emit TargetChecksPassed(address(vault));\n        return true;\n    }\n}\n",
    task:
        "Dessine les transitions puis réalise le contrat et le banc. Vérifie dépôt incorrect, double réservation, annulation répétée, destinataire qui revert, nouvelle tentative réentrante, retrait vide et indépendance de Bob. Table attendue locked/credits/balance : 14/0/14,7/7/14,refus 7/7/14,7/0/7,0/7/7,0/0/0.",
    example:
        "// FILE: projects/solidity/Reservation.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\n// Educational local-VM project. No upgrade, yield, or deployment to a public chain.\ncontract Reservation {\n    uint256 public constant PRICE = 7 wei;\n    enum State { Absent, Reserved, Cancelled }\n    struct Booking { uint256 amount; State state; }\n    mapping(address => Booking) public bookings;\n    mapping(address => uint256) public credits;\n    uint256 public totalLocked;\n    uint256 public totalCredits;\n    bool private entered;\n\n    error Reentrant();\n    error WrongDeposit();\n    error AlreadyReserved();\n    error NotReserved();\n    error NoCredit();\n    error TransferFailed();\n    event Reserved(address indexed owner, uint256 amount);\n    event Cancelled(address indexed owner, uint256 credit);\n    event Withdrawn(address indexed owner, uint256 amount);\n\n    modifier guarded() {\n        if (entered) revert Reentrant();\n        entered = true;\n        _;\n        entered = false;\n    }\n\n    function reserve() external payable guarded {\n        if (bookings[msg.sender].state == State.Reserved) revert AlreadyReserved();\n        if (msg.value != PRICE) revert WrongDeposit();\n        bookings[msg.sender] = Booking(msg.value, State.Reserved);\n        totalLocked += msg.value;\n        emit Reserved(msg.sender, msg.value);\n    }\n\n    function cancel() external guarded {\n        Booking storage booking = bookings[msg.sender];\n        if (booking.state != State.Reserved) revert NotReserved();\n        uint256 amount = booking.amount;\n        booking.amount = 0;\n        booking.state = State.Cancelled;\n        totalLocked -= amount;\n        credits[msg.sender] += amount;\n        totalCredits += amount;\n        emit Cancelled(msg.sender, amount);\n    }\n\n    function withdraw() external guarded {\n        uint256 amount = credits[msg.sender];\n        if (amount == 0) revert NoCredit();\n        credits[msg.sender] = 0;\n        totalCredits -= amount;\n        (bool ok,) = payable(msg.sender).call{value: amount}(\"\");\n        if (!ok) revert TransferFailed();\n        emit Withdrawn(msg.sender, amount);\n    }\n}\n\n\n// FILE: projects/solidity/ReservationTest.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\nimport \"./Reservation.sol\";\n\ncontract TestActor {\n    Reservation public immutable vault;\n    bool public rejecting;\n    bool public attacking;\n    bool public reentryBlocked;\n    uint256 public callbacks;\n    constructor(Reservation target) { vault = target; }\n    function mode(bool rejectTransfer, bool reenter) external {\n        rejecting = rejectTransfer; attacking = reenter;\n    }\n    function reserve() external payable { vault.reserve{value: msg.value}(); }\n    function cancel() external { vault.cancel(); }\n    function withdraw() external { vault.withdraw(); }\n    receive() external payable {\n        if (rejecting) revert(\"Recipient rejected\");\n        callbacks += 1;\n        if (attacking) {\n            try vault.withdraw() { revert(\"Reentry succeeded\"); }\n            catch (bytes memory cause) {\n                require(cause.length == 4 && bytes4(cause) == Reservation.Reentrant.selector,\n                        \"Wrong reentry refusal\");\n                reentryBlocked = true;\n            }\n        }\n    }\n}\n\ncontract ReservationTest {\n    event TargetChecksPassed(address vault);\n\n    function refusal(address actor, bytes memory request, bytes4 expected) private {\n        (bool ok, bytes memory cause) = actor.call(request);\n        require(!ok, \"Expected failure\");\n        require(cause.length == 4 && bytes4(cause) == expected, \"Wrong failure\");\n    }\n\n    function check(Reservation vault, uint256 locked, uint256 credit, uint256 balance) private view {\n        require(vault.totalLocked() == locked, \"Locked\");\n        require(vault.totalCredits() == credit, \"Credits\");\n        require(address(vault).balance == balance, \"Balance\");\n        require(locked + credit <= balance, \"Solvency\");\n    }\n\n    // Use only 14 simulated wei. Each invocation creates a fresh target and actors.\n    function test() external payable returns (bool) {\n        require(msg.value == 14 wei, \"Send exactly 14 simulated wei\");\n        Reservation vault = new Reservation();\n        TestActor alice = new TestActor(vault);\n        TestActor bob = new TestActor(vault);\n        refusal(address(alice), abi.encodeCall(TestActor.cancel, ()), Reservation.NotReserved.selector);\n        refusal(address(alice), abi.encodeCall(TestActor.reserve, ()), Reservation.WrongDeposit.selector);\n        (bool badDeposit, bytes memory badCause) = address(alice).call{value: 6 wei}(\n            abi.encodeCall(TestActor.reserve, ()));\n        require(!badDeposit && badCause.length == 4\n                && bytes4(badCause) == Reservation.WrongDeposit.selector, \"Six-wei refusal\");\n        require(address(this).balance == 14 && address(vault).balance == 0\n                && address(alice).balance == 0, \"Bad deposit changed balances\");\n        alice.reserve{value: 7 wei}();\n        bob.reserve{value: 7 wei}();\n        check(vault, 14, 0, 14);\n        // State check precedes amount check: duplicate reserve with zero still means AlreadyReserved.\n        refusal(address(alice), abi.encodeCall(TestActor.reserve, ()), Reservation.AlreadyReserved.selector);\n        alice.cancel();\n        check(vault, 7, 7, 14);\n        require(vault.credits(address(alice)) == 7, \"Alice credit\");\n        refusal(address(alice), abi.encodeCall(TestActor.cancel, ()), Reservation.NotReserved.selector);\n        alice.mode(true, false);\n        refusal(address(alice), abi.encodeCall(TestActor.withdraw, ()), Reservation.TransferFailed.selector);\n        check(vault, 7, 7, 14);\n        require(vault.credits(address(alice)) == 7 && address(alice).balance == 0, \"Refusal rollback\");\n        (uint256 amount, Reservation.State state) = vault.bookings(address(alice));\n        require(amount == 0 && state == Reservation.State.Cancelled, \"Booking changed on failure\");\n        alice.mode(false, true);\n        alice.withdraw();\n        check(vault, 7, 0, 7);\n        require(vault.credits(address(alice)) == 0 && address(alice).balance == 7, \"Alice paid once\");\n        require(alice.reentryBlocked() && alice.callbacks() == 1, \"Reentry not checked\");\n        refusal(address(alice), abi.encodeCall(TestActor.withdraw, ()), Reservation.NoCredit.selector);\n        bob.cancel();\n        bob.withdraw();\n        check(vault, 0, 0, 0);\n        require(address(bob).balance == 7 && bob.callbacks() == 1, \"Bob paid once\");\n        emit TargetChecksPassed(address(vault));\n        return true;\n    }\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "solidity · Projet de référence local",
    objectives: [
      "Séparer réservation active, crédit dû et balance détenue.",
      "Vérifier la restauration complète d’un retrait refusé.",
      "Comparer refus, callback réentrant et retrait rejoué sans utiliser de chaîne publique.",
    ],
    sections: [
      LessonSection(
        "Notions locales avant le projet",
        "Un wei est l’unité entière minimale : 1 ether = 10^18 wei. payable autorise une fonction à recevoir msg.value. msg.sender est l’appelant immédiat, pas automatiquement un humain. enum nomme des états, struct regroupe leurs champs; mapping associe une adresse aux valeurs persistantes, sans liste de clés. storage crée ici une référence modifiable vers le Booking. Un modifier encadre la fonction, et _ marque son corps. entered true interdit l’appel imbriqué; un revert restaure aussi son ancienne valeur. Ces constructions sont expliquées ici avant d’être employées.",
        code: "",
      ),
      LessonSection(
        "Avant et après l’appel extérieur",
        "Les vérifications précèdent les effets, puis les interactions. Le retrait prend le montant local, écrit zéro dans le mapping et retire le total avant call. (bool ok,) ignore les octets de retour mais contrôle le succès. Si ok est faux, le revert annule tout ce retrait. Un try/catch du banc capture le refus externe, pas les propres erreurs internes de son bloc de succès. bytes4(cause) lit le sélecteur après contrôle de longueur; il ne prouve pas l’identité d’une réponse arbitraire.",
        code: "",
      ),
      LessonSection(
        "Invariant et argent inattendu",
        "totalLocked égale la somme des réservations actives; totalCredits égale la somme des crédits; leur somme doit être <= address(this).balance. On n’exige pas égalité universelle, car des fonds inattendus peuvent arriver sans créer de réservation. Le banc connaît les deux acteurs et contrôle leurs mappings en plus des agrégats; le contrat n’énumère pas un mapping.",
        code: "",
      ),
      LessonSection(
        "Compiler et garder les reçus",
        "Suivre projects/solidity/README.md en Remix VM uniquement. Compiler exact 0.8.30, optimizer off, EVM cancun. Déployer ReservationTest avec 0, appeler test avec 14 wei et une limite documentée de gas simulé. Attendu non exécuté ici : succès, événement TargetChecksPassed et true si l’outil décode le retour. Vérifier les événements réussis et l’absence de log de retrait refusé. solc/EVM absents : le modèle Python ne les remplace pas.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Pourquoi <= balance pour l’invariant ?",
        [
          "Tout Ether reçu implique une réservation",
          "Des fonds inattendus peuvent augmenter balance sans créance correspondante",
          "Les mappings n’ont pas de valeur",
        ],
        1,
        "La solvabilité borne les dettes; une réception forcée ne crée pas un droit de retrait.",
      ),
      QuizQuestion(
        "Un retrait rejoué après paiement doit faire quoi ?",
        [
          "Payer de nouveau",
          "Lever NoCredit et ne changer ni état ni log",
          "Supprimer le dépôt de Bob",
        ],
        1,
        "Le crédit à zéro empêche un nouveau paiement; le banc compare l’état complet après refus.",
      ),
    ],
    independentPractice:
        "Ajoute une nouvelle réservation pendant qu’un ancien crédit est encore dû. Puis retire provisoirement le revert sur transfert refusé : le test doit détecter les dettes/solde incohérents. Restaurer le code et conserver le contre-exemple.",
    estimatedMinutes: 70,
    typeChecks:
        "Le carnet conserve une production, pas une note automatique. Le modèle Python est exécuté séparément; les programmes du langage cible restent non exécutés. Les mots-clés et un PASS de modèle ne prouvent pas une compilation cible.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Solidity",
    documentTopics: [
      "solidity-manual-ac0dc41be69b9c29895a",
      "solidity-manual-40cc6226ab8f1c7f5a85",
      "solidity-manual-71bba2938f769fc188f1",
      "solidity-manual-d313d11005597b337245",
      "solidity-manual-0dd1c2201737d57c7805",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "arduino-hw-quality-rollover",
    title: "Station : temps uint32, rebond et qualité capteur",
    body:
        "Cette station échantillonne une entrée toutes les 100 ms, bascule son autorisation après un nouvel appui stable de 50 ms, et commande la LED virtuelle à partir de 3000 mV si la mesure est valide. Un bouton maintenu ne doit pas recompter. Un changement brut remet le délai de stabilité à zéro. La qualité est vérifiée à chaque appel, même entre échantillons : une perte de qualité coupe la commande au prochain update.\n\nTous les instants emploient uint32_t. La différence now - last est prise modulo 2^32; elle continue de donner la durée courte en traversant le retour de millis à zéro, à condition d’observer avant de perdre un tour complet. Le pilote hôte ne suppose pas qu’un unsigned long de l’ordinateur aurait la largeur AVR. Avec last=0xfffffff0, now=83 donne 99 ms et now=84 donne 100 ms.\n\nraw * 5000 / 1023 est un recalage des extrémités sous hypothèse de référence 5000 mV pour Uno R3. Le pas idéal de l’ADC est Vref/1024 et la référence réelle n’est pas mesurée. Une A0 débranchée peut afficher une valeur plausible : quality est donc un signal indépendant d’exercice, jamais déduit de la seule plage ADC. Le montage, le téléversement et la mesure physique restent non réalisés.",
    question: "last=0xfffffff0 et now=83 : quelle différence uint32 ?",
    answers: ["99 ms", "83 ms", "Une durée négative nécessaire"],
    correct: 0,
    explanation:
        "16 jusqu’au retour à zéro puis 83 font 99; une durée de plusieurs tours ne serait pas retrouvée.",
    starter:
        "// Écrire la production depuis le README puis comparer au programme complet de référence.",
    solution:
        "// FILE: projects/arduino/Station/StationLogic.h\n#ifndef STATION_LOGIC_H\n#define STATION_LOGIC_H\n#include <stdint.h>\n\n// Fixed-width core shared by the Uno sketch and host fixture driver.\nclass StationLogic {\n public:\n  static constexpr uint32_t stabilityMs = 50u;\n  static constexpr uint32_t sampleMs = 100u;\n  bool enabled = false, command = false, valid = false;\n  uint16_t millivolts = 0;\n  uint32_t presses = 0;\n  uint32_t lastChange = 0, lastSample = 0;\n  bool lastRaw = false, stablePressed = false;\n\n  void begin(uint32_t now) {\n    enabled = command = valid = false;\n    millivolts = 0; presses = 0;\n    lastChange = lastSample = now;\n    lastRaw = stablePressed = false;\n  }\n\n  void update(uint32_t now, bool pressed, int rawAdc, bool quality) {\n    if (pressed != lastRaw) { lastRaw = pressed; lastChange = now; }\n    if (uint32_t(now - lastChange) >= stabilityMs && pressed != stablePressed) {\n      stablePressed = pressed;\n      if (stablePressed) { ++presses; enabled = !enabled; }\n    }\n    // Quality is checked each call, even between scheduled measurements.\n    if (!quality || rawAdc < 0 || rawAdc > 1023) {\n      valid = false;\n    } else if (uint32_t(now - lastSample) >= sampleMs) {\n      lastSample = now;\n      // Explicit endpoint calibration model; not the physical ADC step size.\n      millivolts = uint16_t(uint32_t(rawAdc) * 5000u / 1023u);\n      valid = true;\n    }\n    command = enabled && valid && millivolts >= 3000u;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/Station/Station.ino\n#include \"StationLogic.h\"\n\n// Pin plan for a future Uno R3 experiment; no hardware run in this delivery.\nconst int buttonPin = 2;    // INPUT_PULLUP: pressed connects to GND\nconst int qualityPin = 4;   // Independent validity input; HIGH means invalid\nStationLogic station;\nuint32_t lastReport = 0;\n\nvoid setup() {\n  pinMode(buttonPin, INPUT_PULLUP);\n  pinMode(qualityPin, INPUT_PULLUP);\n  pinMode(LED_BUILTIN, OUTPUT);\n  digitalWrite(LED_BUILTIN, LOW);\n  Serial.begin(9600);\n  const uint32_t now = uint32_t(millis());\n  station.begin(now);\n  lastReport = now;\n}\n\nvoid loop() {\n  const uint32_t now = uint32_t(millis());\n  const bool pressed = digitalRead(buttonPin) == LOW;\n  const bool quality = digitalRead(qualityPin) == LOW;\n  station.update(now, pressed, analogRead(A0), quality);\n  digitalWrite(LED_BUILTIN, station.command ? HIGH : LOW);\n  if (uint32_t(now - lastReport) >= 500u) {\n    lastReport = now;\n    Serial.print(\"enabled=\"); Serial.print(station.enabled);\n    Serial.print(\" valid=\"); Serial.print(station.valid);\n    Serial.print(\" mV=\"); Serial.print(station.millivolts);\n    Serial.print(\" command=\"); Serial.println(station.command);\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"Station/StationLogic.h\"\n#include <cstdint>\n#include <iostream>\n#include <sstream>\n#include <string>\n\n// stdin fixture: begin, or t pressed raw quality enabled valid command mV presses\nint main() {\n  static_assert(sizeof(uint32_t) == 4, \"Need exactly 32-bit time\");\n  StationLogic station;\n  std::string line;\n  unsigned lineNo = 0, checks = 0;\n  while (std::getline(std::cin, line)) {\n    ++lineNo;\n    if (line.empty() || line[0] == '#') continue;\n    std::istringstream input(line);\n    std::string marker;\n    input >> marker;\n    if (marker == \"begin\") {\n      uint64_t value;\n      if (!(input >> value) || value > UINT32_MAX) return 2;\n      station.begin(uint32_t(value));\n      continue;\n    }\n    uint64_t time;\n    std::istringstream parseTime(marker);\n    if (!(parseTime >> time) || time > UINT32_MAX) return 2;\n    int pressed, raw, quality, enabled, valid, command, mV;\n    uint32_t presses;\n    if (!(input >> pressed >> raw >> quality >> enabled >> valid >> command >> mV >> presses)) return 2;\n    station.update(uint32_t(time), pressed != 0, raw, quality != 0);\n    if (station.enabled != bool(enabled) || station.valid != bool(valid)\n        || station.command != bool(command) || station.millivolts != mV\n        || station.presses != presses) {\n      std::cerr << \"fixture mismatch line=\" << lineNo << '\\n';\n      return 1;\n    }\n    std::cout << \"TRACE \" << uint32_t(time) << ' ' << station.enabled << ' '\n              << station.valid << ' ' << station.command << ' '\n              << station.millivolts << ' ' << station.presses << '\\n';\n    ++checks;\n  }\n  std::cout << \"ARDUINO_HOST_PASS rows=\" << checks << '\\n';\n}\n\n\n// FILE: projects/arduino/station.fixture.txt\n# t pressed raw quality expectedEnabled expectedValid expectedCommand expectedmV expectedPresses\nbegin 0\n0 0 800 1 0 0 0 0 0\n10 1 800 1 0 0 0 0 0\n20 0 800 1 0 0 0 0 0\n30 1 800 1 0 0 0 0 0\n79 1 800 1 0 0 0 0 0\n80 1 800 1 1 0 0 0 1\n100 1 800 1 1 1 1 3910 1\n101 1 800 0 1 0 0 3910 1\n150 1 800 1 1 0 0 3910 1\n200 1 800 1 1 1 1 3910 1\n201 1 1024 1 1 0 0 3910 1\n300 1 0 1 1 1 0 0 1\n400 1 1023 1 1 1 1 5000 1\n410 0 1023 1 1 1 1 5000 1\n460 0 1023 1 1 1 1 5000 1\n470 1 1023 1 1 1 1 5000 1\n520 1 1023 1 0 1 0 5000 2\n# Begin just before 32-bit rollover. True elapsed=100 at timestamp 84.\nbegin 4294967280\n4294967280 1 800 1 0 0 0 0 0\n33 1 800 1 0 0 0 0 0\n34 1 800 1 1 0 0 0 1\n83 1 800 1 1 0 0 0 1\n84 1 800 1 1 1 1 3910 1\n85 1 -1 1 1 0 0 3910 1\n184 1 800 1 1 1 1 3910 1\n",
    task:
        "Prédis et compare les cinq sorties pour les 24 lignes de fixture. Exige seuil inclus à 50/100 ms, coupure sur quality=false, reprise explicitée et comportement autour de 0xffffffff. Prépare le sketch complet et le pilote hôte; garde tout résultat non exécuté séparé des observations du modèle.",
    example:
        "// FILE: projects/arduino/Station/StationLogic.h\n#ifndef STATION_LOGIC_H\n#define STATION_LOGIC_H\n#include <stdint.h>\n\n// Fixed-width core shared by the Uno sketch and host fixture driver.\nclass StationLogic {\n public:\n  static constexpr uint32_t stabilityMs = 50u;\n  static constexpr uint32_t sampleMs = 100u;\n  bool enabled = false, command = false, valid = false;\n  uint16_t millivolts = 0;\n  uint32_t presses = 0;\n  uint32_t lastChange = 0, lastSample = 0;\n  bool lastRaw = false, stablePressed = false;\n\n  void begin(uint32_t now) {\n    enabled = command = valid = false;\n    millivolts = 0; presses = 0;\n    lastChange = lastSample = now;\n    lastRaw = stablePressed = false;\n  }\n\n  void update(uint32_t now, bool pressed, int rawAdc, bool quality) {\n    if (pressed != lastRaw) { lastRaw = pressed; lastChange = now; }\n    if (uint32_t(now - lastChange) >= stabilityMs && pressed != stablePressed) {\n      stablePressed = pressed;\n      if (stablePressed) { ++presses; enabled = !enabled; }\n    }\n    // Quality is checked each call, even between scheduled measurements.\n    if (!quality || rawAdc < 0 || rawAdc > 1023) {\n      valid = false;\n    } else if (uint32_t(now - lastSample) >= sampleMs) {\n      lastSample = now;\n      // Explicit endpoint calibration model; not the physical ADC step size.\n      millivolts = uint16_t(uint32_t(rawAdc) * 5000u / 1023u);\n      valid = true;\n    }\n    command = enabled && valid && millivolts >= 3000u;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/Station/Station.ino\n#include \"StationLogic.h\"\n\n// Pin plan for a future Uno R3 experiment; no hardware run in this delivery.\nconst int buttonPin = 2;    // INPUT_PULLUP: pressed connects to GND\nconst int qualityPin = 4;   // Independent validity input; HIGH means invalid\nStationLogic station;\nuint32_t lastReport = 0;\n\nvoid setup() {\n  pinMode(buttonPin, INPUT_PULLUP);\n  pinMode(qualityPin, INPUT_PULLUP);\n  pinMode(LED_BUILTIN, OUTPUT);\n  digitalWrite(LED_BUILTIN, LOW);\n  Serial.begin(9600);\n  const uint32_t now = uint32_t(millis());\n  station.begin(now);\n  lastReport = now;\n}\n\nvoid loop() {\n  const uint32_t now = uint32_t(millis());\n  const bool pressed = digitalRead(buttonPin) == LOW;\n  const bool quality = digitalRead(qualityPin) == LOW;\n  station.update(now, pressed, analogRead(A0), quality);\n  digitalWrite(LED_BUILTIN, station.command ? HIGH : LOW);\n  if (uint32_t(now - lastReport) >= 500u) {\n    lastReport = now;\n    Serial.print(\"enabled=\"); Serial.print(station.enabled);\n    Serial.print(\" valid=\"); Serial.print(station.valid);\n    Serial.print(\" mV=\"); Serial.print(station.millivolts);\n    Serial.print(\" command=\"); Serial.println(station.command);\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"Station/StationLogic.h\"\n#include <cstdint>\n#include <iostream>\n#include <sstream>\n#include <string>\n\n// stdin fixture: begin, or t pressed raw quality enabled valid command mV presses\nint main() {\n  static_assert(sizeof(uint32_t) == 4, \"Need exactly 32-bit time\");\n  StationLogic station;\n  std::string line;\n  unsigned lineNo = 0, checks = 0;\n  while (std::getline(std::cin, line)) {\n    ++lineNo;\n    if (line.empty() || line[0] == '#') continue;\n    std::istringstream input(line);\n    std::string marker;\n    input >> marker;\n    if (marker == \"begin\") {\n      uint64_t value;\n      if (!(input >> value) || value > UINT32_MAX) return 2;\n      station.begin(uint32_t(value));\n      continue;\n    }\n    uint64_t time;\n    std::istringstream parseTime(marker);\n    if (!(parseTime >> time) || time > UINT32_MAX) return 2;\n    int pressed, raw, quality, enabled, valid, command, mV;\n    uint32_t presses;\n    if (!(input >> pressed >> raw >> quality >> enabled >> valid >> command >> mV >> presses)) return 2;\n    station.update(uint32_t(time), pressed != 0, raw, quality != 0);\n    if (station.enabled != bool(enabled) || station.valid != bool(valid)\n        || station.command != bool(command) || station.millivolts != mV\n        || station.presses != presses) {\n      std::cerr << \"fixture mismatch line=\" << lineNo << '\\n';\n      return 1;\n    }\n    std::cout << \"TRACE \" << uint32_t(time) << ' ' << station.enabled << ' '\n              << station.valid << ' ' << station.command << ' '\n              << station.millivolts << ' ' << station.presses << '\\n';\n    ++checks;\n  }\n  std::cout << \"ARDUINO_HOST_PASS rows=\" << checks << '\\n';\n}\n\n\n// FILE: projects/arduino/station.fixture.txt\n# t pressed raw quality expectedEnabled expectedValid expectedCommand expectedmV expectedPresses\nbegin 0\n0 0 800 1 0 0 0 0 0\n10 1 800 1 0 0 0 0 0\n20 0 800 1 0 0 0 0 0\n30 1 800 1 0 0 0 0 0\n79 1 800 1 0 0 0 0 0\n80 1 800 1 1 0 0 0 1\n100 1 800 1 1 1 1 3910 1\n101 1 800 0 1 0 0 3910 1\n150 1 800 1 1 0 0 3910 1\n200 1 800 1 1 1 1 3910 1\n201 1 1024 1 1 0 0 3910 1\n300 1 0 1 1 1 0 0 1\n400 1 1023 1 1 1 1 5000 1\n410 0 1023 1 1 1 1 5000 1\n460 0 1023 1 1 1 1 5000 1\n470 1 1023 1 1 1 1 5000 1\n520 1 1023 1 0 1 0 5000 2\n# Begin just before 32-bit rollover. True elapsed=100 at timestamp 84.\nbegin 4294967280\n4294967280 1 800 1 0 0 0 0 0\n33 1 800 1 0 0 0 0 0\n34 1 800 1 1 0 0 0 1\n83 1 800 1 1 0 0 0 1\n84 1 800 1 1 1 1 3910 1\n85 1 -1 1 1 0 0 3910 1\n184 1 800 1 1 1 1 3910 1\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "arduino · Projet de référence local",
    objectives: [
      "Partager les mêmes temps 32 bits entre logique et modèle.",
      "Tester rebond, maintien et rollover sur des valeurs frontières.",
      "Couper sur qualité invalide puis définir explicitement la reprise.",
    ],
    sections: [
      LessonSection(
        "C++ local utile sans autre cours",
        "Une classe réunit champs et fonctions; StationLogic station construit une instance dont les champs persistent. station.update appelle une méthode; begin initialise explicitement l’état. public rend les éléments accessibles au banc. uint32_t et uint16_t indiquent des largeurs fixes; #include charge leur définition. static constexpr nomme une constante de classe. Les conditions if, bool, ! et && sont reprises dans ce cours. La conversion uint32_t(rawAdc) AVANT multiplication évite un calcul en int 16 bits sur AVR.",
        code: "",
      ),
      LessonSection(
        "Deux mémoires pour un bouton",
        "lastRaw garde la dernière lecture brute et stablePressed le dernier état accepté. Un changement brut redémarre lastChange. Après 50 ms stables, seul le passage accepté vers pressed incrémente et inverse enabled. L’état stable relâché n’ajoute rien, mais autorise le prochain front. Une impulsion trop courte est volontairement ignorée. presses est un compteur uint32 qui revient modulo sa capacité; il n’est pas présenté comme un compteur éternel.",
        code: "",
      ),
      LessonSection(
        "Qualité, conversion et reprise",
        "Si quality=false ou raw hors 0..1023, valid=false immédiatement. Le dernier millivolt reste pour diagnostic mais ne commande plus la sortie. Une nouvelle mesure valide à l’échéance de 100 ms rétablit valid et la sortie si enabled est resté vrai. Ce choix est une reprise automatique explicite, pas un dispositif de sécurité. D4 est une entrée de maquette pour quality; elle n’identifie pas universellement un capteur débranché.",
        code: "",
      ),
      LessonSection(
        "Les 24 observations attendues",
        "station.fixture.txt compare enabled,valid,command,millivolts,presses. Il couvre 49/50 ms, rebond, maintien, second appui, ADC 0/800/1023, -1/1024, invalidation à 101 après commande à 100 et reprise à 200, puis rollover. Lire le README pour commandes hôte; portable C++ déjà bloqué 4551 : aucune relance, compilation AVR/Uno non exécutée. Le modèle Python à masque 32 bits passe; il ne compile pas C++.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "A0 débranchée, brut=700 : capteur garanti présent ?",
        [
          "Oui, le nombre est plausible",
          "Non, une entrée flottante peut donner une valeur plausible",
          "Oui si Serial est actif",
        ],
        1,
        "La mesure numérique ne prouve pas l’origine du signal. quality doit venir d’un contrôle adapté.",
      ),
      QuizQuestion(
        "Qualité invalide à 101 ms, dernière commande active à 100 : attendu ?",
        [
          "Commande coupée au prochain update",
          "Attendre forcément la prochaine mesure",
          "Réinitialiser millis",
        ],
        0,
        "La qualité est consultée à chaque appel, séparément de la périodicité d’échantillonnage.",
      ),
    ],
    independentPractice:
        "Ajoute une durée de fraîcheur maximale distincte de la qualité. Teste capteur absent pendant mesure haute, puis retour valide avec enabled actif et inactif. Justifie la politique de reprise.",
    estimatedMinutes: 60,
    typeChecks:
        "Le carnet conserve une production, pas une note automatique. Le modèle Python est exécuté séparément; les programmes du langage cible restent non exécutés. Les mots-clés et un PASS de modèle ne prouvent pas une compilation cible.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Arduino C++",
    documentTopics: [
      "arduino-manual-ee03d451956da0fbff96",
      "arduino-manual-4f05e9ec071689af1e4b",
      "arduino-manual-b15a2318abaa283eb666",
      "arduino-manual-93f05f6d60094d07956e",
      "arduino-manual-d7fe2b37ae6578eab150",
      "arduino-manual-c173fb15f5d6b067f044",
      "arduino-manual-43b023544e0e406a4229",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "plc-hw-conveyor-scan-trace",
    title: "Convoyeur : annuler TON, reprendre et tracer les cycles",
    body:
        "La maquette logicielle a cinq entrées : Start, Stop, Quality, Arrival et Acknowledge. Les sorties observent moteur virtuel, défaut, état, lots et temps du TON. États : 0 repos,10 mouvement,20 arrivée reconnue pendant un passage,99 défaut. Start ne démarre que sur un nouveau front avec Arrival bas. En mouvement, Arrival compte un lot et arrête; s’il est absent pendant les deux secondes du TON, la séquence entre en défaut. Arrivée gagne si elle est observée avec l’échéance au même scan.\n\nStop prend priorité sur les autres transitions et revient au repos. Un Start maintenu ne redémarre pas automatiquement après Stop : l’instance R_TRIG a déjà consommé la montée. Quality faux coupe la commande et produit un défaut. La reprise exige un nouveau front d’acquittement, qualité vraie, Start bas et Arrival bas. Lots sature à 65535 selon une politique explicite de cette maquette.\n\nLe programme appelle R_TRIG et TON chaque cycle avant de prendre les transitions. Le TON voit l’état de début de scan; après le départ, son premier IN vrai apparaît donc au scan suivant. Stop ou perte de qualité force IN faux immédiatement. Le programme stocke après appel 256 observations finies; la trace ne dépend pas du rythme de rafraîchissement de la table de surveillance. CODESYS absent ici : la fixture à millisecondes injectées est un modèle Python, pas un chronogramme natif.",
    question: "Stop tombe mais Start est resté haut; redémarrage immédiat ?",
    answers: [
      "Oui, niveau haut équivaut à front à chaque scan",
      "Non, il faut Start bas puis nouvelle montée",
      "Le TON génère un nouveau Start",
    ],
    correct: 1,
    explanation:
        "R_TRIG mémorise le niveau précédent même pendant Stop et doit voir une nouvelle montée.",
    starter:
        "// Écrire la production depuis le README puis comparer au programme complet de référence.",
    solution:
        "// FILE: projects/plc/FB_Conveyor.st\nFUNCTION_BLOCK FB_Conveyor\nVAR_INPUT\n    Start : BOOL;\n    Stop : BOOL;\n    Quality : BOOL;\n    Arrival : BOOL;\n    Acknowledge : BOOL;\nEND_VAR\nVAR_OUTPUT\n    Motor : BOOL;\n    Fault : BOOL;\n    State : INT := 0; (* 0 idle, 10 moving, 20 done, 99 fault *)\n    Lots : UDINT := 0;\n    Elapsed : TIME;\nEND_VAR\nVAR\n    StartEdge : R_TRIG;\n    AckEdge : R_TRIG;\n    Travel : TON;\nEND_VAR\n\n(* All three stateful blocks are called on EVERY scan, before transitions. *)\nStartEdge(CLK := Start);\nAckEdge(CLK := Acknowledge);\nTravel(IN := (State = 10) AND NOT Stop AND Quality, PT := T#2s);\nElapsed := Travel.ET;\n\nIF Stop THEN\n    State := 0;\nELSIF NOT Quality THEN\n    State := 99;\nELSE\n    CASE State OF\n        0:\n            IF StartEdge.Q THEN\n                IF Arrival THEN State := 99;\n                ELSE State := 10;\n                END_IF;\n            END_IF;\n        10:\n            (* Arrival wins if arrival and timeout are observed in one scan. *)\n            IF Arrival THEN\n                IF Lots < 65535 THEN Lots := Lots + 1; END_IF;\n                State := 20;\n            ELSIF Travel.Q THEN State := 99;\n            END_IF;\n        20:\n            State := 0;\n        99:\n            IF AckEdge.Q AND NOT Start AND NOT Arrival THEN State := 0; END_IF;\n        ELSE\n            State := 99;\n    END_CASE;\nEND_IF;\nMotor := (State = 10) AND Quality AND NOT Stop;\nFault := State = 99;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_PRG.st\nPROGRAM PLC_PRG\nVAR\n    Start : BOOL := FALSE;\n    Stop : BOOL := FALSE;\n    Quality : BOOL := TRUE;\n    Arrival : BOOL := FALSE;\n    Acknowledge : BOOL := FALSE;\n    Conveyor : FB_Conveyor;\n    (* Freeze a bounded per-scan history; no overflow or circular overwrite. *)\n    Index : INT := 0;\n    TraceState : ARRAY[0..255] OF INT;\n    TraceMotor : ARRAY[0..255] OF BOOL;\n    TraceFault : ARRAY[0..255] OF BOOL;\n    TraceLots : ARRAY[0..255] OF UDINT;\n    TraceElapsed : ARRAY[0..255] OF TIME;\n    TraceStart : ARRAY[0..255] OF BOOL;\n    TraceStop : ARRAY[0..255] OF BOOL;\n    TraceQuality : ARRAY[0..255] OF BOOL;\n    TraceArrival : ARRAY[0..255] OF BOOL;\n    TraceAcknowledge : ARRAY[0..255] OF BOOL;\nEND_VAR\n\nConveyor(Start := Start, Stop := Stop, Quality := Quality,\n         Arrival := Arrival, Acknowledge := Acknowledge);\nIF Index < 256 THEN\n    TraceState[Index] := Conveyor.State;\n    TraceMotor[Index] := Conveyor.Motor;\n    TraceFault[Index] := Conveyor.Fault;\n    TraceLots[Index] := Conveyor.Lots;\n    TraceElapsed[Index] := Conveyor.Elapsed;\n    TraceStart[Index] := Start;\n    TraceStop[Index] := Stop;\n    TraceQuality[Index] := Quality;\n    TraceArrival[Index] := Arrival;\n    TraceAcknowledge[Index] := Acknowledge;\n    Index := Index + 1;\nEND_IF;\nEND_PROGRAM\n\n\n// FILE: projects/plc/scan.fixture.csv\n# reset starts a fresh instance. t is model milliseconds, not a CODESYS timer injection.\nreset\n# t,start,stop,quality,arrival,ack,state,motor,fault,lots,elapsed\n0,0,0,1,0,0,0,0,0,0,0\n10,1,0,1,0,0,10,1,0,0,0\n20,1,0,1,0,0,10,1,0,0,0\n2019,1,0,1,0,0,10,1,0,0,1999\n2019,1,1,1,0,0,0,0,0,0,0\n2020,1,0,1,0,0,0,0,0,0,0\n2030,0,0,1,0,0,0,0,0,0,0\n2040,1,0,1,0,0,10,1,0,0,0\n2050,0,0,1,0,0,10,1,0,0,0\n4049,0,0,1,0,0,10,1,0,0,1999\n4050,0,0,1,0,0,99,0,1,0,2000\n4060,0,0,1,0,1,0,0,0,0,0\n4070,1,0,1,0,0,10,1,0,0,0\n4080,0,0,1,0,0,10,1,0,0,0\n4090,0,0,1,1,0,20,0,0,1,10\n4100,0,0,1,1,0,0,0,0,1,0\n4110,1,0,1,1,0,99,0,1,1,0\n4120,0,0,1,1,1,99,0,1,1,0\n4130,0,0,1,0,0,99,0,1,1,0\n4140,0,0,1,0,1,0,0,0,1,0\n4150,1,0,1,0,0,10,1,0,1,0\n4160,0,0,0,0,0,99,0,1,1,0\n4170,0,0,1,0,0,99,0,1,1,0\n4180,0,0,1,0,1,0,0,0,1,0\nreset\n0,0,0,1,0,0,0,0,0,0,0\n10,1,1,1,0,0,0,0,0,0,0\n20,1,0,1,0,0,0,0,0,0,0\n30,0,0,1,0,0,0,0,0,0,0\n40,1,0,1,0,0,10,1,0,0,0\n50,0,0,1,0,0,10,1,0,0,0\n2050,0,0,1,1,0,20,0,0,1,2000\n",
    task:
        "Trace une ligne par scan avant de lire la solution. Annule à PT-1, vérifie ET=0, garde Start haut à la levée de Stop puis crée un nouveau front, attends un nouveau délai entier. Teste perte/reprise qualité, acquittement insuffisant et arrivée à PT. Compare état,moteur,défaut,lots,ET à la fixture.",
    example:
        "// FILE: projects/plc/FB_Conveyor.st\nFUNCTION_BLOCK FB_Conveyor\nVAR_INPUT\n    Start : BOOL;\n    Stop : BOOL;\n    Quality : BOOL;\n    Arrival : BOOL;\n    Acknowledge : BOOL;\nEND_VAR\nVAR_OUTPUT\n    Motor : BOOL;\n    Fault : BOOL;\n    State : INT := 0; (* 0 idle, 10 moving, 20 done, 99 fault *)\n    Lots : UDINT := 0;\n    Elapsed : TIME;\nEND_VAR\nVAR\n    StartEdge : R_TRIG;\n    AckEdge : R_TRIG;\n    Travel : TON;\nEND_VAR\n\n(* All three stateful blocks are called on EVERY scan, before transitions. *)\nStartEdge(CLK := Start);\nAckEdge(CLK := Acknowledge);\nTravel(IN := (State = 10) AND NOT Stop AND Quality, PT := T#2s);\nElapsed := Travel.ET;\n\nIF Stop THEN\n    State := 0;\nELSIF NOT Quality THEN\n    State := 99;\nELSE\n    CASE State OF\n        0:\n            IF StartEdge.Q THEN\n                IF Arrival THEN State := 99;\n                ELSE State := 10;\n                END_IF;\n            END_IF;\n        10:\n            (* Arrival wins if arrival and timeout are observed in one scan. *)\n            IF Arrival THEN\n                IF Lots < 65535 THEN Lots := Lots + 1; END_IF;\n                State := 20;\n            ELSIF Travel.Q THEN State := 99;\n            END_IF;\n        20:\n            State := 0;\n        99:\n            IF AckEdge.Q AND NOT Start AND NOT Arrival THEN State := 0; END_IF;\n        ELSE\n            State := 99;\n    END_CASE;\nEND_IF;\nMotor := (State = 10) AND Quality AND NOT Stop;\nFault := State = 99;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_PRG.st\nPROGRAM PLC_PRG\nVAR\n    Start : BOOL := FALSE;\n    Stop : BOOL := FALSE;\n    Quality : BOOL := TRUE;\n    Arrival : BOOL := FALSE;\n    Acknowledge : BOOL := FALSE;\n    Conveyor : FB_Conveyor;\n    (* Freeze a bounded per-scan history; no overflow or circular overwrite. *)\n    Index : INT := 0;\n    TraceState : ARRAY[0..255] OF INT;\n    TraceMotor : ARRAY[0..255] OF BOOL;\n    TraceFault : ARRAY[0..255] OF BOOL;\n    TraceLots : ARRAY[0..255] OF UDINT;\n    TraceElapsed : ARRAY[0..255] OF TIME;\n    TraceStart : ARRAY[0..255] OF BOOL;\n    TraceStop : ARRAY[0..255] OF BOOL;\n    TraceQuality : ARRAY[0..255] OF BOOL;\n    TraceArrival : ARRAY[0..255] OF BOOL;\n    TraceAcknowledge : ARRAY[0..255] OF BOOL;\nEND_VAR\n\nConveyor(Start := Start, Stop := Stop, Quality := Quality,\n         Arrival := Arrival, Acknowledge := Acknowledge);\nIF Index < 256 THEN\n    TraceState[Index] := Conveyor.State;\n    TraceMotor[Index] := Conveyor.Motor;\n    TraceFault[Index] := Conveyor.Fault;\n    TraceLots[Index] := Conveyor.Lots;\n    TraceElapsed[Index] := Conveyor.Elapsed;\n    TraceStart[Index] := Start;\n    TraceStop[Index] := Stop;\n    TraceQuality[Index] := Quality;\n    TraceArrival[Index] := Arrival;\n    TraceAcknowledge[Index] := Acknowledge;\n    Index := Index + 1;\nEND_IF;\nEND_PROGRAM\n\n\n// FILE: projects/plc/scan.fixture.csv\n# reset starts a fresh instance. t is model milliseconds, not a CODESYS timer injection.\nreset\n# t,start,stop,quality,arrival,ack,state,motor,fault,lots,elapsed\n0,0,0,1,0,0,0,0,0,0,0\n10,1,0,1,0,0,10,1,0,0,0\n20,1,0,1,0,0,10,1,0,0,0\n2019,1,0,1,0,0,10,1,0,0,1999\n2019,1,1,1,0,0,0,0,0,0,0\n2020,1,0,1,0,0,0,0,0,0,0\n2030,0,0,1,0,0,0,0,0,0,0\n2040,1,0,1,0,0,10,1,0,0,0\n2050,0,0,1,0,0,10,1,0,0,0\n4049,0,0,1,0,0,10,1,0,0,1999\n4050,0,0,1,0,0,99,0,1,0,2000\n4060,0,0,1,0,1,0,0,0,0,0\n4070,1,0,1,0,0,10,1,0,0,0\n4080,0,0,1,0,0,10,1,0,0,0\n4090,0,0,1,1,0,20,0,0,1,10\n4100,0,0,1,1,0,0,0,0,1,0\n4110,1,0,1,1,0,99,0,1,1,0\n4120,0,0,1,1,1,99,0,1,1,0\n4130,0,0,1,0,0,99,0,1,1,0\n4140,0,0,1,0,1,0,0,0,1,0\n4150,1,0,1,0,0,10,1,0,1,0\n4160,0,0,0,0,0,99,0,1,1,0\n4170,0,0,1,0,0,99,0,1,1,0\n4180,0,0,1,0,1,0,0,0,1,0\nreset\n0,0,0,1,0,0,0,0,0,0,0\n10,1,1,1,0,0,0,0,0,0,0\n20,1,0,1,0,0,0,0,0,0,0\n30,0,0,1,0,0,0,0,0,0,0\n40,1,0,1,0,0,10,1,0,0,0\n50,0,0,1,0,0,10,1,0,0,0\n2050,0,0,1,1,0,20,0,0,1,2000\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "plc · Projet de référence local",
    objectives: [
      "Relier mémoire d’instance, ordre des instructions et scans.",
      "Vérifier annulation PT-1, ET remis à zéro et délai complet de reprise.",
      "Conserver une trace bornée avec entrées et état observable.",
    ],
    sections: [
      LessonSection(
        "ST local avant l’utilisation",
        "BOOL signifie vrai/faux, INT code l’état, UDINT conserve le comptage et TIME une durée. := affecte, = compare, AND/NOT combinent les conditions. FUNCTION_BLOCK définit un bloc avec une mémoire par instance; VAR_INPUT, VAR_OUTPUT et VAR fixent ses champs. CASE choisit une seule branche d’après l’état à ce moment du scan. ARRAY[0..255] OF TIME contient 256 durées. Index est borné avant écriture. Ces notions ST sont expliquées ici sans prérequis C.",
        code: "",
      ),
      LessonSection(
        "Appeler les trois instances chaque scan",
        "StartEdge et AckEdge observent même les fronts pendant Stop ou défaut; une marche haute sous arrêt est donc consommée et ne relance pas au relâchement. Travel(IN:=(State=10) AND NOT Stop AND Quality) est appelé toujours; IN faux réinitialise ET/Q. Le scan ayant observé l’échéance conserve encore ET=PT; l’appel suivant dans State=99 remet IN faux. L’arrivée prioritaire est une règle du projet.",
        code: "",
      ),
      LessonSection(
        "Trace finie et horloge maîtrisée",
        "PLC_PRG garde State,Motor,Fault,Lots,Elapsed et toutes les entrées dont Acknowledge dans des tableaux puis arrête Index à 256. À 10 ms nominales, cela couvre 2,56 s nominales : un scénario par trace, instance réinitialisée et copie précédente conservée. Index est un numéro de scan, ET une durée du TON, jamais une horloge globale. Une capture Trace CODESYS distincte déclenchée par la même task, avec timestamps exportés, unité et origine, est requise pour interpréter la quantification; elle est absente ici. PT-1 exact demande une horloge contrôlée que la table de surveillance ne fournit pas.",
        code: "",
      ),
      LessonSection(
        "Essais reproductibles et limites",
        "scan.fixture.csv impose 31 appels du modèle : interruption à 1999 ms, zéro à la chute, nouveau front et délai entier, arrivée, entrée déjà haute, qualité, acquittement insuffisant et Stop+Start. Deux lignes peuvent partager l’horodatage dans le modèle; cela ne promet pas deux scans CODESYS en zéro ms. Compiler POU et task selon README quand le runtime sera disponible. Aucun automate, bus ou matériel, aucune fonction de sécurité certifiée.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "TON avec IN faux doit faire quoi ?",
        [
          "Garder le délai précédent pour toute reprise",
          "Remettre le compteur de délai à zéro",
          "Incrémenter Lots",
        ],
        1,
        "Le contrat TON réinitialise son délai à la chute de IN; une nouvelle demande demande le délai complet.",
      ),
      QuizQuestion(
        "Pourquoi une trace au lieu de lire Q dans la table UI ?",
        [
          "Le rafraîchissement UI peut manquer une impulsion d’un scan",
          "La trace transforme la simulation en validation physique",
          "Q est toujours vrai",
        ],
        0,
        "Une trace par scan peut retenir l’événement; la table libre ne garantit pas que l’impulsion d’un seul cycle soit vue.",
      ),
    ],
    independentPractice:
        "Ajouter une seconde instance et contrôler que ses fronts, état et timer restent indépendants. Puis tester Lots=65535, arrêt simultané, arrivée déjà haute et défaut acquitté avec Start haut.",
    estimatedMinutes: 65,
    typeChecks:
        "Le carnet conserve une production, pas une note automatique. Le modèle Python est exécuté séparément; les programmes du langage cible restent non exécutés. Les mots-clés et un PASS de modèle ne prouvent pas une compilation cible.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Structured Text",
    documentTopics: ["plc-manual-259af49459517e65a87c"],
    supplementaryPractice: false,
  ),
];
