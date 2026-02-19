import 'package:flutter/material.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const TadipaarApp());
}

class TadipaarApp extends StatelessWidget {
  const TadipaarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tadipaar',
      debugShowCheckedModeBanner: false,

      // 🚀 App starts from DCP Login screen
      initialRoute: AppRoutes.login,

      // 🧭 Centralized route management
      routes: AppRoutes.routes,
    );
  }
}
