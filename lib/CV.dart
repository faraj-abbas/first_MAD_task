import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CvPage(),
    );
  }
}

class CvPage extends StatelessWidget {
  const CvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F1F5), // لون صحي هادئ
      appBar: AppBar(
        title: const Text('Nursing CV', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF00796B), // أخضر صحي
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1C313A), // خلفية داكنة للمحتوى
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundImage: AssetImage('assets/me.jpg'), // ضع صورتك
              ),
              const SizedBox(height: 10),
              const Text(
                'fergani',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Registered Nurse',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 20),

              infoRow('Email', 'f1629@gmail.com'),
              infoRow('Phone', '+967 734 194 202'),
              infoRow('Location', 'Yemen - Tareem'),
              const Divider(color: Colors.white70, height: 30),

              //============== Skills ==============//
              sectionTitle('Skills & Competencies'),
              const SizedBox(height: 8),
              bulletList([
                'Patient Care & Nursing Procedures',
                'Medication Administration',
                'Vital Signs Monitoring',
                'Wound Dressing & First Aid',
                'Intravenous & Injection Skills',
                'Emergency Response Handling',
                'Medical Terminology Knowledge',
                'Teamwork & Communication',
              ]),

              const Divider(color: Colors.white70, height: 30),

              //============== Education ==============//
              sectionTitle('Education'),
              const SizedBox(height: 8),
              bulletList([
                'Bachelor in Nursing (on-going / completed if applicable)',
                'Nursing Diploma / High School Science Stream',
                'Training Courses in First Aid & CPR',
              ]),

              const Divider(color: Colors.white70, height:30),

              //============== Experience ==============//
              sectionTitle('Clinical Experience'),
              const SizedBox(height: 8),
              bulletList([
                'Clinical training in hospital wards & emergency rooms',
                'Monitoring patient conditions & reporting changes',
                'Assisted physicians during examinations & procedures',
                'Experience with elderly and critical care patients',
                'Prepared patient medical records & documentation',
              ]),

              const Divider(color: Colors.white70, height:30),

              //============== Languages ==============//
              sectionTitle('Languages'),
              const SizedBox(height: 8),
              bulletList([
                'Arabic – Native',
                'English – Good medical terminology understanding',
              ]),

            ],
          ),
        ),
      ),
    );
  }

  //============= Widgets =============//

  static Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  static Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.tealAccent,
      ),
    );
  }

  static Widget bulletList(List<String> items) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((e) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Text('• $e', style: const TextStyle(color: Colors.white, fontSize: 15)),
        )).toList(),
      ),
    );
  }
}
