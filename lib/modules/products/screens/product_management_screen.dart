import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../resources/app_color.dart';
import '../../../resources/app_dimens.dart';
import 'add_category_screen.dart';

class ProductManagementScreen extends ConsumerStatefulWidget {
  const ProductManagementScreen({Key? key}) : super(key: key);

  @override
  ConsumerState createState() => _ProductManagementScreenState();
}

class _ProductManagementScreenState extends ConsumerState<ProductManagementScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  
  final categories = [
    {'name': 'Gold', 'icon': Icons.star, 'color': AppColor.yellow},
    {'name': 'Silver', 'icon': Icons.circle, 'color': AppColor.gray400},
    {'name': 'Diamond', 'icon': Icons.diamond, 'color': AppColor.blue400},
    {'name': 'Platinum', 'icon': Icons.auto_awesome, 'color': AppColor.gray700},
  ];

  final Map<String, List<Map<String, dynamic>>> categoryProducts = {
    'Gold': [
      {'name': 'Gold Chain', 'weight': '10g', 'buyingPrice': '42750', 'sellingPrice': '45000'},
      {'name': 'Gold Ring', 'weight': '5g', 'buyingPrice': '21375', 'sellingPrice': '22500'},
      {'name': 'Gold Earrings', 'weight': '8g', 'buyingPrice': '34200', 'sellingPrice': '36000'},
    ],
    'Silver': [
      {'name': 'Silver Chain', 'weight': '12g', 'buyingPrice': '1500', 'sellingPrice': '1800'},
      {'name': 'Silver Ring', 'weight': '6g', 'buyingPrice': '750', 'sellingPrice': '900'},
    ],
    'Diamond': [
      {'name': 'Diamond Ring', 'weight': '3g', 'buyingPrice': '85000', 'sellingPrice': '95000'},
    ],
    'Platinum': [
      {'name': 'Platinum Chain', 'weight': '8g', 'buyingPrice': '32000', 'sellingPrice': '35000'},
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
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddCategoryScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add, color: Colors.white),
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
                  Icon(
                    category['icon'] as IconData,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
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
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.primaryPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: (category['color'] as Color).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        category['icon'] as IconData,
                        color: category['color'] as Color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            categoryName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${products.length} products',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColor.textFieldHintColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        _showAddProductDialog(categoryName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: category['color'] as Color,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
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
                          'No products in $categoryName',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.textFieldHintColor.withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add your first product to get started',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.textFieldHintColor.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return _buildProductCard(product, categoryName, index);
                    },
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product, String categoryName, int index) {
    return Container(
      padding: EdgeInsets.all(AppDimens.primaryPadding),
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
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['name'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
                  if (value == 'delete') {
                    _showDeleteProductDialog(categoryName, index, product['name']);
                  }
                },
                itemBuilder: (context) => [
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
          
          SizedBox(height: AppDimens.padding4),
          
          Row(
            children: [
              Expanded(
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
                    TextFormField(
                      initialValue: product['buyingPrice'],
                      style: const TextStyle(
                        color: AppColor.green400,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        prefix: const Text(
                          '৳',
                          style: TextStyle(
                            color: AppColor.green400,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.green400),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.green400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.green400, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      onChanged: (value) {
                        product['buyingPrice'] = value;
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 16),
              
              Expanded(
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
                    TextFormField(
                      initialValue: product['sellingPrice'],
                      style: const TextStyle(
                        color: AppColor.blue400,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        prefix: const Text(
                          '৳',
                          style: TextStyle(
                            color: AppColor.blue400,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.blue400),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.blue400),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColor.blue400, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      onChanged: (value) {
                        product['sellingPrice'] = value;
                      },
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

  void _showAddProductDialog(String categoryName) {
    final nameController = TextEditingController();
    final weightController = TextEditingController();
    final buyingPriceController = TextEditingController();
    final sellingPriceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColor.signInInformationBGColor,
        title: Text(
          'Add Product to $categoryName',
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Product Name',
                  labelStyle: TextStyle(color: AppColor.textFieldHintColor),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.signInInTextFieldBorderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.yellow),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: buyingPriceController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Buying Price',
                  labelStyle: TextStyle(color: AppColor.textFieldHintColor),
                  prefixText: '৳',
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.signInInTextFieldBorderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.yellow),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: sellingPriceController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Selling Price',
                  labelStyle: TextStyle(color: AppColor.textFieldHintColor),
                  prefixText: '৳',
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.signInInTextFieldBorderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.yellow),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColor.textFieldHintColor),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  weightController.text.isNotEmpty &&
                  buyingPriceController.text.isNotEmpty &&
                  sellingPriceController.text.isNotEmpty) {
                setState(() {
                  categoryProducts[categoryName]?.add({
                    'name': nameController.text,
                    'weight': weightController.text,
                    'buyingPrice': buyingPriceController.text,
                    'sellingPrice': sellingPriceController.text,
                  });
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.yellow,
              foregroundColor: AppColor.scaffoldBackgroundColor,
            ),
            child: const Text('Add Product'),
          ),
        ],
      ),
    );
  }

  void _showDeleteProductDialog(String categoryName, int index, String productName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColor.signInInformationBGColor,
        title: const Text(
          'Delete Product',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "$productName"?',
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
              setState(() {
                categoryProducts[categoryName]?.removeAt(index);
              });
              Navigator.pop(context);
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