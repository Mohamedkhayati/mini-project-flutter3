import 'package:flutter/material.dart';
import '../services/api_service.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool loginError = false;

  void login() async {
    final api = ApiService();
    final token = await api.login(usernameController.text, passwordController.text);
    if (token != null) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() {
        loginError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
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
            ElevatedButton(onPressed: login, child: Text("Login")),
            if (loginError)
              Padding(
                padding: EdgeInsets.all(8),
                child: Text("Login failed!", style: TextStyle(color: Colors.red)),
              ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
              child: Text("New? Register here"),
            )
          ],
        ),
      ),
    );
  }
}
