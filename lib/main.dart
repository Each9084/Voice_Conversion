import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voice_conversion/src/core/theme/app_theme.dart';

void main() {


  /*
  *
main()
 |
 |
初始化 Flutter 引擎
 |
 |
runApp()
 |
 |
ProviderScope
 |
 |
MyApp
 |
 |
MaterialApp
 |
 |
Home Page
  * */



  //这个要再启动前 完成所有底层 的必要初始化
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
      //通过provider进行包裹 实现状态管理
      const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voice_Conversion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      home: const InitialBlankScreen(),
    );
  }
}

class InitialBlankScreen extends StatelessWidget {
  const InitialBlankScreen({super.key});

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Voice_Conversion',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(child: Text("芜湖 起飞 飞!", style: theme.textTheme.bodyLarge)),
    );
  }
}
