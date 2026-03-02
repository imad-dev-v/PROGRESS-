
import 'package:flutter/material.dart';

class IdCardScreen extends StatelessWidget {
  const IdCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F9),
      body: Center(
        child: Container(
          width: 340,
          height: 560,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 20)],
          ),
          child: Column(
            children: [
              Container(
                height: 8,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25)),
                  gradient: LinearGradient(
                    colors: [Colors.green, Colors.white, Colors.red],
                    stops: [0.33, 0.33, 0.66],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Text("الجمهورية الجزائرية الديمقراطية الشعبية", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              const Text("وزارة التعليم العالي والبحث العلمي", style: TextStyle(fontSize: 10)),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 60, vertical: 5), child: Divider(thickness: 0.5)),
              const Text("بطاقة الطالب", style: TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.bold)),
              const Text("STUDENT CARD", style: TextStyle(fontSize: 14, color: Colors.grey, letterSpacing: 1.5)),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(border: Border.all(color: Colors.green, width: 2), borderRadius: BorderRadius.circular(12)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset('assets/profile.jpg', height: 160, width: 140, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 15),
              const Text("جامعة سعد دحلب - البليدة 1", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Text("University of Blida 1", style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 20),
              const Text("EMMA", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text("Computer Science", style: TextStyle(color: Color(0xFF3F66D4), fontSize: 16, fontWeight: FontWeight.w500)),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.qr_code_2, size: 50),
                    const Text("2025 / 2026", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}