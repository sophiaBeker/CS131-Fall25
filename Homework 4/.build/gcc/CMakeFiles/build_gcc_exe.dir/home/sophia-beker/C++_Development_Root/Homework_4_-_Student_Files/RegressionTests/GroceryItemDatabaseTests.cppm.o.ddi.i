# 0 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
module;
# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/version" 1 3
# 38 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/version" 3
# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/bits/version.h" 1 3
# 51 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/bits/version.h" 3
# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 1 3
# 37 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wvariadic-macros"

#pragma GCC diagnostic ignored "-Wc++11-extensions"
#pragma GCC diagnostic ignored "-Wc++23-extensions"
# 336 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace std
{
  typedef long unsigned int size_t;
  typedef long int ptrdiff_t;


  typedef decltype(nullptr) nullptr_t;


#pragma GCC visibility push(default)


  extern "C++" __attribute__ ((__noreturn__, __always_inline__))
  inline void __terminate() noexcept
  {
    void terminate() noexcept __attribute__ ((__noreturn__,__cold__));
    terminate();
  }
#pragma GCC visibility pop
}
# 369 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace std
{
  inline namespace __cxx11 __attribute__((__abi_tag__ ("cxx11"))) { }
}
namespace __gnu_cxx
{
  inline namespace __cxx11 __attribute__((__abi_tag__ ("cxx11"))) { }
}
# 573 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace std
{
#pragma GCC visibility push(default)




  __attribute__((__always_inline__))
  constexpr inline bool
  __is_constant_evaluated() noexcept
  {


    if consteval { return true; } else { return false; }






  }
#pragma GCC visibility pop
}
# 617 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace std
{
#pragma GCC visibility push(default)

  extern "C++" __attribute__ ((__noreturn__)) __attribute__((__cold__))
  void
  __glibcxx_assert_fail
    (const char* __file, int __line, const char* __function,
     const char* __condition)
  noexcept;
#pragma GCC visibility pop
}
# 648 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace std
{
  __attribute__((__always_inline__,__visibility__("default")))
  inline void
  __glibcxx_assert_fail()
  { }
}
# 727 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/os_defines.h" 1 3
# 39 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/os_defines.h" 3
# 1 "/usr/include/features.h" 1 3 4
# 394 "/usr/include/features.h" 3 4
# 1 "/usr/include/features-time64.h" 1 3 4
# 20 "/usr/include/features-time64.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 21 "/usr/include/features-time64.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 1 3 4
# 19 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 20 "/usr/include/x86_64-linux-gnu/bits/timesize.h" 2 3 4
# 22 "/usr/include/features-time64.h" 2 3 4
# 395 "/usr/include/features.h" 2 3 4
# 502 "/usr/include/features.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 1 3 4
# 576 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/wordsize.h" 1 3 4
# 577 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 2 3 4
# 1 "/usr/include/x86_64-linux-gnu/bits/long-double.h" 1 3 4
# 578 "/usr/include/x86_64-linux-gnu/sys/cdefs.h" 2 3 4
# 503 "/usr/include/features.h" 2 3 4
# 526 "/usr/include/features.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 1 3 4
# 10 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 3 4
# 1 "/usr/include/x86_64-linux-gnu/gnu/stubs-64.h" 1 3 4
# 11 "/usr/include/x86_64-linux-gnu/gnu/stubs.h" 2 3 4
# 527 "/usr/include/features.h" 2 3 4
# 40 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/os_defines.h" 2 3
# 728 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 2 3


# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/cpu_defines.h" 1 3
# 731 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 2 3
# 887 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
namespace __gnu_cxx
{
  typedef __decltype(0.0bf16) __bfloat16_t;
}
# 949 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 3
# 1 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/pstl/pstl_config.h" 1 3
# 950 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/x86_64-pc-linux-gnu/bits/c++config.h" 2 3



#pragma GCC diagnostic pop
# 52 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/bits/version.h" 2 3
# 39 "/home/sophia-beker/gcc-15.1/include/c++/15.1.0/version" 2 3
# 3 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm" 2
# 11 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"

# 11 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
export module Regression.GroceryItemDatabaseTests;
import std;
import GroceryItem;
import GroceryItemDatabase;
import Regression.CheckResults;

