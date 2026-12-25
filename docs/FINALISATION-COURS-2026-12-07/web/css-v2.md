# css — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Mesurer une fusion de marges plutôt que les additionner

Dans le flux de blocs horizontal habituel de cet exemple, deux marges verticales adjacentes peuvent fusionner. Deux valeurs positives donnent ici leur maximum, pas leur somme. Avec une valeur positive et une négative, le résultat est la plus grande positive plus la plus négative. Les marges entre les éléments d’une grille ne fusionnent pas. Le cadre du parent sépare les effets parent/enfant pour isoler l’écart entre les deux blocs. Mesurer leurs rectangles permet de vérifier la distance réellement rendue ; lire seulement margin-top et margin-bottom dans l’inspecteur ne prouve pas l’écart final. Un autre mode d’écriture ou un autre contexte de formatage demande sa propre analyse.

Attendu mesurable : Distances A/B : [30,50] pixels avec marges positives ; [20,20] après margin-top:-10px.

Pratique autonome : Sans recopier la page, réalise deux blocs séparés de 24px avec une seule règle d’espacement. Explique si tu choisis gap ou une marge et teste une marge négative volontaire.

Limites : objet encore proposé hors app/lib. 

## Expliquer pourquoi important inverse l’ordre des couches

Une couche regroupe des déclarations dans la cascade. @layer base, composants fixe leur ordre avant leurs règles. Pour les déclarations normales de même origine, une couche plus tardive gagne sur une couche antérieure ; une déclaration normale hors couche gagne sur celles des couches. La spécificité départage ensuite les règles dans la même priorité de couche, pas avant cette comparaison. Pour les déclarations importantes de l’auteur, l’ordre est inversé : la première couche gagne et les importantes en couche passent devant les importantes hors couche. Cela ne permet pas d’ignorer les origines utilisateur et navigateur ni les transitions. Les deux paragraphes isolent ici les déclarations de l’auteur pour observer ce seul contrat.

Attendu mesurable : Couleurs calculées initiales : normal rgb(0,128,0), important rgb(255,0,0). Variantes d’ordre à consigner séparément.

Pratique autonome : Écris une petite feuille avec une couche de bibliothèque et une couche de composants. Corrige un conflit sans ajouter de sélecteur plus spécifique, puis documente un cas où important changerait cet ordre.

Limites : objet encore proposé hors app/lib. 

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
