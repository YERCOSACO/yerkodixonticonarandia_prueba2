import 'package:yerkodixonticonarandia_prueba2/yerkodixonticonarandia_prueba2.dart';

void main() {
  var vehiculo1 = vehiculo(
    'Toyota',
    4,
    1200,
    180,
    2022,
    150000,
    TipoVehiculo.automovil,
    true,
  );

  var vehiculo2 = vehiculo(
    'Yamaha',
    2,
    200,
    300,
    2021,
    90000,
    TipoVehiculo.motocicleta,
    true,
  );

  var vehiculo3 = vehiculo(
    'Ford',
    4,
    2000,
    170,
    2018,
    220000,
    TipoVehiculo.camioneta,
    false,
  );

  var sistema = SistemaVehiculos();

  sistema.agregarVehiculo(vehiculo1);
  sistema.agregarVehiculo(vehiculo2);
  sistema.agregarVehiculo(vehiculo3);

  sistema.mostrarVehiculos();
  sistema.contarModernos();
  sistema.promedioPrecios();
}