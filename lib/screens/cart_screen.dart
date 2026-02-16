import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  final List<Product> cart;
  final void Function(Product p) onRemove;

  const CartScreen({
    super.key,
    required this.cart,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final total = cart.fold<double>(0, (sum, p) => sum + p.price);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: cart.isEmpty ? _empty() : _list(),
            ),
            _bottomBar(context, total),
          ],
        ),
      ),
    );
  }

  Widget _list() {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: cart.length,
      separatorBuilder: (_, __) => const Divider(height: 16),
      itemBuilder: (context, i) {
        final p = cart[i];
        return ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: p.image.isNotEmpty
                ? Image.network(
                    p.image,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _thumbPlaceholder(),
                  )
                : _thumbPlaceholder(),
          ),
          title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
          trailing: IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => onRemove(p),
          ),
        );
      },
    );
  }

  Widget _thumbPlaceholder() {
    return Container(
      width: 54,
      height: 54,
      color: Colors.black12,
      alignment: Alignment.center,
      child: const Icon(Icons.image, size: 20),
    );
  }

  Widget _empty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.black38),
            SizedBox(height: 10),
            Text('Your cart is empty', style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 6),
            Text('Add items to start shopping', style: TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar(BuildContext context, double total) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12)),
        color: Colors.white,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Total: \$${total.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
            SizedBox(
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Checkout (simulation)')),
                  );
                },
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
