# Correction du banc de reset Verilog

Le module `verilog-pro-9-1`, « Testbench et assertions », libérait auparavant `reset` juste après `@(posedge clk)`. Le DUT et le testbench pouvaient alors traiter le même front dans un ordre différent : l'échantillonnage du reset n'était pas déterminé. La correction conserve les identifiants et enrichit uniquement le module 9, dont les neuf variantes facultatives réutilisent le contenu.

Le nouvel exemple fournit le compteur complet et son banc. Le test change le reset au front descendant et compare la sortie une nanoseconde après le front montant, après la mise à jour non bloquante. Il contrôle les deux fronts initiaux sous reset, le premier incrément, un reset pendant l'activité et le retour modulo 16. Un délai maximal arrête le banc si les événements attendus n'arrivent pas. La consigne fournit la compilation Icarus, l'exécution distincte et une mutation de l'incrément qui doit être refusée.

Les sections expliquent le reset synchrone, les régions de simulation utilisées, la portée des délais du banc et la comparaison `!==` pour refuser aussi les inconnues. Les deux questions vérifient la séparation stimulation/échantillonnage et l'observation après `<=`. La vérification physique du reset et la synthèse restent des travaux distincts.

Les trois références officielles Icarus et Verilator sont réellement consultées par HTTP le 11 décembre. Leurs réponses et empreintes sont conservées dans `evidence/course-completion-20261211/languages-systems-coordination/system-module-repairs/verilog-sources.json`. Le texte et le code ajoutés sont originaux ; aucun manuel n'est importé.

La VM Dart directe accepte la source sans diagnostic. Le contrôle de liaison au catalogue et la trace arithmétique sont exécutés par `verify_verilog_repair.py` dans le même dossier de preuves, avec un nouveau dossier de sortie à chaque essai. Ces contrôles ne sont pas une simulation RTL. Le refus historique de Code Integrity est conservé et aucun exécutable refusé n'est relancé, renommé ou déplacé pour le contourner.
