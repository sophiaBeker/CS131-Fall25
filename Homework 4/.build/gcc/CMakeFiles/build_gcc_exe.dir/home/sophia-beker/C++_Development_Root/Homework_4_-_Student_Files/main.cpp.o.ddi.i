# 0 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/main.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/main.cpp"
import std;

import GroceryStore;







int main()
{
  try
  {
    {
      std::locale locale{ "en_PH.UTF-8" };
      std::locale::global( locale );
      std::cout.imbue( locale );
      std::clog.imbue( locale );
      std::cerr.imbue( locale );
      std::cin .imbue( locale );
    }





    GroceryStore traderJoes;







    const auto shoppingCarts = traderJoes.makeShoppingCarts();
# 46 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/main.cpp"
    auto groceryItemsSold = traderJoes.ringUpCustomers(shoppingCarts);
# 57 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/main.cpp"
    traderJoes.inventory().erase("00041331092609");







    std::cout << "\n\n\n";
    traderJoes.reorderItems(groceryItemsSold);

  }

  catch( const std::exception & ex )
  {
    std::print( std::cerr, "Fatal Error:  unhanded exception {:?}\n"
                           "{}\n",
                           typeid( ex ).name(),
                           ex.what() );
  }

  return 0;
}
