// Pure-phase masks for QUARTIC.md. C++17 with signed 128-bit integers.
// Uses the fixed-point phase evaluator and parity recurrence of
// ../bands/certify_masks.cpp, with a wider real argument denominator.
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
constexpr I piover2 = 843314856;
constexpr I allowance = 10000;
constexpr int L = 13, TRIT = 27, REAL = 28, BITS = 24;
I p3[REAL+1];

struct Complex { I a,b; };
I upper_norm(Complex z) {
    I p=z.a*z.a+z.b*z.b;
    I k=I(std::sqrt(double(p)));
    while (k*k<p) ++k;
    while (k>0 && (k-1)*(k-1)>=p) --k;
    return k+allowance;
}
Complex operator*(Complex z, Complex w) {
    return {(z.a*w.a-z.b*w.b)/U,(z.a*w.b+z.b*w.a)/U};
}
Complex step(Complex x, Complex z, Complex y) {
    Complex v=z*y;
    return {(2*x.a+v.a)/3,(2*x.b+v.b)/3};
}
Complex phase(I numerator, Wide denominator) {
    Wide a=4*(numerator%denominator);
    I quadrant=I((a+denominator/2)/denominator);
    I r=I(a-quadrant*denominator);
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
    if (r>0) s=-s;
    switch (quadrant) {
        case 0: case 4: return {c,s};
        case 1: return {s,-c};
        case 2: return {-c,-s};
        case 3: return {-s,c};
        default: std::abort();
    }
}
void output(const char *name, int t, I peak, I grades) {
    std::printf("%s %d %lld %lld\n",name,t,(long long)peak,(long long)grades);
}

void trit_mask() {
    std::vector<Complex> v[L+1], rotations[L+1];
    for (int k=0;k<=L;++k) {
        v[k].resize(p3[k]);
        for (int j=0;j<p3[k];++j) rotations[k].push_back(phase(j,p3[k]));
    }
    v[0][0]={U,0};
    I spill=0;
    for (int t=0;t<TRIT;++t) {
        // All grades above L are bounded by the mass ever leaving L.
        if (t>=L) {
            I mx=0;
            for (int j=1;j<p3[L];++j) if (j%3)
                mx=std::max(mx,upper_norm(v[L][j]));
            spill+=(mx+2)/3;
        }
        for (int k=std::min(t+1,L);k>=1;--k) {
            I s=(I(1)<<t)%p3[k], u=0;
            for (int j=0;j<p3[k];++j) {
                v[k][j]=step(v[k][j],rotations[k][u],v[k-1][j%p3[k-1]]);
                u+=s;
                if (u>=p3[k]) u-=p3[k];
            }
        }
        v[0][0].a=2*v[0][0].a/3;
        if (t+1!=22 && t+1!=TRIT) continue;

        I grades=upper_norm(v[0][0]);
        std::vector<I> sums(1,grades);
        for (int k=1;k<=L;++k) {
            I mx=0;
            std::vector<I> next(p3[k]);
            for (int j=1;j<p3[k];++j) if (j%3) {
                I val=upper_norm(v[k][j]);
                mx=std::max(mx,val);
                next[j]=sums[j%p3[k-1]]+val;
            }
            sums.swap(next);
            grades+=mx;
        }
        I peak=*std::max_element(sums.begin(),sums.end());
        output("trit",t+1,peak+spill,grades+spill);
    }
}

void real_mask() {
    constexpr int LO=12, COUNT=(REAL+1)*REAL/2;
    // Split the mesh index into high and low digits to reuse rotations.
    static std::array<Complex,COUNT> low[1<<LO];
    for (int j=0;j<(1<<LO);++j) {
        int p=0;
        for (int t=0;t<REAL;++t)
            for (int k=t+1;k>0;--k)
                low[j][p++]=phase(I(j)<<t,Wide(p3[k])<<BITS);
    }
    I peak[REAL+1]={}, grades[REAL+1][REAL+1]={};
    for (int i=1<<(BITS-LO-3);i<=1<<(BITS-LO-1);++i) {
        std::array<Complex,COUNT> high;
        int p=0;
        for (int t=0;t<REAL;++t)
            for (int k=t+1;k>0;--k)
                high[p++]=phase(I(i)<<(LO+t),Wide(p3[k])<<BITS);

        int limit=(i==(1<<(BITS-LO-1)))?1:(1<<LO);
        for (int j=0;j<limit;++j) {
            std::array<Complex,REAL+1> v;
            v[0]={U,0};
            int a=0;
            for (int t=0;t<REAL;++t) {
                v[t+1]={0,0};
                for (int k=t+1;k>0;--k,++a)
                    v[k]=step(v[k],high[a]*low[j][a],v[k-1]);
                v[0].a=2*v[0].a/3;
                if (t+1>=16 && (t+1)%2==0) {
                    I sum=0;
                    for (int k=0;k<=t+1;++k) {
                        I z=upper_norm(v[k]);
                        sum+=z;
                        grades[t+1][k]=std::max(grades[t+1][k],z);
                    }
                    peak[t+1]=std::max(peak[t+1],sum);
                }
            }
        }
    }
    for (int t=0;t<=REAL;++t) if (peak[t]) {
        I total=0;
        for (int k=0;k<=t;++k) total+=grades[t][k];
        output("real",t,peak[t],total);
    }
}

int main() {
    p3[0]=1;
    for (int i=1;i<=REAL;++i) p3[i]=p3[i-1]*3;
    trit_mask();
    real_mask();
}
