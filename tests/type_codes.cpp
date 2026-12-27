// Compares the type code a Fortran compiler puts in the descriptor
// with the one Fcpp expects for the matching C++ type.
#include <complex>
#include <cstddef>
#include <cstdint>
#include <iostream>

#include "Fcpp.h"

template<typename T>
static int check(const char *name, const CFI_cdesc_t *a) {
    const int expected = Fcpp::Fcpp_impl_::type<T>();
    if (a->type == expected) return 0;
    std::cerr << name << ": Fortran passed type " << int(a->type)
              << ", Fcpp expects " << expected << '\n';
    return 1;
}

#define CHECK(name, ...) \
    extern "C" int check_##name(CFI_cdesc_t *a) { return check<__VA_ARGS__>(#name, a); }

CHECK(float, float)
CHECK(double, double)
CHECK(float_complex, std::complex<float>)
CHECK(double_complex, std::complex<double>)
CHECK(int, int)
CHECK(long, long)
CHECK(long_long, long long)
CHECK(size_t, std::size_t)
CHECK(int8_t, std::int8_t)
CHECK(int16_t, std::int16_t)
CHECK(int32_t, std::int32_t)
CHECK(int64_t, std::int64_t)
