import 'package:flutter/material.dart';
import '../../resource/Utils.dart';
import '../../resource/app_colors.dart';
import '../../resource/image_paths.dart';
import 'menuClassScreen/aloft_hotel_screen.dart';

class HotelLandingPage extends StatefulWidget {
  const HotelLandingPage({Key? key}) : super(key: key);

  @override
  State<HotelLandingPage> createState() => _HotelLandingPageState();
}

class _HotelLandingPageState extends State<HotelLandingPage> {
  static const double frame = 10;
  static const double pagePadding = 40;
  static const double leftMenuWidth = 260;

  int selectedIndex = 0;

  /// ✅ Navigation history stack
  final List<int> navigationStack = [0];

  final List<String> menuItems = [
    '',
    'ALOFT HOTEL',
    'THE ASHTON HOTEL',
    'DFW MARRIOTT CHAMPIONS CIRCLE',
    'MARRIOTT DFW SOUTH',
    'EMBASSY SUITES DOWNTOWN',
    'HILTON FORT WORTH',
    'OMNI FORT WORTH',
    'RADISSON FORTH WORTH NORTH AT FOSSIL CREEK',
    'SHERATON FORT WORTH',
    'THE SINCLAIR',
    'THE STOCKYARDS',
    'RENAISSANCE WORTHINGTON',
    'SPRINGHILL SUITES BY MARRIOTT',
    'HOTEL DROVER',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND
          Positioned.fill(
            child: Image.asset(
              selectedIndex == 0
                  ? ImagePaths.hotelLandingBackground
                  : selectedIndex == 1
                  ? ImagePaths.alofthomebackground
                  : selectedIndex == 2
                  ? ImagePaths.ashtonBg
                  : selectedIndex == 3
                  ? ImagePaths.dfwBg
                  : selectedIndex == 4
                  ? ImagePaths.dfwSouthBg
                  : selectedIndex == 5
                  ? ImagePaths.embassySigShotBg
                  : selectedIndex == 6
                  ? ImagePaths.hiltonBg
                  : selectedIndex == 7
                  ? ImagePaths.omniBg
                  : selectedIndex == 8
                  ? ImagePaths.raddisonBg
                  : selectedIndex == 9
                  ? ImagePaths.sheratonBg
                  : selectedIndex == 10
                  ? ImagePaths.sinclairBg
                  : selectedIndex == 11
                  ? ImagePaths.stockyardsBg
                  : selectedIndex == 12
                  ? ImagePaths.worthingtonBg
                  : selectedIndex == 13
                  ? ImagePaths.springHilSuitesBg
                  : selectedIndex == 14
                  ? ImagePaths.hotelDroverBg
                  : ImagePaths.hotelLandingBackground,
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
                /// HEADER
                SizedBox(
                  height: 70,
                  child: Stack(
                    children: [
                      Positioned(
                        left: leftMenuWidth,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: frame,
                          color: AppColors.lineColor,
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Image.asset(ImagePaths.logo, height: 42),
                          ),

                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Column(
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

                /// BODY
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: AppColors.lineColor,
                          width: frame,
                        ),
                        bottom: BorderSide(
                          color: AppColors.lineColor,
                          width: frame,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(width: frame, color: AppColors.lineColor),

                        /// LEFT MENU
                        SizedBox(
                          width: leftMenuWidth - 80,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 0, 0, 120),
                            child: ListView.builder(
                              itemCount: menuItems.length,
                              itemBuilder: (context, index) {
                                return _MenuItem(
                                  title: menuItems[index],
                                  selected: selectedIndex == index,
                                  onTap: () {
                                    setState(() {
                                      Utils.selectedIndex = index;
                                      navigationStack.add(index);
                                      selectedIndex = index;
                                    });
                                  },
                                );
                              },
                            ),
                          ),
                        ),

                        /// MAIN CONTENT
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 10, 24),
                            child: AloftHotelScreen(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// FOOTER (NO OVERFLOW)
          Positioned(
            left: 80,
            right: 50,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
              color: Colors.transparent,
              child:
                  selectedIndex == 0
                      ? empty()
                      : selectedIndex == 1
                      ? alofT()
                      : selectedIndex == 2
                      ? asthon()
                      : selectedIndex == 3
                      ? DFWMarriottChampionsCircle()
                      : selectedIndex == 4
                      ? MarriottDFWSouth()
                      : selectedIndex == 5
                      ? EmbassySuites()
                      : selectedIndex == 6
                      ? logoHiton()
                      : selectedIndex == 7
                      ? logoOmni()
                      : selectedIndex == 8
                      ? logoRadisson()
                      : selectedIndex == 9
                      ? logoSheraton()
                      : selectedIndex == 10
                      ? logoSinclair()
                      : selectedIndex == 11
                      ? logoStockyars()
                      : selectedIndex == 12
                      ? logoWorthington()
                      : selectedIndex == 13
                      ? logoSpringhill()
                      : selectedIndex == 14
                      ? logoDrover()
                      : empty(),
            ),
          ),
        ],
      ),
    );
  }

