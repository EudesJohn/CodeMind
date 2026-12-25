# PySpark — préflight runtime/version v4

État : **blocage runtime confirmé**, aucun cours accepté ou terminé.

`evidence/course-finish-20261207/data-ai/v4/pyspark-runtime/pyspark_runtime_preflight.py` contrôle le contrat annoncé par la matrice et exécute seulement une sonde bornée `--version` sur l’interpréteur Python 3.12 déjà connu. Il n’installe rien, ne crée pas de venv, n’importe pas PySpark et ne démarre ni Java ni Spark.

La documentation locale consultée annonce Python 3.11 ou supérieur et exige Java 17 ou supérieur pour PySpark ; le laboratoire de ce parcours reste explicitement Python 3.11 / Java 17 / PySpark 4.0.1. La présence d’un Python 3.12 seul ne valide donc pas le moteur, Parquet, Arrow, les checkpoints ou le projet. Le reçu conserve la distinction entre version observée, composants absents dans le périmètre borné et substitution interdite.
