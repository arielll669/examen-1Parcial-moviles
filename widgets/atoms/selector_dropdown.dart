import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Átomo: selector desplegable reutilizable con estilo del tema global.
class SelectorDropdown extends StatelessWidget {
  /// Etiqueta visible sobre el selector
  final String label;

  /// Valor actualmente seleccionado (null si no hay selección)
  final String? value;

  /// Lista de opciones disponibles
  final List<String> items;

  /// Callback al cambiar la selección
  final Function(String?) onChanged;

  const SelectorDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // ValueKey fuerza rebuild del FormField cuando el valor cambia externamente
    // (ej: al limpiar el formulario), ya que initialValue solo aplica en initState.
    return DropdownButtonFormField<String>(
      key: ValueKey(value),
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        // Hereda el estilo de inputDecorationTheme definido en AppTheme
      ),
      // Ícono de flecha en color naranja
      icon: const Icon(Icons.arrow_drop_down, color: AppTheme.naranjaPrincipal),
      hint: const Text('Seleccione una opción'),
      isExpanded: true,
      items: items.map((String opcion) {
        return DropdownMenuItem<String>(
          value: opcion,
          child: Text(opcion),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
