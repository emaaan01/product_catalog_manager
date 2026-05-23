import 'package:flutter/material.dart';
import '../../../core/themes/app_theme.dart';

class EmptyState extends StatelessWidget {
  final VoidCallback onAddProduct;

  const EmptyState({super.key, required this.onAddProduct});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Box illustration like Figma
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Icon(
                  Icons.inventory_2_outlined,
                  size: 56,
                  color: AppTheme.labelGrey,
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Title
            const Text(
              'No products found',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),

            // Subtitle
            const Text(
              'Your workspace is currently a clean slate. '
              'Start by adding your first product to the repository.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.labelGrey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            // Add Product button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onAddProduct,
                icon: const Icon(Icons.add),
                label: const Text('Add Product'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 15,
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
}
