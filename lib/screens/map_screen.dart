import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            print('Web resource error: ${error.description}');
          },
        ),
      )
      ..addJavaScriptChannel(
        'navigate',
        onMessageReceived: (JavaScriptMessage message) {
          _navigateToCategory(message.message);
        },
      )
      ..loadFlutterAsset('assets/html/3d_map.html');
  }

  void _navigateToCategory(String category) {
    String route;
    switch (category.toLowerCase()) {
      case 'alamat':
        route = '/alamat';
        break;
      case 'epiko':
        route = '/epiko';
        break;
      case 'pabula':
        route = '/pabula';
        break;
      default:
        return;
    }
    
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveScaledBox(
        width: ResponsiveValue<double>(
          context,
          defaultValue: 411.0,
          valueWhen: [
            Condition.smallerThan(name: TABLET, value: 411.0),
            Condition.largerThan(name: MOBILE, value: 768.0),
          ],
        ).value,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF87CEEB),
                    Color(0xFFE0F6FF),
                  ],
                ),
              ),
            ),
            WebViewWidget(controller: _controller),
            if (_isLoading)
              Center(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading 3D Map...',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            // Responsive floating action button for menu
            Positioned(
              top: ResponsiveValue<double>(
                context,
                defaultValue: 50.0,
                valueWhen: [
                  Condition.smallerThan(name: TABLET, value: 40.0),
                  Condition.largerThan(name: MOBILE, value: 60.0),
                ],
              ).value,
              right: 20,
              child: FloatingActionButton(
                mini: ResponsiveWrapper.of(context).isSmallerThan(TABLET),
                backgroundColor: Colors.white.withOpacity(0.9),
                child: Icon(
                  Icons.info_outline,
                  color: Colors.blue[700],
                ),
                onPressed: () {
                  _showInfoDialog();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('3D Map Navigation'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Explore the 3D floating island and click on the category buttons:'),
              SizedBox(height: 10),
              _buildInfoItem('🏠 Alamat', 'Traditional Filipino stories'),
              _buildInfoItem('⚔️ Epiko', 'Epic tales and adventures'),
              _buildInfoItem('📚 Pabula', 'Fables and moral stories'),
              SizedBox(height: 10),
              Text('Use mouse/touch to rotate and zoom the 3D map.'),
            ],
          ),
          actions: [
            TextButton(
              child: Text('Got it!'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoItem(String icon, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(icon, style: TextStyle(fontSize: 16)),
          SizedBox(width: 8),
          Expanded(child: Text(description)),
        ],
      ),
    );
  }
}