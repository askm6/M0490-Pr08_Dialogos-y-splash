import 'package:flutter/material.dart';

import 'package:pr08_dialogos_y_splash/models/city.dart';
import 'package:pr08_dialogos_y_splash/routing/routes.dart';
import 'package:pr08_dialogos_y_splash/screens/vista_a.dart';
import 'package:pr08_dialogos_y_splash/screens/vista_b.dart';
import 'package:pr08_dialogos_y_splash/screens/vista_c.dart';
import 'package:pr08_dialogos_y_splash/screens/splash_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  Routes.splash: (context) => const SplashPage(),

  Routes.login: (context) => const VistaA(),

  Routes.cities: (context) {
    final username = ModalRoute.of(context)!.settings.arguments as String;

    return VistaB(username: username);
  },

  Routes.detail: (context) {
    final city = ModalRoute.of(context)!.settings.arguments as City;

    return VistaC(city: city);
  },
};
