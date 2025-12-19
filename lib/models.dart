import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String imagePath;
  final Color color;

  Category({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.color,
  });
}

class Product {
  final String id;
  final String name;
  final double price;
  final String imagePath;
  final String description;
  final String categoryId;
  final List<Color>? availableColors;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.categoryId,
    this.availableColors,
    this.isFavorite = false,
  });
}

class UserAccount {
  final String username;
  final String password;
  final String displayName;

  UserAccount({
    required this.username,
    required this.password,
    required this.displayName,
  });
}

// App-wide state without external packages: ChangeNotifier + InheritedNotifier
class AppState extends ChangeNotifier {
  bool _loggedIn = false;
  String? _currentUser;
  ThemeMode _themeMode = ThemeMode.light;

  // Hard-coded users
  final List<UserAccount> accounts = [
    UserAccount(username: 'mo', password: '1234', displayName: 'Mo'),
    UserAccount(username: 'bob', password: '1234', displayName: 'Bob'),
  ];

  // Categories
  final List<Category> categories = [
    Category(
        id: 'c1',
        name: 'SmartWatches',
        imagePath: 'assets/1.jpg',
        color: Colors.orange),
    Category(
        id: 'c2',
        name: 'Smartphones',
        imagePath: 'assets/3.jpg',
        color: Colors.red),
    Category(
        id: 'c3',
        name: 'Laptops',
        imagePath: 'assets/6.jpg',
        color: Colors.amber),
    Category(
        id: 'c4',
        name: 'Desktops',
        imagePath: 'assets/2.jpg',
        color: Colors.brown),
    Category(
        id: 'c5',
        name: 'Cloth',
        imagePath: 'assets/7.jpg',
        color: Colors.green),
    Category(
        id: 'c6',
        name: 'Shoes',
        imagePath: 'assets/8.jpg',
        color: Colors.purple),
  ];

  // Sample products - 3 products per category
  final List<Product> products = [
    // SmartWatches (c1)
    Product(
      id: 'p1',
      name: 'Smartwatch Pro',
      price: 150.0,
      imagePath: 'assets/1.jpg',
      description:
          'Premium smartwatch with heart rate monitor and GPS tracking',
      categoryId: 'c1',
      availableColors: [Colors.black, Colors.grey, Colors.amber],
    ),
    Product(
      id: 'p2',
      name: 'Smartwatch Lite',
      price: 99.0,
      imagePath: 'assets/1.jpg',
      description: 'Affordable smartwatch with essential fitness features',
      categoryId: 'c1',
      availableColors: [Colors.blue, Colors.pink],
    ),
    Product(
      id: 'p3',
      name: 'Smartwatch Sport',
      price: 199.0,
      imagePath: 'assets/1.jpg',
      description: 'Sports edition with water resistance and advanced metrics',
      categoryId: 'c1',
    ),

    // Smartphones (c2)
    Product(
      id: 'p4',
      name: 'Smartphone X',
      price: 899.0,
      imagePath: 'assets/3.jpg',
      description: 'Flagship smartphone with amazing camera and display',
      categoryId: 'c2',
      availableColors: [Colors.black, Colors.white, Colors.blue],
    ),
    Product(
      id: 'p5',
      name: 'Smartphone Pro Max',
      price: 1199.0,
      imagePath: 'assets/3.jpg',
      description: 'Top-tier smartphone with the best specs available',
      categoryId: 'c2',
      availableColors: [Colors.grey, Colors.purple],
    ),
    Product(
      id: 'p6',
      name: 'Smartphone Mini',
      price: 599.0,
      imagePath: 'assets/4.jpg',
      description: 'Compact smartphone that fits perfectly in your hand',
      categoryId: 'c2',
    ),

    // Laptops (c3)
    Product(
      id: 'p7',
      name: 'Laptop Pro',
      price: 1499.0,
      imagePath: 'assets/5.jpg',
      description: 'Powerful laptop for professionals and creators',
      categoryId: 'c3',
      availableColors: [Colors.grey, Colors.black],
    ),
    Product(
      id: 'p8',
      name: 'Laptop Air',
      price: 999.0,
      imagePath: 'assets/6.jpg',
      description: 'Ultra-thin and lightweight laptop for everyday use',
      categoryId: 'c3',
    ),
    Product(
      id: 'p9',
      name: 'Gaming Laptop',
      price: 1999.0,
      imagePath: 'assets/6.jpg',
      description: 'High-performance gaming laptop with RTX graphics',
      categoryId: 'c3',
      availableColors: [Colors.black, Colors.red],
    ),

    // Desktops (c4)
    Product(
      id: 'p10',
      name: 'Desktop Tower',
      price: 799.0,
      imagePath: 'assets/2.jpg',
      description: 'Powerful desktop computer for home and office',
      categoryId: 'c4',
    ),
    Product(
      id: 'p11',
      name: 'Gaming Desktop',
      price: 1599.0,
      imagePath: 'assets/2.jpg',
      description: 'Ultimate gaming PC with high-end components',
      categoryId: 'c4',
      availableColors: [Colors.black, Colors.white],
    ),
    Product(
      id: 'p12',
      name: 'Mini Desktop',
      price: 499.0,
      imagePath: 'assets/5.jpg',
      description: 'Compact desktop that saves space on your desk',
      categoryId: 'c4',
    ),

    // Cloth (c5)
    Product(
      id: 'p13',
      name: 'T-Shirt Classic',
      price: 29.0,
      imagePath: 'assets/7.jpg',
      description: 'Comfortable cotton t-shirt for everyday wear',
      categoryId: 'c5',
      availableColors: [Colors.white, Colors.black, Colors.blue, Colors.red],
    ),
    Product(
      id: 'p14',
      name: 'Hoodie Premium',
      price: 59.0,
      imagePath: 'assets/7.jpg',
      description: 'Warm and cozy hoodie with modern design',
      categoryId: 'c5',
      availableColors: [Colors.grey, Colors.black, Colors.indigo],
    ),
    Product(
      id: 'p15',
      name: 'Jacket Winter',
      price: 89.0,
      imagePath: 'assets/7.jpg',
      description: 'Stylish winter jacket to keep you warm',
      categoryId: 'c5',
    ),

    // Shoes (c6)
    Product(
      id: 'p16',
      name: 'Running Shoes',
      price: 120.0,
      imagePath: 'assets/8.jpg',
      description: 'Lightweight running shoes for maximum performance',
      categoryId: 'c6',
      availableColors: [Colors.blue, Colors.red, Colors.green],
    ),
    Product(
      id: 'p17',
      name: 'Casual Sneakers',
      price: 80.0,
      imagePath: 'assets/8.jpg',
      description: 'Stylish sneakers for everyday casual wear',
      categoryId: 'c6',
      availableColors: [Colors.white, Colors.black],
    ),
    Product(
      id: 'p18',
      name: 'Sports Boots',
      price: 150.0,
      imagePath: 'assets/8.jpg',
      description: 'Durable boots for outdoor sports and activities',
      categoryId: 'c6',
    ),
  ];

