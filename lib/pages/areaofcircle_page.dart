import 'dart:math';

import 'package:classwork3_flutter/widgets/my_textformfiled_widgets.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _radiusController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  double _result = 0;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[100],
      appBar: AppBar(title: const Text('Area of Circle'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidgets(
                  controller: _radiusController,
                  labelText: "Enter Radius",
                  errorText: "Please enter radius",
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final radius = double.parse(
                          _radiusController.text.trim(),
                        );
                        setState(() => _result = pi * radius * radius);
                      }
                    },
                    child: const Text('Calculate Area'),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Result : ${_result.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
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
