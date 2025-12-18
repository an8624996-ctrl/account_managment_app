import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'account_screen.dart';
import 'second_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Account Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),


      initialRoute: '/account',

      getPages: [

        GetPage(name: '/account', page: () => const AccountManagement(title: 'Account')),
        GetPage(name: '/second', page: () => const SecondScreen(title: 'Account Management')),
      ],
    );
  }
}
