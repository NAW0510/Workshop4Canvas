import 'package:flutter/material.dart';

class navbar extends StatelessWidget {
  final int currentIndex; // tab mana yang aktif
  final void Function(int) onTap; // callback saat tab ditekan
  final List<NavigationDestination> items; // daftar tab-nya

  const navbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: items,
    );
  }
}
