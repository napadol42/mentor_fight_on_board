import 'package:flutter/material.dart';

class FirstAidPage extends StatelessWidget {
  const FirstAidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('การปฐมพยาบาลบนเครื่องบิน'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMenuItem(
            context,
            title: '1. อาการปวดหู ปวดโพรงจมูก',
            imagePath: 'assets/images/ear_pain.jpg',
            detailPage: const DetailPage(
              title: 'อาการปวดหู ปวดโพรงจมูก',
              description: '''
- ประเด็น: ความดันอากาศที่เปลี่ยนแปลงบนเครื่องบินสามารถส่งผลต่อหูกลางและทำให้เกิดอาการปวดหู โดยเฉพาะเมื่อเครื่องบินกำลังขึ้นหรือลง
- การป้องกัน: ดื่มน้ำอย่างต่อเนื่องเพื่อรักษาความชุ่มชื้น ใช้วิธี Valsalva โดยบีบจมูกและพยายามเป่าอากาศออกทางหูเพื่อช่วยปรับความดันหู
- การปฐมพยาบาล: หากมีอาการรุนแรง ให้ใช้น้ำเกลือล้างจมูกเพื่อช่วยลดการอุดตัน และดื่มน้ำมากๆ เพื่อป้องกันการขาดน้ำ
              ''',
              imagePath: 'assets/images/ear_pain.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '2. อาการอ่อนเพลียจากการเดินทาง',
            imagePath: 'assets/images/travel_fatigue.jpg',
            detailPage: const DetailPage(
              title: 'อาการอ่อนเพลียจากการเดินทาง',
              description: '''
- ประเด็น: การเดินทางข้ามเขตเวลาสามารถส่งผลให้ร่างกายเหนื่อยล้าจากการปรับตัวต่อเวลาใหม่
- การป้องกัน: ปรับเวลานอนก่อนเดินทางเพื่อลดผลกระทบจากการเปลี่ยนเขตเวลา หลีกเลี่ยงคาเฟอีนและแอลกอฮอล์
- การปฐมพยาบาล: การพักผ่อนอย่างเพียงพอและรับประทานอาหารเบาๆ ก่อนเดินทาง รวมถึงการใช้เมลาโทนินหรือยานอนหลับเบาๆ ตามคำแนะนำของแพทย์
              ''',
              imagePath: 'assets/images/travel_fatigue.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '3. อาการความดันโลหิตต่ำ',
            imagePath: 'assets/images/low_blood_pressure.jpg',
            detailPage: const DetailPage(
              title: 'อาการความดันโลหิตต่ำ',
              description: '''
- ประเด็น: การนั่งนานอาจทำให้เลือดสะสมที่ขาล่าง ส่งผลให้เกิดอาการความดันโลหิตต่ำเมื่อลุกขึ้น
- การป้องกัน: ยืดขาบ่อยๆ และเดินเล็กน้อยบนเครื่องบิน ดื่มน้ำบ่อยครั้งเพื่อช่วยให้ร่างกายได้รับน้ำและเกลือแร่
- การปฐมพยาบาล: หากมีอาการวิงเวียน ควรนั่งหรือนอนลงทันที ยกขาสูงเพื่อช่วยให้เลือดไหลกลับสู่หัวใจ
              ''',
              imagePath: 'assets/images/low_blood_pressure.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '4. อาการคลื่นไส้และเวียนศีรษะ',
            imagePath: 'assets/images/nausea.jpg',
            detailPage: const DetailPage(
              title: 'อาการคลื่นไส้และเวียนศีรษะ',
              description: '''
- ประเด็น: การเคลื่อนไหวของเครื่องบินสามารถกระตุ้นให้เกิดอาการเมารถได้
- การป้องกัน: นั่งในที่ที่เคลื่อนไหวน้อยที่สุดและหลีกเลี่ยงการอ่านหรือมองไปยังจุดที่ทำให้เกิดความเครียดในการจดจ้อง
- การปฐมพยาบาล: ใช้ยาเมาเคลื่อนหรือยาคลื่นไส้ตามคำแนะนำของแพทย์ ทำจิตใจให้สงบด้วยการหายใจเข้าลึกๆ และหลับตาพัก
              ''',
              imagePath: 'assets/images/nausea.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '5. การขาดออกซิเจน',
            imagePath: 'assets/images/oxygen_mask.jpg',
            detailPage: const DetailPage(
              title: 'การขาดออกซิเจน',
              description: '''
- ประเด็น: การลดลงของระดับออกซิเจนในเครื่องบินที่ความสูงสามารถทำให้เกิดอาการขาดออกซิเจนได้
- การป้องกัน: ไม่ดื่มแอลกอฮอล์หรือสูบบุหรี่ก่อนและระหว่างเดินทาง และพยายามหลับตาพักผ่อนบ้าง
- การปฐมพยาบาล: หากมีอาการหายใจไม่สะดวก ให้ใช้หน้ากากออกซิเจนทันทีและปรับนั่งในท่าที่สบาย
              ''',
              imagePath: 'assets/images/oxygen_mask.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '6. ภาวะปวดท้องจากกรดในกระเพาะ',
            imagePath: 'assets/images/stomach_pain.jpg',
            detailPage: const DetailPage(
              title: 'ภาวะปวดท้องจากกรดในกระเพาะ',
              description: '''
- ประเด็น: อาหารบนเครื่องบินอาจไม่เหมาะกับทุกคน และสามารถทำให้เกิดอาการกรดไหลย้อนหรืออาการปวดท้องได้
- การป้องกัน: หลีกเลี่ยงอาหารที่รู้ว่าทำให้มีปัญหา เช่น อาหารทอดหรือมัน, อาหารเผ็ด, และแอลกอฮอล์
- การปฐมพยาบาล: ดื่มน้ำอุ่นและใช้ยาลดกรดหากมีอาการรุนแรง และปรึกษาแพทย์หากไม่ดีขึ้น
              ''',
              imagePath: 'assets/images/stomach_pain.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '7. อาการภูมิแพ้',
            imagePath: 'assets/images/allergy.jpg',
            detailPage: const DetailPage(
              title: 'อาการภูมิแพ้',
              description: '''
- ประเด็น: การเดินทางอาจทำให้สัมผัสกับสารกระตุ้นภูมิแพ้เช่น ฝุ่น, ขนสัตว์, หรืออาหาร
- การป้องกัน: พกยาแก้แพ้และวัสดุสำหรับตอบสนองภาวะฉุกเฉิน เช่น เอปิเพน พกหน้ากากป้องกันหากมีอาการแพ้ฝุ่นหรือขนสัตว์
- การปฐมพยาบาล: ใช้ยาแก้แพ้ทันทีหากมีอาการ และหากมีอาการแพ้รุนแรง ควรใช้เอปิเพนและแจ้งลูกเรือทันที
              ''',
              imagePath: 'assets/images/allergy.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '8. อาการบวมน้ำ',
            imagePath: 'assets/images/swelling.jpg',
            detailPage: const DetailPage(
              title: 'อาการบวมน้ำ',
              description: '''
- ประเด็น: การนั่งนานๆ อาจทำให้เกิดอาการบวมน้ำในขาและเท้า
- การป้องกัน: ยืดขาและเดินบนเครื่องบินเป็นระยะ ดื่มน้ำบ่อยครั้งเพื่อช่วยให้ร่างกายได้รับน้ำและเกลือแร่
- การปฐมพยาบาล: ยกขาสูงและใช้ถุงน่องกดดันหากมีอาการบวม รักษาการไหลเวียนของเลือด
              ''',
              imagePath: 'assets/images/swelling.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '9. อาการแห้งกร้านของผิวหนังและตา',
            imagePath: 'assets/images/dry_skin.jpg',
            detailPage: const DetailPage(
              title: 'อาการแห้งกร้านของผิวหนังและตา',
              description: '''
- ประเด็น: อากาศในเครื่องบินมีความชื้นต่ำสามารถทำให้ผิวหนังและตาแห้ง
- การป้องกัน: ดื่มน้ำมากๆ และใช้ครีมบำรุงผิว น้ำตาเทียมสามารถช่วยลดอาการตาแห้ง
- การปฐมพยาบาล: ใช้สเปรย์น้ำแร่หรือเจลลดระคายเคืองสำหรับผิวหนังและตา
              ''',
              imagePath: 'assets/images/dry_skin.jpg',
            ),
          ),
          _buildMenuItem(
            context,
            title: '10. ภาวะกระเพาะอาหารและลำไส้ผิดปกติ',
            imagePath: 'assets/images/stomach_disorder.jpg',
            detailPage: const DetailPage(
              title: 'ภาวะกระเพาะอาหารและลำไส้ผิดปกติ',
              description: '''
- ประเด็น: การเปลี่ยนแปลงอาหารและความเครียดจากการเดินทางสามารถกระทบต่อระบบย่อยอาหาร
- การป้องกัน: หลีกเลี่ยงอาหารที่ทำให้เกิดการระคายเคืองในกระเพาะ เช่น อาหารทอดหรือมัน, อาหารเผ็ด, และแอลกอฮอล์
- การปฐมพยาบาล: ใช้ยาลดกรดหรือยาอื่นๆ ที่ช่วยบรรเทาอาการในกระเพาะอาหาร ดื่มน้ำมากๆ และพักผ่อนให้เพียงพอ
              ''',
              imagePath: 'assets/images/stomach_disorder.jpg',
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
                aspectRatio: 343/203, // อัตราส่วนภาพที่ต้องการจัดการ
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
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