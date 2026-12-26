// g++ -O3 -std=c++17 crossings.cpp -o crossings && ./crossings 28 > counts.csv
// Each row is exact when unresolved=0.  All integers here fit in uint64_t.
// For n<=18 also check directly from *every* start, with no last-exit filter.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <vector>
#include <tuple>
#include <set>
using U = std::uint64_t;
constexpr int guard = 2000;
static U T(U x){return x%2?(3*x+1)/2:x/2;}
struct Hit{U y; int t;};
struct Group{
    int a; U Y;
    std::vector<Hit> hits;
    U unresolved=0;
    Group(int a0, U X):a(a0),Y(X<<a0){}
    void report(int n) {
        std::sort(hits.begin(),hits.end(),[](const Hit &a,const Hit &b){
            return std::tie(a.y,a.t)<std::tie(b.y,b.t);
        });
        U short_paths=0,short_targets=0,all=0,peak=0;
        U span=0;
        long double sum=0;
        std::vector<int> times;
        U prev=0;
        std::set<U> small,full;
        for(auto h:hits) {
            short_paths+=h.t<=n;
            if(h.y!=prev){
                ++all;
                times.push_back(h.t);sum+=h.t;
                short_targets+=h.t<=n;
                if(n<=18){
                    if(h.t<=n)small.insert(h.y);
                    full.insert(h.y);
                }
                prev=h.y;span=0;
            }
            peak=std::max(peak,++span);
        }
        if(n<=18){
            std::set<U> s,f;
            for(U x=1;x<=(U(1)<<n);++x){
                U y=x;
                for(int t=1;t<=guard;++t){
                    y=T(y);
                    if(y>=Y){f.insert(y);if(t<=n)s.insert(y);break;}
                    if(y==1)break;
                    assert(t!=guard);
                }
            }
            assert(s==small && f==full);
        }
        std::sort(times.begin(),times.end());
        auto quant=[&](int p)->int{return times.empty()?0:times[((times.size()-1)*p)/100];};
        std::printf("%d,%d,%llu,%llu,%llu,%llu,%llu,%llu,%.8Lf,%d,%d,%d,%.10Lf\n",
            n,a,(unsigned long long)short_paths,(unsigned long long)short_targets,
            (unsigned long long)hits.size(),(unsigned long long)all,
            (unsigned long long)unresolved,(unsigned long long)peak,all?sum/all:0.L,
            quant(10),quant(50),quant(90),static_cast<long double>(all)*(U(1)<<a)/(U(1)<<n));
        std::fflush(stdout);
    }
};
int main(int argc,char**argv){
    int limit=argc>1?std::atoi(argv[1]):26;
    if(limit<10||limit>30) return 2;
    std::puts("n,a,paths_by_n,targets_by_n,paths,targets,unresolved,max_multiplicity,mean_shortest,p10,p50,p90,targets_times_Y_over_X_squared");
    for(int n=10;n<=limit;++n){
        U X=U(1)<<n;
        std::vector<Group> gs;
        for(int a:{2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20,22})gs.emplace_back(a,X);
        for(U x=(((2*X-1)/3+1)|1);x<=X;x+=2){
            U y=x;
            std::size_t i=0;
            for(int t=1;t<=guard;++t){
                y=T(y);
                if(y<=X)break;
                if(y>=gs[i].Y){
                    assert(y<(3*gs[i].Y+1)/2);
                    gs[i].hits.push_back(Hit{y,t});
                    if(++i==gs.size())break;
                }
                if(t==guard)for(;i<gs.size();++i)++gs[i].unresolved;
            }
        }
        for(auto &g:gs)g.report(n);
    }
}
