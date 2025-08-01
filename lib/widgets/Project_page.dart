import 'package:flutter/material.dart';
import 'package:portfolio/projects.dart';
import 'dart:js' as js;

class Project_Card extends StatelessWidget {
  const Project_Card({super.key, required this.project});
  final ProjectsURL project;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 250,
      width: 250,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 180, 179, 179),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            project.imageUrl,
            width: 250,
            height: 140,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
            child: Text(
              project.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            child: Text(
              project.description,
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
          const Spacer(),
          Container(
            color: const Color.fromARGB(255, 118, 118, 118),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              children: [
                const Text(
                  "GitHub",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 0, 0, 0),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (project.link != null)
                  InkWell(
                    onTap: () {
                      js.context.callMethod('open', [project.link]);
                    },
                    child: Image.asset("assets/Github_logo.png", width: 10),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
