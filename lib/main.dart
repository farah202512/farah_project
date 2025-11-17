import 'package:flutter/material.dart';
import 'complete_form_page.dart'; // ← استدعاء صفحة الواجهة

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CompleteFormPage(), // ← هنا نشغل الواجهة الجديدة
    );
  }
}