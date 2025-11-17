// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../controllers/cart_controller.dart';
import '../../../models/cart_item.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: controller.cartBox.listenable(),
              builder: (context, Box<CartItem> box, _) {
                if (box.isEmpty) {
                  return const Center(child: Text('Keranjang kosong'));
                }
                return ListView(
                  children: box.values
                      .map(
                        (item) => ListTile(
                          leading: Image.network(
                            item.imageUrl,
                            width: 40,
                            height: 40,
                          ),
                          title: Text(item.title),
                          subtitle: Text('Qty: ${item.quantity}'),
                          trailing: Text('Rp${item.price * item.quantity}'),
                          onLongPress: () => controller.deleteItem(item),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      controller.cartBox.clear();
                    },
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus Semua'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await controller.sendAllCartToSupabase();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Data keranjang dikirim ke Supabase!'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.cloud_upload),
                    label: const Text('Kirim ke Supabase'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
