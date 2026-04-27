import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF0A2A62),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: const Wrap(
        spacing: 10,
        runSpacing: 10,
        alignment: WrapAlignment.spaceBetween,
        children: <Widget>[
          Text(
            'ONPE - Plataforma de Transparencia',
            style: TextStyle(color: Colors.white),
          ),
          Text(
            'Terminos | Privacidad | Contacto',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
