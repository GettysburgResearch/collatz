// c++ -O3 -std=c++17 check_six.cpp -o /tmp/check_six && /tmp/check_six
// Integer upper transfer for the third moment of a difference histogram.
// Build with assertions enabled.
#include <algorithm>
#include <cassert>
#ifdef NDEBUG
#error Build with assertions enabled
#endif
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

constexpr int K = 20, V = 2*K+1, W = V*V, origin = K*V+K;
constexpr uint64_t scale = 1ull<<48;
struct Table { uint64_t m[W+1][64]; } prior, work;

// Last array position W is a bound for all untracked residuals.
int index_of(int u, int v) {
    if (abs(u)>K || abs(v)>K || abs(u-v)>K) return W;
    return (u+K)*V+v+K;
}
struct Arc { int prior_entry, last_mask; };
vector<Arc> arcs[3][2][W];

void build() {
    // Enumerate ordered triples of ordered pairs of tags.
    for (int m=0; m<729; ++m) {
        int t=m, mask_ge2=0, mask_eq4=0, d[3]={};
        for (int j=0; j<6; ++j) {
            int x=t%3;
            t/=3;
            mask_ge2|=(x!=0)<<j;
            mask_eq4|=(x==2)<<j;
            d[j/2]+=(1<<x)*(1-2*(j%2));
        }
        for (int u=-K; u<=K; ++u) for (int v=-K; v<=K; ++v) {
            int i=index_of(u,v);
            if (i==W) continue;
            for (int b=0; b<2; ++b) {
                int l=(2<<b)*u+d[0]-d[1], r=(2<<b)*v+d[0]-d[2];
                if (l%3 || r%3) continue;
                int h=index_of(l/3,r/3);
                arcs[1][b][i].push_back({64*h+mask_ge2,mask_eq4});
                if (mask_ge2==63) {
                    arcs[0][b][i].push_back({64*h+mask_eq4,mask_eq4});
                    arcs[2][b][i].push_back({64*h+mask_ge2,mask_eq4});
                }
            }
        }
    }
}

int step(int type,int b) {
    for (int i=0; i<W; ++i) {
        auto q=work.m[i];
        fill_n(q,64,0);
        for (auto [j,k]:arcs[type][b][i]) q[k]+=prior.m[j/64][j%64];
        // Sum over all final masks contained in each allowed mask.
        for (int j=1; j<64; j*=2)
            for (int k=0; k<64; k+=2*j)
                for (int h=0; h<j; ++h) q[k+h+j]+=q[k+h];
    }
    uint64_t mx=work.m[origin][63];
    assert(scale<=mx && mx<=729*2*scale);
    int e=0;
    while (mx>=(scale<<(e+1))) ++e;
    uint64_t inc=(1ull<<e)-1;
    // Divide the bounds by 2^e, rounding upwards.
    for (int i=0; i<W; ++i) for (int j=0; j<64; ++j)
        prior.m[i][j]=(min(work.m[i][j],mx)+inc)>>e;
    fill_n(prior.m[W],64,(mx+inc)>>e);
    return e;
}

constexpr int64_t D=100000000000000ll, G=158496250072115ll;
constexpr int short_n=665, long_n=15601;
int64_t frac(int i) { return (i*G%D+D)%D; }
int main() {
    // G/D < log2(3) < (G+1)/D. All tests below have extra margin,
    // apart from identities between labels of the same phase.
    int64_t a=frac(short_n), b=frac(-long_n);
    assert(a>b+100000);
    for (int i=-1; i<long_n+6; ++i) if (i!=0) {
        int64_t x=frac(-i);
        assert(20000<x && x<D-20000);
        if (i<short_n+6) assert(x>b+100000);
        if (i!=long_n && i!=long_n-short_n) assert(x>a+b+100000);
    }
    assert(frac(short_n-long_n)==a+b);
    build();
    for (auto &row:prior.m) fill_n(row,64,scale);
    int e=0;
    for (int i=0; i<long_n+short_n; ++i) {
        int64_t x=frac(i-long_n);
        int type = x>=G-D ? 0 : x<frac(-6) ? 1 : 2;
        int winding_minus_one = x>=2*D-G;
        e+=step(type,winding_minus_one);
        int n=i+1;
        if (n==long_n || n==long_n+short_n) {
            cout<<n<<" "<<e<<" "<<prior.m[origin][63]<<'\n';
            assert(10000*(e+1)<31667*n);
        }
    }
}
