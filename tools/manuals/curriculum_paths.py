"""Internal navigation around original manuals, never an authored textbook.

Stage labels describe our organisation. The documents, examples and project
instructions retain their original authors and URLs. A missing stage is exposed
as a gap, not filled with duplicated quizzes or generated knowledge.
"""
from manual_content import validate_dependencies
import re
from urllib.parse import urlsplit


STAGES = [
    {'id': 'start', 'title': '1 · Découvrir et préparer',
     'description': 'Comprendre les usages, les prérequis et l’environnement de travail.'},
    {'id': 'foundations', 'title': '2 · Apprendre les bases dans l’ordre',
     'description': 'Lire les explications et les exemples élémentaires avant les mécanismes qui en dépendent.'},
    {'id': 'practice', 'title': '3 · Pratiquer, organiser et déboguer',
     'description': 'Reprendre les exemples, conserver ses essais et apprendre à tester ses programmes.'},
    {'id': 'reference', 'title': '4 · Approfondir le langage et sa référence',
     'description': 'Consulter les constructions avancées et la bibliothèque standard au fil des besoins. Cette référence ne doit pas être lue intégralement avant les spécialisations.'},
    {'id': 'libraries', 'title': '5 · Explorer les bibliothèques et les usages',
     'description': 'Choisir une spécialisation après ses bases et suivre ses prérequis.'},
    {'id': 'projects', 'title': '6 · Construire des projets concrets',
     'description': 'Réaliser les projets des sources, exécuter les essais et conserver le résultat de son travail.'},
]

ALIASES = {
    'python-django': 'django-manual',
    'django-tutorial': 'django-manual',
    'sklearn-start': 'sklearn',
    'sklearn-guide': 'sklearn',
    'pytorch-tutorials': 'pytorch',
    'gdscript-basics': 'godot-manual',
    'gdscript-advanced': 'godot-manual',
    'go-spec': 'go-tutorials',
    'dart-tutorial': 'dart-language',
    'dart-libraries': 'dart-language',
    'react-reference': 'react-learn',
    'mdn-html-reference': 'mdn-html',
    'mdn-css-basics': 'mdn-css',
    'mdn-js-basics': 'mdn-js-guide',
    'mdn-js-reference': 'mdn-js-guide',
    'kotlin-tour': 'kotlin-manual',
    'sqlite-start': 'sqlite-manual',
    'pyspark-start': 'pyspark-manual',
    'kubernetes-start': 'kubernetes-manual',
    'powershell-start': 'powershell-manual',
    'postgresql-tutorial': 'postgresql-manual',
    'godot-start': 'godot-manual',
    'vue-reference': 'vue-manual',
    'luau-intro': 'luau-manual',
    'flutter-start': 'flutter-manual',
    'angular-tutorial': 'angular-manual',
}

# These numbered groups belong to the imported snapshots listed in the 0.10
# acquisition reports. The reference Arduino corpus stays separate from the
# introductory sketches; repository paths do not determine their difficulty.
IMPORTED_STAGE_GROUPS = {
    'docker-start': {1: 'start', 2: 'foundations', 3: 'practice', 4: 'practice',
                     5: 'practice', 6: 'practice', 7: 'reference', 8: 'libraries'},
    'docker-manual': {1: 'foundations', 2: 'practice', 3: 'practice',
                      4: 'practice', 5: 'practice', 6: 'libraries'},
    'arduino-start': {1: 'start', 2: 'foundations', 3: 'foundations',
                      4: 'practice', 5: 'libraries'},
    'arduino-manual': {1: 'reference', 2: 'reference', 3: 'reference', 4: 'reference'},
    'plc-manual': {1: 'start', 2: 'foundations', 3: 'practice',
                   4: 'libraries', 5: 'libraries'},
    'aspnet-start': {1: 'start', 2: 'start', 3: 'foundations', 4: 'practice'},
    'aspnet-manual': {1: 'foundations', 2: 'foundations', 3: 'practice',
                      4: 'practice', 5: 'reference', 6: 'libraries'},
    'powerbi-start': {1: 'start', 2: 'start', 3: 'foundations',
                      4: 'foundations', 5: 'practice'},
    'powerbi-manual': {1: 'foundations', 2: 'foundations', 3: 'practice', 4: 'practice'},
    'roblox-tutorial': {1: 'start', 2: 'foundations', 3: 'foundations',
                        4: 'practice', 5: 'practice'},
    'roblox-manual': {1: 'foundations', 2: 'practice', 3: 'reference',
                      4: 'reference', 5: 'practice'},
}

