import 'package:flutter/material.dart';

import 'home/presentation/home_page.dart';
import 'utils/constant.dart';
import 'utils/theme.dart';

void main() {
  runApp(const GestStockApp());
}

class GestStockApp extends StatelessWidget {
  const GestStockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}
