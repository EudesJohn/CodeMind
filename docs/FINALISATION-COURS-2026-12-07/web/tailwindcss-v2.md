# tailwindcss — ajouts du successeur v2

État : in_progress. Aucun cours prêt pour acceptation complète.

## Relier un thème aux classes complètes réellement détectées

Tailwind examine les fichiers sources comme du texte : il ne calcule pas les interpolations de ton langage. Les noms de classes doivent donc apparaître entièrement dans les sources prises en compte. Avec source(none), la détection automatique est désactivée ; @source désigne ici site.html par rapport à la feuille. @theme déclare au niveau supérieur des variables qui alimentent les familles d’utilitaires ; --color-mission fournit la couleur mission et --breakpoint-large la variante à 60rem. :root déclare une variable CSS ordinaire sans créer la même API d’utilitaires. La feuille finale doit être produite par le compilateur local de la version exacte retenue et vérifiée dans le navigateur. Une classe ajoutée au DOM après compilation ne provoque pas sa génération magique.

Attendu mesurable : Feuille compilée attendue avec bg-mission et variante large ; fond #12436b et deux colonnes à partir de 60rem, à mesurer quand le vrai compilateur est disponible.

Pratique autonome : Réalise une carte à deux états avec une table de classes complètes et une couleur de thème. Fournis les sources scannées, la feuille générée et les mesures avant/après exclusion volontaire.

Limites : objet encore proposé hors app/lib. Aucun compilateur local ni sortie Tailwind ; capture officielle de consultation, édition de compilation et droits de republication séparés.

La matrice conserve les autres objectifs et lacunes. Les preuves v2 ne se transfèrent qu’aux extraits strictement identiques.
