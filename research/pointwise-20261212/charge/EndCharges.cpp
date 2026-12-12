// Scalar upper sums from the odd starts below 2^26 to first arrival at 1.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error This checker requires assertions
#endif

using U = std::uint64_t;
constexpr U S=U(1)<<40, N=U(1)<<26;

U ceilDiv(U a, U b) { return a/b + (a%b!=0); }

// Upper cost for log((a+1)/(a-1)) in units of 1/S, a at least 6.
U logCost(U a){
    assert(a>=6);
    return ceilDiv(2*S,a) + (a>=(1U<<20) ? 1 : ceilDiv(2*S,3*a*(a*a-1)));
}

struct Sum {
    U rho=0,R=0,pi=0;
    void add(Sum b){
        rho+=b.rho; R+=b.R; pi+=b.pi;
        assert(rho<=2*S && R<=2*S && pi<=2*S);
    }
    void update(Sum b){
        rho=std::max(rho,b.rho);R=std::max(R,b.R);pi=std::max(pi,b.pi);
    }
    void print(){std::cout<<rho<<" "<<R<<" "<<pi<<"\n";}
};

int main(){
    std::vector<Sum> sums(N/2);
    Sum all,unit;
    for(U n=3;n<N;n+=2){
        U x=n;
        Sum r;
        unsigned left=2456;
        do {
            assert(x<(U(1)<<61));
            r.add({logCost(6*x+1),ceilDiv(S,x),logCost(2*x)});
            x=3*x+1;
            assert(left>0);
            --left;
            x>>=__builtin_ctzll(x);
        }while(x>=n);
        r.add(sums[x/2]);
        sums[n/2]=r;
        all.update(r);
        if(n%3)unit.update(r);
    }
    std::cout<<N<<" "<<S<<"\n";
    all.print();
    unit.print();
}
