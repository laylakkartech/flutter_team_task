import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/widgets/bottom_nav_bar.dart';
import 'package:byte_boutique/features/cart/presentation/view/cart_screen.dart';
import 'package:byte_boutique/features/favourite/presentation/view/favourite_screen.dart';
import 'package:byte_boutique/features/home/presentation/view/home_view.dart';
import 'package:byte_boutique/features/side_menu/presentation/view/side_menu.dart';
import 'package:byte_boutique/features/notifications/presentation/view/notifications_screen.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo_impl.dart';
import 'package:byte_boutique/features/profile/presentation/view/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>(); // للتحكم بفتح Drawer من HomeView
  int _index = 0;
  late final ProductsRepo _productsRepo;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _productsRepo = ProductsRepoImpl(apiService: ApiService());
    _pages = [
      HomeView(
        productsRepo: _productsRepo,
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      const FavouriteScreen(),
      const CartScreen(),
      const NotificationsScreen(),
      const ProfileView(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        width: 280.w,
        child: const SideMenuView(),
      ),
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