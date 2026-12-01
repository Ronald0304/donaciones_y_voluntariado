import 'package:flutter/material.dart';
import 'package:grupo16_app_donaciones_y_voluntariado/widgets/tarjeta_campania.dart';
import '../widgets/menu_inferior.dart';
import 'ayuda_screen.dart';
import 'bienvenida_screen.dart';
import 'donacion_screen.dart';
import 'voluntario_screen.dart';
import 'historial_screen.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: Color(0xFF102A43),
        foregroundColor: Colors.white,
        title: Text('Donaciones y Voluntariado'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡Bienvenido!',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF102A43),
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Tu ayuda puede cambiar muchas vidas.',
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 25),

            Text(
              'Campañas solidarias',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF102A43),
              ),
            ),

            SizedBox(height: 15),

            TarjetaCampana(
              titulo: 'Ayuda a familias',
              descripcion:
                  'Apoya a familias que necesitan alimentos, ropa y artículos de primera necesidad.',
              imagen: 'assets/images/campanias/familias.jpg',
              alDonar: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DonacionScreen(
                      nombreCampana: 'Ayuda a familias',
                    ),
                  ),
                );
              },
              alSerVoluntario: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VoluntarioScreen(
                      nombreCampana: 'Ayuda a familias',
                    ),
                  ),
                );
              },
              alVerHistorial: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HistorialScreen(
                      nombreCampana: 'Ayuda a familias',
                    ),
                  ),
                );
              },
            ),

            TarjetaCampana(
              titulo: 'Ayuda a animales',
              descripcion:
                  'Colabora con refugios y animales que necesitan alimento, atención y protección.',
              imagen: 'assets/images/campanias/animales.jpg',
              alDonar: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DonacionScreen(
                      nombreCampana: 'Ayuda a los animales',
                    ),
                  ),
                );
              },
              alSerVoluntario: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VoluntarioScreen(
                      nombreCampana: 'Ayuda a los animales',
                    ),
                  ),
                );
              },
              alVerHistorial: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HistorialScreen(
                      nombreCampana: 'Ayuda a los animales',
                    ),
                  ),
                );
              },
            ),

            TarjetaCampana(
              titulo: 'Ayuda de alimentos',
              descripcion:
                  'Contribuye con alimentos para personas y comunidades que lo necesitan.',
              imagen: 'assets/images/campanias/alimentos.jpg',
              alDonar: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DonacionScreen(
                      nombreCampana: 'Ayuda de alimentos',
                    ),
                  ),
                );
              },
              alSerVoluntario: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VoluntarioScreen(
                      nombreCampana: 'Ayuda de alimentos',
                    ),
                  ),
                );
              },
              alVerHistorial: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HistorialScreen(
                      nombreCampana: 'Ayuda de alimentos',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: MenuInferior(
        indiceSeleccionado: 1,
        alSeleccionar: (indice) {
          if (indice == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BienvenidaScreen(),
              ),
            );
          }

          if (indice == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AyudaScreen(),
              ),
            );
          }
        },
      ),
    );
  }
}