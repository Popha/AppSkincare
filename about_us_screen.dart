import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About Us")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            Text(
              "About Skincare App",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "This app was created as a midterm project to showcase skincare products "
              "by category. You can browse cleansers, sunscreens, masks, eye creams, "
              "moisturizers, and more.",
              style: TextStyle(fontSize: 16),
            ),
            
            
          ],
        ),
      ),
    );
  }
}
