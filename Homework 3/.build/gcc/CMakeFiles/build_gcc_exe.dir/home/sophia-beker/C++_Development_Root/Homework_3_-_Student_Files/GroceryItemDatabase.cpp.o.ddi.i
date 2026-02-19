# 0 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
module;
# 18 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
module GroceryItemDatabase;
import std;
import GroceryItem;
# 29 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
GroceryItemDatabase & GroceryItemDatabase::instance()
{



  auto getFileName = []()
  {
    std::string filename;


    if ( filename = "Grocery_UPC_Database-Full.dat" ; std::filesystem::exists( filename ) ) ;
    else if( filename = "Grocery_UPC_Database-Large.dat" ; std::filesystem::exists( filename ) ) ;
    else if( filename = "Grocery_UPC_Database-Medium.dat"; std::filesystem::exists( filename ) ) ;
    else if( filename = "Grocery_UPC_Database-Small.dat" ; std::filesystem::exists( filename ) ) ;
    else if( filename = "Sample_GroceryItem_Database.dat"; std::filesystem::exists( filename ) ) ;
    else filename.clear();

    return filename;
  };

  static GroceryItemDatabase theInstance( getFileName() );
  return theInstance;
}





GroceryItemDatabase::GroceryItemDatabase( const std::string & filename )
{
  std::ifstream fin( filename );
  if( !fin.is_open() ) std::cerr << std::format( "Warning:  Could not open persistent grocery item database file {:?}.\nProceeding with empty database\n\n", filename );
# 82 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
  GroceryItem item;
  while(fin >> item) {
    _myItems.push_back(std::move(item));
  }





}
# 111 "/home/sophia-beker/C++ Development Root/Homework 3 - Student Files/GroceryItemDatabase.cpp"
GroceryItem * GroceryItemDatabase::find(const std::string & upc) {
  return find(upc, 0);
}

  GroceryItem * GroceryItemDatabase::find(const std::string & upc, std::size_t index) {

  if(index >= _myItems.size()) {
    return nullptr;
  }


  if(_myItems[index].upcCode() == upc) {
    return &_myItems[index];
  }


  return find(upc, index + 1);
}

std::size_t GroceryItemDatabase::size() const {
  return _myItems.size();
}
