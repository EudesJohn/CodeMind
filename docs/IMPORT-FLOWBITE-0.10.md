# Import Flowbite pour Tailwind CSS — 0.10

Import effectif du **6 décembre 2026** : **6 pages originales, 115 sections, 459 blocs dont 85 blocs de code, 230 582 caractères et une partie locale**. Le nouveau document **`flowbite-tailwind`** est destiné au cours **`tailwindcss`**. Il conserve les **86 commentaires HTML** des exemples de modales.

Le [manifeste de source](../tools/manuals/flowbite_sources.json) et le [manifeste d'intégration simple](../evidence/parallel-0.10/flowbite/integration.json), de forme `{sources:[{id,title,url,courseIds,documentId,...}]}`, sont prêts pour le parent. L'asset est [flowbite-tailwind.json](../app/assets/manuals/flowbite-tailwind.json), en schéma 2, accompagné de sa [partie de contenu](../app/assets/manuals/parts/flowbite-tailwind-85b52b01bf8fef469027.json).

## Sources et périmètre

Source : **`themesberg/flowbite`**, commit **`86ac513fc4a7d11926692f13cad82dc68d4b90b9`**. Le `package.json` de cette révision confirme **Flowbite 5.0.0** et une dépendance **Tailwind CSS `^4.1.12`** ; les guides annoncent Tailwind v4. L'acquisition a entièrement réutilisé les neuf réponses déjà reçues pendant la recherche, après contrôle des tailles et SHA-256 attendus. Aucun téléchargement supplémentaire n'a été nécessaire.

Les six pages sont importées dans cet ordre. Chaque section porte `sourcePath`, `sourceRevision`, le libellé `stage` et un **`navigationStage` explicite** compatible avec la navigation existante.

| Fichier sous le commit | Contenu | `navigationStage` |
| --- | --- | --- |
| `content/getting-started/introduction.md` | Présentation, installation, fonctionnement et intégrations | `start` |
| `content/getting-started/quickstart.md` | Installation npm/CDN, API JavaScript et TypeScript | `start` |
| `content/customize/dark-mode.md` | Variante CSS, préférence et bascule de thème | `foundations` |
| `content/components/buttons.md` | Boutons, styles et variantes | `foundations` |
| `content/forms/input-field.md` | Champs de formulaire, états et exemples | `foundations` |
| `content/components/modal.md` | Dialogues, attributs de données et contrôle JavaScript | `practice` |

Préfixe d'acquisition exact : `https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/`. Les métadonnées `pageInventory` conservent URL publique, URL source, date de réception, empreinte, taille, frontmatter original et inventaire des shortcodes littéraux. La couverture `snapshot` signifie **toutes les six pages déclarées** ; `corpusCoverage: partial_selection` indique que le reste de Flowbite n'est pas importé.

Les groupes de navigation sont **61 sections `start`, 33 `foundations` et 21 `practice`**. Les libellés de lecture sont « Découvrir et préparer Flowbite », « Configurer le mode sombre », « Construire boutons et formulaires » et « Utiliser des modales interactives ».

## Fidélité et shortcodes

Le parseur propre à [acquire_flowbite.py](../tools/manuals/acquire_flowbite.py) sépare titres, paragraphes et enveloppes Hugo `code`/`example`. **Le contenu interne de chaque exemple est copié exactement**, avec espaces, retours à la ligne, balises HTML, SVG, `<script>`, commentaires HTML/JS/CSS et expressions inline. Il ne passe pas par `markdown_blocks`, qui retirerait les commentaires HTML avant de reconnaître le code.

Les autres expressions, notamment `{{< current_version >}}`, `{{< ref ... >}}`, `{{< param ... >}}` et `requires_*`, restent du **texte littéral**. Le HTML de présentation présent dans la prose reste aussi du texte. Il n'y a ni compilation Hugo, ni rendu de démonstration, ni exécution du code. Les numéros de lignes et empreintes de chaque tranche source permettent de vérifier cette fidélité ; toutes les lignes non vides après frontmatter sont représentées par un bloc ou une enveloppe déclarée.

La fonction de packaging existante est réutilisée avec ses destinations redirigées **dans ce seul processus**. Sa copie complète est [compiled/flowbite-tailwind.json](../evidence/parallel-0.10/flowbite/compiled/flowbite-tailwind.json). Les blocs de la partie distribuée sont comparés intégralement à cette copie et à une reconstruction depuis les octets originaux.

## Licences et attribution

La [notice documentaire au commit](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/license.md) distingue **documentation CC BY 3.0**, **code publié MIT** et version Pro sous EULA. Elle contient le texte complet de la permission et du disclaimer MIT. Le [texte légal complet CC BY 3.0](https://creativecommons.org/licenses/by/3.0/legalcode.txt) a aussi été repris depuis la réponse vérifiée.

Les deux corps complets, leurs URL, SHA-256, dates et attributions sont inclus dans `licenseText` et `licenseEvidence` de l'asset. L'attribution conserve **Themesberg / Bergside Inc.**, ainsi que l'origine de la documentation dérivée de **Bootstrap authors et Twitter Inc.**, avec l'indication des adaptations à Tailwind/Flowbite et du conditionnement JSON effectué ici.

**`tailwind-manual` reste une source officielle distincte à lien seul**, avec ses droits propriétaires. Le parent doit ajouter le nouvel ID `flowbite-tailwind` au cours sans substituer les droits Flowbite à ceux du site Tailwind.

## Limites conservées dans l'asset

Le texte anglais inclut les sections historiques v2/v3 et WindiCSS présentes dans les originaux ; leurs titres sont conservés. Les classes de thème Flowbite v5 comme `bg-neutral-primary` et `rounded-base` nécessitent la configuration Flowbite. La contrainte `^4.1.12` ne verrouille pas toutes les versions npm.

Vidéos, images externes, polices, ressources Figma et documents Pro ne sont pas embarqués ; leurs références dans le code restent textuelles. Les exemples n'ont pas été exécutés. Ce complément de composants n'est ni la référence exhaustive Tailwind ni un projet corrigé.

## Vérification et reproduction

Depuis la racine du dépôt :

```powershell
python -B tools/manuals/acquire_flowbite.py --offline
python -B tools/manuals/acquire_flowbite.py --verify
python -B -m unittest discover -s tools/manuals -p test_flowbite.py -v
```

**13 tests ciblés réussis**, couvrant les commentaires et balises dans le code, les shortcodes inline, les fences et enveloppes incomplètes, les six sources exactes, la fidélité de chaque payload Hugo indépendamment du parseur, toutes les lignes non vides, les licences et la navigation, les empreintes des parties et le refus d'un cache altéré ou d'un asset appartenant à un autre importeur.

La reconstruction hors réseau a terminé avec le **code 0**, et les **deux fichiers distribués ont des SHA-256 identiques avant et après** : [preuve de reconstruction](../evidence/parallel-0.10/flowbite/offline-rebuild.json) et [journal](../evidence/parallel-0.10/flowbite/offline-rebuild.log). Les [neuf reçus regroupés](../evidence/parallel-0.10/flowbite/receipts.json) conservent les dates de consultation originales, les statuts 200 et les empreintes, avec transport configuré et TLS. La [vérification complète](../evidence/parallel-0.10/flowbite/verification.json) atteste les compteurs et l'égalité des blocs.

SHA-256 de l'asset : `f8d53d5b6666a4c345de38298d6534709bc2fa0a4b0f477f5fa9944eb654390c`. SHA-256 de la partie : `85b52b01bf8fef4690278cc51561b967803138511150d1e1a03fc82a3c359725`.

Le parent peut utiliser directement `evidence/parallel-0.10/flowbite/integration.json` pour l'intégration centrale, puis recalculer les empreintes et la couverture finales. Aucun registre, index, script partagé, asset d'un autre ID, recherche Excel/Pygame/Unity, Flutter, Gradle, installation ou commit n'a été modifié ou exécuté par cette implémentation.
