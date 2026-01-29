import 'package:flutter/material.dart';

import '../../resource/app_colors.dart';
import '../../resource/image_paths.dart';
import '../0ffSiteVenuesScreen/off_site_venues_screen.dart';
import '../conventionCenterScreen/convention_center_screen.dart';
import '../homeScreen/home_screen.dart';
import '../hotelLandingScreen/hotel_landing_page.dart';
import '../overViewScreen/overview_screen.dart';
import '../groupActivitiesScreen/group_activities_screen.dart';
import '../groupDiningScreen/group_dining_screen.dart';
import '../imageGalleryScreen/image_gallery_screen.dart';
import '../team_screen/team_screen.dart';
import '../videoGalleryScreen/video_gallery_screen.dart';

class TabletHomeScreen extends StatefulWidget {
  const TabletHomeScreen({Key? key}) : super(key: key);

  @override
  State<TabletHomeScreen> createState() => _TabletHomeScreenState();
}

class _TabletHomeScreenState extends State<TabletHomeScreen> {
  static const double frame = 10;
  static const double pagePadding = 40;
  static const double leftMenuWidth = 260;

  int selectedIndex = 0;
  int prevSelectedIndex = 0;

  final List<String> menuItems = [
    'Home',
    'Overview',
    'Group Hotels',
    'Off-Site Venues',
    'Group Activities',
    'Group Dining',
    'Meet Our Team',
    'Image Gallery',
    'Video Gallery',
    'Resources',
    'Convention Center',
  ];

  final List<Widget> pages = const [
    HomeScreen(),
    OverviewScreen(),
    OffSiteVenuesScreen(),
    OffSiteVenuesScreen(),
    GroupActivitiesScreen(),
    GroupDiningScreen(),
    TeamScreen(),
    ImageGalleryScreen(),
    VideoGalleryScreen(),
    ResourcesScreen(),
    ConventionCenterScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND
          Positioned.fill(
            child: Image.asset(
              ImagePaths.homeBackground,
              fit: BoxFit.cover,
            ),
          ),

          /// WHITE OVERLAY
          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.90)),
          ),

          /// PAGE
          Padding(
            padding: const EdgeInsets.all(pagePadding),
            child: Column(
              children: [
                /// ================= HEADER =================
                SizedBox(
                  height: 70,
                  child: Stack(
                    children: [
                      Positioned(
                        left: leftMenuWidth,
                        right: 0,
                        top: 60,
                        child: Container(height: frame, color: AppColors.lineColor),
                      ),
                      Row(
                        children: [
                          Image.asset(ImagePaths.logo, height: 42),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'VISIT',
                                style: TextStyle(
                                  fontSize: 14,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                'FORT WORTH',
                                style: TextStyle(
                                  fontSize: 26,
                                  color: AppColors.lineColor,
                                  fontWeight: FontWeight.bold,
                                  height: 1.05,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 32),
                          Row(
                            children: [
                              Text(
                                "It's the Texas Meeting You Want. ",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textFirstColor,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              Text(
                                "Welcome to Fort Worth!",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.black,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                /// ================= BODY =================
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(color: AppColors.lineColor, width: frame),
                        bottom: BorderSide(color: AppColors.lineColor, width: frame),
                      ),
                    ),
                    child: Row(
                      children: [
                        /// LEFT FRAME
                        Container(width: frame, color: AppColors.lineColor),

                        /// LEFT MENU
                        SizedBox(
                          width: leftMenuWidth - 80,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 24, 0, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(menuItems.length, (index) {
                                return _MenuItem(
                                  title: menuItems[index],
                                  selected: selectedIndex == index,
                                  onTap: () {
                                    setState(() {
                                      print("=============>${index}");
                                      if(index==2){
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => HotelLandingPage()),
                                        );
                                      }else{
                                        selectedIndex = index;
                                      }
                                    });
                                  },
                                );
                              }),
                            ),
                          ),
                        ),

                        /// MAIN CONTENT
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10,20,20,90),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 1000),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: double.infinity, // occupy all available space
                                  child: SingleChildScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    child: pages[selectedIndex],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 80,
            right: 50,
            bottom: 60,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(ImagePaths.circleArrow, height: 40),
                const SizedBox(width: 12),
                Image.asset(ImagePaths.gallery, height: 40),
                const SizedBox(width: 12),
                Image.asset(ImagePaths.pdfDowload, height: 40),
                const SizedBox(width: 16),

                const Expanded(
                  child: Text(
                    "In Fort Worth, we’re a true original! The Western heritage that anchors our city blends uniquely with our modern culture and sophisticated venues, creating one of the most distinctive meeting locations in the United States. It’s an exciting time to meet here.",
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      fontFamily: 'PlayfairDisplay',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= MENU ITEM =================
class _MenuItem extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _MenuItem({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontFamily: 'PlayfairDisplay',
            fontWeight:   FontWeight.bold,
            color: selected ? Colors.black : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Resources',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        Text('Resources content goes here'),
      ],
    );
  }
}
