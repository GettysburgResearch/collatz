// c++ -O3 -std=c++17 check_double.cpp -o /tmp/check_double && /tmp/check_double
// Integer upper certificate for the iterated difference moment.
// Floating roots are hints only. Every used root is checked with integers.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
#ifdef NDEBUG
#error Build with assertions enabled
#endif
using namespace std;
using U = uint64_t;
using Wide = unsigned __int128;
constexpr int R=14, L=81, M=256;
constexpr int id(int u,int v) { return u*(u+1)/2+v; }
constexpr int W=id(R+1,0), K=2*R+4, A=W*L*M;
constexpr U scale=U(1)<<25;
using Row=array<U,L>;
struct Vec {
    array<U,A> x;
    array<Row,K*K> extra;
    U entry(int i) const {
        return i<A ? x[i] : extra[(i-A)/L][(i-A)%L];
    }
    U& at(int i,int e,int mask) { return x[(i*L+e)*M+mask]; }
} prior, base, next_bound;
int md(int x) { x%=L; return x<0?x+L:x; }
Wide cube(U x) { return Wide(x)*x*x; }
U root3(Wide t) {
    U u=U(cbrt(double(t)));
    assert(u<(U(1)<<41));
    while (cube(u)<t) ++u;
    while (u && cube(u-1)>=t) --u;
    return u;
}
U root2(Wide t) {
    U u=U(sqrt(double(t)));
    assert(u<(U(1)<<42));
    while (Wide(u)*u<t) ++u;
    while (u && Wide(u-1)*(u-1)>=t) --u;
    return u;
}
U cap(Vec& w,int u,int v,int e) {
    auto t=[&](int z)->Wide {return w.at(0,md(z),255);};
    return root2(min(t(e)*t(e-u+v),t(e-u)*t(e+v)));
}
// Order the two offsets by swapping entire pairs, or the two groups of pairs.
int index_of(int u,int v,int e,int m) {
    if (u<0) {
        m=(m&240)|((m&3)<<2)|((m&12)>>2);
        e-=u; u=-u;
    }
    if (v<0) {
        m=(m&15)|((m&48)<<2)|((m&192)>>2);
        e+=v; v=-v;
    }
    if (u<v) { m=((m&15)<<4)|(m>>4); swap(u,v); e=-e; }
    assert(0<=v && v<=u && u<K && 0<=m && m<M);
    return u>R ? A+(u*K+v)*L+md(e) : (id(u,v)*L+md(e))*M+m;
}
struct Arc {
    array<int,L> idx;
    int digit,mask;
};
vector<Arc> arcs[2][2][W];
void build() {
    for (int word=0;word<6561;word++) {
        int t=word,ge2=0,eq4=0,d[4]={};
        for (int j=0;j<8;j++) {
            int x=t%3;
            t/=3;
            ge2|=(x!=0)<<j;
            eq4|=(x==2)<<j;
            d[j/2]+=(1<<x)*(1-2*(j%2));
        }
        for (int u=0;u<=R;u++) for (int v=0;v<=u;v++) {
            for (int b=1;b<=2;b++) {
                int w=1<<b;
                int a=w*u-d[0]+d[1], c=w*v-d[2]+d[3];
                if (a%3 || c%3) continue;
                int h=(d[0]-d[2]+6)%3;
                if (b==1) h=(3-h)%3;
                for (int type=0;type<2;type++) {
                    if (!type && ge2!=255) continue;
                    Arc arc{};
                    arc.digit=h;
                    arc.mask=eq4;
                    for (int j=0;j<L;j++) {
                        int g=w*(3*j+h)-d[0]+d[2];
                        assert(g%3==0);
                        arc.idx[j]=index_of(a/3,c/3,g/3,type?ge2:eq4);
                    }
                    arcs[type][b-1][id(u,v)].push_back(arc);
                }
            }
        }
    }
}
U cells[3*L][M];
int step(int type,int b) {
    for (int u=R+1;u<K;u++) for (int v=0;v<=u;v++)
        for (int e=0;e<L;e++) prior.extra[u*K+v][e]=cap(prior,u,v,e);
    for (int i=0;i<W;i++) {
        for (auto &row:cells) fill_n(row,M,0);
        for (const auto &a:arcs[type][b-1][i])
            for (int j=0;j<L;j++)
                cells[3*j+a.digit][a.mask]+=prior.entry(a.idx[j]);
        // Sum over the allowed last masks.
        for (auto &row:cells)
            for (int j=1;j<M;j*=2)
                for (int k=0;k<M;k+=2*j)
                    for (int h=0;h<j;h++) row[k+h+j]+=row[k+h];
        for (int e=0;e<L;e++) for (int m=0;m<M;m++) {
            Wide z=cube(cells[e][m])+cube(cells[e+L][m])+cube(cells[e+2*L][m]);
            next_bound.at(i,e,m)=root3(z);
        }
    }
    U mx=0;
    for (int e=0;e<L;e++) mx=max(mx,next_bound.at(0,e,255));
    assert(scale<=mx && mx<=2*scale*13122);
    int shift=0;
    while (mx>=(scale<<(shift+1))) ++shift;
    U inc=(U(1)<<shift)-1;
    for (int u=0;u<=R;u++) for (int v=0;v<=u;v++) for (int e=0;e<L;e++) {
        int i=id(u,v);
        U z=cap(next_bound,u,v,e);
        for (int m=0;m<M;m++) {
            U val=min(z,next_bound.at(i,e,m));
            prior.at(i,e,m)=max(U(1),(val+inc)>>shift);
        }
    }
    return shift;
}
constexpr int64_t D=100000000000000LL,G=158496250072115LL;
int64_t frac(int i) {return (i*G%D+D)%D;}
int advance(int i) {
    auto x=frac(i);
    return step(x<G-D,1+(x>=2*D-G));
}
int main() {
    // G/D < log_2 3 < (G+1)/D. All indices tested have magnitude < 100.
    constexpr int q=53, Q=41;
    int64_t a=frac(q), b=frac(-Q);
    assert(1000<a && 1000<b && a+b<D-1000);
    assert(frac(q-Q)==a+b);
    for (int j=-1;j<=q;j++) if (j!=0 && j!=Q) {
        auto x=frac(-j);
        assert(a+b+1000<x && x<D-1000);
    }
    for (int j=-100;j<=100;j++) if (j!=0) {
        assert(frac(j)>1000 && frac(j)<D-1000);
    }
    build();
    prior.x.fill(scale);
    for (int i=-51;i<0;i++) advance(i);
    base.x=prior.x;
    for (int n:{q,Q}) {
        prior.x=base.x;
        int e=0;
        for (int i=0;i<n;i++) e+=advance(i-(n==Q?Q:0));
        U num=0,den=1;
        for (int i=0;i<A;i++) {
            assert(base.x[i] && base.x[i]<=2*scale && prior.x[i]<=2*scale);
            if (prior.x[i]*den>num*base.x[i]) {
                num=prior.x[i];
                den=base.x[i];
            }
        }
        cout<<n<<" "<<e<<" "<<num<<" "<<den<<endl;
        if (n==q) {
            assert(e==223 && num*73<=den*91 && 91*91<=2*73*73);
            assert(1000*(2*223+1)<=2*4217*n);
        } else {
            auto eighth=[](U y) { U z=y*y*y*y; return z*z; };
            assert(e==173 && num*73<=den*66 && 2*eighth(66)<=eighth(73));
            assert(1000*(8*173-1)<=8*4217*n);
        }
    }
}
