import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:app_activ2_api/models/pokemon.dart'; 

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: const Inicio(), 
    );
  }
}
class Inicio extends StatefulWidget {
  const Inicio({
    super.key,
  });

  @override
  State<Inicio> createState() => _InicioState();
}
class _InicioState extends State<Inicio> {
  Pokemon? pokemon;
  int pokemonID = 1;

  // Se corrige la función para ser asíncrona, usar Dio y setState
  @override
  void initState() {
    super.initState();
    GetPokemon(); // Llama a la API al inicio
  }

  // FUNCIÓN CORREGIDA Y COMPLETADA
  Future<void> GetPokemon() async {
    try {
      final String url = 'https://pokeapi.co/api/v2/pokemon/${pokemonID}/';
      
      // 1. Realiza la petición con Dio
      final Response response = await Dio().get(url);

      // 2. Actualiza el estado con los nuevos datos
      setState(() {
        // Convierte el JSON a un objeto Pokemon (Requiere el método fromJson en tu clase Pokemon)
        pokemon = Pokemon.fromJson(response.data);
      });
    } catch (e) {
      // Manejo básico de errores
      print('Error al obtener el Pokémon: $e');
      setState(() {
        pokemon = null; // En caso de error, aseguramos que sea nulo
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Pokemon API'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centrar verticalmente
          children: [
            // CÓDIGO CORREGIDO: Muestra un indicador o el nombre
            if (pokemon == null)
              const CircularProgressIndicator() // Muestra un cargador si 'pokemon' es nulo
            else
              // Muestra el nombre usando '!' ya que hemos verificado que no es nulo
              Text(
                pokemon!.name.toUpperCase(), 
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            
            // Si el Pokémon tiene datos, intenta mostrar la imagen (asumiendo la propiedad 'sprites.front_default')
            if (pokemon != null && pokemon!.sprites != null && pokemon!.sprites.frontDefault != null)
              Image.network(
                pokemon!.sprites.frontDefault,
                height: 150,
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          pokemonID++; // Incrementa el ID
          GetPokemon(); // Llama a la función para cargar el nuevo Pokémon
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}