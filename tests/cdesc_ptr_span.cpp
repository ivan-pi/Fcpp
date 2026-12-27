// Conversions from cdesc_ptr to std::span. <span> has to come before Fcpp.h,
// which only enables them when __cpp_lib_span is already defined.
#include <span>

#include <iostream>

#include "Fcpp.h"

int main() {
    double a[6] = {1, 2, 3, 4, 5, 6};

    Fcpp::cdesc<double,1> v(a, 6);
    std::span<double> s = Fcpp::cdesc_ptr<double,1>(v);

    Fcpp::cdesc<double,2> m(a, 2, 3);
    std::span<double> f = Fcpp::cdesc_ptr<double,2>(m).flatten();

    const bool ok = s.data() == a && s.size() == 6
                 && f.data() == a && f.size() == 6;
    std::cout << (ok ? "OK" : "FAILED") << '\n';
    return ok ? 0 : 1;
}
