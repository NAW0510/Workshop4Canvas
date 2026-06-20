import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final _controller = TextEditingController();
  String _query = '';

  static const _allItems = [
    {'icon': Icons.local_pizza, 'name': 'Pizza Margherita', 'price': 'Rp 45.000', 'category': 'Pizza'},
    {'icon': Icons.local_pizza, 'name': 'Pizza Pepperoni', 'price': 'Rp 50.000', 'category': 'Pizza'},
    {'icon': Icons.ramen_dining, 'name': 'Ramen Spicy', 'price': 'Rp 38.000', 'category': 'Mie'},
    {'icon': Icons.ramen_dining, 'name': 'Ramen Miso', 'price': 'Rp 40.000', 'category': 'Mie'},
    {'icon': Icons.lunch_dining, 'name': 'Burger Classic', 'price': 'Rp 35.000', 'category': 'Burger'},
    {'icon': Icons.lunch_dining, 'name': 'Burger Cheese', 'price': 'Rp 40.000', 'category': 'Burger'},
    {'icon': Icons.rice_bowl, 'name': 'Nasi Goreng', 'price': 'Rp 25.000', 'category': 'Nasi'},
    {'icon': Icons.rice_bowl, 'name': 'Nasi Ayam Geprek', 'price': 'Rp 22.000', 'category': 'Nasi'},
    {'icon': Icons.kebab_dining, 'name': 'Kebab Daging', 'price': 'Rp 30.000', 'category': 'Snack'},
    {'icon': Icons.cake, 'name': 'Cheesecake', 'price': 'Rp 28.000', 'category': 'Dessert'},
    {'icon': Icons.icecream, 'name': 'Es Krim Coklat', 'price': 'Rp 15.000', 'category': 'Dessert'},
    {'icon': Icons.local_cafe, 'name': 'Kopi Latte', 'price': 'Rp 20.000', 'category': 'Minuman'},
  ];

  static const _categories = [
    {'label': 'Pizza', 'icon': Icons.local_pizza},
    {'label': 'Mie', 'icon': Icons.ramen_dining},
    {'label': 'Burger', 'icon': Icons.lunch_dining},
    {'label': 'Nasi', 'icon': Icons.rice_bowl},
    {'label': 'Dessert', 'icon': Icons.cake},
    {'label': 'Minuman', 'icon': Icons.local_cafe},
  ];

  List<Map<String, Object>> get _filtered {
    if (_query.isEmpty) return _allItems;
    return _allItems.where((item) => (item['name'] as String).toLowerCase().contains(_query.toLowerCase())).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AnimationConfiguration.synchronized(
              duration: const Duration(milliseconds: 500),
              child: SlideAnimation(
                verticalOffset: -30,
                child: FadeInAnimation(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SearchBar(
                      controller: _controller,
                      hintText: 'Cari menu makanan...',
                      leading: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(Icons.search),
                      ),
                      trailing: [
                        if (_query.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _controller.clear();
                              setState(() => _query = '');
                            },
                          ),
                      ],
                      onChanged: (value) => setState(() => _query = value),
                    ),
                  ),
                ),
              ),
            ),
            if (_query.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimationConfiguration.synchronized(
                      duration: const Duration(milliseconds: 400),
                      child: FadeInAnimation(
                        child: Text('Kategori', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    AnimationLimiter(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(_categories.length, (i) {
                          final cat = _categories[i];
                          return AnimationConfiguration.staggeredList(
                            position: i,
                            duration: const Duration(milliseconds: 400),
                            child: SlideAnimation(
                              horizontalOffset: 40,
                              child: FadeInAnimation(
                                child: ActionChip(
                                  avatar: Icon(cat['icon'] as IconData, size: 18),
                                  label: Text(cat['label'] as String),
                                  onPressed: () {
                                    _controller.text = cat['label'] as String;
                                    setState(() => _query = cat['label'] as String);
                                  },
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                    AnimationConfiguration.synchronized(
                      duration: const Duration(milliseconds: 400),
                      child: FadeInAnimation(
                        child: Text('Rekomendasi', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            Expanded(
              child: filtered.isEmpty
                  ? AnimationConfiguration.synchronized(
                      duration: const Duration(milliseconds: 500),
                      child: ScaleAnimation(
                        child: FadeInAnimation(
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.search_off, size: 64, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
                                const SizedBox(height: 12),
                                Text('Menu tidak ditemukan', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : AnimationLimiter(
                      key: ValueKey(_query),
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final item = filtered[i];
                          return AnimationConfiguration.staggeredList(
                            position: i,
                            duration: const Duration(milliseconds: 450),
                            child: SlideAnimation(
                              verticalOffset: 50,
                              child: FadeInAnimation(
                                child: Card(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: theme.colorScheme.secondaryContainer,
                                      child: Icon(item['icon'] as IconData, color: theme.colorScheme.onSecondaryContainer),
                                    ),
                                    title: Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    subtitle: Text(item['category'] as String),
                                    trailing: Text(item['price'] as String, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
