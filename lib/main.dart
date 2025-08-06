import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Colorful Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _output = '0';
  String _input = '';
  double _num1 = 0;
  double _num2 = 0;
  String _operand = '';
  bool _operandPressed = false;

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _output = '0';
        _input = '';
        _num1 = 0;
        _num2 = 0;
        _operand = '';
        _operandPressed = false;
      } else if (buttonText == '+' || 
                 buttonText == '-' || 
                 buttonText == '×' || 
                 buttonText == '÷') {
        if (_input.isNotEmpty) {
          _num1 = double.parse(_input);
          _operand = buttonText;
          _operandPressed = true;
          _output = _input + ' ' + buttonText;
          _input = '';
        }
      } else if (buttonText == '=') {
        if (_input.isNotEmpty && _operand.isNotEmpty) {
          _num2 = double.parse(_input);
          
          switch (_operand) {
            case '+':
              _input = (_num1 + _num2).toString();
              break;
            case '-':
              _input = (_num1 - _num2).toString();
              break;
            case '×':
              _input = (_num1 * _num2).toString();
              break;
            case '÷':
              if (_num2 != 0) {
                _input = (_num1 / _num2).toString();
              } else {
                _input = 'Error';
              }
              break;
          }
          
          _operand = '';
          _num1 = 0;
          _num2 = 0;
          _operandPressed = false;
          _output = _input;
        }
      } else if (buttonText == '±') {
        if (_input.isNotEmpty) {
          if (_input.startsWith('-')) {
            _input = _input.substring(1);
          } else {
            _input = '-' + _input;
          }
          _output = _input;
        }
      } else if (buttonText == '.') {
        if (!_input.contains('.')) {
          _input = _input.isEmpty ? '0.' : _input + '.';
          _output = _input;
        }
      } else {
        if (_operandPressed) {
          _output = buttonText;
          _operandPressed = false;
        } else {
          _output = (_input == '0' ? '' : _input) + buttonText;
        }
        _input = _output;
      }
    });
  }

  Widget _buildButton(String buttonText, Color buttonColor, Color textColor) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(buttonText),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.0),
            ),
            padding: const EdgeInsets.all(22.0),
          ),
          child: Text(
            buttonText,
            style: const TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF22252D),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16.0),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Colorful Calculator',
                    style: TextStyle(
                      fontSize: 24.0, 
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16.0),
                alignment: Alignment.bottomRight,
                child: Text(
                  _output,
                  style: const TextStyle(
                    fontSize: 60.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF292D36),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildButton('C', const Color(0xFFFF5C5C), Colors.white),
                      _buildButton('±', const Color(0xFF26F4CE), Colors.black),
                      _buildButton('÷', const Color(0xFF26F4CE), Colors.black),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('7', const Color(0xFF343A40), Colors.white),
                      _buildButton('8', const Color(0xFF343A40), Colors.white),
                      _buildButton('9', const Color(0xFF343A40), Colors.white),
                      _buildButton('×', const Color(0xFF26F4CE), Colors.black),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('4', const Color(0xFF343A40), Colors.white),
                      _buildButton('5', const Color(0xFF343A40), Colors.white),
                      _buildButton('6', const Color(0xFF343A40), Colors.white),
                      _buildButton('-', const Color(0xFF26F4CE), Colors.black),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('1', const Color(0xFF343A40), Colors.white),
                      _buildButton('2', const Color(0xFF343A40), Colors.white),
                      _buildButton('3', const Color(0xFF343A40), Colors.white),
                      _buildButton('+', const Color(0xFF26F4CE), Colors.black),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('0', const Color(0xFF343A40), Colors.white),
                      _buildButton('.', const Color(0xFF343A40), Colors.white),
                      _buildButton('=', const Color(0xFFFF9500), Colors.white),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
