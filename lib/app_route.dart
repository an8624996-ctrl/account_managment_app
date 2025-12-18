

import 'package:get/get.dart';
import 'account_screen.dart';
import 'second_screen.dart';

class AppRoute{



  static const String accountScreen = "/accountScreen";
  static const String secondScreen = "/secondScreen";


  static List<GetPage> routes =[

    GetPage(name: accountScreen, page: () => AccountManagement(title: 'History',)),
    GetPage(name: secondScreen, page: () => SecondScreen(title: 'History',)),

  ];

}