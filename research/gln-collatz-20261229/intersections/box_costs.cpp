// Exact upper moments for Pressure.md. Build with a C++17 compiler and GMP.
// No floating-point values enter this certificate.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <gmpxx.h>
#include <vector>

using U64 = std::uint64_t;
static_assert(sizeof(unsigned long) == sizeof(U64), "requires 64-bit unsigned long");

struct Row {
    int r, s, ell, num, den, bits;
};
const Row rows[] = {
    {1,8,22,163,100,20}, {2,5,12,147,100,16},
    {3,3,10,135,100,16}, {4,3,8,121,100,16},
    {5,2,7,115,100,10}, {6,2,6,108,100,13},
};

mpz_class power(unsigned long a, int k) {
    mpz_class out;
    mpz_ui_pow_ui(out.get_mpz_t(), a, k);
    return out;
}

// Table rounded upwards to an integer with a common denominator 2^bits.
std::vector<U64> tilted(const Row &row, int width) {
    std::vector<U64> table;
    for (int j=0; j<=width; ++j) {
        mpz_class a = power(row.num,j) << row.bits;
        mpz_class b = power(row.den,j);
        mpz_class ceil = (a+b-1)/b;
        assert(ceil.fits_ulong_p());
        table.push_back(ceil.get_ui());
    }
    return table;
}

int parity_count(U64 x, int length) {
    int q=0;
    while (length-- > 0) {
        if (x & 1) {
            ++q;
            x=3*x+1;
        }
        x >>= 1;
    }
    return q;
}

// r=1. Kronecker substitution for the autocorrelation. 96-bit slots.
// We multiply A(z)=sum a_i z^i by its reversed polynomial and fold cyclically.
mpz_class autocorrelation(const Row &row) {
    const int m=1<<row.ell;
    auto t=tilted(row,row.ell);
    assert(power(t.back(),2)*m < power(2,96));
    std::vector<std::uint32_t> f(3*m), rev(3*m);
    for (int i=0; i<m; ++i) {
        U64 a=t[parity_count(i,row.ell)];
        f[3*i]=rev[3*(m-1-i)]=a;
        f[3*i+1]=rev[3*(m-1-i)+1]=a>>32;
    }
    auto read=[](mpz_class &z, const std::uint32_t *p, int n) {
        mpz_import(z.get_mpz_t(), n, -1, sizeof(*p), 0, 0, p);
    };
    mpz_class a,b,c,total,u,v,term;
    read(a,f.data(),3*m); read(b,rev.data(),3*m);
    std::vector<std::uint32_t>().swap(f);
    std::vector<std::uint32_t>().swap(rev);
    c=a*b;
    std::vector<std::uint32_t> coeff(3*(2*m-1));
    assert(mpz_sizeinbase(c.get_mpz_t(),2)<=32*coeff.size());
    mpz_export(coeff.data(), nullptr, -1, sizeof(coeff[0]), 0, 0, c.get_mpz_t());
    for (int h=0; h<m; ++h) {
        read(u,&coeff[3*(m-1+h)],3);
        if (h) {
            read(v,&coeff[3*(h-1)],3);
            u+=v;
        }
        mpz_pow_ui(term.get_mpz_t(),u.get_mpz_t(),row.s);
        total+=term;
    }
    return total;
}

// r>=2. Sort the absolute shifts. The inner sum is unchanged under
// permutations and sign reversals by translating the origin.
// Store partial sums of the vertex parity counts for the first d shifts.
struct Moment {
    Row row;
    int m;
    std::vector<U64> t;
    std::vector<std::vector<std::uint16_t>> levels;
    mpz_class total, term;
    U64 covered=0;
    Moment(const Row &r): row(r),m(1<<r.ell),
        t(tilted(row,row.ell<<row.r)),
        levels(row.r,std::vector<std::uint16_t>(2*m)) {
        assert((row.ell<<row.r)<65536);
        assert(t.back() <= UINT64_MAX/m);
        assert(row.ell*row.r<64);
        for (int i=0;i<m;++i)
            levels[0][i]=levels[0][i+m]=parity_count(i,row.ell);
    }
    void descend(int d,int lo,int equal,int multiplicity) {
        const auto* prev=levels[d].data();
        for (int h=lo;h<=m/2;++h) {
            const int run=(h==lo ? equal+1 : 1);
            assert(multiplicity%run==0);
            const int factor=multiplicity/run*(h && h!=m/2 ? 2 : 1);
            if (d+1==row.r) {
                U64 inner=0;
                for (int i=0;i<m;++i)
                    inner+=t[prev[i]+prev[i+h]];
                mpz_ui_pow_ui(term.get_mpz_t(),inner,row.s);
                mpz_addmul_ui(total.get_mpz_t(),term.get_mpz_t(),factor);
                covered+=factor;
            } else {
                auto* next=levels[d+1].data();
                for (int i=0;i<m;++i) next[i]=prev[i]+prev[i+h];
                std::copy(next,next+m,next+m);
                descend(d+1,h,run,factor);
            }
        }
    }
    mpz_class evaluate() {
        int f=1;
        for (int j=2;j<=row.r;++j) f*=j;
        descend(0,0,0,f);
        assert(covered==(U64(1)<<(row.ell*row.r)));
        return total;
    }
};

int main(int argc,char** argv) {
    for (const auto &row: rows) {
        if (argc>1 && row.r!=std::atoi(argv[1])) continue;
        const auto total=row.r==1 ? autocorrelation(row) : Moment(row).evaluate();
        const int shift=row.s*row.bits*(row.r==1?2:1);
        gmp_printf("%d %d %d %d %d %d %Zd\n",
           row.r,row.s,row.ell,row.num,row.den,shift,total.get_mpz_t());
        std::fflush(stdout);
    }
}
