# 0 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
module;
# 11 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
export module Regression.CheckResults;
import std;


export namespace Regression
{
  struct CheckResults
  {
    enum class ReportingPolicy{ FAILED_ONLY, BRIEF, ALL };
    CheckResults( std::ostream & stream = std::clog ) : testResults( stream )
    { testResults << std::unitbuf; }

                                     bool is_true ( const std::string & nameOfTest, bool actual );
    template<typename T, typename U> bool is_equal ( const std::string & nameOfTest, const T & expected, const U & actual );
    template<typename T, typename U> bool is_not_equal ( const std::string & nameOfTest, const T & expected, const U & actual );
    template<typename T, typename U> bool is_less_than ( const std::string & nameOfTest, const T & expected, const U & actual );
    template<typename T, typename U> bool is_less_than_or_equal_to ( const std::string & nameOfTest, const T & expected, const U & actual );
    template<typename T, typename U> bool is_greater_than ( const std::string & nameOfTest, const T & expected, const U & actual );
    template<typename T, typename U> bool is_greater_than_or_equal_to( const std::string & nameOfTest, const T & expected, const U & actual );

    template<typename T, typename U >
    constexpr bool equal( T const & lhs, U const & rhs) noexcept
    {
      if constexpr( std::is_floating_point_v<std::common_type_t<T, U>> ) return std::abs( lhs - rhs ) < EPSILON;
      else return lhs == rhs;
    }

    unsigned testCount = 0;
    unsigned testsPassed = 0;
    unsigned name_width = 55;
    double EPSILON = 1e-9;
    ReportingPolicy policy = ReportingPolicy::BRIEF;
    std::ostream & testResults;
  };

  std::ostream & operator<<( std::ostream & stream, const CheckResults & results );
}
# 64 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
namespace Regression
{



  inline std::ostream & operator<<( std::ostream & stream, const CheckResults & results )
  {
    return stream << std::format( "Summary: {} of {} ({:.5g}%) tests passed",
                                  results.testsPassed, results.testCount,
                                  results.testsPassed * 100.0 / results.testCount );
  }
# 84 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
  inline bool CheckResults::is_true( const std::string & nameOfTest, bool actual )
  {
    return is_equal( nameOfTest, true, actual );
  }
# 97 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_equal( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( ! equal(expected, actual) )
    {
      std::print( testResults, " *[FAILED] {:{}}: the expected value is not equal to the actual value, but should be\n", nameOfTest, name_width );
      if constexpr( std::is_pointer<T>{} || std::is_pointer<U>{} ) std::print( testResults, "    EXP: {{{:014p}}}\n"
                                                                                              "    ACT: {{{:014p}}}\n",
                                                                                              static_cast<void*>(expected), static_cast<void*>(actual) );
      else std::print( testResults, "    EXP: {{{}}}\n"
                                                                                              "    ACT: {{{}}}\n",
                                                                                              expected, actual );
      return false;
    }

    ++testsPassed;

    if( policy >= ReportingPolicy::BRIEF )
    {
      std::print( testResults, "  [PASSED] {:{}}", nameOfTest, name_width );

      if( policy > ReportingPolicy::BRIEF )
      {
        if constexpr( std::is_pointer<T>{} || std::is_pointer<U>{} ) std::print( testResults, ": as expected, the expected and actual values are equal:  {{{:014p}}}", static_cast<void*>(actual) );
        else std::print( testResults, ": as expected, the expected and actual values are equal:  {{{}}}", actual );
     }
      std::println( testResults );
    }

    return true;
  }
# 139 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_not_equal( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) )
    {
      std::print( testResults, " *[FAILED] {:{}}: the expected value is equal to the actual value, but shouldn't be:  ", nameOfTest, name_width );
      if constexpr( std::is_pointer<T>{} || std::is_pointer<U>{} ) std::print( testResults, "{{{:014p}}}\n", static_cast<void*>(actual) );
      else std::print( testResults, "{{{}}}\n", actual );

      return false;
    }

    ++testsPassed;

    if( policy >= ReportingPolicy::BRIEF )
    {
      std::print( testResults, "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF )
      {
        std::print( testResults, ": as expected, the expected and actual values are not equal\n" );
        if constexpr( std::is_pointer<T>{} || std::is_pointer<U>{} ) std::print( testResults, "    EXP: {{{:014p}\n"
                                                                                               "    ACT: {{{:014p}}}",
                                                                                               static_cast<void*>(expected), static_cast<void*>(actual) );

        else std::print( testResults, "    EXP: {{{}\n"
                                                                                               "    ACT: {{{}}}",
                                                                                               expected, actual );
      }
      std::println( testResults );
    }

    return true;
  }
# 183 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_less_than( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) || !(expected < actual) )
    {
      std::print( testResults, " *[FAILED] {:{}}: the expected value is not less than the actual value, but should be\n"
                                 "    EXP: {{{}}}\n"
                                 "    ACT: {{{}}}\n",
                                 nameOfTest, name_width,
                                 expected, actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      std::print( testResults, "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) std::print( testResults, ": as expected, the expected value is less than the actual value\n"
                                                                     "    EXP: {{{}}}\n"
                                                                     "    ACT: {{{}}}",
                                                                     expected, actual );
      std::println( testResults );
    }

    return true;
  }
# 220 "/home/sophia-beker/C++ Development Root/Homework 4 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_greater_than( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) || !(actual < expected) )
    {
      std::print( testResults, " *[FAILED] {:{}}: the expected value is not greater than the actual value, but should be\n"
                               "   EXP: {{{}}}\n"
                               "   ACT: {{{}}}\n",
                               nameOfTest, name_width,
                               expected, actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      std::print( testResults, "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) std::print( testResults, ": as expected, the expected value is greater than the actual value\n"
                                                                     "    EXP: {{{}}}\n"
                                                                     "    ACT: {{{}}}",
                                                                     expected, actual );
      std::println( testResults );
    }

    return true;
  }
}
