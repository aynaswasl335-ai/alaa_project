import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart'; // تم تعطيله مؤقتًا
import 'package:flutter_localizations/flutter_localizations.dart';
import 'Splash_Screen.dart';
import 'Login_Screen.dart';
import 'Register_Screen.dart';
import 'EmailVerificationScreen.dart';
import 'Main_Screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- تم تعطيل تهيئة Firebase مؤقتًا ---
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'منصة رصد',
      debugShowCheckedModeBanner: false,

      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar', ''),
      ],
      locale: const Locale('ar', ''),

      themeMode: ThemeMode.light,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),

      // --- إدارة التنقل بين الشاشات (Routing) ---
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/verify-email': (context) => const EmailVerificationScreen(),
        '/main': (context) => const MainScreen(),
      },
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    var baseTheme = ThemeData(
      brightness: brightness,
      fontFamily: 'Tajawal',
      useMaterial3: true,
    );

    bool isDark = brightness == Brightness.dark;
    Color primaryColor = const Color(0xFF4A90E2);
    Color scaffoldBackgroundColor = isDark ? const Color(0xFF121212) : const Color(0xFFF5F5F5);
    Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return baseTheme.copyWith(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      cardColor: cardColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: brightness,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
