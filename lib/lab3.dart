import 'dart:async';

void main() async {
  await exercise1();
  await exercise2();
  exercise3();
  exercise4();
  exercise5();
}

//////////////////////////////////////////////////
// EXERCISE 1 – Product Model & Repository
//////////////////////////////////////////////////

Future<void> exercise1() async {
  print('--- Exercise 1 ---');

  final repo = ProductRepository();

  // Listen to stream for newly added products
  repo.liveAdded().listen((product) {
    print('Live added: $product');
  });

  // Fetch all products using Future
  final products = await repo.getAll();
  print('All products:');
  products.forEach(print);

  // Emit new product
  repo.addProduct(Product('003', 'Tablet', 500));
}

class Product {
  final String id;
  final String name;
  final int price;

  Product(this.id, this.name, this.price);

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price)';
  }
}

class ProductRepository {
  final List<Product> _products = [
    Product('001', 'Laptop', 2000000),
    Product('002', 'Iphone', 5000000),
  ];

  final StreamController<Product> _controller = StreamController<Product>.broadcast();

  Future<List<Product>> getAll() async {
    await Future.delayed(const Duration(seconds: 1));
    return _products;
  }

  Stream<Product> liveAdded() => _controller.stream;

  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }
}

// EXERCISE 2 – User Repository with JSON

Future<void> exercise2() async {
  print('\n--- Exercise 2 ---');

  final users = await fetchUsers();
  users.forEach(print);
}

class User {
  final String name;
  final String email;

  User(this.name, this.email);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(json['name'], json['email']);
  }

  @override
  String toString() {
    return 'User(name: $name, email: $email)';
  }
}

Future<List<User>> fetchUsers() async {
  await Future.delayed(const Duration(seconds: 1));

  final List<Map<String, dynamic>> jsonData = [
    {'name': 'Alice', 'email': 'alice@gmail.com'},
    {'name': 'Bob', 'email': 'bob@gmail.com'},
  ];

  return jsonData.map((e) => User.fromJson(e)).toList();
}

// EXERCISE 3 – Async + Microtask Debugging

void exercise3() {
  print('\n--- Exercise 3 ---');

  print('Start');

  scheduleMicrotask(() {
    print('Microtask 1');
  });

  Future(() {
    print('Future 1');
  });

  scheduleMicrotask(() {
    print('Microtask 2');
  });

  print('End');
}

// EXERCISE 4 – Stream Transformation

void exercise4() {
  print('\n--- Exercise 4 ---');

  final stream = Stream.fromIterable([1, 2, 3, 4, 5]);

  stream
      .map((n) => n * n)
      .where((n) => n % 2 == 0)
      .listen((value) {
    print(value);
  });
}

// EXERCISE 5 – Factory Constructors & Cache

void exercise5() {
  print('\n--- Exercise 5 ---');

  final a = Settings();
  final b = Settings();

  print(identical(a, b)); // true
}

class Settings {
  static final Settings _instance = Settings._internal();

  Settings._internal();

  factory Settings() {
    return _instance;
  }
}
