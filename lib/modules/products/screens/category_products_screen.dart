import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';

class CategoryProductsScreen extends ConsumerWidget {
  final String categoryName;
  
  const CategoryProductsScreen({
    Key? key,
    required this.categoryName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock product data
    final products = [
      {
        'name': 'Gold Chain',
        'weight': '10g',
        'buyingPrice': '42750',
        'sellingPrice': '45000',
      },
      {
        'name': 'Gold Ring',
        'weight': '5g',
        'buyingPrice': '21375',
        'sellingPrice': '22500',
      },
      {
        'name': 'Gold Earrings',
        'weight': '8g',
        'buyingPrice': '34200',
        'sellingPrice': '36000',
      },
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
        title: Text(
          '$categoryName Products',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Add new product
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
            Text(
              '$categoryName Products',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Manage products in this category',
              style: const TextStyle(
                fontSize: 16,
                color: AppColor.textFieldHintColor,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Products List
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final product = products[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColor.signInInformationBGColor,
                    borderRadius: BorderRadius.circular(AppDimens.radius16),
                    border: Border.all(
                      color: AppColor.signInInTextFieldBorderColor,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with menu
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product['name'] as String,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Weight: ${product['weight']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColor.textFieldHintColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_vert,
                              color: AppColor.textFieldHintColor,
                            ),
                            color: AppColor.signInInTextFieldBGColor,
                            onSelected: (value) {
                              if (value == 'edit') {
                                // Edit product
                              } else if (value == 'delete') {
                                // Delete product
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Row(
                                  children: [
                                    Icon(Icons.edit, color: AppColor.blue400, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Edit',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: AppColor.red500, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Delete',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColor.green400.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Buying Price',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColor.textFieldHintColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '৳${product['buyingPrice']}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.green400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          const SizedBox(width: 12),
                          
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColor.blue400.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Selling Price',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColor.textFieldHintColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '৳${product['sellingPrice']}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.blue400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton.icon(
                onPressed: () {
                  AppNavigator.navigatorKey.currentState?.pushNamed(
                    RouteNames.categoryProductsScreen,
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColor.blue400, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                  ),
                ),
                icon: const Icon(Icons.add, color: AppColor.blue400),
                label: const Text(
                  'Add New Product',
                  style: TextStyle(
                    color: AppColor.blue400,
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
}