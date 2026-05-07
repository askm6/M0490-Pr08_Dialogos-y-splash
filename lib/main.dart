import 'package:flutter/material.dart';

import 'routing/app_routes.dart';
import 'routing/routes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi primera app',
      debugShowCheckedModeBanner: false,
      routes: appRoutes,
      initialRoute: Routes.splash,
    );
  }
}
