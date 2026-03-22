import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/justice_provider.dart';
import 'screens/landing_screen.dart';

void main() {
  runApp(const JusticeAidApp());
}

class JusticeAidApp extends StatelessWidget {
  const JusticeAidApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JusticeProvider()),
      ],
      child: MaterialApp(
        title: 'Justice Aid - SDG 16',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1976D2), // Blue for justice and trust
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            elevation: 2,
            centerTitle: true,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 3,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        home: const LandingScreen(),
      ),
    );
  }
}
