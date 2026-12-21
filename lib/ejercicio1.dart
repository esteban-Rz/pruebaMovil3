import 'package:material_ui/material_ui.dart';

class Ejercicio1 extends StatefulWidget {
  const Ejercicio1({super.key});

  @override
  State<Ejercicio1> createState() => _Ejercicio1State();
}

class _Ejercicio1State extends State<Ejercicio1> {
  final TextEditingController _pesoController = TextEditingController();
  bool _haceEjercicio = false;

  @override
  void dispose() {
    _pesoController.dispose();
    super.dispose();
  }

  void _calcularProteina() {
    final texto = _pesoController.text.trim().replaceAll(',', '.');
    final peso = double.tryParse(texto);

    if (peso == null || peso <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa un peso válido en kilogramos')),
      );
      return;
    }

    final factor = _haceEjercicio ? 1.6 : 0.8;
    final proteina = peso * factor;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Resultado'),
          content: Text(
            'Peso: ${peso.toStringAsFixed(1)} kg\n'
            'Hace ejercicio regularmente: ${_haceEjercicio ? 'Sí' : 'No'}\n\n'
            'Proteína necesaria: ${proteina.toStringAsFixed(1)} g al día',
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
            controller: _pesoController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Peso (kg)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('¿Haces ejercicio regularmente?'),
            subtitle: Text(_haceEjercicio ? 'Sí' : 'No'),
            value: _haceEjercicio,
            onChanged: (valor) {
              setState(() {
                _haceEjercicio = valor;
              });
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calcularProteina,
            child: const Text('Calcular proteína'),
          ),
        ],
      ),
    );
  }
}