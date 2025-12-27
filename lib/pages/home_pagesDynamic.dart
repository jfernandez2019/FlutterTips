import 'package:flutter/material.dart';

//esta pantalla ya maneja estado STATE
class HomePagesdynamic extends StatefulWidget {
  const HomePagesdynamic({super.key});

  @override
  State<HomePagesdynamic> createState() => _HomePagesdynamicState();
}

//esta clase returna el estado
class _HomePagesdynamicState extends State<HomePagesdynamic> {
  final List<String> _tareas = [
    'Aprender React',
    'Aprender Flutter',
    'Crear App',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mis_Tareas'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _tareas.length,
        itemBuilder: (context, index) {
          final _tarea = _tareas[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              _tarea,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          );
        },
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
    //aqui manejo el estado
    setState(() {
      //setState notifica a la UI que debe redibujarse
      _tareas.add('Nueva Tarea ${_tareas.length + 1}');
    });
  }
}
