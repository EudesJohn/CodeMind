# vue — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Attendre le DOM après une modification réactive

Une modification réactive change l’état mais Vue regroupe les mises à jour du DOM. Il faut attendre nextTick avant une mesure qui dépend du DOM mis à jour. async fait renvoyer une promesse à ajouter et await attend ce tick sans bloquer le navigateur. ref(0) conserve notre valeur ; ref(null), relié à ref="resultat", recevra l’élément output monté. Au clic, le programme lit son ancien texte, modifie le nombre, puis relit le nouveau texte après le tick. Les références de template peuvent être absentes avant montage ou après retrait ; ce bouton s’exécute lorsque les éléments de cet exemple existent. nextTick n’attend pas automatiquement une police, une image ou une requête distante.

Attendu mesurable : 0 initial, puis texte Avant : 0 ; après : 1 et nombre 1 ; deuxième clic Avant : 1 ; après : 2 et nombre 2.

Pratique autonome : Après ajout d’une mission à une liste, attends son rendu puis donne le focus à son contrôle. Décris la clé stable, le moment de lecture et le cas où la liste est retirée avant la suite.

Limites : objet encore proposé hors app/lib. Compilateur/runtime Vue indisponibles : attentes non déclarées exécutées.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
