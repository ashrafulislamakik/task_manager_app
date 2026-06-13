import 'package:flutter/material.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() =>
      _MainBottomNavScreenState();
}

class _MainBottomNavScreenState
    extends State<MainBottomNavScreen> {

  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const Center(child: Text('New Task')),
    const Center(child: Text('Progress Task')),
    const Center(child: Text('Completed Task')),
    const Center(child: Text('Cancelled Task')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
      ),

      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,

        onTap: (index) {
          _selectedIndex = index;
          setState(() {});
        },

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.fiber_new),
            label: 'New',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.pending_actions),
            label: 'Progress',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'Completed',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.cancel),
            label: 'Cancelled',
          ),
        ],
      ),
    );
  }
}