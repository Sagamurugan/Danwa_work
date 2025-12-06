import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SidebarX Basic Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final SidebarXController _controller =
  SidebarXController(selectedIndex: 0, extended: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [

          SidebarX(
            controller: _controller,
            theme: SidebarXTheme(
              decoration: BoxDecoration(
                color: Colors.blue.shade800,
              ),
              textStyle: const TextStyle(color: Colors.white),
              selectedTextStyle: const TextStyle(color: Colors.white),
              iconTheme: const IconThemeData(color: Colors.white70),
              selectedIconTheme: const IconThemeData(color: Colors.white),
            ),
            extendedTheme: SidebarXTheme(
              width: 200,
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
              ),
            ),
            items: const [
              SidebarXItem(icon: Icons.home, label: 'Home'),
              SidebarXItem(icon: Icons.person, label: 'Profile'),
              SidebarXItem(icon: Icons.settings, label: 'Settings'),
            ],
          ),


          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return _buildScreen(_controller.selectedIndex);
              },
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildScreen(int index) {
    switch (index) {
      case 0:
        return const Center(
          child: Text("Home Screen", style: TextStyle(fontSize: 24)),
        );
      case 1:
        return const Center(
          child: Text("Profile Screen", style: TextStyle(fontSize: 24)),
        );
      case 2:
        return const Center(
          child: Text("Settings Screen", style: TextStyle(fontSize: 24)),
        );
      default:
        return const Center(
          child: Text("Unknown Screen", style: TextStyle(fontSize: 24)),
        );
    }
  }
}
