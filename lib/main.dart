import 'package:flutter/material.dart';
import 'package:voice_conversion/src/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EchoTrans',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      home: const InitialBlankScreen(),
    );
  }
}

class InitialBlankScreen extends AppTheme{
  const InitialBlankScreen({super.key});

  Widget build(BuildContext context){
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('EchoTrans',style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    )
    
  }

}

