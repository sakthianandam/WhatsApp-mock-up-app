import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/router/app%20router.dart';

import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const whatsapp());
}


class whatsapp extends StatelessWidget {
  const whatsapp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppTheme.isDark,
      builder: (context, isDark, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter,

          theme: ThemeData(
            brightness: Brightness.light,
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
          ),

          themeMode: isDark
              ? ThemeMode.dark
              : ThemeMode.light,
        );
      },
    );
  }
}


