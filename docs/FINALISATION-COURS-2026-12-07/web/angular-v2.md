# angular — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Démarrer, valider et arrêter une lecture HTTP

Une Observable décrit un flux qui peut envoyer des valeurs ou un échec. Pour HttpClient, subscribe démarre la demande ; deux abonnements peuvent créer deux demandes. Sa Subscription permet unsubscribe, qui annule une demande encore en cours. next traite la réponse et error son refus. HttpClient.get<T> ne valide pas la forme réelle de T : unknown oblige ici à contrôler objet, présence et type du titre avant l’affichage. ?. ne fait l’appel que si la propriété existe. Le bouton Annuler et ngOnDestroy nettoient le même abonnement ; une nouvelle lecture retire aussi l’ancienne. OnDestroy est une interface TypeScript annonçant cette méthode. Le bootstrap fournit HttpClient avec provideHttpClient. L’annulation d’une lecture côté client ne prouve pas le rollback d’une écriture serveur.

Attendu mesurable : Chargement avant réponse ; Bois sur forme valide ; Réponse de forme invalide sur titre numérique ; Lecture refusée sur échec ; Lecture annulée après retrait de l’abonnement.

Pratique autonome : Construis une recherche remplaçable dont un ancien résultat ne peut pas écraser le plus récent. Avant d’employer switchMap et catchError, rédige leur contrat et éprouve l’ordre de deux réponses.

Limites : objet encore proposé hors app/lib. Angular/TestBed non exécutés ; opérateurs RxJS et async pipe à enseigner séparément.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
