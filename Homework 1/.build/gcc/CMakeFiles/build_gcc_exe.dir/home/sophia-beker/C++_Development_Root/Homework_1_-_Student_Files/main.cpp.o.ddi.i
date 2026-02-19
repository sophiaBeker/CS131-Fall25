# 0 "/home/sophia-beker/C++ Development Root/Homework 1 - Student Files/main.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 1 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 1 - Student Files/main.cpp"
import std;
import GroceryItem;
int main() {
 std::locale::global(std::locale("en_US.UTF-8"));
 std::cout << "Welcome to Target. Place grocery items into your shopping cart by entering each item's information. \n"
              " enclose string entries in quotes, separate fields with commas \n"
              " for example: \"00016000306707\", \"Betty Crocker\", \"Betty Crocker Double Chocolate Chunk Cookie Mix\", 17,19\n"
              " Enter CTL-Z (Windows) or CTL-D (Linux) to quit\n\n";

 std::vector<std::unique_ptr<GroceryItem>> shoppingCart;

 GroceryItem item;

 while(std::cout << "Enter UPC, Product Brand, Product Name, and Price\n", std::cin >> item) {
  shoppingCart.emplace_back(std::make_unique<GroceryItem>(std::move(item)));
  std::print(std::cout, "Item added to shopping cart: {}\n\n", *shoppingCart.back());
 }

 std::cout << "\n\nHere is an itemized list of the items in your shopping cart:\n";
 for(auto itr = shoppingCart.rbegin(); itr != shoppingCart.crend(); ++itr) {
  std::println(std::cout, "{}", **itr);
 }
}
