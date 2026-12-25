import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/learning_paths.dart';
import '../data/progress.dart';
import 'theme.dart';
import 'professional_portfolio.dart';

String searchKey(String text) {
  var value = text.toLowerCase().trim();
  const accents = {
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'î': 'i',
    'ï': 'i',
    'ô': 'o',
    'ö': 'o',
    'ù': 'u',
    'û': 'u',
    'ü': 'u',
    'ç': 'c',
    'œ': 'oe',
  };
  for (final entry in accents.entries) {
    value = value.replaceAll(entry.key, entry.value);
  }
  return value;
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String query = '';
  CourseCategory? category;
  bool discovery = false, careers = false;

  @override
  Widget build(BuildContext context) {
    final found = courses
        .where(
          (course) =>
              (category == null || course.category == category) &&
              (!discovery || course.discovery) &&
              searchKey(
                '${course.name} ${course.subtitle} ${course.category.label}',
              ).contains(query),
        )
        .toList();
    final paths = learningPaths
        .where(
          (path) => searchKey(
            '${path.name} ${path.description} ${path.courses.map((course) => course.name).join(' ')}',
          ).contains(query),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tous les apprentissages',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final inset = constraints.maxWidth > 840
                ? (constraints.maxWidth - 800) / 2
                : 16.0;
            return CustomScrollView(
              key: const Key('catalog-content'),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(inset, 16, inset, 24),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(
                          'Qu’as-tu envie d’apprendre ?',
                          subtitle:
                              '${courses.length} cours gratuits, à ton rythme. Chaque cours commence par une introduction, puis te guide vers la pratique.',
                        ),
                        TextField(
                          key: const Key('catalog-search'),
                          onChanged: (value) =>
                              setState(() => query = searchKey(value)),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            labelText: 'Rechercher',
                            hintText: 'Un cours ou un métier',
                          ),
                        ),
                        const SizedBox(height: 16),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final stacked =
                                constraints.maxWidth < 560 ||
                                MediaQuery.textScalerOf(context).scale(16) > 20;
                            return Wrap(
                              spacing: 8,
                              runSpacing: 12,
                              children: [
                                SizedBox(
                                  width: stacked ? constraints.maxWidth : null,
                                  child: ChoiceChip(
                                    label: Text('Cours (${courses.length})'),
                                    selected: !careers,
                                    onSelected: (_) =>
                                        setState(() => careers = false),
                                  ),
                                ),
                                SizedBox(
                                  width: stacked ? constraints.maxWidth : null,
                                  child: ChoiceChip(
                                    key: const Key('career-filter'),
                                    label: Text(
                                      'Parcours métiers (${learningPaths.length})',
                                    ),
                                    selected: careers,
                                    onSelected: (_) =>
                                        setState(() => careers = true),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        if (!careers) ...[
                          const SizedBox(height: 24),
                          DropdownButtonFormField<CourseCategory>(
                            key: const Key('catalog-category'),
                            initialValue: category,
                            isExpanded: true,
                            itemHeight: null,
                            decoration: const InputDecoration(
                              labelText: 'Catégorie',
                            ),
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('Toutes les catégories'),
                              ),
                              for (final item in CourseCategory.values)
                                DropdownMenuItem(
                                  value: item,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    child: Text(item.label),
                                  ),
                                ),
                            ],
                            onChanged: (value) =>
                                setState(() => category = value),
                          ),
                          const SizedBox(height: 12),
                          FilterChip(
                            key: const Key('discovery-filter'),
                            label: Text(
                              'À découvrir (${courses.where((course) => course.discovery).length})',
                            ),
                            selected: discovery,
                            onSelected: (value) =>
                                setState(() => discovery = value),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Text(
                          careers
                              ? '${paths.length} parcours · progression partagée entre les cours'
                              : '${found.length} cours trouvés · ${found.where((course) => professionalPrograms.containsKey(course.id)).length} programmes avec projets',
                          key: const Key('catalog-count'),
                          style: const TextStyle(color: muted),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: inset),
                  sliver: SliverList.builder(
                    itemCount: careers ? paths.length : found.length,
                    itemBuilder: (context, index) {
                      if (careers) {
                        final path = paths[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Panel(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => LearningPathScreen(
                                  path: path,
                                  controller: widget.controller,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  path.name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 8),
                                Text(path.description),
                                const SizedBox(height: 8),
                                Text(
                                  '${path.courses.length} cours, des premiers pas aux projets',
                                  style: const TextStyle(color: muted),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      final course = found[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CoursePanel(
                          course: course,
                          controller: widget.controller,
                          onTap: () async {
                            final saved = await reportAction(
                              context,
                              () => widget.controller.selectCourse(course.id),
                            );
                            if (saved && context.mounted) {
                              Navigator.pop(context);
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
                if (careers ? paths.isEmpty : found.isEmpty)
                  const SliverPadding(
                    padding: EdgeInsets.all(24),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        'Aucun apprentissage ne correspond à ces filtres.',
                      ),
                    ),
                  ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(inset, 16, inset, 32),
                  sliver: const SliverToBoxAdapter(
                    child: Text(
                      'Choisis un sujet qui t’inspire. Lis, essaie et progresse à ton rythme. '
                      'Les références pour aller plus loin t’attendent à la fin du programme.',
                      style: TextStyle(color: muted, fontSize: 13),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class CoursePanel extends StatelessWidget {
  const CoursePanel({
    super.key,
    required this.course,
    required this.controller,
    required this.onTap,
  });
  final Course course;
  final LearningController controller;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final done = course.completedLearningLessonCount(controller.data.completed);
    final symbol = Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Color(course.color).withValues(alpha: .12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: FittedBox(
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Text(
            course.symbol,
            style: TextStyle(
              color: Color(course.color),
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(course.name, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(course.subtitle, style: const TextStyle(color: muted)),
        const SizedBox(height: 12),
        Text(
          '${course.learningLessons.length} ${course.lessonLabel} · à ton rythme',
          style: const TextStyle(color: muted, fontSize: 14),
        ),
        if (done > 0) ...[
          const SizedBox(height: 8),
          Text(
            '$done étapes terminées',
            style: const TextStyle(color: green, fontSize: 14),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: done / course.learningLessons.length,
            backgroundColor: outline,
            color: green,
            borderRadius: BorderRadius.circular(8),
            semanticsLabel: 'Progression ${course.name}',
            semanticsValue: '$done sur ${course.learningLessons.length}',
          ),
        ],
      ],
    );
    return Panel(
      onTap: onTap,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 420 ||
              MediaQuery.textScalerOf(context).scale(16) > 20;
          if (stacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    symbol,
                    const Spacer(),
                    const Icon(Icons.chevron_right, color: muted),
                  ],
                ),
                const SizedBox(height: 16),
                details,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              symbol,
              const SizedBox(width: 16),
              Expanded(child: details),
              const SizedBox(width: 12),
              const Icon(Icons.chevron_right, color: muted),
            ],
          );
        },
      ),
    );
  }
}

class LearningPathScreen extends StatelessWidget {
  const LearningPathScreen({
    super.key,
    required this.path,
    required this.controller,
  });
  final LearningPath path;
  final LearningController controller;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(path.name, maxLines: 1, overflow: TextOverflow.ellipsis),
    ),
    body: AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final done = path.learningLessons
            .where((lesson) => controller.data.completed.contains(lesson.id))
            .length;
        return LayoutBuilder(
          builder: (context, constraints) {
            final inset = constraints.maxWidth > 840
                ? (constraints.maxWidth - 800) / 2
                : 16.0;
            return ListView(
              key: const Key('learning-path-content'),
              padding: EdgeInsets.fromLTRB(inset, 24, inset, 32),
              children: [
                SectionTitle(path.name, subtitle: path.description),
                Text(
                  '${path.courses.length} cours · manuels, pratique et projets',
                ),
                const SizedBox(height: 20),
                FilledButton(
                  key: const Key('start-path'),
                  onPressed: () async {
                    final saved = await reportAction(
                      context,
                      () => controller.selectPath(path.id),
                    );
                    if (saved && context.mounted) {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    }
                  },
                  child: Text(
                    done == path.learningLessons.length
                        ? 'REVOIR LE PARCOURS'
                        : done == 0
                        ? 'Commencer ce parcours'
                        : 'CONTINUER CE PARCOURS',
                  ),
                ),
                const SizedBox(height: 24),
                for (final course in path.courses)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: CoursePanel(
                      course: course,
                      controller: controller,
                      onTap: () async {
                        final saved = await reportAction(
                          context,
                          () => controller.selectCourse(
                            course.id,
                            pathId: path.id,
                          ),
                        );
                        if (saved && context.mounted) {
                          Navigator.popUntil(context, (route) => route.isFirst);
                        }
                      },
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  'Projets de chaque spécialité',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                for (final course in path.courses)
                  ListTile(
                    key: Key('path-portfolio-${course.id}'),
                    leading: const Icon(Icons.folder_open),
                    title: Text('Projets ${course.name}'),
                    subtitle: Text(professionalPrograms[course.id]!.project),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => ProfessionalPortfolioScreen(
                          course: course,
                          controller: controller,
                        ),
                      ),
                    ),
                  ),
                const Text(
                  'Les activités terminées sont partagées avec le catalogue. '
                  'Les projets, leur exécution et leur revue servent à démontrer '
                  'l’autonomie ; le compteur de progression ne mesure pas la compétence professionnelle.',
                  style: TextStyle(color: muted),
                ),
              ],
            );
          },
        );
      },
    ),
  );
}
