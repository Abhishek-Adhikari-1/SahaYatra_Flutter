import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/screens/parent/alerts/parent_alerts_screen.dart';
import 'package:sahayatra/screens/parent/home/parent_home_screen.dart';
import 'package:sahayatra/screens/parent/profile/parent_profile_screen.dart';
import 'package:sahayatra/screens/parent/track/parent_track_screen.dart';

const List<
  ({
    IconData icon,
    String label,
    StatelessWidget screen,
    IconData selectedIcon,
  })
>
_tabs = [
  (
    label: ParentHomeScreen.label,
    icon: ParentHomeScreen.icon,
    selectedIcon: ParentHomeScreen.selectedIcon,
    screen: ParentHomeScreen(),
  ),
  (
    label: ParentTrackScreen.label,
    icon: ParentTrackScreen.icon,
    selectedIcon: ParentTrackScreen.selectedIcon,
    screen: ParentTrackScreen(),
  ),
  (
    label: ParentAlertsScreen.label,
    icon: ParentAlertsScreen.icon,
    selectedIcon: ParentAlertsScreen.selectedIcon,
    screen: ParentAlertsScreen(),
  ),
  (
    label: ParentProfileScreen.label,
    icon: ParentProfileScreen.icon,
    selectedIcon: ParentProfileScreen.selectedIcon,
    screen: ParentProfileScreen(),
  ),
];

class ParentShell extends StatefulWidget {
  const ParentShell({super.key});

  @override
  State<ParentShell> createState() => _ParentShellState();
}

class _ParentShellState extends State<ParentShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          for (final tab in _tabs) tab.screen,
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}
