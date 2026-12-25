# php — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Produire des valeurs à la demande avec yield

Une fonction contenant yield renvoie un générateur. Son appel prépare l’itération sans exécuter immédiatement tout son corps : foreach demande successivement les valeurs et reprend au point suspendu. Le type Generator nomme l’objet parcourable, tandis que int type la limite. Dans places, la borne négative est donc refusée au début du parcours, pas à la simple création de l’objet. yield fournit une valeur puis suspend ; return termine. Un tableau matérialisé contient toutes ses valeurs, alors qu’un générateur peut ne produire que celles demandées. Cela ne rend pas automatiquement une opération extérieure annulable et ne ferme pas une ressource indépendante oubliée.

Attendu mesurable : places(3)→[1,2,3], places(0)→[], places(-1) objet créé puis InvalidArgumentException au parcours.

Pratique autonome : Écris un générateur des multiples de trois jusqu’à une borne inclusive. Éprouve une borne vide, une borne exacte et un refus ; explique quelles valeurs sont réellement produites avant un arrêt anticipé.

Limites : objet encore proposé hors app/lib. 

## Décoder un état externe sans conversion silencieuse

Une énumération définit un ensemble fermé de cas nommés. Ici chaque cas possède une valeur string pour le stockage. EtatCommande::Preparee désigne le cas et ->value sa valeur scalaire. tryFrom renvoie le cas correspondant ou null ; from lèverait ValueError pour une valeur inconnue. Le paramètre mixed représente une entrée extérieure de type non garanti. is_string refuse d’abord les types non textuels ; le test ne les convertit pas silencieusement. L’opérateur ?? choisit son membre droit seulement si la gauche est null : throw transforme ici cette absence en refus explicite. Le type de retour EtatCommande garantit le cas accepté, mais ne prouve pas qu’une transition métier entre deux états est autorisée.

Attendu mesurable : preparee/envoyee donnent les cas correspondants ; vide,inconnu,0,null,[],true lèvent InvalidArgumentException.

Pratique autonome : Modélise Brouillon et Publie avec deux valeurs de stockage, puis teste séparément décodage valide, type incorrect, valeur inconnue et transition interdite.

Limites : objet encore proposé hors app/lib. 

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
