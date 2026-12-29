import 'package:byte_boutique/core/layout/adaptive_layout.dart';
import 'package:byte_boutique/core/widgets/bottom_nav_bar.dart';
import 'package:byte_boutique/core/widgets/side_nav_bar.dart';
import 'package:byte_boutique/features/store/presentation/home_view.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _index = 0;

  final GlobalKey _bodyKey = GlobalKey();

  static const List<Widget> _pages = [
    HomeView(),
    Center(child: Text('Favourite')),
    Center(child: Text('My Cart')),
    Center(child: Text('Notifications')),
    Center(child: Text('Profile')),
  ];

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final body = IndexedStack(key: _bodyKey, index: _index, children: _pages);

    final compact = Scaffold(
      body: SafeArea(bottom: false, child: body),
      bottomNavigationBar: BottomNavBar(currentIndex: _index, onTap: _select),
    );

    return AdaptiveLayout(
      mobile: compact,
      tablet: compact,
      desktop: Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              SideNavBar(currentIndex: _index, onTap: _select),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}
