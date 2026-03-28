import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/order.dart';
import '../providers/pos_provider.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posProvider = context.watch<PosProvider>();
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
    
    // Calculate basic report stats
    final completedOrders = posProvider.orders.where((o) => o.status == OrderStatus.completed).toList();
    final grossSales = completedOrders.fold(0.0, (sum, o) => sum + o.totalAmount);
    final transactionCount = completedOrders.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Outlet', style: TextStyle(color: Colors.grey, fontSize: 12)),
            Row(
              children: [
                const Text('Semua Outlet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Icon(Icons.keyboard_arrow_down),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('dd MMM yyyy - dd MMM yyyy').format(DateTime.now()),
                    style: const TextStyle(fontSize: 14),
                  ),
                  const Icon(Icons.calendar_month, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildFilterChip('Hari ini', true),
                const SizedBox(width: 8),
                _buildFilterChip('7 hari terakhir', false),
                const SizedBox(width: 8),
                _buildFilterChip('30 hari terakhir', false),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                    ),
                    child: const Text('Ringkasan', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            _buildStatItem('Penjualan Kotor', currencyFormatter.format(grossSales)),
                            _buildStatItem('Uang Diterima', currencyFormatter.format(grossSales)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            _buildStatItem('Diskon', 'Rp0'),
                            _buildStatItem('Pembatalan', 'Rp0'),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            _buildStatItem('Penjualan Bersih', currencyFormatter.format(grossSales)),
                            _buildStatItem('Jumlah Transaksi', transactionCount.toString()),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/report-detail');
                    },
                    style: TextButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Lihat Detail', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0D253F) : Colors.white,
        border: Border.all(color: isSelected ? const Color(0xFF0D253F) : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
