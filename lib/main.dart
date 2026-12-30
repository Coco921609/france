import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'langues.dart';
import 'presentation.dart';
import 'accueil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // L'application mobile reste en portrait. Le site Web s'adapte librement
  // à la largeur et à l'orientation de l'écran (ordinateur, tablette, mobile).
  if (!kIsWeb) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // Style de la barre d'état
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  // Lecture de l'état enregistré dans SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  final bool isProfileCreated = prefs.getBool('is_profile_created') ?? false;
  final bool hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
  final String userName = prefs.getString('user_name') ?? '';
  final String userLang = prefs.getString('user_lang') ?? 'fr';
  final String userAvatar = prefs.getString('user_avatar') ?? '👨';

  // Récupération de la couleur personnalisée stockée (avec la bonne clé 'user_theme_color')
  final int? userThemeColorValue = prefs.getInt('user_theme_color');
  final Color userThemeColor = userThemeColorValue != null
      ? Color(userThemeColorValue)
      : const Color(0xFF6366F1); // Valeur par défaut correspondant au thème

  // 4. Détermination de l'écran initial selon l'état de l'application :
  // - Si le profil existe déjà -> Accueil
  // - Sinon si la langue a déjà été choisie ou l'onboarding vu -> Présentation (OnboardingScreen)
  // - Sinon (première installation / réinstallation complète) -> Sélection de la langue (LanguageSelectScreen)
  Widget initialScreen;

  if (isProfileCreated) {
    initialScreen = AccueilScreen(
      userName: userName,
      languageCode: userLang,
      selectedAvatar: userAvatar,
      themeColor: userThemeColor, // Transmission de la couleur récupérée
    );
  } else if (hasSeenOnboarding) {
    initialScreen = PresentationScreen(languageCode: userLang);
  } else {
    initialScreen = const LanguesPage(isProfileCreated: false);
  }

  runApp(MyApp(initialScreen: initialScreen));
}

class MyApp extends StatelessWidget {
  final Widget initialScreen;

  const MyApp({super.key, required this.initialScreen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'France Secrète',
      debugShowCheckedModeBanner: false,

      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF07090F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6366F1),
          secondary: Color(0xFFEC4899),
          surface: Color(0xFF131722),
        ),
      ),

      // Sur le Web, on centre l'application dans un cadre lisible sur les
      // grands écrans. Les téléphones et l'application native gardent toute
      // leur largeur disponible.
      builder: (context, child) {
        if (!kIsWeb || child == null) return child ?? const SizedBox.shrink();
        return LayoutBuilder(
          builder: (context, constraints) {
            final double pageWidth = math.min(constraints.maxWidth, 1600.0).toDouble();
            return ColoredBox(
              color: const Color(0xFF07080F),
              child: Center(
                child: SizedBox(
                  width: pageWidth,
                  height: constraints.maxHeight,
                  child: child,
                ),
              ),
            );
          },
        );
      },

      // Page de démarrage dynamique
      home: initialScreen,
    );
  }
}