import 'package:flutter/material.dart';
//import 'package:gestor_tareas/pages/home_pagesDynamic.dart';
import 'package:gestor_tareas/pages/home_pagesTextEditing.dart';
//import 'package:gestor_tareas/pages/home_pagesStatic.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomePagestextediting()),
    GoRoute(path: '/add', builder: (context, state) => Placeholder()),
  ],
);
