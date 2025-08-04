import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/content_card.dart';

class PabulaCategory extends StatelessWidget {
  final Color primaryColor = Color(0xFF90EE90); // Light green

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveWrapper.of(context).isSmallerThan(TABLET);
    bool isTablet = ResponsiveWrapper.of(context).isSmallerThan(DESKTOP);

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Pabula Category',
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
                    Icons.auto_stories,
                    size: isMobile ? 40 : 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Fables & Moral Stories',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Stories with valuable life lessons and morals',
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
                      title: _getPabulaTitle(index),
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

  String _getPabulaTitle(int index) {
    const titles = [
      'Ang Kuneho at Pagong',
      'Ang Leon at Daga',
      'Ang Langgam at Tipaklong',
      'Ang Matsing at Pagong',
    ];
    return titles[index];
  }

  void _handleVideoTap(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Video: ${_getPabulaTitle(index)}'),
        content: Container(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle_fill, size: 64, color: primaryColor),
                SizedBox(height: 16),
                Text('Fable video content would be displayed here'),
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
        title: Text('Story: ${_getPabulaTitle(index)}'),
        content: Container(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getStoryContent(index),
                  style: TextStyle(fontSize: 16, height: 1.5),
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Moral Lesson:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _getMoralLesson(index),
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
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

  String _getStoryContent(int index) {
    const stories = [
      'Isang araw, nagtunggal ang kuneho at pagong sa takbuhanhan. Akala ng kuneho ay mananalo siya dahil sa kanyang bilis. Pero natulog siya sa gitna ng laban habang patuloy na tumatakbo ang pagong.',
      'May maliit na daga na nahulog sa bitag ng isang malaking leon. Nang humingi ng awa ang daga, pinakawalan siya ng leon. Kalaunan, natulong din ang daga sa leon nang makulong ito sa lambat.',
      'Habang nagsisipag ang langgam na nag-iipon ng pagkain para sa tag-ulan, naglalaro lang naman ang tipaklong. Nang dumating ang malamig na panahon, nagugutom ang tamad na tipaklong.',
      'Nakakita ang matsing ng maraming saging sa kabilang ibayo ng ilog. Hinamon niya ang pagong na makipagkarera. Pero sa kanyang pagmamadali, nahulog siya sa ilog habang ang mabagal na pagong ay nakarating nang ligtas.',
    ];
    return stories[index];
  }

  String _getMoralLesson(int index) {
    const morals = [
      'Ang sipag at tiyaga ay nagdudulot ng tagumpay kaysa sa kakayahan lamang.',
      'Ang maliit man ay makakatulong din sa malakas. Walang taong dapat mong maliitin.',
      'Ang sipag sa pagtatrabaho ay nagdudulot ng magandang kinabukasan.',
      'Ang sobrang kompiyansa at pagmamadali ay maaaring magdulot ng pagkakatalo.',
    ];
    return morals[index];
  }
}