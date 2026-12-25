# Compléments documentaires ciblés — 0.10

Consultation du **6 décembre 2026**. Ce complément porte seulement sur **Pygame, Unity, Excel et Tailwind CSS**, puis sur les réserves de licence documentaire Solidity/Icarus. Il complète la recherche initiale sans la réécrire. Les décisions, routes et contrôles sont dans [research-complements-0.10.json](manuals/research-complements-0.10.json).

**Excel et Tailwind disposent de deux choix solides à transmettre pour import.** Pygame dispose d'un chapitre historique dont les droits sont explicites, avec des sections invariantes à conserver. Unity dispose de petits compléments adaptables, mais pas d'un manuel moderne complet validé.

| Cours | Choix exact | Droits du texte | Version et format | Limite déterminante |
| --- | --- | --- | --- | --- |
| Excel | OpenStax, *Workplace Software and Skills*, chapitres 9–12 | CC BY 4.0 dans la préface de l'édition figée | Commit `0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb`, 15 avril 2024 ; CNXML | Exclure quatre sections Google Sheets ; conserver cette édition antérieure au passage NC-SA |
| Tailwind CSS | Flowbite, démarrage, mode sombre et composants | Documentation CC BY 3.0 ; code publié MIT | Commit `86ac513fc4a7d11926692f13cad82dc68d4b90b9` ; Flowbite 5.0.0, Tailwind `^4.1.12` ; Markdown/Hugo | Complément Flowbite avec ses thèmes/plugins, pas référence officielle Tailwind |
| Pygame | *Learning with Python 3 (RLE)*, chapitre 17 PyGame | GFDL 1.3 ou ultérieure **avec sections invariantes** | Édition 2012, PyGame 1.9.1 ; source RST et HTML | Inclure Foreword, Preface, Contributor List et la licence ; compatibilité Pygame 2 non testée |
| Unity | Deux pages Wikibooks révisionnées ; exemples Stack Overflow Documentation via RIP Tutorial en complément historique | CC BY-SA 4.0 pour Wikibooks ; CC BY-SA 3.0 pour les textes RIP indiqués | Révisions Wikibooks de février 2025 ; corpus RIP autour de Unity 2017 ; HTML | Périmètres courts ; anciens exemples à corriger, aucune validation Unity 6 |

## Excel : une édition OpenStax réellement exploitable

Le dépôt de l'éditeur [openstax/osbooks-workplace-software-skills](https://github.com/openstax/osbooks-workplace-software-skills) a été vérifié. Son [historique avant fin 2024](https://github.com/openstax/osbooks-workplace-software-skills/commits/main/?until=2024-12-31T23:59:59Z) identifie **`0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb`**, du **15 avril 2024**. Les fichiers cités ci-dessous ont ensuite été reçus au commit exact.

La [préface m00105](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/modules/m00105/index.cnxml) dit explicitement : « *Workplace Software and Skills is licensed under a Creative Commons Attribution 4.0 International (CC BY) license, which means that you can distribute, remix, and build upon the content, as long as you provide attribution to OpenStax and its content contributors.* » Le [LICENSE de cette édition](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/LICENSE) contient `CC-BY 4.0`, et la [collection XML](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb/collections/workplace-software-skills.collection.xml) porte la même URL de licence. L'autorisation porte donc sur le contenu du livre, indépendamment des licences de Microsoft Excel.

