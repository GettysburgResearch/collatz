// First intersection before descending below each height. Requires GMP.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <set>
#include <stdexcept>
#include <vector>

namespace {
constexpr int width=14;
constexpr int sizes=4;
struct Block { unsigned long power, offset; };
std::array<Block,1<<width> blocks;
void init(){
    for(unsigned i=0;i<blocks.size();++i){
        unsigned long a=1,z=i;
        for(int j=0;j<width;++j){
            if(z&1){a*=3;z=3*z+1;}
            z>>=1;
        }
        blocks[i]={a,z};
    }
}
inline void step(mpz_class& x){
    if(mpz_odd_p(x.get_mpz_t())){x*=3; ++x;}
    x>>=1;
}
inline int bits(const mpz_class& x){
    return int(mpz_sizeinbase(x.get_mpz_t(),2));
}
struct Entry {
    mpz_class last_above, first_below;
    int when=-1;
    bool operator==(const Entry& other) const {
        return last_above==other.last_above && first_below==other.first_below
            && when==other.when;
    }
};
using Record=std::array<Entry,sizes>;
struct Levels {
    int cap;
    std::array<int,sizes> b;
    std::array<mpz_class,sizes> bound;
    explicit Levels(int n):cap(32*n),b{3*n/4,n/2,n/4,n/8}{
        for(int j=0;j<sizes;++j)bound[j]=mpz_class(1)<<b[j];
    }
    Record run(mpz_class x,bool fast=true)const{
        Record out;
        int date=0;
        for(int j=0;j<sizes;++j){
            if(x<=bound[j])throw std::invalid_argument("launch below test");
            while(date<cap){
                if(fast && date+width<=cap && bits(x)>b[j]+width+1){
                    // Even width successive halvings leave x above 2^b.
                    auto a=blocks[x.get_ui()&((1u<<width)-1)];
                    x>>=width; x*=a.power; x+=a.offset;
                    date+=width;
                }else{
                    out[j].last_above=x;
                    step(x);++date;
                    if(x<=bound[j]){
                        out[j].when=date; out[j].first_below=x;
                        break;
                    }
                }
            }
            if(out[j].when<0){out[j].last_above=0;break;}
        }
        return out;
    }
};
bool same(const Entry& a,const Entry& b){
    return a.when>=0 && b.when>=0 && a.last_above==b.last_above;
}
void self_test(){
    std::uint64_t pairs=0,starts=0;
    for(int n : {8,16,32}){
        Levels lev(n);
        for(unsigned long i=0;i<512;i++){
            mpz_class x=(mpz_class(1)<<n)+i;
            auto r=lev.run(x);
            if(r!=lev.run(x,false))std::abort();
            ++starts;
            for(unsigned long h : {0ul,1ul,5ul,97ul}){
                mpz_class y=x+h;
                auto s=lev.run(y);
                for(int j=0;j<sizes;++j){
                    if(r[j].when<0||s[j].when<0)continue;
                    std::set<mpz_class> above;
                    bool seen=false;
                    for(mpz_class z=x;z>lev.bound[j];step(z))above.insert(z);
                    for(mpz_class z=y;z>lev.bound[j];step(z))if(above.count(z))seen=true;
                    if(seen!=same(r[j],s[j]))std::abort();
                    ++pairs;
                }
            }
        }
    }
    std::printf("Verified %lu launch schedules and %lu stopped list intersections.\n",
                 (unsigned long)starts,(unsigned long)pairs);
}
struct Summary { int landed=0,met=0,unknown=0; };
}
int main(int argc,char**argv){
    init();
    if(argc==1){self_test();return 0;}
    if(argc!=4)return 1;
    const int n=std::atoi(argv[1]), samples=std::atoi(argv[2]);
    const unsigned long seed=std::strtoul(argv[3],nullptr,10);
    const int r=int(std::sqrt(n));
    if(n<64||n>131072||n!=r*r||n%8!=0||samples<1)return 1;
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(seed);
    const mpz_class one=mpz_class(1)<<n;
    Levels lev(n);
    // Negative parameters -1, -2 stand for additive uniform offsets.
    std::vector<int> indices{r/2,r,2*r,4*r,8*r,-1,-2};
    std::vector<mpz_class> scales(indices.size());
    std::vector<int> q(indices.size());
    std::vector<std::array<Summary,sizes>> counts(indices.size());
    for(unsigned j=0;j<indices.size();++j){
        if(indices[j]>0){
            mpz_ui_pow_ui(scales[j].get_mpz_t(),3,indices[j]);
            q[j]=bits(scales[j])-1;
        }else q[j]=(-indices[j]==1?n/2:n/4);
    }
    for(int i=0;i<samples;++i){
        mpz_class x=one+mpz_class(rng.get_z_bits(n));
        Record a=lev.run(x);
        if(i==0 && a!=lev.run(x,false))std::abort();
        for(unsigned j=0;j<indices.size();++j){
            mpz_class y;
            if(indices[j]<0)y=x+mpz_class(rng.get_z_bits(q[j]));
            else y=(x*scales[j])>>q[j];
            Record b=lev.run(y);
            if(i==0 && b!=lev.run(y,false))std::abort();
            bool already=false;
            for(int h=0;h<sizes;h++){
                auto& stat=counts[j][h];
                if(a[h].when<0||b[h].when<0){++stat.unknown;continue;}
                if(a[h].first_below==b[h].first_below)++stat.landed;
                if(same(a[h],b[h])){
                    ++stat.met;already=true;
                }else if(already)std::abort();
            }
        }
    }
    for(unsigned j=0;j<indices.size();++j)for(int h=0;h<sizes;h++){
        const auto& s=counts[j][h];
        std::printf("%d,%d,%d,%d,%d,%lu,%d,%d,%d\n",n,indices[j],q[j],lev.b[h],
                    samples,seed,s.met,s.landed,s.unknown);
    }
    std::fprintf(stderr,"%d bits, %d samples, %.2f CPU seconds\n",n,samples,
                 double(std::clock())/CLOCKS_PER_SEC);
}
