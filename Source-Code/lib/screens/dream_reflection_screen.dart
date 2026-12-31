import 'package:material_ui/material_ui.dart';

class DreamReflectionScreen extends StatefulWidget {
  const DreamReflectionScreen({super.key});

  @override
  State<DreamReflectionScreen> createState() => _DreamReflectionScreenState();
}

class _DreamReflectionScreenState extends State<DreamReflectionScreen> {
  final _noteController = TextEditingController();
  final List<String> _prompts = const [
    'What feeling lingered most after you woke up?',
    'Was there a place, person, or symbol that felt familiar?',
    'What message might this dream be gently highlighting for you?',
    'If you could step back into this dream, what would you change?',
  ];
  int _selectedPrompt = 0;
  final List<Map<String, String>> _savedReflections = [];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _saveReflection() {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _savedReflections.insert(0, {
        'prompt': _prompts[_selectedPrompt],
        'note': text,
      });
      _noteController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reflection saved'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text('Reflection', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Pause and explore the emotions and themes behind your dreams.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Card(
                color: scheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.spa_rounded, color: scheme.onPrimaryContainer),
                          const SizedBox(width: 8),
                          Text(
                            'Today\'s Prompt',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Next prompt',
                            icon: Icon(Icons.refresh_rounded, color: scheme.onPrimaryContainer),
                            onPressed: () => setState(
                              () => _selectedPrompt = (_selectedPrompt + 1) % _prompts.length,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _prompts[_selectedPrompt],
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Thoughts', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _noteController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Write freely about what stood out to you...',
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _saveReflection,
                          icon: const Icon(Icons.check_circle_outline_rounded),
                          label: const Text('Save Reflection'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_savedReflections.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text('Saved Reflections', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                ..._savedReflections.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['prompt']!, style: theme.textTheme.labelMedium),
                            const SizedBox(height: 6),
                            Text(item['note']!, style: theme.textTheme.bodyLarge),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
