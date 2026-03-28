import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'providers/pos_provider.dart';
import 'screens/kasir_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/report_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PosProvider()),
      ],
      child: MaterialApp(
        title: 'POST. Kasir',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          primaryColor: const Color(0xFF4A148C),
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0.5,
          ),
          useMaterial3: true,
        ),
        home: const KasirScreen(),
        routes: {
          '/kasir': (context) => const KasirScreen(),
          '/orders': (context) => const OrdersScreen(),
          '/transactions': (context) => const TransactionsScreen(),
          '/add-product': (context) => const AddProductScreen(),
          '/payment': (context) => const PaymentScreen(),
          '/reports': (context) => const ReportsScreen(),
          '/report-detail': (context) => const ReportDetailScreen(),
        },
      ),
    );
  }
}
