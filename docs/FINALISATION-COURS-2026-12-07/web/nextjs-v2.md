# nextjs — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Lire un segment dynamique avant de choisir la réponse

Un dossier [slug] réserve une partie variable du chemin, comme bois dans /ateliers/bois. La fonction de page reçoit params ; dans l’édition App Router de cette capture, ce paramètre est une Promise. Promise<{slug:string}> décrit son type, async fait renvoyer une promesse à la fonction et await attend la valeur avant de lire slug. Map associe une clé à une valeur ; get peut ne rien trouver. Il faut distinguer l’absence d’atelier d’un atelier dont places vaut zéro. Le test !atelier contrôle l’absence de l’objet, pas le stock. notFound interrompt le rendu normal pour le traitement de ressource absente. Cette leçon est un projet serveur à répartir en fichiers, pas un fragment à coller dans la console du navigateur. La version exacte de Next/React et le verrou doivent être fournis avant exécution ; aucun @latest n’est un contrat reproductible.

Attendu mesurable : Bois→titre bois/4 ; papier→titre papier/0 ; inconnue→Introuvable ; statut à mesurer dans le vrai contexte de streaming.

Pratique autonome : Ajoute un troisième atelier depuis un cahier des charges, puis construis les liens depuis un catalogue. Éprouve une clé inexistante sans utiliser l’index du tableau comme identifiant public.

Limites : objet encore proposé hors app/lib. Framework et édition exacte non disponibles : réalisation rédigée, aucune exécution Next revendiquée.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
