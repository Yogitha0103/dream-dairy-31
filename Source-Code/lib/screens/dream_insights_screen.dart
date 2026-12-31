import 'package:material_ui/material_ui.dart';

import '../models/dream_entry.dart';

class DreamInsightsScreen extends StatelessWidget {
  const DreamInsightsScreen({
    super.key,
    required this.entries,
  });

  final List<DreamEntry> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final total = entries.length;
    final lucidCount = entries.where((e) => e.isLucid).length;

    final moodCounts = <String, int>{};
    for (final entry in entries) {
      moodCounts[entry.mood] = (moodCounts[entry.mood] ?? 0) + 1;
    }

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text('Dream Insights', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'A gentle look at your moods and lucid dreaming patterns.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Card(
                      color: scheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.menu_book_rounded, color: scheme.onPrimaryContainer),
                            const SizedBox(height: 12),
                            Text(
                              '$total',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                            Text(
                              'Total entries',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      color: scheme.secondaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.auto_awesome_rounded, color: scheme.onSecondaryContainer),
                            const SizedBox(height: 12),
                            Text(
                              '$lucidCount',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: scheme.onSecondaryContainer,
                              ),
                            ),
                            Text(
                              'Lucid dreams',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSecondaryContainer.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mood Breakdown', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 14),
                      if (total == 0)
                        Text('Log a few dreams to see your mood patterns.', style: theme.textTheme.bodyMedium)
                      else
                        ...kDreamMoods.map((mood) {
                          final count = moodCounts[mood] ?? 0;
                          final ratio = total == 0 ? 0.0 : count / total;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(mood, style: theme.textTheme.titleMedium),
                                    const Spacer(),
                                    Text('$count', style: theme.textTheme.labelMedium),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value: ratio,
                                    minHeight: 8,
                                    backgroundColor: scheme.secondaryContainer,
                                    valueColor: AlwaysStoppedAnimation<Color>(scheme.primary),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: scheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(Icons.lightbulb_outline_rounded, color: scheme.primary),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Recall Tip', style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Keep your journal close to your bed and write even a single image or feeling right after waking up.',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
