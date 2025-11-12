import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';

class UserAnnouncementsScreen extends ConsumerWidget {
  const UserAnnouncementsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock active announcements
    final announcements = [
      {
        "title": "Special Gold Price Today",
        "content":
            "Today we are offering special prices for gold jewelry. Visit our store for more details.",
        "date": "January 15, 2024",
        "time": "2 hours ago",
        "isNew": true,
      },
      {
        "title": "New Silver Collection",
        "content": "Check out our new silver collection with modern designs.",
        "date": "January 10, 2024",
        "time": "5 days ago",
        "isNew": false,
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
          'Ananouncements',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: announcements.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off, size: 80, color: AppColor.textFieldHintColor),
                  SizedBox(height: 16),
                  Text(
                    'No announcements found',
                    style: TextStyle(fontSize: 18, color: AppColor.textFieldHintColor),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppDimens.primaryPadding),
              itemCount: announcements.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final announcement = announcements[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColor.signInInformationBGColor,
                    borderRadius: BorderRadius.circular(AppDimens.radius16),
                    border: Border.all(
                      color: announcement['isNew'] as bool
                          ? AppColor.yellow
                          : AppColor.signInInTextFieldBorderColor,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              announcement['title'] as String,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          if (announcement['isNew'] as bool)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColor.yellow,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'New',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.scaffoldBackgroundColor,
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Content
                      Text(
                        announcement['content'] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColor.textFieldHintColor,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Date and Time
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 16,
                            color: AppColor.textFieldHintColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            announcement['time'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColor.textFieldHintColor,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            announcement['date'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColor.textFieldHintColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