def reading(source_id, title=None, stages=None):
    return {'sourceId': source_id, **({'title': title} if title else {}),
            **({'manualStages': stages} if stages else {})}


def _pages(root, *names):
    return tuple((root + ('/' + name if name else '')).lower() for name in names)


# These are page identities reviewed against the bundled passages, not keywords
# such as "overview" or an alphabetical sort. Keep a page's original sections
# together, including its technical notices and source links. See
# docs/ORDRE-MANUELS-0.9.md for prerequisites, provenance and review limits.
PAGE_SEQUENCES = {
    'gnu-c': {
        'start': ('index.html', 'The-First-Example.html', 'Recursive-Fibonacci.html',
                  'Function-Header.html', 'Function-Body.html', 'Stack.html',
                  'Iterative-Fibonacci.html', 'Complete-Program.html',
                  'Complete-Example.html', 'Complete-Explanation.html',
                  'Complete-Line_002dby_002dLine.html', 'Compile-Example.html'),
        'foundations': ('Storage.html', 'Lexical-Syntax.html', 'Characters.html',
                         'Identifiers.html', 'Comments.html', 'Primitive-Types.html',
                         'Basic-Integers.html', 'Constants.html', 'String-Constants.html',
                         'Variables.html', 'Variable-Declarations.html', 'Initializers.html',
                         'Arithmetic.html', 'Basic-Arithmetic.html', 'Simple-Assignment.html',
                         'Numeric-Comparisons.html', 'Statements.html', 'Blocks.html',
                         'if-Statement.html', 'if_002delse-Statement.html',
                         'Loop-Statements.html', 'while-Statement.html', 'for-Statement.html',
                         'Arrays.html', 'Declaring-an-Array.html', 'Accessing-Array-Elements.html',
                         'Strings.html', 'Pointers.html', 'Pointer-Declarations.html',
                         'Pointer-Dereference.html', 'Null-Pointers.html',
                         'Structures.html', 'Referencing-Fields.html', 'Functions.html',
                         'Function-Declarations.html', 'Function-Definitions.html',
                         'Function-Calls.html', 'Function-Call-Semantics.html',
                         'Function-Pointers.html', 'Declaring-Function-Pointers.html',
                         'Assigning-Function-Pointers.html', 'Calling-Function-Pointers.html'),
        'practice': ('Compilation.html', 'Diagnostics.html', 'Static-Assertions.html'),
        'reference': ('Preprocessing.html', 'Preproc-Overview.html', 'Directives.html',
                       'Header-Files.html', 'Macros.html', 'Object_002dlike-Macros.html',
                       'Function_002dlike-Macros.html', 'Macro-Arguments.html',
                       'Macro-Pitfalls.html', 'Self_002dReferential-Macros.html'),
    },
    'flutter-manual': {
        'start': ('learn/pathway', 'learn/pathway/quick-install', 'install',
                  'learn/pathway/tutorial', 'learn/pathway/tutorial/create-an-app'),
        'foundations': ('learn/pathway/tutorial/widget-fundamentals',
                         'learn/pathway/tutorial/layout', 'ui/widgets/basics',
                         'ui/layout', 'ui/layout/tutorial', 'ui/layout/constraints',
                         'learn/pathway/tutorial/user-input',
                         'learn/pathway/tutorial/stateful-widget',
                         'learn/pathway/tutorial/set-up-state-project',
                         'learn/pathway/tutorial/listenable-builder',
                         'learn/pathway/tutorial/change-notifier',
                         'learn/pathway/tutorial/navigation'),
        'practice': ('learn/pathway/tutorial/devtools', 'testing/overview',
                      'testing/debugging', 'testing/common-errors',
                      'testing/errors', 'testing/integration-tests'),
        'libraries': ('data-and-backend/networking', 'data-and-backend/serialization/json',
                       'data-and-backend/persistence/choose-a-database',
                       'ui/accessibility', 'ui/accessibility/accessibility-testing',
                       'ui/adaptive-responsive', 'ui/animations/overview',
                       'ui/animations/tutorial'),
    },
    'kotlin-manual': {
        'start': ('kotlin-tour-welcome.html', 'kotlin-tour-hello-world.html'),
        'foundations': ('kotlin-tour-basic-types.html', 'kotlin-tour-collections.html',
                         'kotlin-tour-control-flow.html', 'kotlin-tour-functions.html',
                         'kotlin-tour-classes.html', 'kotlin-tour-null-safety.html',
                         'basic-syntax.html', 'control-flow.html', 'functions.html',
                         'classes.html', 'data-classes.html', 'exceptions.html'),
        'practice': ('jvm-test-using-junit.html', 'jvm-test-maven.html'),
        'libraries': ('collections-overview.html', 'collection-types.html',
                       'collection-operations.html', 'coroutines-overview.html',
                       'coroutines-basics.html', 'coroutines-guide.html'),
    },
    'java-learn': {
        'start': ('getting-started', 'intellij-idea', 'eclipse'),
        'foundations': ('language-basics', 'language-basics/variables',
                        'language-basics/primitive-types', 'language-basics/arrays',
                        'classes-objects', 'classes-objects/enums'),
        'practice': ('refactoring-to-functional-style',
                     'refactoring-to-functional-style/simpleloops',
                     'refactoring-to-functional-style/loopswithsteps',
                     'refactoring-to-functional-style/foreachwithif',
                     'refactoring-to-functional-style/iteartionwithtransformation',
                     'refactoring-to-functional-style/convertingtostreams', 'debugging'),
        'libraries': ('javafx', 'javafx/structure', 'javafx/layout', 'javafx/effects',
                      'javafx/properties', 'javafx/fxml', 'javafx/all',
                      'javafx-animations', 'new-features/virtual-threads'),
    },
    'iverilog-manual': {
        'start': ('index.html', 'installation.html', 'getting_started.html'),
        'foundations': ('simulation.html',),
        'practice': ('gtkwave.html', 'vvp_debug.html', 'reporting_issues.html'),
    },
    'solidity-manual': {
        'start': ('', 'introduction-to-smart-contracts.html', 'installing-solidity.html'),
        'foundations': ('layout-of-source-files.html', 'structure-of-a-contract.html',
                        'types.html', 'units-and-global-variables.html',
                        'control-structures.html', 'contracts.html'),
        'practice': ('solidity-by-example.html', 'using-the-compiler.html',
                     'security-considerations.html', 'style-guide.html',
                     'common-patterns.html', 'path-resolution.html'),
    },
    'mdn-html': {
        'start': _pages('Learn_web_development/Core/Structuring_content', ''),
        'foundations': _pages('Learn_web_development/Core/Structuring_content',
            'Basic_HTML_syntax', 'Webpage_metadata', 'Headings_and_paragraphs',
            'Emphasis_and_importance', 'Lists', 'Creating_links',
            'Structuring_documents', 'Advanced_text_features', 'HTML_images',
            'Including_vector_graphics_in_HTML', 'HTML_video_and_audio',
            'General_embedding_technologies', 'HTML_table_basics',
            'Table_accessibility', 'HTML_forms'),
        'practice': _pages('Learn_web_development/Core/Structuring_content',
            'Debugging_HTML', 'Test_your_skills',
            'Test_your_skills/HTML_text_basics', 'Test_your_skills/Links',
            'Test_your_skills/Advanced_HTML_text', 'Marking_up_a_letter',
            'Structuring_a_page_of_content', 'Test_your_skills/Images',
            'Test_your_skills/Audio_and_video', 'Splash_page',
            'Planet_data_table', 'Test_your_skills/Forms_and_buttons',
            'Forms_challenge'),
    },
    'mdn-css': {
        'start': (
            *_pages('Learn_web_development/Core/Styling_basics', '', 'What_is_CSS'),
            *_pages('Web/CSS/Guides/Syntax', 'Introduction'),
            *_pages('Learn_web_development/Core/Styling_basics', 'Getting_started'),
        ),
        'foundations': (
            *_pages('Learn_web_development/Core/Styling_basics',
                'Basic_selectors', 'Attribute_selectors',
                'Pseudo_classes_and_elements', 'Combinators', 'Handling_conflicts',
                'Box_model', 'Values_and_units', 'Sizing',
                'Backgrounds_and_borders', 'Overflow', 'Images_media_forms',
                'Tables', 'Handling_different_text_directions'),
            *_pages('Learn_web_development/Core/CSS_layout',
                '', 'Introduction', 'Flexbox', 'Grids', 'Floats', 'Positioning',
                'Multiple-column_Layout', 'Responsive_Design'),
        ),
        'practice': (
            *_pages('Learn_web_development/Core/Styling_basics',
                'Debugging_CSS', 'Test_your_skills', 'Styling_a_bio_page',
                'Test_your_skills/Selectors', 'Test_your_skills/Cascade',
                'Test_your_skills/Box_model', 'Fixing_blog_styles',
                'Test_your_skills/Values', 'Test_your_skills/Sizing',
                'Home_color_scheme_search', 'Test_your_skills/Backgrounds_and_borders',
                'Test_your_skills/Overflow', 'Test_your_skills/Images',
                'Size_decorate_content_panel'),
            *_pages('Learn_web_development/Core/CSS_layout',
                'Test_your_skills/Flexbox', 'Test_your_skills/Grid',
                'Practical_positioning_examples', 'Fundamental_Layout_Comprehension',
                'Supporting_Older_Browsers'),
        ),
    },
    'mdn-js-guide': {
        'start': _pages('Learn_web_development/Core/Scripting', '', 'What_is_JavaScript'),
        'foundations': (
            *_pages('Learn_web_development/Core/Scripting',
                'Variables', 'Math', 'Strings', 'Useful_string_methods', 'Arrays',
                'Conditionals', 'Loops', 'Functions', 'Build_your_own_function',
                'Return_values', 'Object_basics', 'DOM_scripting',
                'Events', 'Event_bubbling', 'JSON'),
            *_pages('Web/JavaScript/Guide', 'Control_flow_and_error_handling', 'Using_promises'),
            # This page explains HTTP and then Fetch in its own order. There
            # is no standalone HTTP overview or Fetch API guide in the snapshot.
            *_pages('Learn_web_development/Core/Scripting', 'Network_requests'),
        ),
        'practice': _pages('Learn_web_development/Core/Scripting',
            'What_went_wrong', 'Debugging_JavaScript', 'Test_your_skills/Arrays',
            'Silly_story_generator', 'A_first_splash', 'Image_gallery'),
        'reference': _pages('Web/JavaScript/Guide',
            '', 'Introduction', 'Language_overview', 'Grammar_and_types',
            'Data_structures', 'Expressions_and_operators',
            'Numbers_and_strings', 'Equality_comparisons_and_sameness',
            'Loops_and_iteration', 'Functions', 'Indexed_collections',
            'Keyed_collections', 'Working_with_objects',
            'Enumerability_and_ownership_of_properties',
            'Inheritance_and_the_prototype_chain', 'Using_classes', 'Closures',
            'Modules', 'Iterators_and_generators', 'Typed_arrays',
            'Regular_expressions', 'Regular_expressions/Character_classes',
            'Regular_expressions/Assertions', 'Regular_expressions/Groups_and_backreferences',
            'Regular_expressions/Quantifiers', 'Regular_expressions/Cheatsheet',
            'Memory_management', 'Meta_programming'),
    },
    'typescript-handbook': {
        'start': ('typescript-from-scratch.html', 'intro.html'),
        'foundations': (
            '2/basic-types.html', '2/everyday-types.html', '2/narrowing.html',
            '2/functions.html', '2/objects.html',
        ),
        'practice': (
            'tsconfig-json.html', '2/modules.html', 'configuring-watch.html',
            'project-references.html',
        ),
        'reference': (
            '2/generics.html', '2/keyof-types.html', '2/typeof-types.html',
            '2/indexed-access-types.html', '2/conditional-types.html',
            '2/mapped-types.html', '2/template-literal-types.html',
            '2/classes.html', 'enums.html', 'utility-types.html',
            'modules/theory.html', 'modules/guides/choosing-compiler-options.html',
            'modules/reference.html', 'modules/appendices/esm-cjs-interop.html',
        ),
    },
    'django-manual': {
        'start': ('intro', 'intro/overview', 'intro/install'),
        'foundations': (
            *(f'intro/tutorial{number:02}' for number in range(1, 9)),
            'intro/whatsnext',
        ),
        'practice': (
            'topics/testing', 'topics/testing/overview', 'topics/testing/tools',
            'topics/checks', 'topics/logging', 'howto/logging',
            'howto/error-reporting', 'howto/static-files', 'intro/reusable-apps',
        ),
        'reference': ('topics/testing/advanced', 'intro/contributing'),
        'libraries': (
            'howto/deployment', 'howto/deployment/checklist',
            'howto/deployment/wsgi', 'howto/deployment/wsgi/gunicorn',
            'howto/deployment/wsgi/uwsgi', 'howto/deployment/wsgi/modwsgi',
            'howto/deployment/wsgi/apache-auth', 'howto/deployment/asgi',
            'howto/deployment/asgi/daphne', 'howto/deployment/asgi/hypercorn',
            'howto/deployment/asgi/uvicorn', 'howto/static-files/deployment',
        ),
    },
}


