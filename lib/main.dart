import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'constants/colors.dart';
import 'screens/game_setup_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const TheLazyProgrammerApp());
}

class TheLazyProgrammerApp extends StatelessWidget {
  const TheLazyProgrammerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheLazyProgrammer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kFelt,
        colorScheme: const ColorScheme.dark(primary: kGold),
      ),
      home: const GameSetupScreen(),
    );
  }
}
