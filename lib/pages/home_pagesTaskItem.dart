import 'package:flutter/material.dart';
import 'package:gestor_tareas/widgets/task_item.dart';

class HomePagestaskitem extends StatefulWidget {
  const HomePagestaskitem({super.key});

  @override
  State<HomePagestaskitem> createState() => _HomePagestaskitemState();
}

class _HomePagestaskitemState extends State<HomePagestaskitem> {
  //debo instanciar el controlador del campo de texto
  //pongo final p
  final TextEditingController _tareaController = TextEditingController();
  final List<String> _tareas = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pantalla con widget'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _tareaController,
              decoration: const InputDecoration(
                labelText: 'NuevaTarea',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
          ),
          Expanded(
            //con expanded utilizo correctamente todo el espacio en
            //pantalla

            //Como la coleccion aun esta vacia,
            //debo manejar ese escenario con lo siguiente
            child: _tareas.isEmpty
                ? const Center(child: Text('Aun no hay tareas'))
                : ListView.builder(
                    itemCount: _tareas.length,
                    itemBuilder: (context, index) {
                      final tarea = _tareas[index];

                      //Utilizo el widget que cree y como en el constructor
                      //agregue el valor final Title
                      //flutter ya sabe que el widget debe recibir ese valor
                      return TaskItem(title: tarea);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _agregarTarea,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _agregarTarea() {
    final texto = _tareaController.text.trim();

    if (texto.isEmpty) return;

    setState(() {
      _tareas.add(texto);
    });

    _tareaController.clear();
  }

  @override
  void dispose() {
    _tareaController.dispose();
    super.dispose();
  }
}
