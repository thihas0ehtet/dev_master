import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_strings.dart';
import '../models/concept_item.dart';
import '../theme/app_theme.dart';
import '../viewmodels/home_viewmodel.dart';
import '../viewmodels/settings_viewmodel.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(homeViewModelProvider);
    final settings = ref.watch(settingsProvider);
    final strings = AppStrings(settings.language);
    final grouped = <String, List<ConceptItem>>{};
    for (final concept in vm.concepts) {
      grouped.putIfAbsent(concept.category, () => []).add(concept);
    }
    final entries = grouped.entries.toList();
    final colorScheme = Theme.of(context).colorScheme;
    final cardStart =
        Color.lerp(colorScheme.surface, colorScheme.primary, 0.06) ??
            colorScheme.surface;
    final cardEnd =
        Color.lerp(colorScheme.surface, colorScheme.primary, 0.14) ??
            colorScheme.surface;

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primary, AppTheme.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.appTitle,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    strings.drawerBrowse,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
            for (final entry in entries)
              ExpansionTile(
                title: Text(
                  entry.key,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                children: [
                  for (final concept in entry.value)
                    ListTile(
                      title: Text(concept.title),
                      subtitle: Text(concept.subtitle),
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(concept.route);
                      },
                    ),
                ],
              ),
            const Divider(height: 1),
            ExpansionTile(
              title: Text(
                strings.settings,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              children: [
                ListTile(
                  title: Text(strings.languageLabel),
                ),
                RadioListTile<AppLanguage>(
                  title: Text(strings.english),
                  value: AppLanguage.english,
                  groupValue: settings.language,
                  onChanged: (value) {
                    if (value == null) return;
                    ref.read(settingsProvider.notifier).setLanguage(value);
                  },
                ),
                RadioListTile<AppLanguage>(
                  title: Text(strings.myanmar),
                  value: AppLanguage.myanmar,
                  groupValue: settings.language,
                  onChanged: (value) {
                    if (value == null) return;
                    ref.read(settingsProvider.notifier).setLanguage(value);
                  },
                ),
                SwitchListTile(
                  title: Text(strings.darkMode),
                  value: settings.isDarkMode,
                  onChanged: (value) {
                    ref.read(settingsProvider.notifier).setDarkMode(value);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  title: Text(strings.programmingLanguage),
                ),
                RadioListTile<ProgrammingLanguage>(
                  title: Text(strings.flutter),
                  value: ProgrammingLanguage.flutter,
                  groupValue: settings.codeLanguage,
                  onChanged: (value) {
                    if (value == null) return;
                    ref.read(settingsProvider.notifier).setCodeLanguage(value);
                  },
                ),
                RadioListTile<ProgrammingLanguage>(
                  title: Text(strings.swift),
                  value: ProgrammingLanguage.swift,
                  groupValue: settings.codeLanguage,
                  onChanged: (value) {
                    if (value == null) return;
                    ref.read(settingsProvider.notifier).setCodeLanguage(value);
                  },
                ),
                RadioListTile<ProgrammingLanguage>(
                  title: Text(strings.kotlin),
                  value: ProgrammingLanguage.kotlin,
                  groupValue: settings.codeLanguage,
                  onChanged: (value) {
                    if (value == null) return;
                    ref.read(settingsProvider.notifier).setCodeLanguage(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final contentWidth = width > 1200 ? 1200.0 : width;
          final sidePadding =
              width > contentWidth ? (width - contentWidth) / 2 : 0.0;

          return DefaultTabController(
            length: entries.length,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                      16 + sidePadding, 16, 16 + sidePadding, 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.primary, AppTheme.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.headerTitle,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          strings.headerSubtitle,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12 + sidePadding),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TabBar(
                      isScrollable: true,
                      labelColor: Colors.white,
                      unselectedLabelColor: colorScheme.onSurface,
                      tabs: [
                        for (final entry in entries)
                          Tab(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                entry.key,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    children: [
                      for (final entry in entries)
                        LayoutBuilder(
                          builder: (context, gridConstraints) {
                            final gridWidth =
                                gridConstraints.maxWidth - (sidePadding * 2);
                            final columns = gridWidth >= 1100
                                ? 4
                                : gridWidth >= 900
                                    ? 3
                                    : 2;
                            return GridView.count(
                              padding: EdgeInsets.fromLTRB(
                                  16 + sidePadding, 0, 16 + sidePadding, 16),
                              crossAxisCount: columns,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              children: [
                                for (final concept in entry.value)
                                  InkWell(
                                    onTap: () => context.push(concept.route),
                                    borderRadius: BorderRadius.circular(16),
                                    child: Ink(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            cardStart,
                                            cardEnd,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: colorScheme.primary
                                              .withOpacity(0.18),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.05),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: colorScheme.primary
                                                    .withOpacity(0.14),
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                entry.key,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme.primary,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              concept.title,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color:
                                                        colorScheme.onSurface,
                                                  ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              concept.subtitle,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: colorScheme.onSurface
                                                        .withOpacity(0.8),
                                                  ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
