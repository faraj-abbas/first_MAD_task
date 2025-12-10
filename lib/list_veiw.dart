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
      title: "قائمة إبداعية",
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.teal,
      ),
      home: const CreativeListView(),
    );
  }
}

class CreativeListView extends StatefulWidget {
  const CreativeListView({super.key});

  @override
  State<CreativeListView> createState() => _CreativeListViewState();
}

class _CreativeListViewState extends State<CreativeListView>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> items = [
    {
      "title": "تطوير تطبيقات",
      "subtitle": "بناء تطبيقات Flutter قوية وسلسة",
      "image": "https://picsum.photos/id/1011/200/200",
      "favorite": false,
    },
    {
      "title": "تصميم واجهات",
      "subtitle": "تصميم UI/UX جذاب وحديث",
      "image": "https://picsum.photos/id/1022/200/200",
      "favorite": false,
    },
    {
      "title": "تحليل بيانات",
      "subtitle": "استخراج رؤى قيمة من البيانات",
      "image": "https://picsum.photos/id/1033/200/200",
      "favorite": false,
    },
    {
      "title": "قاعدة بيانات",
      "subtitle": "تصميم قواعد بيانات احترافية",
      "image": "https://picsum.photos/id/1044/200/200",
      "favorite": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("قائمة إبداعية"),
        centerTitle: true,
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, i) {
          return TweenAnimationBuilder(
            duration: Duration(milliseconds: 350 + (i * 100)),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 50 * (1 - value)),
                child: child,
              ),
            ),
            child: _buildCard(items[i], i),
          );
        },
      ),
    );
  }

  Widget _buildCard(Map<String, dynamic> item, int i) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("لقد ضغطت على: ${item['title']}")),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 5,
        margin: const EdgeInsets.symmetric(vertical: 10),
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade50, Colors.teal.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              // الصورة
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                child: Image.network(
                  item["image"],
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),

              // النصوص
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["title"],
                        style: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item["subtitle"],
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // زر المفضلة
              IconButton(
                icon: Icon(
                  item["favorite"] ? Icons.favorite : Icons.favorite_border,
                  color: item["favorite"] ? Colors.pink : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    items[i]["favorite"] = !items[i]["favorite"];
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
