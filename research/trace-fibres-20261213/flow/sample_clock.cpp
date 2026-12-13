// Finite illustration, separate from the convergence proof.
// Requires GMP, gmpxx and a machine with 64-bit unsigned long.
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <utility>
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

int main() {
    powers[0] = 1;
    for (std::size_t i = 1; i < powers.size(); ++i) powers[i] = 3 * powers[i-1];
    gmp_randclass random(gmp_randinit_default);
    random.seed(20261213UL);
    std::cout << "depth shift draws same_clock same_clock_and_value limit\n";
    illustrate(random, 256, 5000);
    illustrate(random, 1024, 5000);
    illustrate(random, 4096, 3000);
    illustrate(random, 16384, 1500);
}
