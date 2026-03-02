import 'package:flutter/material.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final List<Map<String, dynamic>> _allAssessments = [
    {'subject': 'Mobile App Development', 'title': 'Project 1', 'status': 'Pending', 'color': Colors.orange},
    {'subject': 'Database Systems', 'title': 'Midterm Quiz', 'status': 'Completed', 'color': Colors.green},
    {'subject': 'Software Engineering', 'title': 'Final Documentation', 'status': 'Upcoming', 'color': Colors.blue},
    {'subject': 'Human Computer Interaction', 'title': 'User Testing', 'status': 'Overdue', 'color': Colors.red},
    {'subject': 'Cloud Computing', 'title': 'Lab 3', 'status': 'Completed', 'color': Colors.green},
  ];

  List<Map<String, dynamic>> _foundAssessments = [];

  @override
  void initState() {
    _foundAssessments = _allAssessments;
    super.initState();
  }

  void _runFilter(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allAssessments;
    } else {
      results = _allAssessments
          .where((item) => item['subject']
              .toLowerCase()
              .contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      _foundAssessments = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D5AF0),
        elevation: 0,
        title: const Text('Assessments', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildSearchField(),
          Expanded(
            child: _foundAssessments.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _foundAssessments.length,
                    itemBuilder: (context, index) => _buildCard(_foundAssessments[index]),
                  )
                : const Center(child: Text('No results found', style: TextStyle(fontSize: 16))),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: TextField(
        onChanged: (value) => _runFilter(value),
        decoration: InputDecoration(
          hintText: 'Search subject...',
          prefixIcon: const Icon(Icons.search, color: Color(0xFF2D5AF0)),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data['subject'], style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 5),
              Text(data['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1F3D))),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: data['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              data['status'],
              style: TextStyle(color: data['color'], fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}