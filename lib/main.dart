import 'package:flutter/material.dart';
import 'package:gestor_tareas/config/app_router.dart';
import 'package:gestor_tareas/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Mis tareas',
      theme: AppTheme(selectedColor: 1).getTheme(),
      routerConfig: appRouter,
    );
  }
}
