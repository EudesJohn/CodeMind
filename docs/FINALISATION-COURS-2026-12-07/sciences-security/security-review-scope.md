# Périmètre de la relecture de sécurité

Date : 7 décembre 2026. Auteur : session `ses_e15f8736e3694a1a9ffb1c2829b309f4`.

Le code de production autorisé est le contenu pédagogique de `app/lib/data/curricula/professional_sciences.dart` (Dart). Le laboratoire de référence sera écrit dans le dossier de preuves du lot, avec Python 3.14, SQLite standard et une page HTML/JavaScript locale. Aucune application de production, donnée réelle, identité externe ou infrastructure n’est concernée.

Frontières : navigateur vers service local ; JSON reçu vers contrat de données ; compte fictif vers objets privés ; données stockées vers DOM ; identifiant de document vers fichier connu ; sauvegarde vers restauration. Les seules dépendances du service seront celles de la bibliothèque standard Python. Les primitives de hachage et de hasard seront celles de `hashlib`/`secrets`, sans algorithme cryptographique inventé.

Chapitres ASVS 4.0.3 utilisés comme grille de revue : V1 architecture, V2 authentification, V3 sessions, V4 autorisations, V5 validation/sortie/SQL, V6 primitives, V7 erreurs/journaux, V8 protection des données, V9 transport, V11 logique, V12 fichiers et ressources, V13 HTTP, V14 configuration. V10 sera limité à l’intégrité des fichiers et à l’inventaire. Il s’agit de repères de revue, pas d’une attestation de conformité ASVS. Le manuel source effectivement embarqué est le WSTG v4.2 historique, avec sa révision précise.

La compétence `secure-code-review` est utilisée pour la grille et la relecture statique. Sa restriction de lecture seule ne remplace pas la mission explicite de l’utilisateur d’écrire et d’exécuter les corrections et exemples du laboratoire. Aucun changement de logique de sécurité d’un produit réel n’est autorisé ou nécessaire. Les modifications pédagogiques et le laboratoire fictif restent soumis à la revue indépendante déjà demandée. Toute correction dans un fichier partagé sera une proposition exacte à l’intégrateur.

Retour arrière : conserver les extraits initiaux et leurs SHA dans les preuves ; retirer uniquement les ajouts du présent lot ou rétablir les champs exacts depuis la baseline après décision de l’intégrateur. Ne pas réinitialiser le dépôt ni écraser des travaux concurrents.
