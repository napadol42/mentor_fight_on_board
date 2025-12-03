import 'package:flutter/material.dart';
import 'domestic_terminal_page.dart';
import 'international_terminal_page.dart';

class AirportMapPage extends StatelessWidget {
  const AirportMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เลือกอาคารสนามบิน'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'กรุณาเลือกอาคารที่ต้องการดูข้อมูล',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            _buildTerminalButton(
              context,
              'อาคารในประเทศ', // Domestic Terminal in Thai
              Icons.local_airport,
              const DomesticTerminalPage(),
            ),
            SizedBox(height: 20),
            _buildTerminalButton(
              context,
              'อาคารนานาชาติ', // International Terminal in Thai
              Icons.language,
              const InternationalTerminalPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTerminalButton(BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      elevation: 8,
      shadowColor: Colors.blueGrey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.blueAccent),
        title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
