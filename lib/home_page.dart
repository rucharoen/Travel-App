import 'package:flutter/material.dart';
import 'models/place.dart';

class HomePage extends StatelessWidget {
  
  final List<Place> places = [
    Place(
    name: "ดอยสุเทพ",
    country: "เชียงใหม่",
    image: "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Wat_Phra_That_Doi_Suthep_%28I%29.jpg/1280px-Wat_Phra_That_Doi_Suthep_%28I%29.jpg",
    description: "วัดพระธาตุดอยสุเทพราชวรวิหาร เป็นวัดสำคัญคู่บ้านคู่เมืองเชียงใหม่ ตั้งอยู่บนดอยสุเทพ มองเห็นวิวเมืองเชียงใหม่ได้ชัดเจน",
  ),
  Place(
    name: "ดอยอินทนนท์",
    country: "เชียงใหม่",
    image: "https://upload.wikimedia.org/wikipedia/commons/thumb/1/17/Naphamethinidon%2C_Naphaphonphumisiri_near_summit_of_Doi_Inthanon.jpg/500px-Naphamethinidon%2C_Naphaphonphumisiri_near_summit_of_Doi_Inthanon.jpg",
    description: "ดอยอินทนนท์ เป็นยอดเขาที่สูงที่สุดในประเทศไทย อยู่ที่จังหวัดเชียงใหม่ อุดมสมบูรณ์ด้วยป่าไม้และน้ำตก",
  ),
  Place(
    name: "วัดร่องขุ่น",
    country: "เชียงราย",
    image: "https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Wat_Rong_Khun1.jpg/500px-Wat_Rong_Khun1.jpg",
    description: "วัดร่องขุ่น ตั้งอยู่ที่จังหวัดเชียงราย สร้างโดยอาจารย์เฉลิมชัย โฆษิตพิพัฒน์ มีเอกลักษณ์โดดเด่นด้วยสถาปัตยกรรมสีขาว",
  ),
];


  @override
  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("สถานที่ท่องเที่ยว แนะนำภาค เหนือ"),
      elevation: 0,
    ),
    body: ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              '/detail',
              arguments: place,
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // รูปภาพ
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    place.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // ข้อความ
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        place.country,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        place.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "ดูรายละเอียด",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.blue,
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.blue),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

}
