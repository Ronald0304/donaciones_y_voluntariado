import 'package:flutter/material.dart';
import '../widgets/menu_inferior.dart';
import 'bienvenida_screen.dart';
import 'inicio_screen.dart';

class AyudaScreen extends StatelessWidget {
  const AyudaScreen({super.key});

  static const azul = Color(0xFF102A43);
  static const fondo = Color(0xFFF1F5F9);

  Widget pregunta(IconData icono, String titulo, String respuesta) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ExpansionTile(
        leading: Icon(icono, color: azul),
        title: Text(
          titulo,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: azul,
          ),
        ),
        iconColor: azul,
        collapsedIconColor: azul,
        childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              respuesta,
              style: TextStyle(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: Text('Ayuda'),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(18),
        children: [
          Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: azul,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.support_agent,
                  color: Colors.white,
                  size: 42,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¿Cómo podemos ayudarte?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Encuentra respuestas sobre donaciones y voluntariado.',
                        style: TextStyle(color: Color(0xFFD9E8F4)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // SECCION DONACIONES
          Text(
            'Donaciones',
            style: TextStyle(
              color: azul,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          pregunta(
            Icons.favorite,
            '¿Cómo registro una donación?',
            'En Campañas solidarias, selecciona la campaña que deseas apoyar y presiona Donar. Completa tus datos, tipo de aporte, cantidad y descripción. Luego presiona Registrar donación. El registro aparecerá en el Historial de esa campaña.',
          ),
          pregunta(
            Icons.category,
            '¿Qué tipos de donación puedo registrar?',
            'Puedes registrar dinero, alimentos, ropa u otros aportes. Describe el aporte para que quede claro qué entregaste. Esta aplicación registra la donación; no procesa pagos reales.',
          ),
          pregunta(
            Icons.qr_code,
            '¿Para qué sirve el código QR?',
            'El QR se muestra como referencia para el aporte monetario. En esta versión, el pago no se verifica automáticamente: el formulario registra la información ingresada como demostración.',
          ),
          pregunta(
            Icons.history,
            '¿Dónde veo mis donaciones?',
            'Abre Historial desde la tarjeta de la campaña correspondiente. En Donadores se muestran las personas, tipo y cantidad registrada para esa campaña.',
          ),

          SizedBox(height: 12),

          // SECCION VOLUNTARIADO
          Text(
            'Voluntariado',
            style: TextStyle(
              color: azul,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          pregunta(
            Icons.how_to_reg,
            '¿Cómo me inscribo como voluntario?',
            'Desde una campaña, presiona Voluntario. Completa tus datos personales, actividad de interés, disponibilidad y horas que puedes colaborar. Presiona Inscribirme para registrar tu inscripción.',
          ),
          pregunta(
            Icons.assignment_ind,
            '¿Cómo se asigna mi voluntariado?',
            'La inscripción se registra asociada a la campaña desde la que abriste el formulario. En esta versión, la asignación se realiza automáticamente a esa campaña y no a otra.',
          ),
          pregunta(
            Icons.event_available,
            '¿Qué actividades puedo elegir?',
            'Las opciones disponibles son distribución de donaciones, organización, atención a beneficiarios y apoyo general. Elige la actividad que más se ajuste a tu disponibilidad.',
          ),
          pregunta(
            Icons.groups,
            '¿Dónde puedo ver los voluntarios inscritos?',
            'Abre Historial desde la tarjeta de la campaña. La sección Voluntariados muestra los inscritos, la actividad, disponibilidad y horas declaradas, únicamente para esa campaña.',
          ),

          SizedBox(height: 18),

          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFE3ECF4),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Icon(Icons.lightbulb_outline, color: azul),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Consejo: verifica la campaña seleccionada antes de registrar una donación o inscripción.',
                    style: TextStyle(color: azul),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: MenuInferior(
        indiceSeleccionado: 2,
        alSeleccionar: (indice) {
          if (indice == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BienvenidaScreen()),
            );
          }
          if (indice == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => InicioScreen()),
            );
          }
        },
      ),
    );
  }
}