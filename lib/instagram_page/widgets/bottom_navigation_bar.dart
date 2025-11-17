import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/widgets/profile_avatar.dart';

class InstagramCustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const InstagramCustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        iconSize: 25,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        enableFeedback: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline_outlined),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.send_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(
            icon: ProfileAvatar(size: 30, ringWidth: 0, borderWidht: 0),
            label: '',
          ),
        ],
      ),
    );
  }
}
