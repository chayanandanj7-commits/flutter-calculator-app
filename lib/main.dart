import 'package:cal_app/cal_app_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Cal_app_home(), debugShowCheckedModeBanner: false);
  }
}
