import 'package:byte_boutique/core/utils/app_images.dart';

class NavItem {
  final String icon;
  final String label;

  const NavItem(this.icon, this.label);
}

const List<NavItem> navItems = [
  NavItem(AppImages.homeIcon, 'Home'),
  NavItem(AppImages.heartIcon, 'Favourite'),
  NavItem(AppImages.bagIcon, 'My Cart'),
  NavItem(AppImages.notificationsIcon, 'Notifications'),
  NavItem(AppImages.profileIcon, 'Profile'),
];

const int cartIndex = 2;