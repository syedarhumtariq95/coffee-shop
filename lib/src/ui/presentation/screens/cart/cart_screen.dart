import 'package:coffee_shop_ui/src/ui/presentation/screens/cart/widgets/cart_header_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';
import 'provider/cart_provider.dart';
import 'widgets/cart_item_widget.dart';

class CartScreen extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const CartScreen({super.key, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 0.08.sw,
                vertical: 0.02.sh,
              ),
              child: CartHeaderRow(title: CustomTexts.cart),
            ),

            Expanded(
              child: Consumer<CartProvider>(
                builder: (context, cart, _) {
                  if (cart.items.isEmpty) {
                    return Center(child: Text(CustomTexts.cartempty));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => SizedBox(height: 16.h),
                    itemBuilder: (context, index) {
                      final item = cart.items[index];

                      return CartItemWidget(
                        imagePath: item['image']!,
                        title: item['title']!,
                        subTitle: item['subTitle']!,
                        price: item['price']!,
                        onRemove: () => cart.removeFromCart(index),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
