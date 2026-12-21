// Adjacent rational starts and a small angular shift. C++17, GMP, LP64.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <gmpxx.h>

using Z = mpz_class;
struct End { Z value; long time; };

// One inverse denominator block. Form the additive numerator using low
// bits until 32 time bits have been spent. Only the last gap may overrun.
static End land(Z a, const std::vector<Z>& p, bool check) {
    Z baseline = a;
    const int n = static_cast<int>(p.size())-1;
    long t=0;
    for (int k=n; k>0;) {
        unsigned long low = a.get_ui(), c=0, i=0;
        do {
            --k;
            low += p[k].get_ui()<<i; // unsigned arithmetic modulo 2^64
            c = 3*c+(1UL<<i);
            i = low ? __builtin_ctzl(low) : 64;
        } while (k && i<32);
        // At most 32 terms, previous positions below 32. c < 3^32.
        mpz_addmul_ui(a.get_mpz_t(),p[k].get_mpz_t(),c);
        if (i==64) i=mpz_scan1(a.get_mpz_t(),0);
        t+=i;
        a>>=i;
    }
    if (check) {
        long plain=0;
        for (int k=n; k>0;) {
            baseline+=p[--k];
            long g=mpz_scan1(baseline.get_mpz_t(),0);
            baseline>>=g;
            plain+=g;
        }
        assert(plain==t && baseline==a);
    }
    return {a,t};
}

static Z nextOdd(Z a) {
    a=3*a+1;
    a>>=mpz_scan1(a.get_mpz_t(),0);
    return a;
}

static bool apart(Z a,Z b,int budget) {
    std::vector<Z> left;
    for(int i=0; i<=budget; ++i) {
        left.push_back(a);
        if(a==1) break;
        a=nextOdd(a);
    }
    std::sort(left.begin(),left.end());
    for(int i=0; i<=budget; ++i) {
        if(std::binary_search(left.begin(),left.end(),b)) return false;
        if(b==1) break;
        b=nextOdd(b);
    }
    return true;
}

struct Stats {
    long different=0, clocks=0, fail8=0, failn=0, low=0, ordered=0, opposite=0, small=0;
    long long absGap=0;
    void add(const End& a,const End& b,long shift,int n) {
        long gap=shift+a.time-b.time;
        if(a.value!=b.value) {
            ++different;
            if ((a.value==1 && b.value==3)||(a.value==3 && b.value==1)) ++low;
            if (apart(a.value,b.value,8)) ++fail8;
            if (apart(a.value,b.value,n)) ++failn;
        }
        if(gap || a.value!=b.value) {
            ++clocks;
            ordered+=gap>0; opposite+=gap<0;
            absGap+=std::abs(gap);
            small+=gap*gap<=n;
        }
    }
    void print(int n, long trials, long shift) const {
        std::cout<<n<<" "<<trials<<" "<<shift<<" "<<different<<" "<<low<<" "
                 <<fail8<<" "<<failn<<" "<<clocks<<" "<<ordered<<" "<<opposite
                 <<" "<<small<<" "<<absGap<<"\n";
    }
};

int main(int argc,char** argv) {
    static_assert(sizeof(unsigned long)==8,"Use LP64");
    if(argc!=5) return 2;
    int n=std::atoi(argv[1]), shift=std::atoi(argv[2]), trials=std::atoi(argv[3]);
    if(n<1 || n>32768 || shift<1 || shift>n || trials<1 || trials>100000000) return 2;
    std::vector<Z> p(n+1);
    p[0]=1;
    for(int i=1;i<=n;++i) p[i]=3*p[i-1];
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(std::strtoul(argv[4],nullptr,10));
    Stats rows,angles;
    for(int rep=0;rep<trials;++rep) {
        Z u;
        do { u=rng.get_z_range(p[n]); } while(mpz_divisible_ui_p(u.get_mpz_t(),3));
        Z v=(u<<shift)%p[n];
        if(mpz_even_p(u.get_mpz_t())) u+=p[n];
        if(mpz_even_p(v.get_mpz_t())) v+=p[n];
        Z l=rng.get_z_bits(2);
        Z a=u+2*l*p[n];
        bool check=rep<300;
        End start=land(u,p,check);
        End x=l==0?start:land(a,p,check), y=land(a+2*p[n],p,check);
        rows.add(x,y,0,n);
        angles.add(start,land(v,p,check),shift,n);
    }
    rows.print(n,trials,0); angles.print(n,trials,shift);
}
