import 'package:flutter/material.dart';
import 'package:hospital_app/core/theme.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/home/view/home_screen.dart';
import 'package:hospital_app/features/login/view/login_screen.dart';
import 'package:hospital_app/main.dart';
import 'package:provider/provider.dart';

class HospitalApp extends StatelessWidget {
  const HospitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => UserStore(),
        ),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Sonde JJ',
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        themeMode: ThemeMode.light,
        home: Builder(builder: (context) {
          final userStore = context.watch<UserStore>();

          return userStore.isAuthenticated
              ? HomeScreen(
                  userStore: userStore,
                )
              : const LoginScreen();
        }),
      ),
    );
  }
}
