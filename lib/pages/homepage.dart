import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:portfolio/projects.dart';
import 'package:portfolio/size.dart';
import 'package:portfolio/widgets/Project_page.dart';
import 'package:portfolio/widgets/drawer_mobile.dart';
import 'package:portfolio/widgets/header_desktop.dart';
import 'package:portfolio/widgets/header_mobile.dart';
import 'package:portfolio/widgets/mainDesktop.dart';
import 'package:portfolio/widgets/mainMobile.dart';
import 'package:portfolio/widgets/skill.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final ScaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          backgroundColor: Colors.black,
          key: ScaffoldKey,
          endDrawer:
              constraints.maxWidth >= kMINDESKTOPWIDTH ? null : DrawerMobile(),
          body: ListView(
            scrollDirection: Axis.vertical,
            children: [
              if (constraints.maxWidth >= kMINDESKTOPWIDTH)
                const HeaderDesktop()
              else
                HeaderMobile(
                  onLogoTap: () {},
                  onMenuTap: () {
                    ScaffoldKey.currentState?.openEndDrawer();
                  },
                ),
              //Maindesktop(),
              if (constraints.maxWidth >= kMINDESKTOPWIDTH)
                const Maindesktop()
              else
                const Mainmobile(),
              SizedBox(height: 50),
              Skill_Page(),

              // Container(
              //   height: 600,
              //   color: Colors.green,
              //   width: double.maxFinite,
              //   child: Row(children: [Text("NAME")]),
              // ),
              //Projects Section
              Container(
                width: screenWidth,
                padding: const EdgeInsets.fromLTRB(25, 25, 25, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Text(
                        'Work Projects',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        for (int i = 0; i < ProjectsURLList.length; i++)
                          Project_Card(project: ProjectsURLList[i]),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
