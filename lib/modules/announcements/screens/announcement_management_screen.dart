import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import '../widgets/announcement_card.dart';
import 'create_announcement_screen.dart';

class AnnouncementManagementScreen extends ConsumerWidget {
  const AnnouncementManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock data - replace with actual data
    final announcements = [
      {
        'id': '1',
        'title': 'Special Gold Rate Today',
        'content': 'Today we are offering special rates for gold jewelry. Visit our store for more details.',
        'createdAt': '2024-01-15',
        'expiryDate': '2024-01-20',
        'isActive': true,
      },
      {
        'id': '2',
        'title': 'New Silver Collection',
        'content': 'Check out our new silver collection with modern designs.',
        'createdAt': '2024-01-10',
        'expiryDate': '2024-01-18',
        'isActive': true,
      },
      {
        'id': '3',
        'title': 'Store Closed Tomorrow',
        'content': 'Our store will be closed tomorrow due to maintenance.',
        'createdAt': '2024-01-05',
        'expiryDate': '2024-01-12',
        'isActive': false,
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
        title: const Text(
          'Announcements',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              AppNavigator.navigatorKey.currentState?.pushNamed(RouteNames.createAnnouncementScreen);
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
              'Manage Announcements',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 8),
            
            const Text(
              'Create and manage announcements for users',
              style: TextStyle(
                fontSize: 16,
                color: AppColor.textFieldHintColor,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Stats
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColor.signInInformationBGColor,
                      borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.campaign, color: AppColor.green400, size: 24),
                        const SizedBox(height: 8),
                        Text(
                          '${announcements.where((a) => a['isActive'] == true).length}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          'Active',
                          style: TextStyle(
                            fontSize: 12,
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
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColor.signInInformationBGColor,
                      borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.schedule, color: AppColor.red500, size: 24),
                        const SizedBox(height: 8),
                        Text(
                          '${announcements.where((a) => a['isActive'] == false).length}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          'Expired',
                          style: TextStyle(
                            fontSize: 12,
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
            
            // Announcements List
            const Text(
              'All Announcements',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 16),
            
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: announcements.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final announcement = announcements[index];
                return AnnouncementCard(
                  title: announcement['title'] as String,
                  content: announcement['content'] as String,
                  createdAt: announcement['createdAt'] as String,
                  expiryDate: announcement['expiryDate'] as String,
                  isActive: announcement['isActive'] as bool,
                  onEdit: () {
                    // Edit announcement
                  },
                  onDelete: () {
                    _showDeleteDialog(context, announcement['title'] as String);
                  },
                );
              },
            ),
            
            const SizedBox(height: 30),
            
            // Create New Announcement Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  AppNavigator.navigatorKey.currentState?.pushNamed(
                    RouteNames.createAnnouncementScreen,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.orange400,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                  ),
                ),
                icon: const Icon(Icons.add),
                label: const Text(
                  'Create New Announcement',
                  style: TextStyle(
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

  void _showDeleteDialog(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColor.signInInformationBGColor,
        title: const Text(
          'Delete Announcement',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "$title"?',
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
              // Delete announcement logic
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