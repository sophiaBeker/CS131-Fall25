# 0 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
module;
# 13 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
module GroceryList;
import std;
import GroceryItem;
import CSUF.CPSC131.exceptionString;
# 27 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
GroceryList::GroceryList( const std::initializer_list<GroceryItem> & initList )
{
  for( auto && groceryItem : initList ) insert( groceryItem, Position::BOTTOM );


  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
}




GroceryList::GroceryList_Ex::GroceryList_Ex( const std::string_view message, std::source_location location )
  : std::logic_error{ CSUF::CPSC131::exceptionString( message, std::move(location), 3 ) }
{}




GroceryList::GroceryList_Ex::~GroceryList_Ex() = default;
# 64 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
std::size_t GroceryList::size() const
{

  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );




  return _gList_dll.size();

}
# 93 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
std::size_t GroceryList::find( const GroceryItem & groceryItem ) const
{

  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );






  for(std::size_t offset = 0; offset < _gList_vector.size(); ++offset) {
    if(_gList_vector[offset] == groceryItem) {
      return offset;
    }
  }
  return _gList_dll.size();



}
# 131 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
void GroceryList::insert( const GroceryItem & groceryItem, Position position )
{

  if ( position == Position::TOP ) insert( groceryItem, 0 );
  else if( position == Position::BOTTOM ) insert( groceryItem, size() );
  else throw std::logic_error{ CSUF::CPSC131::exceptionString("Unexpected insertion position",
                                                                                                  std::source_location::current() ) };

}




void GroceryList::insert( const GroceryItem & groceryItem, std::size_t offsetFromTop )
{



  if( offsetFromTop > size() ) throw InvalidOffset_Ex( std::format( "Insertion position beyond end of current list size\n  position:     {:>2}\n  current size: {:>2}", offsetFromTop, size() ) );
# 159 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
  if(find(groceryItem) != size()) {
    return;
  }
# 171 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
  {
# 187 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    if(_gList_array_size >= _gList_array.size()) {
      throw CapacityExceeded_Ex("Array capacity exceeded", std::source_location::current());
    }

    if(_gList_array_size != offsetFromTop) {
      for(auto i = _gList_array_size; i != offsetFromTop; --i) {
        _gList_array[i] = std::move(_gList_array[i - 1]);
      }
# 210 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    }

    _gList_array[offsetFromTop] = groceryItem;
    ++_gList_array_size;

  }




  {
# 230 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    _gList_vector.insert(std::next(_gList_vector.begin(), offsetFromTop), groceryItem);

  }




  {





    _gList_dll.insert(std::next(_gList_dll.begin(), offsetFromTop), groceryItem);

  }




  {






    _gList_sll.insert_after(std::next(_gList_sll.before_begin(), offsetFromTop), groceryItem);

  }



  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
}




void GroceryList::remove( const GroceryItem & groceryItem )
{

  remove( find( groceryItem ) );
}




void GroceryList::remove( std::size_t offsetFromTop )
{





  if( offsetFromTop >= size() ) return;


  {
# 298 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    for(auto i = offsetFromTop + 1; i < _gList_array_size; ++i) {
      _gList_array[i - 1] = std::move(_gList_array[i]);
    }
# 316 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    --_gList_array_size;
    _gList_array[_gList_array_size] = {};

  }




  {
# 334 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
    _gList_vector.erase(std::next(_gList_vector.begin(), offsetFromTop));

  }




  {





    _gList_dll.erase(std::next(_gList_dll.begin(), offsetFromTop));

  }




  {






    _gList_sll.erase_after(std::next(_gList_sll.before_begin(), offsetFromTop));

  }



  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
}




void GroceryList::moveToTop( const GroceryItem & groceryItem )
{



  if(find(groceryItem) != size()) {
    remove(find(groceryItem));
    insert(groceryItem, Position::TOP);
  }

}




GroceryList & GroceryList::operator+=( const std::initializer_list<GroceryItem> & rhs )
{





  for(const auto & it : rhs) {
    insert(it, Position::BOTTOM);
  }



  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
  return *this;
}




GroceryList & GroceryList::operator+=( const GroceryList & rhs )
{






  for(const auto & it : rhs._gList_dll) {
    insert(it, Position::BOTTOM);
  }



  if( !containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
  return *this;
}
# 443 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
std::weak_ordering GroceryList::operator<=>( GroceryList const & rhs ) const
{
  if( !containersAreConsistant() || !rhs.containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
# 456 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
  std::size_t common = std::min(size(), rhs.size());
  for(std::size_t i = 0; i < common; ++i) {
    auto cmp = _gList_vector[i] <=> rhs._gList_vector[i];
    if(cmp != 0) {
      return cmp;
    }
  }
  return size() <=> rhs.size();

}




bool GroceryList::operator==( GroceryList const & rhs ) const
{
  if( !containersAreConsistant() || !rhs.containersAreConsistant() ) throw InvalidInternalState_Ex( "Container consistency error" );
# 482 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
  if(size() != rhs.size()) {
    return false;
  }
  for(std::size_t i = 0; i < size(); ++i) {
    if(_gList_vector[i] != rhs._gList_vector[i]) {
      return false;
    }
  }
  return true;

}
# 511 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
bool GroceryList::containersAreConsistant() const
{

  if( _gList_array_size != _gList_vector.size()
      || _gList_array_size != _gList_dll.size()
      || _gList_array_size != gList_sll_size() ) return false;


  auto current_array_position = _gList_array .cbegin();
  auto current_vector_position = _gList_vector.cbegin();
  auto current_dll_position = _gList_dll .cbegin();
  auto current_sll_position = _gList_sll .cbegin();

  auto end = _gList_vector.cend();
  while( current_vector_position != end )
  {
    if( *current_array_position != *current_vector_position
        || *current_array_position != *current_dll_position
        || *current_array_position != *current_sll_position ) return false;


    ++current_array_position;
    ++current_vector_position;
    ++current_dll_position;
    ++current_sll_position;
  }

  return true;
}




std::size_t GroceryList::gList_sll_size() const
{




  return std::distance(_gList_sll.begin(), _gList_sll.end());

}
# 571 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/GroceryList.cpp"
std::ostream & operator<<( std::ostream & stream, const GroceryList & groceryList )
{
  if( !groceryList.containersAreConsistant() ) throw GroceryList::InvalidInternalState_Ex( "Container consistency error" );

  return stream << std::format( "{}", groceryList );
}




std::istream & operator>>( std::istream & stream, GroceryList & groceryList )
{
  if( !groceryList.containersAreConsistant() ) throw GroceryList::InvalidInternalState_Ex( "Container consistency error" );




  GroceryItem myItem;
  while(stream >> myItem) {
    groceryList.insert(myItem, GroceryList::Position::BOTTOM);
  }


  return stream;
}
