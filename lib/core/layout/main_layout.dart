import 'package:byte_boutique/core/widgets/bottom_nav_bar.dart';
import 'package:byte_boutique/features/cart/presentation/view/cart_screen.dart';
import 'package:byte_boutique/features/favourite/presentation/view/favourite_screen.dart';
import 'package:byte_boutique/features/home/presentation/view/home_view.dart';
import 'package:byte_boutique/features/notifications/presentation/view/notifications_screen.dart';
import 'package:byte_boutique/features/profile/presentation/view/profile_view.dart';
//
//import 'package:byte_boutique/features/store/presentation/home_view.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _index = 0;

  static const List<Widget> _pages = [
    HomeView(productsRepo:productsRepo),
    FavouriteScreen(),
    CartScreen(),
    NotificationsScreen(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _index, children: _pages),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}