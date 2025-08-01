import 'package:flutter/material.dart';
import 'package:portfolio/narpoint.dart';
import 'package:portfolio/styles/style.dart';
import 'package:portfolio/widgets/site_logo.dart';

class HeaderDesktop extends StatelessWidget {
  const HeaderDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
            height: 60,
            width: double.maxFinite,
            decoration: headerdecoration,
            child: Row(
              children: [
                SiteLogo(
                  onTap: () {
                    // Handle logo tap
                  },
                ),
                Spacer(),
                for (int i = 0; i < narItems.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 20),

                    child: TextButton(
                      onPressed: () {
                        // Handle button press
                      },
                      child: Text(
                        (narItems[i]),
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
              ],
            ),
          );
  }
}