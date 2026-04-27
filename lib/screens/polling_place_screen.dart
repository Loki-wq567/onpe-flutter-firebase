import 'package:flutter/material.dart';

import '../widgets/hero_panel.dart';
import '../widgets/page_scaffold.dart';

class PollingPlaceScreen extends StatelessWidget {
  const PollingPlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Consulta tu local de votacion',
      subtitle: 'Encuentra direccion, mesa y horario.',
      children: <Widget>[
        const HeroPanel(
          title: 'Consulta tu local de votacion',
          subtitle: 'Ingresa tus datos y ubica tu centro electoral.',
          buttonText: 'Buscar',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                SizedBox(
                  width: 240,
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'DNI'),
                  ),
                ),
                SizedBox(
                  width: 280,
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Fecha de nacimiento'),
                  ),
                ),
                FilledButton(onPressed: () {}, child: const Text('Consultar')),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: <Color>[
                Color(0xFF0A2A62),
                Color(0xFF1D6DA8),
              ],
            ),
          ),
          child: const Center(
            child: Icon(Icons.location_searching, color: Colors.white, size: 70),
          ),
        ),
      ],
    );
  }
}
