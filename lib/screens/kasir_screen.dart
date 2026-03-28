import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/pos_provider.dart';
import '../models/product.dart';

class KasirScreen extends StatefulWidget {
  const KasirScreen({super.key});

  @override
  State<KasirScreen> createState() => _KasirScreenState();
}

class _KasirScreenState extends State<KasirScreen> {
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

  @override
  void initState() {
    super.initState();
    // Add some dummy products if list is empty for demonstration
    Future.microtask(() {
      final pos = context.read<PosProvider>();
      if (pos.products.isEmpty) {
        pos.addProduct(Product(
          id: '1',
          name: 'donat',
          price: 2500,
          category: 'Makanan',
          modalPrice: 1500,
        ));
        pos.addProduct(Product(
          id: '2',
          name: 'Risol Mayo',
          price: 4000,
          category: 'Makanan',
          modalPrice: 2000,
        ));
      }
    });
  }

  Widget _buildDrawerItem(IconData icon, String title, {bool isActive = false, bool isNew = false, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: isActive ? const Color(0xFF4A148C) : Colors.black87),
      title: Text(
        title,
        style: TextStyle(
          color: isActive ? const Color(0xFF4A148C) : Colors.black87,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isNew
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Baru', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          : null,
      onTap: onTap ?? () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final posProvider = context.watch<PosProvider>();
    final products = posProvider.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasir'),
        actions: [
          IconButton(icon: const Icon(Icons.qr_code_scanner), onPressed: () {}),
          IconButton(icon: const Icon(Icons.receipt_long), onPressed: () {
            Navigator.pushNamed(context, '/orders');
          }),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Outlet: Kedai GF', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const Icon(Icons.chevron_right, size: 20),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Erman Junaidi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const Text('Owner', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('LITE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Upgrade Paket Langganan >',
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(Icons.point_of_sale, 'Kasir', isActive: true),
                  _buildDrawerItem(Icons.receipt_long, 'Riwayat Transaksi', onTap: () => Navigator.pushNamed(context, '/transactions')),
                  _buildDrawerItem(Icons.assessment, 'Laporan'),
                  _buildDrawerItem(Icons.inventory_2, 'Kelola Produk', onTap: () => Navigator.pushNamed(context, '/add-product')),
                  _buildDrawerItem(Icons.store, 'Kelola Toko'),
                  _buildDrawerItem(Icons.people, 'Pelanggan'),
                  _buildDrawerItem(Icons.shopping_bag_outlined, 'Toko Online', isNew: true),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.refresh, color: Colors.grey.shade400, size: 30),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Pembaruan Terakhir:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text(
                            DateFormat('EEEE, d MMMM yyyy (HH:mm)', 'id_ID').format(DateTime.now()),
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'APP POST. version v1.51.3',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: 'Semua Produk',
                        items: ['Semua Produk'].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (_) {},
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                IconButton(icon: const Icon(Icons.grid_view), onPressed: () {}),
              ],
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('Belum ada produk'))
                : ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ListTile(
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(child: Text('DO')), // Placeholder
                        ),
                        title: Text(product.name),
                        subtitle: const Text('-'),
                        trailing: Text(currencyFormatter.format(product.price)),
                        onTap: () => posProvider.addToCart(product),
                      );
                    },
                  ),
          ),
          if (products.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/add-product'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('TAMBAH PRODUK'),
              ),
            ),
        ],
      ),
      bottomNavigationBar: posProvider.cartCount > 0
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: InkWell(
                onTap: () {
                  posProvider.placeOrder();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pesanan berhasil dibuat')),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.shopping_cart, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(
                          '${posProvider.cartCount} Items',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      'Bayar ${currencyFormatter.format(posProvider.cartTotal)}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
