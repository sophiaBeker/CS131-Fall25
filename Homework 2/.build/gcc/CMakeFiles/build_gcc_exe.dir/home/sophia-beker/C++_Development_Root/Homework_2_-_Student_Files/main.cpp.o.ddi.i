# 0 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/main.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/main.cpp"
import std;

import GroceryItem;
import GroceryList;




namespace
{
  void basicScenario()
  {

    GroceryList thingsToBuy = { { "milk" },
                                { "hot dogs" },
                                { "eggs" },
                                { "bread" } };


    thingsToBuy.moveToTop( { "eggs" } );


    std::cout << "My Grocery List" << thingsToBuy << "\n\n";




    thingsToBuy += { { "apples" },
                     { "bananas" } };





    GroceryList roommatesList = { { "potato chips", "Frito Lays" },
                                  { "potato chips", "Ruffles" },
                                  { "beer", "Bud Lite" },
                                  { "eggs" },
                                  { "pretzels" } };

    std::cout << std::format( "My roommate's Grocery List{}\n\n", roommatesList );


    if( thingsToBuy != roommatesList ) thingsToBuy += roommatesList;



    thingsToBuy.insert( { "butter", "Lakes 'Ole" }, thingsToBuy.find( { "bread" } ) );


    thingsToBuy.remove( { "beer", "Bud Lite" } );



    std::print( std::cout, "Combined Grocery Lists{}\n\n", thingsToBuy );
# 77 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/main.cpp"
    std::istringstream expectedResultsStream( R"( "",   "",            "eggs",          0.0
                                                  "",   "",            "milk",          0.0
                                                  "",   "",            "hot dogs",      0.0
                                                  "",   "Lakes 'Ole",  "butter",        0.0
                                                  "",   "",            "bread",         0.0
                                                  "",   "",            "apples",        0.0
                                                  "",   "",            "bananas",       0.0
                                                  "",   "Frito Lays",  "potato chips",  0.0
                                                  "",   "Ruffles",     "potato chips",  0.0
                                                  "",   "",            "pretzels",      0.0 )"
                                               );

    GroceryList expectedResults;
    expectedResultsStream >> expectedResults;

    std::print( std::cout, "\nExpected results:{}\n\n"
                           "\nActual results:  {}\n\n"
                           "\nTest results:    {}\n",

                           expectedResults,
                           thingsToBuy,
                           thingsToBuy != expectedResults ? "FAIL" : "PASS" );
  }
}




int main()
{
  try
  {
    basicScenario();
# 123 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/main.cpp"
    GroceryList myGroceryList = {{"Lemonade"},
                                 {"Pizza dough"},
                                 {"Pizza sauce"},
                                 {"Cheese"} };


    myGroceryList += {{"Bread"},
                      {"Butter"},
                      {"Chocolate Ice Cream"}};


    myGroceryList.moveToTop({"Pizza Sauce"});


    GroceryList oldList = {{"Cookie dough bites"},
                           {"Ham"},
                           {"Energy drinks"}};

    if(myGroceryList != oldList) {
      myGroceryList += oldList;
    }


    myGroceryList.remove({"Energy drinks"});


    myGroceryList.insert({"Cookie dough bites"}, myGroceryList.find({"Pizza sauce"}));


    std::cout << myGroceryList << "\n";


  }

  catch( const std::exception & ex )
  {
    std::print( std::cerr, "Fatal Error:  unhanded exception {:?}\n"
                           "{}\n",
                           typeid( ex ).name(),
                           ex.what() );
  }
}
