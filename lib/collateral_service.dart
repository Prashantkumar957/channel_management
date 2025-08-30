import 'package:flutter/material.dart';
import 'models.dart';

class CollateralService {
  // Mock product data for collateral checking
  static final Map<String, Product> _mockProducts = {
    'prod_001': Product(
      id: 'prod_001',
      name: 'Tech Product',
      description: 'A tech product',
      image: '📱',
      category: 'Technology',
      collaterals: ['images', 'videos', 'docs'],
      basePrice: 1000,
      primaryColor: Colors.blue,
      secondaryColor: Colors.lightBlue,
      sizes: ['S', 'M', 'L'],
      brand: 'TechBrand',
      hasRequiredCollateral: true,
    ),
    'prod_002': Product(
      id: 'prod_002',
      name: 'Fashion Product',
      description: 'A fashion product',
      image: '👗',
      category: 'Fashion',
      collaterals: [],
      basePrice: 2000,
      primaryColor: Colors.pink,
      secondaryColor: Colors.pinkAccent,
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      brand: 'FashionBrand',
      hasRequiredCollateral: false,
    ),
  };

  // Get product synchronously (for checking collateral status)
  static Product? getProductSync(String productId) {
    return _mockProducts[productId];
  }

  // Shows a modal to add collateral
  static void showCollateralOptions(BuildContext context, String offeringName, {VoidCallback? onCollateralAdded}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1B3A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Collateral for $offeringName',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.upload_file, color: Colors.blue),
              title: const Text('Upload New Collateral'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Collateral added successfully!'), backgroundColor: Colors.green)
                );
                // In a real app, after successful upload, you would call this.
                onCollateralAdded?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.link, color: Colors.orange),
              title: const Text('Link Existing Collateral'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
