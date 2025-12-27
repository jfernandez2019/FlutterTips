//Column → organiza verticalmente
//Expanded → la lista ocupa el espacio restante

import 'package:flutter/material.dart';

//esta pantalla ya maneja estado STATE
class HomePagestextediting extends StatefulWidget {
  const HomePagestextediting({super.key});

  @override
  State<HomePagestextediting> createState() => _HomePagestexteditingState();
}

//esta clase returna el estado
class _HomePagestexteditingState extends State<HomePagestextediting> {
  //Controlador del campo de Texto
  final TextEditingController _tareaController = TextEditingController();

  final List<String> _tareas = [
    'Aprender React',
    'Aprender Flutter',
    'Crear App',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mis_Tareas'), centerTitle: true),
      body: Column(
        children: [
          //Campo de texto para escribir tarea
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _tareaController,
              //Este decoration hara que el texto nueva tarea
              //pase de placeholder a titulo con movimiento
              decoration: const InputDecoration(
                // Texto flotante que se mueve al enfocar o escribir
                labelText: 'Nueva Tarea',
                // Dibuja el borde rectangular
                border: OutlineInputBorder(),
              ),
            ),
          ),
          //Lista de tareas
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _tareas.length,
              itemBuilder: (context, index) {
                final tarea = _tareas[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    tarea,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _agregarTarea,
        child: const Icon(Icons.add),
      ),
      //ahora si viene un boton que dara el dinamismo en el estado
    );
  }

  //realizo una funcion para agregar nueva tarea en el boton
  void _agregarTarea() {
    final texto = _tareaController.text.trim();

    //Evitamos agregar tareas vacias
    if (texto.isEmpty) return;

    //aqui manejo el estado
    setState(() {
      //setState notifica a la UI que debe redibujarse
      _tareas.add(texto);
    });

    //Limpiamos el campo luego de haber agregado el texto
    _tareaController.clear();
  }

  //al finalizar liberamos el uso de la clase y el constructor
  @override
  void dispose() {
    // TODO: implement dispose
    _tareaController.dispose();
    super.dispose();
  }
}
