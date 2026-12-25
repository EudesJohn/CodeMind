# Consultations primaires et interprétation

Date de consultation : **5 décembre 2026**. La liste suivante décrit des lectures ciblées réellement effectuées avec `webfetch`, en complément des sondes dont les horodatages et empreintes figurent dans `generated/2026-12-05/`. Elle n'est ni un catalogue publié ni une autorisation de reproduction. Les observations ci-dessous sont des notes d'audit ; aucune source n'est promue automatiquement au statut « Vérifiée ».

## Origine des choix d'architecture

| Réf. | Document et URL consultés | Localisateur / observation limitée | Conséquence proposée pour le projet |
| --- | --- | --- | --- |
| S1 | W3C, *PROV-DM: The PROV Data Model*, recommandation datée du 30 avril 2013. https://www.w3.org/TR/prov-dm/ | §2.1, §2.2.2 et §5 : entités, activités, agents, dérivations et provenance de la provenance. | Relier une version documentaire, son extraction, l'acteur de revue et le bloc pédagogique qui en dérive. Pas de revendication de conformité complète PROV. |
| S2 | CS50, *CS50's Introduction to Programming with Python*. https://cs50.harvard.edu/python/ | « Welcome », « How to Take this Course » et navigation des semaines 0–9. David J. Malan est identifié sur la page. Fonctions/variables en premier ; conditions puis boucles ; accès OpenCourseWare, remise d'exercices avec compte edX. | Séparer accessibilité de lecture et service de correction. Conserver l'ordre propre à ce cursus si on le référence. Date de publication et édition exacte non établies sur cette page. |
| S3 | CS50, *License*. https://cs50.harvard.edu/python/license/ | Section « License » : mention explicite CC BY-NC-SA 4.0, attribution, non commercial et partage à l'identique. | Enregistrer les obligations et examiner leur compatibilité avec chaque usage ; pas d'endossement Harvard ni de certification interne présentée comme officielle. Ceci reste une lecture de la notice, pas un avis juridique. |
| S4 | MIT OpenCourseWare, *6.0001 Introduction to Computer Science and Programming in Python*, automne 2016. https://ocw.mit.edu/courses/6-0001-introduction-to-computer-science-and-programming-in-python-fall-2016/pages/syllabus/ | « Course Info », « Course Information », « Problem Sets and Quizzes », « Calendar ». Ana Bell, Eric Grimson, John Guttag ; débutants ; Python 3.5 ; douze séances. Les quiz et finger exercises ne sont pas disponibles sur OCW, selon la page. | Garder la version historique ; ne pas inventer les évaluations absentes. La notice de pied de page renvoie à CC BY-NC-SA 4.0 ; conditions détaillées et exceptions de chaque ressource encore à vérifier. |
| S5 | MDN Web Docs / Mozilla Contributors, *Attribution and copyright licensing*. https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Attrib_copyright_license | « Documentation », « Code samples », « Logos… », « Linking… ». Le texte distingue les droits documentaires, les exemples de code et les marques ; les exceptions et l'historique doivent être contrôlés. | Appliquer les droits au composant exact, attribuer et signaler les modifications. Ne pas appliquer mécaniquement la licence de documentation à tous les actifs. |
| S6 | OWASP Cheat Sheet Series, *Server-Side Request Forgery Prevention*. https://cheatsheetseries.owasp.org/cheatsheets/Server_Side_Request_Forgery_Prevention_Cheat_Sheet.html | « Domain name », « URL », protections réseau : listes de destinations, contrôle des adresses résolues et liaison de la connexion à l'adresse validée ; redirections à contrôler. | L'outil de sondage local n'est pas un connecteur public sécurisé ; prévoir politique réseau et tests de changement DNS avant production. |
| S7 | OWASP GenAI, *LLM01:2025 Prompt Injection*. https://genai.owasp.org/llmrisk/llm01-prompt-injection/ | « Indirect Prompt Injections », « Prevention and Mitigation Strategies ». Documents externes potentiellement porteurs d'instructions ; le RAG n'élimine pas ce risque. | Corpus traité comme données non fiables, droits de modèle limités, format de réponse contrôlé et validations externes. Le titre observé est celui de l'édition 2025 ; il n'est pas présenté comme la dernière édition disponible. |

## Comparaison pédagogique préliminaire, sans création de cours

Le syllabus MIT (S4) place branchements/itérations avant décomposition/fonctions et comprend récursion, analyse d'efficacité, recherche et tri. CS50 Python (S2) commence par fonctions/variables et annonce notamment fichiers, expressions régulières et tests unitaires. Ce sont des choix de périmètre et d'ordre différents : ils doivent rester identifiables dans la base. Cette comparaison ne constitue ni une équivalence officielle ni la conception d'un nouveau programme accrédité.

Les douze séances MIT et les dix semaines CS50 ne doivent pas être transformées en niveaux universels. Le MIT indique Python 3.5 pour cette édition historique ; la compatibilité avec la version choisie pour un futur parcours doit être vérifiée ressource par ressource.

## Pistes dont la consultation est limitée aux métadonnées

Les dix dépôts GitHub fournis ont répondu à l'API de métadonnées. Leur code, leurs exercices, leurs dépendances et les licences de tous leurs liens n'ont pas été audités. Le résultat de `github-cs50-python` reste un 404 ; aucune référence de remplacement n'a été inventée.

Les pages de DCMI, LRMI, ACM/IEEE-CS/AAAI CS2023, NIST, RFC 9309 et d'autres institutions ont fait l'objet de sondes de titres/sommaires. Leurs titres constatés servent de pistes pour approfondir le modèle, pas de preuve que le projet implémente leurs exigences. La norme ISO/IEC/IEEE correspondant à un métier doit être recherchée et sa licence contrôlée avant toute utilisation ; aucune norme payante n'a été acquise.

Pour les langues, la sonde du CECR a reçu 403. Wiktionary et UNESCO sont des points de découverte consultés au niveau des métadonnées ; cela ne fournit pas encore de corpus linguistique, de grammaire validée ou de matériel phonétique utilisable.

La découverte dans les autres disciplines reste à effectuer avec les autorités pertinentes. Le moteur proposé devra exiger discipline, juridiction si nécessaire, public visé et usage des ressources avant de choisir un référentiel. Aucune source informatique ne sera substituée à un référentiel médical, juridique, agricole ou artistique.

## Blocages d'accès à conserver

Le moteur de recherche web général disponible a retourné HTTP 402. La connexion de cette intégration reste en attente ; aucun résultat de recherche non reçu n'est utilisé. Les consultations directes ci-dessus ont abouti séparément.

Le connecteur local a échoué sur la chaîne TLS de MIT OCW ; seule la lecture du syllabus par `webfetch` a été complétée. Les pages d'exercices et conditions détaillées MIT restent à examiner au-delà des métadonnées. OpenLearn et le CECR sont restés inaccessibles à la sonde. Les réponses trop grandes, les erreurs HTTP, TLS et DNS doivent rester distinctes d'un rejet de fiabilité scientifique.
