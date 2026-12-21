import 'package:classwork3_flutter/pages/areaofcircle_page.dart';
import 'package:classwork3_flutter/pages/arithimetic_page.dart';
import 'package:classwork3_flutter/pages/simpleinterest_page.dart';
import 'package:classwork3_flutter/pages/studentdetail_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ArithmeticPage()),
                  );
                },
                child: Text("Arithmetic"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SimpleInterestPage(),
                    ),
                  );
                  // Handle button press
                },
                child: Text("Simple Interest"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AreaOfCirclePage()),
                  );
                  // Handle button press
                },
                child: Text("Area of Circle"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentDetailsPage(),
                    ),
                  );
                },
                child: Text("Student Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
