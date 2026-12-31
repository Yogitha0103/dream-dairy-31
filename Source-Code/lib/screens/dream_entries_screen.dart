import 'package:material_ui/material_ui.dart';

import '../models/dream_entry.dart';

class DreamEntriesScreen extends StatefulWidget {
  const DreamEntriesScreen({
    super.key,
    required this.entries,
    required this.onDeleteDream,
  });

  final List<DreamEntry> entries;
  final ValueChanged<String> onDeleteDream;

  @override
  State<DreamEntriesScreen> createState() => _DreamEntriesScreenState();
}

class _DreamEntriesScreenState extends State<DreamEntriesScreen> {
  String _query = '';
  String? _moodFilter;

  String _formatDate(DateTime dt) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final filtered = widget.entries.where((entry) {
      final matchesMood = _moodFilter == null || entry.mood == _moodFilter;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          entry.title.toLowerCase().contains(q) ||
          entry.description.toLowerCase().contains(q);
      return matchesMood && matchesQuery;
    }).toList();

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text('Dream Journal', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Browse, search, and reflect on your saved dreams.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search dreams...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _moodFilter == null,
                        onSelected: (_) => setState(() => _moodFilter = null),
                      ),
                    ),
                    ...kDreamMoods.map((mood) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(mood),
                            selected: _moodFilter == mood,
                            onSelected: (_) => setState(
                              () => _moodFilter = _moodFilter == mood ? null : mood,
                            ),
                          ),
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (filtered.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.menu_book_outlined, size: 40, color: scheme.primary),
                        const SizedBox(height: 10),
                        Text('No matching dreams', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Try clearing your search or selecting another mood.',
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...filtered.map((dream) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    dream.isLucid ? Icons.auto_awesome_rounded : Icons.nights_stay_rounded,
                                    color: scheme.primary,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(dream.title, style: theme.textTheme.titleMedium),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete dream',
                                    icon: Icon(Icons.delete_outline_rounded, color: scheme.outline),
                                    onPressed: () => widget.onDeleteDream(dream.id),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _formatDate(dream.createdAt),
                                style: theme.textTheme.labelMedium,
                              ),
                              const SizedBox(height: 10),
                              Text(dream.description, style: theme.textTheme.bodyLarge),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                children: [
                                  Chip(
                                    label: Text(dream.mood),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  if (dream.isLucid)
                                    const Chip(
                                      label: Text('Lucid'),
                                      avatar: Icon(Icons.auto_awesome_rounded, size: 16),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
