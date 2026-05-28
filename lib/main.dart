import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Calculator(),
    debugShowCheckedModeBanner: false,
  ));
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  // State variables must be placed here so they persist between builds
  String input = "0";
  String calvalue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    // Dynamic sizing calculation for buttons
    double size = (MediaQuery.of(context).size.width - 60) / 4;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Calculator", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
      ),
      body: Column(
        children: [
          // Display Screen
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                input,
                style: const TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),
          ),
          
          // Buttons Layout
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton("7", Colors.grey[800]!, size),
                    buildButton("8", Colors.grey[800]!, size),
                    buildButton("9", Colors.grey[800]!, size),
                    buildButton("/", Colors.orange, size),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton("4", Colors.grey[800]!, size),
                    buildButton("5", Colors.grey[800]!, size),
                    buildButton("6", Colors.grey[800]!, size),
                    buildButton("*", Colors.orange, size),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton("1", Colors.grey[800]!, size),
                    buildButton("2", Colors.grey[800]!, size),
                    buildButton("3", Colors.grey[800]!, size),
                    buildButton("-", Colors.orange, size),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton("0", Colors.grey[800]!, size),
                    buildButton(".", Colors.grey[800]!, size),
                    buildButton("=", Colors.orange, size),
                    buildButton("+", Colors.orange, size),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildButton("clear", Colors.red, (size * 2) + 10),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Button Builder Helper Method
  Widget buildButton(String text, Color color, double buttonWidth) {
    return InkWell(
      onTap: () {
        setState(() {
          if (text == "clear") {
            input = "0";
            calvalue = "";
            operator = "";
          } 
          else if (text == "+" || text == "-" || text == "*" || text == "/") {
            calvalue = input;
            operator = text;
            input = "0";
          } 
          else if (text == "=") {
            if (calvalue.isEmpty || operator.isEmpty) return;
            
            double calc = double.parse(calvalue);
            double iv = double.parse(input);
            
            if (operator == "+") {
              input = (calc + iv).toString();
            } else if (operator == "-") {
              input = (calc - iv).toString();
            } else if (operator == "*") {
              input = (calc * iv).toString();
            } else if (operator == "/") {
              input = iv != 0 ? (calc / iv).toString() : "Error";
            }
            
            // Clean up trailing .0 if it's an integer result
            if (input.endsWith(".0")) {
              input = input.substring(0, input.length - 2);
            }
            
            operator = "";
            calvalue = "";
          } 
          else {
            // Typing numbers
            if (input == "0" && text != ".") {
              input = text;
            } else {
              input += text;
            }
          }
        });
      },
      child: Container(
        height: 70,
        width: buttonWidth,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}