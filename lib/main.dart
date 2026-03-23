import 'package:flutter/material.dart';

import 'all_list.dart';
import 'completed.dart';
import 'do_list.dart';
import 'pinned.dart';
import 'search.dart';
import 'written.dart';

void main() {
  runApp(const DooitApp());
}

class DooitApp extends StatelessWidget {
  const DooitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Graphik',
      ),

      //home: const SearchScreen(),
      //home: const DooitScreen(),
      //home: const PinnedScreen(),
       //home: const OnboardingScreen(),
       //home: const DooListScreen(),
       //home: const ListDetailScreen(),
       home: const OnboardingScreen(),
    );
  }
}