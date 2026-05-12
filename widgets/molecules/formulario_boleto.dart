import 'package:flutter/material.dart';
import '../atoms/campo_texto.dart';
import '../atoms/selector_dropdown.dart';

/// Molécula: formulario completo para ingresar los datos del boleto.
/// Combina los átomos CampoTexto y SelectorDropdown.
class FormularioBoleto extends StatelessWidget {
  /// Controlador del campo nombre del pasajero
  final TextEditingController controllerNombre;

  /// Controlador del campo número de boletos
  final TextEditingController controllerBoletos;

  /// Ruta actualmente seleccionada (null si no hay selección)
  final String? rutaSeleccionada;

  /// Tipo de pasajero actualmente seleccionado (null si no hay selección)
  final String? tipoPasajeroSeleccionado;

  /// Callback al cambiar la ruta
  final Function(String?) onRutaChanged;

  /// Callback al cambiar el tipo de pasajero
  final Function(String?) onTipoPasajeroChanged;

  // Opciones disponibles para los selectores
  static const List<String> _rutas = [
    'Latacunga - Quito',
    'Latacunga - Ambato',
    'Latacunga - Guayaquil',
  ];

  static const List<String> _tiposPasajero = [
    'Normal',
    'Estudiante',
    'Tercera edad',
  ];

  const FormularioBoleto({
    super.key,
    required this.controllerNombre,
    required this.controllerBoletos,
    required this.rutaSeleccionada,
    required this.tipoPasajeroSeleccionado,
    required this.onRutaChanged,
    required this.onTipoPasajeroChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Campo para el nombre del pasajero
        CampoTexto(
          label: 'Nombre del pasajero',
          controller: controllerNombre,
          hintText: 'Ej: Juan Pérez',
        ),
        const SizedBox(height: 16),

        // Selector de ruta de viaje
        SelectorDropdown(
          label: 'Ruta de viaje',
          value: rutaSeleccionada,
          items: _rutas,
          onChanged: onRutaChanged,
        ),
        const SizedBox(height: 16),

        // Selector de tipo de pasajero
        SelectorDropdown(
          label: 'Tipo de pasajero',
          value: tipoPasajeroSeleccionado,
          items: _tiposPasajero,
          onChanged: onTipoPasajeroChanged,
        ),
        const SizedBox(height: 16),

        // Campo para el número de boletos (solo números enteros)
        CampoTexto(
          label: 'Número de boletos',
          controller: controllerBoletos,
          keyboardType: TextInputType.number,
          hintText: 'Ej: 2',
        ),
      ],
    );
  }
}
