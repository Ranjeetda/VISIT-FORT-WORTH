import 'package:flutter/material.dart';
import '../../resource/bullet_item.dart';
import '../../resource/image_paths.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HERO IMAGE
            Image.asset(
              ImagePaths.sliderImage,
              height: 360,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 24),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// LEFT COLUMN
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      BulletItem("Cowboys and culture"),
                      BulletItem("230+ days of sunshine a year"),
                      BulletItem("20 minutes from DFW International Airport"),
                      BulletItem("TEXRail for easy access from airport to Downtown"),
                      BulletItem("America’s 13th largest city"),
                      BulletItem("9.4M visitors each year"),
                      BulletItem(
                        "Convention Center 250,000 FSF, Ballroom of 28,160 FSF & 38 Break Out Rooms",
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 48),

                /// RIGHT COLUMN
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      BulletItem("True Texas spirit"),
                      BulletItem("World-class cultural district"),
                      BulletItem(
                        "120-acres of multi-purpose event facilities and exhibit halls",
                      ),
                      BulletItem(
                        "35-blocks of Downtown shopping and entertainment",
                      ),
                      BulletItem("1500 committable hotel rooms"),
                      BulletItem(
                        "Broad dining options and booming culinary scene",
                      ),
                      BulletItem(
                        "Historic Stockyards District: world’s only twice-daily cattle drive",
                      ),
                      BulletItem(
                        "New luxury shopping at Clearfork Ranch",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
