import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/content_card.dart';

class EpikoCategory extends StatelessWidget {
  final Color primaryColor = Color(0xFFADD8E6); // Light blue

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveWrapper.of(context).isSmallerThan(TABLET);
    bool isTablet = ResponsiveWrapper.of(context).isSmallerThan(DESKTOP);

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Epiko Category',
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
                    Icons.castle,
                    size: isMobile ? 40 : 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Epic Tales & Adventures',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Heroic stories and legendary adventures',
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
                      title: _getEpikoTitle(index),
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

  String _getEpikoTitle(int index) {
    const titles = [
      'Biag ni Lam-ang',
      'Ibalong',
      'Hudhud ni Aliguyon',
      'Darangen',
    ];
    return titles[index];
  }

  void _handleVideoTap(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Video: ${_getEpikoTitle(index)}'),
        content: Container(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle_fill, size: 64, color: primaryColor),
                SizedBox(height: 16),
                Text('Epic video content would be displayed here'),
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
        title: Text('Story: ${_getEpikoTitle(index)}'),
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
      'Biag ni Lam-ang: Isang epikong Ilokano tungkol sa bayaning si Lam-ang na may mahiwagang kapangyarihan. Namatay ang kanyang ama at hinanap niya ang mga pumapatay dito.',
      'Ibalong: Epiko mula sa Bicol na nagsasalaysay ng mga pakikipaglaban ng tatlong bayani laban sa mga higante at halimaw sa lupain ng Ibalong.',
      'Hudhud ni Aliguyon: Epikong Ifugao tungkol kay Aliguyon, isang mandirigmang naging kaibigan ng kanyang kaaway pagkatapos ng matagal na digmaan.',
      'Darangen: Epiko ng mga Maranao na nagsasalaysay ng mga pakikipagsapalaran ni Bantugan, ang pinakamalakas na mandirigma sa Bumbaran.',
    ];
    return stories[index];
  }
}