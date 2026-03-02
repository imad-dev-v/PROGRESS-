import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF3F66D4);
    const Color lightBlue = Color(0xFF6EA8FF);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context, primaryBlue),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildBanner(context, primaryBlue),
                    const SizedBox(height: 20),
                    _buildGrid(context, primaryBlue),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

    );
  }

  Widget _buildHeader(BuildContext context, Color color) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Hello emma !', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_active_outlined, color: Colors.white),
                onPressed: () => Navigator.pushNamed(context, '/notifications'),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/profile'),
                child: const CircleAvatar(radius: 18, backgroundImage: AssetImage('assets/profile.jpg')),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBanner(BuildContext context, Color color) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/timetable'),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.black12)),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(19), topRight: Radius.circular(19))),
              child: const Text('timetable', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
              child: Image.asset('assets/timetable.jpg', height: 150, width: double.infinity, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _tile(context, 'exam grades', Icons.grade, '/grades', color)),
            const SizedBox(width: 15),
            Expanded(child: _tile(context, 'assessment', Icons.edit_note, '/assessment', color)),
          ],
        ),
        const SizedBox(height: 15),
        _tile(context, 'accadimic transcripts', Icons.folder_copy, '/transcripts', color, isWide: true),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(child: _tile(context, 'holidays', Icons.calendar_today, '/holidays', color)),
            const SizedBox(width: 10),
            Expanded(child: _tile(context, 'scholarship', Icons.account_balance, '/scholarship', color)),
            const SizedBox(width: 10),
            Expanded(child: _tile(context, 'debts', Icons.wallet, '/debts', color)),
          ],
        ),
      ],
    );
  }

  Widget _tile(BuildContext context, String title, IconData icon, String route, Color color, {bool isWide = false}) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          height: isWide ? 100 : 120,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: isWide ? 35 : 28),
              const SizedBox(height: 8),
              Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }


}