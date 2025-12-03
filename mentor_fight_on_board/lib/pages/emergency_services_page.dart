import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';  // ตรวจสอบให้แน่ใจว่านำเข้าไลบรารีนี้

class EmergencyServicesPage extends StatelessWidget {
  const EmergencyServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('บริการฉุกเฉิน'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.local_hospital, color: Colors.red, size: 40),
                title: Text(
                  'เบอร์โทรฉุกเฉิน สนามบินภูเก็ต',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text('1669'),
                onTap: () => _launchDialer('1669'),
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.local_police, color: Colors.blue, size: 40),
                title: Text(
                  'ตำรวจ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text('191'),
                onTap: () => _launchDialer('191'),
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.fireplace, color: Colors.orange, size: 40),
                title: Text(
                  'ดับเพลิง',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text('199'),
                onTap: () => _launchDialer('199'),
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.support_agent, color: Colors.green, size: 40),
                title: Text(
                  'ท่าอากาศยานภูเก็ต',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text('เบอร์โทร: 0-7635-1122'),
                onTap: () => _launchDialer('076351122'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchDialer(String number) async {
    final url = 'tel:$number';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'ไม่สามารถโทรไปยัง $number';
    }
  }
}
