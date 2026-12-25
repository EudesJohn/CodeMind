part of '../catalog.dart';

// Original V3 author: ses_da6329b9cffemUFP6Z1gCb4524.
// Adoption corrections: ses_d9c60bf6dffe8eQjD1IG71a6v2, 2026-12-11.
// Historical staging is preserved; programs and their evidence are unchanged.
const hardwareV3Lessons = <Lesson>[
  Lesson(
    id: "verilog-hw-datapath-pipeline",
    title: "Largeurs, mux complet et pipeline vérifié",
    body:
        "Sur quatre bits non signés, a et b peuvent chacun valoir de 0 à 15. Leur somme peut atteindre 30. Il lui faut donc cinq bits. Préfixe les deux opérandes par un zéro avant l’addition, par exemple avec {1'b0,a}. Une fois le résultat tronqué, élargir sa destination ne récupère plus la retenue. En complément à deux signé, les mêmes quatre bits prennent un autre sens. Ainsi, 1000 représente −8 et 1111 représente −1.\n\nUn multiplexeur choisit entre la somme et zéro. Dans always @*, on affecte d’abord zéro à chosen, puis on remplace cette valeur par la somme si la sélection est active. Chaque chemin définit ainsi une sortie. La version défectueuse omet le zéro par défaut. Après une sortie de 7, elle mémorise 7 même quand la sélection devient fausse. Ce stockage involontaire s’appelle un verrou, ou latch.\n\nLe pipeline comprend deux étages. Au front montant, q1 capture chosen et q2 reçoit l’ancienne valeur de q1. Les bits valid suivent les données et indiquent les résultats à utiliser. Le reset invalide les deux étages. Le banc examine les 16 × 16 sommes avec les deux états de sélection, puis interrompt la série de valeurs valides et remet le circuit à zéro en cours de traitement.",
    question:
        "Quel résultat donne 15 + 15 si chaque opérande non signé est étendu à cinq bits avant l’addition ?",
    answers: [
      "14 avec retenue perdue",
      "30 sur cinq bits",
      "-2 obligatoirement",
    ],
    correct: 1,
    explanation: "Étendre les opérandes à cinq bits conserve la retenue.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/verilog/datapath.sv\n`timescale 1ns/1ps\nmodule datapath(\n input wire clk, reset, valid_in, select_sum,\n input wire [3:0] a,b,\n output wire [4:0] sum,\n output wire signed_less,\n output wire [3:0] shifted,\n output reg [4:0] chosen,\n output reg [4:0] q1,q2,\n output reg valid1,valid2\n);\n assign sum={1'b0,a}+{1'b0,b};\n assign signed_less=\$signed(a)<\$signed(b);\n assign shifted=a<<1; // four-bit destination intentionally discards the high bit\n always @* begin\n   chosen=5'd0;\n   if (select_sum) chosen=sum;\n end\n always @(posedge clk) begin\n   if (reset) begin\n     q1<=0; q2<=0; valid1<=0; valid2<=0;\n   end else begin\n     q1<=chosen; q2<=q1;\n     valid1<=valid_in; valid2<=valid1;\n   end\n end\nendmodule\n\n// Deliberately faulty, only for a regression counterexample in the testbench.\nmodule latch_mutant(input wire select_sum,input wire [4:0] sum,output reg [4:0] chosen);\n always @* if (select_sum) chosen=sum;\nendmodule\n\n// Behavioral two-register level sampler. Not a bus CDC or a physical MTBF proof.\nmodule level_sampler(input wire clk,reset,asynchronous_level,output reg synchronized_level);\n reg first;\n always @(posedge clk) begin\n   if(reset) begin first<=0;synchronized_level<=0; end\n   else begin first<=asynchronous_level;synchronized_level<=first;end\n end\nendmodule\n\n\n// FILE: projects/verilog/datapath_tb.sv\n`timescale 1ns/1ps\nmodule datapath_tb;\n reg clk=0,reset=1,valid_in=0,select_sum=0,asynchronous_level=0;\n reg [3:0] a=0,b=0;\n wire [4:0] sum,chosen,q1,q2,broken;\n wire signed_less,valid1,valid2,synchronized_level;\n wire [3:0] shifted;\n datapath dut(.*);\n latch_mutant mutant(select_sum,sum,broken);\n level_sampler sampler(clk,reset,asynchronous_level,synchronized_level);\n always #5 clk=~clk;\n integer x,y,mode,checks=0,sa,sb;\n reg [4:0] old1=0,old2=0;\n reg oldv1=0,oldv2=0;\n task pipeline_step(input reg rst,input reg v,input reg [3:0] value);\n begin\n   @(negedge clk);reset=rst;valid_in=v;a=value;b=1;select_sum=1;\n   if(rst) begin old1=0;old2=0;oldv1=0;oldv2=0;end\n   else begin old2=old1;old1={1'b0,value}+5'd1;oldv2=oldv1;oldv1=v;end\n   @(posedge clk);#1;\n   if(q1!==old1||q2!==old2||valid1!==oldv1||valid2!==oldv2)\n     \$fatal(1,\"pipeline q1=%d q2=%d v=%b%b\",q1,q2,valid1,valid2);\n end endtask\n initial begin\n   for(x=0;x<16;x=x+1) for(y=0;y<16;y=y+1) for(mode=0;mode<2;mode=mode+1) begin\n     a=x[3:0];b=y[3:0];select_sum=mode[0];#1;\n     sa=x<8?x:x-16;sb=y<8?y:y-16;\n     if(sum!==x+y||signed_less!==(sa<sb)||chosen!==(mode?x+y:0)||shifted!==((x<<1)&15))\n       \$fatal(1,\"combinational a=%d b=%d mode=%d\",x,y,mode);\n     checks=checks+1;\n   end\n   a=3;b=4;select_sum=1;#1;\n   select_sum=0;#1;\n   if(chosen!==0||broken!==7) \$fatal(1,\"latch counterexample missing\");\n   pipeline_step(1,0,0);pipeline_step(0,1,2);pipeline_step(0,0,7);\n   pipeline_step(0,1,15);pipeline_step(1,1,15);pipeline_step(0,0,0);\n   // A stable level requires two destination edges in this event model.\n   @(negedge clk);reset=0;asynchronous_level=1;\n   @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"level too early\");\n   @(posedge clk);#1;if(synchronized_level!==1)\$fatal(1,\"level lost\");\n   @(negedge clk);asynchronous_level=0;\n   repeat(2) @(posedge clk);#1;\n   @(negedge clk);#1;asynchronous_level=1;#1;asynchronous_level=0;\n   repeat(3) begin @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"short pulse captured unexpectedly\");end\n   \$display(\"DATAPATH_EXPECTED_PASS combinations=%0d latch_mutant_rejected=1\",checks);\$finish;\n end\n initial begin #20000;\$fatal(1,\"watchdog\");end\nendmodule\n",
    task:
        "Écris le circuit et son banc. Teste 0 + 0 et 15 + 15, puis compare les motifs 1000 et 0111 en signé et en non signé. Désactive la sélection après une somme de 7. Insère un cycle avec valid à zéro et un reset pendant un transfert. Relève chosen, q1, q2 et les bits de validité à chaque front.",
    example:
        "// FILE: projects/verilog/datapath.sv\n`timescale 1ns/1ps\nmodule datapath(\n input wire clk, reset, valid_in, select_sum,\n input wire [3:0] a,b,\n output wire [4:0] sum,\n output wire signed_less,\n output wire [3:0] shifted,\n output reg [4:0] chosen,\n output reg [4:0] q1,q2,\n output reg valid1,valid2\n);\n assign sum={1'b0,a}+{1'b0,b};\n assign signed_less=\$signed(a)<\$signed(b);\n assign shifted=a<<1; // four-bit destination intentionally discards the high bit\n always @* begin\n   chosen=5'd0;\n   if (select_sum) chosen=sum;\n end\n always @(posedge clk) begin\n   if (reset) begin\n     q1<=0; q2<=0; valid1<=0; valid2<=0;\n   end else begin\n     q1<=chosen; q2<=q1;\n     valid1<=valid_in; valid2<=valid1;\n   end\n end\nendmodule\n\n// Deliberately faulty, only for a regression counterexample in the testbench.\nmodule latch_mutant(input wire select_sum,input wire [4:0] sum,output reg [4:0] chosen);\n always @* if (select_sum) chosen=sum;\nendmodule\n\n// Behavioral two-register level sampler. Not a bus CDC or a physical MTBF proof.\nmodule level_sampler(input wire clk,reset,asynchronous_level,output reg synchronized_level);\n reg first;\n always @(posedge clk) begin\n   if(reset) begin first<=0;synchronized_level<=0; end\n   else begin first<=asynchronous_level;synchronized_level<=first;end\n end\nendmodule\n\n\n// FILE: projects/verilog/datapath_tb.sv\n`timescale 1ns/1ps\nmodule datapath_tb;\n reg clk=0,reset=1,valid_in=0,select_sum=0,asynchronous_level=0;\n reg [3:0] a=0,b=0;\n wire [4:0] sum,chosen,q1,q2,broken;\n wire signed_less,valid1,valid2,synchronized_level;\n wire [3:0] shifted;\n datapath dut(.*);\n latch_mutant mutant(select_sum,sum,broken);\n level_sampler sampler(clk,reset,asynchronous_level,synchronized_level);\n always #5 clk=~clk;\n integer x,y,mode,checks=0,sa,sb;\n reg [4:0] old1=0,old2=0;\n reg oldv1=0,oldv2=0;\n task pipeline_step(input reg rst,input reg v,input reg [3:0] value);\n begin\n   @(negedge clk);reset=rst;valid_in=v;a=value;b=1;select_sum=1;\n   if(rst) begin old1=0;old2=0;oldv1=0;oldv2=0;end\n   else begin old2=old1;old1={1'b0,value}+5'd1;oldv2=oldv1;oldv1=v;end\n   @(posedge clk);#1;\n   if(q1!==old1||q2!==old2||valid1!==oldv1||valid2!==oldv2)\n     \$fatal(1,\"pipeline q1=%d q2=%d v=%b%b\",q1,q2,valid1,valid2);\n end endtask\n initial begin\n   for(x=0;x<16;x=x+1) for(y=0;y<16;y=y+1) for(mode=0;mode<2;mode=mode+1) begin\n     a=x[3:0];b=y[3:0];select_sum=mode[0];#1;\n     sa=x<8?x:x-16;sb=y<8?y:y-16;\n     if(sum!==x+y||signed_less!==(sa<sb)||chosen!==(mode?x+y:0)||shifted!==((x<<1)&15))\n       \$fatal(1,\"combinational a=%d b=%d mode=%d\",x,y,mode);\n     checks=checks+1;\n   end\n   a=3;b=4;select_sum=1;#1;\n   select_sum=0;#1;\n   if(chosen!==0||broken!==7) \$fatal(1,\"latch counterexample missing\");\n   pipeline_step(1,0,0);pipeline_step(0,1,2);pipeline_step(0,0,7);\n   pipeline_step(0,1,15);pipeline_step(1,1,15);pipeline_step(0,0,0);\n   // A stable level requires two destination edges in this event model.\n   @(negedge clk);reset=0;asynchronous_level=1;\n   @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"level too early\");\n   @(posedge clk);#1;if(synchronized_level!==1)\$fatal(1,\"level lost\");\n   @(negedge clk);asynchronous_level=0;\n   repeat(2) @(posedge clk);#1;\n   @(negedge clk);#1;asynchronous_level=1;#1;asynchronous_level=0;\n   repeat(3) begin @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"short pulse captured unexpectedly\");end\n   \$display(\"DATAPATH_EXPECTED_PASS combinations=%0d latch_mutant_rejected=1\",checks);\$finish;\n end\n initial begin #20000;\$fatal(1,\"watchdog\");end\nendmodule\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "verilog · Laboratoire de référence et diagnostic",
    objectives: [
      "Quel résultat exact pour deux opérandes4bits non signées15+15 avec extension préalable ?",
      "Après sélection vraie donnant7 puis sélection fausse, que doit faire le mux complet ?",
      "q1<=d;q2<=q1 : q2 lit quoi au même front ?",
    ],
    sections: [
      LessonSection(
        "Syntaxe reprise avant le circuit",
        "input/output décrivent les ports. Un vecteur [3:0] contient quatre positions; [4:0] cinq. La concaténation {1'b0,a} préfixe un zéro. \$signed réinterprète le motif, sans le convertir en une autre taille. always @* recalcule un bloc combinatoire quand ses entrées changent; = écrit dans ce bloc. always @(posedge clk) observe le front montant; <= diffère la mise à jour, donc q2 lit l’ancien q1. Un bit valid dit si le payload est à interpréter; une donnée invalide peut avoir un nombre défini sans porter un transfert.",
        code: "",
      ),
      LessonSection(
        "Cas limites et contre-exemple",
        "Avec \$signed, le test 1000 < 0111 représente −8 < 7. En non signé, il représente 8 < 7 et devient faux. Compare ensuite les sorties des deux multiplexeurs. Après une somme de 7 et la désactivation de la sélection, chosen doit revenir à zéro. Le circuit volontairement incomplet latch_mutant garde 7. Le banc doit repérer cet écart.",
        code: "",
      ),
      LessonSection(
        "Pipeline et procédure",
        "Compile datapath.sv et datapath_tb.sv ensemble selon le README. Le banc change les entrées au front descendant puis observe les registres une unité de temps après le front montant. Avec b = 1, compare ta trace aux valeurs obtenues avec Icarus Verilog 13.0. Les 512 combinaisons ont été contrôlées et la simulation a terminé à 646 ns. Vérifie aussi que valid2 prend la valeur précédente de valid1.",
        code:
            'Temps (ns)   a    q1   q2\n536          2     3    0\n546          7     8    3\n556         15    16    8',
      ),
      LessonSection(
        "Suivre une donnée et son bit de validité",
        "Dans une copie de v3/projects/verilog/datapath_tb.sv du ZIP, insère cet affichage dans la tâche pipeline_step, entre le délai #1 de la ligne 20 et la comparaison de la ligne 21. Recompile avec datapath.sv. Lis les deux bits affichés sous le nom valid dans l’ordre valid1, valid2. À 546 ns, q1 vaut 8, q2 vaut 3 et la trace indique 01. Seul le 3 du second étage est valide. À 556 ns, le 8 arrive dans q2 avec valid2 à 0. Le circuit qui lit la sortie doit donc ignorer cette valeur.",
        code:
            "   \$display(\"PIPE ns=%0d q1=%0d q2=%0d valid=%b%b\",\n            \$time, q1, q2, valid1, valid2);",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "La somme vaut 7. Que produit le multiplexeur complet après désactivation de la sélection ?",
        ["0", "7", "La dernière valeur enregistrée dans q2"],
        0,
        "L’affectation par défaut remet chosen à zéro. Une sortie qui reste à 7 indique ici un verrou involontaire.",
      ),
      QuizQuestion(
        "Avec les affectations non bloquantes q1 <= d et q2 <= q1, que reçoit q2 au front montant ?",
        [
          "Le nouveau d de ce front",
          "Toujours la valeur zéro",
          "La valeur de q1 avant la mise à jour",
        ],
        2,
        "Les deux expressions sont évaluées avant la mise à jour des registres. Quand q1 passe de 3 à 8, q2 reçoit 3.",
      ),
    ],
    independentPractice:
        "Dans une copie du circuit, place l’affectation bloquante q2 = q1 en tête du bloc de mise à jour. Rejoue le banc. Essaie ensuite q1 = chosen suivi de q2 = q1, toutes deux bloquantes. Dans quel ordre q2 reçoit-il la donnée du même front ? Conserve le premier écart et rétablis les affectations non bloquantes.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Verilog",
    documentTopics: [
      "iverilog-manual-6a1d41e2072d7a60f78e",
      "iverilog-manual-0c677dbe9f90635ca46c",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "verilog-hw-cdc-timing-evidence",
    title: "Niveau asynchrone, chronogramme et dossier temporel",
    body:
        "Le circuit à deux registres échantillonne une entrée avec l’horloge de destination. Si le niveau reste stable, la sortie le reproduit au deuxième front. Une impulsion commencée et terminée entre deux fronts peut rester invisible. Le simulateur comportemental reproduit cette suite logique. Les tensions réelles d’une bascule et sa métastabilité demandent une étude physique.\n\nPour transmettre chaque événement, une solution consiste à maintenir la requête jusqu’à son acquittement et à définir ce que fait la source pendant l’attente. Pour un mot de plusieurs bits, il faut également garder les données cohérentes jusqu’à leur acceptation. Si les bits d’un compteur sont synchronisés séparément, le mot obtenu peut combiner des valeurs prises à des instants différents.\n\nLa marge temporelle, ou slack, est le temps requis moins le temps d’arrivée. Dans cet exercice, une période de 10 ns, un temps de préparation de 0,8 ns et une incertitude de 0,5 ns laissent 8,7 ns au chemin. Une arrivée à 8,2 ns donne une marge de +0,5 ns. À 8,7 ns, elle devient nulle. À 9,2 ns, elle vaut −0,5 ns. Ces valeurs servent à apprendre le calcul. Pour conclure sur une carte, il faut les contraintes et le rapport temporel de la cible.",
    question: "Le sampler comportemental prouve-t-il le MTBF ?",
    answers: [
      "Oui, par le nombre de #délais",
      "Non, il ne modélise pas les mécanismes analogiques",
      "Oui si aucun x apparaît",
    ],
    correct: 1,
    explanation:
        "Les probabilités physiques et contraintes de placement ont d’autres sources et vérifications.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/verilog/datapath.sv\n`timescale 1ns/1ps\nmodule datapath(\n input wire clk, reset, valid_in, select_sum,\n input wire [3:0] a,b,\n output wire [4:0] sum,\n output wire signed_less,\n output wire [3:0] shifted,\n output reg [4:0] chosen,\n output reg [4:0] q1,q2,\n output reg valid1,valid2\n);\n assign sum={1'b0,a}+{1'b0,b};\n assign signed_less=\$signed(a)<\$signed(b);\n assign shifted=a<<1; // four-bit destination intentionally discards the high bit\n always @* begin\n   chosen=5'd0;\n   if (select_sum) chosen=sum;\n end\n always @(posedge clk) begin\n   if (reset) begin\n     q1<=0; q2<=0; valid1<=0; valid2<=0;\n   end else begin\n     q1<=chosen; q2<=q1;\n     valid1<=valid_in; valid2<=valid1;\n   end\n end\nendmodule\n\n// Deliberately faulty, only for a regression counterexample in the testbench.\nmodule latch_mutant(input wire select_sum,input wire [4:0] sum,output reg [4:0] chosen);\n always @* if (select_sum) chosen=sum;\nendmodule\n\n// Behavioral two-register level sampler. Not a bus CDC or a physical MTBF proof.\nmodule level_sampler(input wire clk,reset,asynchronous_level,output reg synchronized_level);\n reg first;\n always @(posedge clk) begin\n   if(reset) begin first<=0;synchronized_level<=0; end\n   else begin first<=asynchronous_level;synchronized_level<=first;end\n end\nendmodule\n\n\n// FILE: projects/verilog/datapath_tb.sv\n`timescale 1ns/1ps\nmodule datapath_tb;\n reg clk=0,reset=1,valid_in=0,select_sum=0,asynchronous_level=0;\n reg [3:0] a=0,b=0;\n wire [4:0] sum,chosen,q1,q2,broken;\n wire signed_less,valid1,valid2,synchronized_level;\n wire [3:0] shifted;\n datapath dut(.*);\n latch_mutant mutant(select_sum,sum,broken);\n level_sampler sampler(clk,reset,asynchronous_level,synchronized_level);\n always #5 clk=~clk;\n integer x,y,mode,checks=0,sa,sb;\n reg [4:0] old1=0,old2=0;\n reg oldv1=0,oldv2=0;\n task pipeline_step(input reg rst,input reg v,input reg [3:0] value);\n begin\n   @(negedge clk);reset=rst;valid_in=v;a=value;b=1;select_sum=1;\n   if(rst) begin old1=0;old2=0;oldv1=0;oldv2=0;end\n   else begin old2=old1;old1={1'b0,value}+5'd1;oldv2=oldv1;oldv1=v;end\n   @(posedge clk);#1;\n   if(q1!==old1||q2!==old2||valid1!==oldv1||valid2!==oldv2)\n     \$fatal(1,\"pipeline q1=%d q2=%d v=%b%b\",q1,q2,valid1,valid2);\n end endtask\n initial begin\n   for(x=0;x<16;x=x+1) for(y=0;y<16;y=y+1) for(mode=0;mode<2;mode=mode+1) begin\n     a=x[3:0];b=y[3:0];select_sum=mode[0];#1;\n     sa=x<8?x:x-16;sb=y<8?y:y-16;\n     if(sum!==x+y||signed_less!==(sa<sb)||chosen!==(mode?x+y:0)||shifted!==((x<<1)&15))\n       \$fatal(1,\"combinational a=%d b=%d mode=%d\",x,y,mode);\n     checks=checks+1;\n   end\n   a=3;b=4;select_sum=1;#1;\n   select_sum=0;#1;\n   if(chosen!==0||broken!==7) \$fatal(1,\"latch counterexample missing\");\n   pipeline_step(1,0,0);pipeline_step(0,1,2);pipeline_step(0,0,7);\n   pipeline_step(0,1,15);pipeline_step(1,1,15);pipeline_step(0,0,0);\n   // A stable level requires two destination edges in this event model.\n   @(negedge clk);reset=0;asynchronous_level=1;\n   @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"level too early\");\n   @(posedge clk);#1;if(synchronized_level!==1)\$fatal(1,\"level lost\");\n   @(negedge clk);asynchronous_level=0;\n   repeat(2) @(posedge clk);#1;\n   @(negedge clk);#1;asynchronous_level=1;#1;asynchronous_level=0;\n   repeat(3) begin @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"short pulse captured unexpectedly\");end\n   \$display(\"DATAPATH_EXPECTED_PASS combinations=%0d latch_mutant_rejected=1\",checks);\$finish;\n end\n initial begin #20000;\$fatal(1,\"watchdog\");end\nendmodule\n\n\n// FILE: projects/verilog/constraints.sdc\n# Educational period declaration only. No target FPGA/vendor has been selected.\ncreate_clock -name core_clk -period 10.000 [get_ports clk]\n# Before implementation: define actual IO delays, uncertainty and all clocks.\n# Do not silence a failing path with an unreviewed false-path exception.\n",
    task:
        "Reproduire les niveaux et l’impulsion perdue du banc, puis remplir le tableau arrival/required/slack pour les trois nombres fournis. Identifier les fichiers générés réellement disponibles et ceux absents. Décrire le protocole choisi pour une impulsion et pour un bus, avec leurs hypothèses de débit et reset.",
    example:
        "// FILE: projects/verilog/datapath.sv\n`timescale 1ns/1ps\nmodule datapath(\n input wire clk, reset, valid_in, select_sum,\n input wire [3:0] a,b,\n output wire [4:0] sum,\n output wire signed_less,\n output wire [3:0] shifted,\n output reg [4:0] chosen,\n output reg [4:0] q1,q2,\n output reg valid1,valid2\n);\n assign sum={1'b0,a}+{1'b0,b};\n assign signed_less=\$signed(a)<\$signed(b);\n assign shifted=a<<1; // four-bit destination intentionally discards the high bit\n always @* begin\n   chosen=5'd0;\n   if (select_sum) chosen=sum;\n end\n always @(posedge clk) begin\n   if (reset) begin\n     q1<=0; q2<=0; valid1<=0; valid2<=0;\n   end else begin\n     q1<=chosen; q2<=q1;\n     valid1<=valid_in; valid2<=valid1;\n   end\n end\nendmodule\n\n// Deliberately faulty, only for a regression counterexample in the testbench.\nmodule latch_mutant(input wire select_sum,input wire [4:0] sum,output reg [4:0] chosen);\n always @* if (select_sum) chosen=sum;\nendmodule\n\n// Behavioral two-register level sampler. Not a bus CDC or a physical MTBF proof.\nmodule level_sampler(input wire clk,reset,asynchronous_level,output reg synchronized_level);\n reg first;\n always @(posedge clk) begin\n   if(reset) begin first<=0;synchronized_level<=0; end\n   else begin first<=asynchronous_level;synchronized_level<=first;end\n end\nendmodule\n\n\n// FILE: projects/verilog/datapath_tb.sv\n`timescale 1ns/1ps\nmodule datapath_tb;\n reg clk=0,reset=1,valid_in=0,select_sum=0,asynchronous_level=0;\n reg [3:0] a=0,b=0;\n wire [4:0] sum,chosen,q1,q2,broken;\n wire signed_less,valid1,valid2,synchronized_level;\n wire [3:0] shifted;\n datapath dut(.*);\n latch_mutant mutant(select_sum,sum,broken);\n level_sampler sampler(clk,reset,asynchronous_level,synchronized_level);\n always #5 clk=~clk;\n integer x,y,mode,checks=0,sa,sb;\n reg [4:0] old1=0,old2=0;\n reg oldv1=0,oldv2=0;\n task pipeline_step(input reg rst,input reg v,input reg [3:0] value);\n begin\n   @(negedge clk);reset=rst;valid_in=v;a=value;b=1;select_sum=1;\n   if(rst) begin old1=0;old2=0;oldv1=0;oldv2=0;end\n   else begin old2=old1;old1={1'b0,value}+5'd1;oldv2=oldv1;oldv1=v;end\n   @(posedge clk);#1;\n   if(q1!==old1||q2!==old2||valid1!==oldv1||valid2!==oldv2)\n     \$fatal(1,\"pipeline q1=%d q2=%d v=%b%b\",q1,q2,valid1,valid2);\n end endtask\n initial begin\n   for(x=0;x<16;x=x+1) for(y=0;y<16;y=y+1) for(mode=0;mode<2;mode=mode+1) begin\n     a=x[3:0];b=y[3:0];select_sum=mode[0];#1;\n     sa=x<8?x:x-16;sb=y<8?y:y-16;\n     if(sum!==x+y||signed_less!==(sa<sb)||chosen!==(mode?x+y:0)||shifted!==((x<<1)&15))\n       \$fatal(1,\"combinational a=%d b=%d mode=%d\",x,y,mode);\n     checks=checks+1;\n   end\n   a=3;b=4;select_sum=1;#1;\n   select_sum=0;#1;\n   if(chosen!==0||broken!==7) \$fatal(1,\"latch counterexample missing\");\n   pipeline_step(1,0,0);pipeline_step(0,1,2);pipeline_step(0,0,7);\n   pipeline_step(0,1,15);pipeline_step(1,1,15);pipeline_step(0,0,0);\n   // A stable level requires two destination edges in this event model.\n   @(negedge clk);reset=0;asynchronous_level=1;\n   @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"level too early\");\n   @(posedge clk);#1;if(synchronized_level!==1)\$fatal(1,\"level lost\");\n   @(negedge clk);asynchronous_level=0;\n   repeat(2) @(posedge clk);#1;\n   @(negedge clk);#1;asynchronous_level=1;#1;asynchronous_level=0;\n   repeat(3) begin @(posedge clk);#1;if(synchronized_level!==0)\$fatal(1,\"short pulse captured unexpectedly\");end\n   \$display(\"DATAPATH_EXPECTED_PASS combinations=%0d latch_mutant_rejected=1\",checks);\$finish;\n end\n initial begin #20000;\$fatal(1,\"watchdog\");end\nendmodule\n\n\n// FILE: projects/verilog/constraints.sdc\n# Educational period declaration only. No target FPGA/vendor has been selected.\ncreate_clock -name core_clk -period 10.000 [get_ports clk]\n# Before implementation: define actual IO delays, uncertainty and all clocks.\n# Do not silence a failing path with an unreviewed false-path exception.\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "verilog · Laboratoire de référence et diagnostic",
    objectives: [
      "Le sampler comportemental prouve-t-il le MTBF ?",
      "Budget8,7ns,arrivée9,2ns : slack ?",
      "Une impulsion entièrement entre fronts est-elle toujours transportée ?",
    ],
    sections: [
      LessonSection(
        "Notions avant le banc",
        "Un domaine d’horloge regroupe les registres échantillonnés par une même horloge. Avec <=, synchronized_level lit l’ancienne valeur de first. En simulation, chaque bit peut valoir 0, 1, x ou z. Le délai #1 laisse le temps aux mises à jour simulées de se terminer. Le temps moyen entre défaillances, ou MTBF, dépend des caractéristiques physiques de la cible.",
        code: "",
      ),
      LessonSection(
        "Lire la trace de simulation",
        "Utilise le même banc datapath_tb.sv que pour le pipeline. Avec Icarus Verilog 13.0, le niveau maintenu donne 0 à 586 ns et 1 à 596 ns. Après le retour à zéro, l’impulsion de 621 à 622 ns reste invisible aux observations de 626, 636 et 646 ns. Trace first et synchronized_level pour repérer à quel front chaque valeur change. Les commandes \$dumpfile et \$dumpvars permettent de conserver la trace au format VCD.",
        code: "",
      ),
      LessonSection(
        "Interpréter une contrainte",
        "La commande create_clock de constraints.sdc déclare une période de 10 ns pour l’analyse temporelle. Le fichier SDC reste séparé des deux sources .sv utilisées pour la simulation. Si l’arrivée dépasse le budget de 0,5 ns, indique la violation. Pour la vérifier sur une cible donnée, examine les chemins après synthèse, placement et routage.",
        code: "",
      ),
      LessonSection(
        "Repérer une impulsion entre deux fronts",
        "Dans une copie de v3/projects/verilog/datapath_tb.sv du ZIP, remplace les lignes 38 à 44 du fichier d’origine. Commence à la ligne où asynchronous_level passe à 1 pour la première fois et termine à la fin du repeat(3). Garde l’affichage final du banc. Recompile avec datapath.sv. Le niveau maintenu donne 0 à 586 ns puis 1 à 596 ns. L’impulsion suivante dure de 621 à 622 ns, entre les fronts montants de 615 et 625 ns. Aucun front montant ne la capture. Les trois lectures à 626, 636 et 646 ns doivent donc donner 0. Cette trace explique la perte d’une impulsion dans le modèle logique. Elle ne mesure pas la métastabilité.",
        code:
            "   @(negedge clk); reset=0; asynchronous_level=1;\n   @(posedge clk); #1;\n   \$display(\"NIVEAU ns=%0d sortie=%b\", \$time, synchronized_level);\n   if (synchronized_level !== 1'b0) \$fatal(1, \"niveau trop tot\");\n   @(posedge clk); #1;\n   \$display(\"NIVEAU ns=%0d sortie=%b\", \$time, synchronized_level);\n   if (synchronized_level !== 1'b1) \$fatal(1, \"niveau perdu\");\n   @(negedge clk); asynchronous_level=0;\n   repeat (2) @(posedge clk);\n   #1;\n   if (synchronized_level !== 1'b0) \$fatal(1, \"retour a zero\");\n   @(negedge clk);\n   #1; asynchronous_level=1;\n   \$display(\"IMPULSION ns=%0d entree=%b\", \$time, asynchronous_level);\n   #1; asynchronous_level=0;\n   \$display(\"IMPULSION ns=%0d entree=%b\", \$time, asynchronous_level);\n   repeat (3) begin\n     @(posedge clk); #1;\n     \$display(\"LECTURE ns=%0d sortie=%b\", \$time, synchronized_level);\n     if (synchronized_level !== 1'b0) \$fatal(1, \"impulsion capturee\");\n   end",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Quelle marge reste-t-il pour un budget de 8,7 ns et une arrivée à 9,2 ns ?",
        ["+0,5 ns", "−0,5 ns", "9,2 ns"],
        1,
        "8,7 − 9,2 donne −0,5 ns. Le signe négatif indique que le chemin arrive trop tard.",
      ),
      QuizQuestion(
        "Une impulsion entièrement entre fronts est-elle toujours transportée ?",
        [
          "Non, le niveau peut ne jamais être échantillonné",
          "Oui, deux registres doublent sa durée",
          "Oui, si sa durée dépasse le délai #1 du banc",
        ],
        0,
        "La simulation fournie montre précisément cette absence de capture.",
      ),
    ],
    independentPractice:
        "Dessiner une requête tenue jusqu’à acquittement et montrer ce qui arrive si un deuxième événement arrive avant l’acquittement. Le CDC complet, sa documentation cible et ses preuves restent une étape distincte, jamais validée par le simple dessin.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Verilog",
    documentTopics: [
      "iverilog-manual-29ba6eb4f05e900b58cc",
      "iverilog-manual-4c3184ba1efce9a6ce3e",
      "iverilog-manual-f75bc105146d0739c95f",
      "https://raw.githubusercontent.com/lowRISC/opentitan/0e1c0c6a1a6fb596832d490788db218b1d04ee09/hw/ip/prim/rtl/prim_pulse_sync.sv",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "solidity-hw-bounded-abi",
    title: "Lots bornés, conversion vérifiée et copies ABI",
    body:
        "Un uint256 peut contenir un nombre supérieur à65535; un uint16 ne le peut pas. Solidity0.8 contrôle l’addition ordinaire mais une conversion explicite étroite peut tronquer. On vérifie donc chaque nombre avant uint16(input[i]). Le lot est limité à16éléments avant allocation du tableau candidat. Sa somme maximum1048560 tient dans uint256. Cela borne le travail de notre algorithme sans promettre un prix de gas.\n\nL’entrée calldata est en lecture seule pour cette fonction externe. Les valeurs validées sont copiées vers un tableau memory puis vers le stockage. Une affectation storage→memory crée une copie indépendante, tandis qu’une affectation memory→memory crée un alias du temporaire. Modifier aliasOfCopy[0] doit donc modifier le retour de la fonction, pas les samples persistants. Le tableau vide est un cas valide, distinct d’un indice0 invalide.\n\nABI décrit une représentation d’arguments. abi.encode(version,samples) contient deux mots de tête puis longueur/éléments; chaque entier de ce tableau est dans un mot de32octets. Taille96+32n, maximum608octets pour16. Ces données n’ont pas de sélecteur au début : un appel de fonction ajoute quatre octets dérivés du Keccak de sa signature. Le banc utilise abi.encodeCall qui contrôle les types; le modèle Python ne calcule ni les sélecteurs ni l’EVM. La migration et les rôles de la seconde partie du fichier sont étudiés dans la leçon d’évolution suivante; ils ne sont pas exigés pour l’exercice de lot.",
    question:
        "Avec uint256 x = 65536; puis uint16 y = uint16(x);, la conversion de la variable provoque-t-elle un revert ?",
    answers: [
      "Oui, toute conversion revert",
      "Non, la conversion étroite peut tronquer; vérifier avant",
      "Oui si la variable est public",
    ],
    correct: 1,
    explanation:
        "Non : la conversion de cette variable conserve les seize bits faibles, donc y vaut 0. Il faut vérifier x <= type(uint16).max avant le cast. Le cas littéral uint16(65536) est différent : Solidity 0.8.30 le refuse à la compilation parce que le littéral ne tient pas dans uint16.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/solidity/BoundedLedger.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\ncontract BoundedLedger {\n    address public owner;\n    address public pendingOwner;\n    bool public imported;\n    bool public frozen;\n    uint16[] private samples;\n    uint256 public total;\n    error Unauthorized();\n    error InvalidBatch();\n    error Sealed();\n    event Replaced(uint256 length, uint256 total);\n    event OwnershipProposed(address indexed nominee);\n    event OwnershipAccepted(address indexed previousOwner, address indexed nextOwner);\n\n    constructor() { owner = msg.sender; }\n    modifier onlyOwner() { if (msg.sender != owner) revert Unauthorized(); _; }\n    function proposeOwner(address nominee) external onlyOwner {\n        if (nominee == address(0)) revert InvalidBatch();\n        pendingOwner = nominee;\n        emit OwnershipProposed(nominee);\n    }\n    function acceptOwner() external {\n        if (msg.sender != pendingOwner) revert Unauthorized();\n        address old = owner;\n        owner = msg.sender; pendingOwner = address(0);\n        emit OwnershipAccepted(old, owner);\n    }\n    function length() external view returns (uint256) { return samples.length; }\n    function at(uint256 index) external view returns (uint16) { return samples[index]; }\n\n    function replace(uint256[] calldata input) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (input.length > 16) revert InvalidBatch();\n        uint16[] memory candidate = new uint16[](input.length);\n        uint256 sum;\n        for (uint256 i; i < input.length; ++i) {\n            // A narrowing cast truncates even in Solidity 0.8. Check BEFORE casting.\n            if (input[i] > type(uint16).max) revert InvalidBatch();\n            candidate[i] = uint16(input[i]);\n            sum += input[i];\n        }\n        samples = candidate; // memory -> storage copies; no unbounded state loop\n        total = sum;\n        emit Replaced(candidate.length, sum);\n    }\n    function copyWithFirst(uint16 value) external view returns (uint16[] memory) {\n        uint16[] memory copy = samples;\n        uint16[] memory aliasOfCopy = copy; // memory -> memory aliases this temporary\n        if (copy.length > 0) aliasOfCopy[0] = value;\n        return copy; // persistent samples remains untouched\n    }\n    function seal() external onlyOwner { frozen = true; }\n    function snapshot() external view returns (bytes memory) {\n        return abi.encode(uint256(1), samples);\n    }\n    function importSnapshot(bytes calldata raw) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (imported || samples.length != 0 || raw.length > 608) revert InvalidBatch();\n        (uint256 version, uint16[] memory candidate) = abi.decode(raw, (uint256, uint16[]));\n        if (version != 1 || candidate.length > 16\n            || keccak256(raw) != keccak256(abi.encode(version, candidate))) revert InvalidBatch();\n        uint256 sum;\n        for (uint256 i; i < candidate.length; ++i) sum += candidate[i];\n        samples = candidate; total = sum; imported = true;\n        emit Replaced(candidate.length, sum);\n    }\n}\n\ncontract LedgerActor {\n    function accept(BoundedLedger ledger) external { ledger.acceptOwner(); }\n    function replaceOne(BoundedLedger ledger, uint256 value) external {\n        uint256[] memory input = new uint256[](1); input[0] = value; ledger.replace(input);\n    }\n}\n\ncontract BoundedLedgerTest {\n    event LedgerChecksPassed();\n    function expectFailure(address target, bytes memory data) private {\n        (bool ok,) = target.call(data); require(!ok, \"Expected rejection\");\n    }\n    function test() external returns (bool) {\n        BoundedLedger oldLedger = new BoundedLedger();\n        uint256[] memory v = new uint256[](2);v[0] = 0;v[1] = 65535;\n        oldLedger.replace(v);\n        require(oldLedger.length() == 2 && oldLedger.total() == 65535, \"Boundary\");\n        uint16[] memory copy = oldLedger.copyWithFirst(9);\n        require(copy[0] == 9 && oldLedger.at(0) == 0, \"Copy changed storage\");\n        bytes memory beforeState = oldLedger.snapshot();\n        v[1] = 65536;\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        require(keccak256(beforeState) == keccak256(oldLedger.snapshot()), \"Changed on cast rejection\");\n        uint256[] memory tooMany = new uint256[](17);\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (tooMany)));\n        LedgerActor stranger = new LedgerActor();\n        expectFailure(address(stranger), abi.encodeCall(LedgerActor.replaceOne, (oldLedger, 3)));\n        require(oldLedger.total() == 65535, \"Unauthorized changed state\");\n        oldLedger.seal();\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        BoundedLedger nextLedger = new BoundedLedger();\n        nextLedger.importSnapshot(beforeState);\n        require(nextLedger.length() == 2 && nextLedger.at(1) == 65535\n                && nextLedger.total() == 65535, \"Migration data\");\n        expectFailure(address(nextLedger), abi.encodeCall(BoundedLedger.importSnapshot, (beforeState)));\n        oldLedger.proposeOwner(address(stranger));\n        require(oldLedger.owner() == address(this), \"Proposal transferred too early\");\n        stranger.accept(oldLedger);\n        require(oldLedger.owner() == address(stranger) && oldLedger.pendingOwner() == address(0), \"Two step owner\");\n        BoundedLedger malformed = new BoundedLedger();\n        expectFailure(address(malformed), abi.encodeCall(BoundedLedger.importSnapshot, (hex\"01\")));\n        require(!malformed.imported() && malformed.total() == 0, \"Malformed published\");\n        BoundedLedger empty = new BoundedLedger();\n        uint256[] memory zero = new uint256[](0);empty.replace(zero);\n        require(empty.total() == 0 && empty.length() == 0, \"Empty\");\n        emit LedgerChecksPassed();return true;\n    }\n}\n",
    task:
        "Construire replace et copyWithFirst depuis leurs contrats. Prédire les conversions0/65535/65536,la somme16×65535,le lot vide et17éléments. Après chaque refus, comparer tous les éléments,total et snapshot. Dessiner les mots ABI version/offset/longueur/valeurs.",
    example:
        "// FILE: projects/solidity/BoundedLedger.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\ncontract BoundedLedger {\n    address public owner;\n    address public pendingOwner;\n    bool public imported;\n    bool public frozen;\n    uint16[] private samples;\n    uint256 public total;\n    error Unauthorized();\n    error InvalidBatch();\n    error Sealed();\n    event Replaced(uint256 length, uint256 total);\n    event OwnershipProposed(address indexed nominee);\n    event OwnershipAccepted(address indexed previousOwner, address indexed nextOwner);\n\n    constructor() { owner = msg.sender; }\n    modifier onlyOwner() { if (msg.sender != owner) revert Unauthorized(); _; }\n    function proposeOwner(address nominee) external onlyOwner {\n        if (nominee == address(0)) revert InvalidBatch();\n        pendingOwner = nominee;\n        emit OwnershipProposed(nominee);\n    }\n    function acceptOwner() external {\n        if (msg.sender != pendingOwner) revert Unauthorized();\n        address old = owner;\n        owner = msg.sender; pendingOwner = address(0);\n        emit OwnershipAccepted(old, owner);\n    }\n    function length() external view returns (uint256) { return samples.length; }\n    function at(uint256 index) external view returns (uint16) { return samples[index]; }\n\n    function replace(uint256[] calldata input) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (input.length > 16) revert InvalidBatch();\n        uint16[] memory candidate = new uint16[](input.length);\n        uint256 sum;\n        for (uint256 i; i < input.length; ++i) {\n            // A narrowing cast truncates even in Solidity 0.8. Check BEFORE casting.\n            if (input[i] > type(uint16).max) revert InvalidBatch();\n            candidate[i] = uint16(input[i]);\n            sum += input[i];\n        }\n        samples = candidate; // memory -> storage copies; no unbounded state loop\n        total = sum;\n        emit Replaced(candidate.length, sum);\n    }\n    function copyWithFirst(uint16 value) external view returns (uint16[] memory) {\n        uint16[] memory copy = samples;\n        uint16[] memory aliasOfCopy = copy; // memory -> memory aliases this temporary\n        if (copy.length > 0) aliasOfCopy[0] = value;\n        return copy; // persistent samples remains untouched\n    }\n    function seal() external onlyOwner { frozen = true; }\n    function snapshot() external view returns (bytes memory) {\n        return abi.encode(uint256(1), samples);\n    }\n    function importSnapshot(bytes calldata raw) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (imported || samples.length != 0 || raw.length > 608) revert InvalidBatch();\n        (uint256 version, uint16[] memory candidate) = abi.decode(raw, (uint256, uint16[]));\n        if (version != 1 || candidate.length > 16\n            || keccak256(raw) != keccak256(abi.encode(version, candidate))) revert InvalidBatch();\n        uint256 sum;\n        for (uint256 i; i < candidate.length; ++i) sum += candidate[i];\n        samples = candidate; total = sum; imported = true;\n        emit Replaced(candidate.length, sum);\n    }\n}\n\ncontract LedgerActor {\n    function accept(BoundedLedger ledger) external { ledger.acceptOwner(); }\n    function replaceOne(BoundedLedger ledger, uint256 value) external {\n        uint256[] memory input = new uint256[](1); input[0] = value; ledger.replace(input);\n    }\n}\n\ncontract BoundedLedgerTest {\n    event LedgerChecksPassed();\n    function expectFailure(address target, bytes memory data) private {\n        (bool ok,) = target.call(data); require(!ok, \"Expected rejection\");\n    }\n    function test() external returns (bool) {\n        BoundedLedger oldLedger = new BoundedLedger();\n        uint256[] memory v = new uint256[](2);v[0] = 0;v[1] = 65535;\n        oldLedger.replace(v);\n        require(oldLedger.length() == 2 && oldLedger.total() == 65535, \"Boundary\");\n        uint16[] memory copy = oldLedger.copyWithFirst(9);\n        require(copy[0] == 9 && oldLedger.at(0) == 0, \"Copy changed storage\");\n        bytes memory beforeState = oldLedger.snapshot();\n        v[1] = 65536;\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        require(keccak256(beforeState) == keccak256(oldLedger.snapshot()), \"Changed on cast rejection\");\n        uint256[] memory tooMany = new uint256[](17);\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (tooMany)));\n        LedgerActor stranger = new LedgerActor();\n        expectFailure(address(stranger), abi.encodeCall(LedgerActor.replaceOne, (oldLedger, 3)));\n        require(oldLedger.total() == 65535, \"Unauthorized changed state\");\n        oldLedger.seal();\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        BoundedLedger nextLedger = new BoundedLedger();\n        nextLedger.importSnapshot(beforeState);\n        require(nextLedger.length() == 2 && nextLedger.at(1) == 65535\n                && nextLedger.total() == 65535, \"Migration data\");\n        expectFailure(address(nextLedger), abi.encodeCall(BoundedLedger.importSnapshot, (beforeState)));\n        oldLedger.proposeOwner(address(stranger));\n        require(oldLedger.owner() == address(this), \"Proposal transferred too early\");\n        stranger.accept(oldLedger);\n        require(oldLedger.owner() == address(stranger) && oldLedger.pendingOwner() == address(0), \"Two step owner\");\n        BoundedLedger malformed = new BoundedLedger();\n        expectFailure(address(malformed), abi.encodeCall(BoundedLedger.importSnapshot, (hex\"01\")));\n        require(!malformed.imported() && malformed.total() == 0, \"Malformed published\");\n        BoundedLedger empty = new BoundedLedger();\n        uint256[] memory zero = new uint256[](0);empty.replace(zero);\n        require(empty.total() == 0 && empty.length() == 0, \"Empty\");\n        emit LedgerChecksPassed();return true;\n    }\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "solidity · Laboratoire de référence et diagnostic",
    objectives: [
      "Distinguer conversion étroite d’une variable et refus d’un littéral hors plage",
      "memory a=b avec b en memory crée quoi ?",
      "Taille ABI version+tableau de16uint16 ?",
    ],
    sections: [
      LessonSection(
        "Préliminaires locaux",
        "uint16 signifie16bits non signés0..65535. Un tableau dynamique fournit length et un indice zéro-based; new uint16[](n) crée néléments en memory. for initialise i,teste i<n,puis ++i. error/revert publient un refus et annulent les effets de cet appel. external définit un chemin d’appel, onlyOwner un contrôle métier distinct. bytes est une suite d’octets, pas du texte arbitrairement encodé. Expliquer ces mots avant d’utiliser le programme fourni.",
        code: "",
      ),
      LessonSection(
        "Préparer puis publier",
        "Tous les éléments sont vérifiés dans candidate avant de remplacer samples et total. Un refus sur65536,17éléments ou mauvais rôle doit conserver tableau,total et journaux de la transaction. Le test compare snapshot avant/après ainsi que des éléments précis. Le modèle teste136tableaux et les tailles, mais ne prouve ni le coût ni le décodeur Solidity.",
        code: "",
      ),
      LessonSection(
        "Cas et procédure cible",
        "Dans Remix VM,0.8.30/optimizer off/EVMcancun, déployer BoundedLedgerTest et appeler test avec Value0. Attendu non exécuté : LedgerChecksPassed et true. Vérifier empty,length2,[0,65535],copie9sans mutation,puis65536et17refusés. abi.decode peut lever son propre refus : ne pas attribuer un sélecteur métier précis à une erreur de décodage inconnue.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "memory a=b avec b en memory crée quoi ?",
        [
          "Une référence au même temporaire",
          "Toujours une nouvelle copie profonde",
          "Une écriture automatique storage",
        ],
        0,
        "La règle memory→memory partage le temporaire; storage→memory crée une copie.",
      ),
      QuizQuestion(
        "Taille ABI version+tableau de16uint16 ?",
        ["32octets", "608octets selon ce schéma", "16octets"],
        1,
        "Deux mots tête + longueur +16mots =19×32=608.",
      ),
    ],
    independentPractice:
        "Faire une conversion uint16 avant la garde et montrer pourquoi la valeur65536 perd son information. Restaurer la garde. Préparer une entrée ABI trop courte et une autre avec des octets supplémentaires, sans prétendre en connaître le diagnostic natif avant exécution.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Solidity",
    documentTopics: [
      "solidity-manual-4af6427871eb9e3c2e41",
      "solidity-manual-22b62b62fab69200459e",
      "solidity-manual-dbeaedcd0f3bd300cda3",
      "solidity-manual-655b59b990881f76c915",
      "solidity-manual-ed502103a0d3249aad23",
      "solidity-manual-ce6ecdeac105dc56e0cf",
      "https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/docs/types/conversion.rst",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "solidity-hw-migration-roles",
    title: "Snapshot local, deux étapes d’administration et layout",
    body:
        "Évoluer un système n’est pas modifier silencieusement le code d’une instance déjà déployée. Notre laboratoire déploie une nouvelle adresse et importe une copie de données dont le schéma vaut1. L’ancien propriétaire peut sceller les données avec seal, exporter un snapshot puis remplir le nouveau contrat. frozen ne bloque pas le transfert d’administration : cette règle métier est déclarée. Aucun proxy ou delegatecall n’est implémenté.\n\nLe rôle d’administration change en deux étapes : proposeOwner mémorise pendingOwner sans remplacer owner; seule cette adresse peut acceptOwner. L’adresse nulle est refusée. Le test appelle aussi le contrat via un intermédiaire pour prouver que msg.sender est l’appelant immédiat. La réservation avec fonds et les callbacks restent ceux du projetR2; le lot présent ne remplace pas leurs invariants ni leur revue.\n\nimportSnapshot borne les octets à608avant le décodage, vérifie version et longueur, recalcule total et ne peut importer qu’une fois sur un tableau vide. Réencoder et comparer le hash refuse les octets superflus/codages non canoniques acceptés autrement. Un décodeur refusant ne doit rien publier. Derrière un proxy hypothétique, la position/type/offset d’un champ peut changer le sens de slots existants; la migration copiée ici choisit au contraire un contrat distinct. Les politiques de confiance, initialisation, dépendances et tests EVM restent des gates ouvertes.",
    question: "proposeOwner transfère-t-il owner immédiatement ?",
    answers: [
      "Oui",
      "Non, le destinataire doit accepter",
      "Seulement avec un événement",
    ],
    correct: 1,
    explanation:
        "La proposition seule modifie pendingOwner; le titulaire ne change qu’après acceptation.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/solidity/BoundedLedger.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\ncontract BoundedLedger {\n    address public owner;\n    address public pendingOwner;\n    bool public imported;\n    bool public frozen;\n    uint16[] private samples;\n    uint256 public total;\n    error Unauthorized();\n    error InvalidBatch();\n    error Sealed();\n    event Replaced(uint256 length, uint256 total);\n    event OwnershipProposed(address indexed nominee);\n    event OwnershipAccepted(address indexed previousOwner, address indexed nextOwner);\n\n    constructor() { owner = msg.sender; }\n    modifier onlyOwner() { if (msg.sender != owner) revert Unauthorized(); _; }\n    function proposeOwner(address nominee) external onlyOwner {\n        if (nominee == address(0)) revert InvalidBatch();\n        pendingOwner = nominee;\n        emit OwnershipProposed(nominee);\n    }\n    function acceptOwner() external {\n        if (msg.sender != pendingOwner) revert Unauthorized();\n        address old = owner;\n        owner = msg.sender; pendingOwner = address(0);\n        emit OwnershipAccepted(old, owner);\n    }\n    function length() external view returns (uint256) { return samples.length; }\n    function at(uint256 index) external view returns (uint16) { return samples[index]; }\n\n    function replace(uint256[] calldata input) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (input.length > 16) revert InvalidBatch();\n        uint16[] memory candidate = new uint16[](input.length);\n        uint256 sum;\n        for (uint256 i; i < input.length; ++i) {\n            // A narrowing cast truncates even in Solidity 0.8. Check BEFORE casting.\n            if (input[i] > type(uint16).max) revert InvalidBatch();\n            candidate[i] = uint16(input[i]);\n            sum += input[i];\n        }\n        samples = candidate; // memory -> storage copies; no unbounded state loop\n        total = sum;\n        emit Replaced(candidate.length, sum);\n    }\n    function copyWithFirst(uint16 value) external view returns (uint16[] memory) {\n        uint16[] memory copy = samples;\n        uint16[] memory aliasOfCopy = copy; // memory -> memory aliases this temporary\n        if (copy.length > 0) aliasOfCopy[0] = value;\n        return copy; // persistent samples remains untouched\n    }\n    function seal() external onlyOwner { frozen = true; }\n    function snapshot() external view returns (bytes memory) {\n        return abi.encode(uint256(1), samples);\n    }\n    function importSnapshot(bytes calldata raw) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (imported || samples.length != 0 || raw.length > 608) revert InvalidBatch();\n        (uint256 version, uint16[] memory candidate) = abi.decode(raw, (uint256, uint16[]));\n        if (version != 1 || candidate.length > 16\n            || keccak256(raw) != keccak256(abi.encode(version, candidate))) revert InvalidBatch();\n        uint256 sum;\n        for (uint256 i; i < candidate.length; ++i) sum += candidate[i];\n        samples = candidate; total = sum; imported = true;\n        emit Replaced(candidate.length, sum);\n    }\n}\n\ncontract LedgerActor {\n    function accept(BoundedLedger ledger) external { ledger.acceptOwner(); }\n    function replaceOne(BoundedLedger ledger, uint256 value) external {\n        uint256[] memory input = new uint256[](1); input[0] = value; ledger.replace(input);\n    }\n}\n\ncontract BoundedLedgerTest {\n    event LedgerChecksPassed();\n    function expectFailure(address target, bytes memory data) private {\n        (bool ok,) = target.call(data); require(!ok, \"Expected rejection\");\n    }\n    function test() external returns (bool) {\n        BoundedLedger oldLedger = new BoundedLedger();\n        uint256[] memory v = new uint256[](2);v[0] = 0;v[1] = 65535;\n        oldLedger.replace(v);\n        require(oldLedger.length() == 2 && oldLedger.total() == 65535, \"Boundary\");\n        uint16[] memory copy = oldLedger.copyWithFirst(9);\n        require(copy[0] == 9 && oldLedger.at(0) == 0, \"Copy changed storage\");\n        bytes memory beforeState = oldLedger.snapshot();\n        v[1] = 65536;\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        require(keccak256(beforeState) == keccak256(oldLedger.snapshot()), \"Changed on cast rejection\");\n        uint256[] memory tooMany = new uint256[](17);\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (tooMany)));\n        LedgerActor stranger = new LedgerActor();\n        expectFailure(address(stranger), abi.encodeCall(LedgerActor.replaceOne, (oldLedger, 3)));\n        require(oldLedger.total() == 65535, \"Unauthorized changed state\");\n        oldLedger.seal();\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        BoundedLedger nextLedger = new BoundedLedger();\n        nextLedger.importSnapshot(beforeState);\n        require(nextLedger.length() == 2 && nextLedger.at(1) == 65535\n                && nextLedger.total() == 65535, \"Migration data\");\n        expectFailure(address(nextLedger), abi.encodeCall(BoundedLedger.importSnapshot, (beforeState)));\n        oldLedger.proposeOwner(address(stranger));\n        require(oldLedger.owner() == address(this), \"Proposal transferred too early\");\n        stranger.accept(oldLedger);\n        require(oldLedger.owner() == address(stranger) && oldLedger.pendingOwner() == address(0), \"Two step owner\");\n        BoundedLedger malformed = new BoundedLedger();\n        expectFailure(address(malformed), abi.encodeCall(BoundedLedger.importSnapshot, (hex\"01\")));\n        require(!malformed.imported() && malformed.total() == 0, \"Malformed published\");\n        BoundedLedger empty = new BoundedLedger();\n        uint256[] memory zero = new uint256[](0);empty.replace(zero);\n        require(empty.total() == 0 && empty.length() == 0, \"Empty\");\n        emit LedgerChecksPassed();return true;\n    }\n}\n",
    task:
        "Exécuter le banc local si VM disponible et garder la liste des éléments,leurs rôles et la balance pertinente. Refuser les imports non canoniques sans publication. Tracer la proposition/acceptation d’owner et expliquer explicitement le pouvoir qui reste après seal.",
    example:
        "// FILE: projects/solidity/BoundedLedger.sol\n// SPDX-License-Identifier: MIT\npragma solidity 0.8.30;\n\ncontract BoundedLedger {\n    address public owner;\n    address public pendingOwner;\n    bool public imported;\n    bool public frozen;\n    uint16[] private samples;\n    uint256 public total;\n    error Unauthorized();\n    error InvalidBatch();\n    error Sealed();\n    event Replaced(uint256 length, uint256 total);\n    event OwnershipProposed(address indexed nominee);\n    event OwnershipAccepted(address indexed previousOwner, address indexed nextOwner);\n\n    constructor() { owner = msg.sender; }\n    modifier onlyOwner() { if (msg.sender != owner) revert Unauthorized(); _; }\n    function proposeOwner(address nominee) external onlyOwner {\n        if (nominee == address(0)) revert InvalidBatch();\n        pendingOwner = nominee;\n        emit OwnershipProposed(nominee);\n    }\n    function acceptOwner() external {\n        if (msg.sender != pendingOwner) revert Unauthorized();\n        address old = owner;\n        owner = msg.sender; pendingOwner = address(0);\n        emit OwnershipAccepted(old, owner);\n    }\n    function length() external view returns (uint256) { return samples.length; }\n    function at(uint256 index) external view returns (uint16) { return samples[index]; }\n\n    function replace(uint256[] calldata input) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (input.length > 16) revert InvalidBatch();\n        uint16[] memory candidate = new uint16[](input.length);\n        uint256 sum;\n        for (uint256 i; i < input.length; ++i) {\n            // A narrowing cast truncates even in Solidity 0.8. Check BEFORE casting.\n            if (input[i] > type(uint16).max) revert InvalidBatch();\n            candidate[i] = uint16(input[i]);\n            sum += input[i];\n        }\n        samples = candidate; // memory -> storage copies; no unbounded state loop\n        total = sum;\n        emit Replaced(candidate.length, sum);\n    }\n    function copyWithFirst(uint16 value) external view returns (uint16[] memory) {\n        uint16[] memory copy = samples;\n        uint16[] memory aliasOfCopy = copy; // memory -> memory aliases this temporary\n        if (copy.length > 0) aliasOfCopy[0] = value;\n        return copy; // persistent samples remains untouched\n    }\n    function seal() external onlyOwner { frozen = true; }\n    function snapshot() external view returns (bytes memory) {\n        return abi.encode(uint256(1), samples);\n    }\n    function importSnapshot(bytes calldata raw) external onlyOwner {\n        if (frozen) revert Sealed();\n        if (imported || samples.length != 0 || raw.length > 608) revert InvalidBatch();\n        (uint256 version, uint16[] memory candidate) = abi.decode(raw, (uint256, uint16[]));\n        if (version != 1 || candidate.length > 16\n            || keccak256(raw) != keccak256(abi.encode(version, candidate))) revert InvalidBatch();\n        uint256 sum;\n        for (uint256 i; i < candidate.length; ++i) sum += candidate[i];\n        samples = candidate; total = sum; imported = true;\n        emit Replaced(candidate.length, sum);\n    }\n}\n\ncontract LedgerActor {\n    function accept(BoundedLedger ledger) external { ledger.acceptOwner(); }\n    function replaceOne(BoundedLedger ledger, uint256 value) external {\n        uint256[] memory input = new uint256[](1); input[0] = value; ledger.replace(input);\n    }\n}\n\ncontract BoundedLedgerTest {\n    event LedgerChecksPassed();\n    function expectFailure(address target, bytes memory data) private {\n        (bool ok,) = target.call(data); require(!ok, \"Expected rejection\");\n    }\n    function test() external returns (bool) {\n        BoundedLedger oldLedger = new BoundedLedger();\n        uint256[] memory v = new uint256[](2);v[0] = 0;v[1] = 65535;\n        oldLedger.replace(v);\n        require(oldLedger.length() == 2 && oldLedger.total() == 65535, \"Boundary\");\n        uint16[] memory copy = oldLedger.copyWithFirst(9);\n        require(copy[0] == 9 && oldLedger.at(0) == 0, \"Copy changed storage\");\n        bytes memory beforeState = oldLedger.snapshot();\n        v[1] = 65536;\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        require(keccak256(beforeState) == keccak256(oldLedger.snapshot()), \"Changed on cast rejection\");\n        uint256[] memory tooMany = new uint256[](17);\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (tooMany)));\n        LedgerActor stranger = new LedgerActor();\n        expectFailure(address(stranger), abi.encodeCall(LedgerActor.replaceOne, (oldLedger, 3)));\n        require(oldLedger.total() == 65535, \"Unauthorized changed state\");\n        oldLedger.seal();\n        expectFailure(address(oldLedger), abi.encodeCall(BoundedLedger.replace, (v)));\n        BoundedLedger nextLedger = new BoundedLedger();\n        nextLedger.importSnapshot(beforeState);\n        require(nextLedger.length() == 2 && nextLedger.at(1) == 65535\n                && nextLedger.total() == 65535, \"Migration data\");\n        expectFailure(address(nextLedger), abi.encodeCall(BoundedLedger.importSnapshot, (beforeState)));\n        oldLedger.proposeOwner(address(stranger));\n        require(oldLedger.owner() == address(this), \"Proposal transferred too early\");\n        stranger.accept(oldLedger);\n        require(oldLedger.owner() == address(stranger) && oldLedger.pendingOwner() == address(0), \"Two step owner\");\n        BoundedLedger malformed = new BoundedLedger();\n        expectFailure(address(malformed), abi.encodeCall(BoundedLedger.importSnapshot, (hex\"01\")));\n        require(!malformed.imported() && malformed.total() == 0, \"Malformed published\");\n        BoundedLedger empty = new BoundedLedger();\n        uint256[] memory zero = new uint256[](0);empty.replace(zero);\n        require(empty.total() == 0 && empty.length() == 0, \"Empty\");\n        emit LedgerChecksPassed();return true;\n    }\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "solidity · Laboratoire de référence et diagnostic",
    objectives: [
      "proposeOwner transfère-t-il owner immédiatement ?",
      "Pourquoi imported reste nécessaire pour un snapshot vide ?",
      "Copier des données vers une nouvelle adresse équivaut-il à un proxy upgrade ?",
    ],
    sections: [
      LessonSection(
        "Préliminaires de migration",
        "address identifie compte ou contrat; constructor initialise à la création. Un modifier onlyOwner vérifie avant son _ le rôle actuel. bool imported empêche de rejouer l’import même si la copie est vide. keccak256 résume les bytes dans la VM; SHA3 Python n’est pas un substitut exact de son sélecteur. Le schéma exporté est public, pas un secret ni une signature du propriétaire.",
        code: "",
      ),
      LessonSection(
        "Comparer avant/après",
        "L’état[0,65535]et total65535 doivent être identiques à la nouvelle adresse. Tester import répété,version2,longueur malformée,plus de608octets,rôle incorrect. Pendant la proposition de propriétaire,owner reste ancien; après acceptation,pendingOwner revient zéro. Un snapshot reçu ne prouve pas la confiance : l’administrateur décide quelle source importer; une signature/authentification est hors contrat de ce laboratoire.",
        code: "",
      ),
      LessonSection(
        "Lire un layout sans inventer un upgrade",
        "uint128 a,b se regroupent dans slot0,c uint256slot1; intercaler c met bslot2. Le manuel précise qu’array/struct commencent un nouveau slot et que les règles sont une interface externe importante. Sortir storageLayout via le compilateur et comparer labels/types/slots/offsets serait une preuve native; le tableau d’exemple local est un calcul documentaire. Aucune migration de fonds publique, aucun déploiement réel.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Pourquoi imported reste nécessaire pour un snapshot vide ?",
        [
          "Un tableau vide après import ne prouve pas qu’aucun import a eu lieu",
          "Pour rendre les données secrètes",
          "Pour créer un mapping énumérable",
        ],
        0,
        "Un booléen distinct garde la présence d’un import réussi, même si length reste0.",
      ),
      QuizQuestion(
        "Copier des données vers une nouvelle adresse équivaut-il à un proxy upgrade ?",
        [
          "Oui,toujours",
          "Non,le code/l’adresse restent distincts et les hypothèses de confiance diffèrent",
          "Oui si total est identique",
        ],
        1,
        "La migration explicite ne remplace pas le code à l’adresse initiale.",
      ),
    ],
    independentPractice:
        "Proposer un schéma2 avec un nouveau champ et écrire sa conversion depuis1sur papier puis en nouvelle fonction bornée. Ne pas réinterpréter les anciens slots ni déclarer une mise à niveau sûre sans tests des deux versions exactes.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Solidity",
    documentTopics: [
      "solidity-manual-96b912899aeda033ce2d",
      "solidity-manual-54de66b766f5e46fb597",
      "solidity-manual-0ea3e871e8ffbc91bef9",
      "solidity-manual-76d2cb088fea8d196771",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "arduino-hw-bounded-serial-pwm",
    title: "Trame série bornée, reprise et commande PWM",
    body:
        "Une commande série peut arriver en plusieurs morceaux. Attendre une fin de ligne dans loop peut empêcher de lire la qualité ou le bouton à temps. Le projet lit au plus huit octets déjà reçus par passage et les donne à Parser. Une trame commence par P=, contient un à trois chiffres ASCII canoniques0..255et se termine par LF. CR,signe,zéro initial superflu,octet nonASCII ou trame trop longue sont refusés. Un tampon de cinq octets utiles suffit pour P=255; aucun String dynamique n’est créé.\n\nLe parseur conserve used,dropping,active,lastByte et la dernière valeur valide. Il ne publie la nouvelle valeur qu’au LF. Si la capacité est dépassée, il ignore jusqu’au LF et retourne un seul refus. tick doit être appelé à chaque loop pour abandonner une trame après250ms sans nouvel octet; ce calcul uint32traverse le rollover. Le sketch coupe la consigne sur refus/timeout et la sortie sur qualité invalide. La valeur mémorisée du parseur et la commande effective sont deux états distincts.\n\nanalogWrite surD9UnoR3 utilise un rapport cyclique0..255. À128,la fraction demandée est environ50,2%; cela n’est ni une tension analogique précise ni un étage de puissance. Les timers,broches et références doivent venir du cœur ciblé. Les ISR et la configuration du fichier complet sont expliquées dans la leçon suivante; pour cet exercice,n’utiliser que Parser,tick et la commandePWM et garder les résultats natifs absents explicites.",
    question: "Pourquoi consommer seulement les bytes disponibles ?",
    answers: [
      "Pour ne pas attendre une fin de trame en bloquant loop",
      "Pour garantir le buffer infini",
      "Pour supprimer les erreurs",
    ],
    correct: 0,
    explanation:
        "Le travail répété doit garder du temps pour qualité et délais; le débit maximum reste à vérifier.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/arduino/RobustStation/Protocol.h\n#ifndef ROBUST_STATION_PROTOCOL_H\n#define ROBUST_STATION_PROTOCOL_H\n#include <stdint.h>\n\nstruct Parser {\n  enum Result { None, Accepted, Rejected, TimedOut };\n  char line[6] = {}; // five payload bytes maximum: P=255, plus terminator\n  uint8_t used = 0, value = 0;\n  bool dropping = false, active = false;\n  uint32_t lastByte = 0;\n  void clear() { used=0;dropping=false;active=false; }\n  Result tick(uint32_t now) {\n    if(active && uint32_t(now-lastByte)>=250u) { clear();return TimedOut; }\n    return None;\n  }\n  Result feed(uint32_t now, char c) {\n    lastByte=now;active=true;\n    if(c!='\\n') {\n      if(used==5) dropping=true;\n      else if(!dropping) line[used++]=c;\n      return None;\n    }\n    bool good=!dropping && used>=3 && line[0]=='P' && line[1]=='=';\n    uint16_t candidate=0;\n    if(good && used>3 && line[2]=='0') good=false; // canonical decimal\n    if(good) for(uint8_t i=2;i<used;++i) {\n      if(line[i]<'0'||line[i]>'9') { good=false;break; }\n      candidate=uint16_t(candidate*10u+uint16_t(line[i]-'0'));\n    }\n    if(candidate>255u) good=false;\n    if(good) value=uint8_t(candidate);\n    clear();return good?Accepted:Rejected;\n  }\n};\n\n// A 20-byte image with two independent 10-byte records. Hardware adapter absent.\n// format: magic, version, uint16 generation LE, pwm, reserved0, CRC16 LE,\n//         reserved0, commit. CRC covers first six bytes. Commit is written last.\nstruct ConfigStore {\n  static uint16_t crc(const uint8_t* p,uint8_t n) {\n    uint16_t c=0xffff;\n    for(uint8_t i=0;i<n;++i) {\n      c^=p[i];for(uint8_t bit=0;bit<8;++bit)c=(c&1u)?uint16_t((c>>1)^0xa001u):uint16_t(c>>1);\n    }\n    return c;\n  }\n  static bool valid(const uint8_t* r) {\n    return r[0]==0x43 && r[1]==1 && r[5]==0 && r[8]==0 && r[9]==0xa5\n      && crc(r,6)==uint16_t(uint16_t(r[6])|(uint16_t(r[7])<<8));\n  }\n  static uint16_t generation(const uint8_t* r) { return uint16_t(uint16_t(r[2])|(uint16_t(r[3])<<8)); }\n  static int selected(const uint8_t image[20]) {\n    const bool a=valid(image),b=valid(image+10);\n    if(!a&&!b)return -1;\n    if(!a)return 1;if(!b)return 0;\n    // No generation wrap accepted: at 65535 caller must explicitly re-provision.\n    return generation(image+10)>generation(image)?1:0;\n  }\n  static bool prepare(const uint8_t image[20],uint8_t pwm,uint8_t record[10],uint8_t& target) {\n    int old=selected(image);uint16_t gen=old<0?0:generation(image+old*10);\n    if(gen==65535u)return false;\n    target=old==0?1:0;++gen;\n    record[0]=0x43;record[1]=1;record[2]=uint8_t(gen);record[3]=uint8_t(gen>>8);\n    record[4]=pwm;record[5]=0;uint16_t sum=crc(record,6);\n    record[6]=uint8_t(sum);record[7]=uint8_t(sum>>8);record[8]=0;record[9]=0xa5;\n    return true;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/RobustStation/RobustStation.ino\n#include \"Protocol.h\"\n#include <util/atomic.h> // Uno R3 AVR only, not a portable host header\nvolatile uint32_t pulses=0;\nParser parser;\nconst uint8_t pwmPin=9,qualityPin=4,pulsePin=2;\nuint8_t requested=0;\nuint32_t previousReport=0;\nvoid onPulse() { ++pulses; } // no serial, delay, allocation or storage IO in ISR\nvoid setup() {\n  Serial.begin(115200);\n  pinMode(pwmPin,OUTPUT);analogWrite(pwmPin,0);\n  pinMode(qualityPin,INPUT_PULLUP);pinMode(pulsePin,INPUT_PULLUP);\n  attachInterrupt(digitalPinToInterrupt(pulsePin),onPulse,FALLING);\n  // ConfigStore is tested as a byte-image algorithm; no EEPROM adapter is claimed.\n}\nvoid loop() {\n  uint32_t now=uint32_t(millis());\n  if(parser.tick(now)==Parser::TimedOut)requested=0;\n  // Fairness budget: consume at most eight serial bytes per loop, never wait for LF.\n  for(uint8_t n=0;n<8 && Serial.available()>0;++n) {\n    int received=Serial.read();if(received<0)break;\n    Parser::Result result=parser.feed(now,char(received));\n    if(result==Parser::Accepted)requested=parser.value;\n    else if(result==Parser::Rejected)requested=0;\n  }\n  const bool quality=digitalRead(qualityPin)==LOW;\n  analogWrite(pwmPin,quality?requested:0);\n  if(uint32_t(now-previousReport)>=500u) {\n    previousReport=now;\n    uint32_t snapshot;\n    ATOMIC_BLOCK(ATOMIC_RESTORESTATE) { snapshot=pulses; }\n    Serial.println(snapshot); // slow processing occurs after interrupts are restored\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"RobustStation/Protocol.h\"\n#include <cassert>\n#include <cstring>\n#include <iostream>\n#include <initializer_list>\nint main() {\n  Parser p;\n  const char* good=\"P=255\\n\";\n  for(unsigned i=0;i<5;++i)assert(p.feed(i,good[i])==Parser::None);\n  assert(p.feed(5,'\\n')==Parser::Accepted&&p.value==255);\n  for(const char* bad:{\"P=256\\n\",\"P=01\\n\",\"P=-1\\n\",\"P=1\\r\\n\",\"P=111111111111\\n\",\"\\n\"}) {\n    Parser::Result r=Parser::None;\n    for(unsigned i=0;bad[i];++i)r=p.feed(10+i,bad[i]);\n    assert(r==Parser::Rejected&&p.value==255);\n  }\n  p.feed(0xfffffff0u,'P');assert(p.tick(233)==Parser::None);assert(p.tick(234)==Parser::TimedOut);\n  for(const char* s:{\"P=0\\n\",\"P=9\\n\"})for(unsigned i=0;s[i];++i)p.feed(300+i,s[i]);\n  assert(p.value==9);\n  uint8_t original[20];std::memset(original,0xff,20);\n  uint8_t r[10],target=0;assert(ConfigStore::prepare(original,80,r,target));\n  std::memcpy(original+target*10,r,10);assert(ConfigStore::selected(original)==0);\n  assert(ConfigStore::prepare(original,200,r,target)&&target==1);\n  for(unsigned cut=0;cut<=11;++cut) {\n    uint8_t copy[20];std::memcpy(copy,original,20);\n    if(cut>0)copy[19]=0; // invalidate target first, then data, then commit last\n    for(unsigned i=0;i<9&&i+1<cut;++i)copy[10+i]=r[i];\n    if(cut==11)copy[19]=0xa5;\n    int selected=ConfigStore::selected(copy);\n    assert(selected>=0&&copy[selected*10+4]==(cut==11?200:80));\n  }\n  uint8_t corrupt[20];std::memcpy(corrupt,original,20);corrupt[4]^=1;\n  assert(ConfigStore::selected(corrupt)==-1);\n  std::cout<<\"ROBUST_STATION_EXPECTED_PASS parser_and_12_powercuts\\n\";\n}\n",
    task:
        "Envoyer P=0LF,P=255LFet P=256LF,puis une trame fractionnée,sans LF,avec CR et une trop longue. Tester249/250ms autour du rollover. Comparer statut,valeur et consigne effective; refuser une trame doit couper la consigne sans publier sa valeur.",
    example:
        "// FILE: projects/arduino/RobustStation/Protocol.h\n#ifndef ROBUST_STATION_PROTOCOL_H\n#define ROBUST_STATION_PROTOCOL_H\n#include <stdint.h>\n\nstruct Parser {\n  enum Result { None, Accepted, Rejected, TimedOut };\n  char line[6] = {}; // five payload bytes maximum: P=255, plus terminator\n  uint8_t used = 0, value = 0;\n  bool dropping = false, active = false;\n  uint32_t lastByte = 0;\n  void clear() { used=0;dropping=false;active=false; }\n  Result tick(uint32_t now) {\n    if(active && uint32_t(now-lastByte)>=250u) { clear();return TimedOut; }\n    return None;\n  }\n  Result feed(uint32_t now, char c) {\n    lastByte=now;active=true;\n    if(c!='\\n') {\n      if(used==5) dropping=true;\n      else if(!dropping) line[used++]=c;\n      return None;\n    }\n    bool good=!dropping && used>=3 && line[0]=='P' && line[1]=='=';\n    uint16_t candidate=0;\n    if(good && used>3 && line[2]=='0') good=false; // canonical decimal\n    if(good) for(uint8_t i=2;i<used;++i) {\n      if(line[i]<'0'||line[i]>'9') { good=false;break; }\n      candidate=uint16_t(candidate*10u+uint16_t(line[i]-'0'));\n    }\n    if(candidate>255u) good=false;\n    if(good) value=uint8_t(candidate);\n    clear();return good?Accepted:Rejected;\n  }\n};\n\n// A 20-byte image with two independent 10-byte records. Hardware adapter absent.\n// format: magic, version, uint16 generation LE, pwm, reserved0, CRC16 LE,\n//         reserved0, commit. CRC covers first six bytes. Commit is written last.\nstruct ConfigStore {\n  static uint16_t crc(const uint8_t* p,uint8_t n) {\n    uint16_t c=0xffff;\n    for(uint8_t i=0;i<n;++i) {\n      c^=p[i];for(uint8_t bit=0;bit<8;++bit)c=(c&1u)?uint16_t((c>>1)^0xa001u):uint16_t(c>>1);\n    }\n    return c;\n  }\n  static bool valid(const uint8_t* r) {\n    return r[0]==0x43 && r[1]==1 && r[5]==0 && r[8]==0 && r[9]==0xa5\n      && crc(r,6)==uint16_t(uint16_t(r[6])|(uint16_t(r[7])<<8));\n  }\n  static uint16_t generation(const uint8_t* r) { return uint16_t(uint16_t(r[2])|(uint16_t(r[3])<<8)); }\n  static int selected(const uint8_t image[20]) {\n    const bool a=valid(image),b=valid(image+10);\n    if(!a&&!b)return -1;\n    if(!a)return 1;if(!b)return 0;\n    // No generation wrap accepted: at 65535 caller must explicitly re-provision.\n    return generation(image+10)>generation(image)?1:0;\n  }\n  static bool prepare(const uint8_t image[20],uint8_t pwm,uint8_t record[10],uint8_t& target) {\n    int old=selected(image);uint16_t gen=old<0?0:generation(image+old*10);\n    if(gen==65535u)return false;\n    target=old==0?1:0;++gen;\n    record[0]=0x43;record[1]=1;record[2]=uint8_t(gen);record[3]=uint8_t(gen>>8);\n    record[4]=pwm;record[5]=0;uint16_t sum=crc(record,6);\n    record[6]=uint8_t(sum);record[7]=uint8_t(sum>>8);record[8]=0;record[9]=0xa5;\n    return true;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/RobustStation/RobustStation.ino\n#include \"Protocol.h\"\n#include <util/atomic.h> // Uno R3 AVR only, not a portable host header\nvolatile uint32_t pulses=0;\nParser parser;\nconst uint8_t pwmPin=9,qualityPin=4,pulsePin=2;\nuint8_t requested=0;\nuint32_t previousReport=0;\nvoid onPulse() { ++pulses; } // no serial, delay, allocation or storage IO in ISR\nvoid setup() {\n  Serial.begin(115200);\n  pinMode(pwmPin,OUTPUT);analogWrite(pwmPin,0);\n  pinMode(qualityPin,INPUT_PULLUP);pinMode(pulsePin,INPUT_PULLUP);\n  attachInterrupt(digitalPinToInterrupt(pulsePin),onPulse,FALLING);\n  // ConfigStore is tested as a byte-image algorithm; no EEPROM adapter is claimed.\n}\nvoid loop() {\n  uint32_t now=uint32_t(millis());\n  if(parser.tick(now)==Parser::TimedOut)requested=0;\n  // Fairness budget: consume at most eight serial bytes per loop, never wait for LF.\n  for(uint8_t n=0;n<8 && Serial.available()>0;++n) {\n    int received=Serial.read();if(received<0)break;\n    Parser::Result result=parser.feed(now,char(received));\n    if(result==Parser::Accepted)requested=parser.value;\n    else if(result==Parser::Rejected)requested=0;\n  }\n  const bool quality=digitalRead(qualityPin)==LOW;\n  analogWrite(pwmPin,quality?requested:0);\n  if(uint32_t(now-previousReport)>=500u) {\n    previousReport=now;\n    uint32_t snapshot;\n    ATOMIC_BLOCK(ATOMIC_RESTORESTATE) { snapshot=pulses; }\n    Serial.println(snapshot); // slow processing occurs after interrupts are restored\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"RobustStation/Protocol.h\"\n#include <cassert>\n#include <cstring>\n#include <iostream>\n#include <initializer_list>\nint main() {\n  Parser p;\n  const char* good=\"P=255\\n\";\n  for(unsigned i=0;i<5;++i)assert(p.feed(i,good[i])==Parser::None);\n  assert(p.feed(5,'\\n')==Parser::Accepted&&p.value==255);\n  for(const char* bad:{\"P=256\\n\",\"P=01\\n\",\"P=-1\\n\",\"P=1\\r\\n\",\"P=111111111111\\n\",\"\\n\"}) {\n    Parser::Result r=Parser::None;\n    for(unsigned i=0;bad[i];++i)r=p.feed(10+i,bad[i]);\n    assert(r==Parser::Rejected&&p.value==255);\n  }\n  p.feed(0xfffffff0u,'P');assert(p.tick(233)==Parser::None);assert(p.tick(234)==Parser::TimedOut);\n  for(const char* s:{\"P=0\\n\",\"P=9\\n\"})for(unsigned i=0;s[i];++i)p.feed(300+i,s[i]);\n  assert(p.value==9);\n  uint8_t original[20];std::memset(original,0xff,20);\n  uint8_t r[10],target=0;assert(ConfigStore::prepare(original,80,r,target));\n  std::memcpy(original+target*10,r,10);assert(ConfigStore::selected(original)==0);\n  assert(ConfigStore::prepare(original,200,r,target)&&target==1);\n  for(unsigned cut=0;cut<=11;++cut) {\n    uint8_t copy[20];std::memcpy(copy,original,20);\n    if(cut>0)copy[19]=0; // invalidate target first, then data, then commit last\n    for(unsigned i=0;i<9&&i+1<cut;++i)copy[10+i]=r[i];\n    if(cut==11)copy[19]=0xa5;\n    int selected=ConfigStore::selected(copy);\n    assert(selected>=0&&copy[selected*10+4]==(cut==11?200:80));\n  }\n  uint8_t corrupt[20];std::memcpy(corrupt,original,20);corrupt[4]^=1;\n  assert(ConfigStore::selected(corrupt)==-1);\n  std::cout<<\"ROBUST_STATION_EXPECTED_PASS parser_and_12_powercuts\\n\";\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "arduino · Laboratoire de référence et diagnostic",
    objectives: [
      "Pourquoi consommer seulement les bytes disponibles ?",
      "P=01LF respecte-t-il la grammaire ?",
      "Que représente PWM128sur255 ?",
    ],
    sections: [
      LessonSection(
        "C++ et octets repris localement",
        "struct regroupe champs et fonctions. enum donne un nom à None, Accepted, Rejected et TimedOut. char représente ici un octet ; char line[6] réserve un tableau fixe dont les indices commencent à zéro. used reste entre0et5 avant toute écriture. Vérifier chaque caractère entre les chiffres ASCII0et9, puis construire candidate=10*candidate+digit en uint16. La valeur uint8 est publiée seulement après la garde candidate<=255. Ces notions sont expliquées ici sans cours C++ préalable.",
        code: "",
      ),
      LessonSection(
        "Non-blocage et reprise",
        "Serial.available donne les bytes déjà arrivés. Serial.read renvoie un int pour pouvoir signaler une absence ; vérifier received<0 avant la conversion en char. Le budget de huit octets partage loop avec les autres tâches. Il ne garantit pas un buffer infini : un producteur trop rapide peut encore déborder RX. À249ms sans octet la trame reste ouverte, à250ms elle est abandonnée. Une nouvelle trame P=9 suivie de LF doit ensuite réussir.",
        code: "",
      ),
      LessonSection(
        "PWM et limites de bus",
        "Les256 commandes valides et dix formes invalides sont comparées dans le modèle. La qualité reste indépendante de la valeur demandée. I2C requestFrom demande des bytes à lire via available/read ; contrôler le nombre effectivement reçu. SPI peut remplacer le buffer en place par la réponse. Le manuel du périphérique et le cœur Arduino doivent fixer adressage, timeout et fraîcheur. Aucun transfert bus réel n’est revendiqué.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "P=01LF respecte-t-il la grammaire ?",
        [
          "Oui,001et1sont canoniques",
          "Non,zéro initial superflu est refusé",
          "Seulement en PWM",
        ],
        1,
        "Le contrat choisi impose la forme décimale canonique.",
      ),
      QuizQuestion(
        "Que représente PWM128sur255 ?",
        [
          "Une fraction demandée≈50,2%,pas une mesure de tension garantie",
          "128volts",
          "Un courant de128ampères",
        ],
        0,
        "PWMcodeun rapport cyclique; les caractéristiques électriques demandent leur propre validation.",
      ),
    ],
    independentPractice:
        "Limiter le budget à quatre octets par loop et calculer le débit nécessaire pour ne pas déborder RX à115200bauds. Ajouter une réponse bornée sans Serial.print dans l’ISR. Documenter l’absence de test physique.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Arduino C++",
    documentTopics: [
      "arduino-manual-00d36fa34d50f1a952cf",
      "arduino-manual-a51710326a263f5c8164",
      "arduino-manual-17f4e75ebae0dc0a674f",
      "arduino-manual-6b4f639b6d9dd0259e24",
      "arduino-manual-1020c48606a5dfcd3cd5",
      "arduino-manual-09c17d33f997c8327b6e",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "arduino-hw-atomic-config",
    title: "Snapshot ISR et configuration à deux slots sous coupure",
    body:
        "Sur un AVR à huit bits, lire un compteur32bits peut demander plusieurs accès. Une ISR peut modifier le compteur entre deux octets : lors du passage255→256, le bas FF ancien et le haut01 nouveau forment511, une valeur qui n’a jamais existé. volatile ne rend pas cette lecture atomique. L’ISR fournie reste courte et incrémente seulement pulses. La boucle en copie un snapshot cohérent puis l’affiche hors de la section protégée.\n\nATOMIC_BLOCK(ATOMIC_RESTORESTATE) restaure l’état d’interruption précédent de l’appelant. Le bloc peut entourer plusieurs instructions ; la phrase simplifiée du manuel parlant d’une seule opération MCU ne doit pas devenir une garantie. Un appel inconditionnel à interrupts après noInterrupts peut réactiver des interruptions volontairement désactivées auparavant. Le cœur, la version avr-libc et la compilation AVR restent à vérifier. Le contre-exemple Python explique un entrelacement, sans mesurer une ISR réelle.\n\nConfigStore manipule une image de20octets, deux slots de10octets. Chaque slot contient magic, version, génération16bits, PWM, CRC16 et marqueur commit. Invalider le slot cible, écrire son corps puis commit en dernier préserve l’ancienne configuration pendant la mise à jour. Une coupure avant commit doit garder l’ancien PWM ; après commit, le nouveau. À65535 une nouvelle génération est refusée sans wrap. L’algorithme est écrit et éprouvé sur bytes ; le pilote EEPROM et ses garanties d’atomicité, flush et endurance restent ouverts.",
    question: "volatile garantit-il une lecture32bits atomique sur AVR8bits ?",
    answers: [
      "Oui",
      "Non, plusieurs accès peuvent être interrompus",
      "Seulement avec Serial",
    ],
    correct: 1,
    explanation: "La visibilité des accès et leur atomicité sont distinctes.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/arduino/RobustStation/Protocol.h\n#ifndef ROBUST_STATION_PROTOCOL_H\n#define ROBUST_STATION_PROTOCOL_H\n#include <stdint.h>\n\nstruct Parser {\n  enum Result { None, Accepted, Rejected, TimedOut };\n  char line[6] = {}; // five payload bytes maximum: P=255, plus terminator\n  uint8_t used = 0, value = 0;\n  bool dropping = false, active = false;\n  uint32_t lastByte = 0;\n  void clear() { used=0;dropping=false;active=false; }\n  Result tick(uint32_t now) {\n    if(active && uint32_t(now-lastByte)>=250u) { clear();return TimedOut; }\n    return None;\n  }\n  Result feed(uint32_t now, char c) {\n    lastByte=now;active=true;\n    if(c!='\\n') {\n      if(used==5) dropping=true;\n      else if(!dropping) line[used++]=c;\n      return None;\n    }\n    bool good=!dropping && used>=3 && line[0]=='P' && line[1]=='=';\n    uint16_t candidate=0;\n    if(good && used>3 && line[2]=='0') good=false; // canonical decimal\n    if(good) for(uint8_t i=2;i<used;++i) {\n      if(line[i]<'0'||line[i]>'9') { good=false;break; }\n      candidate=uint16_t(candidate*10u+uint16_t(line[i]-'0'));\n    }\n    if(candidate>255u) good=false;\n    if(good) value=uint8_t(candidate);\n    clear();return good?Accepted:Rejected;\n  }\n};\n\n// A 20-byte image with two independent 10-byte records. Hardware adapter absent.\n// format: magic, version, uint16 generation LE, pwm, reserved0, CRC16 LE,\n//         reserved0, commit. CRC covers first six bytes. Commit is written last.\nstruct ConfigStore {\n  static uint16_t crc(const uint8_t* p,uint8_t n) {\n    uint16_t c=0xffff;\n    for(uint8_t i=0;i<n;++i) {\n      c^=p[i];for(uint8_t bit=0;bit<8;++bit)c=(c&1u)?uint16_t((c>>1)^0xa001u):uint16_t(c>>1);\n    }\n    return c;\n  }\n  static bool valid(const uint8_t* r) {\n    return r[0]==0x43 && r[1]==1 && r[5]==0 && r[8]==0 && r[9]==0xa5\n      && crc(r,6)==uint16_t(uint16_t(r[6])|(uint16_t(r[7])<<8));\n  }\n  static uint16_t generation(const uint8_t* r) { return uint16_t(uint16_t(r[2])|(uint16_t(r[3])<<8)); }\n  static int selected(const uint8_t image[20]) {\n    const bool a=valid(image),b=valid(image+10);\n    if(!a&&!b)return -1;\n    if(!a)return 1;if(!b)return 0;\n    // No generation wrap accepted: at 65535 caller must explicitly re-provision.\n    return generation(image+10)>generation(image)?1:0;\n  }\n  static bool prepare(const uint8_t image[20],uint8_t pwm,uint8_t record[10],uint8_t& target) {\n    int old=selected(image);uint16_t gen=old<0?0:generation(image+old*10);\n    if(gen==65535u)return false;\n    target=old==0?1:0;++gen;\n    record[0]=0x43;record[1]=1;record[2]=uint8_t(gen);record[3]=uint8_t(gen>>8);\n    record[4]=pwm;record[5]=0;uint16_t sum=crc(record,6);\n    record[6]=uint8_t(sum);record[7]=uint8_t(sum>>8);record[8]=0;record[9]=0xa5;\n    return true;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/RobustStation/RobustStation.ino\n#include \"Protocol.h\"\n#include <util/atomic.h> // Uno R3 AVR only, not a portable host header\nvolatile uint32_t pulses=0;\nParser parser;\nconst uint8_t pwmPin=9,qualityPin=4,pulsePin=2;\nuint8_t requested=0;\nuint32_t previousReport=0;\nvoid onPulse() { ++pulses; } // no serial, delay, allocation or storage IO in ISR\nvoid setup() {\n  Serial.begin(115200);\n  pinMode(pwmPin,OUTPUT);analogWrite(pwmPin,0);\n  pinMode(qualityPin,INPUT_PULLUP);pinMode(pulsePin,INPUT_PULLUP);\n  attachInterrupt(digitalPinToInterrupt(pulsePin),onPulse,FALLING);\n  // ConfigStore is tested as a byte-image algorithm; no EEPROM adapter is claimed.\n}\nvoid loop() {\n  uint32_t now=uint32_t(millis());\n  if(parser.tick(now)==Parser::TimedOut)requested=0;\n  // Fairness budget: consume at most eight serial bytes per loop, never wait for LF.\n  for(uint8_t n=0;n<8 && Serial.available()>0;++n) {\n    int received=Serial.read();if(received<0)break;\n    Parser::Result result=parser.feed(now,char(received));\n    if(result==Parser::Accepted)requested=parser.value;\n    else if(result==Parser::Rejected)requested=0;\n  }\n  const bool quality=digitalRead(qualityPin)==LOW;\n  analogWrite(pwmPin,quality?requested:0);\n  if(uint32_t(now-previousReport)>=500u) {\n    previousReport=now;\n    uint32_t snapshot;\n    ATOMIC_BLOCK(ATOMIC_RESTORESTATE) { snapshot=pulses; }\n    Serial.println(snapshot); // slow processing occurs after interrupts are restored\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"RobustStation/Protocol.h\"\n#include <cassert>\n#include <cstring>\n#include <iostream>\n#include <initializer_list>\nint main() {\n  Parser p;\n  const char* good=\"P=255\\n\";\n  for(unsigned i=0;i<5;++i)assert(p.feed(i,good[i])==Parser::None);\n  assert(p.feed(5,'\\n')==Parser::Accepted&&p.value==255);\n  for(const char* bad:{\"P=256\\n\",\"P=01\\n\",\"P=-1\\n\",\"P=1\\r\\n\",\"P=111111111111\\n\",\"\\n\"}) {\n    Parser::Result r=Parser::None;\n    for(unsigned i=0;bad[i];++i)r=p.feed(10+i,bad[i]);\n    assert(r==Parser::Rejected&&p.value==255);\n  }\n  p.feed(0xfffffff0u,'P');assert(p.tick(233)==Parser::None);assert(p.tick(234)==Parser::TimedOut);\n  for(const char* s:{\"P=0\\n\",\"P=9\\n\"})for(unsigned i=0;s[i];++i)p.feed(300+i,s[i]);\n  assert(p.value==9);\n  uint8_t original[20];std::memset(original,0xff,20);\n  uint8_t r[10],target=0;assert(ConfigStore::prepare(original,80,r,target));\n  std::memcpy(original+target*10,r,10);assert(ConfigStore::selected(original)==0);\n  assert(ConfigStore::prepare(original,200,r,target)&&target==1);\n  for(unsigned cut=0;cut<=11;++cut) {\n    uint8_t copy[20];std::memcpy(copy,original,20);\n    if(cut>0)copy[19]=0; // invalidate target first, then data, then commit last\n    for(unsigned i=0;i<9&&i+1<cut;++i)copy[10+i]=r[i];\n    if(cut==11)copy[19]=0xa5;\n    int selected=ConfigStore::selected(copy);\n    assert(selected>=0&&copy[selected*10+4]==(cut==11?200:80));\n  }\n  uint8_t corrupt[20];std::memcpy(corrupt,original,20);corrupt[4]^=1;\n  assert(ConfigStore::selected(corrupt)==-1);\n  std::cout<<\"ROBUST_STATION_EXPECTED_PASS parser_and_12_powercuts\\n\";\n}\n",
    task:
        "Reproduire la lecture déchirée255→256 et expliquer les deux snapshots cohérents possibles. Tester les douze frontières du commit, magic/version/réservés/CRC/génération et la reprise. Après une génération épuisée, vérifier que les vingt octets sont inchangés.",
    example:
        "// FILE: projects/arduino/RobustStation/Protocol.h\n#ifndef ROBUST_STATION_PROTOCOL_H\n#define ROBUST_STATION_PROTOCOL_H\n#include <stdint.h>\n\nstruct Parser {\n  enum Result { None, Accepted, Rejected, TimedOut };\n  char line[6] = {}; // five payload bytes maximum: P=255, plus terminator\n  uint8_t used = 0, value = 0;\n  bool dropping = false, active = false;\n  uint32_t lastByte = 0;\n  void clear() { used=0;dropping=false;active=false; }\n  Result tick(uint32_t now) {\n    if(active && uint32_t(now-lastByte)>=250u) { clear();return TimedOut; }\n    return None;\n  }\n  Result feed(uint32_t now, char c) {\n    lastByte=now;active=true;\n    if(c!='\\n') {\n      if(used==5) dropping=true;\n      else if(!dropping) line[used++]=c;\n      return None;\n    }\n    bool good=!dropping && used>=3 && line[0]=='P' && line[1]=='=';\n    uint16_t candidate=0;\n    if(good && used>3 && line[2]=='0') good=false; // canonical decimal\n    if(good) for(uint8_t i=2;i<used;++i) {\n      if(line[i]<'0'||line[i]>'9') { good=false;break; }\n      candidate=uint16_t(candidate*10u+uint16_t(line[i]-'0'));\n    }\n    if(candidate>255u) good=false;\n    if(good) value=uint8_t(candidate);\n    clear();return good?Accepted:Rejected;\n  }\n};\n\n// A 20-byte image with two independent 10-byte records. Hardware adapter absent.\n// format: magic, version, uint16 generation LE, pwm, reserved0, CRC16 LE,\n//         reserved0, commit. CRC covers first six bytes. Commit is written last.\nstruct ConfigStore {\n  static uint16_t crc(const uint8_t* p,uint8_t n) {\n    uint16_t c=0xffff;\n    for(uint8_t i=0;i<n;++i) {\n      c^=p[i];for(uint8_t bit=0;bit<8;++bit)c=(c&1u)?uint16_t((c>>1)^0xa001u):uint16_t(c>>1);\n    }\n    return c;\n  }\n  static bool valid(const uint8_t* r) {\n    return r[0]==0x43 && r[1]==1 && r[5]==0 && r[8]==0 && r[9]==0xa5\n      && crc(r,6)==uint16_t(uint16_t(r[6])|(uint16_t(r[7])<<8));\n  }\n  static uint16_t generation(const uint8_t* r) { return uint16_t(uint16_t(r[2])|(uint16_t(r[3])<<8)); }\n  static int selected(const uint8_t image[20]) {\n    const bool a=valid(image),b=valid(image+10);\n    if(!a&&!b)return -1;\n    if(!a)return 1;if(!b)return 0;\n    // No generation wrap accepted: at 65535 caller must explicitly re-provision.\n    return generation(image+10)>generation(image)?1:0;\n  }\n  static bool prepare(const uint8_t image[20],uint8_t pwm,uint8_t record[10],uint8_t& target) {\n    int old=selected(image);uint16_t gen=old<0?0:generation(image+old*10);\n    if(gen==65535u)return false;\n    target=old==0?1:0;++gen;\n    record[0]=0x43;record[1]=1;record[2]=uint8_t(gen);record[3]=uint8_t(gen>>8);\n    record[4]=pwm;record[5]=0;uint16_t sum=crc(record,6);\n    record[6]=uint8_t(sum);record[7]=uint8_t(sum>>8);record[8]=0;record[9]=0xa5;\n    return true;\n  }\n};\n#endif\n\n\n// FILE: projects/arduino/RobustStation/RobustStation.ino\n#include \"Protocol.h\"\n#include <util/atomic.h> // Uno R3 AVR only, not a portable host header\nvolatile uint32_t pulses=0;\nParser parser;\nconst uint8_t pwmPin=9,qualityPin=4,pulsePin=2;\nuint8_t requested=0;\nuint32_t previousReport=0;\nvoid onPulse() { ++pulses; } // no serial, delay, allocation or storage IO in ISR\nvoid setup() {\n  Serial.begin(115200);\n  pinMode(pwmPin,OUTPUT);analogWrite(pwmPin,0);\n  pinMode(qualityPin,INPUT_PULLUP);pinMode(pulsePin,INPUT_PULLUP);\n  attachInterrupt(digitalPinToInterrupt(pulsePin),onPulse,FALLING);\n  // ConfigStore is tested as a byte-image algorithm; no EEPROM adapter is claimed.\n}\nvoid loop() {\n  uint32_t now=uint32_t(millis());\n  if(parser.tick(now)==Parser::TimedOut)requested=0;\n  // Fairness budget: consume at most eight serial bytes per loop, never wait for LF.\n  for(uint8_t n=0;n<8 && Serial.available()>0;++n) {\n    int received=Serial.read();if(received<0)break;\n    Parser::Result result=parser.feed(now,char(received));\n    if(result==Parser::Accepted)requested=parser.value;\n    else if(result==Parser::Rejected)requested=0;\n  }\n  const bool quality=digitalRead(qualityPin)==LOW;\n  analogWrite(pwmPin,quality?requested:0);\n  if(uint32_t(now-previousReport)>=500u) {\n    previousReport=now;\n    uint32_t snapshot;\n    ATOMIC_BLOCK(ATOMIC_RESTORESTATE) { snapshot=pulses; }\n    Serial.println(snapshot); // slow processing occurs after interrupts are restored\n  }\n}\n\n\n// FILE: projects/arduino/host_test.cpp\n#include \"RobustStation/Protocol.h\"\n#include <cassert>\n#include <cstring>\n#include <iostream>\n#include <initializer_list>\nint main() {\n  Parser p;\n  const char* good=\"P=255\\n\";\n  for(unsigned i=0;i<5;++i)assert(p.feed(i,good[i])==Parser::None);\n  assert(p.feed(5,'\\n')==Parser::Accepted&&p.value==255);\n  for(const char* bad:{\"P=256\\n\",\"P=01\\n\",\"P=-1\\n\",\"P=1\\r\\n\",\"P=111111111111\\n\",\"\\n\"}) {\n    Parser::Result r=Parser::None;\n    for(unsigned i=0;bad[i];++i)r=p.feed(10+i,bad[i]);\n    assert(r==Parser::Rejected&&p.value==255);\n  }\n  p.feed(0xfffffff0u,'P');assert(p.tick(233)==Parser::None);assert(p.tick(234)==Parser::TimedOut);\n  for(const char* s:{\"P=0\\n\",\"P=9\\n\"})for(unsigned i=0;s[i];++i)p.feed(300+i,s[i]);\n  assert(p.value==9);\n  uint8_t original[20];std::memset(original,0xff,20);\n  uint8_t r[10],target=0;assert(ConfigStore::prepare(original,80,r,target));\n  std::memcpy(original+target*10,r,10);assert(ConfigStore::selected(original)==0);\n  assert(ConfigStore::prepare(original,200,r,target)&&target==1);\n  for(unsigned cut=0;cut<=11;++cut) {\n    uint8_t copy[20];std::memcpy(copy,original,20);\n    if(cut>0)copy[19]=0; // invalidate target first, then data, then commit last\n    for(unsigned i=0;i<9&&i+1<cut;++i)copy[10+i]=r[i];\n    if(cut==11)copy[19]=0xa5;\n    int selected=ConfigStore::selected(copy);\n    assert(selected>=0&&copy[selected*10+4]==(cut==11?200:80));\n  }\n  uint8_t corrupt[20];std::memcpy(corrupt,original,20);corrupt[4]^=1;\n  assert(ConfigStore::selected(corrupt)==-1);\n  std::cout<<\"ROBUST_STATION_EXPECTED_PASS parser_and_12_powercuts\\n\";\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "arduino · Laboratoire de référence et diagnostic",
    objectives: [
      "volatile garantit-il une lecture32bits atomique sur AVR8bits ?",
      "Pourquoi écrire le marqueur commit en dernier ?",
      "Le CRC16 garantit-il une authenticité ?",
    ],
    sections: [
      LessonSection(
        "Format des enregistrements",
        "Un uint8 contient0..255. Deux octets en little-endian codent la génération16bits. Le CRC16 Modbus commence à FFFF et utilise le polynôme réfléchi A001 ; la référence connue123456789 donne4B37. Il détecte les corruptions de la fixture, sans authentifier un auteur ni exclure toute collision. selected examine magic/version/réservés/CRC/commit, puis la génération. À égalité, la règle déterministe choisit le premier slot.",
        code: "",
      ),
      LessonSection(
        "Préparer, écrire et subir une coupure",
        "prepare produit un candidat et une cible sans modifier le stockage. L’adaptateur futur doit invalider le commit cible, écrire les neuf premiers bytes et terminer par A5. Le banc parcourt douze frontières d’opérations : avant invalidation, après invalidation, puis chaque écriture et commit. Ancien PWM80 avant commit, nouveau PWM200 après. Les80 mutations d’un bit dans un record sont refusées ; deux slots invalides signifient configuration absente.",
        code: "",
      ),
      LessonSection(
        "Preuve et matériel distincts",
        "Le pilote host_test.cpp vise C++17 sans header AVR ; le sketch exige util/atomic.h pour Uno R3. Le portable C++ déjà bloqué4551 n’est pas relancé. Le modèle Python compare bytes, CRC, coupures et génération épuisée ; aucun stockage réel n’est écrit. Une opération explicite de sauvegarde après changement doit encore être reliée au manuel du support, à sa durée et à son endurance.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Pourquoi écrire le marqueur commit en dernier ?",
        [
          "Pour ne sélectionner que le record dont le corps validé est publié",
          "Pour accélérer le processeur",
          "Pour authentifier le propriétaire",
        ],
        0,
        "Un commit invalide empêche la sélection d’une écriture incomplète. La garantie d’écriture d’octet du support reste à établir.",
      ),
      QuizQuestion(
        "Le CRC16 garantit-il une authenticité ?",
        [
          "Oui, contre tout adversaire",
          "Non, c’est un contrôle de corruption avec des collisions possibles",
          "Il remplace le numéro de version",
        ],
        1,
        "Le CRC n’est ni une MAC ni une signature.",
      ),
    ],
    independentPractice:
        "Corrompre le record le plus récent et vérifier le repli sur l’ancien, puis corrompre les deux pour obtenir un défaut explicite. Définir un re-provisionnement à65535 qui conserve le dernier réglage valide avant une action autorisée.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Arduino C++",
    documentTopics: [
      "arduino-manual-9691728a6586a6b4affa",
      "arduino-manual-91f9360186613753b2dc",
      "arduino-manual-af658529feb3c7aa551d",
      "arduino-manual-a55f5e0bb39b0b80cf5e",
      "https://raw.githubusercontent.com/avrdudes/avr-libc/befdbf15a46bb91241a9462bc17f3ad6ae16cc43/include/util/atomic.h",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "plc-hw-scaled-regulator",
    title: "Mesure qualifiée et régulation saturée sur deux instances",
    body:
        "Une mesure valide ne se réduit pas à un nombre plausible. Ce laboratoire met à l’échelle Raw400..3600 vers0..1000, vérifie une qualité indépendante, exige Age<500ms et borne la consigne. Une invalidité coupe la commande et remet l’intégrale à zéro dans le scan, même sans nouvel événement SampleTick. La dernière valeur de diagnostic peut rester visible, mais ne doit plus commander.\n\nLe calcul PI pédagogique utilise Kp=2 et Ki=1 par événement. R_TRIG est appelé à chaque scan ; une entrée Tick maintenue haute ne répète pas l’intégration. Le candidat d’intégrale est borné et refusé s’il pousse encore dans une saturation. Command reste entre0et1000. La cadence doit être maîtrisée pour en déduire un comportement temporel ; les huit lignes de fixture ne prouvent aucune stabilité de boucle physique.\n\nLes deux instances A et B gardent des mémoires séparées. Le programme ST fourni compare chaque sortie et conserve huit observations ; l’attendu natif reste non exécuté. Le README joint explique les unités, les calculs, les cas limites et les obligations de reprise.",
    question:
        "Une donnée plausible suffit-elle si Age=500ms et la règle est Age<500ms ?",
    answers: ["Oui", "Non,elle est périmée", "Oui si le type est DINT"],
    correct: 1,
    explanation:
        "La validité associe plage,qualité et âge ; la frontière500est exclue.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/plc/FB_QualityRegulator.st\nFUNCTION_BLOCK FB_QualityRegulator\nVAR_INPUT\n    Raw : DINT;\n    Quality : BOOL;\n    Age : TIME;\n    Setpoint : DINT;\n    SampleTick : BOOL;\n    Stop : BOOL;\n    Reset : BOOL;\nEND_VAR\nVAR_OUTPUT\n    MeasurementValid : BOOL;\n    Value : DINT := 0;\n    Command : DINT := 0;\n    Integral : DINT := 0;\nEND_VAR\nVAR\n    TickEdge : R_TRIG;\n    Error : DINT;\n    Candidate : DINT;\n    Trial : DINT;\nEND_VAR\n\nTickEdge(CLK := SampleTick); (* every scan, including Stop/Reset/invalid data *)\nMeasurementValid := Quality AND (Raw >= 400) AND (Raw <= 3600)\n                    AND (Age < T#500ms) AND (Setpoint >= 0) AND (Setpoint <= 1000);\nIF MeasurementValid THEN Value := ((Raw - 400) * 1000) / 3200; END_IF;\nIF Reset OR Stop OR NOT MeasurementValid THEN\n    Integral := 0;\n    Command := 0;\nELSIF TickEdge.Q THEN\n    Error := Setpoint - Value;\n    Candidate := Integral + Error;\n    IF Candidate > 2000 THEN Candidate := 2000; END_IF;\n    IF Candidate < -2000 THEN Candidate := -2000; END_IF;\n    Trial := 2 * Error + Candidate;\n    (* Conditional integration: do not integrate farther into saturation. *)\n    IF NOT (((Trial > 1000) AND (Error > 0)) OR ((Trial < 0) AND (Error < 0))) THEN\n        Integral := Candidate;\n    END_IF;\n    Command := 2 * Error + Integral;\n    IF Command > 1000 THEN Command := 1000; END_IF;\n    IF Command < 0 THEN Command := 0; END_IF;\nEND_IF;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_Test.st\nPROGRAM PLC_Test\nVAR\n    A : FB_QualityRegulator;\n    B : FB_QualityRegulator;\n    Scan : INT := 0;\n    Finished : BOOL := FALSE;\n    Failed : BOOL := FALSE;\n    RawA : DINT := 2000;\n    AgeA : TIME := T#0ms;\n    QualityA : BOOL := TRUE;\n    TargetA : DINT := 800;\n    Tick : BOOL := FALSE;\n    ResetA : BOOL := FALSE;\n    ExpectedCommand : ARRAY[0..7] OF DINT := [0,900,900,1000,0,0,0,1000];\n    ExpectedIntegral : ARRAY[0..7] OF DINT := [0,300,300,300,0,0,0,0];\n    TraceValue : ARRAY[0..7] OF DINT;\n    TraceCommand : ARRAY[0..7] OF DINT;\n    TraceIntegral : ARRAY[0..7] OF DINT;\nEND_VAR\n\nIF NOT Finished THEN\n    CASE Scan OF\n        0: ResetA := TRUE;\n        1: ResetA := FALSE; Tick := TRUE;\n        2: Tick := FALSE;\n        3: Tick := TRUE; TargetA := 1000;\n        4: Tick := FALSE; QualityA := FALSE;\n        5: Tick := TRUE; QualityA := TRUE; RawA := 3600; AgeA := T#499ms; TargetA := 800;\n        6: Tick := FALSE; AgeA := T#500ms;\n        7: Tick := TRUE; AgeA := T#0ms; RawA := 400; TargetA := 500;\n    END_CASE;\n    A(Raw := RawA, Quality := QualityA, Age := AgeA, Setpoint := TargetA,\n      SampleTick := Tick, Stop := FALSE, Reset := ResetA);\n    B(Raw := 400, Quality := TRUE, Age := T#0ms, Setpoint := 0,\n      SampleTick := Tick, Stop := FALSE, Reset := (Scan = 0));\n    TraceValue[Scan] := A.Value;\n    TraceCommand[Scan] := A.Command;\n    TraceIntegral[Scan] := A.Integral;\n    IF (A.Command <> ExpectedCommand[Scan]) OR (A.Integral <> ExpectedIntegral[Scan])\n       OR (B.Command <> 0) OR (B.Integral <> 0) THEN Failed := TRUE; END_IF;\n    IF Scan = 7 THEN Finished := TRUE; ELSE Scan := Scan + 1; END_IF;\nEND_IF;\nEND_PROGRAM\n",
    task:
        "Prédire puis comparer les huit observations du PLC_Test. Tester les bornes Raw399/400/3600/3601, Age499/500 et deux instances indépendantes. Exiger la coupure de Command sans attendre un nouveau Tick. Conserver chaque entrée et sortie attendue.",
    example:
        "// FILE: projects/plc/FB_QualityRegulator.st\nFUNCTION_BLOCK FB_QualityRegulator\nVAR_INPUT\n    Raw : DINT;\n    Quality : BOOL;\n    Age : TIME;\n    Setpoint : DINT;\n    SampleTick : BOOL;\n    Stop : BOOL;\n    Reset : BOOL;\nEND_VAR\nVAR_OUTPUT\n    MeasurementValid : BOOL;\n    Value : DINT := 0;\n    Command : DINT := 0;\n    Integral : DINT := 0;\nEND_VAR\nVAR\n    TickEdge : R_TRIG;\n    Error : DINT;\n    Candidate : DINT;\n    Trial : DINT;\nEND_VAR\n\nTickEdge(CLK := SampleTick); (* every scan, including Stop/Reset/invalid data *)\nMeasurementValid := Quality AND (Raw >= 400) AND (Raw <= 3600)\n                    AND (Age < T#500ms) AND (Setpoint >= 0) AND (Setpoint <= 1000);\nIF MeasurementValid THEN Value := ((Raw - 400) * 1000) / 3200; END_IF;\nIF Reset OR Stop OR NOT MeasurementValid THEN\n    Integral := 0;\n    Command := 0;\nELSIF TickEdge.Q THEN\n    Error := Setpoint - Value;\n    Candidate := Integral + Error;\n    IF Candidate > 2000 THEN Candidate := 2000; END_IF;\n    IF Candidate < -2000 THEN Candidate := -2000; END_IF;\n    Trial := 2 * Error + Candidate;\n    (* Conditional integration: do not integrate farther into saturation. *)\n    IF NOT (((Trial > 1000) AND (Error > 0)) OR ((Trial < 0) AND (Error < 0))) THEN\n        Integral := Candidate;\n    END_IF;\n    Command := 2 * Error + Integral;\n    IF Command > 1000 THEN Command := 1000; END_IF;\n    IF Command < 0 THEN Command := 0; END_IF;\nEND_IF;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_Test.st\nPROGRAM PLC_Test\nVAR\n    A : FB_QualityRegulator;\n    B : FB_QualityRegulator;\n    Scan : INT := 0;\n    Finished : BOOL := FALSE;\n    Failed : BOOL := FALSE;\n    RawA : DINT := 2000;\n    AgeA : TIME := T#0ms;\n    QualityA : BOOL := TRUE;\n    TargetA : DINT := 800;\n    Tick : BOOL := FALSE;\n    ResetA : BOOL := FALSE;\n    ExpectedCommand : ARRAY[0..7] OF DINT := [0,900,900,1000,0,0,0,1000];\n    ExpectedIntegral : ARRAY[0..7] OF DINT := [0,300,300,300,0,0,0,0];\n    TraceValue : ARRAY[0..7] OF DINT;\n    TraceCommand : ARRAY[0..7] OF DINT;\n    TraceIntegral : ARRAY[0..7] OF DINT;\nEND_VAR\n\nIF NOT Finished THEN\n    CASE Scan OF\n        0: ResetA := TRUE;\n        1: ResetA := FALSE; Tick := TRUE;\n        2: Tick := FALSE;\n        3: Tick := TRUE; TargetA := 1000;\n        4: Tick := FALSE; QualityA := FALSE;\n        5: Tick := TRUE; QualityA := TRUE; RawA := 3600; AgeA := T#499ms; TargetA := 800;\n        6: Tick := FALSE; AgeA := T#500ms;\n        7: Tick := TRUE; AgeA := T#0ms; RawA := 400; TargetA := 500;\n    END_CASE;\n    A(Raw := RawA, Quality := QualityA, Age := AgeA, Setpoint := TargetA,\n      SampleTick := Tick, Stop := FALSE, Reset := ResetA);\n    B(Raw := 400, Quality := TRUE, Age := T#0ms, Setpoint := 0,\n      SampleTick := Tick, Stop := FALSE, Reset := (Scan = 0));\n    TraceValue[Scan] := A.Value;\n    TraceCommand[Scan] := A.Command;\n    TraceIntegral[Scan] := A.Integral;\n    IF (A.Command <> ExpectedCommand[Scan]) OR (A.Integral <> ExpectedIntegral[Scan])\n       OR (B.Command <> 0) OR (B.Integral <> 0) THEN Failed := TRUE; END_IF;\n    IF Scan = 7 THEN Finished := TRUE; ELSE Scan := Scan + 1; END_IF;\nEND_IF;\nEND_PROGRAM\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "plc · Laboratoire de référence et diagnostic",
    objectives: [
      "Une donnée plausible suffit-elle si Age=500ms et la règle est Age<500ms ?",
      "Deux équipements doivent-ils partager une seule instance de régulation ?",
      "Que prouve le modèle Python ?",
    ],
    sections: [
      LessonSection(
        "Types et ordre du scan",
        "DINT permet les calculs signés ; BOOL représente une décision, TIME une durée. := affecte et = compare. Le calcul de la valeur se fait avant le test de contrôle. TickEdge est une instance R_TRIG propre au bloc : son appel inconditionnel conserve le niveau précédent même sous Reset ou Stop. La période n’est pas déduite du seul nombre de scans.",
        code: "",
      ),
      LessonSection(
        "Calcul et anti-windup",
        "Valeur500 et consigne800 donnent Error300, Candidate300, Trial900 : Integral300 et Command900. Consigne1000 donne Candidate800 et Trial1800 ; le candidat pousserait dans la saturation, donc Integral reste300 et Command1000. Qualité fausse annule intégrale/commande. Le produit de mise à l’échelle reste au plus3,2millions dans DINT.",
        code: "",
      ),
      LessonSection(
        "Fixture et instances",
        "Le test attend Command0,900,900,1000,0,0,0,1000 et Integral0,300,300,300,0,0,0,0. B reste à zéro. Tester Raw399/400/3600/3601, Age499/500, consignes-1/1001 et Tick maintenu. Python compare100combinaisons ; le runtime ST, la calibration, la stabilité et la rétention restent ouverts.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Deux équipements doivent-ils partager une seule instance de régulation ?",
        [
          "Non,chaque instance conserve son intégrale et son détecteur de front",
          "Oui,tout appel crée une copie",
          "Oui si les sorties ont des noms différents",
        ],
        0,
        "L’état appartient à l’instance ; deux équipements demandent deux mémoires.",
      ),
      QuizQuestion(
        "Que prouve le modèle Python ?",
        [
          "Le bus réel et sa latence",
          "Le décodage et les règles logiques dans les fixtures comparées",
          "Une certification machine",
        ],
        1,
        "Runtime ST,transport et contraintes physiques restent distincts.",
      ),
    ],
    independentPractice:
        "Maintenir Tick haut cinq scans puis produire une nouvelle montée. Comparer l’intégrale avant/après. Retirer temporairement la garde anti-windup et comparer la reprise après saturation ; restaurer puis consigner les limites de stabilité physique.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Structured Text",
    documentTopics: [
      "plc-manual-80a238b0b253452b17b0",
      "plc-manual-259af49459517e65a87c",
      "https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html",
    ],
    supplementaryPractice: false,
  ),
  Lesson(
    id: "plc-hw-register-freshness-restart",
    title: "Registres, fraîcheur et dossier de reprise du programme",
    body:
        "Une table de registres décrit types, ordre des octets, plages et qualité. Le contrat synthétique fourni utilise Raw uint16, Quality0/1, AgeMs uint16 et Setpoint int16 en big-endian. Les huit bytes07d0 0001 01f4 ffff donnent2000,true,500ms,-1 : la mesure est refusée malgré une valeur brute plausible. Une trame tronquée ou Quality2 est refusée avant contrôle.\n\nUn offset PDU à partir de zéro ne se confond pas avec le label humain40001. FC03 et FC04 ne lisent pas les mêmes familles de registres ; adresse, polling, timeout et correspondance doivent être vérifiés dans le manuel du périphérique. Le manuel Arduino PLC IDE lu est identifié comme tel, distinct du runtime CODESYS. Aucun client Modbus, CAN ou Cloud n’est implémenté ou exécuté ici.\n\nAge doit être mesuré depuis la dernière réception locale par un adaptateur fiable. Réutiliser indéfiniment un champ distant Age=0 ne prouve pas la fraîcheur. Le redémarrage demande Reset et requalification ; une politique RETAIN aurait d’autres obligations. Le dossier garde ces sources d’entrée, timestamps, versions, traces et limites, en complément des séquences TON et convoyeur R2.",
    question:
        "Les octets big-endian ffff lus comme int16 donnent quelle consigne ?",
    answers: [
      "65535 dans tous les types",
      "-1 ; elle est hors de la plage 0..1000 de cet atelier",
      "0 car une conversion efface le signe",
    ],
    correct: 1,
    explanation:
        "Le motif 0xffff vaut -1 en complément à deux signé sur seize bits, mais 65535 en uint16. Le type déclaré fait partie du contrat avant la vérification de plage.",
    starter:
        "// Construire depuis le contrat et les fixtures avant de consulter la solution complète.",
    solution:
        "// FILE: projects/plc/FB_QualityRegulator.st\nFUNCTION_BLOCK FB_QualityRegulator\nVAR_INPUT\n    Raw : DINT;\n    Quality : BOOL;\n    Age : TIME;\n    Setpoint : DINT;\n    SampleTick : BOOL;\n    Stop : BOOL;\n    Reset : BOOL;\nEND_VAR\nVAR_OUTPUT\n    MeasurementValid : BOOL;\n    Value : DINT := 0;\n    Command : DINT := 0;\n    Integral : DINT := 0;\nEND_VAR\nVAR\n    TickEdge : R_TRIG;\n    Error : DINT;\n    Candidate : DINT;\n    Trial : DINT;\nEND_VAR\n\nTickEdge(CLK := SampleTick); (* every scan, including Stop/Reset/invalid data *)\nMeasurementValid := Quality AND (Raw >= 400) AND (Raw <= 3600)\n                    AND (Age < T#500ms) AND (Setpoint >= 0) AND (Setpoint <= 1000);\nIF MeasurementValid THEN Value := ((Raw - 400) * 1000) / 3200; END_IF;\nIF Reset OR Stop OR NOT MeasurementValid THEN\n    Integral := 0;\n    Command := 0;\nELSIF TickEdge.Q THEN\n    Error := Setpoint - Value;\n    Candidate := Integral + Error;\n    IF Candidate > 2000 THEN Candidate := 2000; END_IF;\n    IF Candidate < -2000 THEN Candidate := -2000; END_IF;\n    Trial := 2 * Error + Candidate;\n    (* Conditional integration: do not integrate farther into saturation. *)\n    IF NOT (((Trial > 1000) AND (Error > 0)) OR ((Trial < 0) AND (Error < 0))) THEN\n        Integral := Candidate;\n    END_IF;\n    Command := 2 * Error + Integral;\n    IF Command > 1000 THEN Command := 1000; END_IF;\n    IF Command < 0 THEN Command := 0; END_IF;\nEND_IF;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_Test.st\nPROGRAM PLC_Test\nVAR\n    A : FB_QualityRegulator;\n    B : FB_QualityRegulator;\n    Scan : INT := 0;\n    Finished : BOOL := FALSE;\n    Failed : BOOL := FALSE;\n    RawA : DINT := 2000;\n    AgeA : TIME := T#0ms;\n    QualityA : BOOL := TRUE;\n    TargetA : DINT := 800;\n    Tick : BOOL := FALSE;\n    ResetA : BOOL := FALSE;\n    ExpectedCommand : ARRAY[0..7] OF DINT := [0,900,900,1000,0,0,0,1000];\n    ExpectedIntegral : ARRAY[0..7] OF DINT := [0,300,300,300,0,0,0,0];\n    TraceValue : ARRAY[0..7] OF DINT;\n    TraceCommand : ARRAY[0..7] OF DINT;\n    TraceIntegral : ARRAY[0..7] OF DINT;\nEND_VAR\n\nIF NOT Finished THEN\n    CASE Scan OF\n        0: ResetA := TRUE;\n        1: ResetA := FALSE; Tick := TRUE;\n        2: Tick := FALSE;\n        3: Tick := TRUE; TargetA := 1000;\n        4: Tick := FALSE; QualityA := FALSE;\n        5: Tick := TRUE; QualityA := TRUE; RawA := 3600; AgeA := T#499ms; TargetA := 800;\n        6: Tick := FALSE; AgeA := T#500ms;\n        7: Tick := TRUE; AgeA := T#0ms; RawA := 400; TargetA := 500;\n    END_CASE;\n    A(Raw := RawA, Quality := QualityA, Age := AgeA, Setpoint := TargetA,\n      SampleTick := Tick, Stop := FALSE, Reset := ResetA);\n    B(Raw := 400, Quality := TRUE, Age := T#0ms, Setpoint := 0,\n      SampleTick := Tick, Stop := FALSE, Reset := (Scan = 0));\n    TraceValue[Scan] := A.Value;\n    TraceCommand[Scan] := A.Command;\n    TraceIntegral[Scan] := A.Integral;\n    IF (A.Command <> ExpectedCommand[Scan]) OR (A.Integral <> ExpectedIntegral[Scan])\n       OR (B.Command <> 0) OR (B.Integral <> 0) THEN Failed := TRUE; END_IF;\n    IF Scan = 7 THEN Finished := TRUE; ELSE Scan := Scan + 1; END_IF;\nEND_IF;\nEND_PROGRAM\n\n\n// FILE: projects/plc/register-map.json\n{\n  \"kind\": \"synthetic adapter contract, no Modbus driver or bus execution\",\n  \"addressConvention\": \"zero-based PDU offsets; a device label 40001 may refer to offset0 and must be checked in its own manual\",\n  \"function\": \"FC03 for these holding-register fixtures only; some devices require FC04 input registers\",\n  \"registers\": [\n    {\"offset\": 0, \"name\": \"Raw\", \"encoding\": \"uint16 big endian\", \"validRange\": [400, 3600], \"exampleHex\": \"07d0\", \"exampleValue\": 2000},\n    {\"offset\": 1, \"name\": \"Quality\", \"encoding\": \"uint16 big endian, only0or1\", \"exampleHex\": \"0001\", \"exampleValue\": 1},\n    {\"offset\": 2, \"name\": \"AgeMs\", \"encoding\": \"uint16 big endian\", \"freshRange\": [0, 499], \"exampleHex\": \"01f4\", \"exampleValue\": 500},\n    {\"offset\": 3, \"name\": \"Setpoint\", \"encoding\": \"int16 two's complement big endian\", \"validRange\": [0, 1000], \"exampleHex\": \"ffff\", \"exampleValue\": -1}\n  ],\n  \"adapterRequirements\": [\"reject wrong response length\", \"decode signedness explicitly\", \"keep quality separate from raw value\", \"derive Age from receive timestamp, not an indefinitely replayed remote age field\", \"on loss of link invalidate after500ms\", \"record real timestamps/task interval before interpreting regulation timing\"],\n  \"nativeAdapterStatus\": \"not_implemented_missing_device_runtime_and_manual\"\n}\n",
    task:
        "Décoder la fixture de registres puis tester longueur7, Quality2, âge499/500 et ffff signé. Lier chaque commande aux timestamps locaux de réception. Écrire la procédure arrêt/reset/requalification et identifier les variables qui seraient rémanentes.",
    example:
        "// FILE: projects/plc/FB_QualityRegulator.st\nFUNCTION_BLOCK FB_QualityRegulator\nVAR_INPUT\n    Raw : DINT;\n    Quality : BOOL;\n    Age : TIME;\n    Setpoint : DINT;\n    SampleTick : BOOL;\n    Stop : BOOL;\n    Reset : BOOL;\nEND_VAR\nVAR_OUTPUT\n    MeasurementValid : BOOL;\n    Value : DINT := 0;\n    Command : DINT := 0;\n    Integral : DINT := 0;\nEND_VAR\nVAR\n    TickEdge : R_TRIG;\n    Error : DINT;\n    Candidate : DINT;\n    Trial : DINT;\nEND_VAR\n\nTickEdge(CLK := SampleTick); (* every scan, including Stop/Reset/invalid data *)\nMeasurementValid := Quality AND (Raw >= 400) AND (Raw <= 3600)\n                    AND (Age < T#500ms) AND (Setpoint >= 0) AND (Setpoint <= 1000);\nIF MeasurementValid THEN Value := ((Raw - 400) * 1000) / 3200; END_IF;\nIF Reset OR Stop OR NOT MeasurementValid THEN\n    Integral := 0;\n    Command := 0;\nELSIF TickEdge.Q THEN\n    Error := Setpoint - Value;\n    Candidate := Integral + Error;\n    IF Candidate > 2000 THEN Candidate := 2000; END_IF;\n    IF Candidate < -2000 THEN Candidate := -2000; END_IF;\n    Trial := 2 * Error + Candidate;\n    (* Conditional integration: do not integrate farther into saturation. *)\n    IF NOT (((Trial > 1000) AND (Error > 0)) OR ((Trial < 0) AND (Error < 0))) THEN\n        Integral := Candidate;\n    END_IF;\n    Command := 2 * Error + Integral;\n    IF Command > 1000 THEN Command := 1000; END_IF;\n    IF Command < 0 THEN Command := 0; END_IF;\nEND_IF;\nEND_FUNCTION_BLOCK\n\n\n// FILE: projects/plc/PLC_Test.st\nPROGRAM PLC_Test\nVAR\n    A : FB_QualityRegulator;\n    B : FB_QualityRegulator;\n    Scan : INT := 0;\n    Finished : BOOL := FALSE;\n    Failed : BOOL := FALSE;\n    RawA : DINT := 2000;\n    AgeA : TIME := T#0ms;\n    QualityA : BOOL := TRUE;\n    TargetA : DINT := 800;\n    Tick : BOOL := FALSE;\n    ResetA : BOOL := FALSE;\n    ExpectedCommand : ARRAY[0..7] OF DINT := [0,900,900,1000,0,0,0,1000];\n    ExpectedIntegral : ARRAY[0..7] OF DINT := [0,300,300,300,0,0,0,0];\n    TraceValue : ARRAY[0..7] OF DINT;\n    TraceCommand : ARRAY[0..7] OF DINT;\n    TraceIntegral : ARRAY[0..7] OF DINT;\nEND_VAR\n\nIF NOT Finished THEN\n    CASE Scan OF\n        0: ResetA := TRUE;\n        1: ResetA := FALSE; Tick := TRUE;\n        2: Tick := FALSE;\n        3: Tick := TRUE; TargetA := 1000;\n        4: Tick := FALSE; QualityA := FALSE;\n        5: Tick := TRUE; QualityA := TRUE; RawA := 3600; AgeA := T#499ms; TargetA := 800;\n        6: Tick := FALSE; AgeA := T#500ms;\n        7: Tick := TRUE; AgeA := T#0ms; RawA := 400; TargetA := 500;\n    END_CASE;\n    A(Raw := RawA, Quality := QualityA, Age := AgeA, Setpoint := TargetA,\n      SampleTick := Tick, Stop := FALSE, Reset := ResetA);\n    B(Raw := 400, Quality := TRUE, Age := T#0ms, Setpoint := 0,\n      SampleTick := Tick, Stop := FALSE, Reset := (Scan = 0));\n    TraceValue[Scan] := A.Value;\n    TraceCommand[Scan] := A.Command;\n    TraceIntegral[Scan] := A.Integral;\n    IF (A.Command <> ExpectedCommand[Scan]) OR (A.Integral <> ExpectedIntegral[Scan])\n       OR (B.Command <> 0) OR (B.Integral <> 0) THEN Failed := TRUE; END_IF;\n    IF Scan = 7 THEN Finished := TRUE; ELSE Scan := Scan + 1; END_IF;\nEND_IF;\nEND_PROGRAM\n\n\n// FILE: projects/plc/register-map.json\n{\n  \"kind\": \"synthetic adapter contract, no Modbus driver or bus execution\",\n  \"addressConvention\": \"zero-based PDU offsets; a device label 40001 may refer to offset0 and must be checked in its own manual\",\n  \"function\": \"FC03 for these holding-register fixtures only; some devices require FC04 input registers\",\n  \"registers\": [\n    {\"offset\": 0, \"name\": \"Raw\", \"encoding\": \"uint16 big endian\", \"validRange\": [400, 3600], \"exampleHex\": \"07d0\", \"exampleValue\": 2000},\n    {\"offset\": 1, \"name\": \"Quality\", \"encoding\": \"uint16 big endian, only0or1\", \"exampleHex\": \"0001\", \"exampleValue\": 1},\n    {\"offset\": 2, \"name\": \"AgeMs\", \"encoding\": \"uint16 big endian\", \"freshRange\": [0, 499], \"exampleHex\": \"01f4\", \"exampleValue\": 500},\n    {\"offset\": 3, \"name\": \"Setpoint\", \"encoding\": \"int16 two's complement big endian\", \"validRange\": [0, 1000], \"exampleHex\": \"ffff\", \"exampleValue\": -1}\n  ],\n  \"adapterRequirements\": [\"reject wrong response length\", \"decode signedness explicitly\", \"keep quality separate from raw value\", \"derive Age from receive timestamp, not an indefinitely replayed remote age field\", \"on loss of link invalidate after500ms\", \"record real timestamps/task interval before interpreting regulation timing\"],\n  \"nativeAdapterStatus\": \"not_implemented_missing_device_runtime_and_manual\"\n}\n",
    rules: [],
    exercise: null,
    challenge: null,
    chapter: "plc · Laboratoire de référence et diagnostic",
    objectives: [
      "Décoder ffff selon un type int16 déclaré",
      "Distinguer FC03 et FC04 ainsi que label humain et offset PDU",
      "Calculer la fraîcheur depuis une réception locale nouvelle",
    ],
    sections: [
      LessonSection(
        "Décoder avant de commander",
        "Deux bytes big-endian07d0 codent2000 ; ffff vaut-1 en int16 et65535 en uint16. Exiger exactement huit bytes, Quality dans0/1 et les plages avant conversion. L’exemple ne prétend pas choisir l’adresse d’un équipement réel. Le modèle utilise une structure explicite >HHHh pour matérialiser type et signe.",
        code: "",
      ),
      LessonSection(
        "Fraîcheur et reprise",
        "L’adaptateur doit horodater la réception puis invalider au délai500ms. Les blocs actuels n’utilisent pas RETAIN ; Reset doit annuler les intégrales et qualifier de nouveau les entrées. Pour la séquence convoyeur R2, garder les essais arrêt/nouveau front/délai entier. Le tampon256scans couvre2,56s nominales, un scénario par trace, avec capture native horodatée distincte requise.",
        code: "",
      ),
      LessonSection(
        "Dossier de validation",
        "Remettre types/unités, origine de qualité/âge, version de task/runtime/Standard, stimuli, attendus, sorties réelles et erreurs. Un modèle de décodage n’est pas un transport Modbus. Les canaux physiques et les fonctions de sécurité industrielle n’ont pas été validés. La compilation native ST reste ouverte.",
        code: "",
      ),
    ],
    additionalQuestions: [
      QuizQuestion(
        "Peut-on remplacer FC03 par FC04 en conservant automatiquement la même adresse ?",
        [
          "Non : les familles de registres et leurs offsets doivent être lus dans le manuel du périphérique",
          "Oui, les deux codes décrivent toujours les mêmes données",
          "Oui si le label humain commence par 4",
        ],
        0,
        "FC03 lit des holding registers et FC04 des input registers. Le label documentaire et l’offset PDU ne suffisent pas à déterminer un accès sans la table du périphérique.",
      ),
      QuizQuestion(
        "Le message précédent avait Age=0. Aucun nouveau message local depuis 500 ms : que faut-il faire ici ?",
        [
          "Réutiliser Age=0 indéfiniment",
          "Invalider la donnée à partir du temps local depuis sa dernière réception",
          "Réinitialiser le timestamp à chaque lecture du même tampon",
        ],
        1,
        "La règle est Age<500 ms. À 500 ms sans réception nouvelle, la frontière est exclue ; relire le tampon ne rafraîchit pas la mesure.",
      ),
    ],
    independentPractice:
        "Concevoir un compteur de séquence de trame et sa politique de rejeu, débordement et redémarrage. L’implémentation du transport, son manuel et ses essais restent requis avant de déclarer le protocole vérifié.",
    estimatedMinutes: 55,
    typeChecks:
        "Les vérifications Python sont des modèles de spécification distincts du langage cible. Le carnet et les contrôles structurels ne prouvent ni compilation native ni résultat matériel. Les README distinguent attendus cibles et preuves observées.",
    requiresPractice: true,
    browserExercise: null,
    codeLanguage: "Structured Text",
    documentTopics: [
      "plc-manual-1e4d8cb9f87d9ff08987",
      "plc-manual-a4d6b17f457ad67bd590",
      "plc-manual-02f2d68c5182ac11f63e",
      "plc-manual-80a238b0b253452b17b0",
    ],
    supplementaryPractice: false,
  ),
];
