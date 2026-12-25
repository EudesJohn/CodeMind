# react — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Déplacer le DOM d’un composant en gardant son arbre React

Un portail affiche ses enfants dans un nœud DOM qui existe déjà ailleurs dans la page. Il conserve pourtant leur appartenance à l’arbre React : contexte et propagation des événements React suivent cet arbre. Dans la page d’amorçage, crée un div root et un second div ailleurs comme frères. Le bouton du portail sera enfant DOM de ailleurs ; son clic déclenchera aussi le gestionnaire de section React. useState garde le nombre et sa fonction de mise à jour reçoit la valeur courante. Un portail fournit un emplacement ; il n’ajoute à lui seul ni modalité, ni focus piégé, ni fermeture Échap, ni nom accessible de dialogue.

Attendu mesurable : Un bouton sous #ailleurs, aucun bouton sous #root ; son premier clic fait afficher Clics : 1.

Pratique autonome : Crée une zone d’actions extérieure au panneau qui la possède et conserve un état dans le parent. Fournis une capture DOM et un relevé d’événements pour prouver ces deux relations.

Limites : objet encore proposé hors app/lib. 

## S’abonner à un magasin externe avec un instantané stable

Un magasin extérieur à React possède sa donnée et une liste d’abonnés. Set conserve ici chaque fonction de rappel une fois ; add l’inscrit et delete l’enlève. useSyncExternalStore reçoit subscribe et getSnapshot : l’abonnement renvoie son nettoyage et l’instantané doit rester identique tant que la donnée ne change pas. Ici le nombre est une primitive immuable ; retourner un nouvel objet à chaque lecture violerait cette stabilité. Les fonctions d’abonnement restent hors du composant pour éviter leur remplacement à chaque rendu. La troisième fonction donne l’instantané serveur initial 0 ; une vraie application doit sérialiser la même donnée initiale côté client. Le magasin de ce fichier sert un exercice dans une seule page, pas un magasin global mutable partagé entre utilisateurs d’un serveur.

Attendu mesurable : Affichages 0 puis 1 ; aucun output après retrait ; après ajout hors montage et retour : 2. Comptage exact des abonnés à instrumenter séparément.

Pratique autonome : Construis un magasin de filtre partagé par deux composants. Monte et démonte l’un d’eux, puis prouve que leurs vues restent cohérentes et que chaque abonnement retiré est nettoyé.

Limites : objet encore proposé hors app/lib. Le banc vérifie l’affichage et le réabonnement ; le comptage exact des nettoyages reste à observer.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
