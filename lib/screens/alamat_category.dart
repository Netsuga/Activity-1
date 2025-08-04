import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/content_card.dart';

class AlamatCategory extends StatelessWidget {
  final Color primaryColor = Color(0xFFFFB6C1); // Light pink

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveWrapper.of(context).isSmallerThan(TABLET);
    bool isTablet = ResponsiveWrapper.of(context).isSmallerThan(DESKTOP);

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Alamat Category',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ResponsiveScaledBox(
        width: ResponsiveValue<double>(
          context,
          defaultValue: 411.0,
          valueWhen: [
            Condition.smallerThan(name: TABLET, value: 411.0),
            Condition.largerThan(name: MOBILE, value: 768.0),
          ],
        ).value,
        child: Column(
          children: [
            // Header section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    primaryColor,
                    primaryColor.withOpacity(0.8),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.house,
                    size: isMobile ? 40 : 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Traditional Filipino Stories',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Discover legends and folklore from the Philippines',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            // Content grid
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 8.0 : 16.0),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 2 : (isTablet ? 3 : 4),
                    childAspectRatio: isMobile ? 0.8 : 0.85,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return ContentCard(
                      title: _getAlamatTitle(index),
                      primaryColor: primaryColor,
                      onVideoTap: () => _handleVideoTap(context, index),
                      onStoryTap: () => _handleStoryTap(context, index),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getAlamatTitle(int index) {
    const titles = [
      'Alamat ng Pinya',
      'Alamat ng Ampalaya',
      'Alamat ng Baguio',
      'Alamat ng Mayon',
    ];
    return titles[index];
  }

  void _handleVideoTap(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Video: ${_getAlamatTitle(index)}'),
        content: Container(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle_fill, size: 64, color: primaryColor),
                SizedBox(height: 16),
                Text('Video content would be displayed here'),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            child: Text('Close'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _handleStoryTap(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Story: ${_getAlamatTitle(index)}'),
        content: Container(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Text(
              _getStoryContent(index),
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ),
        actions: [
          TextButton(
            child: Text('Close'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  String _getStoryContent(int index) {
    const stories = [
      'Alamat ng Pinya: Noong unang panahon, may batang babae na napakatigas ang ulo. Dahil sa kanyang kakulitan, siya ay naging pinya na may maraming mata upang makita ang lahat.',
      'Alamat ng Ampalaya: May isang batang lalaki na ayaw kumain ng gulay. Dahil sa kanyang pagkakapiling, siya ay naging ampalaya na mapait upang matuto ang mga bata.',
      'Alamat ng Baguio: Ang syudad ng Baguio ay nalikha mula sa pag-ibig ng isang diyosa sa isang mortal na lalaki. Ang kanilang pagmamahal ay naging dahilan ng malamig na klima.',
      'Alamat ng Mayon: Ang bundok Mayon ay hugis ng isang magandang dalaga na si Magayon. Ang kanyang kagandahan ay naging dahilan ng giyera at pagkamatay.',
    ];
    return stories[index];
  }
}