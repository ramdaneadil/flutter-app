import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

// Note: flutter_gen is automatically generated when building. 
// Run `flutter pub get` and `flutter gen-l10n` to generate it.
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'config/routes.dart';
import 'config/theme.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const OliveCareApp(),
    ),
  );
}

class OliveCareApp extends StatelessWidget {
  const OliveCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'OliveCare',
      debugShowCheckedModeBanner: false,
      theme: OliveTheme.lightTheme,
      localizationsDelegates: const [
        // AppLocalizations.delegate, // Uncomment after generation
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr', ''),
        Locale('en', ''),
      ],
      routerConfig: appRouter,
    );
  }
}
