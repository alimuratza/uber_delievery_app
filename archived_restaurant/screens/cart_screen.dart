import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<CartItem> cartItems = [
    CartItem(
      id: '1',
      name: 'Classic Margherita',
      price: 12.99,
      quantity: 2,
      image:
          'https://images.unsplash.com/photo-1571407634114-c6265f6969f3?w=400',
    ),
    CartItem(
      id: '2',
      name: 'Garlic Bread',
      price: 5.99,
      quantity: 1,
      image: 'https://images.unsplash.com/photo-1599599810694-b3b4efb9b4be?w=400',
    ),
  ];

  double get subtotal =>
      cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  double get deliveryFee => 2.99;

  double get tax => subtotal * 0.08;

  double get total => subtotal + deliveryFee + tax;

  void _updateQuantity(int index, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        cartItems.removeAt(index);
      } else {
        cartItems[index].quantity = newQuantity;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        title: Text(
          'Your Cart',
          style: AppTheme.headingSm,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 80,
                    color: AppTheme.textTertiary,
                  ),
                  const SizedBox(height: AppTheme.spacingMd),
                  Text(
                    'Your cart is empty',
                    style: AppTheme.headingSm,
                  ),
                  const SizedBox(height: AppTheme.spacingSm),
                  Text(
                    'Add items to get started',
                    style: AppTheme.bodySm.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingMd),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Urban Eats Pizzeria',
                            style: AppTheme.headingSm,
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartItems[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppTheme.spacingMd,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppTheme.surfaceColor,
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusMd,
                                    ),
                                    border: Border.all(
                                      color: AppTheme.dividerColor,
                                    ),
                                  ),
                                  padding:
                                      const EdgeInsets.all(AppTheme.spacingMd),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            AppTheme.radiusMd,
                                          ),
                                          color: AppTheme.dividerColor,
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            AppTheme.radiusMd,
                                          ),
                                          child: Image.network(
                                            item.image,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error,
                                                stackTrace) {
                                              return const Icon(
                                                Icons.restaurant,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: AppTheme.spacingMd,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.name,
                                              style: AppTheme.labelMd,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '\$${item.price.toStringAsFixed(2)}',
                                              style: AppTheme.bodySm.copyWith(
                                                color:
                                                    AppTheme.accentColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppTheme.dividerColor,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            AppTheme.radiusSm,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.remove),
                                              iconSize: 18,
                                              constraints: const BoxConstraints(
                                                minWidth: 32,
                                                minHeight: 32,
                                              ),
                                              onPressed: () {
                                                _updateQuantity(
                                                  index,
                                                  item.quantity - 1,
                                                );
                                              },
                                            ),
                                            Text(
                                              '${item.quantity}',
                                              style: AppTheme.labelMd,
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.add),
                                              iconSize: 18,
                                              constraints: const BoxConstraints(
                                                minWidth: 32,
                                                minHeight: 32,
                                              ),
                                              onPressed: () {
                                                _updateQuantity(
                                                  index,
                                                  item.quantity + 1,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: AppTheme.spacingLg),
                          // Promo Code
                          Text(
                            'Apply Promo Code',
                            style: AppTheme.labelMd,
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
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
                                hintText: 'Enter promo code',
                                hintStyle: AppTheme.bodyMd.copyWith(
                                  color: AppTheme.textTertiary,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppTheme.spacingMd,
                                  vertical: AppTheme.spacingMd,
                                ),
                                suffixIcon: TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Apply',
                                    style: AppTheme.labelSm.copyWith(
                                      color: AppTheme.accentColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Summary
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppTheme.radiusLg),
                      topRight: Radius.circular(AppTheme.radiusLg),
                    ),
                    border: Border(
                      top: BorderSide(color: AppTheme.dividerColor),
                    ),
                  ),
                  padding: const EdgeInsets.all(AppTheme.spacingMd),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        _SummaryRow(
                          label: 'Subtotal',
                          value: '\$${subtotal.toStringAsFixed(2)}',
                        ),
                        const SizedBox(height: AppTheme.spacingSm),
                        _SummaryRow(
                          label: 'Delivery Fee',
                          value: '\$${deliveryFee.toStringAsFixed(2)}',
                        ),
                        const SizedBox(height: AppTheme.spacingSm),
                        _SummaryRow(
                          label: 'Tax',
                          value: '\$${tax.toStringAsFixed(2)}',
                        ),
                        const SizedBox(height: AppTheme.spacingMd),
                        Divider(
                          color: AppTheme.dividerColor,
                          height: AppTheme.spacingMd,
                        ),
                        const SizedBox(height: AppTheme.spacingMd),
                        _SummaryRow(
                          label: 'Total',
                          value: '\$${total.toStringAsFixed(2)}',
                          isBold: true,
                        ),
                        const SizedBox(height: AppTheme.spacingMd),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CheckoutScreen(total: total),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.accentColor,
                              padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.spacingMd,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusMd),
                              ),
                            ),
                            child: Text(
                              'Proceed to Checkout',
                              style: AppTheme.labelLg.copyWith(
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class CartItem {
  final String id;
  final String name;
  final double price;
  int quantity;
  final String image;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isBold
              ? AppTheme.labelMd
              : AppTheme.bodyMd.copyWith(
                  color: AppTheme.textSecondary,
                ),
        ),
        Text(
          value,
          style: isBold
              ? AppTheme.headingSm
              : AppTheme.bodyMd.copyWith(
                  color: AppTheme.textSecondary,
                ),
        ),
      ],
    );
  }
}
