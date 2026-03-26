import 'package:flutter/material.dart';

import 'all_list.dart';
import 'completed.dart';
import 'search.dart';
import 'written.dart';
import 'home_pinned_all_list.dart';
import 'title.dart';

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

      //home: const SearchScreen(), /* SearchScreen - search.dart */
      home: const DooitScreen(), /* DooitScreen - all_list.dart */
      //home: const HomeScreen(), /* HomeScreen - home_pinned_all_list.dart */
      //home: const OnboardingScreen(), /* OnBoardingScreen - completed.dart */
      //home: const ListDetailScreen(), /* ListDetailScreen - written.dart */
      //home: const CreateTaskScreen(), /* CreateTaskScreen - title.dart */
    );
  }
}