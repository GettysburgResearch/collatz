// Conditional sampling for two counted mergers on one line.
// g++ -O3 -std=c++17 two_pair.cpp -lgmpxx -lgmp -o /tmp/two_pair
// /tmp/two_pair shortcut_steps trit_exponent accepted_samples seed
#include <gmpxx.h>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <ctime>
#include <stdexcept>
#include <vector>

struct Block {
    unsigned long power, offset, odds;
};
constexpr int width=12;
std::vector<Block> table[width+1];

void prepare(){
    for(int j=1;j<=width;j++){
        for(int i=0;i<(1<<j);i++){
            unsigned long z=i, a=1, q=0;
            for(int t=0;t<j;t++){
                if(z&1){z=3*z+1; a*=3; ++q;}
                z>>=1;
            }
            table[j].push_back(Block{a,z,q});
        }
    }
}
inline void advance(mpz_class& x, unsigned& count, int j){
    const Block& a=table[j][x.get_ui()&((1UL<<j)-1)];
    x>>=j; x*=a.power; x+=a.offset;
    count+=a.odds;
}
bool survives(const mpz_class& source,int n){
    mpz_class x=source, y=source+1;
    unsigned u=0,v=0;
    while(n>0){
        int j=std::min(n,width);
        advance(x,u,j);
        advance(y,v,j);
        if(u==v && x==y)return false;
        n-=j;
    }
    return true;
}
bool simple(mpz_class x,int n){
    mpz_class y=x+1;
    int d=0;
    for(int j=0;j<n;j++){
        if(mpz_odd_p(x.get_mpz_t())){x*=3; ++x; ++d;}
        if(mpz_odd_p(y.get_mpz_t())){y*=3; ++y; --d;}
        x>>=1; y>>=1;
    }
    return d!=0||x!=y;
}
struct Line {
    int n,h;
    mpz_class scale,den,mod,inverse;
    Line(int steps,int m): n(steps){
        mpz_ui_pow_ui(scale.get_mpz_t(),3,m);
        h=int(mpz_sizeinbase(scale.get_mpz_t(),2))-1;
        if(h<1||h>n)throw std::invalid_argument("require 1 <= floor(log2(3^m)) <= n");
        den=mpz_class(1)<<h; mod=mpz_class(1)<<n;
        if(!mpz_invert(inverse.get_mpz_t(),scale.get_mpz_t(),mod.get_mpz_t()))
            throw std::runtime_error("no inverse");
    }
    mpz_class lift(const mpz_class& a,const mpz_class& b,const mpz_class& d)const{
        mpz_class c=(a*scale+b)>>h;
        mpz_class u=(inverse*(d-c))&(mod-1);
        return (u<<h)+a;
    }
};
void self_test(){
    for(int n=2;n<=9;n++){
        for(int m=1;m<=3;m++){
            if(m==2 && n<3)continue;
            if(m==3 && n<4)continue;
            Line L(n,m);
            if(L.h>n)continue;
            uint64_t direct=0,conditioned=0,valid=0;
            for(unsigned a=0;a<L.den.get_ui();a++){
                for(unsigned b=0;b<L.scale.get_ui();b++){
                    for(unsigned u=0;u<L.mod.get_ui();u++){
                        mpz_class x=L.den*u+a,y=(x*L.scale+b)>>L.h;
                        bool both=simple(x,n)&&simple(y,n);
                        if(both!=(survives(x,n)&&survives(y,n)))std::abort();
                        direct+=both;
                        mpz_class d=y&(L.mod-1);
                        if(L.lift(a,b,d)!=x)std::abort();
                        if(survives(a,L.h)&&survives(d,n)){
                            ++valid;
                            conditioned+=survives(x,n);
                        }
                    }
                }
            }
            if(direct!=conditioned)std::abort();
            std::printf("checked %d %d %llu %llu\n",n,m,
                        (unsigned long long)valid,(unsigned long long)direct);
        }
    }
}
int main(int argc,char** argv){
    prepare();
    if(argc==1){self_test();return 0;}
    if(argc!=5)return 1;
    int n=std::atoi(argv[1]),m=std::atoi(argv[2]),samples=std::atoi(argv[3]);
    unsigned long seed=std::strtoul(argv[4],nullptr,10);
    if(n<2||n>65536||m<1||m>n||samples<1)return 1;
    Line L(n,m);
    gmp_randclass rng(gmp_randinit_mt);
    rng.seed(seed);
    std::uint64_t counts[2][2]={},tries1=0,tries2=0;
    for(int k=0;k<samples;k++){
        mpz_class a,d;
        do{a=rng.get_z_bits(L.h);++tries1;}while(!survives(a,L.h));
        do{d=rng.get_z_bits(n);++tries2;}while(!survives(d,n));
        mpz_class b=rng.get_z_range(L.scale);
        mpz_class coupled=L.lift(a,b,d);
        mpz_class independent=(mpz_class(rng.get_z_bits(n))<<L.h)+a;
        bool j=survives(coupled,n),c=survives(independent,n);
        if(k<20){
            mpz_class y=(L.scale*coupled+b)>>L.h;
            if((y&(L.mod-1))!=d||!simple(y,n)||
                simple(coupled,n)!=j||simple(independent,n)!=c)std::abort();
        }
        ++counts[int(j)][int(c)];
    }
    std::printf("%d,%d,%d,%d,%lu,%llu,%llu",n,m,L.h,samples,seed,
                (unsigned long long)tries1,(unsigned long long)tries2);
    for(int j=0;j<2;j++)for(int k=0;k<2;k++)
        std::printf(",%llu",(unsigned long long)counts[j][k]);
    std::printf(",%.2f\n",double(std::clock())/CLOCKS_PER_SEC);
}
