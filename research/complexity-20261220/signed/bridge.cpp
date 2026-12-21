// Complete first-arrival census through m=80. Compile with g++ -O3 -std=c++17.
// Integral weights give a dyadic lower bound. The final two columns are illustrative.
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <string>
#include <algorithm>

using wide = __uint128_t;
constexpr unsigned M=80, L=16, base=1u<<L;
constexpr uint64_t limit=9887783044ULL;   // verified with Python in check_bridge.py
constexpr wide unit=wide(1)<<96;

struct Cell {
    unsigned residue, odd, time, count;
};
std::array<Cell,base> table{};
std::array<uint64_t,M+1> counts{};
std::array<wide,M+1> weights{};

std::string decimal(wide x) {
    if (!x) return "0";
    std::string out;
    while (x) {out+=char('0'+x%10); x/=10;}
    std::reverse(out.begin(),out.end());
    return out;
}

int main() {
    std::array<unsigned,L+1> powers{};
    powers[0]=1;
    for(unsigned i=1;i<=L;i++) powers[i]=3*powers[i-1];
    for(unsigned r=1;r<base;r++){
        wide x=r;
        unsigned j=0,t=0;
        for(;t<L || (x!=1 && t<2*M && j<=M);){
            if(x==1 && t<L && table[r].time==0 && r!=1){
                table[r].time=t;
                table[r].count=j;
            }
            j+=x%2;
            x=x%2 ? (3*x+1)/2 : x/2;
            ++t;
            if(t==L){
                assert(x<UINT32_MAX);
                table[r].residue=x;
                table[r].odd=j;
            }
        }
        if(!table[r].time && r!=1){
            table[r].time=x==1 ? t : 2*M+1;
            table[r].count=j;
        }
    }
    for(uint64_t z=3;z<=limit;z+=2) {
        wide x=z;
        unsigned t=0, q=0;
        // A state at least 2^L cannot reach 1 in fewer than L steps.
        // Before each batch x+1 <= (z+1)*(3/2)^M, so all arithmetic fits.
        while(x>=base && q<=M && t<2*M){
            const auto &u=table[unsigned(x)&(base-1)];
            x=(x>>L)*powers[u.odd]+u.residue;
            q+=u.odd;
            t+=L;
        }
        if(x>=base || q>M || t>2*M) continue;
        const auto &u=table[unsigned(x)];
        q+=u.count;
        t+=u.time;
        if(q>M || t>2*q) continue;
        unsigned e=2*q-t;
        assert(e<34 && z<=limit>>e);
        uint64_t launch=z<<e;
        counts[q]++;
        weights[q]+=unit/launch;
    }
    assert(counts[18]==1 && weights[18]==unit/159);
    assert(counts[35]==172 && counts[50]==15163);
    std::cout<<"m,starts,floor_weights_96,coefficient,ratio_to_target\n";
    long double factor=1;
    for(unsigned m=1;m<=M;m++){
        factor*=2.L*m/(2*m-1);
        long double a=factor*(long double)weights[m]/(long double)unit;
        std::cout<<m<<","<<counts[m]<<","<<decimal(weights[m])<<","
                 <<std::setprecision(11)<<a<<","<<a/(.5L*logl(4.L/3))<<"\n";
    }
}
