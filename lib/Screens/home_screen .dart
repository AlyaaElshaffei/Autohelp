import 'package:auto_help/Screens/history.dart';
import 'package:auto_help/Screens/map.dart';
import 'package:auto_help/Screens/messages.dart';
import 'package:auto_help/Screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.type});
  final String type;

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  int _selectedBottomIndex = 0;
  final mapController = MapController();

  @override
  Widget build(BuildContext context) {
    final List<Widget> _bottomPages = [
      MapScreen(mapController: mapController, type: widget.type),
      HistoryScreen(),
      MessagesScreen(type: widget.type),
      ProfileScreen(),
    ];

    return Scaffold(
      body: _bottomPages[_selectedBottomIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedBottomIndex,
        onTap: (index) {
          setState(() {
            _selectedBottomIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
