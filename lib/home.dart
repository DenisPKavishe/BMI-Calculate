import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formkey = GlobalKey<FormState>();

  final TextEditingController ageController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  double bmi = 0;

  String? numberValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final number = double.tryParse(value);

    if (number == null) {
      return 'Please enter a valid number';
    }

    if (number <= 0) {
      return '$fieldName must be greater than 0';
    }

    return null;
  }

  void calculateBMI() {
    final weight = double.parse(weightController.text);
    final heightCm = double.parse(heightController.text);

    final heightM = heightCm / 100;

    bmi = weight / (heightM * heightM);
  }

  Widget bmiStatus(String title, Color color, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  void dispose() {
    ageController.dispose();
    weightController.dispose();
    heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Age',
                          hintText: 'Enter your age',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) => numberValidator(value, 'Age'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: heightController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Height (cm)',
                          hintText: 'Example: 175',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.height),
                        ),
                        validator: (value) => numberValidator(value, 'Height'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: weightController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Weight (kg)',
                          hintText: 'Example: 70',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.monitor_weight),
                        ),
                        validator: (value) => numberValidator(value, 'Weight'),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        calculateBMI();

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (BuildContext context) {
                            double result = bmi;

                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'BMI Result',
                                    style: TextStyle(
                                      fontSize: 24,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  Text(
                                    result.toStringAsFixed(2),
                                    style: const TextStyle(
                                      color: Color(0xff0049c8),
                                      fontSize: 72,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (result < 18.5)
                                    bmiStatus(
                                      'Under Weight',
                                      Colors.red,
                                      Colors.white,
                                    ),
                                  if (result >= 18.5 && result <= 24.9)
                                    bmiStatus(
                                      'Normal Weight',
                                      Colors.green,
                                      Colors.white,
                                    ),
                                  if (result >= 25 && result <= 29.9)
                                    bmiStatus(
                                      'Over Weight',
                                      Colors.orange,
                                      Colors.black,
                                    ),
                                  if (result >= 30)
                                    bmiStatus(
                                      'Obesity',
                                      Colors.red.shade800,
                                      Colors.white,
                                    ),
                                  const Divider(height: 30),
                                  const Text(
                                    'BMI Categories',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                      'Under Weight : BMI less than 18.5'),
                                  const Text('Normal Weight : BMI 18.5 - 24.9'),
                                  const Text('Over Weight : BMI 25 - 29.9'),
                                  const Text('Obesity : BMI 30 and above'),
                                ],
                              ),
                            );
                          },
                        );
                      }
                    },
                    child: const Text(
                      'Calculate',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}