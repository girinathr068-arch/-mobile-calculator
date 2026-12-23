
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Calculator(),
  ));
}

class Calculator extends StatefulWidget {
  State<Calculator> createState() => _CalculatorState();
}
class _CalculatorState extends State<Calculator> {
  String display = '0';
  double first = 0;
  String op = '';
  bool next = false;
  void press(String v) {
    setState(() {
      if (v == 'AC') {
        display = '0';
        first = 0;
        op = '';
      } else if (v == 'DEL') {
        display = display.length > 1
            ? display.substring(0, display.length - 1) : '0';
      } else if (v == '=') {
        double second = double.tryParse(display) ?? 0;
        double ans = first;
        if (op == '+') ans += second;
        if (op == '-') ans -= second;
        if (op == '×') ans *= second;
        if (op == '÷') {
          if (second == 0) {
            display = 'Error';
            return;
          }
          ans /= second;
        }
        display = ans.toString();
        op = '';
        next = true;
      } else if (['+', '-', '×', '÷'].contains(v)) {
        first = double.tryParse(display) ?? 0;
        op = v;
        next = true;
      } else {
        if (next || display == '0' || display == 'Error') {
          display = v;
          next = false;
        } else {
          display += v;
        }
      }
    });
  }

  Widget btn(String v) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => press(v),
          style: ElevatedButton.styleFrom(
            backgroundColor: ['AC', 'DEL'].contains(v)
                ? const Color.fromARGB(255, 236, 235, 235)
                : ['+', '-', '×', '÷', '%'].contains(v)
                    ? const Color.fromARGB(255, 241, 238, 238) : Colors.white,
            foregroundColor: Colors.black,
            padding: EdgeInsets.all(18),
          ),
          child: Text(v, style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF202020),
      appBar: AppBar(
        title: Text('My Calculator'),
        backgroundColor: Color(0xFF202020),
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        Expanded(
          child: Container(
            alignment: Alignment.bottomRight,
            padding: EdgeInsets.all(25),
            child: Text(display,
                style: TextStyle(color: Colors.white, fontSize: 40)),
          ),
        ),
        Row(children: ['AC', 'DEL', '%', '÷'].map(btn).toList()),
        Row(children: ['7', '8', '9', '×'].map(btn).toList()),
        Row(children: ['4', '5', '6', '-'].map(btn).toList()),
        Row(children: ['1', '2', '3', '+'].map(btn).toList()),
        Row(children: ['00', '0', '.', '='].map(btn).toList()),
      ]),
    );
  }
}
