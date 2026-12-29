import 'package:flutter/material.dart';

class NavItem {
  final IconData icon;
  final String label;

  const NavItem(this.icon, this.label);
}

const List<NavItem> navItems = [
  NavItem(Icons.home_outlined, 'Home'),
  NavItem(Icons.favorite_border, 'Favourite'),
  NavItem(Icons.shopping_bag_outlined, 'My Cart'),
  NavItem(Icons.notifications_none, 'Notifications'),
  NavItem(Icons.person_outline, 'Profile'),
];

const int cartIndex = 2;
