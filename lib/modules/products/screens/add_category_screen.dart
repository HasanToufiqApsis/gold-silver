import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';

class AddCategoryScreen extends ConsumerStatefulWidget {
  const AddCategoryScreen({Key? key}) : super(key: key);

  @override
  ConsumerState createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends ConsumerState<AddCategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  IconData _selectedIcon = Icons.category;
  Color _selectedColor = AppColor.yellow;

  final List<IconData> _icons = [
    Icons.star,
    Icons.circle,
    Icons.diamond,
    Icons.auto_awesome,
    Icons.favorite,
    Icons.category,
    Icons.inventory,
    Icons.shopping_bag,
  ];

  final List<Color> _colors = [
    AppColor.yellow,
    AppColor.blue400,
    AppColor.green400,
    AppColor.red500,
    AppColor.orange400,
    AppColor.gray400,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          'Add Category',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.primaryPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Preview
              // Center(
              //   child: Container(
              //     width: 100,
              //     height: 100,
              //     decoration: BoxDecoration(
              //       color: _selectedColor.withOpacity(0.2),
              //       borderRadius: BorderRadius.circular(20),
              //       border: Border.all(color: _selectedColor, width: 2),
              //     ),
              //     child: Icon(
              //       _selectedIcon,
              //       color: _selectedColor,
              //       size: 50,
              //     ),
              //   ),
              // ),
              //
              // const SizedBox(height: 40),
              
              // Category Name
              const Text(
                'Category Name',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 12),
              
              TextFormField(
                controller: _nameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Enter category name',
                  hintStyle: const TextStyle(color: AppColor.textFieldHintColor),
                  filled: true,
                  fillColor: AppColor.signInInTextFieldBGColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    borderSide: const BorderSide(color: AppColor.signInInTextFieldBorderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    borderSide: const BorderSide(color: AppColor.signInInTextFieldBorderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    borderSide: const BorderSide(color: AppColor.yellow, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Category name is required';
                  }
                  return null;
                },
              ),
              
              // Select Icon
              // const Text(
              //   'Select Icon',
              //   style: TextStyle(
              //     fontSize: 16,
              //     fontWeight: FontWeight.w500,
              //     color: Colors.white,
              //   ),
              // ),
              //
              // const SizedBox(height: 16),
              //
              // Wrap(
              //   spacing: 12,
              //   runSpacing: 12,
              //   children: _icons.map((icon) {
              //     final isSelected = _selectedIcon == icon;
              //     return GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           _selectedIcon = icon;
              //         });
              //       },
              //       child: Container(
              //         width: 50,
              //         height: 50,
              //         decoration: BoxDecoration(
              //           color: isSelected
              //               ? _selectedColor.withOpacity(0.2)
              //               : AppColor.signInInTextFieldBGColor,
              //           borderRadius: BorderRadius.circular(12),
              //           border: Border.all(
              //             color: isSelected
              //                 ? _selectedColor
              //                 : AppColor.signInInTextFieldBorderColor,
              //             width: isSelected ? 2 : 1,
              //           ),
              //         ),
              //         child: Icon(
              //           icon,
              //           color: isSelected ? _selectedColor : AppColor.textFieldHintColor,
              //           size: 24,
              //         ),
              //       ),
              //     );
              //   }).toList(),
              // ),
              
              const SizedBox(height: 20),
              
              // Select Color
              const Text(
                'Select Color',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 16),
              
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _colors.map((color) {
                  final isSelected = _selectedColor == color;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColor = color;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white, size: 20)
                          : null,
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 50),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Save category logic
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Category created successfully'),
                          backgroundColor: AppColor.green500,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.yellow,
                    foregroundColor: AppColor.scaffoldBackgroundColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimens.primaryRadius),
                    ),
                  ),
                  child: const Text(
                    'Create Category',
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
      ),
    );
  }
}