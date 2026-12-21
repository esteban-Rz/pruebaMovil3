import 'package:material_ui/material_ui.dart';

import 'ejercicio1.dart';
import 'ejercicio2.dart';
import 'ejercicio3.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() =>
      _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {

  int paginaActual = 0;

  final List<Widget> paginas = [
    const Ejercicio1(),
    const Ejercicio2(),
    const Ejercicio3(),
  ];

  void mostrarInformacion() { //  funcion de mostrar nombre 
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ejercicios de Programación'),
          content: const Text(
            'Programador: esteban Rodriguez\n'
            'Carrera: Desarrollo de Software',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Ejercicios taller 1'),
        actions: [
          IconButton(
            onPressed: mostrarInformacion,
            icon: const Icon(Icons.info),
          ),
        ],
      ),

      body: paginas[paginaActual],

      bottomNavigationBar: BottomNavigationBar( // boton de navegador 
        currentIndex: paginaActual,

        onTap: (index) {
          setState(() {
            paginaActual = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Proteínas',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop),
            label: 'Goteo',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.games),
            label: 'Videojuegos',
          ),
        ],
      ),
    );
  }
}