# 0 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
import std;

import GroceryItem;
import GroceryItemDatabase;





namespace
{




  void trace( std::stack<GroceryItem> const & sourceTrolley, std::stack<GroceryItem> const & destinationTrolley, std::stack<GroceryItem> const & spareTrolley, std::ostream & s = std::clog )
  {

    static std::size_t move_number = 0;
# 28 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    auto createMapping = [&]() -> std::map<std::stack<GroceryItem> const *, const unsigned>
    {
      if( destinationTrolley.size() == 0 && spareTrolley.size() == 0 )
      {
        return { {&sourceTrolley, 0}, {&destinationTrolley, 1}, {&spareTrolley, 2} };
      }
      else if( sourceTrolley.size() == 0 && destinationTrolley.size() != 0 && spareTrolley.size() == 0 )
      {
        return { {&sourceTrolley, 1}, {&destinationTrolley, 0}, {&spareTrolley, 2} };
      }
      throw std::invalid_argument( "Error - Invalid argument:  Order of passed parameters passed to function trace(...) is incorrect" );

    };
    static std::map<std::stack<GroceryItem> const *, const unsigned> indexMapping = createMapping();
    struct LabeledTrolley
    {
      std::string label;
      std::stack<GroceryItem> trolley;
    };
    static std::array groceryTrolleys = { LabeledTrolley{ "Broken Trolley", {} },
                                          LabeledTrolley{ "Working Trolley", {} },
                                          LabeledTrolley{ "Spare Trolley", {} } };

    groceryTrolleys[indexMapping[&sourceTrolley] ].trolley = sourceTrolley;
    groceryTrolleys[indexMapping[&destinationTrolley]].trolley = destinationTrolley;
    groceryTrolleys[indexMapping[&spareTrolley] ].trolley = spareTrolley;



    std::size_t tallestStackSize = std::max( { groceryTrolleys[0].trolley.size(),
                                               groceryTrolleys[1].trolley.size(),
                                               groceryTrolleys[2].trolley.size() } );



    auto obuf_itr = std::ostreambuf_iterator<std::ostream::char_type>( s );

    std::format_to( obuf_itr, "After {:>3} moves:     ", move_number++ );
    for( auto && currentTrolley : groceryTrolleys ) std::format_to( obuf_itr, "{:<25.25}", currentTrolley.label );
    std::format_to( obuf_itr, "\n{0:21}{0:->{1}}\n", "", 25 * groceryTrolleys.size() );





    for( ; tallestStackSize > 0; --tallestStackSize )
    {
      std::format_to( obuf_itr, "{:21}", "" );

      for( auto && currentTrolley : groceryTrolleys )
      {
        if( currentTrolley.trolley.size() == tallestStackSize )
        {
          std::string_view name = currentTrolley.trolley.top().productName();

          if( name.size() > 24 ) std::format_to( obuf_itr, "{}... ", name.substr( 0, 21 ) );
          else std::format_to( obuf_itr, "{:<25}", name) ;

          currentTrolley.trolley.pop();
        }
        else std::format_to( obuf_itr, "{:25}", "");
      }
      s << '\n';
    }
    std::format_to( obuf_itr, "{0:21}{0:=>{1}}\n\n\n\n\n\n\n", "", 25 * groceryTrolleys.size() );
  }
# 124 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
  void carefully_move_grocery_items( std::size_t quantity, std::stack<GroceryItem> & broken_trolley, std::stack<GroceryItem> & working_trolley, std::stack<GroceryItem> & spare_trolley )
  {


    if(quantity == 1){
        working_trolley.push(std::move(broken_trolley.top()));
        broken_trolley.pop();
      trace(broken_trolley, working_trolley, spare_trolley);
    }
    else{
      carefully_move_grocery_items(quantity - 1, broken_trolley, spare_trolley, working_trolley);
        working_trolley.push(std::move(broken_trolley.top()));
        broken_trolley.pop();
        trace(broken_trolley, working_trolley, spare_trolley);
      carefully_move_grocery_items(quantity - 1, spare_trolley, working_trolley, broken_trolley);
    }

  }




  void carefully_move_grocery_items( std::stack<GroceryItem> & from, std::stack<GroceryItem> & to )
  {






    std::stack<GroceryItem> spareTrolley;
      trace(from, to, spareTrolley);
      if(!from.empty()) {
        carefully_move_grocery_items(from.size(), from, to, spareTrolley);
      }

  }
}





int main( int argc, char * argv[] )
{
  try
  {
    std::locale::global( std::locale( "en_GB.UTF-8" ) );




    std::stack<GroceryItem> myTrolley;
# 197 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    myTrolley.push(GroceryItem("milk", "", "00075457129000"));
    myTrolley.push(GroceryItem("rice krispies", "Kellogg's", "00038000291210"));
    myTrolley.push(GroceryItem("hotdogs", "Applegate Farms", "00025317533003"));
    myTrolley.push(GroceryItem("apple pie", "", "09073649000493"));
    myTrolley.push(GroceryItem("bread", "", "00835841005255"));
    myTrolley.push(GroceryItem("eggs", "", "00688267039317"));
# 213 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    std::stack<GroceryItem> workingTrolley;
    carefully_move_grocery_items(myTrolley, workingTrolley);
# 224 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    std::queue<GroceryItem> checkoutCounter;
    while(!workingTrolley.empty()) {
      checkoutCounter.push(std::move(workingTrolley.top()));
      workingTrolley.pop();
    }






    double amountDue = 0.0;
    GroceryItemDatabase & worldWideDatabase = GroceryItemDatabase::instance();
# 245 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    while(!checkoutCounter.empty()) {
      const GroceryItem current = checkoutCounter.front();
      checkoutCounter.pop();
      GroceryItem* foundItem = worldWideDatabase.find(current.upcCode());

      if(foundItem != nullptr){
        amountDue += foundItem->price();
        std::print(std::cout, "{}\n", *foundItem);
      }
      else{
        std::print(std::cout, "{:?} ({}) not found, so there will be no charge.\n", current.upcCode(), current.productName());
      }
    }
# 266 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/main.cpp"
    double expectedAmountDue = 0.0;
    if( argc >= 2 )
    {
      try
      {
        expectedAmountDue = std::stod( argv[1] );
      }
      catch( std::invalid_argument & ) {}
      catch( std::range_error & ) {}
    }
    else
    {
      std::cout << "What is your expected amount due?  ";
      std::cin >> expectedAmountDue;
    }


    auto currency_symbol = std::use_facet<std::moneypunct<char>>( std::locale() ).curr_symbol();
    std::print( std::cout, "{:->25}\nTotal  {}{:.2Lf}\n\n\n", "", currency_symbol, amountDue );

    if( std::abs(amountDue - expectedAmountDue) < 1E-4 ) std::clog << "PASS - Amount due matches expected\n";
    else std::clog << "FAIL - You're not paying the amount you should be paying\n";
  }

  catch( std::exception & ex )
  {
    std::print( std::cerr, "Fatal Error:  unhanded exception {:?}\n"
                           "{}\n",
                           typeid( ex ).name(),
                           ex.what() );
  }
  return 0;
}
