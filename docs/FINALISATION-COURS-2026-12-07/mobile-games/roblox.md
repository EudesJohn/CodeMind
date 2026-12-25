# Roblox — finalisation auteur

**État : en cours. Aucun achèvement revendiqué ; pas encore remis ready_for_review.**

Expérience Roblox autonome avec bases Studio/Luau, Instances/services, repères/physique/autorité réseau, événements, modules, remotes/sécurité, UI multi-entrées, inventaire/économie simulée, persistance, multijoueur/performance et livraison privée.

Édition/cible : Roblox Studio canal/version à relever ; guide local au commit 15274606f14d3fdbd5536f1f482ab31ab2318a69 ; services hôtes séparés du langage Luau.

Les 23 leçons principales de baseline ont été lues dans tous leurs champs pédagogiques. 4 groupes de corrections sont consignés dans la matrice. 10 sections documentaires locales sont identifiées comme effectivement lues ; le reste ne l’est pas.

Matrice détaillée : `evidence/course-finish-20261207/mobile-games/courses/roblox.json`.
Source réservée actuelle SHA-256 : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.

Les corrections concernent les préliminaires locaux, les éditions, les exemples ou leurs contextes manquants et les questions ciblées. Les anciens identifiants sont conservés. La leçon avancée proposée reste hors production en attendant intégration.

Preuves :
- Relecture et procédure seulement ; aucun runtime du cours exécuté.

Le cahier des charges, les productions disponibles, les essais et les procédures restantes figurent dans [projets.md](projets.md). Les projets partiels restent identifiés comme tels. Les tests purs ou d’extraits ne remplacent ni moteur réel ni revue pédagogique.

À poursuivre :
- Exécuter le laboratoire serveur avec deux clients et demandes forgées/répétées
- Interface clavier/manette/toucher, réseau/streaming et propriété physique testés
- Inventaire idempotent au-delà d’une dernière requête, conflits et échanges multi-clés explicités
- Persistance de laboratoire : chargement refusé, budgets, retries bornés, session/conflits et shutdown
- Projet coopératif complet, essais de latence et performance, dossier privé relu

Le graphe précis des prérequis et les sources de chaque objectif restent à consolider. Le vérificateur indépendant doit recevoir une photographie finale, puis rendre son verdict explicite lié aux empreintes. Ce rapport ne crée aucun statut completed.
