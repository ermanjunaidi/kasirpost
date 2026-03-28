import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/order.dart';
import '../providers/pos_provider.dart';

class ReportDetailScreen extends StatelessWidget {
  const ReportDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posProvider = context.watch<PosProvider>();
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
    
    final completedOrders = posProvider.orders.where((o) => o.status == OrderStatus.completed).toList();
    final grossSales = completedOrders.fold(0.0, (sum, o) => sum + o.totalAmount);
    final transactionCount = completedOrders.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Laporan'),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Semua Outlet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(
                    DateFormat('dd MMM yyyy - dd MMM yyyy').format(DateTime.now()),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Divider(thickness: 8, color: Color(0xFFF5F5F5)),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.blue, width: 2)),
                    ),
                    child: const Center(
                      child: Text('Penjualan Kotor', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: const Center(
                      child: Text('Penjualan Bersih', style: TextStyle(color: Colors.grey)),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  _buildSummaryCard('Total Penjualan Kotor', currencyFormatter.format(grossSales)),
                  const SizedBox(width: 12),
                  _buildSummaryCard('Total Terjual', transactionCount.toString()),
                ],
              ),
            ),
            _buildExpansionSection('Penjualan Bersih', [
              _buildRow('Penjualan Kotor', currencyFormatter.format(grossSales)),
              _buildRow('Pengembalian', 'Rp0'),
              _buildRow('Diskon', 'Rp0'),
              _buildRow('Total Penjualan Bersih', currencyFormatter.format(grossSales), isTotal: true),
            ]),
            _buildExpansionSection('Laba/Rugi Kotor', [
              _buildRow('Penjualan Bersih', currencyFormatter.format(grossSales)),
              _buildRow('Harga Pokok Penjualan', 'Rp0'),
              _buildRow('Pengeluaran', 'Rp0'),
              _buildRow('Total Laba/Rugi Kotor', currencyFormatter.format(grossSales), isTotal: true),
            ]),
            _buildExpansionSection('Uang Diterima', [
              _buildRow('Penjualan Bersih', currencyFormatter.format(grossSales)),
              _buildRow('Pajak', 'Rp0'),
              _buildRow('Service Charge', 'Rp0'),
              _buildRow('Total Uang Diterima', currencyFormatter.format(grossSales), isTotal: true),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionSection(String title, List<Widget> children) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const Icon(Icons.keyboard_arrow_up),
            ],
          ),
        ),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isTotal ? Colors.black : Colors.grey.shade700, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
