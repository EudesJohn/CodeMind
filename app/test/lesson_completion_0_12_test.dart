import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

import 'progress_test.dart' show MemoryStorage;

// Apply only these literal edits to the historical examples. The five web
// corrections are documented in the 2026-12-13 research/fixes/REMISE.md.
const _exampleEdits = <String, List<(String, String)>>{
  'pygame-zero-environnement': [
    ('-m pip install pygame\n', '-m pip install pygame==2.6.1\n'),
  ],
  'react-zero-liste-modifiable': [
    (
      "import { useState } from 'react';",
      "import { useRef, useState } from 'react';",
    ),
    (
      'export default function App() {',
      'export default function App() {\n  const champ = useRef(null);',
    ),
    (
      'function retirer(id) {',
      'function retirer(id) {\n    champ.current?.focus();',
    ),
    ('<input value={saisie}', '<input ref={champ} value={saisie}'),
  ],
  'vue-zero-projet-liste': [
    (
      "import { ref } from 'vue';",
      "import { ref, useTemplateRef } from 'vue';\n"
          "const champ = useTemplateRef('champ');",
    ),
    (
      'function retirer(id) {',
      'function retirer(id) {\n  champ.value?.focus();',
    ),
    (
      '<input id="titre" v-model="saisie">',
      '<input id="titre" ref="champ" v-model="saisie">',
    ),
  ],
  'angular-zero-tests-composant': [
    (
      "const boutons = hote.querySelectorAll('button');",
      "const boutons = hote.querySelectorAll('button');\n"
          "    const lireResume = () => hote.querySelector('app-resume')!.textContent!.trim();",
    ),
    (
      "expect(hote.querySelector('app-resume')!.textContent).toContain('2');",
      "expect(lireResume()).toBe('Découvertes du carnet : 2');",
    ),
    (
      "expect(hote.querySelector('app-resume')!.textContent).toContain('0');",
      "expect(lireResume()).toBe('Découvertes du carnet : 0');",
    ),
  ],
  'nextjs-zero-route-json': [
    ("texte === null || texte.trim() === ''", "texte === null || texte === ''"),
    (
      '  const numero = Number(texte);',
      r"""  if (!/^[1-9][0-9]*$/.test(texte)) {
    return Response.json({ erreur: 'Numéro décimal positif attendu.' }, { status: 400 });
  }
  const numero = Number(texte);""",
    ),
  ],
  'nextjs-zero-tests-api': [
    (
      "  for (const suffixe of ['', '?numero=', '?numero=0', '?numero=abc', '?numero=1.5']) {",
      """  const demandes = [
    '', '?numero=', '?numero=0', '?numero=abc', '?numero=1.5',
    '?numero=01', '?numero=0x1', '?numero=1e0',
    '?numero=1.0000000000000001', '?numero=9007199254740992',
  ];
  for (const suffixe of demandes) {""",
    ),
    (
      'assert.equal(reponse.status, 400);',
      "assert.equal(reponse.status, 400, 'Entrée à refuser ' + suffixe);",
    ),
  ],
};

void main() {
  final baseline =
      jsonDecode(
            File(
              '../evidence/course-completion-0.12/baseline/catalog.json',
            ).readAsStringSync(),
          )
          as List;

  test('656 saved lesson addresses and examples survive the additions', () {
    var preserved = 0;
    final pendingEdits = Map.of(_exampleEdits);
    for (final previous in baseline.cast<Map<String, dynamic>>()) {
      final courseId = previous['id'] as String;
      final topics = (previous['topics'] as List).cast<Map<String, dynamic>>();
      final oldIds = topics.map((topic) => topic['id'] as String).toList();
      final actual = foundationLessonsFor(courseId);
      expect(
        actual.map((lesson) => lesson.id).where(oldIds.contains),
        orderedEquals(oldIds),
        reason: courseId,
      );
      for (final topic in topics) {
        final id = topic['id'] as String;
        final lesson = lessonsById[id]!;
        expect(lesson.title, topic['title']);
        var expectedExample = topic['example'] as String;
        final edits = pendingEdits.remove(id) ?? const <(String, String)>[];
        for (final (before, after) in edits) {
          expect(
            before.allMatches(expectedExample),
            hasLength(1),
            reason: '$id must have exactly one occurrence of $before',
          );
          expectedExample = expectedExample.replaceFirst(before, after);
        }
        expect(lesson.example, expectedExample, reason: id);
        expect(lesson.codeLanguage, topic['language']);
        expect(lesson.starter, topic['starter']);
        preserved++;
      }
    }
    expect(pendingEdits, isEmpty);
    expect(preserved, 656);
  });

  test(
    'older complete foundations resume at the first missing addition',
    () async {
      const firstAdditions = {
        'python': 'json-notebook',
        'javascript': 'dom-fetch-status',
        'typescript': 'external-object-contract',
        'java': 'interface-polymorphism',
        'csharp': 'nullable-profile',
        'go': 'table-file-tests',
        'ruby': 'nested-object-copy',
        'unity': 'entrees-actions',
        'pygame': 'action-ponctuelle',
        'chemistry': 'configuration-electronique',
        'physics': 'temperature-transfert',
        'kotlin': 'mutable-property-copy-experiment',
        'lua': 'metatable-index-fallback',
        'luau': 'table-shape-sealing',
        'c': 'asan-use-after-free-diagnostic',
        'cpp': 'explicit-destructor-unwinding',
        'rust': 'file-and-conversion-error-tests',
        'assembly': 'array-scaled-addressing',
        'verilog': 'width-signedness-four-state-time',
        'solidity': 'storage-memory-calldata-experiment',
        'swift': 'defer-success-and-throw',
        'dart': 'stream-consumption-error-cancellation',
        'cobol': 'line-sequential-file-status',
      };
      for (final entry in firstAdditions.entries) {
        final previous = baseline.singleWhere(
          (course) => course['id'] == entry.key,
        );
        final completed = [
          for (final topic in previous['topics'] as List) topic['id'] as String,
        ];
        final drafts = {
          for (final id in completed) id: 'Mon essai conservé : Québec, 東京, 🧭',
        };
        final storage = MemoryStorage()
          ..value = jsonEncode({
            'version': 1,
            'course': entry.key,
            'xp': 137,
            'completed': completed,
            'drafts': drafts,
            'sourceNotes': {'mon-projet': 'Résultats personnels'},
          });
        final controller = LearningController(storage);
        addTearDown(controller.dispose);
        await controller.load();
        expect(
          controller.nextLessonAfter(completed.last)?.lesson.id,
          '${entry.key}-zero-${entry.value}',
        );
        expect(controller.data.xp, 137);
        expect(controller.data.completed, unorderedEquals(completed));
        expect(controller.data.drafts, drafts);
        await controller.selectCourse(entry.key);
        final restored = ProgressData.decode(storage.value!);
        expect(restored.xp, 137);
        expect(restored.completed, unorderedEquals(completed));
        expect(restored.drafts, drafts);
      }
    },
  );
}
