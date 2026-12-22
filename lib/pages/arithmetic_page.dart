import 'package:flutter/material.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final firstController = TextEditingController();
  final secondController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String result = '0';

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  void calculate(String operator) {
    if (!formKey.currentState!.validate()) return;
    final first = double.parse(firstController.text);
    final second = double.parse(secondController.text);
    if (operator == '/' && second == 0) {
      setState(() => result = 'Cannot divide by zero');
      return;
    }
    final answer = switch (operator) {
      '+' => first + second,
      '-' => first - second,
      '*' => first * second,
      _ => first / second,
    };
    setState(() => result = answer.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic'), centerTitle: true),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _numberField(firstController, 'First Number'),
              const SizedBox(height: 8),
              _numberField(secondController, 'Second Number'),
              const SizedBox(height: 12),
              Wrap(spacing: 8, children: [
                for (final op in ['+', '-', '*', '/'])
                  ElevatedButton(onPressed: () => calculate(op), child: Text(op)),
              ]),
              const SizedBox(height: 12),
              Text('Result: $result', style: const TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: (value) => value == null || double.tryParse(value) == null
          ? 'Please enter a number'
          : null,
    );
  }
}
