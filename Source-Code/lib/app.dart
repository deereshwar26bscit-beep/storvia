import 'package:flutter/material.dart';
import 'screens/home_shell.dart';
import 'screens/splash_screen.dart';
import 'theme/storiva_theme.dart';

/// Root Storiva application widget managing theme mode and splash transition.
class StorivaApp extends StatefulWidget {
  const StorivaApp({super.key});

  @override
  State<StorivaApp> createState() => _StorivaAppState();
}

class _StorivaAppState extends State<StorivaApp> {
  bool _showSplash = true;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Storiva',
      debugShowCheckedModeBanner: false,
      theme: StorivaTheme.light(),
      darkTheme: StorivaTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                onComplete: () => setState(() => _showSplash = false),
              )
            : HomeShell(
                key: const ValueKey('home'),
                isDarkMode: _isDarkMode,
                onToggleTheme: () =>
                    setState(() => _isDarkMode = !_isDarkMode),
              ),
      ),
    );
  }
}
