import 'package:kasirku/models/product_model.dart';
import 'package:kasirku/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:kasirku/colors.dart';
import 'package:kasirku/components/components.dart';
import 'package:kasirku/pages/checkout.dart';
import 'package:kasirku/pages/product.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class CashierPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  final searchController = TextEditingController();

  final List<ProductModel> products = [
    ProductModel(
      id: 'Inv-001',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Cuci Setrika Sameday',
      price: 20000,
      unit: 'Kg',
    ),
    ProductModel(
      id: 'INV-002',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Cuci Setrika Express',
      price: 15000,
      unit: 'Kg',
    ),
    ProductModel(
      id: 'INV-003',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Cuci Setrika Reguler',
      price: 10000,
      unit: 'Kg',
    ),
    ProductModel(
      id: 'INV-004',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Bedcover Besar',
      price: 40000,
      unit: 'pcs',
    ),
    ProductModel(
      id: 'INV-005',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Bedcover Kecil',
      price: 30000,
      unit: 'pcs',
    ),
    ProductModel(
      id: 'INV-006',
      image: 'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
      name: 'Selimut Besar',
      price: 25000,
      unit: 'pcs',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Kasir Laundry'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductPage()),
                );
              },
              icon: Icon(LucideIcons.package),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: searchController,
              hintText: 'Search by product name or SKU',
              icon: Icon(LucideIcons.search, size: 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return CardProduct(
                  data: product,
                  qty: cart.productQty(product.id),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.items.isEmpty
          ? null
          : GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CheckoutPage()),
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 24),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  spacing: 16,
                  children: [
                    Icon(LucideIcons.shoppingCart, color: AppColors.white),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RegularText.semiBold(
                            '${cart.items.length} Item',
                            color: AppColors.white,
                          ),
                          RegularText.semiBold(
                            NumberFormat.currency(
                              locale: 'id',
                              symbol: 'Rp ',
                            ).format(cart.totalPrice),
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                    Icon(LucideIcons.chevronRight, color: AppColors.white),
                  ],
                ),
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
