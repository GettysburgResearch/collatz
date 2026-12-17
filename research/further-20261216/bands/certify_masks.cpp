// Integer certificate for SIX.md. Use g++ -O3 -std=c++17 certify_masks.cpp.
// All rounding in the upper bounds is outward. The one floating point
// operation is a seed for integer square root and is corrected exactly.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

using I = int64_t;
using Wide = __int128;
constexpr I U = I(1)<<29;
constexpr I phase_allowance = 10000;
constexpr I piover2 = 843314856; // floor(U*pi/2)
constexpr int B=12, Q=8, R=8192, S=R/(1<<B);
constexpr int REAL=22, TGRID=1<<20, TRIT=21, PREC=13;
I p3[32];

I ceil_ratio(Wide a, I b){assert(a>=0 && b>0);return I((a+b-1)/b);}
I mul_upper(I a,I b){return (a*b+U-1)/U;}
I power5(I a){
    I a2=mul_upper(a,a);
    return mul_upper(mul_upper(a2,a2),a);
}
I upper_norm(I a,I b){
    I p=a*a+b*b;
    I k=I(std::sqrt(double(p)));
    while(k*k<p) ++k;
    while(k>0 && (k-1)*(k-1)>=p) --k;
    return k+phase_allowance;
}

struct Complex{I a,b;};
Complex operator*(Complex z,Complex w){
    return {(z.a*w.a-z.b*w.b)/U,(z.a*w.b+z.b*w.a)/U};
}
Complex step(Complex x, Complex z, Complex y){
    auto v=z*y;
    return {(2*x.a+v.a)/3,(2*x.b+v.b)/3};
}

// e(-numerator/denominator), argument reduced to [-pi/4,pi/4].
Complex phase(I numerator,I denominator){
    I a=4*(numerator%denominator);
    I quadrant=(a+denominator/2)/denominator;
    I r=a-quadrant*denominator;
    I x=I(Wide(piover2)*std::abs(r)/denominator);
    I h=x*x/U;
    I c=U/3628800;
    c=U/40320-c*h/U;
    c=U/720-c*h/U;
    c=U/24-c*h/U;
    c=U/2-c*h/U;
    c=U-c*h/U;
    I s=U/39916800;
    s=U/362880-s*h/U;
    s=U/5040-s*h/U;
    s=U/120-s*h/U;
    s=U/6-s*h/U;
    s=U-s*h/U;
    s=s*x/U;
    if(r>0) s=-s;
    switch(quadrant){
        case 0: case 4: return {c,s};
        case 1: return {s,-c};
        case 2: return {-c,-s};
        case 3: return {-s,c};
        default: std::abort();
    }
}
I probability(int t,int k){
    I c=1;
    for(int j=1;j<=k;++j)c=c*(t+1-j)/j;
    return ceil_ratio(Wide(U)*c*(I(1)<<(t-k)),p3[t]);
}

using Digits=std::vector<std::vector<Complex>>;
Digits digits(int n){
    Digits v(n+1);
    for(int i=0;i<=n;++i)v[i].resize(p3[i]);
    return v;
}
Digits rotations(int n){
    auto v=digits(n);
    for(int i=0;i<=n;++i)
        for(int m=0;m<p3[i];++m)v[i][m]=phase(m,p3[i]);
    return v;
}
void advance(Digits& v, const Digits& z,int t,int j,int grid){
    for(int k=std::min<int>(t+1,v.size()-1);k>=1;--k){
        Complex w=phase(I(j)<<t,p3[k]*grid);
        I u=0, stride=(I(1)<<t)%p3[k];
        for(int m=0;m<p3[k];++m){
            auto x=k>t?Complex{0,0}:v[k][m];
            Complex root=grid==1?z[k][u]:z[k][u]*w;
            v[k][m]=step(x,root,v[k-1][m%p3[k-1]]);
            u+=stride; if(u>=p3[k])u-=p3[k];
        }
    }
    v[0][0].a=2*v[0][0].a/3;
}

