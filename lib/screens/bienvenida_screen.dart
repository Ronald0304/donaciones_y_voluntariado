import 'package:flutter/material.dart';
import 'inicio_screen.dart';

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  static const Color azul = Color(0xFF102A43);
  static const Color celeste = Color(0xFFD8EAF5);
  static const Color textoSecundario = Color(0xFFB9CADA);

 
  @override
  Widget build(BuildContext context) {
     final List<String> integrantes = [
      'Juan Pablo Camacho Flores',
      'Ronald Paul Gutierrez Mamani',
      'Brayan Jamil Ticona Huaycho',
      'Noe Roger Paredes Quino',
      'Felipe Alessandro Limachi Colque',
      'Mariam Naylea Portillo Ariscurinaga',
    ];

    return Scaffold(
      backgroundColor: azul,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fond3.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              azul.withValues(alpha: 0.82),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 12),

                  // TITULO
                  Text(
                    'LOS CEO DE NVIDIA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),

                  SizedBox(height: 8),

                  // SUBTITULO
                  Text(
                    'Donaciones y Voluntariado',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textoSecundario,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  SizedBox(height: 5),

                  // LOGO
                  Image.asset(
                    'assets/images/logoceo.png',
                    height: 275,
                    width: 275,
                    fit: BoxFit.contain,
                  ),

                  SizedBox(height: 5),

                  // SECCION INTEGRANTES
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'INTEGRANTES',
                          style: TextStyle(
                            color: textoSecundario,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.4,
                          ),
                        ),

                        SizedBox(height: 12),

                        ...integrantes.asMap().entries.map((entry) {
                          final index = entry.key;
                          final nombre = entry.value;

                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 27,
                                  child: Text(
                                    '${index + 1}'.padLeft(2, '0'),
                                    style: TextStyle(
                                      color: textoSecundario,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),

                                SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    nombre,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  SizedBox(height: 25),

                  // BOTON INGRESAR
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => InicioScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF102A43),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: Text(
                        'INGRESAR',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}