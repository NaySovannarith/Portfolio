import 'package:flutter/material.dart';
import 'package:portfolio/skill_item.dart';

class Skill_Page extends StatelessWidget {
  const Skill_Page({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return Container(
      width: screenWidth,
      padding: const EdgeInsets.fromLTRB(25, 25, 25, 10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 85, 85, 85),
        border: Border.all(color: const Color.fromARGB(255, 0, 0, 0), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'What i can do',
            style: TextStyle(
              color: const Color.fromARGB(255, 0, 0, 0),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Platform",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10.0,
                        runSpacing: 10.0,
                        children: [
                          for (int i = 0; i < platformItems.length; i++)
                            Chip(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4.0,
                              ),
                              label: Text(platformItems[i]["title"]!),
                              avatar: CircleAvatar(
                                backgroundImage: AssetImage(
                                  platformItems[i]["image"]!,
                                ),
                              ),
                              backgroundColor: const Color.fromARGB(
                                255,
                                71,
                                71,
                                71,
                              ),
                              labelStyle: const TextStyle(color: Colors.black),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 50),
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Skill",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10.0,
                        runSpacing: 10.0,
                        children: [
                          for (int i = 0; i < skillItems.length; i++)
                            Chip(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4.0,
                              ),
                              label: Text(skillItems[i]["title"]!),
                              avatar: CircleAvatar(
                                backgroundImage: AssetImage(
                                  skillItems[i]["image"]!,
                                ),
                              ),
                              backgroundColor: const Color.fromARGB(
                                255,
                                71,
                                71,
                                71,
                              ),
                              labelStyle: const TextStyle(color: Colors.black),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: 50),
        ],
      ),
    );
  }
}
