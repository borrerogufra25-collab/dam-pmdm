import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

const Color colorPantalla = Color.fromARGB(255, 173, 189, 197);
const Color colorFondoTeclado = Color(0xFF555555);
const Color colorNumero = Color(0xFF757575);
const Color colorOperador = Color(0xFF3C3C3C);
const Color colorBorrar = Color(0xFFE07A6B);

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorPantalla,
        elevation: 0,
        title: const Text('Calculadora'),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: colorPantalla,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: const Text(
                '0',
                style: TextStyle(fontSize: 45, color: Colors.black54),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              color: colorFondoTeclado,
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: 'Ans', color: colorOperador),
                        ),
                        Expanded(
                          child: Boton(texto: '%', color: colorOperador),
                        ),
                        Expanded(
                          child: Boton(texto: 'CE', color: colorBorrar),
                        ),
                        Expanded(
                          child: Boton(texto: 'AC', color: colorBorrar),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: '7', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '8', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '9', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '÷', color: colorOperador),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: '4', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '5', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '6', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '×', color: colorOperador),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: '1', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '2', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '3', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '−', color: colorOperador),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: '0', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '00', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '.', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '+', color: colorOperador),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Boton(texto: '000', color: colorNumero),
                        ),
                        Expanded(
                          child: Boton(texto: '(', color: colorOperador),
                        ),
                        Expanded(
                          child: Boton(texto: ')', color: colorOperador),
                        ),
                        Expanded(
                          child: Boton(texto: '=', color: colorOperador),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Boton extends StatelessWidget {
  final String texto;
  final Color color;

  const Boton({super.key, required this.texto, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
