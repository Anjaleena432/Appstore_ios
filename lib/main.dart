import 'package:appstore_ios/screens/home_screens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(theme: CupertinoThemeData(
        brightness: Brightness.light, // ✅ FORCE LIGHT MODE
      ),
      home:HomeScreens() ,

    );
  }
}