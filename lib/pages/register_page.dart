import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool registerError = false;
  bool registerSuccess = false;

  void register() async {
    final api = ApiService();
    final success = await api.register(
      usernameController.text, passwordController.text,
    );
    setState(() {
      registerError = !success;
      registerSuccess = success;
    });
    if (success) {
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacementNamed(context, '/login');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            SizedBox(height: 16),
            ElevatedButton(onPressed: register, child: Text("Register")),
            if (registerError)
              Padding(
                padding: EdgeInsets.all(8),
                child: Text("Registration failed!", style: TextStyle(color: Colors.red)),
              ),
            if (registerSuccess)
              Padding(
                padding: EdgeInsets.all(8),
                child: Text("Registration successful!", style: TextStyle(color: Colors.green)),
              ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: Text("Already registered? Login"),
            )
          ],
        ),
      ),
    );
  }
}
