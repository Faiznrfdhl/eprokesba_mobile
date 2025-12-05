import 'package:flutter/material.dart';
import 'core/routing/app_routing.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce AApp',
      routes: appRoutes,
    );
  }
}
