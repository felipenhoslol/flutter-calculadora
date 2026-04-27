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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String _display = '0';
  double _primeiroNumero = 0;
  String _operacao = '';
  bool _limparDisplay = false;

  void _pressionarBotao(String valor) {
    setState(() {
      if (valor == 'C') {
        _display = '0';
        _primeiroNumero = 0;
        _operacao = '';
        _limparDisplay = false;
      } else if (valor == '+' || valor == '-' || valor == '*' || valor == '/') {
        _primeiroNumero = double.tryParse(_display) ?? 0;
        _operacao = valor;
        _limparDisplay = true;
      } else if (valor == '=') {
        double segundoNumero = double.tryParse(_display) ?? 0;
        double resultado = 0;

        if (_operacao == '+') {
          resultado = _primeiroNumero + segundoNumero;
        } else if (_operacao == '-') {
          resultado = _primeiroNumero - segundoNumero;
        } else if (_operacao == '*') {
          resultado = _primeiroNumero * segundoNumero;
        } else if (_operacao == '/') {
          if (segundoNumero != 0) {
            resultado = _primeiroNumero / segundoNumero;
          } else {
            _display = 'Erro';
            _limparDisplay = true;
            return;
          }
        } else {
          return; // Nenhuma operação selecionada
        }

        // Formata o resultado para remover o .0 se for número inteiro
        String resultadoStr = resultado.toString();
        if (resultadoStr.endsWith('.0')) {
          resultadoStr = resultadoStr.substring(0, resultadoStr.length - 2);
        }

        _display = resultadoStr;
        _operacao = '';
        _limparDisplay = true;
      } else {
        // Se pressionou um número
        if (_display == '0' || _display == 'Erro' || _limparDisplay) {
          _display = valor;
          _limparDisplay = false;
        } else {
          _display += valor;
        }
      }
    });
  }

  Widget _construirBotao(String texto, {Color? corTexto, Color? corFundo}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(24),
            backgroundColor: corFundo ?? Colors.white,
            foregroundColor: corTexto ?? Colors.black87,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () => _pressionarBotao(texto),
          child: Text(
            texto,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora Real'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          // Tela do Resultado
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(32),
              alignment: Alignment.bottomRight,
              child: Text(
                _display,
                style: const TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          // Teclado
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _construirBotao('7'),
                    _construirBotao('8'),
                    _construirBotao('9'),
                    _construirBotao('/', corTexto: Colors.white, corFundo: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _construirBotao('4'),
                    _construirBotao('5'),
                    _construirBotao('6'),
                    _construirBotao('*', corTexto: Colors.white, corFundo: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _construirBotao('1'),
                    _construirBotao('2'),
                    _construirBotao('3'),
                    _construirBotao('-', corTexto: Colors.white, corFundo: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _construirBotao('C', corTexto: Colors.white, corFundo: Colors.red),
                    _construirBotao('0'),
                    _construirBotao('=', corTexto: Colors.white, corFundo: Colors.green),
                    _construirBotao('+', corTexto: Colors.white, corFundo: Colors.orange),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
