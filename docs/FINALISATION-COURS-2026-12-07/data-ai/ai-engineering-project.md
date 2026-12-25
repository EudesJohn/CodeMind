# Assistant documentaire de référence — contrats locaux

L’application de laboratoire doit recevoir une question bornée, choisir des passages accessibles au groupe de la session, répondre depuis une source autorisée et distinguer absence documentaire, sortie invalide et indisponibilité. Le modèle de génération reste une dépendance à éprouver séparément. Le programme `evidence/course-finish-20261207/data-ai/projects/ai_reference.py` utilise explicitement un double déterministe local, une recherche exacte par jour et une extraction exacte du passage. Il ne simule pas un résultat réseau réellement obtenu.

Le cahier demande un corpus avec identifiants de version et droits, une normalisation annoncée, un refus des questions invalides, zéro transmission de contexte interdit, un schéma de sortie exact, une référence autorisée, une extraction fidèle, deux tentatives au maximum sur timeout et retrait effectif d’une source supprimée. Les données sont fictives ; les journaux ne contiennent aucune clé.

```powershell
python evidence/course-finish-20261207/data-ai/projects/ai_reference.py
```

Le programme conserve le corpus, ses résultats, versions et empreinte du programme dans un reçu horodaté indexé par `ai-project-index.json`. Les cas incluent jour connu et normalisé, jour absent, information interdite, entrée vide/type invalide/taille excessive, service indisponible, JSON incorrect, schéma/type invalide, mauvaise valeur avec source existante, citation interdite et source retirée.

La revue doit vérifier les frontières de données et de droits dans le programme, puis suivre le chemin de chaque cas jusqu’au résultat. Pour le projet complet du cours, restent obligatoires une récupération lexicale/vectorielle évaluée, découpage/provenance/citations, SDK réel et modèle autorisé, mesure des sorties et coûts, streaming/annulation, observabilité et reprise du système complet. Les résultats locaux ne ferment aucune de ces parties.