void real_mask(){
    I mx[REAL+1]={};
    for(int j=TGRID/8;j<=TGRID/2;++j){
        Complex v[REAL+1]={{U,0}};
        for(int t=0;t<REAL;++t){
            for(int k=t+1;k>=1;--k)
                v[k]=step(v[k],phase(I(j)<<t,p3[k]*TGRID),v[k-1]);
            v[0].a=2*v[0].a/3;
            if(t>=9){
                I g=0;
                for(int k=0;k<=t+1;++k)g+=upper_norm(v[k].a,v[k].b);
                mx[t+1]=std::max(mx[t+1],g);
            }
        }
    }
    // sum_k E(1_Q=k (D/3^k)^2) < 214000000 through 22 bits.
    I rem=ceil_ratio(Wide(U)*5*214000000,I(TGRID)*TGRID);
    for(int t=10;t<=REAL;++t)
        std::printf("real %d %lld\n",t,(long long)(mx[t]+rem));
}
void trit_mask(){
    auto z=rotations(PREC);
    auto v=digits(PREC);
    v[0][0]={U,0};
    for(int t=0;t<TRIT;++t){
        advance(v,z,t,0,1);
        if(t<11)continue;
        std::vector<I> totals(1,upper_norm(v[0][0].a,0));
        for(int k=1;k<=std::min(PREC,t+1);++k){
            std::vector<I> w(p3[k]);
            for(int m=1;m<p3[k];++m) if(m%3)
                w[m]=totals[m%p3[k-1]]+upper_norm(v[k][m].a,v[k][m].b);
            totals.swap(w);
        }
        I mx=*std::max_element(totals.begin(),totals.end());
        for(int k=PREC+1;k<=t+1;++k)mx+=probability(t+1,k);
        std::printf("trit %d %lld\n",t+1,(long long)mx);
    }
}

using Vector=std::array<I,B+1>;
using Profile=std::array<Vector,Q+1>;
Profile tile[R/2];
void gate_table(){
    auto z=rotations(Q);
    auto v=digits(Q);
    std::vector<int> order(p3[Q]);
    for(int m=0;m<p3[Q];++m){
        while(order[m]<Q && m%p3[order[m]+1]==0) ++order[m];
    }
    // sum_k E(1_Q=k (D/3^k)^2) < 6827 at B=12.
    const I rem=ceil_ratio(Wide(U)*5*6827,I(R)*R);
    std::vector<Vector> old(p3[Q]);
    std::vector<std::vector<I>> norms(Q+1);
    for(int k=0;k<=Q;++k)norms[k].resize(p3[k]);
    I peak=0;
    for(int j=0;j<=R/2;++j){
        v[0][0]={U,0};
        for(int t=0;t<B;++t)advance(v,z,t,j,R);
        for(int k=0;k<=Q;++k)
            for(int m=0;m<p3[k];++m)
                norms[k][m]=upper_norm(v[k][m].a,v[k][m].b);
        for(int m=0;m<p3[Q];++m){
            int r=order[m];
            if(r>0 && j<R/8) continue;
            Vector b{};
            for(int k=0;k<=Q;++k)b[k]=norms[k][m%p3[k]];
            for(int k=Q+1;k<=B;++k)b[k]=probability(B,k);
            auto& a=old[m];
            if(j>0 && (r==0 || j>R/8)){
                I g0=0,g1=0;
                for(int k=0;k<=B;++k){g0+=a[k];g1+=b[k];}
                I g=std::max(g0,g1)+rem;
                peak=std::max(peak,g);
                I weight=power5(g);
                auto& row=tile[j-1][r];
                for(int k=0;k<=B;++k){
                    I amp=std::min(probability(B,k),std::max(a[k],b[k])+rem);
                    row[k]=std::max(row[k],mul_upper(amp,weight));
                }
            }
            a=b;
        }
    }
    std::printf("active %d %lld\n",B,(long long)peak);
}

I gate_bound(int h,int r){
    I total=0;
    for(int k=0;k<=B;++k){
        int step=S*p3[std::min(k,r)];
        bool omit=(r<Q && k>r);
        std::vector<I> sums(step*(omit?3:1));
        for(int j=-R/2;j<R/2;++j){
            int positive=j>=0?j:-1-j;
            if(r==0){
                if((I(positive)<<(h+1))>R ||
                   (I(positive+1)<<(h+2))<R) continue;
            }else if(positive<R/8) continue;
            int residue=j%int(sums.size());
            if(residue<0)residue+=sums.size();
            sums[residue]+=tile[positive][r][k];
        }
        I mx=0;
        for(int i=0;i<step;++i){
            I t=sums[i];
            if(omit){
                I b=sums[i+step],c=sums[i+2*step];
                t=t+b+c-std::min(t,std::min(b,c));
            }
            mx=std::max(mx,t);
        }
        total+=mx;
    }
    return total;
}
int main(){
    p3[0]=1;
    for(int k=1;k<32;++k)p3[k]=p3[k-1]*3;
    gate_table();
    for(int h=0;h<=TRIT;++h)
        std::printf("left %d %lld\n",h,(long long)gate_bound(h,0));
    for(int r=1;r<=Q;++r)
        std::printf("right %d %lld\n",r,(long long)gate_bound(0,r));
    std::fflush(stdout);
    trit_mask();std::fflush(stdout);
    real_mask();
}
