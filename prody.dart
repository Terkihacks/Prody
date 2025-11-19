import 'dart:io';

class Product {
  String? name;
  String? description;
  double? price;
  String? image; //Accepts a url
  bool    isCompleted;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.image
    this.isCompleted = false,
    
    });
}

class ProductManager {
  List<Product>productStore = [];

  void createProduct(Product product) {
    productStore.add(product);
    print('✓ Product added successfully');
  }

  void viewAllProducts() {
    if (productStore.isEmpty) {
      print('No products found');
      return;
    }
    print("****** ALL PRODUCTS ******");
    for (int i = 0; i < productStore.length; i++) {
      print("${i + 1}. ${productStore[i].name} which costs ${productStore[i].price}");
      }
    }

  
  void viewCompletedProduct() {


  }
  void viewPendingProduct() {}
  void editProduct() {}
  void deleteProduct() {
    


  }
}

void main() {
  ProductManager product = ProductManager();

  while (true) {
    print("***********Welcome to prody Product Management System***********");
    print('1. Add a product');
    print('2. View All Products');
    print('3. View completed products');
    print('4. View pending products');
    print('5. Edit product ');
    print('6. Delete Product');
    print('7. Exit the system');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write("Enter product name: ");
        String? name = stdin.readLineSync();
        stdout.write("Enter a product description: ");
        String? description = stdin.readLineSync();
        stdout.write("Enter a product price: ");
        double? price = double.parse(stdin.readLineSync() ?? '0');
        stdout.write("Enter a product image url: ");
        String? image = stdin.readLineSync();

        if(name != null && description != null && price != null && image != null){
          product.createProduct(Product(name:name, description:description, price:price, image:image));
        }
        break;
      case '2':
        product.viewAllProducts();
        break;
      case '3':
        product.viewCompletedProduct();
        break;
      case '4':
        product.viewPendingProduct();
        break;
      case '5':
        product.viewPendingProduct();
        break;
      case '6':
        product.deleteProduct();
        break;
      case '7':
        print('Goodbye .....');
        return;
        break;
      default:
        print('Invalid option.Please try again')
    }
  }
}
