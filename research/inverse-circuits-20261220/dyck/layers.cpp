// Enumerate the inverse representatives of Catalan words. C++17 with __int128.
// The finite reciprocal sums have integer enclosures. Frequency values are numeric.
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <string>
using U = std::uint64_t;
using W = __uint128_t;

std::string dec(W x) {
    if (x < 10) return std::to_string((unsigned)x);
    return dec(x/10) + char('0'+unsigned(x%10));
}

struct layer {
    int n, t;
    U N, b, inv[32]{};
    U count=0, small=0, lowest=0;
    W plus=0, minus=0;
    long double partial=0;
    bool evaluate;
    static constexpr W scale=W(1)<<80;
    explicit layer(int j, bool calc) : n(j), t(2*n+1), N(U(1)<<t), b(1), evaluate(calc) {
        U u=1;
        for(int i=0;i<6;++i) u*=2-3*u;
        U v=1;
        for(int k=1;k<=n+1;k++) {
            b*=3;
            v*=u;
            inv[k]=v;
            assert(((v*b)&(N-1))==1);
        }
    }
    void take(U x) {
        x&=N-1;
        assert(x!=0);
        count++;
        if(!lowest || x<lowest) lowest=x;
        if(W(x)*t*b<N) ++small;
        plus+=scale/x;
        minus+=scale/(N-x);
        if(evaluate){
            // Use the smaller endpoint for the trigonometry.
            const long double pi=std::acos(-1.L);
            const U a=x<N/2 ? x : N-x;
            const long double u=pi*a/N;
            const long double s=std::sin(u);
            const long double z=2*pi*U(W(a)*b%N)/N;
            const long double f=(pi/N)*(1/std::tan(u)-std::sin(z)/(2*b*s*s));
            partial+=x<N/2 ? -f : f;
        }
    }
    void extend(int i, int j, int level, U v) {
        if(j==0) {take(v);return;}
        assert(i>=j);
        extend(i-1,j-1,level+1,v-(inv[j]<<(i-1)));
        if(i>j && level>=2) extend(i-1,j,level-1,v);
    }
    void run(){
        extend(t,n+1,0,0);
        W cat=1;
        for(int i=1;i<=n;++i) cat=cat*(n+i)/i;
        cat/=(n+1);
        assert(cat==count);
        const long double norm=(long double)count*t/N*std::log(2.L);
        std::cout<<std::setprecision(11)<<t<<" "<<count<<" "<<lowest<<" "<<small
            <<" "<<dec(plus)<<" "<<dec(minus)<<" "<<plus/((long double)scale*norm)
            <<" "<<minus/((long double)scale*norm);
        if(evaluate) std::cout<<" "<<partial/norm;
        std::cout<<std::endl;
    }
};

int main(int argc,char **argv){
    const int last=argc>1?std::atoi(argv[1]):13;
    if(last<1 || last>22) return 1;
    std::cout<<"t words min_x below_R/t floor_plus floor_minus normalized_plus normalized_minus [signed_at_3^q]"<<std::endl;
    for(int n=1;n<=last;++n) layer(n,n<=14).run();
}
