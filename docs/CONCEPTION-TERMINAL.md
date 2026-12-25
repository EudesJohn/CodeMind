# Conception de l’atelier Terminal

## Mode disponible dans les sources 0.12

Dans **Entraînement** ou **Plus**, ouvre **Terminal · Chasse au trésor**. La simulation reprend les exemples des premiers pas du cours Terminal sur les chemins, les guillemets et les redirections. Elle vérifie les arguments de la commande demandée à chaque étape. Elle accepte uniquement la séquence guidée. Le dossier courant et les fichiers virtuels sont reconstruits à partir du nombre d’étapes enregistrées. Une erreur de commande laisse la partie à la même étape. Le bouton de réinitialisation demande confirmation.

Le carnet externe et le moteur Bash décrits ci-dessous restent des propositions pour de futures versions.

## Intention

Le parcours Terminal enseigne Bash et des outils de poste tels que Git, Docker
et `kubectl`. L’application conserve actuellement leurs commandes dans les
leçons, mais ne les exécute pas. L’atelier doit rendre la pratique lisible et
reproductible sans laisser croire qu’un bloc de code, une vérification
structurelle ou une sortie préparée est une vraie exécution.

La première version de l’interface est un **carnet d’exécution accompagné** :
elle aide à préparer, copier et consigner une commande lancée dans
l’environnement réel indiqué par la leçon. Un terminal local intégré sera une
capacité distincte, activée uniquement après sélection et validation d’un vrai
moteur isolé. Aucun shell du téléphone ou du serveur de livraison ne sera
exposé à l’apprenant.

## Parcours principal

1. Depuis une leçon Terminal, l’apprenant choisit **Pratiquer une commande**.
2. L’atelier rappelle le système visé (par exemple Bash sur Git for Windows,
   Linux ou macOS), le dossier de travail demandé et les outils nécessaires.
3. Une commande à la fois est présentée dans un bloc copiable. Les paramètres
   à remplacer sont signalés séparément ; les invites telles que `$` ne font
   jamais partie du texte copié.
4. L’apprenant exécute la commande dans son vrai terminal, puis revient
   consigner la sortie, le code de retour et l’observation demandée. Ces valeurs
   sont marquées **déclarées par l’apprenant**, jamais vérifiées par
   l’application.
5. L’étape suivante s’ouvre après la saisie du compte rendu requis. Cela
   enregistre une pratique déclarée, sans XP de réussite automatique ni
   validation de compétence.

```text
Leçon → Préparer l’environnement → Copier une commande →
Exécuter dans le terminal réel → Consigner le résultat → Étape suivante
```

## Écran de pratique

Ordre vertical sur téléphone :

1. **En-tête** : titre de la leçon, étape courante et retour au cours.
2. **Environnement** : système, shell, versions et dossier de travail requis,
   avec lien vers la préparation de l’environnement.
3. **Commande** : bloc monospace avec retour à la ligne, défilement horizontal
   disponible, sélection du texte et bouton **Copier la commande**.
4. **Pourquoi** : explication des arguments, effets attendus et fichiers
   touchés avant l’exécution.
5. **Résultat observé** : champs distincts pour sortie, code de retour et
   interprétation. La sortie est du texte brut, sans rendu HTML ni exécution.
6. **Reprise** : actions **Effacer mon compte rendu** et **Continuer**. Effacer
   demande confirmation et ne modifie pas le code des leçons.

Sur écran large, l’explication et le résultat restent dans une colonne de
lecture ; la commande peut être placée dans un panneau voisin. Le clavier ne
doit jamais masquer le champ actif ni les actions principales. Le bouton
Copier reste atteignable après saisie et avec agrandissement du texte.

## États et messages

