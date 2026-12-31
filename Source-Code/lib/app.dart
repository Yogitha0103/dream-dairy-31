import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/dream_entry.dart';
import 'models/user_account.dart';
import 'screens/auth_screen.dart';
import 'screens/dream_entries_screen.dart';
import 'screens/dream_home_screen.dart';
import 'screens/dream_insights_screen.dart';
import 'screens/dream_log_screen.dart';
import 'screens/dream_profile_screen.dart';
import 'screens/dream_reflection_screen.dart';
import 'screens/onboarding_screen.dart';
import 'services/auth_service.dart';
import 'services/dream_storage_service.dart';
import 'theme/app_theme.dart';

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const _navItems = <_NavItem>[
  _NavItem(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
  _NavItem(label: 'My Dreams', icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book_rounded),
  _NavItem(label: 'Record Dream', icon: Icons.edit_note_outlined, selectedIcon: Icons.edit_note_rounded),
  _NavItem(label: 'Insights', icon: Icons.insights_outlined, selectedIcon: Icons.insights_rounded),
  _NavItem(label: 'Reflection', icon: Icons.spa_outlined, selectedIcon: Icons.spa_rounded),
  _NavItem(label: 'Profile', icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded),
];

class DreamDairyApp extends StatefulWidget {
  const DreamDairyApp({super.key});

  @override
  State<DreamDairyApp> createState() => _DreamDairyAppState();
}

class _DreamDairyAppState extends State<DreamDairyApp> {
  static const _onboardingKey = 'dream_dairy_onboarding_done_v1';
  final AuthService _auth = AuthService();
  final DreamStorageService _storage = DreamStorageService();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  List<DreamEntry> _entries = [];
  bool _showOnboarding = false;
  UserAccount? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadInitialState();
  }

  Future<void> _loadInitialState() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool(_onboardingKey) ?? false;
    final session = await _auth.loadSession();
    final loaded = session != null
        ? await _storage.loadEntries(ownerKey: session.storageKey)
        : <DreamEntry>[];
    if (!mounted) return;
    setState(() {
      _showOnboarding = !onboardingDone;
      _currentUser = session;
      _entries = loaded;
    });
  }

  Future<void> _completeOnboarding() async {
    setState(() => _showOnboarding = false);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  Future<void> _handleAuthenticated(UserAccount account) async {
    final loaded = await _storage.loadEntries(ownerKey: account.storageKey);
    if (!mounted) return;
    setState(() {
      _currentUser = account;
      _entries = loaded;
      _selectedIndex = 0;
    });
  }

  Future<void> _handleLogout() async {
    await _auth.logout();
    if (!mounted) return;
    setState(() {
      _currentUser = null;
      _entries = [];
      _selectedIndex = 0;
    });
  }

  Future<void> _addDream(DreamEntry entry) async {
    final ownerKey = _currentUser?.storageKey ?? 'guest';
    final updated = [entry, ..._entries];
    setState(() {
      _entries = updated;
      _selectedIndex = 1; // Jump to My Dreams after saving
    });
    await _storage.saveEntries(updated, ownerKey: ownerKey);
  }

  Future<void> _deleteDream(String id) async {
    final ownerKey = _currentUser?.storageKey ?? 'guest';
    final updated = _entries.where((e) => e.id != id).toList();
    setState(() => _entries = updated);
    await _storage.saveEntries(updated, ownerKey: ownerKey);
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _selectIndex(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _themeMode == ThemeMode.dark;
    final lucidCount = _entries.where((e) => e.isLucid).length;

    final destinations = <Widget>[
      DreamHomeScreen(
        entries: _entries,
        onAddDream: () => _selectIndex(2),
        onViewJournal: () => _selectIndex(1),
      ),
      DreamEntriesScreen(entries: _entries, onDeleteDream: _deleteDream),
      DreamLogScreen(onSaveDream: _addDream),
      DreamInsightsScreen(entries: _entries),
      const DreamReflectionScreen(),
      DreamProfileScreen(
        user: _currentUser ?? UserAccount.guest,
        totalDreams: _entries.length,
        lucidDreams: lucidCount,
        isDarkMode: isDark,
        onToggleTheme: _toggleTheme,
        onLogout: _handleLogout,
      ),
    ];

    return MaterialApp(
      title: 'Dream Dairy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showOnboarding
          ? OnboardingScreen(onComplete: _completeOnboarding)
          : _currentUser == null
              ? AuthScreen(onAuthenticated: _handleAuthenticated)
              : LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 800;
          final isExtended = constraints.maxWidth >= 1100;

          return Scaffold(
            key: _scaffoldKey,
            appBar: AppBar(
              title: Text(
                _selectedIndex == 0 ? 'Dream Dairy' : _navItems[_selectedIndex].label,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              actions: [
                IconButton(
                  tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
                  icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                  onPressed: _toggleTheme,
                ),
                const SizedBox(width: 8),
              ],
            ),
            drawer: isDesktop
                ? null
                : NavigationDrawer(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) {
                      Navigator.of(context).pop();
                      _selectIndex(index);
                    },
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(28, 20, 16, 12),
                        child: Text(
                          'Dream Dairy',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                      ..._navItems.map(
                        (item) => NavigationDrawerDestination(
                          icon: Icon(item.icon),
                          selectedIcon: Icon(item.selectedIcon),
                          label: Text(item.label),
                        ),
                      ),
                    ],
                  ),
            body: Row(
              children: [
                if (isDesktop)
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    extended: isExtended,
                    onDestinationSelected: _selectIndex,
                    labelType: isExtended ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                    destinations: _navItems
                        .map(
                          (item) => NavigationRailDestination(
                            icon: Icon(item.icon),
                            selectedIcon: Icon(item.selectedIcon),
                            label: Text(item.label),
                          ),
                        )
                        .toList(),
                  ),
                Expanded(
                  child: IndexedStack(index: _selectedIndex, children: destinations),
                ),
              ],
            ),
            bottomNavigationBar: isDesktop
                ? null
                : NavigationBar(
                    selectedIndex: _selectedIndex < 4 ? _selectedIndex : 4,
                    onDestinationSelected: (index) {
                      if (index == 4) {
                        _scaffoldKey.currentState?.openDrawer();
                      } else {
                        _selectIndex(index);
                      }
                    },
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home_rounded),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.menu_book_outlined),
                        selectedIcon: Icon(Icons.menu_book_rounded),
                        label: 'My Dreams',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.edit_note_outlined),
                        selectedIcon: Icon(Icons.edit_note_rounded),
                        label: 'Record',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.insights_outlined),
                        selectedIcon: Icon(Icons.insights_rounded),
                        label: 'Insights',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.more_horiz_rounded),
                        selectedIcon: Icon(Icons.more_horiz_rounded),
                        label: 'More',
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
