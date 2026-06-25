import 'package:flutter/material.dart';

void main() {
  runApp(Calculadora());
}
class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {

  String display = "";
  double num1 = 0;
  double num2 = 0;
  String operacao = "";

  void pressionarBotao(String valor) {
    setState(() {

      if (valor == "+" || valor == "-" || valor == "*" || valor == "/") {
        num1 = double.parse(display);
        operacao = valor;
        display = "";
      }

      else if (valor == "=") {
        num2 = double.parse(display);

        if (operacao == "+") {
          display = (num1 + num2).toString();
        }
        if (operacao == "-") {
          display = (num1 - num2).toString();
        }
        if (operacao == "*") {
          display = (num1 * num2).toString();
        }
        if (operacao == "/") {
          display = (num1 / num2).toString();
        }
      }

      else if (valor == "C") {
        display = "";
      }

      else {
        display += valor;
      }

    });
  }

  Widget botao(String texto) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => pressionarBotao(texto),
        child: Text(
          texto,
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Calculadora")),
        body: Column(
          children: [

            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.all(20),
              child: Text(
                display,
                style: TextStyle(fontSize: 40),
              ),
            ),

            Row(children: [botao("7"), botao("8"), botao("9"), botao("/")]),
            Row(children: [botao("4"), botao("5"), botao("6"), botao("*")]),
            Row(children: [botao("1"), botao("2"), botao("3"), botao("-")]),
            Row(children: [botao("C"), botao("0"), botao("="), botao("+")]),

          ],
        ),
      ),
    );
  }
}