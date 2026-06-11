import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' as material;
import 'package:livink/theme.dart';
import 'package:livink/view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return material.MaterialApp(
      title: 'Livink',
      theme: material.ThemeData(
        colorScheme: material.ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B6B),
        ),
      ),
      builder: (context, child) => CupertinoTheme(
        data: LivTheme.getThemeData(),
        child: child!,
      ),
      home: const ProductSearchView(),
    );
  }
}
