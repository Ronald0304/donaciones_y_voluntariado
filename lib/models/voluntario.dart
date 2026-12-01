class Voluntario {
  final String nombre;
  final String celular;
  final String correo;
  final String campania;
  final String actividad;
  final String disponibilidad;
  final int horas;
  final String comentario;
  final DateTime fecha;

  Voluntario({
    required this.nombre,
    required this.celular,
    required this.correo,
    required this.campania,
    required this.actividad,
    required this.disponibilidad,
    required this.horas,
    required this.comentario,
    DateTime? fecha,
  }) : fecha = fecha ?? DateTime.now();
}