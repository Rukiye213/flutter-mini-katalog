import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  final Product product;
  final bool isInCart;
  final void Function(Product p) onAdd;

  const DetailScreen({
    super.key,
    required this.product,
    required this.isInCart,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: product.image.isNotEmpty
                  ? Image.network(
                      product.image,
                      height: 280,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _imgPlaceholder(280),
                    )
                  : _imgPlaceholder(280),
            ),
            const SizedBox(height: 14),
            Text(
              product.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            const Text('Description', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              product.description.isNotEmpty ? product.description : 'No description provided.',
              style: const TextStyle(color: Colors.black87, height: 1.35),
            ),
            const SizedBox(height: 18),

            // Basit "Specifications" simülasyonu (yönergeye uygun demo)
            const Text('Specifications', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _SpecChip(text: 'Wireless'),
                _SpecChip(text: 'Portable'),
                _SpecChip(text: 'Smart'),
                _SpecChip(text: 'New'),
              ],
            ),
            const SizedBox(height: 22),

            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: isInCart
                    ? null
                    : () {
                        onAdd(product);
                        Navigator.pop(context);
                      },
                icon: const Icon(Icons.add_shopping_cart),
                label: Text(isInCart ? 'Already in cart' : 'Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imgPlaceholder(double h) {
    return Container(
      height: h,
      color: Colors.black12,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 40),
    );
  }
}

class _SpecChip extends StatelessWidget {
  final String text;
  const _SpecChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),
      backgroundColor: Colors.black12,
      side: BorderSide.none,
    );
  }
}
