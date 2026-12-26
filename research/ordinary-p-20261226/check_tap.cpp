// Finite terminal table and length-adjustment cover. No floating point.
#include <algorithm>
#include <cstdio>
#include <vector>
#include <cassert>
int main() {
#ifdef NDEBUG
    return 1;
#endif
    constexpr int l = 16, n = 2 << l;
    std::vector<int> good;
    for (int y=0; y<n; ++y) {
        bool pass = true;
        for (int b: {0,1}) for (int p: {0,-12,-13}) {
            long long z=(y+p+243*(1-b)+n)%n;
            long long m=1;
            bool drop=false, high=true;
            for(int i=1;i<=l;++i) {
                if (z%2) {m*=3; z=3*z+1;}
                z/=2;
                drop |= 21*m < (1<<i);
                high &= 17*m > (1<<i);
            }
            pass &= z%2==b && (b ? drop : high);
        }
        if(pass) good.push_back(y);
    }
    assert(good.size()==68);
    std::printf("endings %zu\n",good.size());
    int bad=0;
    for(int a=1;a<n;a+=2) {
        std::vector<int> v;
        for (int y:good) v.push_back(int(1LL*a*y%n));
        std::sort(v.begin(), v.end());
        v.push_back(v[0]+n);
        int gap=0;
        for (unsigned i=1;i<v.size();++i) gap=std::max(gap,v[i]-v[i-1]);
        assert((gap>n/4)==(a==1053 || a==130019));
        if (gap>n/4) {
            if (bad<10) std::printf("bad unit %d gap %d\n",a,gap);
            ++bad;
        }
    }
    std::printf("bad units %d\n",bad);
}