  // Get products by category
  List<Product> getProductsByCategory(String categoryId) {
    return products.where((p) => p.categoryId == categoryId).toList();
  }

  // cart: productId -> count
  final Map<String, int> _cart = {};

  bool authenticate(String username, String password) {
    final match =
        accounts.where((a) => a.username == username && a.password == password);
    if (match.isNotEmpty) {
      _loggedIn = true;
      _currentUser = match.first.displayName;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _loggedIn = false;
    _currentUser = null;
    _cart.clear();
    notifyListeners();
  }

  bool get loggedIn => _loggedIn;
  String get currentUser => _currentUser ?? 'Guest';

  ThemeMode get themeMode => _themeMode;
  void toggleTheme() {
    _themeMode =
        (_themeMode == ThemeMode.light) ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  // favorites
  void toggleFavorite(String productId) {
    final p = products.firstWhere((p) => p.id == productId);
    p.isFavorite = !p.isFavorite;
    notifyListeners();
  }

  // cart operations
  void addToCart(String productId, {int quantity = 1}) {
    _cart.update(productId, (v) => v + quantity, ifAbsent: () => quantity);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (!_cart.containsKey(productId)) return;
    final current = _cart[productId]!;
    if (current <= 1) {
      _cart.remove(productId);
    } else {
      _cart[productId] = current - 1;
    }
    notifyListeners();
  }

  Map<String, int> get cart => Map.unmodifiable(_cart);

  int cartItemCount() => _cart.values.fold(0, (a, b) => a + b);

  double cartTotal() {
    double total = 0;
    _cart.forEach((id, count) {
      final p = products.firstWhere((prod) => prod.id == id);
      total += p.price * count;
    });
    return total;
  }
}

// InheritedNotifier to provide AppState down the tree
class AppStateWidget extends InheritedNotifier<AppState> {
  final AppState appState;

  AppStateWidget({required this.appState, required Widget child})
      : super(notifier: appState, child: child);

  static AppState of(BuildContext context) {
    final widget = context.dependOnInheritedWidgetOfExactType<AppStateWidget>();
    assert(widget != null, 'No AppStateWidget found in context');
    return widget!.appState;
  }
}