def _page_identity(source_id, url):
    path = urlsplit(url).path.lower().rstrip('/')
    if source_id == 'gnu-c':
        return path.rsplit('/', 1)[-1]
    if source_id == 'flutter-manual':
        return path.lstrip('/')
    if source_id == 'kotlin-manual':
        return path.removeprefix('/docs/')
    if source_id.startswith('mdn-'):
        return path.partition('/docs/')[2] or path.lstrip('/')
    if source_id == 'typescript-handbook':
        return path.removeprefix('/docs/handbook/')
    if source_id == 'java-learn':
        return path.removeprefix('/learn/')
    if source_id == 'iverilog-manual':
        return path.removeprefix('/iverilog/usage/')
    if source_id == 'solidity-manual':
        return re.sub(r'^/en/v[0-9.]+(?:/|$)', '', path)
    return re.sub(r'^/[^/]+/(?:\d+\.\d+|dev)(?:/|$)', '', path)


def _django_deployment(page):
    return (page == 'howto/deployment' or page.startswith('howto/deployment/') or
            page == 'howto/static-files/deployment')


def _reviewed_navigation_groups(manual):
    source_id = manual['id']
    order = {}
    for stage, pages in PAGE_SEQUENCES[source_id].items():
        for position, page in enumerate(pages):
            page = page.lower()
            if page in order:
                raise ValueError('Page assigned twice in curriculum: ' + page)
            order[page] = (stage, position)
    pages = {}
    original_numbers = {}
    for section in manual['sections']:
        page = _page_identity(source_id, section['url'])
        pages.setdefault(page, []).append(section['id'])
        if source_id == 'gnu-c':
            number = re.match(r'^(\d+(?:\.\d+)*)\s', section.get('title', ''))
            if number:
                original_numbers.setdefault(page, tuple(map(int, number[1].split('.'))))
    grouped = {row['id']: [] for row in STAGES}
    for native_position, (page, ids) in enumerate(pages.items()):
        known = order.get(page)
        if known:
            stage, position = known
            # Production servers follow the optional usage guides as well as
            # the tutorial and local tests, even if imported first.
            priority = 2 if source_id == 'django-manual' and _django_deployment(page) else 0
        else:
            stage, priority, position = 'reference', 1, native_position
            if source_id == 'gnu-c':
                # GNU's numbered headings follow its original table of contents.
                # Pages without a numbered heading stay after that reference,
                # in their native order. Never sort their section IDs or titles.
                position = original_numbers.get(page, (1000, native_position))
            if source_id == 'django-manual':
                if _django_deployment(page):
                    stage, priority = 'libraries', 3
                elif page == 'topics' or (page.startswith('topics/') and page != 'topics/install'):
                    stage = 'libraries'
                elif page == 'howto' or page.startswith('howto/'):
                    stage = 'practice'
        grouped[stage].append((priority, position, ids))
    return {stage: [key for _, _, ids in sorted(rows, key=lambda row: row[:2]) for key in ids]
            for stage, rows in grouped.items()}


