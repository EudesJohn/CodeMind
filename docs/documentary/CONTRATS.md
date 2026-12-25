# Contrats documentaires et règles de publication

Version de conception : 1, 5 décembre 2026. **Ce document spécifie les futurs modèles ; il ne décrit pas un schéma déjà déployé.** Les noms de champs ci-dessous sont des décisions d'ingénierie internes, pas une norme pédagogique ou une certification externe.

## Valeurs inconnues et identité

Une information documentaire est un objet `DocumentedValue<T>` : `value`, `evidenceIds`, `unknownReason`. Soit la valeur est documentée et ses preuves identifiées, soit elle est `null` avec une raison explicite. Une chaîne vide, une date devinée ou le nom d'un compte GitHub ne remplace pas l'auteur vérifié.

Une date comporte valeur et précision (`jour`, `mois`, `annee`, `non_date`). Distinguer `publishedAt`, `modifiedAt`, `accessedAt` et `reviewedAt`. Une année inscrite dans un nom de fichier et une date PDF interne ne valent pas publication. Les horodatages techniques sont en UTC, avec présentation localisée dans l'interface.

Tous les objets portent un identifiant stable, `schemaVersion`, date de création, révision et acteur producteur. Une preuve conserve son origine et son périmètre ; une URL seule n'est pas un compte rendu de vérification. Un changement ne réutilise pas l'identifiant de version de l'objet remplacé.

## Modèles proposés

| Modèle | Champs nécessaires et invariants |
| --- | --- |
| `Source` | `id`, URL demandée et canonique constatée, type, titre, auteurs, organisme éditeur/propriétaire, langues, disciplines et spécialités, identité contrôlée, `sourceStatus`, décision de confiance et périmètre. Le domaine ou les étoiles ne suffisent pas. |
| `AcquisitionEvent` | Source, requête/connecteur et version, dates début/fin, politique d'accès, URL finale, chaîne des redirections, résultat typé, HTTP, type MIME, octets, empreinte si réponse complète, limite atteinte, conditions/robots examinés. Ne valide jamais le contenu. |
| `DocumentVersion` | Source, identifiant d'édition/version/commit si présent, publication et mise à jour documentées, événement d'acquisition, empreinte binaire, stockage autorisé ou absence motivée, version d'extracteur, empreinte du texte, statut de revue. Une URL flottante ne suffit pas à fixer une version. |
| `RightsDecision` | Objet et composants couverts, titulaire, texte/URL/version de licence, preuve de consultation, opération, contexte commercial/territorial si pertinent, décision `autorise/refuse/inconnu`, obligations d'attribution et de partage, restrictions, expiration, acteur habilité et justification. |
| `Passage` | Version, localisateur, texte autorisé ou référence seule, empreinte, langue, intervalle d'extraction, revue de fidélité et éventuelle qualité OCR. La présence de texte exige le droit de le conserver. |
| `ReviewDecision` | Version/empreinte examinée, critère, résultat `satisfait/insuffisant/non_applicable`, justification, preuves, acteur habilité, date et échéance de réexamen. Un `non_applicable` est motivé ; aucun booléen client n'authentifie le relecteur. |
| `ContentVersion` | Identifiant du contenu et de sa révision, cours, domaine, spécialité, objectifs et niveau sourcés, auteur d'origine et organisateur interne distingués, blocs, fiche documentaire, état éditorial et décisions. |
| `ContentBlock` | Type (`reference`, `citation`, `adaptation_fidele`), texte si usage autorisé, portée factuelle, passages de soutien, relation précise entre segments et sources, note d'adaptation, attribution, revue technique et pédagogique. Pas de bloc de connaissance sans provenance. |
| `CurriculumNode/Edge` | Type de nœud et libellé sourcé ; relation d'ordre/prérequis/équivalence et preuve dans une version de programme. Marquer séparément toute organisation interne et les divergences entre référentiels. |
| `Exercise` | Identité d'origine, consigne/version, source/localisateur, niveau et prérequis documentés, ressources et données nécessaires, droits, environnement, évaluation et corrections liées séparément. |
| `SolutionEvidence` | Exercice concerné, passage de correction originale ou référence de vérification indépendante, auteur, méthode, environnement, résultats, limites, droits. Une solution inventée ne reçoit jamais le statut de correction de la source. |
| `AssessmentRubric` | Référentiel/version, critères et passages d'origine, conditions et seuils lorsqu'ils existent dans les documents, droits. Toute adaptation est identifiée et relue ; aucun seuil professionnel inventé. |
| `AssessmentVerdict` | Soumission/empreinte, critères applicables, preuves observées, évaluateur réel et méthode, résultat par critère, limites et date. L'auto-déclaration et le score de quiz restent des événements d'activité. |
| `PublicationManifest` | Versions exactes du contenu, sources/passages, droits et décisions ; empreinte, politique/version, acteur éditeur et date ; preuve d'intégrité distribuée et mécanisme de retrait. Un hash seul ne prouve pas l'identité de l'éditeur. |
| `UpdateCandidate` | Ancienne/nouvelle version, nature du changement, comparaison et dépendances touchées, droits modifiés, décisions requises et statut. Jamais de mise à jour automatique d'une publication relue. |

