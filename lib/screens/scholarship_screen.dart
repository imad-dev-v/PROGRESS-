
import 'package:flutter/material.dart';

class ScholarshipScreen extends StatelessWidget {
  const ScholarshipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF3F66D4);
    const Color lightBlue = Color(0xFFB3C7F9);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('scholarship', style: TextStyle(color: primary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            _buildAmountCard(primary),
            const SizedBox(height: 30),
            _buildDetailTable(primary, lightBlue),
            const Spacer(),
            _buildStatusFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountCard(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Column(
        children: [
          Text('Total amount awarded', style: TextStyle(color: Colors.white70, fontSize: 14)),
          SizedBox(height: 10),
          Text('12,000.00 DZD', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDetailTable(Color color, Color soft) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            decoration: BoxDecoration(
              color: soft.withOpacity(0.5),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(19), topRight: Radius.circular(19)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('semester', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Text('status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Text('amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ),
          _buildScholarshipRow('Semester 1', 'Received', '6,000.00'),
          _buildScholarshipRow('Semester 2', 'Processing', '6,000.00', isLast: true),
        ],
      ),
    );
  }

  Widget _buildScholarshipRow(String sem, String status, String price, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(sem, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          Text(status, style: TextStyle(fontSize: 12, color: status == 'Received' ? Colors.green : Colors.orange)),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStatusFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.withOpacity(0.5)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, color: Colors.green),
          SizedBox(width: 10),
          Text('Validated for 2025/2026', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}