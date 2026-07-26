import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_my_car_ai/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const GetMyCarApp());
}
