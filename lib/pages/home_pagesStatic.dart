//ListView.builder
//Crea solo los widgets visibles
//Más eficiente que ListView(children: [])
//Es la forma profesional de hacer listas
import 'package:flutter/material.dart';

class HomePages extends StatelessWidget {
  const HomePages({super.key});
  @override
  Widget build(BuildContext context) {
    //lista de tareas
    final List<String> tareas = [
      'Aprender Flutter',
      'Aprender Dart',
      'Crear mi primera app',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mis tareas'), centerTitle: true),
      //ListView con builder es para renderizacion dinamica por si viene de una api
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        //cantidad de elementos de la lista
        itemCount: tareas.length,
        //builder se ejecuta una vez por cada elemento
        //y es parte fundamental del ListViewBuilder
        itemBuilder: (context, index) {
          final tarea = tareas[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              tarea,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          );
        },
      ),
    );
  }
}
