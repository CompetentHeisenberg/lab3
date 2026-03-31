import 'package:flutter/material.dart';

import 'all_list.dart';
import 'search.dart';
import 'written.dart';
import 'settings.dart';
import 'profile.dart';
import 'completed.dart';

void main() {
  runApp(const DooitApp());
}

class DooitApp extends StatelessWidget {
  const DooitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dooit',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Graphik',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const OnboardingScreen(),
        '/all_list': (context) => const DooitScreen(),
        '/search': (context) => const SearchScreen(),
        '/newList': (context) => const ListDetailScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}