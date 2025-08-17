import 'package:flutter/material.dart';
import 'package:hospital_app/app.dart';
import 'package:hospital_app/utils/shared_pref.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefs.init();

  runApp(const HospitalApp());
}
