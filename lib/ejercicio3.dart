import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String _urlVideojuegos =
    'https://jritsqmet.github.io/web-api/videojuegos.json';

class Ejercicio3 extends StatefulWidget {
  const Ejercicio3({super.key});

  @override
  State<Ejercicio3> createState() => _Ejercicio3State();
}

class _Ejercicio3State extends State<Ejercicio3> {
  late Future<List<dynamic>> _futureVideojuegos;

  @override
  void initState() {
    super.initState();
    _futureVideojuegos = _cargarVideojuegos();
  }

  Future<List<dynamic>> _cargarVideojuegos() async {
    final respuesta = await http.get(Uri.parse(_urlVideojuegos));

    if (respuesta.statusCode != 200) {
      throw Exception('Error ${respuesta.statusCode}');
    }

    // utf8.decode evita que se vean mal los acentos y la ñ
    final datos =
        jsonDecode(utf8.decode(respuesta.bodyBytes)) as Map<String, dynamic>;
    return datos['videojuegos'] as List<dynamic>;
  }

  void _reintentar() {
    setState(() {
      _futureVideojuegos = _cargarVideojuegos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _futureVideojuegos,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('No se pudo cargar la lista de videojuegos.'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _reintentar,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        final juegos = snapshot.data!;

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: juegos.length,
          itemBuilder: (context, indice) {
            final juego = juegos[indice] as Map<String, dynamic>;

            final generos = (juego['genero'] as List).join(', ');
            final plataformas = (juego['plataforma'] as List).join(', ');
            final precio = juego['precio'] as num;

            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dato 1: imagen
                  Image.network(
                    juego['imagen'] as String,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) => Container(
                      height: 180,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image, size: 48),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Dato 2: título
                        Text(
                          juego['titulo'] as String,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        // Dato 3: géneros y plataformas
                        Text('Género: $generos'),
                        Text('Plataformas: $plataformas'),
                        const SizedBox(height: 4),
                        // Dato 4: precio
                        Text(
                          precio == 0 ? 'Gratis' : 'Precio: \$$precio',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}