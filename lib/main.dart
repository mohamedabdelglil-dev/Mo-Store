import 'package:flutter/material.dart';
import 'models.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AppState appState = AppState();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppStateWidget(
      appState: appState,
      child: Builder(builder: (context) {
        final state = AppStateWidget.of(context);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Shop App',
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.indigo,
            brightness: Brightness.light,
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.indigo,
            brightness: Brightness.dark,
          ),
          themeMode: state.themeMode,
          home: LoginScreen(),
          routes: {
            HomeScreen.routeName: (_) => HomeScreen(),
          },
        );
      }),
    );
  }
}