  Widget empty() {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 0, 0, 70),
      child: Row(
        children: [
          /// ICONS
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  backArrow(),
                  const SizedBox(width: 40),
                  _actionIcon(
                    imagePath: ImagePaths.gallery,
                    label: 'Gallery',
                    tab: 'gallery',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _actionIcon(
                    imagePath: ImagePaths.rectangle,
                    label: 'Plan',
                    tab: 'plan',
                  ),
                  _actionIcon(
                    imagePath: ImagePaths.pdfDowload,
                    label: 'PDF',
                    tab: 'pdf',
                  ),
                ],
              ),
            ],
          ),
          SizedBox(width: 50),
          Expanded(
            flex: 1,
            child: Text(
              "For Worth’s highest concentration of hotels is found downtown, alongside restaurants,\n Shopping and entertainment; peruse our distinguished collection of group hotels, all of \n which promise to deliver an Exceptional meeting experience to your attendees.",
              style: TextStyle(
                color: AppColors.textBottomColor,
                fontSize: 18,
                fontFamily: 'PlayfairDisplay',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget alofT() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoAloft, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget asthon() {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 30, 0, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// ICONS
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  backArrow(),
                  const SizedBox(width: 40),
                  _actionIcon(
                    imagePath: ImagePaths.gallery,
                    label: 'Gallery',
                    tab: 'gallery',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _actionIcon(
                    imagePath: ImagePaths.rectangle,
                    label: 'Plan',
                    tab: 'plan',
                  ),
                  _actionIcon(
                    imagePath: ImagePaths.pdfDowload,
                    label: 'PDF',
                    tab: 'pdf',
                  ),
                ],
              ),
            ],
          ),
          Spacer(),

          /// CENTER LOGO
          Image.asset(ImagePaths.logoAsthon, height: 200, width: 200),

          /// STATS
          Container(
            padding: const EdgeInsets.fromLTRB(16, 30, 50, 10),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: Colors.black26)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StatItem(title: '39', subtitle: 'rooms'),
                _StatItem(
                  title: '5,000',
                  subtitle: 'square feet of meeting space',
                ),
                _StatItem(title: '6', subtitle: 'meeting rooms total'),
                _StatItem(title: '2,422', subtitle: 'largest room sqft'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget DFWMarriottChampionsCircle() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.marriottLogo, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '284', subtitle: 'rooms'),
              _StatItem(
                title: '35,000',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '16', subtitle: 'meeting rooms total'),
              _StatItem(title: '8,978', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget MarriottDFWSouth() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoMarriott, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '302', subtitle: 'rooms'),
              _StatItem(
                title: '12,905',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '15', subtitle: 'meeting rooms total'),
              _StatItem(title: '7,480', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget EmbassySuites() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoEmbassy, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '284', subtitle: 'rooms'),
              _StatItem(
                title: '35,000',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '16', subtitle: 'meeting rooms total'),
              _StatItem(title: '8,978', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoHiton() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoHiton, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '294', subtitle: 'rooms'),
              _StatItem(
                title: '25,000',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '26', subtitle: 'meeting rooms total'),
              _StatItem(title: '11,900', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoOmni() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoOmni, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoRadisson() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoRadisson, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoSheraton() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoSheraton, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoSinclair() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoSinclair, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoStockyars() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoStockyars, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoWorthington() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoRenaissance, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoSpringhill() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoSpringhill, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget logoDrover() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// ICONS
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                backArrow(),
                const SizedBox(width: 40),
                _actionIcon(
                  imagePath: ImagePaths.gallery,
                  label: 'Gallery',
                  tab: 'gallery',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _actionIcon(
                  imagePath: ImagePaths.rectangle,
                  label: 'Plan',
                  tab: 'plan',
                ),
                _actionIcon(
                  imagePath: ImagePaths.pdfDowload,
                  label: 'PDF',
                  tab: 'pdf',
                ),
              ],
            ),
          ],
        ),
        Spacer(),

        /// CENTER LOGO
        Image.asset(ImagePaths.logoDrover, height: 200, width: 200),

        /// STATS
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 50, 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: Colors.black26)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(title: '180', subtitle: 'rooms'),
              _StatItem(
                title: '2,432',
                subtitle: 'square feet of meeting space',
              ),
              _StatItem(title: '1', subtitle: 'meeting rooms total'),
              _StatItem(title: '2,432', subtitle: 'largest room sqft'),
            ],
          ),
        ),
      ],
    );
  }

  Widget backArrow() {
    return InkWell(
      onTap: () {
        if (navigationStack.length > 1) {
          setState(() {
            print("NavigationStack.last=============>${navigationStack.last}");
            navigationStack.removeLast();
            selectedIndex = navigationStack.last;
            print("selectedIndex=============>${selectedIndex}");

            if (selectedIndex == 0 && navigationStack.last == 0) {
              Navigator.pop(context);
            }
          });
        }
      },
      child: Image.asset(ImagePaths.circleArrow, height: 30, width: 30),
    );
  }

  /// ================= TOP ICON BAR =================

  Widget _actionIcon({
    required String imagePath,
    required String label,
    required String tab,
  }) {
    return ValueListenableBuilder<String>(
      valueListenable: Utils.selectedTab,
      builder: (_, current, __) {
        final selected = current == tab;

        return InkWell(
          onTap: () => Utils.selectedTab.value = tab,
          child: Container(
            margin: const EdgeInsets.only(right: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  imagePath,
                  width: 30,
                  height: 30,
                  color: selected ? Colors.black : Colors.grey,
                  colorBlendMode: BlendMode.srcIn, // 🔥 IMPORTANT
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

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
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            color: selected ? Colors.black : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String subtitle;

  const _StatItem({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '•  ',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(width: 10),
          Text(subtitle, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
