import 'package:flutter/material.dart';
import '../data/registro_data.dart';
import '../models/donacion.dart';

class DonacionScreen extends StatefulWidget {
  final String nombreCampana;

  const DonacionScreen({super.key, required this.nombreCampana});

  @override
  State<DonacionScreen> createState() => _DonacionScreenState();
}

class _DonacionScreenState extends State<DonacionScreen> {
  final formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();
  final celularController = TextEditingController();
  final cantidadController = TextEditingController();
  final descripcionController = TextEditingController();

  String? tipoDonacion;

  static const azul = Color(0xFF102A43);
  static const fondo = Color(0xFFF1F5F9);

  @override
  void dispose() {
    nombreController.dispose();
    celularController.dispose();
    cantidadController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  void registrarDonacion() {
    if (!formKey.currentState!.validate()) return;

    RegistroData.instancia.agregarDonacion(
      Donacion(
        nombre: nombreController.text.trim(),
        celular: celularController.text.trim(),
        campania: widget.nombreCampana,
        tipo: tipoDonacion!,
        cantidad: cantidadController.text.trim(),
        descripcion: descripcionController.text.trim(),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Donación registrada y añadida al historial.'),
        backgroundColor: Colors.green,
      ),
    );

    formKey.currentState!.reset();
    nombreController.clear();
    celularController.clear();
    cantidadController.clear();
    descripcionController.clear();

    setState(() {
      tipoDonacion = null;
    });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: Text('Realizar donación'),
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
                '¡Tu aporte hace la diferencia!',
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

              // SECCION DATOS DEL DONANTE
              Text(
                'Datos del donante',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: nombreController,
                decoration: decoracion('Nombre completo', Icons.person),
                validator: (v) => v == null || v.trim().length < 3
                    ? 'Ingrese un nombre válido'
                    : null,
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: celularController,
                keyboardType: TextInputType.phone,
                decoration: decoracion('Número de celular', Icons.phone),
                validator: (v) =>
                    v == null || !RegExp(r'^\d{8}$').hasMatch(v.trim())
                        ? 'Ingrese un celular de 8 dígitos'
                        : null,
              ),
              SizedBox(height: 22),

              // SECCION INFORMACION DE LA DONACION
              Text(
                'Información de la donación',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: tipoDonacion,
                decoration: decoracion('Tipo de donación', Icons.category),
                items: [
                  'Dinero',
                  'Alimentos',
                  'Ropa',
                  'Otros',
                ].map((t) {
                  return DropdownMenuItem(
                    value: t,
                    child: Text(t),
                  );
                }).toList(),
                onChanged: (v) {
                  setState(() {
                    tipoDonacion = v;
                  });
                },
                validator: (v) =>
                    v == null ? 'Seleccione el tipo de donación' : null,
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: cantidadController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: decoracion(
                  'Monto o cantidad donada',
                  Icons.volunteer_activism,
                ),
                validator: (v) {
                  final n = double.tryParse((v ?? '').trim());
                  return n == null || n <= 0
                      ? 'Ingrese una cantidad válida mayor a cero'
                      : null;
                },
              ),
              SizedBox(height: 14),
              TextFormField(
                controller: descripcionController,
                maxLines: 3,
                decoration: decoracion(
                  'Descripción / detalle del aporte',
                  Icons.description,
                ),
                validator: (v) => v == null || v.trim().length < 3
                    ? 'Describa brevemente su donación'
                    : null,
              ),
              SizedBox(height: 22),

              // SECCION PAGO MEDIANTE QR
              Text(
                'Pago mediante QR',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Si su donación es monetaria, puede usar el QR de referencia. El registro en esta app es demostrativo.',
              ),
              SizedBox(height: 12),
              Center(
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Image.asset(
                    'assets/images/qr.png',
                    height: 190,
                    width: 190,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 22),

              // BOTON REGISTRAR DONACION
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: registrarDonacion,
                  icon: Icon(Icons.favorite),
                  label: Text('Registrar donación'),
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