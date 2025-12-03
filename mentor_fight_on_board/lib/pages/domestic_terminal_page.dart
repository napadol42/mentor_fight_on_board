import 'package:flutter/material.dart';

class DomesticTerminalPage extends StatelessWidget {
  const DomesticTerminalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แผนที่สนามบิน'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'จุดสำคัญในสนามบิน:',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildFloorExpansion(
                'ชั้น 1 - อาคารในประเทศ',
                'assets/images/a1.jpg',
                floor1Details,
              ),
              _buildFloorExpansion(
                'ชั้น 2 - อาคารในประเทศ',
                'assets/images/a2.jpg',
                floor2Details,
              ),
              _buildFloorExpansion(
                'ชั้น 3 - อาคารในประเทศ',
                'assets/images/a3.jpg',
                floor3Details,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloorExpansion(
    String title,
    String imagePath,
    List<Map<String, String>> details,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ExpansionTile(
        leading: Icon(Icons.arrow_drop_down_circle),
        title: Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        children: [
          InteractiveViewer(
            boundaryMargin: const EdgeInsets.all(20),
            minScale: 0.1,
            maxScale: 4.0,
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children:
                  details
                      .map(
                        (detail) => ListTile(
                          leading: Icon(Icons.location_on, color: Colors.blue),
                          title: Text(
                            detail['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            detail['location']!,
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ข้อมูลจัดเต็มสำหรับแต่ละชั้น
final List<Map<String, String>> floor1Details = [
  {
    'name': 'สำนักงานและพื้นที่สิ่งอำนวยความสะดวก',
    'location': 'Government Office and Facility Areas',
  },
  {'name': 'ค้นหาสิ่งของที่หายไปของแอร์เอเชีย', 'location': 'G1'},
  {'name': 'จุดฝากกระเป๋า', 'location': 'G6'},
  {'name': 'คลินิกการแพทย์', 'location': 'G7'},
  {'name': 'ดำเนินการรักษาความปลอดภัย', 'location': 'G3'},
  {'name': 'สมาคมท่องเที่ยวภูเก็ต', 'location': 'G5'},
  {'name': 'รถยนต์สาธารณะ', 'location': 'G10'},
  {'name': 'สถานีตำรวจภูเก็ตสาขาสาคู', 'location': 'G4'},
  {'name': 'พื้นที่สูบบุหรี่', 'location': 'G9'},
  {'name': 'Big Burger & Grill', 'location': 'F3'},
  {'name': 'Billion Cafe', 'location': 'F13'},
  {'name': 'Black Canyon', 'location': 'F1'},
];
final List<Map<String, String>> floor2Details = [
  {'name': 'ข้อมูลสนามบิน', 'location': 'Airport Information'},
  {'name': 'เคาน์เตอร์เช็คอิน', 'location': 'Counter Check-In Row D1-D66, G3'},
  {
    'name': 'เช็คอินกระเป๋าขนาดใหญ่',
    'location': 'Oversize Baggage Check-In, G5',
  },
  {'name': 'ควบคุมความปลอดภัย', 'location': 'Security Control, G2'},
  {
    'name': 'ร้านอาหารและกาแฟ',
    'location':
        '24 Twenty Food & Drink F17, 2 Dolla Coffee F11, Airport Cafe F13, Billion Cafe F15, Bintang F5, Burger King F2/F23, Cafe Amazon F7, Dakasi F22, Food and Beverage F19, Fusion One F4, Gloria Jeans Coffees F10/F21, Le Coral Cafe F3/F20, REES F24, Subway F12/F18, The Bell F14, The Coral F8, Thong Kitchen F6, Zurich Bread Cafe F16',
  },
  {
    'name': 'ร้านค้าและบริการ',
    'location':
        '168 To Go Shop S1, Baan Kunnay S11, BNE S17, Bukit Souvenirs S6, By Pidsinee S10, Coral Boutique S18, Cubic Gems S14, Dazzle S8/S12, Electric Massage Chairs S7, Luggage Wrapping S19/S20, Mermedia S4, Phuket 3K Water S16, Phuket Souvenirs S9, Snack Corner S3, Tai Massage S2, Tanu Souvenirs S5/S15, The Southern Product S13',
  },
  {'name': 'ธนาคารและแลกเงิน', 'location': 'ATM, Money Exchange'},
  {
    'name': 'บริการผู้โดยสารและห้องพัก',
    'location': 'Bangkok Airways Lounge F1, Thai Royal Orchid Lounge F9',
  },
];

final List<Map<String, String>> floor3Details = [
  {
    'name': 'ห้องอธิษฐาน',
    'location': 'Gentlemen Praying Room G1, Lady Praying Room G2',
  },
  {
    'name': 'ร้านอาหารและกาแฟ',
    'location':
        'Big Burger & Grill F8, Bill Bentley Pub F4, Burger King F5, Collatea F15, Coral Cafe’ F10, Curry Rice Dish Please F14, Dairy Queen F6, Egg All Day F19, Fishball Noodles F21, Hakone F16, Jomtom Yamsaab F9, Kebab F18, Kiang Empire F20, Kojar Boat Noodles F17, OAT Kitchen F7, Sara Halal Food F12, Siam Chicken Rice F13, Siam Duck Noodles F11, S&P Thai Restaurant & Bakery F3, Subway F2, Thai Catering F1',
  },
  {'name': 'ธนาคาร', 'location': 'Bangkok Bank B3, Krungthai B2'},
  {
    'name': 'ศูนย์จำหน่ายตั๋ว',
    'location':
        'Air Asia TK1, Bangkok Airways TK3, Nok Air TK5, Thai Airways TK2, Thai Lion Air TK6, Vietjet Air TK4',
  },
];
