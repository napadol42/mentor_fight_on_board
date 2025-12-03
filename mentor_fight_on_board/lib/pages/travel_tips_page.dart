import 'package:flutter/material.dart';

class TravelTipsPage extends StatelessWidget {
  const TravelTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำแนะนำสำหรับการเดินทาง'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMenuItem(
            context,
            title: 'การเตรียมตัวก่อนถึงสนามบิน',
            imagePath: 'assets/images/prepare_airport.jpg',
            detailPage: const DetailPage(
              title: 'การเตรียมตัวก่อนถึงสนามบิน',
              description: '''
- ตรวจสอบเอกสารสำคัญอย่างพาสปอร์ตและตั๋วเครื่องบิน
- วางแผนเดินทางไปสนามบินให้มีเวลาเหลือเฟือ เพื่อรองรับความล่าช้าที่อาจเกิดขึ้น
- เตรียมสัมภาระตามน้ำหนักและขนาดที่กำหนดโดยสายการบิน
              ''',
              imagePath: 'assets/images/prepare_airport.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: 'การเช็คอิน',
            imagePath: 'assets/images/check_in_procedure.jpg',
            detailPage: const DetailPage(
              title: 'การเช็คอิน',
              description: '''
- ใช้บริการเช็กอินออนไลน์เพื่อความสะดวกและรวดเร็ว
- ตรวจสอบเกตและเวลาขึ้นเครื่องบนบัตรโดยสารของคุณ
- ทำการตรวจสอบสัมภาระที่เคาน์เตอร์หากต้องการ
              ''',
              imagePath: 'assets/images/check_in_procedure.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: 'ข้อควรระวังในสนามบิน',
            imagePath: 'assets/images/airport_security_tips.jpg',
            detailPage: const DetailPage(
              title: 'ข้อควรระวังในสนามบิน',
              description: '''
- เก็บสัมภาระส่วนตัวให้ปลอดภัย หลีกเลี่ยงการให้ผู้อื่นดูแลของคุณ
- ตรวจสอบป้ายบอกข้อมูลและประกาศของสนามบินอยู่เสมอ
- หลีกเลี่ยงการรับของจากคนแปลกหน้า
              ''',
              imagePath: 'assets/images/airport_security_tips.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: 'ข้อควรระวังระหว่างเดินทาง',
            imagePath: 'assets/images/in_flight_tips.jpg',
            detailPage: const DetailPage(
              title: 'ข้อควรระวังระหว่างเดินทาง',
              description: '''
- ดื่มน้ำบ่อยๆ เพื่อรักษาระดับน้ำในร่างกาย
- ลุกขึ้นเดินบ้างเพื่อกระตุ้นการไหลเวียนของเลือด
- ปรับเบาะให้สบายเพื่อการพักผ่อนที่ดี
              ''',
              imagePath: 'assets/images/in_flight_tips.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: 'การเดินทางสำหรับผู้โดยสารพิเศษ',
            imagePath: 'assets/images/special_assistance_travel.jpg',
            detailPage: const DetailPage(
              title: 'การเดินทางสำหรับผู้โดยสารพิเศษ',
              description: '''
- แจ้งความต้องการพิเศษกับสายการบินล่วงหน้า
- ตรวจสอบมาตรการสนับสนุนเฉพาะกลุ่ม เช่น ความช่วยเหลือในการเข้าสู่เครื่อง
- หากมีเงื่อนไขทางการแพทย์ ติดต่อพนักงานขอคำแนะนำเพิ่มเติม
              ''',
              imagePath: 'assets/images/special_assistance_travel.jpg',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String imagePath,
    required Widget detailPage,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => detailPage),
        );
      },
      child: Card(
        elevation: 5,
        margin: const EdgeInsets.only(bottom: 16.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
              child: Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  const DetailPage({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.blueAccent),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 343 / 203, // อัตราส่วนภาพที่ต้องการจัดการ
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(imagePath, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                description,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
