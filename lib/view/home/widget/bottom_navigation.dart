import 'package:flutter/material.dart';
import 'package:one/view/chat/chat_screen.dart';
import 'package:one/view/compaint/complain_screen.dart';
import 'package:one/view/damage/damage_screen.dart';
import 'package:one/view/home/home_screen.dart';
import 'package:one/view/laundry/laundry_screen.dart';

class CustomBottomNavigation extends StatefulWidget {
  const CustomBottomNavigation({super.key});

  @override
  _CustomBottomNavigationState createState() => _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = [
    const HomeScreen(),
    const LaundryScreen(),
    const ComplaintScreen(),
    const DamageScreen(),
    const ChatScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 65,
          indicatorColor: Colors.orange.shade300,
          labelTextStyle: MaterialStateProperty.all(
            const TextStyle(
              fontSize: 14.9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        child: NavigationBar(
          elevation: 10,
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onItemTapped,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_laundry_service_outlined),
              label: 'Laundry',
            ),
            NavigationDestination(
              icon: Icon(Icons.support_agent_outlined),
              label: 'Complaint',
            ),
            NavigationDestination(
              icon: Icon(Icons.water_damage),
              label: 'Damage',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'Chat',
            ),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: _selectedIndex,
      //   onTap: _onItemTapped,
      //   type: BottomNavigationBarType.fixed,
      //   backgroundColor: Colors.orange,
      //   selectedItemColor: Colors.black,
      //   unselectedItemColor: Colors.white,
      //   items: const [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home),
      //       label: 'Home',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.local_laundry_service),
      //       label: 'Laundry',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.support_agent),
      //       label: 'Complaint',
      //     ),
      //     // BottomNavigationBarItem(
      //     //   icon: Icon(Icons.dangerous),
      //     //   label: 'Damage',
      //     // ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.chat),
      //       label: 'Chat',
      //     ),
      //   ],
      // ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
