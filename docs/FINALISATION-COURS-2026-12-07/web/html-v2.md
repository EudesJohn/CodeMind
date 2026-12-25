# html — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Distinguer les contrôles affichés des données envoyées

Le formulaire relie une interaction à une requête. id sert à relier un label ; name nomme une donnée envoyée. Le navigateur ne transmet pas tous les éléments visibles : un champ disabled, une case non cochée et un output sont absents. Un champ readonly garde sa valeur envoyable. Le bouton activé peut ajouter son propre nom et sa valeur. Ici GET prépare un aperçu : ses paramètres apparaissent dans l’URL et ne doivent pas déclencher de réservation. POST place les données dans le corps ; il ne chiffre pas à lui seul les échanges et ne dispense pas le serveur de validation. Les contraintes required, min, max et step contrôlent cette interaction native avant la requête, mais un autre client peut la construire directement.

Attendu mesurable : GET initial : quatre couples nom/Léo, places/2, code/VISITE, action/preparer ; 0 refusé par la validation native ; lettre/oui et places/4 reçus au dernier essai.

Pratique autonome : Construis un aperçu d’inscription avec deux boutons qui ont des valeurs d’action distinctes. Prédis le paramètre de chaque bouton avant les essais et distingue aperçu GET et création POST.

Limites : objet encore proposé hors app/lib. 

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
