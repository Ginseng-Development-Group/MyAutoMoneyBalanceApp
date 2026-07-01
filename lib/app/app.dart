import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class MyAutoMoneyBalanceApp extends StatelessWidget {
  const MyAutoMoneyBalanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Auto Money',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      routerConfig: appRouter,
    );
  }
}
