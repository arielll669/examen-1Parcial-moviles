import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Átomo: botón principal reutilizable con estilo del tema global.
class BotonPrincipal extends StatelessWidget {
  /// Texto que muestra el botón
  final String texto;

  /// Acción al presionar el botón
  final VoidCallback onPressed;

  /// Color de fondo del botón (por defecto: naranja del tema)
  final Color color;

  const BotonPrincipal({
    super.key,
    required this.texto,
    required this.onPressed,
    this.color = AppTheme.naranjaPrincipal,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        // Sobrescribir solo el color de fondo cuando es diferente al del tema
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
        ),
        child: Text(texto),
      ),
    );
  }
}
