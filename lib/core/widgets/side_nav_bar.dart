import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/nav_items.dart';
import 'package:flutter/material.dart';

class SideNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SideNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      color: AppColors.white,
      child: Material(
        type: MaterialType.transparency,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
          children: [
            for (var i = 0; i < navItems.length; i++) _item(i),
          ],
        ),
      ),
    );
  }

  Widget _item(int index) {
    final item = navItems[index];
    final selected = index == currentIndex;
    return ListTile(
      selected: selected,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: Icon(
        item.icon,
        color: selected ? AppColors.primary : AppColors.blueGrey,
      ),
      title: Text(
        item.label,
        style: selected ? TextStyles.bold15 : TextStyles.medium16,
      ),
      onTap: () => onTap(index),
    );
  }
}
