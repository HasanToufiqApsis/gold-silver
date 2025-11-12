import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';

class UserProductListScreen extends ConsumerWidget {
  final String categoryName;
  
  const UserProductListScreen({
    Key? key,
    required this.categoryName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock product data
    final products = [
      {
        'name': 'Chain',
        'weight': '10 gram',
        'buyingPrice': '42750',
        'sellingPrice': '45000',
        'image': Icons.link,
      },
      {
        'name': 'Ring',
        'weight': '5 gram',
        'buyingPrice': '21000',
        'sellingPrice': '22500',
        'image': Icons.circle,
      },
      {
        'name': 'Earrings',
        'weight': '8 gram',
        'buyingPrice': '34200',
        'sellingPrice': '36000',
        'image': Icons.earbuds,
      },
      {
        'name': 'Necklace',
        'weight': '15 Gram',
        'buyingPrice': '64124',
        'sellingPrice': '675000',
        'image': Icons.favorite,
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
          '$categoryName product',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.primaryPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              '$categoryName product\'s',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              '${products.length} products founds',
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
                  child: Row(
                    children: [
                      // Product Icon
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColor.yellow.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          product['image'] as IconData,
                          color: AppColor.yellow,
                          size: 30,
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Product Details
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
                              'weight: ${product['weight']}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColor.textFieldHintColor,
                              ),
                            ),
                            
                            const SizedBox(height: 12),
                            
                            // Prices
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Purchase price',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColor.textFieldHintColor,
                                        ),
                                      ),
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
                                
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Selling price',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColor.textFieldHintColor,
                                        ),
                                      ),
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
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}