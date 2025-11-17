import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text("Custom buttons")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomWidget(buttonLabel: ""),
            SizedBox(height: 20),
            CustomWidget(buttonLabel: ""),
            SizedBox(height: 20),
            CustomWidget(buttonLabel: ""),
            SizedBox(height: 20),
            CustomWidget(buttonLabel: ""),
          ],
        ),
      ),
    ),
  ),
);

class CustomWidget extends StatefulWidget {
  final String buttonLabel;
  const CustomWidget({super.key, required this.buttonLabel});

  @override
  State<CustomWidget> createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  bool isSelected = false;

  String get buttonText {
    if (isSelected) {
      return "Selected";
    } else {
      return "Not selected";
    }
  }

  Color get textColor {
    if (isSelected) {
      return Colors.white;
    } else {
      return Colors.black;
    }
  }

  Color get backgroundColor {
    if (isSelected) {
      return Colors.blue[500]!;
    } else {
      return Colors.blue[50]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        onPressed: () => {
          setState(() {
            isSelected = !isSelected;
          }),
        },
        style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        child: Center(
          child: Text(buttonText, style: TextStyle(color: textColor)),
        ),
      ),
    );
  }
}

// answer
// The goal of SizeBox here is to set the width and height of the ElevatedButton.
// The goal od ElevatedButton is to create a button that can be pressed, with the text "Not Selected" centered inside it.
