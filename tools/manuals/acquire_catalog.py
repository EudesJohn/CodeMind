"""Import documented manuals with their original text and licence notices.

The URL scopes are explicit. A budget pauses discovery and records the remaining
queue; it never means that a manual or a training course has been completed.
Run again to resume through the on-disk page cache, or omit --budget to exhaust
the discovered scope. No number of lessons is prescribed.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from build_manuals import acquire, crawl_manual


def definition(source_id, title, starts, scopes, license_url, marker,
               license_name, publisher, scope_description):
    return dict(source_id=source_id, title=title, starts=starts, scopes=scopes,
                license_url=license_url, marker=marker,
                license_name=license_name, publisher=publisher,
                scope_description=scope_description)


DEFINITIONS = [
    definition('react-learn', 'React : apprentissage et projets',
               ['https://fr.react.dev/learn', 'https://fr.react.dev/learn/tutorial-tic-tac-toe', 'https://fr.react.dev/reference/react'],
               ['https://fr.react.dev/learn', 'https://fr.react.dev/learn/', 'https://fr.react.dev/reference/'],
               'https://raw.githubusercontent.com/reactjs/react.dev/main/LICENSE-DOCS.md',
               'Attribution 4.0 International', 'CC-BY-4.0', 'Meta et contributeurs React',
               'Apprendre React, tutoriel du morpion et référence React.'),
    definition('dart-language', 'Dart : bases, langage et bibliothèques',
               ['https://dart.dev/language', 'https://dart.dev/tutorials', 'https://dart.dev/libraries'],
               ['https://dart.dev/language', 'https://dart.dev/language/', 'https://dart.dev/tutorials', 'https://dart.dev/tutorials/', 'https://dart.dev/libraries', 'https://dart.dev/libraries/'],
               'https://raw.githubusercontent.com/dart-lang/site-www/main/LICENSE',
               'Creative Commons Attribution 4.0', 'CC-BY-4.0 (texte) ; BSD-3-Clause (code)',
               'The Dart project authors', 'Tutoriels Dart, guide du langage et guides des bibliothèques.'),
    definition('mdn-html', 'HTML : structurer le contenu',
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content', 'https://developer.mozilla.org/fr/docs/Web/HTML'],
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content/', 'https://developer.mozilla.org/fr/docs/Web/HTML', 'https://developer.mozilla.org/fr/docs/Web/HTML/'],
               'https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Attrib_copyright_license',
               'Attribution-ShareAlike', 'CC-BY-SA-2.5 ou ultérieure (texte) ; CC0 (code récent)',
               'MDN contributors', 'Apprentissage HTML, éléments, attributs et guides de la référence MDN française.'),
    definition('mdn-css', 'CSS : premiers styles et référence',
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Styling_basics', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/CSS_layout', 'https://developer.mozilla.org/fr/docs/Web/CSS'],
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Styling_basics', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Styling_basics/', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/CSS_layout', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/CSS_layout/', 'https://developer.mozilla.org/fr/docs/Web/CSS', 'https://developer.mozilla.org/fr/docs/Web/CSS/'],
               'https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Attrib_copyright_license',
               'Attribution-ShareAlike', 'CC-BY-SA-2.5 ou ultérieure (texte) ; CC0 (code récent)',
               'MDN contributors', 'Premiers styles, mise en page et référence CSS MDN française.'),
    definition('mdn-js-guide', 'JavaScript : bases, guide et référence',
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Scripting', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Reference'],
               ['https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Scripting', 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Scripting/', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide/', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Reference', 'https://developer.mozilla.org/fr/docs/Web/JavaScript/Reference/'],
               'https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Attrib_copyright_license',
               'Attribution-ShareAlike', 'CC-BY-SA-2.5 ou ultérieure (texte) ; CC0 (code récent)',
               'MDN contributors', 'Initiation, guide et référence JavaScript MDN française.'),
    definition('gnu-c', 'C : introduction et référence GNU',
               ['https://www.gnu.org/software/c-intro-and-ref/manual/html_node/index.html'],
               ['https://www.gnu.org/software/c-intro-and-ref/manual/html_node/'],
               'https://www.gnu.org/software/c-intro-and-ref/manual/html_node/GNU-Free-Documentation-License.html',
               'GNU Free Documentation License', 'GFDL-1.3-or-later', 'Free Software Foundation',
               'GNU C Language Introduction and Reference ; extensions GNU identifiées par le manuel.'),
    definition('typescript-handbook', 'TypeScript : manuel et référence',
               ['https://www.typescriptlang.org/docs/handbook/intro.html'],
               ['https://www.typescriptlang.org/docs/handbook/'],
               'https://raw.githubusercontent.com/microsoft/TypeScript-Website/v2/LICENSE',
               'Creative Commons', 'CC-BY-4.0 (documentation)', 'Microsoft et contributeurs TypeScript',
               'Manuel TypeScript ; la référence de configuration et les notes de versions sont des sources séparées.'),
    definition('go-tutorials', 'Go : tutoriels, langage et guides',
               ['https://go.dev/doc/tutorial/', 'https://go.dev/doc/effective_go', 'https://go.dev/ref/spec'],
               ['https://go.dev/doc/tutorial/', 'https://go.dev/doc/effective_go', 'https://go.dev/ref/spec'],
               'https://raw.githubusercontent.com/golang/website/master/LICENSE',
               'Redistribution and use', 'BSD-3-Clause', 'The Go Authors',
               'Tutoriels, Effective Go et spécification du langage ; API standard dans pkg.go.dev/std.'),
    definition('rust-reference', 'Rust : référence du langage',
               ['https://doc.rust-lang.org/reference/print.html'],
               ['https://doc.rust-lang.org/reference/print.html'],
               'https://raw.githubusercontent.com/rust-lang/reference/master/LICENSE-MIT',
               'Permission is hereby granted', 'MIT', 'The Rust Project Developers',
               'Référence du langage Rust, version imprimable intégrale.'),
    definition('lua-manual', 'Lua 5.4 : manuel intégral',
               ['https://www.lua.org/manual/5.4/manual.html'],
               ['https://www.lua.org/manual/5.4/manual.html'],
               'https://www.lua.org/license.html', 'associated documentation', 'MIT',
               'Lua.org, PUC-Rio', 'Manuel Lua 5.4 : langage, bibliothèque standard et API C.'),
    definition('bash-manual', 'Bash : manuel de référence',
               ['https://www.gnu.org/software/bash/manual/bash.html'],
               ['https://www.gnu.org/software/bash/manual/bash.html'],
               'https://www.gnu.org/software/bash/manual/bash.html',
               'GNU Free Documentation License', 'GFDL-1.3-or-later', 'Free Software Foundation',
               'Manuel de référence GNU Bash, y compris sa notice de redistribution.'),
    definition('r-intro', 'R : introduction complète',
               ['https://cran.r-project.org/doc/manuals/r-release/R-intro.html'],
               ['https://cran.r-project.org/doc/manuals/r-release/R-intro.html'],
               'https://cran.r-project.org/doc/manuals/r-release/R-intro.html',
               'Permission is granted to make and distribute verbatim copies', 'Notice de reproduction du manuel R', 'R Core Team',
               'An Introduction to R, texte intégral ; les autres manuels R restent distincts.'),
    definition('postgresql-manual', 'PostgreSQL 18 : manuel',
               ['https://www.postgresql.org/docs/18/index.html'],
               ['https://www.postgresql.org/docs/18/'],
               'https://www.postgresql.org/about/licence/', 'Permission to use, copy, modify',
               'PostgreSQL License', 'The PostgreSQL Global Development Group',
               'Manuel PostgreSQL 18 : tutoriel, SQL, administration, interfaces et annexes.'),
    definition('python-packaging', 'Python : environnements, paquets et distribution',
               ['https://packaging.python.org/en/latest/tutorials/', 'https://packaging.python.org/en/latest/guides/', 'https://packaging.python.org/en/latest/specifications/'],
               ['https://packaging.python.org/en/latest/tutorials/', 'https://packaging.python.org/en/latest/guides/', 'https://packaging.python.org/en/latest/specifications/'],
               'https://raw.githubusercontent.com/pypa/packaging.python.org/main/LICENSE.txt', 'Creative Commons',
               'CC-BY-SA-3.0 (texte) ; MIT (code)', 'Python Packaging Authority',
               'Tutoriels, guides et spécifications du Python Packaging User Guide.'),
    definition('pytest', 'pytest : premiers tests et référence',
               ['https://docs.pytest.org/en/stable/getting-started.html', 'https://docs.pytest.org/en/stable/how-to/index.html', 'https://docs.pytest.org/en/stable/reference/index.html', 'https://docs.pytest.org/en/stable/explanation/index.html'],
               ['https://docs.pytest.org/en/stable/'],
               'https://raw.githubusercontent.com/pytest-dev/pytest/main/LICENSE',
               'Permission is hereby granted', 'MIT', 'pytest developers',
               'Documentation pytest : démarrage, guides pratiques, référence et explications.'),
    definition('requests', 'Requests : clients HTTP en Python',
               ['https://requests.readthedocs.io/en/latest/user/quickstart/', 'https://requests.readthedocs.io/en/latest/user/advanced/', 'https://requests.readthedocs.io/en/latest/api/'],
               ['https://requests.readthedocs.io/en/latest/user/', 'https://requests.readthedocs.io/en/latest/api/'],
               'https://raw.githubusercontent.com/psf/requests/main/LICENSE',
               'Apache License', 'Apache-2.0', 'Python Software Foundation et contributeurs Requests',
               'Guides utilisateur et référence API de Requests.'),
    definition('flask', 'Flask : tutoriel, tests, déploiement et référence',
               ['https://flask.palletsprojects.com/en/stable/tutorial/', 'https://flask.palletsprojects.com/en/stable/'],
               ['https://flask.palletsprojects.com/en/stable/'],
               'https://raw.githubusercontent.com/pallets/flask/main/LICENSE.txt',
               'Redistribution and use', 'BSD-3-Clause', 'Pallets',
               'Documentation Flask stable et tutoriel complet du blog Flaskr.'),
    definition('django-manual', 'Django 5.2 : tutoriel et manuel',
               ['https://docs.djangoproject.com/fr/5.2/intro/', 'https://docs.djangoproject.com/fr/5.2/contents/'],
               ['https://docs.djangoproject.com/fr/5.2/'],
               'https://raw.githubusercontent.com/django/django/stable/5.2.x/LICENSE',
               'Redistribution and use', 'BSD-3-Clause', 'Django Software Foundation',
               'Documentation française Django 5.2 LTS.'),
    definition('fastapi', 'FastAPI : tutoriel et guide avancé',
               ['https://fastapi.tiangolo.com/tutorial/', 'https://fastapi.tiangolo.com/advanced/'],
               ['https://fastapi.tiangolo.com/tutorial/', 'https://fastapi.tiangolo.com/advanced/'],
               'https://raw.githubusercontent.com/fastapi/fastapi/master/LICENSE',
               'Permission is hereby granted', 'MIT', 'Sebastián Ramírez et contributeurs FastAPI',
               'Tutoriel utilisateur et guide avancé FastAPI.'),
    definition('pytorch', 'PyTorch : tenseurs, données et apprentissage profond',
               ['https://docs.pytorch.org/tutorials/beginner/basics/intro.html', 'https://docs.pytorch.org/tutorials/beginner/deep_learning_60min_blitz.html'],
               ['https://docs.pytorch.org/tutorials/beginner/basics/', 'https://docs.pytorch.org/tutorials/beginner/blitz/', 'https://docs.pytorch.org/tutorials/beginner/deep_learning_60min_blitz.html'],
               'https://raw.githubusercontent.com/pytorch/tutorials/main/LICENSE',
               'Redistribution and use', 'BSD-3-Clause', 'PyTorch contributors',
               'Learn the Basics et Deep Learning with PyTorch: A 60 Minute Blitz. La référence API complète reste séparée.'),
    definition('nodejs-manual', 'Node.js 24 : bibliothèque et API',
               ['https://nodejs.org/docs/latest-v24.x/api/index.html'],
               ['https://nodejs.org/docs/latest-v24.x/api/'],
               'https://raw.githubusercontent.com/nodejs/node/v24.x/LICENSE',
               'Permission is hereby granted', 'MIT et notices tierces incluses', 'Node.js contributors',
               'Référence API Node.js 24, page intégrale all.html.'),
    definition('git-manual', 'Git : référence des commandes',
               ['https://git-scm.com/docs'],
               ['https://git-scm.com/docs/'],
               'https://raw.githubusercontent.com/git/git/master/COPYING',
               'GNU GENERAL PUBLIC LICENSE', 'GPL-2.0 (documentation Git)', 'Git contributors',
               'Référence des commandes Git ; Pro Git reste une source séparée.'),
    definition('solidity-manual', 'Solidity : introduction, langage et outils',
               ['https://docs.soliditylang.org/en/latest/'],
               ['https://docs.soliditylang.org/en/latest/'],
               'https://raw.githubusercontent.com/ethereum/solidity/develop/docs/LICENSE.txt',
               'GNU Free Documentation License', 'GFDL-1.3', 'Solidity contributors',
               'Documentation Solidity latest, capture datée ; les versions publiées restent dans leurs branches.'),
    definition('godot-manual', 'Godot : premiers jeux et manuel',
               ['https://docs.godotengine.org/fr/stable/getting_started/introduction/index.html', 'https://docs.godotengine.org/fr/stable/getting_started/step_by_step/index.html', 'https://docs.godotengine.org/fr/stable/getting_started/first_2d_game/index.html', 'https://docs.godotengine.org/fr/stable/'],
               ['https://docs.godotengine.org/fr/stable/'],
               'https://raw.githubusercontent.com/godotengine/godot-docs/master/LICENSE.txt',
               'Creative Commons', 'CC-BY-3.0', 'Godot Engine community',
               'Manuel Godot français stable, tutoriels et référence des classes.'),
    definition('vue-manual', 'Vue : guide et référence',
               ['https://fr.vuejs.org/guide/introduction.html', 'https://fr.vuejs.org/api/'],
               ['https://fr.vuejs.org/guide/', 'https://fr.vuejs.org/api/'],
               'https://raw.githubusercontent.com/vuejs/docs/main/LICENSE',
               'Creative Commons', 'CC-BY-4.0 (texte, sans images)', 'Evan You et contributeurs Vue',
               'Guide Vue en français et référence API.'),
]

# Do not multiply the course by importing the same command manual from every
# historical Git release, or Node's duplicate single-page representation.
for _row in DEFINITIONS:
    if _row['source_id'] == 'git-manual':
        _row['exclude_paths'] = [r'^/docs/[^/]+/.+']
        _row['scope_description'] = 'Référence courante des commandes et guides Git en anglais ; anciennes versions et traductions alternatives exclues. Le livre Pro Git en français est une source séparée.'
    elif _row['source_id'] == 'nodejs-manual':
        _row['exclude_paths'] = [r'/api/all\.html$']


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--only', nargs='*')
    parser.add_argument('--budget', type=int, help='Budget de pages par import ; la file restante est conservée.')
    parser.add_argument('--workers', type=int, default=4)
    parser.add_argument('--refresh-starts', action='store_true', help='Relire les entrées pour retrouver la navigation du manuel.')
    args = parser.parse_args()
    selected = [row for row in DEFINITIONS if not args.only or row['source_id'] in args.only]
    if args.only and set(args.only) - {row['source_id'] for row in selected}:
        parser.error('Manuel inconnu')
    def run(row):
        if args.refresh_starts:
            for url in row['starts']:
                acquire(url, refresh=True)
        return crawl_manual(**row, maximum=args.budget)
    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        results = list(pool.map(run, selected))
    if not all(results):
        raise SystemExit('Certains imports restent indisponibles ; aucune copie vide ne doit être publiée.')


if __name__ == '__main__':
    main()
