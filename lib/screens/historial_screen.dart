import 'package:flutter/material.dart';
import '../data/registro_data.dart';

class HistorialScreen extends StatefulWidget {
  final String? nombreCampana;

  const HistorialScreen({super.key, this.nombreCampana});

  @override
  State<HistorialScreen> createState() => _HistorialScreenState();
}

class _HistorialScreenState extends State<HistorialScreen> {
  static const azul = Color(0xFF102A43);
  static const fondo = Color(0xFFF1F5F9);

  @override
  Widget build(BuildContext context) {
    final todosD = RegistroData.instancia.donaciones
        .where((d) =>
            widget.nombreCampana == null || d.campania == widget.nombreCampana)
        .toList();

    final todosV = RegistroData.instancia.voluntarios
        .where((v) =>
            widget.nombreCampana == null || v.campania == widget.nombreCampana)
        .toList();

    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: Text(
          widget.nombreCampana == null
              ? 'Historial'
              : '${widget.nombreCampana} - Historial',
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(18),
        children: [
          Text(
            'Tus registros',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: azul,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Consulta las donaciones y voluntarios que se registraron desde esta aplicación.',
          ),
          SizedBox(height: 22),

          // SECCION DONACIONES
          Row(
            children: [
              Icon(Icons.favorite, color: azul),
              SizedBox(width: 8),
              Text(
                'Donadores',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              Spacer(),
              Text(
                '${todosD.length}',
                style: TextStyle(
                  color: azul,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          if (todosD.isEmpty)
            _vacio(
              Icons.volunteer_activism_outlined,
              'No hay donaciones registradas para esta campaña.',
            )
          else
            ...todosD.map((d) {
              return Card(
                color: Colors.white,
                margin: EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(0xFFE5EEF5),
                    child: Icon(Icons.person, color: azul),
                  ),
                  title: Text(
                    d.nombre,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${d.campania}\n${d.tipo}: ${d.cantidad}  •  ${d.descripcion}\nCelular: ${d.celular}',
                  ),
                  isThreeLine: true,
                  trailing: Icon(Icons.favorite, color: azul),
                ),
              );
            }),

          SizedBox(height: 22),

          // SECCION VOLUNTARIOS
          Row(
            children: [
              Icon(Icons.groups, color: azul),
              SizedBox(width: 8),
              Text(
                'Voluntariados',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: azul,
                ),
              ),
              Spacer(),
              Text(
                '${todosV.length}',
                style: TextStyle(
                  color: azul,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          if (todosV.isEmpty)
            _vacio(
              Icons.people_outline,
              'No hay voluntarios inscritos para esta campaña.',
            )
          else
            ...todosV.map((v) {
              return Card(
                color: Colors.white,
                margin: EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(0xFFE5EEF5),
                    child: Icon(Icons.person_outline, color: azul),
                  ),
                  title: Text(
                    v.nombre,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${v.campania}\n${v.actividad} • ${v.disponibilidad} • ${v.horas} h\n${v.celular} • ${v.correo}',
                  ),
                  isThreeLine: true,
                  trailing: Icon(Icons.volunteer_activism, color: azul),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _vacio(IconData icono, String mensaje) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22),
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icono, size: 42, color: Colors.grey),
          SizedBox(height: 8),
          Text(
            mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}