import 'package:flutter/material.dart';

import '../widgets/hero_panel.dart';
import '../widgets/info_cards.dart';
import '../widgets/page_scaffold.dart';

class CampaignScreen extends StatelessWidget {
  const CampaignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageScaffold(
      title: 'Tu voto construye el manana',
      subtitle: 'Informate y participa en un proceso transparente.',
      children: <Widget>[
        HeroPanel(
          title: 'Tu voto construye el manana',
          subtitle: 'Participa con informacion clara y resultados verificables.',
          buttonText: 'Conoce mas',
        ),
        SizedBox(height: 16),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: <Widget>[
            QuickActionCard(
              title: 'Transparencia',
              subtitle: 'Acceso publico a datos',
              icon: Icons.visibility,
            ),
            QuickActionCard(
              title: 'Resultados',
              subtitle: 'Actualizacion por acta',
              icon: Icons.query_stats,
            ),
            QuickActionCard(
              title: 'Educacion civica',
              subtitle: 'Material para votantes',
              icon: Icons.menu_book,
            ),
          ],
        ),
        SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFDDE8FF),
              child: Icon(Icons.newspaper, color: Color(0xFF0A2A62)),
            ),
            title: Text('Sala de prensa'),
            subtitle: Text('Comunicados oficiales y cobertura electoral.'),
            trailing: FilledButton(onPressed: null, child: Text('Leer')),
          ),
        ),
      ],
    );
  }
}
