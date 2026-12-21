// Exact finite mass enclosures and 2 mod 3 tests. GCC/Clang, C++17.
// No assumption about termination beyond the chosen horizon.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>

using U = std::uint64_t;
using W = __uint128_t;
constexpr U unit = U(1) << 60;
constexpr W square = W(unit)*unit;

static U weight(U n) {
    W den = W(n)*n*n;
    U a = U(double(unit)/(double(n)*std::sqrt(double(n))));
    // Use the floating estimate only as a starting point. Division first
    // so neither side of the final integer comparison can overflow.
    W z = square/den;
    while (W(a+1)*(a+1) <= z) ++a;
    while (W(a)*a > z) --a;
    return a;
}

static W step(W x) {
    if ((x&1)==0) return x>>1;
    if (x > (~W(0)-1)/3) throw "trajectory overflow";
    return (3*x+1)>>1;
}

int main(int argc,char **argv) {
    if (argc!=3) { std::cerr<<"give an even bit length and a horizon\n"; return 1; }
    int k=std::stoi(argv[1]), horizon=std::stoi(argv[2]);
    if (k<4 || k>30 || k%2 || horizon<1 || horizon>65000) return 1;
    U M=U(1)<<k, tail=2*(unit>>(k/2));
    std::vector<std::uint16_t> ttl(M+1);
    std::vector<U> hist(horizon+2), res(horizon+2), pos(horizon+2);
    for (U x=1;x<=M;++x) {
        W y=x;
        int t=0;
        while (y>2 && t<=horizon) {
            if (y<x) {
                t=std::min(horizon+1,t+ttl[(U)y]);
                break;
            }
            y=step(y); ++t;
        }
        ttl[x]=std::uint16_t(t);
        U a=weight(x);
        hist[t]+=a;
        if (x%3==2) res[t]+=a;
        ++pos[t];
    }
    // A decreasing function on spacing 3: first omitted term plus
    // one third of the whole integral tail. Round both upwards.
    U tail2=(tail+2)/3 + weight(M)+1;
    U total=0,two=0,num=0;
    std::cout<<"date,mass_lo,mass_hi,class2_lo,class2_hi,below_7_20,above_7_20\n";
    for (int t=horizon;t>=0;--t) {
        total+=hist[t+1]; two+=res[t+1]; num+=pos[t+1];
        U high=total+num+tail, high2=two+num+tail2;
        std::cout<<t<<','<<total<<','<<high<<','<<two<<','<<high2<<','
                 <<(20*W(high2)<7*W(total))<<','<<(20*W(two)>7*W(high))<<'\n';
    }
}
