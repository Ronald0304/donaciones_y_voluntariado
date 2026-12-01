
import 'package:flutter/material.dart';

class MenuInferior extends StatelessWidget {
  final int indiceSeleccionado;
  final Function(int) alSeleccionar;

  const MenuInferior({
    super.key,
    required this.indiceSeleccionado,
    required this.alSeleccionar,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: indiceSeleccionado,
      onTap: alSeleccionar,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF102A43),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Bienvenida',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.info_outline),
          label: 'Ayuda',
        ),
      ],
    );
  }
}
