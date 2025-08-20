import 'package:flutter/material.dart';

void main() {
  dartVariables();
  runApp(MyApp());
}

// Declaration of Variables
void dartVariables() {
  int age = 20;
  double grade = 89.5;
  String name = "Kyle";
  bool isStudent = true;

  // Using Lists and Maps
  List<String> subjects = ["DC101", "CC101", "IM101"];
  Map<String, int> scores = {"DC101": 95, "CC101": 90, "IM101": 98};

  //Using Loops
  print('Counting for loops: ');

  for (int i = 1; i <= 5; i++) {
    print(i);
  }

  print('');
  print('Counting while loops: ');
  int x = 1;
  while (x <= 5) {
    print(x);
    x++;
  }
  // Declaring constants
  final school = "Mater Dei College";
  const pi = 3.1416;

  print('');
  print("Name: $name, Age: $age, Grade: $grade, Is Student: $isStudent");
  print("Subjects: $subjects");
  print("Scores: $scores");
  print("School: $school, Pi: $pi");
}

// Main App
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: PrelimApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PrelimApp extends StatefulWidget {
  @override
  _PrelimAppState createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [HomePage(), SettingsPage()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: const Color.fromARGB(255, 255, 62, 28),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 8, 231, 0),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color.fromARGB(248, 241, 241, 212),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Steps to Set Up Flutter & Dart:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              '''1. Install Flutter SDK\n2. Install Dart SDK\n3. Use VS Code or Android Studio\n4. Run flutter doctor\n5. Create project: flutter create project_name\n6. Open folder\n7. Run: flutter run''',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Text(
              "Flutter is the framework.\nDart is the programming language.",
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Settings Page
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Settings Page",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }
}
