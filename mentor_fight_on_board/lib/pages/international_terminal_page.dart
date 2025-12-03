import 'package:flutter/material.dart';

class InternationalTerminalPage extends StatelessWidget {
  const InternationalTerminalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('International Terminal'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFloorExpansion(
                'ชั้น 1 - อาคารนานาชาติ',
                'assets/images/int1.jpg',
                internationalFloor1Details,
              ),
              _buildFloorExpansion(
                'ชั้น 2 - อาคารนานาชาติ',
                'assets/images/int2.jpg',
                internationalFloor2Details,
              ),
              _buildFloorExpansion(
                'ชั้น 3 - อาคารนานาชาติ',
                'assets/images/int3.jpg',
                internationalFloor3Details,
              ),
              _buildFloorExpansion(
                'ชั้น 4 - อาคารนานาชาติ',
                'assets/images/int4.jpg',
                internationalFloor4Details,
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
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: details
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

final List<Map<String, String>> internationalFloor1Details = [
  {'name': 'พื้นที่สำนักงานและสิ่งอำนวยความสะดวก', 'location': 'Government Office and Facility Areas'},
  {'name': 'สำนักงานหายของสายการบินแอร์เอเชีย', 'location': 'G1'},
  {'name': 'ศูนย์ความปลอดภัยสนามบิน', 'location': 'G9'},
  {'name': 'สำนักงานหายของ AOTGA', 'location': 'G8'},
  {'name': 'ศุลกากร', 'location': 'G6'},
  {'name': 'สำนักงานศุลกากร', 'location': 'G7'},
  {'name': 'ห้องการเงิน', 'location': 'G16'},
  {'name': 'สำนักงานตรวจปลา', 'location': 'G18'},
  {'name': 'จุดตรวจอาหารและยา', 'location': 'G5'},
  {'name': 'จุดฝากกระเป๋า', 'location': 'G15'},
  {'name': 'คลินิกการแพทย์', 'location': 'G12'},
  {'name': 'ห้องตรวจกักกันพืช', 'location': 'G4'},
  {'name': 'ไปรษณีย์', 'location': 'G20'},
  {'name': 'สถานีตำรวจจังหวัดสาคู', 'location': 'G17'},
  {'name': 'ศูนย์ปฏิบัติการความปลอดภัย', 'location': 'G14'},
  {'name': 'สำนักงานหายของสายการบินไทย', 'location': 'G2'},
  {'name': 'ไทยแลนด์ อีลีท', 'location': 'G10'},
  {'name': 'ศูนย์ช่วยเหลือนักท่องเที่ยว', 'location': 'G11'},
  {'name': 'ตำรวจท่องเที่ยว', 'location': 'G19'},
  {'name': 'จุดตรวจสัตว์ป่า', 'location': 'G3'},

  {'name': 'ร้านอาหารและกาแฟ', 'location': 'Restaurant & Coffee Shop'},
  {'name': 'AIMMS Cafe', 'location': 'F3'},
  {'name': 'Camden Food Co.', 'location': 'F1'},
  {'name': 'Dairy Queen', 'location': 'F2'},
  {'name': 'Gloria Jeans Coffees', 'location': 'F5'},
  {'name': 'Siam Express', 'location': 'F4'},

  {'name': 'ร้านค้าและบริการ', 'location': 'Shop and Service'},
  {'name': '7-Eleven', 'location': 'S18,S19'},
  {'name': 'AIS Traveller Sim', 'location': 'S4,S9,S16'},
  {'name': 'Anantara Vacation Club', 'location': 'S14'},
  {'name': 'Club Wyndum', 'location': 'S15'},
  {'name': 'Dtac Traveller Sim', 'location': 'S7,S12'},
  {'name': 'Excusion', 'location': 'S13'},
  {'name': 'King Power Duty Free', 'location': 'S1,S5,S8'},
  {'name': 'King Power Duty Free Sports', 'location': 'S3,S10'},
  {'name': 'King Power Duty Free Tastes', 'location': 'S2'},
  {'name': 'King Power Service Centre', 'location': 'S11'},
  {'name': 'True Traveller Sim', 'location': 'S6,S17'},

  {'name': 'ธนาคาร', 'location': 'Bank'},
  {'name': 'ATM', 'location': ''},
  {'name': 'Money Exchange', 'location': ''},

  {'name': 'บริการแท็กซี่และรถเช่า', 'location': 'Taxi Service Shuttle Bus and Car rentals'},
  {'name': 'Drive Car Rental', 'location': 'C2'},
  {'name': 'Europcar', 'location': 'C1'},
  {'name': 'Minibus Taxi', 'location': 'C7'},
  {'name': 'Minibus Taxi', 'location': 'C9'},
  {'name': 'Taxi Minibus', 'location': 'C8'},
  {'name': 'Taxi Minibus', 'location': 'C6'},
  {'name': 'Taxi Minibus', 'location': 'C3'},
  {'name': 'Taxi Minibus', 'location': 'C4'},
  {'name': 'Yesaway Car Rental', 'location': 'C5'},

  {'name': 'จุดรับกระเป๋า', 'location': 'Baggage Claim'},
  {'name': 'จุดรับกระเป๋า 1 การมาถึงนานาชาติ', 'location': 'Baggage Claim 1 International Arrival'},
  {'name': 'จุดรับกระเป๋า 2 การมาถึงนานาชาติ', 'location': 'Baggage Claim 2 International Arrival'},
  {'name': 'จุดรับกระเป๋า 3 การมาถึงนานาชาติ', 'location': 'Baggage Claim 3 International Arrival'},
  {'name': 'จุดรับกระเป๋า 4 การมาถึงนานาชาติ', 'location': 'Baggage Claim 4 International Arrival'},
  {'name': 'จุดรับกระเป๋า 5 การมาถึงนานาชาติ', 'location': 'Baggage Claim 5 International Arrival'},
];

final List<Map<String, String>> internationalFloor2Details = [
  {'name': 'พื้นที่สำนักงานและสิ่งอำนวยความสะดวก', 'location': 'Government Office and Facility Areas'},
  {'name': 'ตม.', 'location': 'G4'},
  {'name': 'กักกัน', 'location': 'G2'},
  {'name': 'ห้องกักกัน', 'location': 'G5'},
  {'name': 'ห้องกักกัน', 'location': 'G1'},
  {'name': 'วีซ่าเมื่อมาถึง', 'location': 'G3'},

  {'name': 'ร้านค้าและบริการ', 'location': 'Shop and Service'},
  {'name': 'บริการถ่ายภาพ', 'location': 'S1'},

  {'name': 'ธนาคาร', 'location': 'Bank'},
  {'name': 'ATM', 'location': ''},
  {'name': 'การแลกเงิน', 'location': ''},

  {'name': 'สำนักงาน', 'location': 'Office'},
  {'name': 'สำนักงานแอร์เอเชีย', 'location': 'O10,O18'},
  {'name': 'สำนักงานสายการบิน Airsiana', 'location': 'O5'},
  {'name': 'สำนักงาน AOTGA', 'location': 'O2,O21'},
  {'name': 'สำนักงานบริการเที่ยวบินเอเชีย', 'location': 'O13'},
  {'name': 'สำนักงานสายการบินบางกอกแอร์เวย์ส', 'location': 'O3'},
  {'name': 'สำนักงานสายการบินแควนตัส', 'location': 'O14'},
  {'name': 'สำนักงานสายการบินจีนใต้', 'location': 'O20'},
  {'name': 'สำนักงานสายการบินเอมิเรตส์', 'location': 'O7'},
  {'name': 'สำนักงานสายการบินอีทิฮัด', 'location': 'O6'},
  {'name': 'สำนักงานสายการบินเกาหลี', 'location': 'O12'},
  {'name': 'สำนักงานบริการการบิน LTU เอเชีย', 'location': 'O22'},
  {'name': 'สำนักงานบริการลุฟท์ฮันซ่า', 'location': 'O17'},
  {'name': 'สำนักงานสายการบินมาเลเซีย', 'location': 'O4'},
  {'name': 'สำนักงานสายการบินนกแอร์', 'location': 'O9'},
  {'name': 'สำนักงานสายการบินกาตาร์', 'location': 'O8'},
  {'name': 'สำนักงานสายการบินสิงคโปร์', 'location': 'O11'},
  {'name': 'สำนักงานสายการบินไทย', 'location': 'O15,O16'},
  {'name': 'สำนักงานสายการบินไทยไลอ้อนแอร์', 'location': 'O1'},
  {'name': 'สำนักงานสายการบินตุรกี', 'location': 'O19'},
];


final List<Map<String, String>> internationalFloor3Details = [
  {'name': 'คิง เพาเวอร์ ปลอดภาษี', 'location': 'S12, S18, S19, S20'},
  {'name': 'คิง เพาเวอร์ โซนเวลา', 'location': 'S4'},
  {'name': 'บริการตัวแทนทัวร์คิง เพาเวอร์', 'location': 'S28'},
  {'name': 'คิง เพาเวอร์ เวิลด์ ออฟ วอทเชส', 'location': 'S3, S7'},
  {'name': 'คิง เพาเวอร์ เวิลด์ สไตล์', 'location': 'S15'},
  {'name': 'บริการห่อกระเป๋า', 'location': 'S29, S30, S31, S32'},

  {'name': 'ธนาคาร', 'location': 'Bank'},
  {'name': 'ATM', 'location': ''},
  {'name': 'การแลกเงิน', 'location': ''},

  {'name': 'ผู้โดยสารและเลานจ์', 'location': 'Passenger & Lounge'},
  {'name': 'เลานจ์ผู้บริหารคอรัล', 'location': 'F8, F14'}
];


final List<Map<String, String>> internationalFloor4Details = [
  {'name': 'พื้นที่สำนักงานและสิ่งอำนวยความสะดวก', 'location': 'Government Office and Facility Areas'},
  {'name': 'สนามเด็กเล่น', 'location': 'G1'},

  {'name': 'ร้านอาหารและกาแฟ', 'location': 'Restaurant & Coffee Shop'},
  {'name': 'บิล เบนท์ลีย์ ผับ', 'location': 'F4'},
  {'name': 'อาหารไทยข้างทาง', 'location': 'F3'},

  {'name': 'ร้านค้าและบริการ', 'location': 'Shop and Service'},
  {'name': 'เซเว่น อีเลฟเว่น', 'location': 'S4'},
  {'name': 'บู๊ทส์', 'location': 'S2'},
  {'name': 'คิง เพาเวอร์ ปลอดภาษี สปอร์ต เซเล็ค', 'location': 'S3'},
  {'name': 'คิง เพาเวอร์ ปลอดภาษี เวิลด์ สไตล์', 'location': 'S1'},

  {'name': 'ผู้โดยสารและเลานจ์', 'location': 'Passenger & Lounge'},
  {'name': 'เลานจ์ไทยรอยัลออร์คิด', 'location': 'F2, F7'},
  {'name': 'เลานจ์ผู้บริหารคอรัล', 'location': 'F8'},
  {'name': 'เลานจ์คอรัลชั้นหนึ่ง', 'location': 'F1'}
];
