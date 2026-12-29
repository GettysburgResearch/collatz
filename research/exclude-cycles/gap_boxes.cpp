// Exhaust all effective choices for six adjacent gap pairs. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>

using U = std::uint64_t;
using A = std::array<U,8>;
constexpr int M = 729;
int value[64];

int pow_half(int n) {
    int y = 1;
    for (int i=0;i<n;++i) y = y*365 % M;
    return y;
}

void alphabet(const std::array<int,6>& shifts) {
    for(int w=0;w<64;++w) {
        int x = 0;
        for (int j=5;j>=0;--j) {
            x = (1+3*x)*pow_half(shifts[j]+1+((w>>j)&1)) % M;
        }
        value[w]=x;
    }
    std::sort(value,value+64);
    for(int i=1;i<64;++i) assert(value[i-1]!=value[i]);
}

std::unordered_map<U,A> memo;
A cubes(U mask) {
    if ((mask & (mask-1)) == 0) return {1,1,1,1,1,1,1,1};
    auto it = memo.find(mask);
    if (it != memo.end()) return it->second;
    U slices[M]={};
    int n = __builtin_popcountll(mask);
    for(U m=mask;m;m&=m-1) {
        int x=__builtin_ctzll(m);
        for(U b=mask;b;b&=b-1) {
            int y=__builtin_ctzll(b);
            slices[(M+value[x]-value[y])%M] |= U(1)<<x;
        }
    }
    A out{};
    out[0] = n;
    out[1] = n*n*n;
    for (int j=2;j<=7;++j) out[j]=U(n*n);
    for (int d=1;d<M;++d) if(slices[d]) {
        assert(slices[d]!=mask);
        A c=cubes(slices[d]);
        out[1]+=c[0]*c[0]*c[0];
        for (int j=2;j<=7;++j) {
            for (int k=j;k<=7;++k) out[k]+= j==2 ? c[0]*c[0] : c[j-1];
        }
    }
    memo.emplace(mask,out);
    return out;
}

int main() {
    A bounds{};
    int count=0;
    for(int i=0;i<54;++i) for(int j=0;j<18;++j)
    for(int k=0;k<6;++k) for(int h=0;h<2;++h) {
        alphabet({0,0,i,j,k,h});
        memo.clear();
        A c=cubes(~U(0));
        for (int b=0;b<=7;++b) bounds[b]=std::max(bounds[b],c[b]);
        ++count;
    }
    std::cout<<count<<" cases\n";
    for(U u: bounds) std::cout<<u<<" ";
    std::cout<<"\n";
}
