import 'package:code_libre/data/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void _before(List<FoundationTopic> topics, String earlier, String later) {
  final first = topics.indexWhere((topic) => topic.id == earlier);
  final second = topics.indexWhere((topic) => topic.id == later);
  expect(first, isNonNegative, reason: '$earlier exists');
  expect(second, greaterThan(first), reason: '$earlier must precede $later');
}

void main() {
  test(
    'Python introduces values and control flow before defining functions',
    () {
      final topics = courseFoundationTopics['python']!;
      final ordered = [
        'introduction',
        'values',
        'variables',
        'conditions',
        'lists',
        'lists-loops',
        'counting',
        'functions',
      ];
      for (var index = 0; index + 1 < ordered.length; index++) {
        _before(topics, ordered[index], ordered[index + 1]);
      }
      final functions = topics.firstWhere((topic) => topic.id == 'functions');
      expect(
        '${functions.explanation} ${functions.walkthrough}'.toLowerCase(),
        allOf(contains('def'), contains('paramètre'), contains('return')),
      );
    },
  );

  test('Django explains Python functions and classes before using the ORM', () {
    final topics = courseFoundationTopics['django']!;
    _before(topics, 'python-fonctions-imports', 'vue');
    _before(topics, 'vue', 'route');
    _before(topics, 'python-classes', 'modele-orm');
    final view = topics.firstWhere((topic) => topic.id == 'vue');
    final viewText = '${view.explanation} ${view.walkthrough}'.toLowerCase();
    expect(
      viewText,
      allOf(contains('request'), contains('réponse'), contains('return')),
    );
    final model = topics.firstWhere((topic) => topic.id == 'modele-orm');
    final modelText = '${model.explanation} ${model.walkthrough}'.toLowerCase();
    expect(modelText, allOf(contains('class'), contains('models.model')));
    expect(modelText, contains('ne crée encore aucune ligne'));
  });

  test('PHP teaches arrays and HTML forms before request superglobals', () {
    final topics = courseFoundationTopics['php']!;
    for (final earlier in [
      'valeurs-variables',
      'conditions',
      'fonctions',
      'tableaux-associatifs',
      'formulaire-html',
    ]) {
      _before(topics, earlier, 'requete-get');
    }
    _before(topics, 'requete-get', 'formulaire-post');
    _before(topics, 'formulaire-post', 'post-validation');
    final form = topics.firstWhere((topic) => topic.id == 'formulaire-html');
    expect('${form.explanation} ${form.example}', contains('name="pseudo"'));
    final get = topics.firstWhere((topic) => topic.id == 'requete-get');
    expect(
      '${get.explanation} ${get.walkthrough}',
      allOf(contains(r'$_GET'), contains('valeur de secours')),
    );
    final post = topics.firstWhere((topic) => topic.id == 'post-validation');
    expect(
      '${post.explanation} ${post.walkthrough}',
      contains('corps de la requête POST'),
    );
  });
}
