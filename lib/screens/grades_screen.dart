import 'package:flutter/material.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  String selectedSemester = "S1";

  final Map<String, List<Map<String, dynamic>>> _semesterGrades = {
    "S1": [
      {'module': 'analyse', 'cof': 4, 'grade': 8.5},
      {'module': 'algebra', 'cof': 2, 'grade': 7.0},
      {'module': 'algo', 'cof': 4, 'grade': 10.5},
    ],
    "S2": [
      {'module': 'physics', 'cof': 2, 'grade': 12.0},
      {'module': 'TCE', 'cof': 1, 'grade': 14.5},
      {'module': 'english', 'cof': 1, 'grade': 16.0},
    ]
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('exam grades', style: TextStyle(color: Color(0xFF2D5AF0), fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildSemesterToggle(),
          _buildGradeHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _semesterGrades[selectedSemester]!.length,
              itemBuilder: (context, index) => _buildGradeRow(_semesterGrades[selectedSemester]![index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSemesterToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: ["S1", "S2"].map((sem) {
          bool isSelected = selectedSemester == sem;
          return GestureDetector(
            onTap: () => setState(() => selectedSemester = sem),
            child: Container(
              width: 100,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF2D5AF0) : const Color(0xFFB3C7F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(sem, textAlign: TextAlign.center,
                style: TextStyle(color: isSelected ? Colors.white : Colors.black54, fontWeight: FontWeight.bold)),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGradeHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFB3C7F9),
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('module', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('cof', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('grade', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildGradeRow(Map<String, dynamic> data) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(width: 80, child: Text(data['module'])),
          Text(data['cof'].toString()),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: data['grade'] < 10 ? Colors.red : Colors.green),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(data['grade'].toString(),
              style: TextStyle(color: data['grade'] < 10 ? Colors.red : Colors.green, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

