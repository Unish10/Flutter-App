import 'package:classwork3_flutter/widgets/my_textformfiled_widgets.dart';
import 'package:material_ui/material_ui.dart';


class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  double _result = 0;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(title: const Text('Simple Interest'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidgets(
                  controller: _principalController,
                  labelText: "Enter Principal Ammount",
                  errorText: "Please enter principal",
                ),
                const SizedBox(height: 8),
                MyTextFormFieldWidgets(
                  controller: _rateController,
                  labelText: "Enter Annual Inerest Rate",
                  errorText: "Please enter rate",
                ),
                const SizedBox(height: 8),
                MyTextFormFieldWidgets(
                  controller: _timeController,
                  labelText: "Enter Time in Years",
                  errorText: "Please enter year",
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final principal = double.parse(
                          _principalController.text.trim(),
                        );
                        final rate = double.parse(_rateController.text.trim());
                        final time = double.parse(_timeController.text.trim());
                        setState(() => _result = principal * rate * time / 100);
                      }
                    },
                    child: const Text('Calculate Simple Interest'),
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