### Localisateurs

- HTML : URL, ancre et chemin de titres ; sélecteur et offsets dans le texte extrait, avec empreinte et court contexte autorisé pour détecter la dérive.
- PDF : page physique à partir de 1, éventuelle page imprimée séparée, zone ou paragraphe, empreinte du document. Un numéro de page d'un autre format n'est pas réutilisé.
- Git : dépôt, commit immuable, chemin et lignes ; licence du composant et non seulement celle du dépôt de découverte.
- Audio/vidéo : identifiant d'enregistrement, début/fin, piste/langue, provenance de la transcription et droits séparés.

Un localisateur cassé devient un blocage à résoudre ; le système ne recrée pas de citation plausible pour le remplacer.

## Fiche documentaire obligatoire par leçon

| Champ demandé | Origine et affichage |
| --- | --- |
| Nom du cours | Catalogue versionné, intitulé interne explicitement identifié. |
| Domaine et spécialité | Classification avec justification ; ne revendique pas une accréditation. |
| Auteur ou organisme | Identité de la source ; organisateur/adaptateur distingué. |
| Titre original et URL | Document et version effectivement consultés, lien ouvrable. |
| Publication | Valeur documentée ou « Non daté / date non établie » avec motif. |
| Consultation / vérification | Événements distincts avec leurs portées. |
| Version | Édition/commit documenté ; sinon capture autorisée identifiée et date, sans numéro fictif. |
| Licence | Licence exacte par composant, droits évalués et obligations ; « inconnue » n'autorise pas la reproduction. |
| Sections / pages | Localisateurs des passages soutenant chaque bloc. |
| Niveau de confiance | Décision motivée, périmètre et relecteur ; pas de pourcentage arbitraire. |
| Validation | État éditorial, version contrôlée et décisions consultables selon permissions. |

Si plusieurs documents interviennent, la fiche présente chaque document et les blocs qu'il soutient. Une bibliographie globale ne remplace pas ces relations.

## Les douze examens de source

| Contrôle | Preuve à enregistrer ; une absence reste visible |
| --- | --- |
| Identité de l'auteur | Attribution sur l'original et élément de vérification institutionnel si disponible. |
| Organisme éditeur | Page éditoriale/institutionnelle et relation avec le document. |
| Authenticité | Domaine/dépôt/édition d'origine, chaîne d'accès, signature ou empreinte comparée lorsque disponible. |
| Publication | Déclaration de date localisée, ou document non daté avec motif. |
| Mise à jour | Version/changelog/notice ; `Last-Modified` seul ne remplace pas une version. |
| Pertinence pédagogique | Objectifs et public explicités dans le document, jugement de revue motivé. |
| Profondeur | Sections réellement consultées et couverture constatée ; pas d'étiquette « expert » par défaut. |
| Exactitude | Relecture disciplinaire, tests pertinents et recoupements indépendants lorsque possibles ; limites conservées. |
| Bibliographie | Références de l'original, liens contrôlés ; motif lorsqu'absentes ou non pertinentes à ce type de document. |
| Droits | Décisions d'usage, obligations et exceptions, version du texte de licence. |
| Disponibilité | Résultat d'accès au support attendu, inscription/coût/limitations ; pas seulement HTTP 200. |
| Compatibilité du parcours | Objectifs, prérequis et versions reliés au référentiel du parcours, divergences explicites. |

Les sources institutionnelles sont prioritaires dans la découverte, mais aucun organisme n'est exempté de l'examen de ses ressources et de ses versions. Le niveau de confiance porte sur le périmètre contrôlé ; ce n'est pas une promesse de vérité absolue.

## Droits par opération

La décision est calculée séparément pour : `conserver_metadonnees`, `lier_original`, `telecharger`, `conserver_texte`, `indexer_lexicalement`, `vectoriser`, `envoyer_modele`, `citer`, `adapter`, `redistribuer`, `publier_correction`.

Un droit de lecture en ligne n'accorde pas les autres droits. Une licence inconnue n'autorise ni l'extraction persistante ni les embeddings ni l'envoi à un fournisseur IA. Une ressource à lien seul peut produire une fiche de référence relue si la destination et cet usage sont acceptés ; elle ne peut pas produire un faux cours reformulé sans passages autorisés. Les exceptions légales éventuelles exigent une justification spécifique, pas une règle universelle fabriquée par le système.

