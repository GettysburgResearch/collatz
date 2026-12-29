// Exhaustion of a finite box for the ordinary two-block Collatz itinerary.
// See Search.md. Example build: g++ -O3 -std=c++20 -fopenmp binary.cpp -lgmpxx -lgmp
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <gmpxx.h>
#include <iostream>
#include <map>
#include <omp.h>
#include <stdexcept>
#include <vector>
using u64 = std::uint64_t;
using u32 = std::uint32_t;

static_assert(sizeof(unsigned long) == 8);
constexpr int D = 6, W = 64 - 3*D;
constexpr u64 circle = u64(1) << W, mask = circle-1;
struct Point {
    u64 v;                       // projected value (negated on the right)
    u32 x, y;                    // indices of the original quarters
};
struct Quarter {
    std::vector<mpz_class> exact;
    std::vector<Point> order;
    Quarter(const std::vector<mpz_class>& coeff, int start, int n, int cut, bool negate) {
        size_t N = size_t(1)<<n;
        exact.resize(N);
        for (size_t i=0; i<N; ++i) {
            if (i) exact[i] = exact[i&(i-1)] + coeff[start+std::countr_zero(i)];
            mpz_class q = exact[i] >> cut;
            u64 v=q.get_ui();
            order.push_back({negate ? 0-v : v, u32(i), 0});
        }
        std::sort(order.begin(), order.end(), [](Point a, Point b) {
            return (a.v&mask) < (b.v&mask);
        });
    }
};

// Emit every pair with projected sum in the cyclic interval [start,start+len).
// The three consecutive copies of b are implicit. Time O(|a|+|b|+#emitted).
template<class F> void pairs(const Quarter& a, const Quarter& b, u64 start, u64 len, F emit) {
    assert(start<circle && len<circle);
    const u64 N=b.order.size(), z=N-1;
    const int lg=std::countr_zero(N);
    auto key = [&](u64 j) { return (b.order[j&z].v&mask) + ((j>>lg)<<W); };
    u64 j=0;
    for (auto it=a.order.rbegin(); it!=a.order.rend(); ++it) {
        const u64 target=circle+start-(it->v&mask);
        while (key(j)<target) ++j;
        for (u64 t=j;key(t)<target+len;++t) {
            const Point& p=b.order[t&z];
            emit(Point{it->v+p.v,it->x,p.x});
        }
    }
}

struct Stat {
    u64 left=0, right=0, projected=0, replayed=0, survivors=0, fixed=0;
    std::map<int,std::pair<mpz_class,u64>> runs;
    void add(int n, const mpz_class& m, u64 count=1) {
        auto& [minM,total]=runs[n];
        if (total==0 || m<minM) minM=m;
        total+=count;
    }
    void merge(const Stat& s) {
        left+=s.left; right+=s.right; projected+=s.projected;
        replayed+=s.replayed; survivors+=s.survivors; fixed+=s.fixed;
        for (const auto& [n,r]:s.runs) add(n,r.first,r.second);
    }
};

