# 0 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cppm"
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cppm"
module;
# 11 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cppm"
export module GroceryList;
import std;
import GroceryItem;


export
{
  class GroceryList
  {
    friend std::ostream & operator<<( std::ostream & stream, GroceryList const & groceryList );
    friend std::istream & operator>>( std::istream & stream, GroceryList & groceryList );
    friend struct std::formatter<GroceryList>;

    public:

      enum class Position {TOP, BOTTOM};

      struct GroceryList_Ex : std::logic_error
      {
        GroceryList_Ex( const std::string_view message, std::source_location location = std::source_location::current() );
       ~GroceryList_Ex() override = 0;
      };
      struct InvalidInternalState_Ex : GroceryList_Ex { using GroceryList_Ex::GroceryList_Ex; };
      struct CapacityExceeded_Ex : GroceryList_Ex { using GroceryList_Ex::GroceryList_Ex; };
      struct InvalidOffset_Ex : GroceryList_Ex { using GroceryList_Ex::GroceryList_Ex; };







      GroceryList() = default;
      GroceryList( std::initializer_list<GroceryItem> const & initList );



      std::size_t size() const;



      std::size_t find( const GroceryItem & groceryItem ) const;



      void insert ( GroceryItem const & groceryItem, Position position = Position::TOP );
      void insert ( GroceryItem const & groceryItem, std::size_t offsetFromTop );

      void remove ( GroceryItem const & groceryItem );
      void remove ( std::size_t offsetFromTop );

      void moveToTop( GroceryItem const & groceryItem );

      GroceryList & operator+=( std::initializer_list<GroceryItem> const & rhs );
      GroceryList & operator+=( GroceryList const & rhs );



      std::weak_ordering operator<=>( GroceryList const & rhs ) const;
      bool operator== ( GroceryList const & rhs ) const;


    private:

      std::array <GroceryItem, 11> _gList_array;
      std::vector <GroceryItem > _gList_vector;
      std::list <GroceryItem > _gList_dll;
      std::forward_list<GroceryItem > _gList_sll;

      std::size_t _gList_array_size = 0;



      bool containersAreConsistant() const;
      std::size_t gList_sll_size () const;
  };


  std::ostream & operator<<( std::ostream & stream, GroceryList const & groceryList );
  std::istream & operator>>( std::istream & stream, GroceryList & groceryList );
}
# 103 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cppm"
template<>
struct std::formatter<GroceryList> : std::formatter<std::string>
{
  auto format( const GroceryList & groceryList, auto & ctx ) const
  {



    std::string str;
    std::size_t index = 0;
    for(const auto & item : groceryList._gList_vector) {
      str += std::format("\n{:5}: {}", index++, item);
    }
    return std::formatter<std::string>::format(str,ctx);

  }
};
