import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'second_screen.dart';

class AccountManagement extends StatefulWidget {
  const AccountManagement({super.key, required String title});

  @override
  State<AccountManagement> createState() => _AccountManagementState();
}

class _AccountManagementState extends State<AccountManagement> {
  int selectIndex = 0; // for top tabs
  int bottomIndex = 0; // for bottom navigation

  final ScrollController scrollController = ScrollController();

  final List<String> tabs = ["All", "Send", "Request", "Transfer"];

  final List<Map<String, String>> transaction = [
    {
      "Name": "Alamin Sarkar",
      "Date": "05 Jan 2024",
      "Amount": "+\$200.00",
      "image": "assets/images/alamin.jpg",
    },
    {
      "Name": "Rubel Hasan",
      "Date": "04 Feb 2024",
      "Amount": "+\$300.00",
      "image": "assets/images/rubel.jpg"
    },
    {
      "Name": "Spotify",
      "Date": "04 Feb 2024",
      "Amount": "-\$300.00",
      "image": "assets/images/spotify.jpg"
    },
    {
      "Name": "Farhan Sarkar",
      "Date": "05 Mar 2024",
      "Amount": "+\$400.00",
      "image": "assets/images/farhan.jpg"
    },
    {
      "Name": "Raju Ahmed",
      "Date": "06 Apr 2024",
      "Amount": "+\$500.00",
      "image": "assets/images/alamin.jpg"
    },
    {
      "Name": "Najmul Huda",
      "Date": "24 May 2020",
      "Amount": "+\$500.00",
      "image": "assets/images/najmul.jpg"
    },
    {
      "Name": "Ronald",
      "Date": "08 Sep 2020",
      "Amount": "+\$500.00",
      "image": "assets/images/ronald.jpg"
    },
    {
      "Name": "Jacob",
      "Date": "17 Oct 2020",
      "Amount": "+\$200.00",
      "image": "assets/images/jacob.jpg"
    },
    {
      "Name": "Mitchell",
      "Date": "22 Oct 2020",
      "Amount": "+\$200.00",
      "image": "assets/images/mitchell.jpg"
    },
    {
      "Name": "Jane Cooper",
      "Date": "22 Oct 2020",
      "Amount": "+\$200.00",
      "image": "assets/images/jane.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 40,
        centerTitle: true,
        elevation: 0,
        title: const Padding(
          padding: EdgeInsets.only(top: 11, bottom: 12),
          child: Text(
            "History",
            style: TextStyle(
                color: Color(0xFF000000),
                fontSize: 14,
                fontWeight: FontWeight.bold),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.notifications, size: 18),
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 16),

          // Tabs

          Center(
            child: Container(
              height: 35,
              width: 328,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(color: Colors.black38, offset: Offset(0, 4), blurRadius: 4),
                ],
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  bool isSelected = selectIndex == index;
                  BorderRadius tabRadius = BorderRadius.zero;

                  if (index == 0) {
                    tabRadius = const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    );
                  }
                  if (index == tabs.length - 1) {
                    tabRadius = const BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    );
                  }

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (tabs[index] == "Send") {
                          Get.toNamed('/second');
                        }

                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF1E1F4F)
                              : Colors.white,
                          borderRadius: tabRadius,
                        ),
                        child: Text(
                          tabs[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFFFFFFFF)
                                : Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          const SizedBox(height: 17),

          // Recently Transaction Header

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Recently Transaction",
                  style: TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "See all",
                  style: TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 12,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Transaction List

          Expanded(
            child: Scrollbar(
              controller: scrollController,
              thumbVisibility: true,
              child: ListView.builder(
                controller: scrollController,
                itemCount: transaction.length,
                itemBuilder: (context, textIndex) {
                  final text = transaction[textIndex];
                  return Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: const [
                          BoxShadow(
                              color: Colors.black38,
                              offset: Offset(0, 0),
                              blurRadius: 4),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(text['image']!),
                            radius: 24,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  text['Name']!,
                                  style: const TextStyle(
                                    color: Color(0xFF000000),
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  text['Date']!,
                                  style: const TextStyle(
                                    color: Color(0xFF39393E),
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            text['Amount']!,
                            style: const TextStyle(
                              color: Color(0xFF000000),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E1F4F),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          currentIndex: bottomIndex,
          onTap: (index) {
            setState(() {
              bottomIndex = index;
            });
          },
          selectedItemColor: Colors.white,
          unselectedItemColor: const Color(0xFFE4E4E4),
          selectedLabelStyle:
          const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
          const TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
          items: const [
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/images/home.jpg"), size: 18),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/images/card.jpg"), size: 18),
              label: "My Cards",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/images/history.jpg"), size: 18),
              label: "History",
            ),
            BottomNavigationBarItem(
              icon:
              ImageIcon(AssetImage("assets/images/profile.jpg"), size: 18),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
