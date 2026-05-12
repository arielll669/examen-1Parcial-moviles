import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Átomo: etiqueta de texto reutilizable con parámetros de estilo configurables.
class Etiqueta extends StatelessWidget {
  /// Texto a mostrar
  final String texto;

  /// Tamaño de fuente (por defecto: 14)
  final double fontSize;

  /// Peso de la fuente (por defecto: normal)
  final FontWeight fontWeight;

  /// Color del texto (por defecto: #212121)
  final Color color;

  /// Alineación del texto (por defecto: izquierda)
  final TextAlign textAlign;

  const Etiqueta({
    super.key,
    required this.texto,
    this.fontSize = 14,
    this.fontWeight = FontWeight.normal,
    this.color = AppTheme.grisTexto,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
