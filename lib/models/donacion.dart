class Donacion {
  final String nombre;
  final String celular;
  final String campania;
  final String tipo;
  final String cantidad;
  final String descripcion;
  final DateTime fecha;

  Donacion({
    required this.nombre,
    required this.celular,
    required this.campania,
    required this.tipo,
    required this.cantidad,
    required this.descripcion,
    DateTime? fecha,
  }) : fecha = fecha ?? DateTime.now();
}