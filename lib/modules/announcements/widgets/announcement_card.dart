import 'package:flutter/material.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';

class AnnouncementCard extends StatelessWidget {
  final String title;
  final String content;
  final String createdAt;
  final String expiryDate;
  final bool isActive;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const AnnouncementCard({
    Key? key,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.expiryDate,
    required this.isActive,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.signInInformationBGColor,
        borderRadius: BorderRadius.circular(AppDimens.radius16),
        border: Border.all(
          color: isActive ? AppColor.green400 : AppColor.red500,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isActive 
                            ? AppColor.green400.withOpacity(0.2)
                            : AppColor.red500.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isActive ? 'Active' : 'Expired',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isActive ? AppColor.green400 : AppColor.red500,
                        ),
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
                    onEdit();
                  } else if (value == 'delete') {
                    onDelete();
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
          
          const SizedBox(height: 12),
          
          // Content
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColor.textFieldHintColor,
              height: 1.4,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Dates
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Created',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColor.textFieldHintColor,
                      ),
                    ),
                    Text(
                      createdAt,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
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
                      'Expires',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColor.textFieldHintColor,
                      ),
                    ),
                    Text(
                      expiryDate,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isActive ? AppColor.yellow : AppColor.red500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}