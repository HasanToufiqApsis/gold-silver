import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import '../../announcements/screens/user_announcements_screen.dart';

class UserDashboardScreen extends ConsumerStatefulWidget {
  const UserDashboardScreen({Key? key}) : super(key: key);

  @override
  ConsumerState createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends ConsumerState<UserDashboardScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  
  final categories = [
    {'name': 'Gold', 'icon': Icons.star, 'color': AppColor.yellow},
    {'name': 'Silver', 'icon': Icons.circle, 'color': AppColor.gray400},
  ];

  final Map<String, List<Map<String, dynamic>>> categoryProducts = {
    'Gold': [
      {'name': 'Gold Chain', 'weight': '10g', 'buyingPrice': '42,750', 'sellingPrice': '45,000'},
      {'name': 'Gold Ring', 'weight': '5g', 'buyingPrice': '21,375', 'sellingPrice': '22,500'},
      {'name': 'Gold Earrings', 'weight': '8g', 'buyingPrice': '34,200', 'sellingPrice': '36,000'},
      {'name': 'Gold Necklace', 'weight': '15g', 'buyingPrice': '64,125', 'sellingPrice': '67,500'},
      {'name': 'Gold Bracelet', 'weight': '12g', 'buyingPrice': '51,300', 'sellingPrice': '54,000'},
    ],
    'Silver': [
      {'name': 'Silver Chain', 'weight': '12g', 'buyingPrice': '1,500', 'sellingPrice': '1,800'},
      {'name': 'Silver Ring', 'weight': '6g', 'buyingPrice': '750', 'sellingPrice': '900'},
      {'name': 'Silver Earrings', 'weight': '8g', 'buyingPrice': '1,000', 'sellingPrice': '1,200'},
      {'name': 'Silver Bracelet', 'weight': '10g', 'buyingPrice': '1,250', 'sellingPrice': '1,500'},
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        elevation: 0,
        title: const Text(
          'Gold & Silver',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const UserAnnouncementsScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications, color: Colors.white),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: AppColor.red500,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.person, color: Colors.white),
            color: AppColor.signInInTextFieldBGColor,
            onSelected: (value) {
              if (value == 'logout') {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person, color: AppColor.blue400, size: 20),
                    SizedBox(width: 8),
                    Text('Profile', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppColor.red500, size: 20),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppColor.yellow,
          labelColor: AppColor.yellow,
          unselectedLabelColor: AppColor.textFieldHintColor,
          tabAlignment: TabAlignment.start,
          tabs: categories.map((category) {
            return Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(category['name'] as String),
                ],
              ),
            );
          }).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: categories.map((category) {
          final categoryName = category['name'] as String;
          final products = categoryProducts[categoryName] ?? [];
          final categoryColor = category['color'] as Color;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.primaryPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (products.isEmpty)
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 60),
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 80,
                          color: AppColor.textFieldHintColor.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No $categoryName products available',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.textFieldHintColor.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    decoration: BoxDecoration(
                      color: AppColor.signInInformationBGColor,
                      borderRadius: BorderRadius.circular(AppDimens.radius16),
                      border: Border.all(
                        color: AppColor.signInInTextFieldBorderColor,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: categoryColor.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(AppDimens.radius16),
                              topRight: Radius.circular(AppDimens.radius16),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                flex: 3,
                                child: Text(
                                  'Product',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const Expanded(
                                flex: 2,
                                child: Text(
                                  'Buying Price',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const Expanded(
                                flex: 2,
                                child: Text(
                                  'Selling Price',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: products.length,
                          separatorBuilder: (context, index) => Divider(
                            height: 1,
                            color: AppColor.signInInTextFieldBorderColor.withOpacity(0.3),
                          ),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product['name'],
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColor.green400.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '৳${product['buyingPrice']}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.green400,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  
                                  const SizedBox(width: 8),
                                  
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColor.blue400.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '৳${product['sellingPrice']}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.blue400,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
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
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}