int main(int argc,char** argv) {
    if (argc<4 || argc>6) {
        std::cerr << "usage: binary H K partition_bits [layout=0] [watchdog=10000]\n"; return 2;
    }
    const int h=std::atoi(argv[1]), k=std::atoi(argv[2]), p=std::atoi(argv[3]);
    const int layout=argc>=5 ? std::atoi(argv[4]) : 0;
    const int watchdog=argc>=6 ? std::atoi(argv[5]) : 10000;
    const int l=3*k-h, r=W-l, cut=3*k-W;
    if (h<1 || k<16 || k>84 || l<2 || l>=W || p<1 || p>20 || p>=l ||
        l-p>26 || cut<0 || layout<0 || layout>2 || watchdog<=k+D)
        throw std::runtime_error("unsupported arguments");
    const int parts=1<<p;
    const u64 span=circle>>p, unit=u64(1)<<r, bins=span>>(r+1);
    std::cout<<"H "<<h<<" K "<<k<<" D "<<D<<" P "<<p<<" layout "<<layout<<"\n";
    const mpz_class limit=mpz_class(1)<<h, mod=mpz_class(1)<<(3*(k+D));
    const mpz_class nine=9;
    mpz_class inv;
    if (!mpz_invert(inv.get_mpz_t(),nine.get_mpz_t(),mod.get_mpz_t())) std::abort();
    std::vector<mpz_class> coeff(k+D);
    coeff[0]=inv;
    for (int i=1; i<k+D; ++i) coeff[i]=(coeff[i-1]*8*inv)%mod;
    // Test whether a prefix sum at positions [3K,3K+3D) can be cancelled.
    std::vector<unsigned char> extend(1u<<(3*D));
    for (int word=0;word<(1<<D);++word) {
        mpz_class z=mod;
        for (int i=0;i<D;++i) if ((word>>i)&1) z-=coeff[k+i];
        z>>=3*k;
        u64 key=mpz_get_ui(z.get_mpz_t());
        if (z<0) key=0-key;
        key&=extend.size()-1;
        if (extend[key]) std::abort();
        extend[key]=1;
    }
    // Layout changes the independent partition of the digits into four lists.
    if (layout==1) std::reverse(coeff.begin(),coeff.begin()+k);
    if (layout==2) {
        auto tmp=coeff;
        int pos=0;
        for (int i=0;i<4;++i) for (int t=i;t<k;t+=4) coeff[pos++]=tmp[t];
    }
    const int a=k/4, b=k/2, c=3*k/4;
    const Quarter A(coeff,0,a,cut,false), B(coeff,a,b-a,cut,false),
                  C(coeff,b,c-b,cut,true), F(coeff,c,k-c,cut,true);
    Stat all;
    #pragma omp parallel
    {
        Stat stats;
        std::vector<u32> offsets(bins+2);
        std::vector<Point> left;
        #pragma omp for schedule(dynamic)
        for (int part=0;part<parts;++part) {
            const u64 start=span*part, base=(start-3)&mask;
            auto bin = [&](Point z) { return ((z.v-base)&mask)>>(r+1); };
            std::fill(offsets.begin(),offsets.end(),0);
            pairs(A,B,base,span+unit+2,[&](Point z) { ++offsets[bin(z)]; });
            u64 total=0;
            for (auto& n:offsets) {
                total+=n;
                if (total>UINT32_MAX) std::abort();
                n=total;
            }
            left.resize(total);
            pairs(A,B,base,span+unit+2,[&](Point z) { left[--offsets[bin(z)]]=z; });
            // offsets now contains start indices (and a final sentinel).
            pairs(C,F,start,span,[&](Point y) {
                ++stats.right;
                const u64 d=(y.v-start)&mask;
                const u64 lo=d>>(r+1), hi=(d+unit+2)>>(r+1);
                for (u32 i=offsets[lo];i<offsets[hi+1];++i) {
                    const Point x=left[i];
                    const u64 s=x.v-y.v;
                    if (((s+3)&mask)>unit+2) continue;
                    ++stats.projected;
                    // Projected sum + carry in 0..3. If the low W bits are
                    // below unit, there is no wrap, otherwise wrap is necessary.
                    const u64 high=(s+3)>>W;
                    if (!extend[high]) continue;
                    ++stats.replayed;
                    mpz_class M=A.exact[x.x]+B.exact[x.y]+C.exact[y.x]+F.exact[y.y];
                    mpz_fdiv_r_2exp(M.get_mpz_t(),M.get_mpz_t(),3*k);
                    if (M>=limit) continue;
                    if (M<2) { ++stats.fixed; continue; }
                    mpz_class z=M;
                    int n=0;
                    while ((z.get_ui()&7)<=1) {
                        z+=z>>3;
                        if (++n>=watchdog) {
                            #pragma omp critical
                            std::cerr<<"watchdog "<<n<<" "<<M<<std::endl;
                            std::abort();
                        }
                    }
                    if (n<k+D) std::abort();
                    ++stats.survivors;
                    stats.add(n,M);
                }
            });
            // Independently tally the core without the overlapping margins.
            stats.left+=total;
            for (u32 i=0;i<offsets[1];++i)
                if (((left[i].v-start)&mask)>=span) --stats.left;
            for (u32 i=offsets[bins];i<total;++i)
                if (((left[i].v-start)&mask)>=span) --stats.left;
        }
        #pragma omp critical
        all.merge(stats);
    }
    if (all.left!=(1ull<<b) || all.right!=(1ull<<(k-b)) || all.fixed!=2)
        throw std::runtime_error("coverage check failed");
    std::cout<<"left "<<all.left<<" right "<<all.right<<" projected "<<all.projected
             <<" replayed "<<all.replayed<<" fixed "<<all.fixed<<" survivors "<<all.survivors<<"\n";
    std::cout<<"run_length count min_M\n";
    for (const auto& [n,t]:all.runs) std::cout<<n<<" "<<t.second<<" "<<t.first<<"\n";
    std::cout<<"complete\n";
}
