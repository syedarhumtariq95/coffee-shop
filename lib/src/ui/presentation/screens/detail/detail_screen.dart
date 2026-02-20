import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/images/custom_image.dart';
import '../../../../configs/images/images_path.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';

import '../../../models/lisitng/listing_model.dart';
import '../../bloc/listingDetail/listing_detail_bloc.dart';
import '../home/widgets/header_row.dart';
import 'widget/detail_icon_row.dart';
import 'widget/expandable_text_widget.dart';
import 'widget/price_action_card.dart';
import 'widget/size_selector.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: BlocBuilder<ListingDetailBloc, ListingDetailState>(
        builder: (context, state) {
          if (state is ListingDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ListingDetailError) {
            return Center(child: Text(state.message));
          } else if (state is ListingDetailLoaded) {
            final product = state.product;
            return _DetailUI(product: product);
          }
          return const Center(child: Text('Something went wrong'));
        },
      ),
    );
  }
}

class _DetailUI extends StatelessWidget {
  final ListingModel product;
  const _DetailUI({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      bottomNavigationBar: SafeArea(
        child: PriceActionCardBottom(
          subText: 'Price',
          priceText: "\$${product.price}",
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 0.08.sw),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 0.02.sh),
              HeaderRow(
                title: product.title,
                onBackTap: () => Navigator.pop(context),
                itemData: {
                  'title': product.title,
                  'imageUrl': product.imageUrl,
                  'price': product.price.toString(),
                },
              ),
              SizedBox(height: 0.03.sh),
              AspectRatio(
                aspectRatio: 5 / 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26.r),
                  child: CustomImage(path: product.imageUrl, fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: 0.03.sh),
              Text(
                product.title,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 28.sp,
                ),
              ),
              DetailIconRow(title: product.subTitle),
              SizedBox(height: 0.015.sh),
              Row(
                children: [
                  CustomImage(
                    path: CustomImagesPath.ratingstarPath,
                    height: 22.h,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    product.rating.toString(),
                    style: FontTheme.textTheme.bodyMedium?.copyWith(
                      color: ThemeColors.kFontBlackColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 20.sp,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.12.sw,
                  vertical: 0.015.sh,
                ),
                child: Divider(
                  color: ThemeColors.kLineGreyColor,
                  thickness: 1.h,
                ),
              ),
              Text(
                CustomTexts.description,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 26.sp,
                ),
              ),
              SizedBox(height: 0.015.sh),
              ExpandableText(
                text: product.description,
                textStyle: FontTheme.textTheme.bodyMedium?.copyWith(
                  fontSize: 16.sp,
                  color: ThemeColors.kThemeGreyColor,
                ),
                linkStyle: FontTheme.textTheme.bodyMedium?.copyWith(
                  fontSize: 20.sp,
                  color: ThemeColors.kThemeBrownColor,
                  fontWeight: FontWeight.w800,
                ),
                trimLines: 3,
              ),
              SizedBox(height: 0.02.sh),
              Text(
                CustomTexts.size,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 26.sp,
                ),
              ),
              SizedBox(height: 0.015.sh),
              SizeSelector(),
            ],
          ),
        ),
      ),
    );
  }
}
