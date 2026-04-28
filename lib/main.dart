import 'package:flutter/material.dart';
import 'package:prueba1p_diaz_stefany/controller/valores_controller.dart';
import 'package:prueba1p_diaz_stefany/view/valores_view.dart';

void main() {
  runApp(Valores());
}

class Valores extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.lightGreen, useMaterial3: true),
      home: ValoresPage(),
    );
  }
}
