add_executable(
  cdesc_test
  cdesc_test.cc
  cdesc_alltwo.f90
)

# FIXME: currently gcc/gfortran only
target_link_libraries(
  cdesc_test
  Fcpp
  GTest::gtest_main
  gfortran
)

include(GoogleTest)
gtest_discover_tests(cdesc_test)

add_executable(iota_test iota_test.f90 iota.cpp)
target_link_libraries(iota_test Fcpp)

add_executable(type_codes_test type_codes_test.f90 type_codes.cpp)
target_link_libraries(type_codes_test Fcpp)
add_test(NAME type_codes_test COMMAND type_codes_test)

add_executable(cdesc_ptr_span cdesc_ptr_span.cpp)
target_link_libraries(cdesc_ptr_span Fcpp gfortran)
add_test(NAME cdesc_ptr_span COMMAND cdesc_ptr_span)
