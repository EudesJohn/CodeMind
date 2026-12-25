"""Official library, framework and hardware guides with explicit scopes."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from acquire_catalog import definition
from build_manuals import acquire, crawl_manual

DEFINITIONS = [
    definition('luau-manual', 'Luau : démarrage, syntaxe, types et bibliothèque',
               ['https://luau.org/getting-started/', 'https://luau.org/syntax/', 'https://luau.org/typecheck/', 'https://luau.org/library/'],
               ['https://luau.org/getting-started/', 'https://luau.org/syntax/', 'https://luau.org/typecheck/', 'https://luau.org/library/', 'https://luau.org/performance/', 'https://luau.org/sandbox/'],
               'https://raw.githubusercontent.com/luau-lang/site/master/LICENSE.md', 'Permission is hereby granted',
               'MIT', 'Roblox Corporation et contributeurs Luau',
               'Guides de démarrage, syntaxe, système de types, bibliothèque, performances et sandbox Luau.'),
    definition('nasm-manual', 'NASM 3.02 : assembleur x86 et x86-64',
               ['https://www.nasm.us/doc/nasm01.html', 'https://www.nasm.us/doc/nasm02.html', 'https://www.nasm.us/doc/nasm00.html'],
               ['https://www.nasm.us/doc/'],
               'https://www.nasm.us/doc/nasm01.html', 'Redistribution and use',
               'BSD-2-Clause', 'The NASM Authors',
               'Manuel NASM, chapitres et annexes ; ne couvre pas toutes les architectures assembleur.'),
    definition('nextjs-manual', 'Next.js : premiers projets et App Router',
               ['https://nextjs.org/docs/app/getting-started', 'https://nextjs.org/docs/app/guides', 'https://nextjs.org/docs/app/api-reference'],
               ['https://nextjs.org/docs/app/'],
               'https://raw.githubusercontent.com/vercel/next.js/canary/license.md', 'Permission is hereby granted',
               'MIT', 'Vercel et contributeurs Next.js',
               'Documentation App Router : prise en main, guides et référence API. Le cours Learn est distinct.'),
    definition('angular-manual', 'Angular : tutoriels, guides et référence',
               ['https://angular.dev/tutorials/learn-angular', 'https://angular.dev/essentials', 'https://angular.dev/overview', 'https://angular.dev/guide/components', 'https://angular.dev/api'],
               ['https://angular.dev/tutorials/', 'https://angular.dev/essentials', 'https://angular.dev/essentials/', 'https://angular.dev/overview', 'https://angular.dev/guide/', 'https://angular.dev/api', 'https://angular.dev/api/'],
               'https://angular.dev/license', 'Permission is hereby granted',
               'MIT (notice Angular)', 'Google et contributeurs Angular',
               'Tutoriels, essentiels, guides et référence Angular. Les manipulations interactives demandent le site original.'),
    definition('flutter-manual', 'Flutter : parcours débutant et développement d’applications',
               ['https://docs.flutter.dev/learn/pathway', 'https://docs.flutter.dev/get-started', 'https://docs.flutter.dev/ui', 'https://docs.flutter.dev/data-and-backend', 'https://docs.flutter.dev/testing', 'https://docs.flutter.dev/deployment'],
               ['https://docs.flutter.dev/learn/', 'https://docs.flutter.dev/get-started', 'https://docs.flutter.dev/get-started/', 'https://docs.flutter.dev/ui', 'https://docs.flutter.dev/ui/', 'https://docs.flutter.dev/data-and-backend', 'https://docs.flutter.dev/data-and-backend/', 'https://docs.flutter.dev/testing', 'https://docs.flutter.dev/testing/', 'https://docs.flutter.dev/deployment', 'https://docs.flutter.dev/deployment/'],
               'https://raw.githubusercontent.com/flutter/website/main/LICENSE', 'Creative Commons Attribution 3.0',
               'CC-BY-3.0 (texte) ; BSD (exemples)', 'Flutter project authors',
               'Parcours débutant, interface, données, tests et déploiement Flutter. La référence API api.flutter.dev est distincte.'),
    definition('godot-manual', 'Godot 4.5 : premiers jeux, GDScript et manuel',
               ['https://docs.godotengine.org/fr/4.5/getting_started/introduction/index.html', 'https://docs.godotengine.org/fr/4.5/getting_started/step_by_step/index.html', 'https://docs.godotengine.org/fr/4.5/getting_started/first_2d_game/index.html', 'https://docs.godotengine.org/fr/4.5/'],
               ['https://docs.godotengine.org/fr/4.5/'],
               'https://raw.githubusercontent.com/godotengine/godot-docs/4.5/LICENSE.txt', 'Creative Commons',
               'CC-BY-3.0', 'Godot Engine community',
               'Manuel français Godot 4.5 explicitement fixé ; la route stable redirige vers une autre branche au moment de la consultation.'),
]


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--only', nargs='*')
    parser.add_argument('--budget', type=int)
    parser.add_argument('--workers', type=int, default=4)
    args = parser.parse_args()
    selected = [row for row in DEFINITIONS if not args.only or row['source_id'] in args.only]
    def run(row):
        for url in row['starts']:
            acquire(url, refresh=True)
        return crawl_manual(**row, maximum=args.budget)
    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        results = list(pool.map(run, selected))
    if not all(results):
        raise SystemExit('Des manuels restent indisponibles ; voir le compte rendu par source.')
