# nodejs — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Décoder du texte quand un caractère traverse deux paquets

Un Buffer contient des octets et une chaîne contient du texte. Un caractère UTF-8 peut occuper plusieurs octets : la frontière de deux paquets n’est pas une frontière de caractère. Décoder chaque paquet séparément peut introduire des caractères de remplacement. StringDecoder conserve une séquence finale incomplète entre deux appels write ; end termine le décodage et représente une fin invalide par le remplacement documenté. subarray choisit une vue d’une portion du Buffer sans recoder le texte. L’exemple collecte encore le texte final en mémoire pour isoler le décodage ; un vrai gros flux doit traiter ses textes progressivement et conserver une limite.

Attendu mesurable : Chaque découpage du texte complet retrouve exactement Léo € 👩🏽‍💻 ; liste vide→chaîne vide ; octets e2 82 en fin→�.

Pratique autonome : Crée un lecteur de lignes UTF-8 par paquets : gère une ligne coupée, une dernière ligne sans saut et une taille maximale. Sépare découpage des octets et découpage des lignes.

Limites : objet encore proposé hors app/lib. Essais sous Node 26.13.1 ; édition Node 24 enseignée non exécutée.

## Conserver l’identité d’une opération malgré ses attentes

Une variable globale mutable de requête peut être remplacée pendant qu’une autre opération attend. AsyncLocalStorage.run crée un contexte pour son callback et les opérations asynchrones qui en partent. getStore retrouve ce contexte dans la chaîne concernée, puis vaut undefined en dehors. Object.freeze empêche ici une mutation directe de l’objet simple stocké ; cela n’authentifie pas l’identifiant et ne sécurise pas tout objet imbriqué. Promise.all rend les résultats dans l’ordre des entrées même si leurs opérations terminent dans un autre ordre. Le contexte aide à corréler des diagnostics ; les droits restent contrôlés sur la requête et les journaux doivent exclure les secrets.

Attendu mesurable : Promise.all renvoie [A,B] malgré B finissant plus tôt ; hors run, getStore vaut undefined.

Pratique autonome : Ajoute un identifiant de corrélation à deux lectures concurrentes et conserve des logs sans jeton. Provoque une erreur dans l’une et prouve que son diagnostic garde le bon identifiant.

Limites : objet encore proposé hors app/lib. Exécuté Node 26.13.1 ; Node 24 non exécuté.

## Publier un flux complet sans écraser un ancien résultat

pipeline propage les erreurs et attend les flux ; il ne fournit pas une transaction de fichiers. Nous séparons donc écriture et publication. mkdtemp crée un répertoire propre dans le parent de destination ; un fichier partiel y reçoit le gzip. Après réussite, link crée le nom final vers le fichier complet et refuse une destination déjà présente. Le parent doit être maîtrisé et le système de fichiers doit supporter les liens physiques sur le même volume. rm retire uniquement le répertoire temporaire créé par cet appel. L’annulation est contrôlée avant le point de publication ; si le lien a déjà réussi, on ne retire pas le résultat publié. Une erreur de nettoyage après succès est un avertissement explicite. La fermeture et le lien ne promettent aucune résistance à une coupure de courant sans protocole de synchronisation adapté.

Attendu mesurable : Sources normale/vide décompressables ; destination existante inchangée ; erreur/annulation sans nom final ; deux producteurs→un succès, un EEXIST et un seul gzip complet.

Pratique autonome : Écris un export de notes depuis son cahier des charges, puis éprouve entrée vide, Unicode, erreur tardive, annulation et concurrence. Explique aussi comment tu retrouverais un temporaire laissé par un arrêt brutal.

Limites : objet encore proposé hors app/lib. Node 26.13.1/NTFS local seulement ; pas de fsync ni panne matérielle ; nettoyage en erreur non forcé dans les sept essais.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
