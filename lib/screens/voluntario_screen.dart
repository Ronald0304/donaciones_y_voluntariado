import 'package:flutter/material.dart';
import '../data/registro_data.dart';
import '../models/voluntario.dart';

class VoluntarioScreen extends StatefulWidget {
  final String nombreCampana;

  const VoluntarioScreen({super.key, required this.nombreCampana});

  @override
  State<VoluntarioScreen> createState() => _VoluntarioScreenState();
}

class _VoluntarioScreenState extends State<VoluntarioScreen> {
  final formKey = GlobalKey<FormState>();
  final nombre = TextEditingController();
  final edad = TextEditingController();
  final celular = TextEditingController();
  final correo = TextEditingController();
  final horas = TextEditingController();
  final comentario = TextEditingController();

  String? actividad;
  String? disponibilidad;

  static const azul = Color(0xFF102A43);
  static const fondo = Color(0xFFF1F5F9);

  @override
  void dispose() {
    nombre.dispose();
    edad.dispose();
    celular.dispose();
    correo.dispose();
    horas.dispose();
    comentario.dispose();
    super.dispose();
  }

  InputDecoration decoracion(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: azul, width: 2),
      ),
    );
  }

  void inscribir() {
    if (!formKey.currentState!.validate()) return;

    RegistroData.instancia.agregarVoluntario(
      Voluntario(
        nombre: nombre.text.trim(),
        celular: celular.text.trim(),
        correo: correo.text.trim(),
        campania: widget.nombreCampana,
        actividad: actividad!,
        disponibilidad: disponibilidad!,
        horas: int.parse(horas.text.trim()),
        comentario: comentario.text.trim(),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Voluntario inscrito y asignado a la campaña.'),
        backgroundColor: Colors.green,
      ),
    );

    formKey.currentState!.reset();
    nombre.clear();
    edad.clear();
    celular.clear();
    correo.clear();
    horas.clear();
    comentario.clear();

    setState(() {
      actividad = null;
      disponibilidad = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: Text('Inscripción de voluntarios'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Tu tiempo puede cambiar vidas!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 12),

              // CAMPAÑA SELECCIONADA
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Color(0xFFE2ECF5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.campaign, color: azul),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Campaña: ${widget.nombreCampana}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: azul,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 22),

              // SECCION DATOS PERSONALES
              Text(
                'Datos personales',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: nombre,
                decoration: decoracion('Nombre completo', Icons.person),
                validator: (v) => v == null || v.trim().length < 3
                    ? 'Ingrese un nombre válido'
                    : null,
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: edad,
                keyboardType: TextInputType.number,
                decoration: decoracion('Edad', Icons.cake),
                validator: (v) {
                  final n = int.tryParse((v ?? '').trim());
                  return n == null || n < 18 || n > 100
                      ? 'Edad válida: 18 a 100 años'
                      : null;
                },
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: celular,
                keyboardType: TextInputType.phone,
                decoration: decoracion('Número de celular', Icons.phone),
                validator: (v) =>
                    v == null || !RegExp(r'^\d{8}$').hasMatch(v.trim())
                        ? 'Ingrese un celular de 8 dígitos'
                        : null,
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: correo,
                keyboardType: TextInputType.emailAddress,
                decoration: decoracion('Correo electrónico', Icons.email),
                validator: (v) => v == null ||
                        !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim())
                    ? 'Ingrese un correo válido'
                    : null,
              ),
              SizedBox(height: 22),

              // SECCION INFORMACION DEL VOLUNTARIADO
              Text(
                'Información del voluntariado',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: actividad,
                decoration: decoracion(
                  'Actividad de interés',
                  Icons.volunteer_activism,
                ),
                items: [
                  'Distribución de donaciones',
                  'Organización',
                  'Atención a beneficiarios',
                  'Apoyo general',
                ].map((a) {
                  return DropdownMenuItem(
                    value: a,
                    child: Text(a),
                  );
                }).toList(),
                onChanged: (v) {
                  setState(() {
                    actividad = v;
                  });
                },
                validator: (v) =>
                    v == null ? 'Seleccione una actividad' : null,
              ),
              SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: disponibilidad,
                decoration: decoracion(
                  'Disponibilidad',
                  Icons.calendar_month,
                ),
                items: [
                  'Mañana',
                  'Tarde',
                  'Fines de semana',
                  'Tiempo completo',
                ].map((d) {
                  return DropdownMenuItem(
                    value: d,
                    child: Text(d),
                  );
                }).toList(),
                onChanged: (v) {
                  setState(() {
                    disponibilidad = v;
                  });
                },
                validator: (v) =>
                    v == null ? 'Seleccione disponibilidad' : null,
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: horas,
                keyboardType: TextInputType.number,
                decoration: decoracion(
                  'Horas disponibles (1 a 24)',
                  Icons.schedule,
                ),
                validator: (v) {
                  final n = int.tryParse((v ?? '').trim());
                  return n == null || n < 1 || n > 24
                      ? 'Ingrese entre 1 y 24 horas'
                      : null;
                },
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: comentario,
                maxLines: 3,
                decoration: decoracion(
                  'Experiencia o comentarios (opcional)',
                  Icons.notes,
                ),
              ),
              SizedBox(height: 22),

              // BOTON INSCRIBIR
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: inscribir,
                  icon: Icon(Icons.how_to_reg),
                  label: Text('Inscribirme como voluntario'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: azul,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}