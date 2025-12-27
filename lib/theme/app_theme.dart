//armar el theme de toda la app
import 'package:flutter/material.dart';

//voy a usar la libreria Color de material.dart

//La lista de colores forma parte de una coleccion de colores
const colorList = <Color>[
  Colors.blue,
  Colors.black,
  Colors.teal,
  Colors.green,
  Colors.red,
  Colors.purple,
  Colors.deepPurple,
  Colors.orange,
  Colors.pink,
];

class AppTheme {
  final int
  selectedColor; //esta variable va a tener el valor numerico del color
  AppTheme({this.selectedColor = 0})
    : assert(selectedColor >= 0, 'El color debe ser mayor a 0'),
      assert(
        selectedColor < colorList.length,
        'El color debe ser < ${colorList.length - 1}',
      );
  // getTheme debe ser la funcion que debe devolver el color bajo la clase ThemeData
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: colorList[selectedColor],
      foregroundColor: Colors.white,
    ),
  );
}
