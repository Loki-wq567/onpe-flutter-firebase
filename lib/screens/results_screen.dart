import 'package:flutter/material.dart';

import '../widgets/hero_panel.dart';
import '../widgets/page_scaffold.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Resultados en tiempo real',
      subtitle: 'Actualizacion continua por region y mesa.',
      children: <Widget>[
        const HeroPanel(
          title: 'Resultados en tiempo real',
          subtitle: 'Seguimiento oficial del conteo por actas procesadas.',
          buttonText: 'Ver actas',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Avance nacional', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color(0xFF0A2A62),
                  ),
                  child: const Center(
                    child: Icon(Icons.map, size: 70, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                const LinearProgressIndicator(value: 0.84, minHeight: 10),
                const SizedBox(height: 6),
                const Text('84% actas contabilizadas'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