export namespace Regression
{
  class GroceryItemDatabaseTests
  {
    public:
      GroceryItemDatabaseTests();

    private:
      void tests();

      Regression::CheckResults affirm;
  };
}
# 50 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/private_fragement_patch.inc" 1





       
# 51 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm" 2





namespace Regression
{





  static GroceryItemDatabaseTests run_groceryItemDatabase_tests;
# 72 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
  void GroceryItemDatabaseTests::tests()
  {
    GroceryItemDatabase & db = GroceryItemDatabase::instance();
    std::size_t expectedSize = 0;
    auto db_find = [&db]( const auto & key ) -> GroceryItem * { return db.find( GroceryItemDatabase::Key{key} ); };


    if ( std::filesystem::exists( "Grocery_UPC_Database-Full.dat" ) ) expectedSize = 10'837'828;
    else if( std::filesystem::exists( "Grocery_UPC_Database-Large.dat" ) ) expectedSize = 104'361;
    else if( std::filesystem::exists( "Grocery_UPC_Database-Medium.dat" ) ) expectedSize = 10'003;
    else if( std::filesystem::exists( "Grocery_UPC_Database-Small.dat" ) ) expectedSize = 230;
    else if( std::filesystem::exists( "Sample_GroceryItem_Database.dat" ) ) expectedSize = 15;

    affirm.is_equal( "Database construction - Expected size", expectedSize, db.size() );

    if( auto p = db_find( "00014100072331" ); p == nullptr )
    {
      affirm.is_not_equal( "Database query - search for an existing grocery item", nullptr, p );
    }
    else
    {
      GroceryItem control( "Pepperidge Farm \n          Classic Cookie Favorites",
                           "Pepperidge Farm",
                           "00014100072331",
                           14.43 );

      affirm.is_equal( "Database query - existing grocery item located", control, *p );


      p->brandName( "Modified \"Brand Name\"" );
      auto q = db_find( p->upcCode() );

      affirm.is_equal( "Database query - return pointer to grocery item in database 1", p, q );
      affirm.is_equal( "Database query - return pointer to grocery item in database 2", *p, *q );


      *p = control;
    }

    {
      auto groceryItem = db_find( "--------------" );
      affirm.is_equal( "Database query - search for a non-existent grocery item", nullptr, groceryItem );
    }

    {
# 125 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/GroceryItemDatabaseTests.cppm"
      struct Attributes
      {
        std::map<std::string, GroceryItem> testData;
      };



      if constexpr (sizeof(GroceryItemDatabase) != sizeof(Attributes))
      {
        affirm.is_equal( "Database Deep Interrogation:  Tests aborted, incorrect GroceryItemDatabase attributes", sizeof( Attributes ), sizeof( GroceryItemDatabase ) );
      }
      else
      {


        auto & DB_attributes = reinterpret_cast<Attributes &>( db );

        std::map<std::string, GroceryItem> originalData;
        originalData.swap( DB_attributes.testData );


        DB_attributes.testData.clear();
        auto groceryItem = db_find( "00014100072331" );
        affirm.is_equal( "Empty Database query - searching an empty database", nullptr, groceryItem );


        DB_attributes.testData = { { "001", { "", "", "001" } }, { "002", { "", "", "002" } }, { "003", { "", "", "003" } } };
        groceryItem = db_find( "003" );
        affirm.is_equal( "Database query - Searching for the last item", GroceryItem{ "", "", "003" }, *groceryItem );

        groceryItem = db_find( "001" );
        affirm.is_equal( "Database query - Searching for the first item", GroceryItem{ "", "", "001" }, *groceryItem );


        originalData.swap( DB_attributes.testData );
      }
    }
  }



  GroceryItemDatabaseTests::GroceryItemDatabaseTests()
  {

    affirm.name_width = 65;

    try
    {
      std::clog << "\n\n\nGroceryItem Database Regression Test:\n";
      tests();

      std::clog << "\n\nGroceryItem Database Regression Test " << affirm << "\n\n";
    }
    catch( const std::exception & ex )
    {
      std::clog << "FAILURE:  Regression test for \"class GroceryItemDatabase\" failed with an unhandled exception. \n\n\n"
                << ex.what() << std::endl;
    }
  }
}
