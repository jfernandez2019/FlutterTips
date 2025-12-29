//Este widget:
//No tiene estado
//Solo renderiza
//Es reutilizable
//Es testeable

import 'package:flutter/material.dart';

//Crearemos un widget reutilizable que representara una tarea
class TaskItem extends StatelessWidget {
  final String title; //Texto de la tarea
  const TaskItem({
    super.key,
    required this.title,
  }); //El constructor debe llevar el titulo

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18),
      ),
    );
  }
}
