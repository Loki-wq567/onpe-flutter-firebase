import 'package:flutter/material.dart';

import '../widgets/hero_panel.dart';
import '../widgets/info_cards.dart';
import '../widgets/page_scaffold.dart';

class InstitutionScreen extends StatelessWidget {
  const InstitutionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageScaffold(
      title: 'Institucional y Transparencia',
      subtitle: 'Portal de informacion publica y control ciudadano.',
      children: <Widget>[
        HeroPanel(
          title: 'Institucional y Transparencia',
          subtitle: 'Funciones, normativa y documentos oficiales.',
          buttonText: 'Ver normativas',
        ),
        SizedBox(height: 16),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: <Widget>[
            MetricCard(title: 'Normas publicadas', value: '128'),
            MetricCard(title: 'Procesos activos', value: '07'),
            MetricCard(title: 'Solicitudes atendidas', value: '95%'),
          ],
        ),
        SizedBox(height: 16),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Nuestro liderazgo'),
                SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: <Widget>[
                    PersonCard(name: 'Juan Perez', role: 'Director nacional'),
                    PersonCard(name: 'Maria Rojas', role: 'Secretaria general'),
                    PersonCard(name: 'Carlos Diaz', role: 'Director de procesos'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
