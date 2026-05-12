import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'views/vista_compra_boleto.dart';
import 'views/vista_nota_venta_boleto.dart';

void main() {
  runApp(const BoletosApp());
}

/// Punto de entrada de la aplicación Compra de Boletos de Bus.
class BoletosApp extends StatelessWidget {
  const BoletosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boletos de Bus',
      // Aplicar el tema visual centralizado
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      // Ruta inicial de la aplicación
      initialRoute: '/boletos',
      // Tabla de rutas nombradas
      routes: {
        '/boletos': (context) => const VistaCompraBoleto(),
        '/notaVentaBoleto': (context) => const VistaNotaVentaBoleto(),
      },
    );
  }
}
