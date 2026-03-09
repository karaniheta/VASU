import 'package:flutter/material.dart';
import 'package:vasu/screens/VAHNI.dart';
import 'package:vasu/screens/profile.dart';
import '../screens/home_screen.dart';
import '../screens/course_screen.dart';
import '../screens/camera_screen.dart';
// import '../screens/vahni_chat_screen.dart'; // Import your Chatbot screen
// import '../screens/profile_screen.dart';   // Import your Profile screen

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  void navigate(BuildContext context, int index) {
    if (index == currentIndex) return;

    Widget screen;

    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 1:
        screen = const CoursesScreen();
        break;
      case 2:
        screen = const CameraScreen();
        break;
      case 3:
        // Replace with your VAHNI Chatbot Screen class
        screen = VahniChatScreen(); 
        break;
      case 4:
      default:
        // Replace with your Profile Screen class
        screen = const ProfileScreen(); 
    }

    // Using PageRouteBuilder to remove the sliding animation for a snappier feel
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation1, animation2) => screen,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Theme colors used in Camera and Courses screens
    const Color activeColor = Color(0xff7A1E1E);
    const Color inactiveColor = Colors.grey;
    const Color bgColor = Color(0xffFAF6F0);

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => navigate(context, index),
        
        // --- Theme Styling ---
        backgroundColor: bgColor,
        selectedItemColor: activeColor,
        unselectedItemColor: inactiveColor,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        showUnselectedLabels: true,
        elevation: 0,
        
        // --- Navigation Items ---
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: "Courses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_enhance_outlined),
            activeIcon: Icon(Icons.camera_enhance),
            label: "Camera",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology_outlined), // AI style icon for VAHNI
            activeIcon: Icon(Icons.psychology),
            label: "VAHNI",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}