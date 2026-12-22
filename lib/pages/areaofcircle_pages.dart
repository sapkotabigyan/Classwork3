import 'package:flutter/material.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final radiusController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double result = 0;

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle'), centerTitle: true),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            TextFormField(
              controller: radiusController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Radius', border: OutlineInputBorder()),
              validator: (value) => value == null || double.tryParse(value) == null
                  ? 'Please enter a radius'
                  : null,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final radius = double.parse(radiusController.text);
                    setState(() => result = 3.14 * radius * radius);
                  }
                },
                child: const Text('Calculate'),
              ),
            ),
            const SizedBox(height: 12),
            Text('Area: $result', style: const TextStyle(fontSize: 20)),
          ]),
        ),
      ),
    );
  }
}
