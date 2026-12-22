import 'package:flutter/material.dart';
import 'arithmetic_page.dart';
import 'areaofcircle_pages.dart';
import 'simpleintrest_pages.dart';
import 'studentdetails_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classwork 3'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _pageButton(context, 'Arithmetic', const ArithmeticPage()),
            _pageButton(context, 'Area of Circle', const AreaOfCirclePage()),
            _pageButton(context, 'Simple Interest', const SimpleInterestPage()),
            _pageButton(context, 'Student Details', const StudentDetailsPage()),
          ],
        ),
      ),
    );
  }

  Widget _pageButton(BuildContext context, String title, Widget page) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          ),
          child: Text(title),
        ),
      ),
    );
  }
}
