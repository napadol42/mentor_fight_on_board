import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/emergency_services_page.dart';
import 'pages/first_aid_page.dart';
import 'pages/travel_tips_page.dart';
import 'pages/airport_map_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'คำแนะนำการเดินทาง',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        useMaterial3: true,
      ),
      home: const MainMenuPage(),
    );
  }
}

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      "title": "การปฐมพยาบาล",
      "icon": Icons.health_and_safety,
      "description": "คำแนะนำในการช่วยเหลือเบื้องต้น",
      "page": const FirstAidPage(),
    },
    {
      "title": "คำแนะนำการเดินทาง",
      "icon": Icons.tips_and_updates,
      "description": "ข้อมูลสำคัญสำหรับการเดินทาง",
      "page": const TravelTipsPage(),
    },
    {
      "title": "แผนที่สนามบิน",
      "icon": Icons.map,
      "description": "ดูแผนที่และตำแหน่งที่สำคัญ",
      "page": const AirportMapPage(),
    },
    {
      "title": "บริการเพิ่มเติม",
      "icon": Icons.support_agent,
      "description": "สอบถามและรับบริการจากผู้ช่วย",
      "page": const EmergencyServicesPage(), // Updated to the new page
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _pages[index]["page"]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'คำแนะนำสำหรับการเดินทาง',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFF1F8E9),
            ], // Light Blue to Light Green
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "บริการที่แนะนำ",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      return _buildServiceCard(
                        title: _pages[index]["title"],
                        icon: _pages[index]["icon"],
                        description: _pages[index]["description"],
                        onTap: () => _onItemTapped(index),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items:
            _pages
                .map(
                  (item) => BottomNavigationBarItem(
                    icon: Icon(item["icon"] as IconData, size: 28),
                    label: item["title"] as String,
                  ),
                )
                .toList(),
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
      ),
    );
  }

  Widget _buildServiceCard({
    required String title,
    required IconData icon,
    required String description,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.lightBlue),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
