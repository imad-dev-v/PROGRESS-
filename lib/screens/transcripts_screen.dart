
import 'package:flutter/material.dart';

class TranscriptsScreen extends StatelessWidget {
  const TranscriptsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF3F66D4);
    const Color softBlue = Color(0xFFB3C7F9);

    return Scaffold(
      appBar: AppBar(
        title: const Text('accadimic transcripts', style: TextStyle(color: primary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          _buildYearDropdown(primary),
          _buildSemesterToggle(primary, softBlue),
          Expanded(child: _buildTranscriptTable(primary, softBlue)),
          _buildDownloadButton(primary),
        ],
      ),
    );
  }

  Widget _buildYearDropdown(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(border: Border.all(color: color), borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text('2024/2025', style: TextStyle(color: color, fontWeight: FontWeight.bold)), Icon(Icons.arrow_drop_down, color: color)],
      ),
    );
  }

  Widget _buildSemesterToggle(Color color, Color soft) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _toggleBtn('S1', true, color, soft),
          const SizedBox(width: 40),
          _toggleBtn('S2', false, color, soft),
        ],
      ),
    );
  }

  Widget _toggleBtn(String label, bool active, Color color, Color soft) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(color: active ? color : soft, borderRadius: BorderRadius.circular(10)),
      child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: active ? Colors.white : color, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTranscriptTable(Color color, Color soft) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.black12)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            decoration: BoxDecoration(color: soft.withOpacity(0.5), borderRadius: const BorderRadius.vertical(top: Radius.circular(19))),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('module', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                Text('cof', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                Text('cridit', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                Text('exam', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                Text('avg', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _tableRow('analyse', '4', '0', '8.5', '9.56', isRed: true),
                _tableRow('algebra', '2', '5', '7', '10.20'),
                _tableRow('algo', '4', '6', '10.5', '10.5'),
                _tableRow('stm', '2', '7', '10.5', '10.5'),
                _tableRow('physics', '2', '6', '10.5', '10.5'),
                _tableRow('TCE', '1', '2', '10.5', '10.5'),
                _tableRow('english', '1', '2', '10.5', '10.5'),
              ],
            ),
          ),
          _buildTableFooter(color),
        ],
      ),
    );
  }

  Widget _tableRow(String m, String c, String cr, String e, String a, {bool isRed = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(width: 50, child: Text(m, style: const TextStyle(fontSize: 11))),
          Text(c, style: const TextStyle(fontSize: 11)),
          Text(cr, style: const TextStyle(fontSize: 11)),
          Text(e, style: TextStyle(fontSize: 11, color: isRed ? Colors.red : Colors.green)),
          Text(a, style: TextStyle(fontSize: 11, color: isRed ? Colors.red : Colors.green)),
        ],
      ),
    );
  }

  Widget _buildTableFooter(Color color) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('admitted', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('(session normal)', style: TextStyle(color: Colors.green, fontSize: 10)),
            ],
          ),
          Row(
            children: [
              _statBox('cridit', '30'),
              const SizedBox(width: 10),
              _statBox('avg', '10.40'),
            ],
          )
        ],
      ),
    );
  }

  Widget _statBox(String label, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(border: Border.all(color: Colors.black26), borderRadius: BorderRadius.circular(15)),
      child: Column(children: [Text(label, style: const TextStyle(fontSize: 8)), Text(val, style: const TextStyle(fontWeight: FontWeight.bold))]),
    );
  }

  Widget _buildDownloadButton(Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        width: 250,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: const Color(0xFF6EA8FF).withOpacity(0.5), borderRadius: BorderRadius.circular(15), border: Border.all(color: color)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('download', style: TextStyle(color: color, fontWeight: FontWeight.bold)), const SizedBox(width: 10), Icon(Icons.picture_as_pdf, color: color, size: 18)]),
      ),
    );
  }
}