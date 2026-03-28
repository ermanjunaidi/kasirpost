# 📱 KasirPost - Routes & Screens Documentation

## 🗂️ Project Structure

```
lib/
├── main.dart                    # Entry point & route configuration
├── models/
│   ├── product.dart             # Product model
│   ├── order_item.dart          # Order item model
│   └── order.dart               # Order model & OrderStatus enum
├── providers/
│   └── pos_provider.dart        # State management (ChangeNotifier)
└── screens/
    ├── kasir_screen.dart        # Home/POS screen
    ├── orders_screen.dart       # Active orders
    ├── transactions_screen.dart # Transaction history
    ├── add_product_screen.dart  # Add new product
    ├── payment_screen.dart      # Payment detail
    ├── reports_screen.dart      # Reports summary
    └── report_detail_screen.dart # Detailed reports
```

---

## 📋 Models

### `Product` (`lib/models/product.dart`)
```dart
class Product {
  final String id;
  final String name;
  final double price;
  final String? imagePath;
  final String? description;
  final String category;
  final double modalPrice;
  final String? sku;
  final String? barcode;
}
```

### `OrderItem` (`lib/models/order_item.dart`)
```dart
class OrderItem {
  final Product product;
  final int quantity;
  double get total => product.price * quantity;
}
```

### `Order` & `OrderStatus` (`lib/models/order.dart`)
```dart
enum OrderStatus { processing, completed, cancelled }

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime date;
  final OrderStatus status;
  double get totalAmount => items.fold(0.0, (sum, item) => sum + item.total);
}
```

---

## 🔧 Provider

### `PosProvider` (`lib/providers/pos_provider.dart`)

**Properties:**
| Property | Type | Description |
|----------|------|-------------|
| `products` | `List<Product>` | List of all products |
| `orders` | `List<Order>` | List of all orders |
| `cartItems` | `Map<String, OrderItem>` | Current cart items |
| `cartCount` | `int` | Total items in cart |
| `cartTotal` | `double` | Total cart value |

**Methods:**
| Method | Description |
|--------|-------------|
| `addProduct(Product)` | Add new product to catalog |
| `addToCart(Product)` | Add product to cart |
| `clearCart()` | Clear all cart items |
| `placeOrder()` | Create new order from cart |
| `markOrderAsCompleted(String id)` | Mark order as completed |

---

## 🖥️ Screens & Routes

### 1. KasirScreen (`/kasir`)
**File:** `lib/screens/kasir_screen.dart`

**Description:** Main POS screen - product list, cart management, navigation drawer

**Features:**
- Product list with search & filter
- Add to cart functionality
- Navigation drawer (Kasir, Riwayat Transaksi, Laporan, Kelola Produk, etc.)
- Cart bottom bar with total & checkout button
- QR scanner button
- Receipt history button

**Navigation:**
- → `/orders` (Riwayat Transaksi)
- → `/transactions` (Riwayat Transaksi)
- → `/reports` (Laporan)
- → `/add-product` (Kelola Produk)
- → `/payment` (Checkout from cart)

---

### 2. OrdersScreen (`/orders`)
**File:** `lib/screens/orders_screen.dart`

**Description:** Active orders screen - shows orders with `processing` status

**Features:**
- List of active orders
- Order status badge (Sedang Diproses)
- Complete order on tap
- Date display
- Search & filter dropdown

**Navigation:**
- ← Back from KasirScreen

---

### 3. TransactionsScreen (`/transactions`)
**File:** `lib/screens/transactions_screen.dart`

**Description:** Transaction history - shows completed orders

**Features:**
- List of completed transactions
- Total received amount
- Date range picker
- Transaction cards with status (Lunas)
- Filter status FAB

**Navigation:**
- ← Back from KasirScreen

---

### 4. AddProductScreen (`/add-product`)
**File:** `lib/screens/add_product_screen.dart`

**Description:** Create new product form

