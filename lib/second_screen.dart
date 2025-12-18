import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key, required String title});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  int selectIndex = 0;

  final ScrollController scrollController = ScrollController();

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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 14),
            child: Icon(Icons.notifications, size: 18, color: Colors.black),
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            //  Profile Section

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundImage: AssetImage('assets/images/rumi.jpg'),
                    radius: 26,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hello",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Rumi Aktar",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            //   Card Design

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 135,
                width: 328,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1F4F),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Row (Logo + Chip)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Transform.translate(
                                offset: const Offset(-10, 0),
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: Colors.orange,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "Master Card",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Image.asset(
                            "assets/images/chip.jpg",
                            width: 36,
                            height: 24,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        "Card Number",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "8029  2049  4039  8089",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Rumi Aktar",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Valid Thru",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 8,
                                ),
                              ),
                              Text(
                                "9/29",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Action Buttons

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildActionButton(Icons.sync_alt, "Transfer"),
                  buildActionButton(Icons.account_balance_wallet, "Request"),
                  buildActionButton(Icons.people_alt, "Send"),
                  buildActionButton(Icons.card_giftcard, "Voucher"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ---- Recently Transaction Header ----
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
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 12,
                    ),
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
                  itemBuilder: (context, index) {
                    final text = transaction[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black38,
                              offset: Offset(0, 0),
                              blurRadius: 4,
                            ),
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
      ),

      //  Bottom Navigation Bar

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E1F4F),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          currentIndex: selectIndex,
          onTap: (index) {
            setState(() {
              selectIndex = index;
            });
          },
          selectedItemColor: Colors.white,
          unselectedItemColor: Color(0xFFE4E4E4),
          selectedLabelStyle:
          const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
          const TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
          items: const [
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/home.jpg"),
                size: 18,
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/card.jpg"),
                size: 18,
              ),
              label: "My Cards",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/history.jpg"),
                size: 18,
              ),
              label: "History",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/profile.jpg"),
                size: 18,
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  // 4 button

  Widget buildActionButton(IconData icon, String title) {
    return Column(
      children: [
        Container(
          height: 40,
          width: 73,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 16,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.black, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF1E1F4F),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
