"""Additional language, database and tool manuals with consulted licences."""
from concurrent.futures import ThreadPoolExecutor
import argparse
from acquire_catalog import definition
from build_manuals import acquire, crawl_manual

DEFINITIONS = [
    definition('php-manual', 'PHP : débuter, langage et extensions',
               ['https://www.php.net/manual/fr/tutorial.php', 'https://www.php.net/manual/fr/langref.php', 'https://www.php.net/manual/fr/funcref.php'],
               ['https://www.php.net/manual/fr/'],
               'https://www.php.net/manual/en/cc.license.php', 'Creative Commons Attribution 3.0',
               'CC-BY-3.0 ou ultérieure', 'PHP Documentation Group',
               'Tutoriel, référence du langage, fonctions et extensions PHP en français. Notes des utilisateurs exclues.'),
    definition('kotlin-manual', 'Kotlin : visite guidée et manuel du langage',
               ['https://kotlinlang.org/docs/kotlin-tour-welcome.html', 'https://kotlinlang.org/docs/basic-syntax.html', 'https://kotlinlang.org/docs/home.html'],
               ['https://kotlinlang.org/docs/'],
               'https://raw.githubusercontent.com/JetBrains/kotlin-web-site/master/LICENSE', 'Apache License',
               'Apache-2.0', 'JetBrains et contributeurs Kotlin',
               'Documentation Kotlin : initiation, langage, bibliothèques et plateformes.'),
    definition('csharp-manual', 'C# : démarrage, guide et référence',
               ['https://learn.microsoft.com/fr-fr/dotnet/csharp/tour-of-csharp/', 'https://learn.microsoft.com/fr-fr/dotnet/csharp/'],
               ['https://learn.microsoft.com/fr-fr/dotnet/csharp/'],
               'https://raw.githubusercontent.com/dotnet/docs/main/LICENSE', 'Attribution 4.0 International',
               'CC-BY-4.0 (texte)', 'Microsoft et contributeurs .NET',
               'Documentation C# française ; la référence des API .NET est une documentation distincte.'),
    definition('ruby-manual', 'Ruby : syntaxe et bibliothèque standard',
               ['https://docs.ruby-lang.org/en/master/doc/syntax_rdoc.html', 'https://docs.ruby-lang.org/en/master/'],
               ['https://docs.ruby-lang.org/en/master/'],
               'https://raw.githubusercontent.com/ruby/ruby/master/BSDL', 'Redistribution and use',
               'BSD-2-Clause (distribution Ruby)', 'Yukihiro Matsumoto et contributeurs Ruby',
               'Documentation Ruby master : syntaxe, classes et bibliothèque standard. Capture datée de la branche de développement.'),
    definition('sqlite-manual', 'SQLite : SQL, interfaces et fonctionnement',
               ['https://www.sqlite.org/quickstart.html', 'https://www.sqlite.org/lang.html', 'https://www.sqlite.org/docs.html'],
               ['https://www.sqlite.org/'],
               'https://www.sqlite.org/copyright.html', 'public domain',
               'Domaine public (notice SQLite)', 'SQLite authors',
               'Documentation SQLite reliée depuis le démarrage, le langage SQL et le catalogue documentaire.'),
    definition('pyspark-manual', 'PySpark : démarrage, guides et API',
               ['https://spark.apache.org/docs/latest/api/python/getting_started/index.html', 'https://spark.apache.org/docs/latest/api/python/user_guide/index.html', 'https://spark.apache.org/docs/latest/api/python/reference/index.html'],
               ['https://spark.apache.org/docs/latest/api/python/'],
               'https://raw.githubusercontent.com/apache/spark/master/LICENSE', 'Apache License',
               'Apache-2.0 et notices tierces incluses', 'Apache Software Foundation',
               'Documentation de l’API Python de Spark : démarrage, guides et référence.'),
    definition('kubernetes-manual', 'Kubernetes : bases et manuel',
               ['https://kubernetes.io/fr/docs/tutorials/kubernetes-basics/', 'https://kubernetes.io/fr/docs/'],
               ['https://kubernetes.io/fr/docs/'],
               'https://raw.githubusercontent.com/kubernetes/website/main/LICENSE', 'Attribution 4.0 International',
               'CC-BY-4.0', 'The Kubernetes Authors',
               'Documentation française Kubernetes ; la documentation anglaise peut comporter des sections supplémentaires.'),
    definition('powershell-manual', 'PowerShell : premiers scripts, langage et commandes',
               ['https://learn.microsoft.com/fr-fr/powershell/scripting/learn/ps101/00-introduction', 'https://learn.microsoft.com/fr-fr/powershell/scripting/overview'],
               ['https://learn.microsoft.com/fr-fr/powershell/'],
               'https://raw.githubusercontent.com/MicrosoftDocs/PowerShell-Docs/main/LICENSE.md', 'Attribution 4.0 International',
               'CC-BY-4.0 (texte)', 'Microsoft et contributeurs PowerShell',
               'Documentation PowerShell française, tutoriels, langage et commandes.'),
    definition('gnucobol-manual', 'GNU COBOL : manuel du programmeur',
               ['https://gnucobol.sourceforge.io/doc/gnucobol.html'],
               ['https://gnucobol.sourceforge.io/doc/gnucobol.html'],
               'https://gnucobol.sourceforge.io/doc/gnucobol.html', 'GNU Free Documentation License',
               'GNU Free Documentation License (notice du manuel)', 'GNU COBOL contributors',
               'GnuCOBOL Programmer’s Guide, page intégrale et annexes.'),
]


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--only', nargs='*')
    parser.add_argument('--budget', type=int)
    parser.add_argument('--refresh-starts', action='store_true')
    args = parser.parse_args()
    selected = [row for row in DEFINITIONS if not args.only or row['source_id'] in args.only]
    def run(row):
        if args.refresh_starts:
            for url in row['starts']:
                acquire(url, refresh=True)
        return crawl_manual(**row, maximum=args.budget)
    with ThreadPoolExecutor(max_workers=4) as pool:
        results = list(pool.map(run, selected))
    if not all(results):
        raise SystemExit('Des imports restent à compléter ; consulter les résultats par manuel.')
