import 'package:flutter/material.dart';
import '../../features/landing/landing_page.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/register_page.dart';
import '../../features/home/home_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/landing': (context) => LandingPage(),
  '/login': (context) => LoginPage(),
  '/register': (context) => RegisterPage(),
  '/home': (context) => HomePage(),
};