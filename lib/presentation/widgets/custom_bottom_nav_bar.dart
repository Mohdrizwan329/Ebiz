import 'package:flutter/material.dart';
import 'package:ebiz/core/themes/const_colors.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavigationBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  Widget buildIcon(int index, IconData icon) {
    final bool isSelected = index == currentIndex;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: isSelected ? ConstColors.buttonColor : Colors.white70,
        size: 24,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: ConstColors.buttonColor,
      unselectedItemColor: Colors.white70,
      backgroundColor: ConstColors.buttonColor,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: [
        BottomNavigationBarItem(icon: buildIcon(0, Icons.home), label: ""),
        BottomNavigationBarItem(
          icon: buildIcon(1, Icons.support_agent),
          label: "",
        ),
        BottomNavigationBarItem(icon: buildIcon(2, Icons.policy), label: ""),
        BottomNavigationBarItem(icon: buildIcon(3, Icons.person), label: ""),
      ],
    );
  }
}