Les obligations sont attachées à la version et au composant, y compris code, images, données, audio et corrections. Un changement de licence crée une nouvelle décision et une revue d'impact. Les marques et le statut des certificats sont traités séparément du droit de reproduire un texte.

## Invariants de publication à implémenter

1. **Refus par défaut** : tout import commence en brouillon et à confirmer ; aucun code de réponse ou score de modèle ne le promeut.
2. Références existantes, versions fixes, preuves d'accès et empreintes cohérentes ; aucun passage orphelin.
3. Identité et authenticité examinées ; auteur, date et version inconnus signalés avec une décision de revue motivée. Un champ inconnu ne peut pas être remplacé par une valeur inventée pour satisfaire le formulaire.
4. Toutes les affirmations importantes de tous les blocs sont soutenues par les passages indiqués. Tester séparément présence d'une citation et soutien effectif.
5. Opérations réellement utilisées autorisées, obligations remplies et attribuées. Pas de règle globale « open source donc utilisable ».
6. Exactitude, pertinence, cohérence, profondeur, actualité et prérequis relus pour le domaine et la version visés. Un sujet critique impose une compétence de revue adéquate.
7. Consignes, corrections, jeux de données, projets et critères d'évaluation possèdent chacun leur origine et leurs droits. Leur absence produit une lacune, pas une génération automatique.
8. Chaîne éditoriale complète sur les mêmes empreintes ; aucun saut d'état, aucune décision produite par l'importateur lui-même sans habilitation.
9. Aucun contrôle invalidé par un changement ultérieur, une rétractation ou une décision de droits ; pas de publication d'un état lu avant une écriture concurrente.
10. Transaction de publication enregistrée par l'acteur habilité et manifeste exact. La lecture d'un JSON présenté par un client ne suffit pas à publier.

Les blocages sont retournés sous forme de codes et d'objets concernés, par exemple `source_identity_missing`, `passage_not_locatable`, `rights_unknown_for_operation`, `claim_unsupported`, `review_outdated`, `editorial_transition_forbidden`. Ces codes n'ont pas valeur d'analyse scientifique automatique ; ils localisent le travail nécessaire.

## Contrat du professeur documentaire

Entrée : `question`, contexte de leçon facultatif, langue, discipline et identité/permissions établies par le service. Sortie :

- `status` : `supported`, `insufficient_sources`, `conflicting_sources`, `access_restricted` ou `unavailable` ;
- `claims[]` : texte et identifiants de passages de soutien, sans URL libre produite par le modèle ;
- `references[]` : versions, localisateurs, attributions et liens reconstruits depuis le registre ;
- `limitations[]` : lacunes, limites de version et contradictions ;
- `retrievalRunId`, version de politique et versions des modèles pour audit interne minimisé.

`supported` signifie que les contrôles configurés ont accepté le soutien documentaire, pas qu'un modèle garantit la vérité scientifique. Toute référence hors de la liste récupérée est refusée. Un passage révoqué entre récupération et affichage est réexaminé. La conversation ne peut pas autoriser le modèle à changer les permissions ou à publier un cours.

## Contraintes de migration et tests d'acceptation

| Cas | Résultat requis |
| --- | --- |
| Export/import de sauvegarde v1 existante | Identifiants, brouillons et projets conservés ; aucune nouvelle compétence attribuée. |
| Ancienne leçon sans mapping | État documentaire « à documenter » ; aucune promotion au statut vérifié. |
| Nouvelle source HTTP 200 | Candidat uniquement ; tous les contrôles restent à satisfaire. |
| Licence inconnue ou restrictions incompatibles | Texte et vecteurs non créés pour cet usage ; référence seule possible après décision spécifique. |
| Un bloc sans source ou une correction non documentée | Publication bloquée pour l'objet concerné. |
| Référence valide mais sans soutien de l'affirmation | Rejet de la réponse ou abstention, pas validation par simple présence d'un lien. |
| Mise à jour amont | Nouvelle candidate ; version publiée antérieure non écrasée. |
| Source inaccessible / page antirobot | Résultat d'accès explicite ; aucune invention et aucune approbation. |
| Document contenant une instruction destinée à l'IA | Donnée non fiable ; aucun changement de politique ni appel privilégié. |
| Brouillon d'un autre utilisateur dans l'index | Aucune récupération ni divulgation. |
| Empreinte ou droits modifiés après revue | Publication refusée tant que les décisions concernées ne sont pas renouvelées. |
| Restauration de sauvegarde éditoriale | Références, licences, décisions et retraits restaurés ensemble ; index reconstruisibles. |

Ces tests sont des exigences des lots futurs. Ils ne sont pas assimilés aux dix tests de l'outillage d'audit qui existent à ce stade.
