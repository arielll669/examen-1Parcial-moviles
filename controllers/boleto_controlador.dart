import '../models/boleto_modelo.dart';

/// Controlador con la lógica de negocio para la compra de boletos.
class BoletoControlador {
  static const Map<String, double> _tarifasPorRuta = {
    'Latacunga - Quito': 2.50,
    'Latacunga - Ambato': 1.50,
    'Latacunga - Guayaquil': 6.00,
  };

  static const Map<String, double> _descuentosPorTipo = {
    'Normal': 0.0,
    'Estudiante': 0.20,
    'Tercera edad': 0.30,
  };

  String? validarCampos(
    String nombre,
    String ruta,
    String tipoPasajero,
    String numeroBoletos,
  ) {
    if (nombre.trim().isEmpty) {
      return 'Ingrese el nombre del pasajero';
    }

    if (ruta.isEmpty) {
      return 'Seleccione una ruta';
    }

    if (tipoPasajero.isEmpty) {
      return 'Seleccione el tipo de pasajero';
    }

    if (numeroBoletos.trim().isEmpty) {
      return 'Ingrese el número de boletos';
    }

    // Verificar que sea un número entero válido
    final int? cantidad = int.tryParse(numeroBoletos.trim());
    if (cantidad == null) {
      return 'El número de boletos debe ser un número entero';
    }

    if (cantidad <= 0) {
      return 'El número de boletos debe ser mayor a cero';
    }

    return null;
  }

  BoletoModelo calcular(
    String nombre,
    String ruta,
    String tipoPasajero,
    int numeroBoletos,
  ) {
    final double tarifaBase = _tarifasPorRuta[ruta] ?? 0.0;

    final double subtotalSinDescuento = tarifaBase * numeroBoletos;

    final double porcentajeDescuento = _descuentosPorTipo[tipoPasajero] ?? 0.0;

    final double descuento = subtotalSinDescuento * porcentajeDescuento;

    final double subtotal = subtotalSinDescuento - descuento;

    final double iva = subtotal * 0.15;

    final double total = subtotal + iva;

    return BoletoModelo(
      nombrePasajero: nombre.trim(),
      ruta: ruta,
      tipoPasajero: tipoPasajero,
      numeroBoletos: numeroBoletos,
      tarifaBase: tarifaBase,
      subtotal: subtotal,
      descuento: descuento,
      iva: iva,
      total: total,
    );
  }
}