La branche actuelle, résolue à `4ec59c186873eccfd21234586c6bfd9682532ead`, est passée à **CC BY-NC-SA 4.0** : [README actuel figé](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/4ec59c186873eccfd21234586c6bfd9682532ead/README.md), [licence actuelle figée](https://raw.githubusercontent.com/openstax/osbooks-workplace-software-skills/4ec59c186873eccfd21234586c6bfd9682532ead/LICENSE), et [historique de LICENSE](https://github.com/openstax/osbooks-workplace-software-skills/commits/main/LICENSE), qui situe ce changement au **24 mars 2026**. Ne pas mélanger les nouvelles révisions à l'édition CC BY. Le README au commit 2024 demandé a répondu 404 ; la preuve repose sur la préface, la collection et LICENSE reçus, sans inventer un ancien README.

Les **26 modules** des sous-collections 9 à 12 ont été acquis, hachés et parsés. Ils contiennent environ **53 033 mots dans leurs paragraphes**, mesure incluant Google Sheets et les mises en situation : ce n'est pas un nombre de mots Excel seul. Leur inventaire complet est dans [excel-inventory.json](../evidence/parallel-0.10/research-complements/excel-inventory.json).

| Sous-collection | Modules | Sélection pertinente |
| --- | --- | --- |
| 9 — Working with Spreadsheets | `m00001`–`m00009` | Scénario puis bases Excel, texte/nombres, calculs, formats/modèles : `m00001`–`m00005` ; exclure `m00006`–`m00009`, consacrés à Google Sheets |
| 10 — Advanced Excel Formulas, Functions, and Techniques | `m00010`–`m00016` | Scénario, Data Tables/ranges, formules, fonctions arithmétiques/statistiques/logiques, PivotTables, audit et formats avancés |
| 11 — Advanced Excel Spreadsheets: Statistical and Data Analysis | `m00017`–`m00022` | Scénario, validation, statistiques, What-If Analysis, PivotTables/Charts et graphiques d'analyse |
| 12 — Using Excel in Accounting and Financial Reporting | `m00023`–`m00026` | Scénario, bases comptables, fonctions financières et intégration comptable |

Route : `collections/workplace-software-skills.collection.xml` → modules dans l'ordre → `modules/<ID>/index.cnxml`, au même commit. La sélection Excel comprend donc **22 modules**, dont quatre introductions de chapitre, plus la préface pour les droits et auteurs. Les objectifs, questions et exercices sont réellement présents ; ce ne sont pas seulement des titres. Les sources brutes sont déjà dans le dossier de preuve.

Attribuer OpenStax/Rice et les auteurs principaux **Tammie Bolling, Angela Mitchell, Tanya Scott et Nyrobi Wheeler**, en conservant les autres contributeurs de la préface. Conserver titres, formules, tableaux et liens entre modules. La préface autorise le remix et explique les crédits d'art ; les figures Microsoft portent notamment « Used with permission from Microsoft ». Garder ces mentions et examiner les médias séparément. Cette recherche n'a acquis ni les captures ni les classeurs et solutions réservées aux enseignants.

La préface vise Microsoft 365, sans numéro de build. Ne pas annoncer une validation de l'interface de décembre 2026, de VBA, Power Query, Power Pivot ou des toutes dernières fonctions. L'ancienneté de l'édition doit rester visible.

## Tailwind : Flowbite v4 confirmé et sélection précise

Au commit demandé **`86ac513fc4a7d11926692f13cad82dc68d4b90b9`**, [package.json](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/package.json) donne **Flowbite 5.0.0** et une dépendance **`tailwindcss: ^4.1.12`**. L'[introduction](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/introduction.md) et le [quickstart](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/quickstart.md) déclarent que le parcours courant fonctionne avec **Tailwind v4** et donnent aussi des migrations depuis v3. La contrainte npm ne fige pas un patch exact de toute l'installation.

La [source de licence au commit](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/license.md), sous le titre **Documentation**, dit « *The docs code is licensed under the CC BY 3.0.* » Le [site rendu](https://flowbite.com/docs/getting-started/license/) confirme au pied de page « Code licensed MIT, docs CC BY 3.0 ». La source contient aussi le texte intégral MIT du code publié et l'attribution de documentation dérivée de **Bootstrap authors / Twitter Inc.**, adaptée à Tailwind et Flowbite. Ces attributions restent nécessaires.

Les six fichiers suivants ont tous répondu 200 avec un véritable contenu explicatif et des exemples :

1. `content/getting-started/introduction.md`
2. `content/getting-started/quickstart.md`
3. `content/customize/dark-mode.md`
4. `content/components/buttons.md`
5. `content/forms/input-field.md`
6. `content/components/modal.md`

Préfixe brut exact : `https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/`. Le JSON annexe donne leurs chemins et les reçus de contrôle ; tous les corps sont conservés dans les preuves.

Importer le **Markdown/Hugo avec ses blocs de code HTML/CSS/JS**, en traitant `code`, `example`, `ref`, `param` et `current_version`. Un parseur Markdown qui supprime les shortcodes pourrait perdre les exemples. Les tokens comme `bg-neutral-primary` et `rounded-base` dépendent du thème Flowbite v5 ; ne pas les présenter comme des utilitaires Tailwind utilisables sans sa configuration.

Conserver la licence CC BY 3.0 de la documentation et la notice MIT du code, signaler les adaptations, exclure les reprises Pro/EULA et examiner séparément Figma, polices, iframes vidéo et médias externes. Le code source de licence suffit à conserver la notice MIT ; un fichier supposé `LICENSE` à la racine a répondu 404 et n'est pas invoqué comme preuve. Ce complément ne donne aucun droit nouveau sur le site officiel Tailwind, toujours identifié comme propriétaire dans la recherche précédente.

## Pygame : un chapitre avec une permission dans le fichier lui-même

Le [chapitre 17 PyGame](https://openbookproject.net/thinkcs/python/english3e/pygame.html) de *How to Think Like a Computer Scientist: Learning with Python 3 (RLE)*, par **Peter Wentworth, Jeffrey Elkner, Allen B. Downey et Chris Meyers**, possède une [source RST téléchargeable](https://openbookproject.net/thinkcs/python/english3e/_sources/pygame.txt). Elle contient **50 680 octets**, des explications de boucle de jeu, événements, surfaces, mouvement, animation, sprites et son, avec code et exercices. Elle annonce explicitement **PyGame 1.9.1** ; le copyright et les dates de modification correspondent à 2012.

Les premières lignes du RST accordent copie, distribution et modification sous **GFDL 1.3 ou toute version ultérieure**, puis précisent :

> with Invariant Sections being Foreword, Preface, and Contributor List, no Front-Cover Texts, and no Back-Cover Texts.

Il serait donc incorrect de l'étiqueter « GFDL sans sections invariantes ». Les [notices de copyright](https://openbookproject.net/thinkcs/python/english3e/_sources/copyright.txt), le [texte GFDL](https://openbookproject.net/thinkcs/python/english3e/_sources/fdl-1.3.txt), et les sources **foreword.txt**, **preface.txt**, **preface3-rle.txt** et **contrib.txt** ont tous répondu 200 sous le même préfixe `_sources/`. Les corps sont conservés. Inclure les sections invariantes inchangées, les notices et la licence ; garder aussi Preface-3 pour le contexte de l'édition. Un extrait adapté doit respecter les dispositions GFDL applicables aux versions modifiées, conserver les attributions et fournir les sources transparentes RST.

Ce chapitre est une option concrète si le futur import conserve ces obligations. Aucun commit Git de cette copie n'a été résolu : l'identifiant stable disponible ici est le **SHA-256 du RST `9cc8053ba07622091ec49bedbfc5e2ade16010a4ed23b795fb042c90927b69aa`**, avec URL et date de réception. La compatibilité avec Pygame 2 reste à tester ; les sons et images référencés ne sont pas acquis. Cette preuve concerne ce chapitre du livre, sans résoudre les droits de toute la prose du manuel officiel Pygame.

## Unity : deux compléments étroits, avec leurs limites

Les deux pages Wikibooks [Transforms and hierarchies, révision 4473266](https://en.wikibooks.org/w/index.php?title=Unity/Transforms_and_hierarchies&oldid=4473266) et [Sprites and Sprite Sheets, révision 4473167](https://en.wikibooks.org/w/index.php?title=Unity/Sprites_and_Sprite_Sheets&oldid=4473167) ont été reçues à leurs révisions de **février 2025**, avec **CC BY-SA 4.0 explicitement liée pour le texte**. Elles donnent de courtes explications sur coordonnées, parentage, mouvement C#, import et découpage de sprites. Attribuer les contributeurs via leurs historiques et conserver la licence et les modifications. Elles ne fournissent pas de version Unity précise ni de projet complet.

Le livre Wikibooks est incomplet : le sommaire contient des liens rouges. La page *Components Overview*, consultée mais écartée de la sélection, assimile les GameObjects à ECS/DOTS sans nuance suffisante. Elle ne doit pas devenir une validation d'architecture Unity.

Le corpus [Unity3D de RIP Tutorial](https://riptutorial.com/unity3d), issu de **Stack Overflow Documentation**, apporte des textes supplémentaires sous **CC BY-SA 3.0**. Le pied de page vise expressément le « modified text », nomme sa provenance et renvoie aux contributeurs ; il ne s'agit pas d'une MIT déduite du moteur. La [page officielle Stack Overflow sur les licences](https://stackoverflow.com/help/licensing), effectivement reçue, confirme BY-SA 3.0 pour la période du 8 avril 2011 au 2 mai 2018. La copie consultée est celle de RIP ; le dump primaire Stack Overflow n'a pas été acquis.

Trois exemples réels et leurs attributions ont été lus :

| Texte | Attribution propre | Intérêt et réserve |
| --- | --- | --- |
| [Transforms — Overview](https://riptutorial.com/unity3d/example/7158/overview) | [Contributeurs de 7158](https://riptutorial.com/contributor?exampleId=7158) | Déplacement, rotation, LookAt et mise en garde Rigidbody ; corriger `vector3` en `Vector3` et le commentaire trompeur de `RotateAround` autour de l'origine |
| [Parenting and Children](https://riptutorial.com/unity3d/example/7478/parenting-and-children) | [Contributeurs de 7478](https://riptutorial.com/contributor?exampleId=7478) | Parentage, recherche des enfants, ordre des frères ; `FindChild` est une API historique à réviser |
| [No overridden methods](https://riptutorial.com/unity3d/example/9565/no-overridden-methods) | [Contributeurs de 9565](https://riptutorial.com/contributor?exampleId=9565) | Explication des messages Awake/Start/Update et du coût des appels ; contexte d'implémentation historique |

Les pages `/topic/` sont souvent des sommaires ; suivre les vrais `/example/` et conserver les blocs `pre/code`, le texte, les auteurs et les modifications. Ne pas intégrer publicités, listes de liens promotionnels et encarts ChatGPT comme contenu pédagogique. Le tableau des versions du corpus s'arrête à **Unity 2017.1.0** ; ses seuils de licences et procédures d'installation ne doivent pas être repris comme actuels. Le PDF proposé a répondu **406** : seule la route HTML est vérifiée, sans commit immuable confirmé.

Ces textes sont adaptables avec leurs obligations BY-SA, mais le passage à un cours Unity 6 demanderait correction et exécution des exemples. Aucun manuel contemporain complet et librement adaptable n'est confirmé par cette mission. Le manuel Unity officiel reste soumis aux restrictions précédemment relevées.

## Solidity et Icarus : les réserves restent ouvertes

Pour **Solidity 0.8.30**, de nouvelles pièces primaires ont été consultées au commit **`73712a01b2de56d9ad91e3b6936f85c90cb7de36`** : [docs/conf.py](https://raw.githubusercontent.com/argotorg/solidity/73712a01b2de56d9ad91e3b6936f85c90cb7de36/docs/conf.py), [docs/README.md](https://raw.githubusercontent.com/argotorg/solidity/73712a01b2de56d9ad91e3b6936f85c90cb7de36/docs/README.md), [docs/contributing.rst](https://raw.githubusercontent.com/argotorg/solidity/73712a01b2de56d9ad91e3b6936f85c90cb7de36/docs/contributing.rst) et [listing docs](https://github.com/argotorg/solidity/tree/73712a01b2de56d9ad91e3b6936f85c90cb7de36/docs). Elles confirment auteur, copyright, sources et construction, mais n'ajoutent pas de déclaration visant clairement toute la prose. La GPL-3.0 du projet demeure la base d'interprétation de l'import de l'agent langages ; **ce complément ne certifie pas davantage sa portée documentaire** et ne lui attribue ni CC BY ni GFDL.

Pour **Icarus 12.0**, [Documentation/conf.py](https://raw.githubusercontent.com/steveicarus/iverilog/4fd5291632232fbe1ba49b2c26bb6b2bf1c6c9cf/Documentation/conf.py), [index.rst](https://raw.githubusercontent.com/steveicarus/iverilog/4fd5291632232fbe1ba49b2c26bb6b2bf1c6c9cf/Documentation/index.rst) et le [listing documentaire](https://github.com/steveicarus/iverilog/tree/4fd5291632232fbe1ba49b2c26bb6b2bf1c6c9cf/Documentation) ont été lus au commit **`4fd5291632232fbe1ba49b2c26bb6b2bf1c6c9cf`**. Copyright Stephen Williams 2022 et sommaire Sphinx sont confirmés ; aucun octroi documentaire nouveau n'a été trouvé. Le COPYING du simulateur et un copyright Sphinx ne deviennent pas une citation explicite de licence des RST.

Ce sont des **licences de texte non confirmées dans cette recherche**, pas des conclusions d'interdiction. La divergence entre la prudence de la recherche initiale et l'interprétation appliquée aux assets langages est signalée au parent ; aucun de ces assets n'a été modifié.

## Preuves et transmission

Les consultations ont utilisé le réseau du projet avec **`require_proxy=True`, HTTPS et vérification TLS**, sans afficher la configuration ou des secrets. Les refus API sont enregistrés sans conserver leur corps susceptible de contenir une adresse réseau. Le moteur de recherche intégré a répondu HTTP 402 et deux requêtes API GitHub ont répondu 403 ; les refus et erreurs ne sont pas comptés comme des textes pédagogiques reçus.

Les [reçus regroupés](../evidence/parallel-0.10/research-complements/consultations.json) donnent **102 URL consultées**, dont **92 réponses 200**, **7 refus HTTP** et **3 erreurs de transport**. **97 corps conservés** ont leur taille et leur SHA-256 revérifiés ; deux autres empreintes concernent les corps API volontairement non conservés. Les licences légales complètes CC BY 3.0, CC BY-SA 3.0, CC BY 4.0 et GFDL, ainsi que les notices propres aux auteurs, sont dans les fichiers `.body` référencés par les reçus. Les pages de découverte, les sommaires et les refus expliquent pourquoi ce total ne mesure pas un nombre de chapitres.

La [vérification locale](../evidence/parallel-0.10/research-complements/verification.json) est reproductible sans réseau :

```powershell
python -B evidence/parallel-0.10/research-complements/verify_evidence.py
```

Ordre proposé au parent : **Excel OpenStax 2024**, puis **Flowbite v4**, puis **Pygame avec son appareil GFDL**. Pour Unity, les deux pages Wikibooks sont un petit complément, et les exemples RIP demandent une révision pédagogique avant publication. Garder Solidity/Icarus marqués comme non clarifiés sur la portée du texte tant qu'une preuve nouvelle ne justifie pas un autre statut.

Écritures limitées à ce rapport, au JSON annexe et à `evidence/parallel-0.10/research-complements/`. Aucun registre, index, asset ou script commun n'a été modifié. Aucun Flutter, Gradle, commit, installation ou autre agent n'a été lancé.
