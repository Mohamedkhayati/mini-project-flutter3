import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';

void main() => runApp(MaterialApp(
  initialRoute: '/login',
  routes: {
    '/login': (_) => LoginPage(),
    '/register': (_) => RegisterPage(),
    '/home': (_) => HomePage(),
  },
));
