import 'package:flutter_application_4/view/widgets/custom_btn.dart';
import 'package:flutter/material.dart';

class BtnTestScreen extends StatefulWidget {
  BtnTestScreen({super.key});

  @override
  State<BtnTestScreen> createState() => _BtnTestScreenState();
}

class _BtnTestScreenState extends State<BtnTestScreen> {
  String displayText = "0";

  double firstNumber = 0;
  double secondNumber = 0;

  String operation = "";

  void numberPressed(String number) {
    setState(() {
      if (displayText == "0") {
        displayText = number;
      } else {
        displayText = displayText + number;
      }
    });
  }


  void decimalPressed() {
    setState(() {
      if (!displayText.contains(".")) {
        displayText = displayText + ".";
      }
    });
  }

  void operationPressed(String op) {
    firstNumber = double.parse(displayText);
    operation = op;

    setState(() {
      displayText = "0";
    });
  }

  void equalPressed() {
    secondNumber = double.parse(displayText);

    double result = 0;

    if (operation == "+") {
      result = firstNumber + secondNumber;
    } else if (operation == "-") {
      result = firstNumber - secondNumber;
    } else if (operation == "x") {
      result = firstNumber * secondNumber;
    } else if (operation == "÷") {
      if (secondNumber == 0) {
        setState(() {
          displayText = "Error";
        });
        return;
      }

      result = firstNumber / secondNumber;
    }

    setState(() {
      if (result == result.toInt()) {
        displayText = result.toInt().toString();
      } else {
        displayText = result.toString();
      }
    });
  }

  void clearOne() {
    setState(() {
      if (displayText.length > 1) {
        displayText = displayText.substring(
          0,
          displayText.length - 1,
        );
      } else {
        displayText = "0";
      }
    });
  }

  void clearAll() {
    setState(() {
      displayText = "0";
      firstNumber = 0;
      secondNumber = 0;
      operation = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.orange,
        title: Text(
          "Calculator".toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),

        child: Column(
          children: [

            // Display
            Container(
              color: Colors.black,
              height: 250,
              width: double.infinity,
              alignment: Alignment.bottomRight,

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Text(
                  displayText,
                  maxLines: 1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 46,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            // Row 1
            Row(
              children: [
                customBtn(
                  btnVar: "AC",
                  onTapFunction: clearAll,
                  btnColor: Colors.blueGrey,
                ),

                customBtn(
                  btnVar: "C",
                  onTapFunction: clearOne,
                  btnColor: Colors.blueGrey,
                ),

                customBtn(
                  btnVar: "+/-",
                  onTapFunction: () {},
                  btnColor: Colors.blueGrey,
                ),

                customBtn(
                  btnVar: "÷",
                  onTapFunction: () {
                    operationPressed("÷");
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            // Row 2
            Row(
              children: [
                customBtn(
                  btnVar: "7",
                  onTapFunction: () {
                    numberPressed("7");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "8",
                  onTapFunction: () {
                    numberPressed("8");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "9",
                  onTapFunction: () {
                    numberPressed("9");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "x",
                  onTapFunction: () {
                    operationPressed("x");
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            // Row 3
            Row(
              children: [
                customBtn(
                  btnVar: "4",
                  onTapFunction: () {
                    numberPressed("4");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "5",
                  onTapFunction: () {
                    numberPressed("5");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "6",
                  onTapFunction: () {
                    numberPressed("6");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "-",
                  onTapFunction: () {
                    operationPressed("-");
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            // Row 4
            Row(
              children: [
                customBtn(
                  btnVar: "1",
                  onTapFunction: () {
                    numberPressed("1");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "2",
                  onTapFunction: () {
                    numberPressed("2");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "3",
                  onTapFunction: () {
                    numberPressed("3");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "+",
                  onTapFunction: () {
                    operationPressed("+");
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            // Row 5
            Row(
              children: [
                customBtn(
                  isStadium: true,
                  btnVar: "0",
                  onTapFunction: () {
                    numberPressed("0");
                  },
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: ".",
                  onTapFunction: decimalPressed,
                  btnColor: Colors.grey,
                ),

                customBtn(
                  btnVar: "=",
                  onTapFunction: equalPressed,
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),
          ],
        ),
      ),
    );
  }
}