import 'package:flutter/material.dart';

class Mainmobile extends StatelessWidget {
  const Mainmobile({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    return Container(
      height: screenHeight,
      constraints: const BoxConstraints(minHeight: 500.0),
      child: Column(
        children: [
          Image.asset(
            'assets/profile1.gif',
            width: screenWidth / 2,
            height: screenHeight / 2,
            fit: BoxFit.cover,
          ),
          Text(
            "Hello,\nI am Nay Sovannarith",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              height: 1.5,
              color: Color.fromARGB(202, 255, 255, 255),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 200,
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              child: Text(
                "Get in Touch",
                style: TextStyle(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
