import 'package:flutter/material.dart';
import '../models.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateWidget.of(context);
    final cart = state.cart;
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          if (cart.isEmpty)
            Expanded(child: Center(child: Text('Cart is empty'))),
          if (cart.isNotEmpty)
            Expanded(
              child: ListView(
                children: cart.keys.map((id) {
                  final p = state.products.firstWhere((prod) => prod.id == id);
                  final count = cart[id]!;
                  return Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          p.imagePath,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(p.name),
                      subtitle: Text('\$' + p.price.toStringAsFixed(2)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                              onPressed: () => state.removeFromCart(id),
                              icon: const Icon(Icons.remove)),
                          Text('$count'),
                          IconButton(
                              onPressed: () => state.addToCart(id),
                              icon: const Icon(Icons.add)),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text('Total (${state.cartItemCount()} items):',
                      style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  Text('\$' + state.cartTotal().toStringAsFixed(2),
                      style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
