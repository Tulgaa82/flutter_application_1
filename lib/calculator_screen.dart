import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = '0';
  List<String> history = [];

  String input = '';

void buttonPressed(String value) {
  setState(() {
    if (value == 'CLEAR') {
      input = '';
      output = '0';
    } else if (value == '=') {
      try {
        // simple calculation (зөвхөн + ажиллана жишээ)
        List<String> parts = input.split('+');
        int result = 0;

        for (var p in parts) {
          result += int.parse(p);
        }

        output = result.toString();
        history.add('$input = $output');
      } catch (e) {
        output = 'Error';
      }
    } else {
      input += value;
      output = input;
    }
  });
}

  Widget buildButton(String text) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => buttonPressed(text),
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/history',
                arguments: history,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                output,
                style: const TextStyle(fontSize: 40),
              ),
            ),
          ),
          Column(
            children: [
              Row(children: [buildButton('7'), buildButton('8'), buildButton('9'), buildButton('/')]),
              Row(children: [buildButton('4'), buildButton('5'), buildButton('6'), buildButton('*')]),
              Row(children: [buildButton('1'), buildButton('2'), buildButton('3'), buildButton('-')]),
              Row(children: [buildButton('0'), buildButton('00'), buildButton('.'), buildButton('+')]),
              Row(children: [buildButton('CLEAR'), buildButton('=')]),
            ],
          )
        ],
      ),
    );
  }
}