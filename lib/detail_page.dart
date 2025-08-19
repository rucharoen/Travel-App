import 'package:flutter/material.dart';
import 'models/place.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final place = ModalRoute.of(context)!.settings.arguments as Place;

    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(place.image),
            const SizedBox(height: 10),
            Text(
              place.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(place.country, style: const TextStyle(fontSize: 18)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(place.description, style: const TextStyle(fontSize: 16)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("ย้อนกลับ"),
            ),
          ],
        ),
      ),
    );
  }
}
