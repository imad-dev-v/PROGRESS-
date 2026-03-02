import 'package:flutter/material.dart';

class HolidaysScreen extends StatelessWidget {
  const HolidaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('holydays', style: TextStyle(color: Color(0xFF3F66D4), fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildTimelineItem('13 september to 18 december', 'study', Icons.book, true),
          _buildTimelineItem('19 december to 3 january', 'holydays', Icons.card_travel, false),
          _buildTimelineItem('4 january to 18 march', 'study', Icons.book, true),
          _buildTimelineItem('19 march to 4 april', 'holydays', Icons.card_travel, false),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String date, String label, IconData icon, bool isLeft) {
    return SizedBox(
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: isLeft ? 0 : null,
            right: !isLeft ? 0 : null,
            child: Container(
              padding: const EdgeInsets.all(10),
              width: 150,
              decoration: BoxDecoration(
                color: isLeft ? const Color(0xFF3F66D4) : const Color(0xFF6EA8FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(date, style: const TextStyle(color: Colors.white, fontSize: 10)),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF3F66D4), width: 3),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: const Color(0xFF3F66D4)),
                Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF3F66D4))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
