import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(BMICalculator());
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Color(0xfff4f4f4),
          appBarTheme: AppBarTheme(
            color: Color(0xfff4f4f4),
          )),
    );
  }
}