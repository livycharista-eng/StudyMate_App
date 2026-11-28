
import 'package:material_ui/material_ui.dart';

import 'package:studymate/core/theme/app_spacing.dart';
import 'package:studymate/features/home/home_screen.dart';
import 'package:studymate/features/profile/profile_screen.dart';
import 'package:studymate/features/schedule/schedule_screen.dart';
import 'package:studymate/features/tasks/tasks_screen.dart';
import 'package:studymate/features/timer/timer_screen.dart';

class _Section {
  const _Section({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.page,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget page;
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  int _index = 0;

  late final AnimationController _pageController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
      value: 1,
    );

    final curvedAnimation = CurvedAnimation(
      parent: _pageController,
      curve: Curves.easeOutCubic,
    );

    _fadeAnimation = curvedAnimation;

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.025),
      end: Offset.zero,
    ).animate(curvedAnimation);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _select(int index) {
    if (index == _index) return;

    setState(() {
      _index = index;
    });

    _pageController.forward(from: 0);
  }

  late final List<_Section> _sections = [
    _Section(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      page: HomeScreen(
        onTasksTap: () => _select(2),
      ),
    ),
    _Section(
      label: 'Schedule',
      icon: Icons.calendar_month_outlined,
      selectedIcon: Icons.calendar_month,
      page: const ScheduleScreen(),
    ),
    _Section(
      label: 'Tasks',
      icon: Icons.checklist,
      selectedIcon: Icons.checklist,
      page: const TasksScreen(),
    ),
    _Section(
      label: 'Timer',
      icon: Icons.timer_outlined,
      selectedIcon: Icons.timer,
      page: const TimerScreen(),
    ),
    _Section(
      label: 'Profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      page: const ProfileScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final useRail = width >= AppSpacing.expandedBreakpoint;

    return Scaffold(
      appBar: AppBar(
        title: const Text('StudyMate'),
      ),
      body: Row(
        children: [
          if (useRail)
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: _select,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final section in _sections)
                  NavigationRailDestination(
                    icon: Icon(section.icon),
                    selectedIcon: Icon(section.selectedIcon),
                    label: Text(section.label),
                  ),
              ],
            ),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: IndexedStack(
                  index: _index,
                  children: [
                    for (final section in _sections)
                      section.page,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: useRail
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _select,
              destinations: [
                for (final section in _sections)
                  NavigationDestination(
                    icon: Icon(section.icon),
                    selectedIcon: Icon(section.selectedIcon),
                    label: section.label,
                  ),
              ],
            ),
    );
  }
}
