import 'package:flutter/material.dart';

void main() => runApp(StudentFigmaApp());

class StudentFigmaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Figma Management',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 18)),
      ),
      home: LoginScreen(),
    );
  }
}

// LOGIN SCREEN
class LoginScreen extends StatelessWidget {
  final userController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _gradientBackground(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("LOGIN", style: TextStyle(fontSize: 28, color: Colors.white)),
              _styledTextField("Username", userController),
              _styledTextField("Password", passController, obscure: true),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Login →"),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WelcomeScreen())),
              ),
              TextButton(
                child: Text("Register", style: TextStyle(color: Colors.white)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationScreen())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WELCOME SCREEN
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _gradientBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("WELCOME!", style: TextStyle(fontSize: 28, color: Colors.white)),
              ElevatedButton(
                child: Text("Next →"),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DashboardScreen())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// DASHBOARD SCREEN
class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _gradientBackground(
        child: GridView.count(
          crossAxisCount: 2,
          padding: EdgeInsets.all(24),
          children: [
            _buildCard("Registered Units"),
            _buildCard("Online Exams"),
            _buildCard("Announcements"),
            _buildCard("Forums"),
          ],
        ),
      ),
    );
  }
}

// REGISTRATION SCREEN
class RegistrationScreen extends StatelessWidget {
  final nameController = TextEditingController();
  final regController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _gradientBackground(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("REGISTER:", style: TextStyle(fontSize: 28, color: Colors.white)),
              _styledTextField("Name", nameController),
              _styledTextField("Reg No", regController),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Save"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Student Registered!")));
                  Navigator.push(context, MaterialPageRoute(builder: (_) => DashboardScreen()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔧 Helper Widgets
Widget _gradientBackground({required Widget child}) {
  return Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(colors: [Colors.orange, Colors.red], begin: Alignment.topCenter, end: Alignment.bottomCenter),
    ),
    child: child,
  );
}

Widget _styledTextField(String label, TextEditingController controller, {bool obscure = false}) {
  return TextField(
    controller: controller,
    obscureText: obscure,
    decoration: InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white.withOpacity(0.8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}

Widget _buildCard(String title) {
  return Card(
    color: Colors.deepPurpleAccent,
    child: Center(child: Text(title, style: TextStyle(color: Colors.white))),
  );
}