import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deguzman/constants.dart';
import 'package:deguzman/screens/newsfeed_screen.dart';
import 'package:deguzman/screens/notification_screen.dart';
import 'package:deguzman/screens/profile_screen.dart';
import 'package:deguzman/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  // Pangalan mo, lalabas sa app bar kapag nasa Profile tab
  static const String _profileName = 'Chryst Andrei De Guzman';

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isProfile = _selectedIndex == 2;

    return Scaffold(
      appBar: AppBar(
        shadowColor: fbTextColorWhite,
        elevation: 2,
        title: isProfile
            ? CustomText(
                text: _profileName,
                fontSize: ScreenUtil().setSp(18),
                color: fbPrimary,
                fontWeight: FontWeight.bold,
              )
            : CustomText(
                text: 'PESBUK',
                fontSize: ScreenUtil().setSp(25),
                color: fbPrimary,
                fontFamily: 'Klavika',
                fontWeight: FontWeight(700),
              ),
      ),

      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: fbPrimary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });

    _pageController.jumpToPage(value);
  }
}
