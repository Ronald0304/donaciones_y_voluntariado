
import 'package:flutter/material.dart';

class BotonCampana extends StatelessWidget {
  final String texto;
  final IconData icono;
  final VoidCallback alPresionar;

  const BotonCampana({
    super.key,
    required this.texto,
    required this.icono,
    required this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: alPresionar,
      icon: Icon(icono, size: 18),
      label: Text(texto),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1C4261),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ),
      ),
    );
  }
}
