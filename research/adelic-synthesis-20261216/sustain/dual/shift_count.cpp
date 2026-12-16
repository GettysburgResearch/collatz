// Counts and simultaneous mergers on a full binary period. Requires GMP.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <ctime>
#include <stdexcept>
#include <vector>

namespace {
constexpr unsigned width=13, stride=128;
struct Block { unsigned long power, offset, odds; };
Block table[1<<width];
std::vector<mpz_class> small(1,1),large(1,1);
void prepare(unsigned n){
    for(unsigned i=0;i<(1U<<width);i++){
        unsigned long a=1,z=i,q=0;
        for(unsigned j=0;j<width;j++){
            if(z&1){a*=3;z=3*z+1;++q;}
            z>>=1;
        }
        table[i]={a,z,q};
    }
    while(small.size()<=stride)small.push_back(3*small.back());
    while(large.size()<=n/stride)large.push_back(small[stride]*large.back());
}
inline void mulpow(mpz_class& x,unsigned n){
    x*=large.at(n/stride);x*=small[n%stride];
}
unsigned direct(mpz_class& x,unsigned n){
    unsigned q=0;
    for(unsigned i=0;i<n;i++){
        if(mpz_odd_p(x.get_mpz_t())){x*=3;++x;++q;}
        x>>=1;
    }
    return q;
}
// If z is replaced by z+2^n b, the first n parities are unchanged.
// The endpoint increases by 3^q b. Recursively split off unused high bits.
unsigned walk(mpz_class& x,unsigned n){
    if(n>1024){
        unsigned k=n/2;
        mpz_class low;
        mpz_fdiv_r_2exp(low.get_mpz_t(),x.get_mpz_t(),k);
        unsigned q=walk(low,k);
        x>>=k; mulpow(x,q); x+=low;
        mpz_fdiv_r_2exp(low.get_mpz_t(),x.get_mpz_t(),n-k);
        unsigned p=walk(low,n-k);
        x>>=n-k; mulpow(x,p); x+=low;
        return q+p;
    }
    unsigned q=0;
    while(n>=width){
        auto b=table[x.get_ui()&((1UL<<width)-1)];
        x>>=width;x*=b.power;x+=b.offset;
        q+=b.odds;n-=width;
    }
    return q+direct(x,n);
}
void test(){
    prepare(65536);
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(12831);
    unsigned cases=0;
    for(unsigned i=0;i<(1U<<width);i++){
        mpz_class a=i+(1U<<width),b=a;
        if(direct(a,width)!=walk(b,width)||a!=b)std::abort();
        ++cases;
    }
    for(int n:{17,130,1024,1025,2047,4096,16387,65536}){
        for(int j=0;j<12;j++){
            mpz_class a=rng.get_z_bits(n+n/2),b=a;
            if(direct(a,n)!=walk(b,n)||a!=b)std::abort();
            ++cases;
        }
    }
    std::printf("direct agreement in %u cases\n",cases);
}
struct Tally {
    unsigned long long gap=0,sq=0,ties=0,merged=0;
    void add(int delta,bool match){
        unsigned long long g=std::abs(delta);
        gap+=g;sq+=g*g;ties+=!g;merged+=!g&&match;
    }
};
const char* names[]={"octave","two","near","three","five","half","split"};
constexpr size_t rows=sizeof(names)/sizeof(*names);
mpz_class power(unsigned a,unsigned k){
    mpz_class x;
    mpz_ui_pow_ui(x.get_mpz_t(),a,k);
    return x;
}
mpz_class nextpower(unsigned a,int l){
    mpz_class z=1;
    z<<=l;
    unsigned k=unsigned(l/std::log2(a));
    while(power(a,k)<z)++k;
    while(k&&power(a,k-1)>=z)--k;
    return power(a,k);
}
void sample(int l,int size,unsigned long seed){
    int n=std::lround(l/(1-std::log2(3.)/2));
    const std::array<int,6> dates{{l,n/2,n,5*n/4,3*n/2,2*n}};
    prepare(dates.back());
    std::array<std::array<Tally,dates.size()>,rows> data{};
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(seed);
    mpz_class lo=power(2,l),half=power(2,l/2),inv;
    mpz_class tern=power(3,l/4);
    if(!mpz_invert(inv.get_mpz_t(),tern.get_mpz_t(),half.get_mpz_t()))std::abort();
    std::array<mpz_class,rows> shifts{{0,lo,lo+1,nextpower(3,l),nextpower(5,l),0,
                                       (half+inv)*half}};
    for(int i=0;i<size;i++){
        shifts[0]=rng.get_z_bits(l); shifts[0]+=lo;
        shifts[5]=rng.get_z_bits(l/2);shifts[5]+=half;shifts[5]|=1;shifts[5]*=half;
        mpz_class source=rng.get_z_bits(dates.back()), x=source;
        std::array<mpz_class,dates.size()> state;
        std::array<int,dates.size()> count{};
        int c=0,t=0;
        for(size_t j=0;j<dates.size();j++){
            c+=walk(x,dates[j]-t);t=dates[j];
            state[j]=x;count[j]=c;
        }
        for(size_t r=0;r<rows;r++){
            mpz_class y=source+shifts[r];
            int p=0;t=0;
            for(size_t j=0;j<dates.size();j++){
                p+=walk(y,dates[j]-t);t=dates[j];
                data[r][j].add(p-count[j],y==state[j]);
                if(i==0&&l<=2048){
                    mpz_class z=source+shifts[r];
                    if(int(direct(z,t))!=p||z!=y)std::abort();
                }
            }
        }
    }
    for(size_t r=0;r<rows;r++)for(size_t j=0;j<dates.size();j++){
        auto a=data[r][j];
        std::printf("%d,%s,%d,%d,%lu,%llu,%llu,%llu,%llu\n",l,names[r],dates[j],size,
                    seed,a.gap,a.sq,a.ties,a.merged);
    }
    std::fprintf(stderr,"l=%d size=%d seed=%lu %.2fs\n",l,size,seed,
                 double(std::clock())/CLOCKS_PER_SEC);
}
}
int main(int argc,char** argv){
    if(argc==1){test();return 0;}
    if(argc!=4)return 1;
    int l=std::atoi(argv[1]),s=std::atoi(argv[2]);
    if(l<16||l>32768||l%4||s<1||s>1000000)return 1;
    sample(l,s,std::strtoul(argv[3],nullptr,10));
}
