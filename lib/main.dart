import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/ui/NavBar.dart';
import 'package:untitled6/ui/authHandler.dart';
import 'added/introScreen.dart';
import 'added/loginScreen.dart';
import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  String? savedLocale = prefs.getString('language') ?? 'en';
  String? token = await getStoredToken();
  print("tokennnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn$token");

  runApp(
    App(savedLanguageCode: savedLocale!, Token: token),
  );
}

Future<String?> getStoredToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('fcm_token');
}

class App extends StatelessWidget {
  final String? Token;
  final String savedLanguageCode;
  const App({required this.savedLanguageCode, required this.Token});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LanguageCubit(savedLanguageCode),
      child: Project1(),
    );
  }
}

class Project1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final locale = BlocProvider.of<LanguageCubit>(context).state;
    return MaterialApp(
      locale: locale,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: HomeScreen(Index: 0),
    );
  }
}

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit(String initialLanguageCode)
      : super(Locale(initialLanguageCode));

  void switchLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('language', languageCode);
    emit(Locale(languageCode));
  }

  bool isArabic() {
    return Intl.getCurrentLocale() == 'ar';
  }

}
