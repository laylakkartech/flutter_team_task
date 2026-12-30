import 'package:byte_boutique/core/widgets/bottom_nav_bar.dart';
import 'package:byte_boutique/features/home/presentation/view/home_view.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  final ProductsRepo productsRepo;

  const MainLayout({super.key, required this.productsRepo});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _index,
          children: [
            HomeView(productsRepo: widget.productsRepo),
            const Center(child: Text('Favourite')),
            const Center(child: Text('My Cart')),
            const Center(child: Text('Notifications')),
            const Center(child: Text('Profile')),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}