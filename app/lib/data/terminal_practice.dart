/// Small, deterministic exercise workspace. No command reaches the host.
class TerminalPractice {
  static const goals = [
    ('Affiche le dossier courant.', 'pwd'),
    ('Crée le dossier chasse.', 'mkdir chasse'),
    ('Entre dans chasse.', 'cd chasse'),
    ('Crée un dossier nommé salle du coffre.', 'mkdir "salle du coffre"'),
    ('Liste le contenu du dossier chasse.', 'ls'),
    ('Entre dans la salle du coffre.', 'cd "salle du coffre"'),
    (
      'Écris « Le coffre est bleu » dans indice.txt.',
      r"printf '%s\n' 'Le coffre est bleu' > indice.txt",
    ),
    (
      'Ajoute « Il se trouve au nord » à la fin.',
      r"printf '%s\n' 'Il se trouve au nord' >> indice.txt",
    ),
    ('Relis les deux indices.', 'cat indice.txt'),
    ('Retourne au dossier chasse.', 'cd ..'),
  ];
  final _directories = {'/atelier'};
  final _files = <String, String>{};
  String directory = '/atelier';
  int step = 0;
  bool get finished => step == goals.length;

  String submit(String line) {
    if (finished) throw const FormatException('Chasse terminée.');
    final words = _parse(line);
    final expected = _parse(goals[step].$2);
    if (words.length != expected.length ||
        words.indexed.any((e) => e.$2 != expected[e.$1])) {
      throw const FormatException(
        'Cette commande ne correspond pas à l’objectif. Essaie encore ou consulte l’indice.',
      );
    }
    var output = '';
    switch (words.first) {
      case 'pwd':
        output = directory;
      case 'mkdir':
        _directories.add('$directory/${words[1]}');
      case 'cd':
        final target = words[1] == '..'
            ? directory.substring(0, directory.lastIndexOf('/'))
            : '$directory/${words[1]}';
        if (!_directories.contains(target)) {
          throw const FormatException('Dossier absent.');
        }
        directory = target;
      case 'ls':
        output = [..._directories, ..._files.keys]
            .where((p) => p.startsWith('$directory/'))
            .map((p) => p.substring(directory.length + 1))
            .where((p) => !p.contains('/'))
            .join('\n');
      case 'printf':
        final file = '$directory/${words.last}';
        final prefix = words[3] == '>>' ? _files[file] ?? '' : '';
        _files[file] = '$prefix${words[2]}\n';
      case 'cat':
        output = _files['$directory/${words.last}']!;
    }
    step++;
    return output;
  }

  List<String> _parse(String text) {
    final tokens = <String>[];
    final pattern = RegExp(r'''\s+|'([^']*)'|"([^"]*)"|>>?|[^\s'">]+''');
    var offset = 0;
    for (final match in pattern.allMatches(text)) {
      if (match.start != offset) break;
      offset = match.end;
      if (match[0]!.trim().isEmpty) continue;
      final literal = match[1] ?? match[2];
      if (literal == '>' || literal == '>>') {
        throw const FormatException(
          'Place la redirection hors des guillemets.',
        );
      }
      if (literal == null && match[0]!.contains('\\')) {
        throw const FormatException('Entoure le format de guillemets.');
      }
      tokens.add(literal ?? match[0]!);
    }
    if (offset != text.length) {
      throw const FormatException('Vérifie les guillemets.');
    }
    return tokens;
  }
}
