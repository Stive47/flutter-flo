import 'package:flutter/material.dart';
import 'colors.dart';
import 'home_screen.dart';
import 'message_screen.dart';
import 'secrete_chats.dart';

// My main layout
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // my pages list
final List<Widget> _pages = [
  HomeScreen(),

  Scaffold(
    body: Center(
      child: Text('Articles coming soon...'),
    ),
  ),

  SecreteChatsScreen(),


  MessagesScreen(),

  Scaffold(
    body: Center(
      child: Text('Partenaire coming soon...'),
    ),
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.textSecondary.withOpacity(0.1))),
          color: Colors.white,
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.tealAccent,
          unselectedItemColor: AppColors.navItemUnselected,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10, letterSpacing: 0.2),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 10, letterSpacing: 0.2),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.calendar_today_outlined, size: 24)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.calendar_today, size: 24)),
              label: 'Aujourd\'hui',
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.grid_view_outlined, size: 24)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.grid_view, size: 24)),
              label: 'Articles',
            ),
              BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.masks, size: 24)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.grid_view, size: 24)),
              label: 'Secrete Chats',
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.chat_bubble_outline, size: 24)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.chat_bubble, size: 24)),
              label: 'Messages',
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.people_outline, size: 24)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0, top: 4.0), child: Icon(Icons.people, size: 24)),
              label: 'Partenaire',
            ),
          ],
        ),
      ),
    );
  }
}

