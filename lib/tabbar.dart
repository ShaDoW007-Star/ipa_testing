import 'dart:math';
import 'package:flutter/material.dart';
import 'analytics_screen.dart';

class Tabbar extends StatefulWidget {
  const Tabbar({super.key});

  @override
  State<Tabbar> createState() => _TabbarState();
}

class _TabbarState extends State<Tabbar>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  int currentIndex = 1;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
  }

  bool get menuOpen => controller.value > 0;

  void toggleMenu() {
    if (menuOpen) {
      controller.reverse();
    } else {
      controller.forward();
    }
  }

  final pages = const [
    Center(child: Text("Home")),
    AnalyticsScreen(),
    Center(child: Text("SMS")),
    Center(child: Text("Profile")),
  ];

  Widget actionButton(
      double angle,
      IconData icon,
      String label,
      ) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final rad = angle * pi / 180;

        const distance = 75.0;

        return Transform.translate(
          offset: Offset(
            cos(rad) * distance * controller.value,
            sin(rad) * distance * controller.value,
          ),
          child: Opacity(
            opacity: controller.value,
            child: child,
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.green),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),

      body: pages[currentIndex],

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: SizedBox(
          width: 280,
          height: 190,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              actionButton(
                -90,
                Icons.mic,
                "Speak",
              ),
              actionButton(
                -140,
                Icons.show_chart,
                "Expense",
              ),
              actionButton(
                -180,
                Icons.savings,
                "Savings",
              ),
              actionButton(
                -40,
                Icons.trending_up,
                "Income",
              ),
              actionButton(
                -5,
                Icons.bar_chart,
                "Budget",
              ),

              FloatingActionButton(
                backgroundColor: const Color(0xff00695C),
                onPressed: toggleMenu,
                child: AnimatedRotation(
                  duration: const Duration(milliseconds: 300),
                  turns: menuOpen ? .125 : 0,
                  child: Icon(
                    menuOpen
                        ? Icons.close
                        : Icons.add,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceAround,
            children: [
              _item(
                Icons.home_outlined,
                "Home",
                0,
              ),

              _item(
                Icons.analytics_outlined,
                "Analytics",
                1,
              ),

              const SizedBox(width: 40),

              _item(
                Icons.sms_outlined,
                "SMS",
                2,
              ),

              _item(
                Icons.person_outline,
                "Profile",
                3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(
      IconData icon,
      String title,
      int index,
      ) {
    final selected = currentIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: selected
                ? Colors.green
                : Colors.grey,
          ),
          Text(
            title,
            style: TextStyle(
              color: selected
                  ? Colors.green
                  : Colors.grey,
              fontSize: 11,
            ),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}