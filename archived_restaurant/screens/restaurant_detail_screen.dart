import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import '../models/models.dart';
import '../widgets/menu_item_card.dart';
import 'cart_screen.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({
    Key? key,
    required this.restaurant,
  }) : super(key: key);

  @override
  State<RestaurantDetailScreen> createState() =>
      _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final List<MenuItem> menuItems = [
    MenuItem(
      id: '1',
      name: 'Classic Margherita',
      description:
          'Fresh mozzarella, tomatoes, and basil on a crispy crust',
      image: 'https://images.unsplash.com/photo-1571407634114-c6265f6969f3?w=400',
      price: 12.99,
      rating: 4.8,
      category: 'Pizza',
    ),
    MenuItem(
      id: '2',
      name: 'Pepperoni Supreme',
      description:
          'Loaded with pepperoni, extra cheese, and Italian herbs',
      image: 'https://images.unsplash.com/photo-1628840042765-356cda07f4ee?w=400',
      price: 14.99,
      rating: 4.9,
      category: 'Pizza',
    ),
    MenuItem(
      id: '3',
      name: 'Garlic Bread',
      description: 'Crispy bread with garlic butter and herbs',
      image: 'https://images.unsplash.com/photo-1599599810694-b3b4efb9b4be?w=400',
      price: 5.99,
      rating: 4.5,
      category: 'Sides',
    ),
    MenuItem(
      id: '4',
      name: 'Caesar Salad',
      description: 'Crisp romaine with croutons and parmesan cheese',
      image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
      price: 8.99,
      rating: 4.6,
      category: 'Salads',
    ),
  ];

  String selectedCategory = 'Pizza';
  int cartCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 250,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.surfaceColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Container(
                    color: AppTheme.dividerColor,
                    child: Image.network(
                      widget.restaurant.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppTheme.dividerColor,
                          child: const Icon(
                            Icons.restaurant,
                            size: 60,
                          ),
                        );
                      },
                    ),
                  ),
                  // Gradient Overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
              ),
            ],
          ),

          // Restaurant Info
          SliverToBoxAdapter(
            child: Container(
              color: AppTheme.surfaceColor,
              padding: const EdgeInsets.all(AppTheme.spacingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.restaurant.name,
                              style: AppTheme.headingMd,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.restaurant.cuisine,
                              style: AppTheme.bodySm,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppTheme.spacingMd,
                          vertical: AppTheme.spacingSm,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentColor.withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.star_filled,
                              size: 16,
                              color: AppTheme.accentColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.restaurant.rating}',
                              style: AppTheme.labelMd.copyWith(
                                color: AppTheme.accentColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spacingMd),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoChip(
                          icon: Icons.timer,
                          label: widget.restaurant.deliveryTime,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingMd),
                      Expanded(
                        child: _InfoChip(
                          icon: Icons.local_shipping,
                          label: widget.restaurant.deliveryFee,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Menu Categories
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMd,
                    vertical: AppTheme.spacingMd,
                  ),
                  child: Text(
                    'Menu',
                    style: AppTheme.headingSm,
                  ),
                ),
                SizedBox(
                  height: 45,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingMd,
                    ),
                    children: ['Pizza', 'Sides', 'Salads', 'Drinks']
                        .map((category) {
                      final isSelected = selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedCategory = category;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppTheme.spacingMd,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.accentColor
                                  : AppTheme.dividerColor,
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusMd),
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: AppTheme.labelMd.copyWith(
                                  color: isSelected
                                      ? AppTheme.primaryColor
                                      : AppTheme.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          SliverPadding(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppTheme.spacingMd,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          cartCount++;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${menuItems[index].name} added to cart',
                            ),
                            duration: const Duration(milliseconds: 800),
                            backgroundColor: AppTheme.accentColor,
                          ),
                        );
                      },
                      child: MenuItemCard(item: menuItems[index]),
                    ),
                  );
                },
                childCount: menuItems.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: AppTheme.spacingLg),
          ),
        ],
      ),
      floatingActionButton: cartCount > 0
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CartScreen(),
                  ),
                );
              },
              backgroundColor: AppTheme.accentColor,
              label: Text(
                'View Cart ($cartCount)',
                style: AppTheme.labelMd.copyWith(
                  color: AppTheme.primaryColor,
                ),
              ),
              icon: const Icon(
                Icons.shopping_bag,
                color: AppTheme.primaryColor,
              ),
            )
          : null,
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMd,
        vertical: AppTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        border: Border.all(color: AppTheme.dividerColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppTheme.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTheme.bodySm,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
