import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسبحة إلكترونية',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
      ),
      home: const MyHomePage(title: 'مسبحة إلكترونية'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _tasbih = 0;
  int _hamd = 0;
  int _takbir = 0;

  void _incrementTasbih() => setState(() => _tasbih++);
  void _incrementHamd() => setState(() => _hamd++);
  void _incrementTakbir() => setState(() => _takbir++);

  void _resetTasbih() => setState(() => _tasbih = 0);
  void _resetHamd() => setState(() => _hamd = 0);
  void _resetTakbir() => setState(() => _takbir = 0);

  void _resetAll() {
    setState(() {
      _tasbih = 0;
      _hamd = 0;
      _takbir = 0;
    });
  }

  Widget _buildDhikrCard(
      String title,
      int count,
      VoidCallback onIncrement,
      VoidCallback onReset,
      Color color,
  ) {
    return Card(
      elevation: 6,
      color: const Color(0xFFF7EFE5),
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      shadowColor: Colors.brown.withOpacity(.3),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),
                ),
                const SizedBox(height: 6),
                Text('العدد: $count', style: const TextStyle(fontSize: 18)),
              ],
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: onIncrement,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('عدّ'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: onReset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade500,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('تصفير'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Colors.brown;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        title: Text(widget.title),
        centerTitle: true,
      ),

      // خلفية بتدرج لوني
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5DEB3), Color(0xFFECD9C6)], 
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildDhikrCard('سبحان الله', _tasbih, _incrementTasbih, _resetTasbih, primary),
              _buildDhikrCard('الحمد لله', _hamd, _incrementHamd, _resetHamd, primary),
              _buildDhikrCard('الله أكبر', _takbir, _incrementTakbir, _resetTakbir, primary),
              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _resetAll,
                icon: const Icon(Icons.refresh),
                label: const Text('تصفير كل العدادات'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
