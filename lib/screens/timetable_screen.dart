
import 'package:flutter/material.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  String selectedSemester = "S1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('timetable', style: TextStyle(color: Color(0xFF2D5AF0), fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildDayPicker(),
          _buildSemesterToggle(),
          Expanded(child: _buildScheduleList()),
        ],
      ),
    );
  }

  Widget _buildSemesterToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _semBtn("S1"),
          const SizedBox(width: 40),
          _semBtn("S2"),
        ],
      ),
    );
  }

  Widget _semBtn(String sem) {
    bool isSel = selectedSemester == sem;
    return GestureDetector(
      onTap: () => setState(() => selectedSemester = sem),
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSel ? const Color(0xFF2D5AF0) : const Color(0xFFB3C7F9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(sem, textAlign: TextAlign.center,
          style: TextStyle(color: isSel ? Colors.white : Colors.black54, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildDayPicker() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: const Color(0xFF2D5AF0), borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thr', 'Sat'].map((d) =>
          Text(d, style: TextStyle(color: d == 'Mon' ? Colors.white : Colors.white60, fontWeight: FontWeight.bold))
        ).toList(),
      ),
    );
  }

  Widget _buildScheduleList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _timeRow("8:00 am", "analyse", "Mdm.zahra", "108/2", "cour"),
        _timeRow("9:35 am", "algo", "Mdm.zahra", "2/1", "tp"),
        _timeRow("11:10 am", "stm", "M.dogo", "208/2", "td"),
        _timeRow("12:45 am", "physics", "Mdm.benramdane", "184/3", "cour"),
      ],
    );
  }

  Widget _timeRow(String time, String subject, String prof, String room, String type) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFB3C7F9), borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text(prof, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                        child: Text(type, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 5),
                      Text(room, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}