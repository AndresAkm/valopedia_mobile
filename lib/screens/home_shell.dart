import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'agents_screen.dart';
import 'arsenal_screen.dart';
import 'home_screen.dart';
import 'maps_screen.dart';
import 'ranks_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _go(int index) {
    if (index == _index) return;
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(active: _index == 0, onNavigate: _go),
          const AgentsScreen(),
          const MapsScreen(),
          const ArsenalScreen(),
          const RanksScreen(),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.ink2,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _go,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Inicio',
            ),
            NavigationDestination(
              icon: Icon(Icons.groups_outlined),
              selectedIcon: Icon(Icons.groups_rounded),
              label: 'Agentes',
            ),
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map_rounded),
              label: 'Mapas',
            ),
            NavigationDestination(
              icon: Icon(Icons.gps_fixed),
              selectedIcon: Icon(Icons.gps_fixed_rounded),
              label: 'Arsenal',
            ),
            NavigationDestination(
              icon: Icon(Icons.military_tech_outlined),
              selectedIcon: Icon(Icons.military_tech_rounded),
              label: 'Rangos',
            ),
          ],
        ),
      ),
    );
  }
}
