// c++ -std=c++17 -O3 half.cpp -o half && ./half
// A drop by a factor of two, plus a low rational correction check.
// The high block method follows ../counts/floor.cpp.
#include <cstdint>
#include <cstdio>
#include <vector>
using U = std::uint64_t;
constexpr int k=18;
constexpr U base=U(1)<<k, low=U(1)<<24, high=U(1)<<34;
constexpr U scale=U(1)<<32;
static U slope[base], offset[base];

static bool low_orbits(){
    std::vector<U> m(low);
    m[2]=scale;
    U smallest=scale;
    for (U i=3;i<low;++i){
        U x=i,w=scale;
        for(int s=0;s<1024 && x>=i;++s){
            if(x&1){
                if(x>(UINT64_MAX-1)/3) return false;
                x=3*x+1;
                // floor(w*(x-1)/x), avoiding any large product
                w-=w/x+(w%x!=0);
            }
            x/=2;
        }
        if(x>=i || x<2 || m[x]>=scale+1 || w>=scale+1) return false;
        // If one factor is exactly scale the product may not fit.
        m[i]=(w==scale ? m[x] : w*m[x]/scale);
        if(m[i]<smallest) smallest=m[i];
    }
    std::printf("low product at least %llu / 2^32\n",(unsigned long long)smallest);
    return smallest*10000>7979*scale;
}
int main(){
    if(!low_orbits()) return 1;
    for(U r=0;r<base;++r){
        U x=r,a=1;
        for(int i=0;i<k;++i){
            if(x&1){x=3*x+1;a*=3;}
            x/=2;
        }
        slope[r]=a;
        offset[r]=x;
    }
    std::vector<U> keep;
    for(U r=1;r<base;r+=2){
        U x=low+r,a=base;
        bool dropped=false;
        for(int i=0;i<k;++i){
            if(x&1){x=3*x+1;a*=3;}
            x/=2; a/=2;
            if(x<=(low+r)/2 && a<=base/2){dropped=true;break;}
        }
        if(!dropped) keep.push_back(r);
    }
    int largest=0;
    U count=0;
    for(U b=low;b<high;b+=base) for(U r:keep){
        U x=b+r,y=x;
        int j=0;
        while(y>x/2 && j<1024){
            U residue=y%base, q=y/base;
            if(q>(UINT64_MAX-offset[residue])/slope[residue]) return 2;
            y=q*slope[residue]+offset[residue];
            ++j;
        }
        if(y>x/2) return 3;
        if(j>largest) largest=j;
        ++count;
    }
    std::printf("PASS %zu residues, %llu retained starts, maximum %d blocks\n",
                keep.size(),(unsigned long long)count,largest);
}
