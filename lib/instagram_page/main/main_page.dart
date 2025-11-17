// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:screen_designs/instagram_page/insta_screens/home_screen.dart';
import 'package:screen_designs/instagram_page/insta_screens/message_screen.dart';
import 'package:screen_designs/instagram_page/insta_screens/profile_screen.dart';
import 'package:screen_designs/instagram_page/insta_screens/reels_screen.dart';
import 'package:screen_designs/instagram_page/insta_screens/search_screen.dart';
import 'package:screen_designs/instagram_page/utilities/user_utilities.dart';
import 'package:screen_designs/instagram_page/widgets/bottom_navigation_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    InstagramHomePage(),
    ReelsScreen(),
    MessageScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      bottomNavigationBar: InstagramCustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
    );
  }

  PreferredSizeWidget? _buildAppBar() {
    switch (_selectedIndex) {
      case 0:
        // Ana Sayfa AppBar
        return AppBar(
          title: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(overlayColor: Colors.transparent),
            child: Row(
              children: const [
                Text(
                  'Senin için',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Icon(Icons.expand_more, size: 20, color: Colors.white),
                ),
              ],
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.favorite_outline),
            ),
          ],
        );

      case 1:
        // Reels sayfasında AppBar yok
        return null;

      case 2:
        // Mesajlar app bar
        return AppBar(
          leading: IconButton(
            onPressed: () {},
            icon: Icon(Icons.mode_edit_outline),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                UserUtilities().username,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.expand_more),
            ],
          ),
          actions: [SizedBox(width: 48)],
        );

      case 3:
        // 🔍 Arama app bar
        return AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          title: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: SearchAnchor(
              builder: (context, controller) {
                return ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: 40,
                    maxHeight: 40,
                  ),
                  child: SearchBar(
                    controller: controller,
                    hintText: 'Ara',
                    hintStyle: const WidgetStatePropertyAll(
                      TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                    leading: const Icon(
                      Icons.search,
                      color: Colors.white54,
                      size: 20,
                    ),
                    backgroundColor: const WidgetStatePropertyAll(
                      Colors.white10,
                    ),
                    elevation: const WidgetStatePropertyAll(0),
                    textStyle: const WidgetStatePropertyAll(
                      TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    padding: const WidgetStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    ),
                    onTap: () => controller.openView(),
                  ),
                );
              },
              suggestionsBuilder: (context, controller) {
                final query = controller.text.toLowerCase();
                final suggestions = [
                  'enes._.dgn',
                  'flutter ui',
                  'trendler',
                  'reels',
                  'senin için',
                ].where((item) => item.contains(query)).toList();

                return List.generate(suggestions.length, (index) {
                  final suggestion = suggestions[index];
                  return ListTile(
                    leading: const Icon(Icons.history, color: Colors.white54),
                    title: Text(
                      suggestion,
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () {
                      controller.closeView(suggestion);
                    },
                  );
                });
              },
            ),
          ),
          actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))],
        );

      case 4:
        // 👤 Profil app bar
        return AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.add)),
          title: Row(
            spacing: 4,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ?UserUtilities().isPrivateProfile
                  ? Icon(Icons.lock_outline, size: 18)
                  : null,
              Text(
                UserUtilities().username,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.expand_more),
            ],
          ),
          actions: [IconButton(onPressed: () {}, icon: Icon(Icons.menu))],
        );

      default:
        return null;
    }
  }
}
