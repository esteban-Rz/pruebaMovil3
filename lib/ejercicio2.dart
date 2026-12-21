import 'package:material_ui/material_ui.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  final TextEditingController _volumenController = TextEditingController();
  final TextEditingController _tiempoController = TextEditingController();
  final TextEditingController _factorController = TextEditingController();

  @override
  void dispose() {
    _volumenController.dispose();
    _tiempoController.dispose();
    _factorController.dispose();
    super.dispose();
  }

  double? _leerNumero(TextEditingController controller) {
    final texto = controller.text.trim().replaceAll(',', '.');
    return double.tryParse(texto);
  }

  void _mostrarAlerta(String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aviso'),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  void _calcularGoteo() {
    final volumen = _leerNumero(_volumenController);
    final tiempo = _leerNumero(_tiempoController);
    final factor = _leerNumero(_factorController);

    if (volumen == null || tiempo == null || factor == null ||
        volumen <= 0 || factor <= 0) {
      _mostrarAlerta('Ingresa valores numéricos válidos mayores a 0.');
      return;
    }

    if (tiempo == 0) {
      _mostrarAlerta('Error: el tiempo debe ser mayor a 0.');
      return;
    }

    if (tiempo < 0) {
      _mostrarAlerta('Error: el tiempo no puede ser negativo.');
      return;
    }

    final gotasPorMinuto = (volumen * factor) / (tiempo * 60);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Resultado'),
          content: Text(
            'Volumen: ${volumen.toStringAsFixed(0)} mL\n'
            'Tiempo: ${tiempo.toStringAsFixed(1)} h\n'
            'Factor: ${factor.toStringAsFixed(0)} gotas/mL\n\n'
            'Gotas por minuto: ${gotasPorMinuto.round()} gotas/min',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: _volumenController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Volumen a infundir (mL)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _tiempoController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Tiempo (horas)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _factorController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Factor de goteo (gotas/mL)',
              helperText: 'Ej: 20 para macrogotero, 60 para microgotero',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calcularGoteo,
            child: const Text('Calcular gotas por minuto'),
          ),
        ],
      ),
    );
  }
}