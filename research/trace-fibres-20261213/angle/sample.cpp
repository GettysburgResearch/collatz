// Larger depths for LAW. All arithmetic on trajectories is exact.
// g++ -O3 -std=c++17 sample.cpp -lgmpxx -lgmp -o /tmp/sample
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <gmpxx.h>
#include <vector>

using Z = mpz_class;
using RNG = gmp_randclass;

static Z unit(RNG &rng, const Z &q) {
    Z a;
    do { a = rng.get_z_range(q); } while (mpz_divisible_ui_p(a.get_mpz_t(), 3));
    return a;
}

static int one(Z a, int n, const std::vector<Z>& p) {
    if (mpz_even_p(a.get_mpz_t())) a += p[n];
    for (int k=n; k>0; --k) {
        a += p[k-1];
        a >>= mpz_scan1(a.get_mpz_t(), 0);
    }
    return a == 1;
}

int main(int argc, char **argv) {
    const int trials = argc > 1 ? std::atoi(argv[1]) : 10000;
    const int max_n = argc > 2 ? std::atoi(argv[2]) : 1024;
    if (trials <= 0 || max_n < 16 || max_n > 32768) return 2;
    std::vector<Z> p(max_n+1);
    p[0] = 1;
    for (int i=1; i<=max_n; ++i) p[i] = p[i-1]*3;
    RNG rng(gmp_randinit_mt);
    rng.seed(239);
    std::printf("n trials hits joint-angular joint-trit mean_r/n corr erfc\n");
    for (int n=16; n<=max_n; n*=4) {
        const int j = static_cast<int>(std::sqrt(n));
        long long hits=0, both=0, high=0;
        for (int i=0; i<trials; ++i) {
            Z a = unit(rng, p[n]);
            if (!one(a, n, p)) continue;
            ++hits;
            both += one((a << j) % p[n], n, p);
            // r uniform in 0,...,n-1. The second draw shares the low r trits.
            const int r = static_cast<int>(mpz_class(rng.get_z_range(n)).get_ui());
            Z b = unit(rng, p[n]);
            if (r > 0) b += a % p[r] - b % p[r];
            high += one(b, n, p);
        }
        const double pr = static_cast<double>(hits)/trials;
        const auto corr = [&](long long joint) {
            return (static_cast<double>(joint)/trials - pr*pr)/(pr*(1-pr));
        };
        std::printf("%d %d %lld %lld %lld %.6f %.6f %.6f\n", n, trials, hits, both, high,
                    1-corr(high), corr(both), std::erfc(1/std::sqrt(8.)));
        std::fflush(stdout);
    }
}
