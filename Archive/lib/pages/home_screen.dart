import 'package:flutter/material.dart';
import '../core/theme_provider.dart';
import 'dashboard_page.dart';
import 'form_page.dart';
import 'list_page.dart';

class HomeScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const HomeScreen({super.key, required this.themeProvider});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(),
      FormPage(),
      ListPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter App"),

        actions: [
          Switch(
            value: widget.themeProvider.isDark,
            onChanged: (_) {
              widget.themeProvider.toggleTheme();
            },
          )
        ],
      ),

      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: "Form"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "List"),
        ],
      ),
    );
  }
}