def navigation_groups(manual):
    """Group known source locations; do not rewrite or manufacture passages.

    Reviewed manuals use explicit page sequences; other manuals retain the
    original grouping rules. A page's own passages always retain their native
    order. The complete original sequence remains available in the reader when
    no section selection is supplied. These are internal navigation decisions,
    not claims about the publisher's pedagogy.
    """
    source_id = manual['id']
    if source_id in PAGE_SEQUENCES:
        return _reviewed_navigation_groups(manual)
    grouped = {row['id']: [] for row in STAGES}
    single_page = len({urlsplit(row['url']).path for row in manual['sections']}) == 1
    for section in manual['sections']:
        explicit_stage = section.get('navigationStage')
        if explicit_stage is not None:
            if explicit_stage not in grouped:
                raise ValueError('Unknown explicit navigation stage: ' + str(explicit_stage))
            grouped[explicit_stage].append(section['id'])
            continue
        if source_id in IMPORTED_STAGE_GROUPS:
            number = re.match(r'^(\d+)\s*·', section['stage'])
            stage = IMPORTED_STAGE_GROUPS[source_id].get(int(number[1])) if number else None
            if stage is None:
                raise ValueError('Unreviewed imported stage: ' + source_id + ': ' + section['stage'])
            grouped[stage].append(section['id'])
            continue
        location = urlsplit(section['url'])
        path = location.path.lower()
        key = path
        if single_page and location.fragment:
            key += '/' + location.fragment.lower()
        if source_id.endswith(('-reference', '-std')):
            stage = 'reference'
        elif source_id == 'php-manual':
            label = section['stage']
            stage = 'start' if label.startswith('01') else 'foundations' if label.startswith('02') else 'libraries' if label.startswith('03') else 'reference'
        elif source_id == 'swift-book':
            stage = 'start' if '/guidedtour/' in key or '/the-swift-programming-language.md' in key else 'reference' if '/referencemanual/' in key or '/revisionhistory/' in key else 'foundations'
        elif source_id == 'bash-manual':
            # Chapter 8's "Introduction to Line Editing" and chapter 10's
            # build/installation instructions are not a beginner introduction.
            chapter = re.match(r'^(\d+)(?:[. ]|$)', section.get('title', ''))
            number = int(chapter[1]) if chapter else 0
            stage = 'start' if number == 1 else 'foundations' if 2 <= number <= 7 else 'reference'
        elif any(token in key for token in ('/reference/', '/api/', '/ref/', '/langref', '/function.', '/class.', '/reserved.', '/reference-manual/')):
            stage = 'reference'
        elif any(token in key for token in ('/testing', '/test-', '/debug', '/errors', '/error-', '/exceptions', '/modules', '/packages', '/workspace', '/packaging')):
            stage = 'practice'
        elif any(token in key for token in ('/libraries', '/library/', '/std/', '/stdlib', '/user_guide/', '/user-guide/')):
            stage = 'libraries'
        elif any(token in key for token in ('/getting-started', '/get-started', '/install', '/introduction', '/overview', '/quickstart', '/first-steps', '/aboutswift', '/compatibility', '/kotlin-tour-welcome', '/hello-world')):
            stage = 'start'
        else:
            stage = 'foundations'
        grouped[stage].append(section['id'])
    return grouped


