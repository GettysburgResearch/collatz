// Collatz rank-profile calibration. Build with -O3 -std=c++17 -lgmpxx -lgmp.
// Grid convention follows PR 239, angle/sample.cpp. Exact integer paths.
// The fixed mark, early deadline and full deadline share each sampled pair.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <gmpxx.h>

using Integer = mpz_class;
using Marks = std::array<int, 3>;

static Integer draw(gmp_randclass &rng, const Integer &m) {
    Integer x;
    do { x = rng.get_z_range(m); } while (mpz_divisible_ui_p(x.get_mpz_t(), 3));
    return x;
}

static Marks observe(Integer x, const std::vector<Integer> &p, int n) {
    if (mpz_even_p(x.get_mpz_t())) x += p[n];
    for (int j=n-1; j>=0; --j) {
        x += p[j];
        x >>= mpz_scan1(x.get_mpz_t(), 0);
    }
    int t = 0;
    while (t<n && x!=1) {
        if (mpz_odd_p(x.get_mpz_t())) x = x*3+1;
        x >>= 1;
        ++t;
    }
    // Landing equals 1, misses by 8, misses by n.
    return {t==0, t>8, x!=1};
}

int main(int argc, char **argv) {
    if (argc!=4) return 2;
    int trials=std::atoi(argv[1]), n=std::atoi(argv[2]);
    if (trials<1 || trials>100000000 || n<16 || n>32768 || n%8) return 2;
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(std::strtoul(argv[3],nullptr,10));
    std::vector<Integer> p(n+1);
    p[0]=1;
    for (int j=1;j<=n;++j) p[j]=3*p[j-1];
    std::array<int,4> depths = {n/8,n/4,n/2,3*n/4};
    Marks count{};
    std::array<Marks,4> mismatches{};
    for (int step=0;step<trials;++step) {
        Integer u=draw(rng,p[n]);
        Marks a=observe(u,p,n);
        for (int i=0;i<3;++i) count[i]+=a[i];
        for (int j=0;j<4;++j) {
            int b=depths[j];
            Integer lift=rng.get_z_range(p[n-b]);
            Marks c=observe((u%p[b])+p[b]*lift,p,n);
            for (int i=0;i<3;++i) mismatches[j][i]+=a[i]!=c[i];
        }
    }
    for (int i=0;i<3;++i) {
        std::cout<<n<<" "<<trials<<" "<<i<<" "<<count[i];
        for (int j=0;j<4;++j) std::cout<<" "<<mismatches[j][i];
        std::cout<<std::endl;
    }
}