**Features:**
- TabBar (Informasi Produk, Manajemen Stok)
- Form fields:
  - Nama Produk
  - Harga Jual
  - Deskripsi Produk (Optional)
  - Kategori
  - Harga Modal
  - Product image upload
- Save product button

**Navigation:**
- ← Back to KasirScreen after save

---

### 5. PaymentScreen (`/payment`)
**File:** `lib/screens/payment_screen.dart`

**Description:** Order detail & payment review

**Features:**
- Cart items list with quantities
- Subtotal display
- Customer selection
- Order type chips (Katalog QR, Contactless Dining, etc.)
- Discount option
- Save order dialog
- Payment button

**Navigation:**
- ← Back to KasirScreen
- → `/payment-method` (when Bayar is tapped)
- Save order → back to KasirScreen

---

### 6. ReportsScreen (`/reports`)
**File:** `lib/screens/reports_screen.dart`

**Description:** Reports summary dashboard

**Features:**
- Outlet selector
- Date range picker
- Time filter chips (Hari ini, 7 hari, 30 hari)
- Summary cards:
  - Penjualan Kotor
  - Uang Diterima
  - Diskon
  - Pembatalan
  - Penjualan Bersih
  - Jumlah Transaksi
- View detail button

**Navigation:**
- → `/report-detail` (Lihat Detail)
- ← Back to KasirScreen

---

### 7. ReportDetailScreen (`/report-detail`)
**File:** `lib/screens/report_detail_screen.dart`

**Description:** Detailed financial reports

**Features:**
- Tab selector (Penjualan Kotor / Penjualan Bersih)
- Summary cards (Total Penjualan, Total Terjual)
- Expansion sections:
  - Penjualan Bersih
  - Laba/Rugi Kotor
  - Uang Diterima
- Detailed breakdown rows

**Navigation:**
- ← Back to ReportsScreen

---

## 🗺️ Navigation Flow

```
                    ┌─────────────────┐
                    │   KasirScreen   │
                    │      /kasir     │
                    │   (Home/POS)    │
                    └────────┬────────┘
                             │
        ┌────────────────────┼────────────────────┐
        │                    │                    │
        ▼                    ▼                    ▼
┌───────────────┐   ┌───────────────┐   ┌───────────────┐
│ OrdersScreen  │   │PaymentScreen  │   │ReportsScreen  │
│   /orders     │   │   /payment    │   │   /reports    │
└───────────────┘   └───────┬───────┘   └───────┬───────┘
                            │                   │
                            │               ┌───┴───────────┐
                            │               │               │
                            ▼               ▼               ▼
                    ┌───────────────┐ ┌───────────┐ ┌───────────────┐
                    │TransactionsSc.│ │AddProduct │ │ReportDetailSc.│
                    │ /transactions │ │/add-product│ │ /report-detail│
                    └───────────────┘ └───────────┘ └───────────────┘
```

---

## 🚀 Usage Examples

### Navigate to another screen:
```dart
Navigator.pushNamed(context, '/orders');
Navigator.pushNamed(context, '/payment');
Navigator.pushNamed(context, '/reports');
```

### Access PosProvider:
```dart
final posProvider = context.watch<PosProvider>();

// Add product to cart
posProvider.addToCart(product);

// Get cart total
final total = posProvider.cartTotal;

// Place order
posProvider.placeOrder();
```

### Get products/orders:
```dart
final products = posProvider.products;
final orders = posProvider.orders;
final completedOrders = orders.where((o) => o.status == OrderStatus.completed).toList();
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0        # State management
  intl: ^0.18.0           # Date & currency formatting
```

---

## 🎨 Theme Configuration

**Primary Color:** `#4A148C` (Deep Purple)
**Accent Color:** `#0D253F` (Dark Blue)

**Material 3:** Enabled
**App Bar:** White background, black foreground

---

## 📝 Notes

- All routes are defined in `main.dart`
- State management uses `Provider` pattern
- Currency formatting uses Indonesian locale (`id_ID`)
- Date formatting uses Indonesian locale (`id_ID`)
- Default home screen: `KasirScreen`