def learning_stages(course, manifest, manuals, document_ids=None):
    groups = {stage['id']: {**stage, 'readings': [], 'projects': []} for stage in STAGES}
    if course['id'] == 'python':
        stages = list(dict.fromkeys(row['stage'] for row in manuals['python-manual']['sections']))
        groups['start']['readings'] = [reading('python-manual', 'Découvrir Python et exécuter ses premières instructions', stages[:1])]
        groups['foundations']['readings'] = [reading('python-manual', 'Conditions, boucles, fonctions, collections, fichiers et objets', stages[1:4])]
        groups['practice']['readings'] = [reading('python-manual', 'Bibliothèques et environnements : premiers usages', stages[4:5]), reading('python-packaging'), reading('pytest')]
        groups['reference']['readings'] = [reading('python-manual', 'Référence complète et bibliothèque standard', stages[5:])]
        groups['libraries']['readings'] = [reading(row[0]) for row in manifest['pythonEcosystem'] if row[0] not in {'python-packaging', 'pytest'}]
        groups['projects']['projects'] = manifest['pythonProjects']
    else:
        assigned = set()
        for source in course['sources']:
            source_id = source[0]
            document_id = (document_ids or {}).get(source_id, ALIASES.get(source_id, source_id))
            if document_id in assigned:
                continue
            assigned.add(document_id)
            target = 'reference' if any(token in source_id for token in ('-reference', '-spec', '-std', '-api', '-packages', '-libraries')) else 'start' if any(token in source_id for token in ('-start', '-intro', '-tour', '-basics')) else 'foundations'
            manual = manuals.get(document_id)
            if manual:
                for group, section_ids in navigation_groups(manual).items():
                    if section_ids:
                        entry = reading(source_id)
                        entry['sectionIds'] = section_ids
                        groups[group]['readings'].append(entry)
                continue
            groups[target]['readings'].append(reading(source_id))
        groups['projects']['projects'] = manifest.get('courseProjects', {}).get(course['id'], [])
    return list(groups.values())


def validate_manifest(manifest, course_ids):
    by_id = {row['id']: row for row in manifest['courses']}
    if len(by_id) != len(manifest['courses']) or set(by_id) != course_ids:
        raise ValueError('Each catalogue course must have one explicit manual path')
    graph = {'python': [], **{row[0]: row[3] for row in manifest['pythonEcosystem']}}
    validate_dependencies(graph)
    entries = {entry[0] for course in manifest['courses'] for entry in course['sources']}
    entries.update(row[0] for row in manifest['pythonEcosystem'])
    project_ids = set()
    for owner, projects in [('python', manifest['pythonProjects']), *manifest.get('courseProjects', {}).items()]:
        if owner not in course_ids:
            raise ValueError('Unknown project course: ' + owner)
        for project in projects:
            key = owner + ':' + project['id']
            if key in project_ids or project['source'] not in entries:
                raise ValueError('Duplicate project or missing source: ' + key)
            project_ids.add(key)
            allowed = set(graph) if owner == 'python' else course_ids | entries
            if set(project['requires']) - allowed:
                raise ValueError('Unknown project prerequisite: ' + key)
