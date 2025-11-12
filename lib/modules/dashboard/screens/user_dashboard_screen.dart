import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import '../../products/screens/user_product_list_screen.dart';
import '../../announcements/screens/user_announcements_screen.dart';

class UserDashboardScreen extends ConsumerWidget {
  const UserDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        elevation: 0,
        title: const Text(
          'Gold & Silver',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
        ),
        actions: [
          // Notification Bell
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  AppNavigator.navigatorKey.currentState?.pushNamed(
                    RouteNames.userAnnouncementsScreen,
                  );
                },
                icon: const Icon(Icons.notifications, color: Colors.white),
              ),
              // Notification Badge
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(color: AppColor.red500, shape: BoxShape.circle),
                ),
              ),
            ],
          ),

          // Profile Menu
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.primaryPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColor.yellow, AppColor.orange400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppDimens.radius16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColor.scaffoldBackgroundColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Check today\'s gold and silver prices',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColor.scaffoldBackgroundColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Today's Rates
            const Text(
              'Today\'s Rates',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColor.signInInformationBGColor,
                      borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.star, color: AppColor.yellow, size: 30),
                        SizedBox(height: 8),
                        Text(
                          'Gold',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '৳85,500',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.green400,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'per bhori',
                          style: TextStyle(fontSize: 12, color: AppColor.textFieldHintColor),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColor.signInInformationBGColor,
                      borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.circle, color: AppColor.gray400, size: 30),
                        SizedBox(height: 8),
                        Text(
                          'Silver',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '৳1,250',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.green400,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'per bhori',
                          style: TextStyle(fontSize: 12, color: AppColor.textFieldHintColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Product Categories
            const Text(
              'Product Categories',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
            ),

            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
              children: [
                _buildCategoryCard(
                  context,
                  'Gold ornament',
                  Icons.star,
                  AppColor.yellow,
                  '25 products',
                  () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.userProductListScreen,
                      arguments: 'Gold',
                    );
                  },
                ),

                _buildCategoryCard(
                  context,
                  'Silver ornament',
                  Icons.circle,
                  AppColor.gray400,
                  '25 products',
                  () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.userProductListScreen,
                      arguments: 'Silver',
                    );
                  },
                ),

                _buildCategoryCard(
                  context,
                  'Diamond ornament',
                  Icons.diamond,
                  AppColor.blue400,
                  '25 products',
                  () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.userProductListScreen,
                      arguments: 'Diamond',
                    );
                  },
                ),

                _buildCategoryCard(
                  context,
                  'Platinum ornament',
                  Icons.auto_awesome,
                  AppColor.gray700,
                  '25 products',
                  () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.userProductListScreen,
                      arguments: 'Platinum',
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColor.signInInformationBGColor,
          borderRadius: BorderRadius.circular(AppDimens.radius16),
          border: Border.all(color: AppColor.signInInTextFieldBorderColor, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),

            const SizedBox(height: 12),

            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: AppColor.textFieldHintColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
