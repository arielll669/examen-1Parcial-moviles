import 'package:flutter/material.dart';
import '../../models/boleto_modelo.dart';
import '../../theme/app_theme.dart';
import '../atoms/etiqueta.dart';

/// Molécula: muestra el resumen completo de la nota de venta en formato recibo.
class ResumenNotaVenta extends StatelessWidget {
  /// Boleto con todos los datos calculados a mostrar
  final BoletoModelo boleto;

  const ResumenNotaVenta({super.key, required this.boleto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título principal centrado
          const Etiqueta(
            texto: 'NOTA DE VENTA',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppTheme.azulPrincipal,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Divider(thickness: 1.5),
          const SizedBox(height: 8),

          // Datos del pasajero
          _FilaDato(etiqueta: 'Pasajero', valor: boleto.nombrePasajero),
          const SizedBox(height: 6),
          _FilaDato(etiqueta: 'Ruta', valor: boleto.ruta),
          const SizedBox(height: 6),
          _FilaDato(etiqueta: 'Tipo de pasajero', valor: boleto.tipoPasajero),
          const SizedBox(height: 6),
          _FilaDato(
            etiqueta: 'Número de boletos',
            valor: boleto.numeroBoletos.toString(),
          ),
          const SizedBox(height: 6),
          _FilaDato(
            etiqueta: 'Tarifa por boleto',
            valor: '\$${boleto.tarifaBase.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          const Divider(thickness: 1.5),
          const SizedBox(height: 8),

          // Desglose de costos
          _FilaDato(
            etiqueta: 'Subtotal',
            valor: '\$${boleto.subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 6),
          _FilaDato(
            etiqueta: 'Descuento',
            valor: '-\$${boleto.descuento.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 6),
          _FilaDato(
            etiqueta: 'IVA (15%)',
            valor: '\$${boleto.iva.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          const Divider(thickness: 3),
          const SizedBox(height: 12),

          // Total a pagar (destacado en naranja y grande)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Etiqueta(
                texto: 'TOTAL A PAGAR:',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.naranjaPrincipal,
              ),
              Etiqueta(
                texto: '\$${boleto.total.toStringAsFixed(2)}',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.naranjaPrincipal,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Widget interno para mostrar una fila con etiqueta y valor.
class _FilaDato extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const _FilaDato({required this.etiqueta, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Etiqueta(
          texto: etiqueta,
          fontWeight: FontWeight.w500,
          color: AppTheme.grisTexto,
        ),
        Etiqueta(
          texto: valor,
          color: AppTheme.grisTexto,
        ),
      ],
    );
  }
}
