import 'package:flutter/material.dart';
import '../models/boleto_modelo.dart';
import '../widgets/atoms/boton_principal.dart';
import '../widgets/molecules/resumen_nota_venta.dart';

class VistaNotaVentaBoleto extends StatelessWidget {
  const VistaNotaVentaBoleto({super.key});

  @override
  Widget build(BuildContext context) {
    final boleto =
        ModalRoute.of(context)!.settings.arguments as BoletoModelo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de Venta'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ResumenNotaVenta(boleto: boleto),
            ),
            const SizedBox(height: 24),
            BotonPrincipal(
              texto: 'Nueva Compra',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
