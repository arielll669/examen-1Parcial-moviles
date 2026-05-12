import 'package:flutter/material.dart';
import '../controllers/boleto_controlador.dart';
import '../theme/app_theme.dart';
import '../widgets/atoms/boton_principal.dart';
import '../widgets/atoms/etiqueta.dart';
import '../widgets/molecules/formulario_boleto.dart';

class VistaCompraBoleto extends StatefulWidget {
  const VistaCompraBoleto({super.key});

  @override
  State<VistaCompraBoleto> createState() => _VistaCompraBoletoState();
}

class _VistaCompraBoletoState extends State<VistaCompraBoleto> {
  final TextEditingController _controllerNombre = TextEditingController();
  final TextEditingController _controllerBoletos = TextEditingController();
  String? _rutaSeleccionada;
  String? _tipoPasajeroSeleccionado;
  final BoletoControlador _controlador = BoletoControlador();

  @override
  void dispose() {
    _controllerNombre.dispose();
    _controllerBoletos.dispose();
    super.dispose();
  }

  void _calcularYNavegar() {
    final String? mensajeError = _controlador.validarCampos(
      _controllerNombre.text,
      _rutaSeleccionada ?? '',
      _tipoPasajeroSeleccionado ?? '',
      _controllerBoletos.text,
    );

    if (mensajeError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensajeError),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final boleto = _controlador.calcular(
      _controllerNombre.text,
      _rutaSeleccionada!,
      _tipoPasajeroSeleccionado!,
      int.parse(_controllerBoletos.text.trim()),
    );

    Navigator.pushNamed(context, '/notaVentaBoleto', arguments: boleto);
  }

  void _limpiarFormulario() {
    setState(() {
      _controllerNombre.clear();
      _controllerBoletos.clear();
      _rutaSeleccionada = null;
      _tipoPasajeroSeleccionado = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compra de Boletos'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Etiqueta(
              texto: 'Datos del Pasajero',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.azulPrincipal,
            ),
            const SizedBox(height: 16),
            FormularioBoleto(
              controllerNombre: _controllerNombre,
              controllerBoletos: _controllerBoletos,
              rutaSeleccionada: _rutaSeleccionada,
              tipoPasajeroSeleccionado: _tipoPasajeroSeleccionado,
              onRutaChanged: (valor) {
                setState(() => _rutaSeleccionada = valor);
              },
              onTipoPasajeroChanged: (valor) {
                setState(() => _tipoPasajeroSeleccionado = valor);
              },
            ),
            const SizedBox(height: 24),
            BotonPrincipal(
              texto: 'Calcular y Ver Nota de Venta',
              onPressed: _calcularYNavegar,
            ),
            const SizedBox(height: 12),
            BotonPrincipal(
              texto: 'Limpiar',
              onPressed: _limpiarFormulario,
              color: AppTheme.grisBoton,
            ),
          ],
        ),
      ),
    );
  }
}
