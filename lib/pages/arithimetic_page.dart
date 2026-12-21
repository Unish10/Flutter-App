import 'package:classwork3_flutter/models/arithimetic_model.dart';
import 'package:classwork3_flutter/widgets/my_button_widgets.dart';
import 'package:classwork3_flutter/widgets/my_textformfiled_widgets.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;

  final _gap = SizedBox(height: 8);

  //validation
  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Fields cannot be empty";
    }
    return null;
  }

  // Operation calculation
  void calculate(String operator) {
    if (!_globalkey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    final ArithimeticModel arithimeticModel = ArithimeticModel(
      first: first,
      second: second,
    );

    final answer = arithimeticModel.calculate(operator);

    setState(() {
      if (answer == null) {
        result = operator == "/" ? "cannot divide by zero" : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  // Key
  final _globalkey = GlobalKey<FormState>();

  // controller
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(title: Text("Arithmetic Operations"), centerTitle: true),
      body: Form(
        key: _globalkey,
        child: Padding(
          padding: .all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidgets(
                  controller: firstController,
                  labelText: "Enter first no",
                  errorText: "Please enter first number",
                  isObscure: false,
                ),
                _gap,
                MyTextFormFieldWidgets(
                  controller: secondController,
                  labelText: "Enter second no",
                  errorText: "PLease enter second number",
                ),
                MyButtonWidget(text: "Add", onPressed: () => calculate('+')),
                _gap,
                MyButtonWidget(
                  text: "Subtract",
                  onPressed: () => calculate('-'),
                ),
                _gap,
                MyButtonWidget(
                  text: "Multiply",
                  onPressed: () => calculate('*'),
                ),
                _gap,
                MyButtonWidget(text: "Divide", onPressed: () => calculate('/')),
                _gap,
                Text(
                  "Result: $result",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
