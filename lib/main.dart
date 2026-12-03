import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BayamCheckApp());
}

class BayamCheckApp extends StatelessWidget {
  const BayamCheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    const forestDark = Color(0xFF143628);
    const warmStone = Color(0xFFF4F1EA);

    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BayamCheck',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: warmStone,
        textTheme: baseTextTheme.apply(
          bodyColor: const Color(0xFF1A241E),
          displayColor: const Color(0xFF143628),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: forestDark,
          primary: forestDark,
          secondary: const Color(0xFFC85A32),
          surface: warmStone,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: warmStone,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: GoogleFonts.plusJakartaSans(
            color: forestDark,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          iconTheme: const IconThemeData(color: forestDark),
        ),
      ),
      home: const MainShellScreen(),
    );
  }
}