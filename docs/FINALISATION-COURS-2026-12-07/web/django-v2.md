# django — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Choisir le comportement d’un numéro de page invalide

Paginator découpe une collection en pages. Sa taille vaut ici deux, et les numéros commencent à un. get_page applique un contrat tolérant : une entrée non numérique revient à la première page ; un numéro hors limites, y compris zéro ou négatif, revient à la dernière. page a un autre contrat et lève des exceptions pour les numéros invalides. Page se parcourt pour lire ses éléments et expose son numéro. Une liste triée est fournie ici pour isoler ce comportement ; un QuerySet doit avoir un order_by stable, avec clé de départage si nécessaire. Une pagination par offset peut déplacer des éléments si les données changent entre deux requêtes : ce petit exercice ne résout pas cette concurrence.

Attendu mesurable : 1→A,B ; 2→C,D ; 3→E ; abc→page1/A,B ; 0,-1,999→page3/E ; vide→page1/[] avec réglage par défaut.

Pratique autonome : Ajoute une pagination au catalogue avec des liens précédant/suivant. Préserve le filtre courant et vérifie liste vide, dernière page incomplète et tri à titres égaux.

Limites : objet encore proposé hors app/lib. 

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
