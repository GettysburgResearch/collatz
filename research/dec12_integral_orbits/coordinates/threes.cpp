// Binary windows on an ordinary shortcut orbit.
// c++ -std=c++17 -O3 -Wall -Wextra -Werror threes.cpp -o /tmp/threes
// /tmp/threes
// Every inequality is checked again after the potential is chosen.
// No assertion or random test is used.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>

namespace {
constexpr std::array<unsigned,10> depths{6,8,9,13,13,16,19,20,21,22};
using Table = std::vector<std::uint8_t>;

void require(bool ok) {
    if (!ok) throw std::runtime_error("a certificate check failed");
}

bool hit(unsigned x, unsigned a) {
    return (x & 1U) && ((x & (x >> 1) & (x >> 2)) >> a);
}

void verify(unsigned a, unsigned b, const Table& p) {
    const unsigned n = 1U << b;
    require(p.size() == n);
    // Cover both lifts of every residue and compute each successor exactly.
    for (unsigned x = 0; x < 2*n; ++x) {
        unsigned z = x % n, y = ((x % 2) ? (3*x+1)/2 : x/2) % n;
        bool h = false;
        if (x % 2)
            for (unsigned i = a; i+2 < b; ++i)
                if ((x >> i) % 8 == 7) h = true;
        require(h == hit(z,a) && p[z] <= 49);
        require(8*(x%2) + p[y] <= 5U + p[z] + 52U*h);
    }
}

void build(unsigned a) {
    const unsigned b = depths.at(a), n = 1U << b;
    Table p(n), next(n);
    std::vector<unsigned> allowed;
    for (unsigned x = 0; x < n; ++x)
        if (!hit(x,a)) allowed.push_back(x);
    unsigned t = 0;
    for (;;) {
        require(++t <= 128);
        bool changed = false;
        for (unsigned x : allowed) {
            unsigned y = (x%2 ? (3*x+1)/2 : x/2) % (n/2);
            int z = std::max(0, (x%2 ? 3 : -5) + std::max(p[y], p[y+n/2]));
            require(z <= 49);
            changed |= z != p[x];
            next[x] = static_cast<std::uint8_t>(z);
        }
        p.swap(next);
        if (!changed) break;
    }
    verify(a,b,p);
    std::cout << a << ' ' << b << ' ' << t << ' '
              << unsigned(*std::max_element(p.begin(),p.end())) << ' ' << 2*n << '\n';
}
} // namespace

int main() {
    std::cout << "A depth rounds max_p lifts\n";
    for (unsigned a = 0; a < depths.size(); ++a) build(a);
}
