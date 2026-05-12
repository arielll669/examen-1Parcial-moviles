import 'package:flutter/material.dart';

/// Átomo: campo de texto reutilizable con estilo del tema global.
class CampoTexto extends StatelessWidget {
  /// Etiqueta visible sobre el campo
  final String label;

  /// Controlador del campo de texto
  final TextEditingController controller;

  /// Tipo de teclado a mostrar (por defecto: texto)
  final TextInputType keyboardType;

  /// Texto de ayuda dentro del campo (opcional)
  final String? hintText;

  const CampoTexto({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        // La decoración base viene del inputDecorationTheme en AppTheme
      ),
    );
  }
}
