import 'dart:io';

void main() {
  AshStoreApp app = AshStoreApp();
  app.start();
}

// ====================== AshStoreApp Products ==========================

class AshStoreApp {
  List<Product> products = [
    Product(id: 106, name: "Shirt", price: 7000),
    Product(id: 107, name: "Abaya", price: 8000),
    Product(id: 108, name: "Watch", price: 10000),
    Product(id: 109, name: "Handbag", price: 6000),
    Product(id: 110, name: "Shoes", price: 5000),
  ];

  List<Product> cart = [];

  void start() {
    while (true) {
      print("\n========== AshStoreApp System ==========");
      print("1. View Products");
      print("2. Add Product to Cart");
      print("3. View Cart");
      print("4. Remove Product from Cart");
      print("5. Checkout");
      print("6. Admin: Add New Product");
      print("7. Exit");
      stdout.write("Select Option: ");
      String? choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          viewProducts();
          break;
        case '2':
          addToCart();
          break;
        case '3':
          viewCart();
          break;
        case '4':
          removeFromCart();
          break;
        case '5':
          checkout();
          break;
        case '6':
          adminAddProduct();
          break;
        case '7':
          print("\nThank you for using AshStoreApp!");
          return;
        default:
          print("\nInvalid Option! Try again.");
      }
    }
  }

  // ====================== VIEW PRODUCTS ==========================

  void viewProducts() {
    print("\n---------- Available Products ----------");
    for (var p in products) {
      print("ID: ${p.id} | ${p.name} | Rs. ${p.price}");
    }
  }

  // ====================== ADD TO CART =============================

  void addToCart() {
    viewProducts();
    stdout.write("\nEnter Product ID to Add in Cart: ");
    int? id = int.tryParse(stdin.readLineSync() ?? '');

    if (id == null) {
      print("Invalid ID!");
      return;
    }

    Product? selected = products.firstWhere(
      (p) => p.id == id,
      orElse: () => Product.empty(),
    );

    if (selected.isEmpty) {
      print("Product Not Found!");
    } else {
      cart.add(selected);
      print("${selected.name} added to cart!");
      print(
        "To add more products, select 'Add Product to Cart' again from the menu!",
      );
    }
  }

  // ====================== VIEW CART ===============================

  void viewCart() {
    if (cart.isEmpty) {
      print("\nYour cart is empty.");
      return;
    }

    print("\n---------- Your Cart ----------");
    for (var p in cart) {
      print("${p.name} | Rs. ${p.price}");
    }
    print("Total: Rs. ${calculateTotal()}");
  }

  // ================= REMOVE FROM CART =============================

  void removeFromCart() {
    if (cart.isEmpty) {
      print("\nCart is Empty!");
      return;
    }

    viewCart();
    stdout.write("\nEnter Product Name to Remove: ");
    String? name = stdin.readLineSync();

    if (name == null || name.isEmpty) {
      print("Invalid Input!");
      return;
    }

    int oldLen = cart.length;
    cart.removeWhere((item) => item.name.toLowerCase() == name.toLowerCase());

    if (cart.length == oldLen) {
      print("Product Not Found in Cart!");
    } else {
      print("$name removed from cart.");
    }
  }

  // ======================= CHECKOUT ===============================

  void checkout() {
    if (cart.isEmpty) {
      print("\nCart is empty — cannot checkout!");
      return;
    }

    int total = calculateTotal();

    print("\n---------- CHECKOUT ----------");
    print("Total Amount: Rs. $total");

    stdout.write("Confirm Order? (yes/no): ");
    String? confirm = stdin.readLineSync();

    if (confirm!.toLowerCase() == "yes") {
      print("\nOrder Placed Successfully!");
      print("Thank you for shopping with AshStoreApp!");
      cart.clear();
    } else {
      print("Order Cancelled.");
    }
  }

  // ======================= TOTAL PRICE =============================

  int calculateTotal() {
    int sum = 0;
    for (var item in cart) {
      sum += item.price;
    }
    return sum;
  }

  // ====================== ADMIN ADD PRODUCT ========================

  void adminAddProduct() {
    stdout.write("\nEnter Product Name: ");
    String? name = stdin.readLineSync();

    stdout.write("Enter Product Price: ");
    int? price = int.tryParse(stdin.readLineSync() ?? '');

    if (name == null || name.isEmpty || price == null || price <= 0) {
      print("Invalid Product Details!");
      return;
    }

    int newId = products.last.id + 1;

    products.add(Product(id: newId, name: name, price: price));

    print("Product Added Successfully!");
  }
}

// ====================== Product Class ==========================

class Product {
  int id;
  String name;
  int price;
  bool isEmpty;

  Product({required this.id, required this.name, required this.price})
    : isEmpty = false;

  Product.empty() : id = 0, name = "", price = 0, isEmpty = true;
}
