# aspnet-core — ajouts du successeur v2

État : blocked. Aucun cours prêt pour acceptation complète.

## Introduire une interface et la portée de requête du conteneur

Une interface décrit le contrat attendu d’un objet. IIdentiteRequete expose une propriété Guid Id lisible ; sa classe concrète fournit cette propriété. Guid est une valeur d’identifiant ; il ne représente pas une authentification. Les chevrons de AddScoped<IIdentiteRequete, IdentiteRequete> donnent deux arguments de type : le contrat à demander et la classe à créer. Le conteneur construit les dépendances et les fournit ici aux deux paramètres du handler. Pour une inscription scoped dans cette application HTTP, ces deux résolutions pendant la même requête désignent la même instance ; une nouvelle requête reçoit sa propre instance. Un singleton durerait davantage et pourrait partager un état entre requêtes. Cette portée ne doit pas être transposée automatiquement aux circuits Blazor ni utilisée comme dépôt global d’identité.

Attendu mesurable : Deux paramètres identiques pendant une requête : meme=true ; deux requêtes scoped : id distincts. Compilation/exécution en attente du SDK.

Pratique autonome : Ajoute un consommateur recevant l’interface par constructeur et compare son Id à celui du handler. Écris les attentes avant essai pour deux requêtes et deux modes de durée de vie.

Limites : objet encore proposé hors app/lib. SDK .NET absent ; aucune compilation, requête HTTP ou variante singleton exécutée.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
