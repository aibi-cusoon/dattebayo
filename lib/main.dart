import 'package:dattebayo/characters_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('characters_box');

  runApp(const MaterialApp(
    home: CharactersScreen(),
  ));
}