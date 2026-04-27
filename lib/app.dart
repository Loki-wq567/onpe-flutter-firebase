import 'package:flutter/material.dart';

import 'models/nav_item.dart';
import 'screens/campaign_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/institution_screen.dart';
import 'screens/polling_place_screen.dart';
import 'screens/results_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

class OnpeFlutterApp extends StatelessWidget {
  const OnpeFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ONPE Flutter',
      theme: AppTheme.lightTheme,
      home: const AppShell(
        navItems: <NavItem>[
          NavItem(label: 'Institucional', icon: Icons.account_balance),
          NavItem(label: 'Dashboard', icon: Icons.dashboard_customize),
          NavItem(label: 'Resultados', icon: Icons.assessment),
          NavItem(label: 'Local de votacion', icon: Icons.place),
          NavItem(label: 'Tu voto', icon: Icons.how_to_vote),
        ],
        pages: <Widget>[
          InstitutionScreen(),
          DashboardScreen(),
          ResultsScreen(),
          PollingPlaceScreen(),
          CampaignScreen(),
        ],
      ),
    );
  }
}
