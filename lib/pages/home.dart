import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final AnimationController _promoController;
  late final AnimationController _menuController;
  late final Animation<Offset> _headerSlide;
  late final Animation<double> _headerFade;
  late final Animation<Offset> _promoSlide;
  late final Animation<double> _promoFade;

  static const _menuItems = [
    {'icon': Icons.local_pizza, 'name': 'Pizza Margherita', 'price': 'Rp 45.000', 'desc': 'Tomat, mozzarella, basil segar'},
    {'icon': Icons.ramen_dining, 'name': 'Ramen Spicy', 'price': 'Rp 38.000', 'desc': 'Kuah pedas, telur, nori, chashu'},
    {'icon': Icons.lunch_dining, 'name': 'Burger Classic', 'price': 'Rp 35.000', 'desc': 'Beef patty, keju, sayuran segar'},
    {'icon': Icons.rice_bowl, 'name': 'Nasi Goreng', 'price': 'Rp 25.000', 'desc': 'Nasi goreng spesial, telur, ayam'},
    {'icon': Icons.kebab_dining, 'name': 'Kebab Daging', 'price': 'Rp 30.000', 'desc': 'Daging sapi, sayuran, saus spesial'},
    {'icon': Icons.cake, 'name': 'Cheesecake', 'price': 'Rp 28.000', 'desc': 'Creamy cheesecake, topping berry'},
  ];

  @override
  void initState() {
    super.initState();

    _headerController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _headerSlide = Tween<Offset>(begin: const Offset(-0.3, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _headerController, curve: Curves.easeOut));
    _headerFade = CurvedAnimation(parent: _headerController, curve: Curves.easeIn);

    _promoController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _promoSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _promoController, curve: Curves.easeOut));
    _promoFade = CurvedAnimation(parent: _promoController, curve: Curves.easeIn);

    _menuController = AnimationController(vsync: this, duration: Duration(milliseconds: 200 * _menuItems.length + 400));

    _headerController.forward();
    Future.delayed(const Duration(milliseconds: 300), () => _promoController.forward());
    Future.delayed(const Duration(milliseconds: 600), () => _menuController.forward());
  }

  @override
  void dispose() {
    _headerController.dispose();
    _promoController.dispose();
    _menuController.dispose();
    super.dispose();
  }

  Animation<double> _menuItemFade(int index) {
    final start = (index * 0.12).clamp(0.0, 0.7);
    final end = (start + 0.3).clamp(0.0, 1.0);
    return CurvedAnimation(
      parent: _menuController,
      curve: Interval(start, end, curve: Curves.easeIn),
    );
  }

  Animation<Offset> _menuItemSlide(int index) {
    final start = (index * 0.12).clamp(0.0, 0.7);
    final end = (start + 0.3).clamp(0.0, 1.0);
    return Tween<Offset>(begin: const Offset(0.4, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: _menuController, curve: Interval(start, end, curve: Curves.easeOut)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = context.watch<ThemeProvider>().isDarkMode;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SlideTransition(
              position: _headerSlide,
              child: FadeTransition(
                opacity: _headerFade,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Menu Makanan', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Pilih menu favoritmu!', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                    Row(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 350),
                          transitionBuilder: (child, anim) => RotationTransition(
                            turns: Tween(begin: 0.75, end: 1.0).animate(anim),
                            child: ScaleTransition(scale: anim, child: child),
                          ),
                          child: Icon(
                            isDark ? Icons.dark_mode : Icons.light_mode,
                            key: ValueKey(isDark),
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Switch(
                          value: isDark,
                          onChanged: (_) => context.read<ThemeProvider>().toggleTheme(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SlideTransition(
              position: _promoSlide,
              child: FadeTransition(
                opacity: _promoFade,
                child: SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _promoCard(theme, isDark, 'Promo Hari Ini', 'Diskon 20% semua pizza!', Icons.local_offer),
                      const SizedBox(width: 12),
                      _promoCard(theme, isDark, 'Gratis Ongkir', 'Min. pembelian Rp 50.000', Icons.delivery_dining),
                      const SizedBox(width: 12),
                      _promoCard(theme, isDark, 'Menu Baru', 'Coba ramen spicy terbaru!', Icons.new_releases),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _menuItemFade(0),
              child: Text('Semua Menu', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            ...List.generate(_menuItems.length, (i) {
              final item = _menuItems[i];
              return SlideTransition(
                position: _menuItemSlide(i),
                child: FadeTransition(
                  opacity: _menuItemFade(i),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(item['icon'] as IconData, color: theme.colorScheme.onPrimaryContainer),
                      ),
                      title: Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(item['desc'] as String),
                      trailing: Text(item['price'] as String, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _promoCard(ThemeData theme, bool isDark, String title, String subtitle, IconData icon) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black12,
            blurRadius: isDark ? 8 : 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: theme.colorScheme.onPrimaryContainer),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onPrimaryContainer)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(fontSize: 12, color: theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.7))),
        ],
      ),
    );
  }
}
