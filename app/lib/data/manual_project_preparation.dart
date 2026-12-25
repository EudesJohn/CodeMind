/// Course-specific preparation beside an unchanged original project.
/// These notes do not change its source receipt or saved notebook address.
class ManualProjectPreparation {
  const ManualProjectPreparation({
    required this.title,
    required this.text,
    required this.commands,
    required this.referenceLabel,
    required this.referenceUrl,
  });

  final String title, text, commands, referenceLabel, referenceUrl;
}

ManualProjectPreparation? preparationForManualProject(
  String courseId,
  Map<String, dynamic> project,
) {
  final identity = '$courseId/${project['id']}';
  if (identity == 'docker/workshop' &&
      project['url'] ==
          'https://github.com/docker/getting-started/blob/2fc666a7bcdcf7b80624926413bdc2013849e728/docs/tutorial/index.md') {
    return const ManualProjectPreparation(
      title: 'Retrouver les fichiers de cet atelier historique',
      text:
          'Le lien Download the ZIP de la copie historique ne fournit plus les fichiers de départ. '
          'Dans un nouveau dossier, récupère le dépôt puis sélectionne le commit ci-dessous. '
          'Le sous-dossier app contient package.json, yarn.lock et le code à conteneuriser. '
          'La sélection détachée garde cette édition de l’atelier ; ne lance ces commandes que dans cette nouvelle copie. '
          'Le texte original utilise Node 18, dont le support est terminé. '
          'Pour un nouveau projet maintenu, commence par les guides Docker actuels puis choisis une version de Node encore prise en charge et vérifie ses dépendances. '
          'Les fichiers et la construction demandent Git, une connexion et un vrai moteur Docker ; leur présence dans le cours ne les exécute pas.',
      commands:
          'git clone https://github.com/docker/getting-started.git atelier-docker-historique\n'
          'git -C atelier-docker-historique checkout --detach 2fc666a7bcdcf7b80624926413bdc2013849e728\n'
          'cd atelier-docker-historique/app',
      referenceLabel: 'GUIDES DOCKER ACTUELS',
      referenceUrl:
          'https://docs.docker.com/learn/paths/get-started-with-docker-containers/',
    );
  }
  if (identity == 'kubernetes/deployment' &&
      project['url'] ==
          'https://kubernetes.io/fr/docs/tutorials/kubernetes-basics/') {
    return const ManualProjectPreparation(
      title: 'Réaliser les manipulations dans le cluster local',
      text:
          'Les anciennes pages « interactives » restent lisibles, mais leur terminal Katacoda n’est plus disponible. '
          'Reprends le laboratoire minikube des premiers pas, le namespace atelier et ton fichier web.yaml. '
          'Vérifie que current-context affiche minikube avant de poursuivre. '
          'Déploie ensuite le modèle, contrôle la disponibilité de bonjour et retrouve le Service dans ce même namespace. '
          'La leçon de retour de déploiement montre déjà comment observer une image refusée puis revenir à la révision précédente. '
          'Ferme le port-forward avec Ctrl+C et termine par minikube stop. '
          'Le guide officiel ci-dessous propose aussi une réalisation locale ; aucun terminal distant n’est fourni par cette page de cours.',
      commands:
          'minikube start --driver=docker\n'
          'kubectl config current-context\n'
          '# Continuer seulement si le contexte est minikube.\n'
          'kubectl -n atelier apply -f web.yaml\n'
          'kubectl -n atelier rollout status deployment/bonjour --timeout=60s\n'
          'kubectl -n atelier get deployments,pods,services',
      referenceLabel: 'GUIDE OFFICIEL AVEC MINIKUBE',
      referenceUrl: 'https://kubernetes.io/docs/tutorials/hello-minikube/',
    );
  }
  if (identity == 'pyspark/dataframes' &&
      project['url'] ==
          'https://spark.apache.org/docs/latest/api/python/getting_started/quickstart_df.html') {
    return const ManualProjectPreparation(
      title: 'Choisir le projet PySpark 4.0.1',
      text:
          'Le laboratoire de ce cours cible Python 3.11, Java 17 et PySpark 4.0.1. '
          'Le lien original /latest/ suit une autre édition, observée en 4.3.0 lors du contrôle. '
          'Pour continuer avec ton installation, utilise le démarrage 4.0.1 ci-dessous. '
          'Ses exemples avec pandas et ses fonctions pandas demandent les dépendances SQL optionnelles. '
          'Dans le même environnement Python, installe l’extra sql puis relève les versions réellement résolues de pyspark, pandas et pyarrow. '
          'L’installation 4.0.1 annonce pandas >= 2.0.0 et PyArrow >= 11.0.0 pour cet extra. '
          'Conserve les versions dans ton carnet ; l’import réussi des paquets ne remplace pas l’exécution du projet ni l’essai Parquet sur ton système.',
      commands:
          'python -m pip install "pyspark[sql]==4.0.1"\n'
          'python -m pip show pyspark pandas pyarrow\n'
          'java -version',
      referenceLabel: 'DÉMARRAGE DATAFRAME 4.0.1',
      referenceUrl:
          'https://spark.apache.org/docs/4.0.1/api/python/getting_started/quickstart_df.html',
    );
  }
  return null;
}
