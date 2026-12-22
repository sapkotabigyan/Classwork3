import 'package:flutter/material.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final principalController = TextEditingController();
  final rateController = TextEditingController();
  final timeController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double result = 0;

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  Widget numberField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: (value) => value == null || double.tryParse(value) == null
          ? 'Please enter $label'
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest'), centerTitle: true),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            numberField(principalController, 'Principal Amount'),
            const SizedBox(height: 8),
            numberField(rateController, 'Rate of Interest'),
            const SizedBox(height: 8),
            numberField(timeController, 'Time in Years'),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final principal = double.parse(principalController.text);
                    final rate = double.parse(rateController.text);
                    final time = double.parse(timeController.text);
                    setState(() => result = principal * rate * time / 100);
                  }
                },
                child: const Text('Calculate'),
              ),
            ),
            const SizedBox(height: 12),
            Text('Simple Interest: $result', style: const TextStyle(fontSize: 20)),
          ]),
        ),
      ),
    );
  }
}
