import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import '../../products/screens/product_management_screen.dart';
import '../../announcements/screens/announcement_management_screen.dart';
import '../widgets/dashboard_card.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        elevation: 0,
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Logout functionality
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            icon: const Icon(Icons.logout, color: Colors.white),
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
                    'Welcome Back, Admin!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColor.scaffoldBackgroundColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage your Gold & Silver business',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColor.scaffoldBackgroundColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Quick Stats
            const Text(
              'Quick Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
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
                        Icon(Icons.category, color: AppColor.yellow, size: 30),
                        SizedBox(height: 8),
                        Text(
                          '12',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.textFieldHintColor,
                          ),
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
                        Icon(Icons.inventory, color: AppColor.blue400, size: 30),
                        SizedBox(height: 8),
                        Text(
                          '48',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Products',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.textFieldHintColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Management Options
            const Text(
              'Management',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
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
                DashboardCard(
                  title: 'Product Management',
                  subtitle: 'Manage categories & products',
                  icon: Icons.inventory_2,
                  color: AppColor.blue500,
                  onTap: () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.productManagementScreen,
                    );
                  },
                ),
                
                // DashboardCard(
                //   title: 'Price Management',
                //   subtitle: 'Update buying & selling prices',
                //   icon: Icons.attach_money,
                //   color: AppColor.green500,
                //   onTap: () {
                //     // Navigate to price management
                //   },
                // ),
                
                DashboardCard(
                  title: 'Announcements',
                  subtitle: 'Send messages to users',
                  icon: Icons.campaign,
                  color: AppColor.orange400,
                  onTap: () {
                    AppNavigator.navigatorKey.currentState?.pushNamed(
                      RouteNames.announcementManagementScreen,
                    );
                  },
                ),
                
                // DashboardCard(
                //   title: 'User Management',
                //   subtitle: 'View all registered users',
                //   icon: Icons.people,
                //   color: AppColor.red500,
                //   onTap: () {
                //     // Navigate to user management
                //   },
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}