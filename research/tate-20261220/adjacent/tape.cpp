// Independent binary-tape calibration of the coefficient H(0,3).
// Uses the gap chart only. Run with LP64 GMP and assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <gmpxx.h>
using Z=mpz_class;
using Count=std::uint64_t;
static constexpr std::array<int,8> cuts={8,32,128,512,2048,8192,32768,131072};

struct PairChart {
    Z v=3, p=1; // The ordered states have the form X, p*X+v with p=3^h.
    int h=0;
    bool swapped=false;
    bool together() const { return h==0 && v==0; }
    bool split() const { return h==0 && mpz_odd_p(v.get_mpz_t()); }
    void step(bool a) {
        bool b=a^bool(mpz_odd_p(v.get_mpz_t()));
        if(!h && a && !b) {
            v=1-3*v;
            p=3;
            h=1;
            swapped=!swapped;
        } else {
            if(a && !b) { --h; mpz_divexact_ui(p.get_mpz_t(),p.get_mpz_t(),3); }
            if(b && !a) { ++h; p*=3; }
            if(b) v=3*v+1;
            if(a) v-=p;
        }
        assert(mpz_even_p(v.get_mpz_t()));
        v>>=1;
    }
};

// Check the chart against two ordinary shortcut paths for every short input.
static void exact() {
    for(int m=1;m<=16;++m) {
        Count gaps=0, splits=0;
        for(int i=0;i<(1<<m);++i) {
            long x=i, y=i+3;
            int g=0;
            PairChart c;
            for(int j=0;j<m;++j) {
                splits+=c.split();
                c.step((c.swapped?y:x)&1L);
                g+=(y&1L)-(x&1L);
                x=(x&1L)?(3*x+1)/2:x/2;
                y=(y&1L)?(3*y+1)/2:y/2;
                assert((c.swapped?-g:g)==c.h);
                assert((c.swapped?x:y)==c.p*(c.swapped?y:x)+c.v);
            }
            gaps+=std::abs(g);
        }
        assert(gaps==splits);
        if(m==16) std::cout<<"exact "<<m<<" "<<gaps<<" "<<(1<<m)<<"\n";
    }
}

struct Stats {
    Count total=0, squares=0, gap=0, alive=0;
    void add(Count k,const PairChart& c) {
        total+=k; squares+=k*k; gap+=c.h; alive+=!c.together();
    }
    void print(int t,long n) const {
        double avg=double(total)/n;
        double se=std::sqrt(std::max(0.,double(squares)/n-avg*avg)/(n-1));
        std::cout<<t<<" "<<n<<" "<<total<<" "<<squares<<" "<<gap<<" "<<alive
                 <<" "<<avg<<" "<<se<<"\n";
    }
};

int main(int argc, char** argv) {
    static_assert(sizeof(long)==8,"Use LP64");
    if(argc!=3) return 2;
    const long trials=std::atol(argv[1]);
    if(trials<2 || trials>100000000) return 2;
    std::mt19937_64 rng(std::strtoull(argv[2],nullptr,10));
    exact();
    std::array<Stats,cuts.size()> rows{};
    for(long rep=0;rep<trials;++rep) {
        PairChart cur;
        int t=0;
        Count k=0;
        for(unsigned i=0;i<cuts.size();++i) {
            while(t<cuts[i] && !cur.together()) {
                k+=cur.split();
                cur.step(rng()&1U);
                ++t;
            }
            rows[i].add(k,cur);
        }
    }
    for(unsigned i=0;i<cuts.size();++i) rows[i].print(cuts[i],trials);
}
