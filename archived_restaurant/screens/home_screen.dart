import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import '../models/models.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/cuisine_chip.dart';
import 'restaurant_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> cuisines = [
    'All',
    'Pizza',
    'Burger',
    'Sushi',
    'Chinese',
    'Indian',
    'Thai',
    'Mexican'
  ];

  String selectedCuisine = 'All';

  final List<Restaurant> restaurants = [
    Restaurant(
      id: '1',
      name: 'Urban Eats Pizzeria',
      image:
          'https://images.unsplash.com/photo-1571407634114-c6265f6969f3?w=500',
      rating: 4.8,
      reviews: 2150,
      cuisine: 'Pizza, Italian',
      deliveryTime: '25-35 min',
      deliveryFee: 'Free',
      isPromoted: true,
    ),
    Restaurant(
      id: '2',
      name: 'Burger Paradise',
      image:
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500',
      rating: 4.6,
      reviews: 1840,
      cuisine: 'Burgers, American',
      deliveryTime: '20-30 min',
      deliveryFee: '\$1.99',
    ),
    Restaurant(
      id: '3',
      name: 'Sushi Master',
      image:
          'https://images.unsplash.com/photo-1553621042-f6e147245754?w=500',
      rating: 4.9,
      reviews: 3200,
      cuisine: 'Sushi, Japanese',
      deliveryTime: '30-40 min',
      deliveryFee: '\$2.99',
      isPromoted: true,
    ),
    Restaurant(
      id: '4',
      name: 'Dragon Palace',
      image:
          'https://images.unsplash.com/photo-1585238341710-4913d3f3714d?w=500',
      rating: 4.7,
      reviews: 1560,
      cuisine: 'Chinese, Asian',
      deliveryTime: '25-35 min',
      deliveryFee: '\$1.49',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome Back',
                              style: AppTheme.bodySm,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'John Doe',
                              style: AppTheme.headingSm,
                            ),
                          ],
                        ),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppTheme.dividerColor,
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusMd),
                          ),
                          child: const Icon(
                            Icons.account_circle,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spacingMd),
                    // Search bar
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceColor,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusMd),
                        border: Border.all(
                          color: AppTheme.dividerColor,
                        ),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search restaurants, dishes...',
                          hintStyle: AppTheme.bodyMd.copyWith(
                            color: AppTheme.textTertiary,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.spacingMd,
                            vertical: AppTheme.spacingMd,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppTheme.textSecondary,
                          ),
                          suffixIcon: const Icon(
                            Icons.tune,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Promotion Banner
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMd,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppTheme.successGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  ),
                  padding: const EdgeInsets.all(AppTheme.spacingLg),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Exclusive Offer',
                              style: AppTheme.labelSm.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '50% Off on First Order',
                              style: AppTheme.headingSm.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppTheme.spacingMd,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusSm,
                                  ),
                                ),
                              ),
                              child: Text(
                                'Claim Now',
                                style: AppTheme.labelSm.copyWith(
                                  color: AppTheme.accentColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingMd),
                      Icon(
                        Icons.card_giftcard,
                        size: 60,
                        color: Colors.white30,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingLg),

              // Cuisines
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMd,
                ),
                child: SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cuisines.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: CuisineChip(
                          label: cuisines[index],
                          isSelected: selectedCuisine == cuisines[index],
                          onTap: () {
                            setState(() {
                              selectedCuisine = cuisines[index];
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingLg),

              // Featured Section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMd,
                ),
                child: Text(
                  'Featured Restaurants',
                  style: AppTheme.headingSm,
                ),
              ),

              const SizedBox(height: AppTheme.spacingMd),

              // Restaurants List
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingMd,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: restaurants.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppTheme.spacingMd,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  RestaurantDetailScreen(
                                restaurant: restaurants[index],
                              ),
                            ),
                          );
                        },
                        child: RestaurantCard(
                          restaurant: restaurants[index],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: AppTheme.spacingLg),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.surfaceColor,
        selectedItemColor: AppTheme.accentColor,
        unselectedItemColor: AppTheme.textTertiary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
