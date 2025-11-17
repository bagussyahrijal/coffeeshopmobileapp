import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_tab_controller.dart';
import '../../../data/sample_products.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/product_card.dart';
import '../../menu/views/menu_view.dart';

class HomeTabView extends GetView<HomeTabController> {
  const HomeTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final columns = screenWidth < 600
        ? 2
        : screenWidth < 900
            ? 3
            : 4;

    return Scaffold(
      appBar: AppBar(title: const Text('CoffeeShop')),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              color: AppTheme.cream,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nikmati Kopi Terbaik!',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontSize: 26),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Temukan rasa favoritmu di CoffeeShop.',
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: () {
                            Get.to(() => const MenuView());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.brownDark,
                          ),
                          child: const Text("Pesan Sekarang"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=600&q=60',
                      width: 130,
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverPadding(
            padding: const EdgeInsets.all(12.0),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => ProductCard(product: sampleProducts[i]),
                childCount: sampleProducts.length > 20
                    ? 20
                    : sampleProducts.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                childAspectRatio: 0.6, // atau 1.0 jika perlu
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
