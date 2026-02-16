import 'dart:io';

class Product {
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}

void main() {
  List<Product> inventory = [];
  bool running = true;

  while (running) {
    print("\nInventory System");
    print("1. Add Product");
    print("2. View Products");
    print("3. Sell Products");
    print("4. Exit");
    stdout.write("Enter your choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addProduct(inventory);
        break;

      case '2':
        viewProducts(inventory);
        break;

      case '3':
        sellProduct(inventory);
        break;

      case '4':
        running = false;
        print("Exiting program...");
        break;

      default:
        print("Invalid choice. Try again.");
    }
  }
}

void addProduct(List<Product> inventory) {
  stdout.write("Enter product name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter price: ");
  double price = double.parse(stdin.readLineSync()!);

  stdout.write("Enter quantity: ");
  int quantity = int.parse(stdin.readLineSync()!);

  inventory.add(Product(name, price, quantity));

  print("Product added successfully.");
}

void viewProducts(List<Product> inventory) {
  if (inventory.isEmpty) {
    print("No products available.");
    return;
  }

  print("\nInventory System");
  print("Product Name\t\tPrice\t\tQuantity");
  for (var product in inventory) {
    print("${product.name}\t\t\t${product.price}\t\t""${product.quantity}");
  }
}

void sellProduct(List<Product> inventory) {
  if (inventory.isEmpty) {
    print("No products available.");
    return;
  }

  stdout.write("Enter product name to sell: ");
  String name = stdin.readLineSync()!;

  Product? product;
  for (var p in inventory) {
    if (p.name.toLowerCase() == name.toLowerCase()) {
      product = p;
      break;
    }
  }

  if (product == null) {
    print("Product not found.");
    return;
  }

  stdout.write("Enter quantity to sell: ");
  int qty = int.parse(stdin.readLineSync()!);

  if (qty > product.quantity) {
    print("Insufficient stock!");
  } else {
    product.quantity -= qty;
    print("Product sold successfully.");
  }
}