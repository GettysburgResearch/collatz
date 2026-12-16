// Finite approximations of the critical address measure, outer bits first.
// Build: g++ -O3 -std=c++17 -o estimate estimate.cpp
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <limits>

using std::vector;
using Index = std::int64_t;
static double theta;
static double entropy(double p) {
    return -p*log(p)-(1-p)*log(1-p)-p*log(3.);
}
static double critical_bias() {
    double a=.5,b=.7;
    for (int j=0;j<80;j++){
        double m=(a+b)*.5;
        if(entropy(m)>0)a=m;else b=m;
    }
    return (a+b)*.5;
}
static vector<vector<double>> htable(int horizon,int cut,int depth,double terminal) {
    // R(t,q) = theta*t - q. Kill on a nonpositive partial sum.
    // Terminal score plus a constant weights paths surviving to the horizon.
    // Columns with R>cut+7 sqrt(t) use an asymptotic boundary approximation.
    vector<vector<double>> result(cut+1,vector<double>(depth+1));
    vector<double> col(horizon+2),nxt(horizon+2);
    int next_lo=0,next_hi=-1;
    for(int t=horizon;t>=0;--t) {
        const double u=theta*t;
        const int hi=int(floor(u)),lo=std::max(0,int(floor(u-7*sqrt(t)-cut)));
        for(int q=lo;q<=hi;q++) {
            auto fetch=[&](int k){
                if(t==horizon)return 0.;
                if(k>next_hi)return 0.;
                if(k<next_lo)return theta*(t+1)-k+terminal;
                return nxt[k];
            };
            col[q]=(t==horizon? u-q+terminal : (1-theta)*fetch(q)+theta*fetch(q+1));
        }
        if(t<=cut)for(int q=0;q<=std::min(depth,hi);q++) result[t][q]=col[q];
        next_lo=lo; next_hi=hi; std::swap(col,nxt);
    }
    double norm=result[0][0];
    std::printf("# theta %.15f  initial %.12f  terminal %.8f  horizon %d  cut %d\n",theta,norm,terminal,horizon,cut);
    for(auto &row:result)for(auto &x:row)x/=norm;
    return result;
}
static inline Index half_mod(Index x,Index modulus){
    return (x + (x%2==0?0:modulus))/2;
}
template<class F> void run(int depth,int cut,int horizon,double terminal){
    auto H=htable(horizon,cut,depth,terminal);
    vector<Index> size(depth+1);
    vector<vector<F>> A(depth+1);
    Index L=1;
    for(int q=depth;q>=0;--q){
        size[q]=L;
        A[q].resize(L,0);
        L*=3;
    }
    vector<Index> inv2(cut+1,1);
    for(int j=0;j<cut;j++)inv2[j+1]=half_mod(inv2[j],size[0]);
    const F fzero=1-theta, fone=3*theta;
    for(int j=cut-1;j>=0;--j){
        A[depth][0]=H[j+1][depth];
        for(int q=0;q<depth;q++){
            const Index n=size[q];
            F* const v=A[q].data();
            if(q>theta*j){std::fill(v,v+n,0);continue;}
            const Index a=inv2[j+1]%n;
            const F* const w=A[q+1].data();
            // At depth q select v = a+3k mod n. The inherited address is k.
            const Index shift=a/3;
            const Index count=n/3;
            for(Index k=0;k<n;k++)v[k]*=fzero;
            for(Index k=0;k<count-shift;k++)v[a+3*k]+=fone*w[k];
            for(Index k=count-shift;k<count;k++)v[a+3*k-n]+=fone*w[k];
        }
    }
    auto &v=A[0];
    std::printf("# algorithm %s  depth %d\n",sizeof(F)==4?"float":"double",depth);
    std::printf("# m  mass  entropy_bits  second_moment  max  TV_step  L2_step^2  positive_fraction  sqrt_affinity  density_1  density_2\n");
    for(int m=depth;m>=1;m--){
        const Index n=size[depth-m],u=n/3;
        double sum=0,ent=0,sq=0,mx=0,hell=0,dev=0,var=0;
        Index nz=0;
        for(Index i=0;i<n;i++) {
            double a=v[i];
            if(a>0){sum+=a;ent+=a*log2(a);nz++;sq+=a*a;hell+=sqrt(a);mx=std::max(mx,a);}
        }
        double d1=v[1],d2=v[2];
        for(Index i=0;i<u;i++) {
            double a=v[i],b=v[i+u],c=v[i+u+u],d=(a+b+c)/3;
            dev+=fabs(a-d)+fabs(b-d)+fabs(c-d);
            var+=(a-d)*(a-d)+(b-d)*(b-d)+(c-d)*(c-d);
            v[i]=d;
        }
        std::printf("%d %.10g %.10g %.10g %.10g %.10g %.10g %.10g %.10g %.10g %.10g\n",
            m,sum/n,ent/n,sq/n,mx,dev/n/2,var/n,double(nz)/n,hell/n,d1,d2);
        std::fflush(stdout);
    }
}
#ifndef ESTIMATORS_ONLY
int main(int argc,char**argv) {
    theta=critical_bias();
    int depth=argc>1?std::atoi(argv[1]):12,cut=argc>2?std::atoi(argv[2]):104;
    int horizon=argc>3?std::atoi(argv[3]):131072;
    double terminal=argc>4?std::atof(argv[4]):.16;
    if(depth<1||depth>18||cut<2*depth||cut>512||horizon<cut||horizon>2000000)return 2;
    if(argc>5&&std::atoi(argv[5])==32)run<float>(depth,cut,horizon,terminal);
    else run<double>(depth,cut,horizon,terminal);
    return 0;
}
#endif
