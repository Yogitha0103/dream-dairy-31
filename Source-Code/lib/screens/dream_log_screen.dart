import 'package:material_ui/material_ui.dart';

import '../models/dream_entry.dart';

class DreamLogScreen extends StatefulWidget {
  const DreamLogScreen({
    super.key,
    required this.onSaveDream,
  });

  final ValueChanged<DreamEntry> onSaveDream;

  @override
  State<DreamLogScreen> createState() => _DreamLogScreenState();
}

class _DreamLogScreenState extends State<DreamLogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedMood = kDreamMoods.first;
  bool _isLucid = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final entry = DreamEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      mood: _selectedMood,
      createdAt: DateTime.now(),
      isLucid: _isLucid,
    );

    widget.onSaveDream(entry);
    _titleController.clear();
    _descriptionController.clear();
    setState(() {
      _selectedMood = kDreamMoods.first;
      _isLucid = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dream saved to your journal'),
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
              Text('Log a Dream', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Write down the details while they are fresh in your mind.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Title', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _titleController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            hintText: 'e.g., Lavender Cloud Garden',
                            prefixIcon: Icon(Icons.title_rounded),
                          ),
                          validator: (value) => (value == null || value.trim().isEmpty)
                              ? 'Please enter a dream title'
                              : null,
                        ),
                        const SizedBox(height: 18),
                        Text('What happened?', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 5,
                          decoration: const InputDecoration(
                            hintText: 'Describe places, feelings, and details you remember...',
                            alignLabelWithHint: true,
                          ),
                          validator: (value) => (value == null || value.trim().isEmpty)
                              ? 'Please describe your dream'
                              : null,
                        ),
                        const SizedBox(height: 18),
                        Text('Mood', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: kDreamMoods.map((mood) {
                            final selected = _selectedMood == mood;
                            return ChoiceChip(
                              label: Text(mood),
                              selected: selected,
                              onSelected: (_) => setState(() => _selectedMood = mood),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 18),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: _isLucid,
                          onChanged: (val) => setState(() => _isLucid = val),
                          title: Text('Lucid Dream', style: theme.textTheme.titleMedium),
                          subtitle: Text(
                            'I knew I was dreaming while it happened',
                            style: theme.textTheme.bodyMedium,
                          ),
                          secondary: Icon(Icons.auto_awesome_rounded, color: scheme.primary),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _submit,
                            icon: const Icon(Icons.save_rounded),
                            label: const Text('Save Dream'),
                          ),
                        ),
                      ],
                    ),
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
