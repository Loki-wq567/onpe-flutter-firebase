import 'package:flutter/material.dart';

import '../widgets/hero_panel.dart';
import '../widgets/info_cards.dart';
import '../widgets/page_scaffold.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageScaffold(
      title: 'Bienvenido, Carlos Riva',
      subtitle: 'Panel de gestion y seguimiento electoral.',
      children: <Widget>[
        HeroPanel(
          title: 'Panel de control electoral',
          subtitle: 'Accesos rapidos, indicadores y estado de procesos.',
          buttonText: 'Crear reporte',
        ),
        SizedBox(height: 16),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: <Widget>[
            QuickActionCard(
              title: 'Pendientes',
              subtitle: '12 tareas',
              icon: Icons.pending_actions,
            ),
            QuickActionCard(
              title: 'Auditorias',
              subtitle: '03 en curso',
              icon: Icons.fact_check,
            ),
            QuickActionCard(
              title: 'Incidentes',
              subtitle: '1 critico',
              icon: Icons.report_problem,
            ),
          ],
        ),
        SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Icon(Icons.calendar_month, color: Color(0xFF0A2A62)),
            title: Text('Proximo hito'),
            subtitle: Text('Publicacion de padron final - 18 de abril'),
            trailing: FilledButton(onPressed: null, child: Text('Abrir')),
          ),
        ),
      ],
    );
  }
}
