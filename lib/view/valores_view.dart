import 'package:flutter/material.dart';
import 'package:prueba1p_diaz_stefany/controller/valores_controller.dart';

//átomo etiqueta
class LabelText extends StatelessWidget {
  final String text;

  const LabelText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

//atomo texto
class ValuesField extends StatelessWidget {
  final TextEditingController controller;

  const ValuesField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "Ingrese 10 valores separados por comas",
      ),
    );
  }
}

//atomo botón

class Button extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const Button({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }
}

//atomo resultado
class ResultLabel extends StatelessWidget {
  final String text;

  const ResultLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: 16, color: Colors.blue));
  }
}

//molécula
class ValoresInput extends StatelessWidget {
  final TextEditingController controller;

  const ValoresInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabelText(text: "Ingrese 10 números"),
        SizedBox(height: 8),
        ValuesField(controller: controller),
      ],
    );
  }
}

//organismo

class ValoresCard extends StatefulWidget {
  @override
  State<ValoresCard> createState() => ValoresCardState();
}

class ValoresCardState extends State<ValoresCard> {
  final TextEditingController valoresController = TextEditingController();

  final ValoresController controller = ValoresController();

  String resultado = "";

  void calcular() {
    setState(() {
      resultado = controller.procesar(valoresController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ValoresInput(controller: valoresController),
            SizedBox(height: 20),
            Button(text: "Calcular", onPressed: calcular),
            SizedBox(height: 20),
            ResultLabel(text: resultado),
          ],
        ),
      ),
    );
  }
}

//página

class ValoresPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Estadísticas de 10 Valores")),
      body: Padding(padding: EdgeInsets.all(14), child: ValoresCard()),
    );
  }
}
