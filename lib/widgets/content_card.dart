import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ContentCard extends StatelessWidget {
  final String title;
  final Color primaryColor;
  final VoidCallback? onVideoTap;
  final VoidCallback? onStoryTap;

  const ContentCard({
    Key? key,
    required this.title,
    required this.primaryColor,
    this.onVideoTap,
    this.onStoryTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveWrapper.of(context).isSmallerThan(TABLET);
    
    return Container(
      margin: EdgeInsets.all(isMobile ? 8.0 : 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with title
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: isMobile ? 14 : 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Content area with placeholder image
          Expanded(
            child: Container(
              margin: EdgeInsets.all(isMobile ? 8.0 : 12.0),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  Icons.image,
                  size: isMobile ? 40 : 60,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ),
          // Action buttons
          Container(
            padding: EdgeInsets.all(isMobile ? 8.0 : 12.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    'Video',
                    primaryColor,
                    Icons.play_circle_fill,
                    onVideoTap,
                    isMobile,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _buildActionButton(
                    context,
                    'Story',
                    primaryColor.withOpacity(0.7),
                    Icons.book,
                    onStoryTap,
                    isMobile,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    Color color,
    IconData icon,
    VoidCallback? onTap,
    bool isMobile,
  ) {
    return InkWell(
      onTap: onTap ?? () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label feature coming soon!'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: isMobile ? 8.0 : 12.0,
          horizontal: isMobile ? 12.0 : 16.0,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: isMobile ? 16 : 18,
            ),
            SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 12 : 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}