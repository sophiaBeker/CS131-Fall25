# 0 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/.build/gcc//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
module;
# 11 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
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
# 64 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
namespace Regression
{



  inline std::ostream & operator<<( std::ostream & stream, const CheckResults & results )
  {
    return stream << std::format( "Summary: {} of {} ({:.5g}%) tests passed",
                                  results.testsPassed, results.testCount,
                                  results.testsPassed * 100.0 / results.testCount );
  }
# 84 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
  inline bool CheckResults::is_true( const std::string & nameOfTest, bool actual )
  {
    return is_equal( nameOfTest, true, actual );
  }
# 97 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_equal( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( ! equal(expected, actual) )
    {
      testResults << std::format( " *[FAILED] {:{}}: the expected value is not equal to the actual value, but should be\n"
                                  "    EXP: {{{}}}\n"
                                  "    ACT: {{{}}}\n",
                                  nameOfTest, name_width,
                                  expected, actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      testResults << std::format( "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) testResults << std::format( ": as expected, the expected and actual values are equal:  {{{}}}", actual );
      testResults << '\n';
    }

    return true;
  }
# 131 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_not_equal( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) )
    {
      testResults << std::format( " *[FAILED] {:{}}: the expected value is equal to the actual value, but shouldn't be:  {{{}}}\n",
                                  nameOfTest, name_width,
                                  actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      testResults << std::format( "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) testResults << std::format( ": as expected, the expected and actual values are not equal\n"
                                                                        "    EXP: {{{}\n"
                                                                        "    ACT: {{{}}}",
                                                                        expected, actual );
      testResults << '\n';
    }

    return true;
  }
# 166 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_less_than( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) || !(expected < actual) )
    {
      testResults << std::format( " *[FAILED] {:{}}: the expected value is not less than the actual value, but should be\n"
                                  "    EXP: {{{}}}\n"
                                  "    ACT: {{{}}}\n",
                                  nameOfTest, name_width,
                                  expected, actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      testResults << std::format( "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) testResults << std::format( ": as expected, the expected value is less than the actual value\n"
                                                                        "    EXP: {{{}}}\n"
                                                                        "    ACT: {{{}}}",
                                                                        expected, actual );
      testResults << '\n';
    }

    return true;
  }
# 203 "/home/sophia-beker/C++ Development Root/Homework 2 - Student Files/RegressionTests/CheckResults.cppm"
  template<typename T, typename U>
  inline bool CheckResults::is_greater_than( const std::string & nameOfTest, const T & expected, const U & actual )
  {
    ++testCount;

    if( equal(expected, actual) || !(actual < expected) )
    {
      testResults << std::format( " *[FAILED] {:{}}: the expected value is not greater than the actual value, but should be\n"
                                  "   EXP: {{{}}}\n"
                                  "   ACT: {{{}}}\n",
                                  nameOfTest, name_width,
                                  expected, actual );
      return false;
    }

    ++testsPassed;
    if( policy >= ReportingPolicy::BRIEF )
    {
      testResults << std::format( "  [PASSED] {:{}}", nameOfTest, name_width );
      if( policy > ReportingPolicy::BRIEF ) testResults << std::format( ": as expected, the expected value is greater than the actual value\n"
                                                                        "    EXP: {{{}}}\n"
                                                                        "    ACT: {{{}}}",
                                                                        expected, actual );
      testResults << '\n';
    }

    return true;
  }
}
