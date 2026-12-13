// Finite illustration, separate from the convergence proof.
// Requires GMP, gmpxx and a machine with 64-bit unsigned long.
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <utility>
#include <string>
#include <gmpxx.h>

using Word = unsigned long;
static_assert(std::numeric_limits<Word>::digits == 64);
using Clock = std::pair<unsigned, mpz_class>;
std::array<Word, 33> powers{};

Word odd_inverse(Word p) {
    Word a = 1;
    for (int j = 0; j < 6; ++j) a *= 2 - p * a;
    return a;
}

Clock follow(unsigned d, mpz_class a, mpz_class p, bool grouped) {
    unsigned t = 0;
    Word inverse = odd_inverse(p.get_ui());
    while (grouped && d > 32) {
        // Read 32 shortcut bits from the low binary residue of a/p.
        // For the affine map (3^q x+c)/2^32, c <= 3^32 - 2^32.
        Word low = a.get_ui() * inverse;
        Word c = 0;
        unsigned q = 0;
        for (unsigned bit = 0; bit < 32; ++bit) {
            if (low & 1UL) {
                low = 3 * low + 1;
                c = 3 * c + (1UL << bit);
                ++q;
            }
            low >>= 1;
        }
        t += 32;
        d -= q;
        mpz_divexact_ui(p.get_mpz_t(), p.get_mpz_t(), powers[q]);
        inverse *= powers[q];
        mpz_addmul_ui(a.get_mpz_t(), p.get_mpz_t(), c);
        if (!mpz_divisible_2exp_p(a.get_mpz_t(), 32))
            throw std::runtime_error("nonintegral grouped step");
        a >>= 32;
    }
    // Complete the last odd-to-odd gap if the preceding group ended even.
    for (;;) {
        unsigned h = static_cast<unsigned>(mpz_scan1(a.get_mpz_t(), 0));
        a >>= h;
        t += h;
        if (!d) return {t, a};
        --d;
        p /= 3;
        a += p;
    }
}

void illustrate(gmp_randclass &random, unsigned d, unsigned trials) {
    const unsigned shift = static_cast<unsigned>(std::sqrt(d));
    mpz_class p;
    mpz_ui_pow_ui(p.get_mpz_t(), 3, d);
    unsigned clocks = 0, both = 0;
    for (unsigned i = 0; i < trials; ++i) {
        mpz_class u;
        do { u = random.get_z_range(p); } while (mpz_divisible_ui_p(u.get_mpz_t(), 3));
        auto observed = [&](unsigned j) {
            mpz_class a = (u << j) % p;
            if (mpz_even_p(a.get_mpz_t())) a += p;
            Clock out = follow(d, a, p, true);
            if (i < 8 && follow(d, a, p, false) != out)
                throw std::runtime_error("grouped and scalar clocks disagree");
            return out;
        };
        auto left = observed(0);
        auto right = observed(shift);
        if (right.first == left.first + shift) {
            ++clocks;
            both += left.second == right.second;
        }
    }
    std::cout << d << ' ' << shift << ' ' << trials << ' ' << clocks << ' '
              << both << ' ' << std::erfc(shift / std::sqrt(8.0 * d)) << '\n';
}

// Uniform depth in [D,2D), common trit unit u, compare u+3 and 2u.
// Both arms remain units. Test centered products of the clocks,
// covariance of the indicator of landing on 1, and exact agreement.
struct Stats {
    double wt = 0, left_time = 0, right_time = 0;
    double yi = 0, yj = 0, one = 0, same = 0;
    void add(const Clock& x, const Clock& y, unsigned n) {
        double a = (2.0*n - x.first) / std::sqrt(2.0*n);
        double b = (2.0*n - y.first) / std::sqrt(2.0*n);
        left_time += a;
        right_time += b;
        wt += a*b;
        yi += x.second == 1;
        yj += y.second == 1;
        one += x.second == 1 && y.second == 1;
        same += x.second == y.second;
    }
    void report(unsigned d, const char *op, double k) const {
        std::cout << d << ' ' << op << ' ' << k << ' ' << wt/k-left_time*right_time/k/k
                  << ' ' << yi/k << ' ' << yj/k << ' ' << one/k-yi*yj/k/k
                  << ' ' << same/k << std::endl;
    }
};

void neighbors(gmp_randclass &random, unsigned d, unsigned trials) {
    Stats add, mul;
    for (unsigned i = 0; i < trials; ++i) {
        unsigned n = d + mpz_class(random.get_z_range(mpz_class(d))).get_ui();
        mpz_class p, u;
        mpz_ui_pow_ui(p.get_mpz_t(), 3, n);
        do { u = random.get_z_range(p); } while (mpz_divisible_ui_p(u.get_mpz_t(), 3));
        auto observed = [&](mpz_class a) {
            a %= p;
            if (mpz_even_p(a.get_mpz_t())) a += p;
            Clock out = follow(n, a, p, true);
            if (i < 16 && follow(n, a, p, false) != out)
                throw std::runtime_error("grouped and scalar clocks disagree");
            return out;
        };
        auto x = observed(u);
        add.add(x, observed(u+3), n);
        mul.add(x, observed(2*u), n);
    }
    add.report(d, "+3", trials);
    mul.report(d, "*2", trials);
}

int main(int argc, char **argv) {
    powers[0] = 1;
    for (std::size_t i = 1; i < powers.size(); ++i) powers[i] = 3 * powers[i-1];
    gmp_randclass random(gmp_randinit_default);
    random.seed(20261213UL);
    if (argc == 2 && std::string(argv[1]) == "--neighbors") {
        std::cout << "D op draws cov_clock left_one right_one cov_one same_value\n";
        neighbors(random, 64, 50000);
        neighbors(random, 256, 40000);
        neighbors(random, 1024, 20000);
        neighbors(random, 4096, 8000);
        neighbors(random, 16384, 2500);
        return 0;
    }
    if (argc != 1) return 2;
    std::cout << "depth shift draws same_clock same_clock_and_value limit\n";
    illustrate(random, 256, 5000);
    illustrate(random, 1024, 5000);
    illustrate(random, 4096, 3000);
    illustrate(random, 16384, 1500);
}
