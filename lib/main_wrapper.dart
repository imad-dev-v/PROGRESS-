
import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/id_card_screen.dart';
import 'screens/profile_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const IdCardScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF3F66D4);
    const Color lightBlue = Color(0xFF6EA8FF);

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        height: 70,
        decoration: BoxDecoration(
          color: primaryBlue,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () => setState(() => _selectedIndex = 0),
                  icon: Icon(
                    Icons.home,
                    color: _selectedIndex == 0 ? Colors.white : Colors.white60,
                    size: 30,
                  ),
                ),
                IconButton(
                  onPressed: () => setState(() => _selectedIndex = 1),
                  icon: Icon(
                    Icons.badge_outlined,
                    color: _selectedIndex == 1 ? Colors.white : Colors.white60,
                    size: 28,
                  ),
                ),
                const Opacity(opacity: 0, child: Icon(Icons.person)),
              ],
            ),
            Positioned(
              right: 20,
              top: -10,
              child: GestureDetector(
                onTap: () => setState(() => _selectedIndex = 2),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    backgroundColor: _selectedIndex == 2 ? lightBlue : Colors.grey[300],
                    child: const Icon(Icons.person, color: Colors.black),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}