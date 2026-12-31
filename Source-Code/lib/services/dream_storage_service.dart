import 'package:shared_preferences/shared_preferences.dart';

import '../models/dream_entry.dart';

class DreamStorageService {
  static const _storagePrefix = 'dream_dairy_entries_v1_';

  String _keyForUser(String ownerKey) => '$_storagePrefix$ownerKey';

  Future<List<DreamEntry>> loadEntries({String ownerKey = 'guest'}) async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_keyForUser(ownerKey));
    if (rawList == null || rawList.isEmpty) {
      return ownerKey == 'guest' ? _sampleEntries() : [];
    }
    return rawList.map(DreamEntry.fromJson).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> saveEntries(List<DreamEntry> entries, {String ownerKey = 'guest'}) async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = entries.map((e) => e.toJson()).toList();
    await prefs.setStringList(_keyForUser(ownerKey), rawList);
  }

  List<DreamEntry> _sampleEntries() {
    final now = DateTime.now();
    return [
      DreamEntry(
        id: 'sample-1',
        title: 'Lavender Cloud Garden',
        description:
            'Walked along a quiet stone path surrounded by glowing lavender bushes under a soft cream sky.',
        mood: 'Calm',
        createdAt: now.subtract(const Duration(hours: 6)),
        isLucid: true,
      ),
      DreamEntry(
        id: 'sample-2',
        title: 'Library in the Stars',
        description:
            'Discovered a floating library where books whispered melodies when opened near the window.',
        mood: 'Wonder',
        createdAt: now.subtract(const Duration(days: 1, hours: 4)),
      ),
    ];
  }
}
