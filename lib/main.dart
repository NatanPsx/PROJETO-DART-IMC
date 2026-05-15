import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  TextEditingController pesoController = TextEditingController();
  TextEditingController alturaController = TextEditingController();

  String infoText = "Informe seus dados";

  void calcularIMC() {

    // VERIFICA CAMPOS VAZIOS
    if (pesoController.text.isEmpty ||
        alturaController.text.isEmpty) {

      setState(() {
        infoText = "Preencha todos os campos!";
      });

      return;
    }

    double peso = double.parse(pesoController.text);
    double altura = double.parse(alturaController.text) / 100;

    double imc = peso / (altura * altura);

    setState(() {

      if (imc < 18.6) {
        infoText = "Abaixo do peso";

      } else if (imc < 24.9) {
        infoText = "Peso ideal";

      } else if (imc < 29.9) {
        infoText = "Levemente acima do peso";

      } else if (imc < 34.9) {
        infoText = "Obesidade Grau 1";

      } else if (imc < 39.9) {
        infoText = "Obesidade Grau 2";

      } else {
        infoText = "Obesidade Grau 3";
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Calculadora IMC"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: pesoController,

              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),

              // NÃO PERMITE TEXTO
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'[0-9.]'),
                ),
              ],

              decoration: const InputDecoration(
                labelText: "Peso",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: alturaController,

              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),

              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'[0-9.]'),
                ),
              ],

              decoration: const InputDecoration(
                labelText: "Altura",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularIMC,
              child: const Text("Calcular"),
            ),

            const SizedBox(height: 20),

            Text(
              infoText,
              style: const TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}