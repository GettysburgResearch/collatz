// First strict drop for 2..2^34 via blocks of 18 shortcut parities.
// c++ -O3 -std=c++17 floor.cpp -o floor && ./floor
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U = std::uint64_t;
static constexpr int k=18;
static constexpr U base=U(1)<<k, limit=U(1)<<34;
static U slope[base], offset[base];
static int blocks=0;
static U checked=0;
static bool drops(U x){
    U y=x;
    for (int b=1;b<=1024;++b) {
        U r=y&(base-1), q=y>>k;
        if (q>(UINT64_MAX-offset[r])/slope[r]) {
            // Give the exact single-step map a chance if a block would overflow.
            for (int j=0;j<k;++j) {
                if (y%2) {
                    if (y>(UINT64_MAX-1)/3) return false;
                    y=(3*y+1)/2;
                } else y/=2;
                if (y<x) break;
            }
        } else y=slope[r]*q+offset[r];
        if (y<x) {
            if (b>blocks) blocks=b;
            return true;
        }
    }
    return false;
}
int main(){
    for (U r=0;r<base;++r) {
        U y=r, a=1;
        for(int j=0;j<k;++j) {
            if(y%2) { y=(3*y+1)/2; a*=3; } else y/=2;
        }
        slope[r]=a; offset[r]=y;
    }
    std::vector<U> keep;
    // For q>=1 skip every residue with a prefix mapping base+r
    // below base+r and with slope at most base, in the q coordinate.
    for(U r=1; r<base; r+=2) {
        if(r>1 && !drops(r)) {std::printf("unresolved %llu\n",(unsigned long long)r);return 1;}
        U y=base+r, a=base;
        bool ok=false;
        for (int j=0;j<k;++j){
            if(y%2){ y=(3*y+1)/2; a=3*a/2; } else {y/=2; a/=2;}
            if(y<base+r && a<=base){ok=true;break;}
        }
        if(!ok) keep.push_back(r);
    }
    for(U q=1;q<limit/base;++q) for(U r:keep) {
        U x=base*q+r;
        ++checked;
        if(!drops(x)) {std::printf("unresolved %llu\n",(unsigned long long)x);return 1;}
    }
    std::printf("PASS through 2^34, retained %zu residues, checked %llu larger starts, max blocks %d\n",
        keep.size(),(unsigned long long)checked,blocks);
}
