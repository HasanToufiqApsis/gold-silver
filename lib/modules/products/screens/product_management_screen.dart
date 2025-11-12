import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import '../widgets/product_category_card.dart';
import 'add_category_screen.dart';
import 'category_products_screen.dart';

class ProductManagementScreen extends ConsumerWidget {
  const ProductManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock data - replace with actual data
    final categories = [
      {'name': 'Gold', 'icon': Icons.star, 'color': AppColor.yellow, 'productCount': 25},
      {'name': 'Silver', 'icon': Icons.circle, 'color': AppColor.gray400, 'productCount': 18},
      {'name': 'Diamond', 'icon': Icons.diamond, 'color': AppColor.blue400, 'productCount': 12},
      {'name': 'Platinum', 'icon': Icons.auto_awesome, 'color': AppColor.gray700, 'productCount': 8},
    ];

    return Scaffold(
      backgroundColor: AppColor.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: const Text(
          'Product Management',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              AppNavigator.navigatorKey.currentState?.pushNamed(RouteNames.addCategoryScreen);
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.primaryPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Product Categories',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 8),
            
            const Text(
              'Manage your product categories and items',
              style: TextStyle(
                fontSize: 16,
                color: AppColor.textFieldHintColor,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Categories Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.78,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return ProductCategoryCard(
                  name: category['name'] as String,
                  icon: category['icon'] as IconData,
                  color: category['color'] as Color,
                  productCount: category['productCount'] as int,
                  onTap: () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                        RouteNames.categoryProductsScreen,
                        arguments: category['name'] as String,
                    );
                  },
                  onEdit: () {
                    // Edit category
                  },
                  onDelete: () {
                    // Delete category
                    _showDeleteDialog(context, category['name'] as String);
                  },
                );
              },
            ),
            
            const SizedBox(height: 30),
            
            // Add New Category Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton.icon(
                onPressed: () {
                  AppNavigator.navigatorKey.currentState?.pushNamed(RouteNames.addCategoryScreen);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColor.yellow, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                  ),
                ),
                icon: const Icon(Icons.add, color: AppColor.yellow),
                label: const Text(
                  'Add New Category',
                  style: TextStyle(
                    color: AppColor.yellow,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String categoryName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColor.signInInformationBGColor,
        title: const Text(
          'Delete Category',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "$categoryName" category?',
          style: const TextStyle(color: AppColor.textFieldHintColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColor.textFieldHintColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Delete category logic
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColor.red500),
            ),
          ),
        ],
      ),
    );
  }
}