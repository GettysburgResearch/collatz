// C++17. See Forbidden.md. No external data or arbitrary orbit cutoff assumptions.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>

namespace {
using U=std::uint64_t;
using W=__uint128_t;
constexpr unsigned Lmax=16;
constexpr unsigned limit=8000000;
constexpr unsigned hmax=32;
std::vector<unsigned char> color(limit+1);

unsigned minus_basin(U x) {
    std::vector<U> trail;
    while(x>limit || !color[x]) {
        assert(trail.size()<10000 && x>0 && x<(std::numeric_limits<U>::max()-1)/3);
        trail.push_back(x);
        x=(x%2==0)? x/2 : (3*x-1)/2;
    }
    auto value=color[x];
    for(U y:trail) if(y<=limit) color[y]=value;
    return value-1;
}

void cycle(U x,unsigned flag) {
    U y=x;
    do {
        assert(y<=limit && !color[y]);
        color[y]=1+flag;
        y=(y%2==0)? y/2 : (3*y-1)/2;
    } while(y!=x);
}

struct Arm {U s,c;};
using State=std::array<Arm,Lmax>;
unsigned deepest=0;

bool rejected(const State& v,unsigned L,unsigned mask,unsigned h) {
    deepest=std::max(h,deepest);
    std::array<unsigned,Lmax> edges{};
    unsigned n=0;
    for(unsigned i=0;i<L;i++) {
        for(unsigned j=0;j<L;j++) if(((mask>>i)^(mask>>j))&1) {
            if(v[i].s==v[j].s && v[i].c==v[j].c) return true;
            if(v[j].s==3*v[i].s && v[j].c==3*v[i].c+2) {
                for(unsigned k=0;k<n;k++) {
                    auto u=v[edges[k]];
                    if((u.s%4!=v[i].s%4) &&
                       W(u.c+1)*v[i].s==W(v[i].c+1)*u.s) return true;
                }
                edges[n++]=i;
                break;
            }
        }
    }
    if(h>=hmax) return false;
    for(unsigned bit=0;bit<2;bit++) {
        State z{};
        for(unsigned i=0;i<L;i++) {
            auto s=v[i].s,t=v[i].c+bit*s;
            z[i]=(t%2==0)? Arm{s,t/2} : Arm{3*s,(3*t+1)/2};
        }
        if(!rejected(z,L,mask,h+1)) return false;
    }
    return true;
}
} // namespace

int main() {
    cycle(1,1);
    cycle(5,0);
    cycle(17,0);
    std::array<std::vector<unsigned>,Lmax+1> seen;
    for(unsigned L=1;L<=Lmax;L++) seen[L].resize(1<<L);
    unsigned w=0;
    for(unsigned i=1;i<=limit;i++) {
        w=((w<<1)|minus_basin(i))&((1<<Lmax)-1);
        for(unsigned L=1;L<=Lmax && L<=i;L++) {
            unsigned v=w&((1<<L)-1);
            if(v&1) v^=(1<<L)-1;
            if(!seen[L][v]) seen[L][v]=i;
        }
    }

    std::cout<<"length  certified  unresolved  max_witness  max_depth\n";
    for(unsigned L=1;L<=Lmax;L++) {
        State v{};
        for(unsigned j=0;j<L;j++) v[j]={1,j};
        unsigned witness=0,number=0,unresolved=0;
        deepest=0;
        for(unsigned mask=0;mask<(1u<<L);mask+=2) {
            if(seen[L][mask]) {
                witness=std::max(witness,seen[L][mask]);
                number+=2;
            } else if(!rejected(v,L,mask,0)) {
                unresolved+=2;
            }
        }
        std::cout<<L<<" "<<number<<" "<<unresolved<<" "<<witness<<" "<<deepest<<std::endl;
        assert(unresolved==0);
    }
}
