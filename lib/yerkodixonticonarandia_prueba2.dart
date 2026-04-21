enum TipoVehiculo {
  automovil,
  motocicleta,
  camioneta
}

class vehiculo {
  String? _nombre;
  int _cantidad_ruedas;
  double _peso_kg;
  double _velocidad_max;
  int _ano_fabricacion;
  double _precio_bs;
  TipoVehiculo _tipo;
  bool _disponible_venta;

  vehiculo(
      this._nombre,
      this._cantidad_ruedas,
      this._peso_kg,
      this._velocidad_max,
      this._ano_fabricacion,
      this._precio_bs,
      this._tipo,
      this._disponible_venta,
      );

  String? get nombre => _nombre;
  int get cantidadRuedas => _cantidad_ruedas;
  double get pesoKg => _peso_kg;
  double get velocidadMaxima => _velocidad_max;
  int get anoFabricacion => _ano_fabricacion;
  double get precioBs => _precio_bs;
  TipoVehiculo get tipo => _tipo;
  bool get disponibleParaVenta => _disponible_venta;

  void imprimir() {
    print('Nombre: $nombre');
    print('Ruedas: $cantidadRuedas');
    print('Peso: $pesoKg');
    print('Velocidad: $velocidadMaxima');
    print('Año: $anoFabricacion');
    print('Precio: $precioBs');
    print('Tipo: ${tipo.name}');
    print('Disponible: $disponibleParaVenta');
  }
}

class ServicioVehiculo {
  double calcularRelacion(vehiculo v) {
    if (v.pesoKg == 0) return 0;
    return v.velocidadMaxima / v.pesoKg;
  }
  bool esModerno(vehiculo v) {
    return v.anoFabricacion >= 2020;
  }
  bool esLiviano(vehiculo v) {
    return v.pesoKg < 1500;
  }
}
class SistemaVehiculos {
  final List<vehiculo> vehiculos = [];
  final ServicioVehiculo servicio = ServicioVehiculo();

  void agregarVehiculo(vehiculo v) {
    vehiculos.add(v);
  }
  void mostrarVehiculos() {
    for (var v in vehiculos) {
      v.imprimir();
      print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&");
      print('RELACION ENTRE VELOCIDAD Y PESO: ${servicio.calcularRelacion(v)}');
      print("ES MODERNO?: ${servicio.esModerno(v)}");
      print("ES LIVIANO?: ${servicio.esLiviano(v)}");
      print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&");
    }
  }
  void contarModernos() {
    int contador = 0;
    for (var v in vehiculos) {
      if (servicio.esModerno(v)) {
        contador++;
      }
    }
    print("VEHICULO MODERNO: $contador");
  }
  void promedioPrecios() {
    if (vehiculos.isEmpty) return;

    double suma = 0;

    for (var v in vehiculos) {
      suma += v.precioBs;
    }

    double promedio = suma / vehiculos.length;

    print("PROMEDIO DE PESO:$promedio");
  }
}