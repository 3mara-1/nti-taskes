import 'package:flutter/material.dart';
import 'package:whatsapp/feature/view/screens/calls_screen.dart';
import 'package:whatsapp/feature/view/screens/chats_screen.dart';
import 'package:whatsapp/feature/view/screens/community_screen.dart';
import 'package:whatsapp/feature/view/screens/updates_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
    int _selectedIndex = 0;
    final List<Widget> _pages = [
      ChatsBody(),
      CommunityScreen(),
      UpdatesScreen(),
      CallsBody(),
    
  ];
   void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF111B21), // WhatsApp dark theme color
      appBar: AppBar(
        backgroundColor: Color(0xFF111B21), // WhatsApp green color
        title: Text(
          'WatsApp',
          style: TextStyle(
            letterSpacing: 1,
            fontSize: 25,
            color: Color(0xffE9EDEF),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.camera_alt_sharp, color: Colors.white),
            onPressed: () {
              // Search action
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              // More options action
            },
          ),
        ],
      ),
    
     body: _pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                debugPrint('New chat button pressed');
                // هنا يمكنك إضافة المنطق لفتح شاشة محادثة جديدة
              },
              backgroundColor: const Color(0xFF25D366),
              child: const Icon(
                Icons.message,
                color: Colors.white,
              ),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        // The code you provided
        backgroundColor: const Color(0xFF111B21), // WhatsApp dark theme color
        selectedItemColor: const Color(0xFF25D366), // WhatsApp green color
        unselectedItemColor: Colors.grey, // Added for a complete look
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        

        
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.update),
            label: 'Updates',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Calls',
          ),
        ],

        currentIndex: _selectedIndex, // Binds to the selected index
        onTap: _onItemTapped, // Callback function on tap
      ),
    );
  }
}