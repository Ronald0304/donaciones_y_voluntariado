
import 'package:flutter/material.dart';
import 'package:grupo16_app_donaciones_y_voluntariado/widgets/boton_campania.dart';

class TarjetaCampana extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final String imagen;
  final VoidCallback alDonar;
  final VoidCallback alSerVoluntario;
  final VoidCallback alVerHistorial;

  const TarjetaCampana({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.imagen,
    required this.alDonar,
    required this.alSerVoluntario,
    required this.alVerHistorial,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            imagen,
            width: double.infinity,
            height: 160,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(descripcion),

                const SizedBox(height: 16),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    BotonCampana(
                      texto: 'Donar',
                      icono: Icons.favorite,
                      alPresionar: alDonar,
                    ),
                    BotonCampana(
                      texto: 'Voluntario',
                      icono: Icons.volunteer_activism,
                      alPresionar: alSerVoluntario,
                    ),
                    BotonCampana(
                      texto: 'Historial',
                      icono: Icons.history,
                      alPresionar: alVerHistorial,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
