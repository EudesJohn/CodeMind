// Executes only the project's authored reference solutions on the workstation.
// This is not a JavaScript runtime embedded in the Android application.
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import assert from 'node:assert/strict';

const path = process.argv[2];
if (!path) throw new Error('Usage: node tools/check_javascript_examples.mjs catalogue.json');
const courses = JSON.parse(readFileSync(path, 'utf8'));
const lessons = courses.find(course => course.id === 'javascript')?.lessons.filter(lesson => lesson.examples?.length);
assert.ok(lessons?.length > 0, 'Ateliers JavaScript absents.');
let checked = 0;
for (const lesson of lessons) {
  for (const example of lesson.examples) {
    const context = vm.createContext({URL, URLSearchParams, AbortController, structuredClone});
    const program = new vm.Script(`"use strict";\n${lesson.solution}\n(async () => (${example.input}))()`, {filename: lesson.id});
    let actual;
    try {
      const result = await program.runInContext(context, {timeout: 1000});
      actual = result === undefined ? 'undefined' : JSON.stringify(result);
    } catch (error) {
      actual = error.name;
    }
    assert.equal(actual, example.expected, `${lesson.id}: ${example.input}`);
    checked += 1;
  }
}
console.log(`${checked} cas JavaScript vérifiés dans ${lessons.length} ateliers (sur le poste).`);
