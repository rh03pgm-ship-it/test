import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '電卓',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  @override
  _CalculatorHomeState createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String display = '';
  double? firstNumber;
  String? operation;

  void numClick(String text) {
    setState(() {
      display += text;
    });
  }

  void clear() {
    setState(() {
      display = '';
      firstNumber = null;
      operation = null;
    });
  }

  void operate(String op) {
    setState(() {
      firstNumber = double.tryParse(display);
      operation = op;
      display = '';
    });
  }

  void calculate() {
    double? secondNumber = double.tryParse(display);
    if (firstNumber == null || secondNumber == null || operation == null)
      return;

    double result;
    switch (operation) {
      case '+':
        result = firstNumber! + secondNumber;
        break;
      case '-':
        result = firstNumber! - secondNumber;
        break;
      case '*':
        result = firstNumber! * secondNumber;
        break;
      case '/':
        result = firstNumber! / secondNumber;
        break;
      default:
        return;
    }

    setState(() {
      display = result.toString();
      firstNumber = null;
      operation = null;
    });
  }

  Widget buildButton(String text, Function() onPressed) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(text, style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('電卓')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(24),
              child: Text(display, style: TextStyle(fontSize: 48)),
            ),
          ),
          Row(
            children: [
              buildButton('7', () => numClick('7')),
              buildButton('8', () => numClick('8')),
              buildButton('9', () => numClick('9')),
              buildButton('/', () => operate('/')),
            ],
          ),
          Row(
            children: [
              buildButton('4', () => numClick('4')),
              buildButton('5', () => numClick('5')),
              buildButton('6', () => numClick('6')),
              buildButton('*', () => operate('*')),
            ],
          ),
          Row(
            children: [
              buildButton('1', () => numClick('1')),
              buildButton('2', () => numClick('2')),
              buildButton('3', () => numClick('3')),
              buildButton('-', () => operate('-')),
            ],
          ),
          Row(
            children: [
              buildButton('0', () => numClick('0')),
              buildButton('C', clear),
              buildButton('=', calculate),
              buildButton('+', () => operate('+')),
            ],
          ),
        ],
      ),
    );
  }
}
