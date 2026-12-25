"""Regression checks for navigation, independent of network and Flutter."""
import unittest

from curriculum_paths import STAGES, learning_stages, navigation_groups


def manual(source_id, paths):
    return {'id': source_id, 'sections': [
        {'id': str(index), 'url': 'https://example.org' + path,
         'stage': 'Original', 'title': 'Original ' + str(index)}
        for index, path in enumerate(paths)
    ]}


class CurriculumOrderTest(unittest.TestCase):
    def test_c_declarations_precede_calls_and_macros_precede_their_pitfalls(self):
        data = manual('gnu-c', [
            '/manual/html_node/Self_002dReferential-Macros.html',
            '/manual/html_node/Calling-Function-Pointers.html',
            '/manual/html_node/Declaring-Function-Pointers.html',
            '/manual/html_node/Macros.html',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['2', '1'])
        self.assertEqual(groups['reference'], ['3', '0'])

    def test_c_unselected_reference_pages_follow_original_chapter_numbers(self):
        data = manual('gnu-c', [
            '/manual/html_node/Advanced-Definitions.html',
            '/manual/html_node/Type-Size.html',
            '/manual/html_node/Symbol-Index.html',
        ])
        for section, title in zip(data['sections'], [
            '22.3 Advanced Function Definitions', '13 Type Size', 'Symbol Index',
        ]):
            section['title'] = title
        self.assertEqual(navigation_groups(data)['reference'], ['1', '0', '2'])

    def test_flutter_installation_precedes_widgets_and_animations_stay_advanced(self):
        data = manual('flutter-manual', [
            '/ui/animations/overview#animationcontroller',
            '/learn/pathway/tutorial/widget-fundamentals',
            '/learn/pathway/quick-install', '/install',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['2', '3'])
        self.assertEqual(groups['foundations'], ['1'])
        self.assertEqual(groups['libraries'], ['0'])

    def test_kotlin_compatibility_and_inline_functions_follow_the_elementary_tour(self):
        data = manual('kotlin-manual', [
            '/docs/compatibility-guide-23.html', '/docs/inline-functions.html',
            '/docs/kotlin-tour-functions.html', '/docs/kotlin-tour-basic-types.html',
            '/docs/kotlin-tour-hello-world.html', '/docs/kotlin-tour-welcome.html',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['5', '4'])
        self.assertEqual(groups['foundations'], ['3', '2'])
        self.assertEqual(groups['reference'], ['0', '1'])

    def test_html_text_and_links_precede_canvas_and_cors(self):
        data = manual('mdn-html', [
            '/fr/docs/Web/HTML/How_to/CORS_enabled_image',
            '/fr/docs/Learn_web_development/Core/Structuring_content/Creating_links',
            '/fr/docs/Learn_web_development/Core/Structuring_content/Lists',
            '/fr/docs/Learn_web_development/Core/Structuring_content/Headings_and_paragraphs',
            '/fr/docs/Learn_web_development/Core/Structuring_content/Basic_HTML_syntax',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['4', '3', '2', '1'])
        self.assertEqual(groups['reference'], ['0'])

    def test_css_overviews_of_advanced_topics_are_not_a_beginner_introduction(self):
        data = manual('mdn-css', [
            '/fr/docs/Web/CSS/Guides/Shapes/Overview',
            '/fr/docs/Web/CSS/Guides/Scroll_anchoring/Overview',
            '/fr/docs/Learn_web_development/Core/Styling_basics/Getting_started',
            '/fr/docs/Web/CSS/Guides/Syntax/Introduction',
            '/fr/docs/Learn_web_development/Core/Styling_basics/What_is_CSS',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['4', '3', '2'])
        self.assertEqual(groups['reference'], ['0', '1'])

    def test_javascript_values_arrays_loops_and_functions_precede_events_and_network(self):
        root = '/fr/docs/Learn_web_development/Core/Scripting/'
        data = manual('mdn-js-guide', [root + page for page in [
            'Network_requests', 'Events', 'Functions', 'Loops', 'Arrays',
            'Variables', 'DOM_scripting', 'Object_basics',
        ]] + ['/fr/docs/Web/JavaScript/Guide/Using_promises'])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['5', '4', '3', '2', '7', '6', '1', '8', '0'])

    def test_typescript_orientation_and_core_precede_type_transformations(self):
        root = '/docs/handbook/'
        data = manual('typescript-handbook', [root + page for page in [
            '2/conditional-types.html', '2/mapped-types.html', '2/keyof-types.html',
            '2/indexed-access-types.html', '2/generics.html', '2/objects.html',
            '2/functions.html', '2/narrowing.html', '2/everyday-types.html',
            '2/basic-types.html', 'typescript-from-scratch.html',
        ]])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['10'])
        self.assertEqual(groups['foundations'], ['9', '8', '7', '6', '5'])
        self.assertEqual(groups['reference'], ['4', '2', '3', '0', '1'])

    def test_django_local_tests_precede_optional_deployment(self):
        data = manual('django-manual', [
            '/fr/5.2/howto/deployment/asgi/',
            '/fr/5.2/topics/testing/advanced/',
            '/fr/5.2/intro/tutorial02/',
            '/fr/5.2/topics/testing/tools/',
            '/fr/5.2/intro/tutorial01/',
            '/fr/5.2/topics/testing/overview/',
            '/fr/5.2/topics/testing/',
            '/fr/5.2/howto/deployment/',
            '/fr/5.2/topics/forms/',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['4', '2'])
        self.assertEqual(groups['practice'], ['6', '5', '3'])
        self.assertEqual(groups['reference'], ['1'])
        self.assertEqual(groups['libraries'], ['8', '7', '0'])

    def test_reviewed_pages_stay_whole_and_unknown_pages_remain_available(self):
        data = manual('mdn-css', [
            '/fr/docs/Learn_web_development/Core/Styling_basics/Box_model#margin',
            '/fr/docs/Web/CSS/Guides/New_feature/Overview',
            '/fr/docs/Learn_web_development/Core/Styling_basics/Basic_selectors',
            '/fr/docs/Learn_web_development/Core/Styling_basics/Box_model#padding',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['2', '0', '3'])
        self.assertEqual(groups['reference'], ['1'])
        self.assertEqual(sorted(key for ids in groups.values() for key in ids),
                         ['0', '1', '2', '3'])

    def test_django_reference_installation_and_testing_are_not_first_steps(self):
        data = manual('django-manual', [
            '/fr/5.2/ref/contrib/gis/install/',
            '/fr/5.2/topics/testing/overview/',
            '/fr/5.2/intro/',
            '/fr/5.2/intro/install/',
            '/fr/5.2/ref/settings/',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['2', '3'])
        self.assertEqual(groups['reference'], ['0', '4'])
        self.assertEqual(groups['practice'], ['1'])

    def test_a_tutorial_page_stays_together_despite_its_fragments(self):
        data = manual('django-manual', [
            '/fr/5.2/intro/tutorial01/',
            '/fr/5.2/intro/tutorial01/#/testing',
            '/fr/5.2/intro/tutorial02/',
            '/fr/5.2/intro/tutorial02/#/introduction',
            '/fr/5.2/intro/tutorial03/',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['0', '1', '2', '3', '4'])
        self.assertFalse(groups['start'] or groups['practice'])

    def test_django_usage_guides_do_not_precede_the_numbered_tutorial(self):
        data = manual('django-manual', [
            '/fr/5.2/intro/',
            '/fr/5.2/topics/i18n/translation/',
            '/fr/5.2/intro/tutorial01/',
            '/fr/5.2/topics/class-based-views/intro/',
            '/fr/5.2/intro/tutorial02/',
            '/fr/5.2/howto/static-files/',
            '/fr/5.2/topics/install/',
            '/fr/5.2/glossary/',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['2', '4'])
        self.assertEqual(groups['libraries'], ['1', '3'])
        self.assertEqual(groups['practice'], ['5'])
        self.assertEqual(groups['reference'], ['6', '7'])

    def test_grouping_retains_native_order_even_if_titles_sort_differently(self):
        data = manual('guide', ['/install/', '/chapter-z/', '/chapter-a/', '/api/'])
        groups = navigation_groups(data)
        self.assertEqual(groups['foundations'], ['1', '2'])
        self.assertEqual(sorted(item for ids in groups.values() for item in ids),
                         ['0', '1', '2', '3'])

    def test_single_page_manual_can_use_its_original_anchors(self):
        data = manual('single-page-guide', [
            '/bash.html#Introduction-1', '/bash.html#Basic-Shell-Features-1',
            '/bash.html#Debugging-1',
        ])
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['0'])
        self.assertEqual(groups['foundations'], ['1'])
        self.assertEqual(groups['practice'], ['2'])

    def test_bash_advanced_introductions_and_build_installation_stay_in_reference(self):
        data = manual('bash-manual', [
            '/bash.html#Introduction-1', '/bash.html#What-is-a-shell_003f-1',
            '/bash.html#Basic-Shell-Features-1',
            '/bash.html#Introduction-to-Line-Editing-1', '/bash.html#Installing-Bash-1',
        ])
        titles = ['1 Introduction ¶', '1.2 What is a shell? ¶',
                  '3 Basic Shell Features ¶', '8.1 Introduction to Line Editing ¶',
                  '10 Installing Bash ¶']
        for section, title in zip(data['sections'], titles):
            section['title'] = title
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['0', '1'])
        self.assertEqual(groups['foundations'], ['2'])
        self.assertEqual(groups['reference'], ['3', '4'])

    def test_aliases_do_not_duplicate_or_reorder_a_manual(self):
        data = manual('django-manual', [
            '/fr/5.2/intro/', '/fr/5.2/intro/tutorial01/',
            '/fr/5.2/intro/tutorial02/', '/fr/5.2/ref/settings/',
        ])
        course = {'id': 'django', 'sources': [
            ['django-tutorial'], ['django-manual'],
        ]}
        stages = learning_stages(course, {}, {'django-manual': data})
        self.assertEqual([row['id'] for row in stages], [row['id'] for row in STAGES])
        selected = [key for stage in stages for entry in stage['readings']
                    for key in entry['sectionIds']]
        self.assertEqual(selected, ['0', '1', '2', '3'])

    def test_an_imported_stage_is_used_before_the_repository_url_heuristic(self):
        data = manual('arduino-start', ['/reference-en/setup', '/reference-en/loop'])
        data['sections'][0]['navigationStage'] = 'start'
        data['sections'][1]['navigationStage'] = 'foundations'
        groups = navigation_groups(data)
        self.assertEqual(groups['start'], ['0'])
        self.assertEqual(groups['foundations'], ['1'])
        self.assertFalse(groups['reference'])

    def test_published_document_alias_is_resolved_without_duplicating_readings(self):
        data = manual('plc-manual', ['/install', '/counter'])
        data['sections'][0]['stage'] = '01 · Préparer Arduino PLC IDE'
        data['sections'][1]['stage'] = '02 · Programmer avec IEC 61131-3'
        course = {'id': 'plc', 'sources': [['arduino-plc-tutorial'], ['plc-manual']]}
        stages = learning_stages(course, {}, {'plc-manual': data},
                                 {'arduino-plc-tutorial': 'plc-manual'})
        selected = [key for stage in stages for entry in stage['readings']
                    for key in entry.get('sectionIds', [])]
        self.assertEqual(selected, ['0', '1'])

    def test_an_unknown_explicit_navigation_stage_is_rejected(self):
        data = manual('guide', ['/chapter'])
        data['sections'][0]['navigationStage'] = 'missing-stage'
        with self.assertRaises(ValueError):
            navigation_groups(data)


if __name__ == '__main__':
    unittest.main()
