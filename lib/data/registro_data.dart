import '../models/donacion.dart';
import '../models/voluntario.dart';

/// Almacenamiento compartido en memoria para esta demostración Flutter.
/// Los registros permanecen al navegar entre pantallas, pero no tras cerrar la app.
class RegistroData {
  RegistroData._();

  static final RegistroData instancia = RegistroData._();

  final List<Donacion> donaciones = [];
  final List<Voluntario> voluntarios = [];

  void agregarDonacion(Donacion registro) {
    donaciones.insert(0, registro);
  }

  void agregarVoluntario(Voluntario registro) {
    voluntarios.insert(0, registro);
  }
}