| État | Présentation et action |
| --- | --- |
| Environnement incomplet | Liste des prérequis manquants et instructions correspondantes ; aucune commande marquée prête. |
| Commande prête | Version exacte, cible et dossier visibles ; copie de la commande entière sans invite. |
| Copie réussie | Confirmation non bloquante « Commande copiée ». |
| Compte rendu vide | Continuer désactivé avec une indication du champ requis. |
| Compte rendu saisi | Badge « Résultat déclaré par toi » ; possibilité de modifier avant de continuer. |
| Reprise après fermeture | Dernier compte rendu restauré avec sa date locale ; aucune progression n’est ajoutée au seul chargement. |
| Échec d’enregistrement | Texte conservé dans l’écran ; fermeture bloquée jusqu’au succès ou annulation explicite. |
| Outil externe absent | Indication « exécution non vérifiée » et lien vers le prérequis ; aucun résultat attendu simulé. |

## Modèle de données proposé

Un dossier d’exécution est rattaché à l’identifiant stable de la leçon et à
l’identifiant stable de l’étape. Il conserve la commande copiée, l’environnement
déclaré, le compte rendu, le code de retour éventuel, l’horodatage et un statut
parmi `draft`, `reported`, `verified`. La version initiale n’utilise que
`draft` et `reported` : `verified` est réservé à un moteur réel qui lie un
résultat à la commande exécutée et à son environnement.

Les sorties déclarées sont du texte non fiable et limité en taille. Elles ne
sont jamais interprétées comme Markdown/HTML, injectées dans une commande ou
envoyées à un service. Les anciennes sauvegardes restent lisibles ; le champ
du carnet est optionnel et versionné.

## Limites de la première version

- Pas d’exécution des commandes dans l’application.
- Pas d’accès aux fichiers du téléphone, au shell Android, au réseau, aux clés
  ou aux processus de l’hôte.
- Pas d’exécution déclarée pour Docker, Git ou Kubernetes sans moteur réel
  compatible ; copier puis consigner reste une démarche guidée.
- Une sortie saisie ou collée par l’apprenant ne prouve pas que la commande a
  été lancée, ni qu’elle a produit le résultat rapporté.
- Le carnet ne note pas la qualité de la solution et ne délivre pas de
  certification.

## Conditions pour concevoir un terminal embarqué

Avant de remplacer le carnet accompagné par une console intégrée, un prototype
isolé doit démontrer :

- une version Bash déclarée et cohérente sur Web et Android ;
- un système de fichiers virtuel neuf par exercice, avec import/export
  explicite et aucune lecture des fichiers hôtes ;
- absence de réseau, processus hôte, privilèges, secrets et accès aux sockets ;
- délais, mémoire, taille de sortie et annulation effective d’une commande ;
- persistance locale atomique, sauvegarde compatible et limites de taille ;
- tests des chemins Unicode, espaces, liens, permissions simulées, interruption
  et restauration ;
- droits et notices des binaires, bibliothèques et images distribués.

Git, Docker et Kubernetes ne seront pas présentés comme disponibles dans ce
prototype tant que leurs propres moteurs n’auront pas passé des critères
analogues. Le moteur d’exécution des langages déjà présent n’est pas un shell :
il démarre un environnement jetable, n’offre ni fichiers persistants ni accès
aux commandes système.

## Critères de revue UX

- Le titre et le système cible sont visibles avant la commande.
- Copier ne copie ni invite, ni commentaire d’interface, ni texte masqué.
- Une commande longue est lisible au clavier et à 320 px de largeur.
- Le compte rendu peut être relu et corrigé avant de continuer.
- Une fermeture pendant une sauvegarde ne perd pas la saisie.
- Aucun écran ne présente une simulation comme une exécution effective.
- Lecteur d’écran : annonce le titre, l’environnement, le bloc copiable et le
  statut déclaré dans cet ordre.

Le relevé de la
référence est dans [FEATURES.md](FEATURES.md) ; le contrat actuel des exécuteurs
est dans [code_runner_types.dart](../app/lib/platform/code_runner_types.dart).
