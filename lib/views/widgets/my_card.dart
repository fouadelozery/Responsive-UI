import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/app_images.dart';
import 'package:svg_flutter/svg.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 460 / 240,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: ShapeDecoration(
          image: DecorationImage(image: AssetImage(Assets.imagesMaskgroup2)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.blue,
        ),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
              title: Text(
                "Name Card",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "Syah Bandi",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              trailing: SvgPicture.asset(Assets.imagesGallery),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "**** **** **** 1234",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "08/24",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
