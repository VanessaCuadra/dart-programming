import 'dart:io';

class SmallStore{
    String name = " ";
    double price = 0;
    int quantity = 0;

    SmallStore(String name, double price, int quantity){
        this.name = name;
        this.price = price;
        this.quantity = quantity;
    }
}
    void main(){
        List<SmallStore> inventory = [];
        int choice = 0;

        while (choice != 4){
            print("\nSmallStore Inventory");
            print("1. Add Product ");
            print("2. View Product ");
            print("3. Sell Product ");
            print("4. Exit ");
            stdout.write("Enter Choice: ");
            choice = int.tryParse (stdin.readLineSync() ?? '') ?? 0;

            switch (choice){
                case 1:
                stdout.write("Enter product name: ");
                String name = stdin.readLineSync() ?? '';

                stdout.write("Enter price: ");
                double price = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

                stdout.write("Enter quantity: ");
                int quantity = int.tryParse (stdin.readLineSync() ?? '') ?? 0;

                case 2: 
                if(inventory.isEmpty){
                    print("No products available.");
                }else{
                    print("\nProduct List");
                    for (int i = 0; i < inventory.length; i++){
                        print("${ i+1}. Name: ${inventory[i].name}, Price: ${inventory[i].price}, Quantity: ${inventory[i].quantity}");
                    }
                }
                break;

                case 3:
                stdout.write("Enter product name to sell: ");
                String SellName = stdin.readLineSync() ?? '';

                stdout.write("Enter quantity to sell: ");
                int sellQty = int.tryParse (stdin.readLineSync() ?? '') ?? 0;

                bool found = false;

                for (var product  in inventory){
                    if (product.name == SellName){
                        found = true;
                    if (product.quantity >= sellQty){
                        product.quantity -= sellQty;
                        print("Product Sold Successfully!");
                    }else{
                        print("Insufficient stock!");
                    }
                     break;
                    }
                }
                if (!found){
                    print("Product not found.");
                }
                break;

                case 4:
                print("Exiting program.");
                break;

                default:
                print("Invalid choice.");
            }
        }
    }
