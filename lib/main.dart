import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalculatorApp',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Variables to store calculator state
  String displayText = '0';
  String firstOperand = '';
  String operator = '';
  String secondOperand = '';
  bool waitingForOperand = false;

  // Function to handle number button presses
  void onNumberPressed(String number) {
    setState(() {
      if (waitingForOperand) {
        displayText = displayText + number;
        waitingForOperand = false;
      } else {
        displayText = displayText == '0' ? number : displayText + number;
      }
    });
  }

  // Function to handle operator button presses
  void onOperatorPressed(String op) {
    setState(() {
      if (firstOperand.isEmpty) {
        firstOperand = displayText;
        displayText = displayText + ' ' + op + ' ';
      } else if (!waitingForOperand) {
        // Calculate if we already have a complete operation
        calculateResult();
        firstOperand = displayText;
        displayText = displayText + ' ' + op + ' ';
      } else {
        // Replace the current operator if user presses another operator
        displayText = firstOperand + ' ' + op + ' ';
      }
      
      operator = op;
      waitingForOperand = true;
    });
  }

  // Function to perform arithmetic calculations
  void calculateResult() {
    if (firstOperand.isEmpty || operator.isEmpty) return;
    
    // Extract the second operand from the display text
    String secondOperand = displayText.split(' ').last;
    
    double num1 = double.parse(firstOperand);
    double num2 = double.parse(secondOperand);
    double result = 0;

    switch (operator) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        // Handle division by zero edge case
        if (num2 == 0) {
          displayText = 'Error';
          clear();
          return;
        }
        result = num1 / num2;
        break;
    }

    // Format result to remove unnecessary decimal places
    if (result == result.roundToDouble()) {
      displayText = result.round().toString();
    } else {
      displayText = result.toString();
    }

    firstOperand = displayText;
    operator = '';
    waitingForOperand = true;
  }

  // Function to handle equals button press
  void onEqualsPressed() {
    setState(() {
      calculateResult();
    });
  }

  // Function to clear the calculator
  void clear() {
    setState(() {
      displayText = '0';
      firstOperand = '';
      operator = '';
      secondOperand = '';
      waitingForOperand = false;
    });
  }

  // Function to create number buttons
  Widget buildNumberButton(String number) {
    return Expanded(
      child: Container(
        height: 70,
        margin: EdgeInsets.all(4),
        child: InkWell(
          onTap: () => onNumberPressed(number),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Function to create operator buttons
  Widget buildOperatorButton(String op) {
    return Expanded(
      child: Container(
        height: 70,
        margin: EdgeInsets.all(4),
        child: InkWell(
          onTap: () => onOperatorPressed(op),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                op,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Function to create the equals button
  Widget buildEqualsButton() {
    return Expanded(
      child: Container(
        height: 70,
        margin: EdgeInsets.all(4),
        child: InkWell(
          onTap: onEqualsPressed,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '=',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Function to create the clear button
  Widget buildClearButton() {
    return Expanded(
      child: Container(
        height: 70,
        margin: EdgeInsets.all(4),
        child: InkWell(
          onTap: clear,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'C',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // Display area
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              color: Colors.black,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  displayText,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          
          // Button area
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // First row: Clear button and operators
                Expanded(
                  child: Row(
                    children: [
                      buildClearButton(),
                      buildOperatorButton('/'),
                      buildOperatorButton('*'),
                      buildOperatorButton('-'),
                    ],
                  ),
                ),
                
                // Second row: 7, 8, 9, +
                Expanded(
                  child: Row(
                    children: [
                      buildNumberButton('7'),
                      buildNumberButton('8'),
                      buildNumberButton('9'),
                      buildOperatorButton('+'),
                    ],
                  ),
                ),
                
                // Third row: 4, 5, 6
                Expanded(
                  child: Row(
                    children: [
                      buildNumberButton('4'),
                      buildNumberButton('5'),
                      buildNumberButton('6'),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.25 - 8,
                      ),
                    ],
                  ),
                ),
                
                // Fourth row: 1, 2, 3, =
                Expanded(
                  child: Row(
                    children: [
                      buildNumberButton('1'),
                      buildNumberButton('2'),
                      buildNumberButton('3'),
                      buildEqualsButton(),
                    ],
                  ),
                ),
                
                // Fifth row: 0
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          height: 70,
                          margin: EdgeInsets.all(4),
                          child: InkWell(
                            onTap: () => onNumberPressed('0'),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '0',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.5 - 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}