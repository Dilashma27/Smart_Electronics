import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/models/product_model.dart';

class CartPage extends StatefulWidget {
  final List<ProductModel> cartItems;

  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String selectedPayment = 'Bank Account';
  Map<ProductModel, int> quantities = {};

  double getPrice(String price) {
    return double.parse(price.replaceAll('Rs.', '').replaceAll(',', '').trim());
  }

  double get subtotal {
    double total = 0;

    for (var product in widget.cartItems) {
      total += getPrice(product.price) * (quantities[product] ?? 1);
    }

    return total;
  }

  double get discount => subtotal * 0.15;
  double get total => subtotal - discount;

  void updateQuantity(ProductModel product, int value) {
    setState(() {
      int quantity = quantities[product] ?? 1;

      if (quantity + value >= 1) {
        quantities[product] = quantity + value;
      }
    });
  }

  void removeProduct(ProductModel product) {
    setState(() {
      widget.cartItems.remove(product);
      quantities.remove(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: widget.cartItems.isEmpty
            ? const Center(child: Text('Your cart is empty'))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'SMART ELECTRONICS',
                      style: TextStyle(
                        color: Color(0xFF1764C0),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Shopping Cart',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ...widget.cartItems.map((product) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Image.network(
                              product.image,
                              width: 75,
                              height: 85,
                              fit: BoxFit.contain,
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.brand.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFF1764C0),
                                    ),
                                  ),

                                  Text(
                                    product.name,
                                    maxLines: 2,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    product.price,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () =>
                                            updateQuantity(product, -1),
                                        icon: const Icon(Icons.remove, size: 16),
                                      ),

                                      Text('${quantities[product] ?? 1}'),

                                      IconButton(
                                        onPressed: () =>
                                            updateQuantity(product, 1),
                                        icon: const Icon(Icons.add, size: 16),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () => removeProduct(product),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 10),

                    // Order Summary
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Order Summary',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 15),

                          summaryRow('Subtotal', subtotal),
                          summaryRow('Discount (15%)', discount),

                          const Divider(),

                          summaryRow('Total Amount', total, bold: true),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Payment Options',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        paymentOption('Bank Account'),
                        paymentOption('Khalti'),
                        paymentOption('Other'),
                      ],
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
      ),

      // Checkout section
      bottomNavigationBar: widget.cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('TOTAL PAYABLE'),
                      Text(
                        'Rs.${total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Proceeding to checkout'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2864E8),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Proceed to Checkout →'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget summaryRow(String title, double amount, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            'Rs.${amount.toStringAsFixed(0)}',
            style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }

  Widget paymentOption(String name) {
    bool selected = selectedPayment == name;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedPayment = name),
        child: Container(
          margin: const EdgeInsets.only(right: 6),
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFEAF1FA) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? const Color(0xFF2864E8) : Colors.grey.shade200,
            ),
          ),
          child: Center(
            child: Text(name, style: const TextStyle(fontSize: 11)),
          ),
        ),
      ),
    );
  }
}
