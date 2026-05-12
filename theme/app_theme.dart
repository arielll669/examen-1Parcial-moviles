import 'package:flutter/material.dart';

/// Tema visual centralizado de la aplicación Boletos de Bus.
class AppTheme {
  // Colores principales de la aplicación
  static const Color azulPrincipal = Color(0xFF1565C0);
  static const Color naranjaPrincipal = Color(0xFFFF6F00);
  static const Color blanco = Color(0xFFFFFFFF);
  static const Color fondoPantalla = Color(0xFFF5F5F5);
  static const Color grisTexto = Color(0xFF212121);
  static const Color grisBorde = Color(0xFFBDBDBD);
  static const Color grisBoton = Color(0xFF757575);

  /// Tema claro de la aplicación
  static ThemeData get lightTheme {
    return ThemeData(
      // Color primario de la app
      primaryColor: azulPrincipal,
      scaffoldBackgroundColor: fondoPantalla,

      // Esquema de colores
      colorScheme: const ColorScheme.light(
        primary: azulPrincipal,
        secondary: naranjaPrincipal,
        surface: blanco,
      ),

      // Tema del AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: azulPrincipal,
        foregroundColor: blanco,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: blanco,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: blanco),
      ),

      // Tema de los ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: naranjaPrincipal,
          foregroundColor: blanco,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Decoración global de los campos de entrada
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: blanco,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        // Borde inactivo
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: grisBorde, width: 1.5),
        ),
        // Borde activo (enfocado)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: azulPrincipal, width: 2),
        ),
        // Borde con error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        labelStyle: const TextStyle(color: grisTexto),
        hintStyle: TextStyle(color: grisTexto.withValues(alpha: 0.5)),
      ),

      // Tema general de texto
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: grisTexto, fontSize: 16),
        bodyMedium: TextStyle(color: grisTexto, fontSize: 14),
        titleLarge: TextStyle(
          color: grisTexto,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
