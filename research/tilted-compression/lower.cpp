// Exact finite inequalities for Local.md. Compile with C++17.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using Z = std::int64_t;
constexpr Z den = 10000000, a = 10139594, b = 3306411;
constexpr Z cap = 100000000000;
constexpr int L = 1024, n = 192*L;

// Upper bound for (x / den)^50, times one billion.
constexpr Z power_upper(Z x) {
    Z y = 1000000000;
    for (int j = 0; j < 50; ++j) {
        y = (x*y + den-1) / den;
    }
    return y;
}
static_assert(power_upper(a) < 2000000000);
static_assert(3*power_upper(3*b) < 2000000000);
static_assert((a+b)*cap < 2000000000000000000LL);

int main() {
    std::vector<Z> g(2*n);
    std::fill_n(g.begin(), n, cap);
    auto rhs = [&](int j) {
        return a*g[j] + (j < L ? Z(0) : b*g[(j-L)/3]);
    };
    // Produce an integer candidate by decreasing the violated entries.
    for (int round = 0; round < 1200; ++round) {
        bool stable = true;
        for (int j = 2*n-1; j >= 0; --j) {
            Z upper = rhs(j)/den;
            if (g[j/2] > upper) {
                g[j/2] = upper;
                stable = false;
            }
        }
        if (stable) break;
    }
    // Check the resulting table separately, without any convergence assumption.
    for (int j = 0; j < 2*n; ++j) {
        if (g[j] < 0 || g[j] > cap || (j >= n && g[j] != 0)) return 1;
        if (den*g[j/2] > rhs(j)) return 2;
    }
    Z low = *std::min_element(g.begin(), g.begin()+L);
    if (low < cap/2) return 3;
    std::cout << 2*n << " half-cells, minimum on [0,1) = "
              << low << "/" << cap << "\n";
}
