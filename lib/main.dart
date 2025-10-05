import 'package:flutter/material.dart';


void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iOS স্টাইল ক্যালকুলেটর',
      themeMode: ThemeMode.system,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: CalculatorUI(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorUI extends StatefulWidget {
  @override
  _CalculatorUIState createState() => _CalculatorUIState();
}

class _CalculatorUIState extends State<CalculatorUI> {
  String display = '0';
  double num1 = 0;
  String operator = '';
  bool shouldClear = false;

  void buttonPressed(String btnText) {
    setState(() {
      if (btnText == 'AC') {
        display = '0';
        num1 = 0;
        operator = '';
        shouldClear = false;
      } else if (btnText == '+' || btnText == '-' || btnText == '×' ||
          btnText == '÷') {
        num1 = double.tryParse(display) ?? 0;
        operator = btnText;
        display = num1.toString();
        btnText;
        shouldClear = true;
      } else if (btnText == '=') {
        double num2 = double.tryParse(display) ?? 0;
        switch (operator) {
          case '+':
            display = (num1 + num2).toString();
            break;
          case '-':
            display = (num1 - num2).toString();
            break;
          case '×':
            display = (num1 * num2).toString();
            break;
          case '÷':
            display = num2 != 0 ? (num1 / num2).toString() : 'Error';
            break;
        }
        operator = '';
        shouldClear = true;
      } else if (btnText == '%') {
        double value = double.tryParse(display) ?? 0;
        display = (value / 100).toString();
      } else {
        if (shouldClear) {
          display = '';
          shouldClear = false;
        }
        if (display == '0' && btnText != '.') {
          display = btnText;
        } else {
          display += btnText;
        }
      }
    });
  }

  Widget buildButton(text, {Color? textColor, Color? bgColor, double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor ?? Colors.grey[800],
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(22),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: TextStyle(fontSize: 26, color: textColor ?? Colors.white),
          ),
        ),
      ),
    );
  }
  Widget buildRow(List<String> buttons, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons.map((text) {
        Color? bgColor;
        Color? textColor;

        if (text == 'AC' || text == '+/-' || text == '%') {
          bgColor = Colors.grey[isDark ? 700 : 300];
          textColor = Colors.black;
        } else if (text == '÷' || text == '×' || text == '-' || text == '+') {
          bgColor = Colors.orange;
        }

        return buildButton(text, textColor: textColor, bgColor: bgColor,);}).toList(),

    );
  }
  Widget buildLastRow(bool isDark) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[isDark ? 700 : 300],
                shape: StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 22),
              ),
              onPressed: () => buttonPressed('0'),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: Text(
                    '0',
                    style: TextStyle(fontSize: 26, color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
        ),
        buildButton('.', bgColor: Colors.grey[isDark ? 700 : 300], textColor: Colors.black),
        buildButton('=', bgColor: Colors.orange),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme
        .of(context)
        .brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display section
            Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Text(
                display,
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w300,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),

            // Button rows
            buildRow(['AC', '+/-', '%', '÷'], isDark),
            buildRow(['7', '8', '9', '×'], isDark),
            buildRow(['4', '5', '6', '-'], isDark),
            buildRow(['1', '2', '3', '+'], isDark),
            buildLastRow(isDark),
          ],
        ),
      ),
    );
  }
}


