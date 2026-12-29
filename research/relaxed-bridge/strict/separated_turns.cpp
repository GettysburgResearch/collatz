// Adapted from ../grid/Turns.cpp for separated edited slots.
// Input is the checked export of separated.cpp, not slots.cpp.
// See SeparatedTurns.md and the signed loop check in separated_clocks.py.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <utility>
#include <vector>

namespace {
using I = std::int64_t;
using U = std::uint64_t;
constexpr I D=10000000000LL, K=1000000, top=D*99999/100000;
constexpr int P[]={1,3,9,27,81,243}, C=5, bound=96;
constexpr I start=500000, base=530000, last=1400000;
U masks[200][180][243][2];

void require(bool ok) {
    if (!ok) throw std::runtime_error("failed check");
}
void load(const char *name) {
    std::ifstream in(name,std::ios::binary);
    for (auto &row:masks) for (auto &cell:row) {
        U lines[2][189];
        for (auto &side:lines) for (auto &v:side) {
            v=0;
            for (int b=0;b<8;++b) {
                int r=in.get();
                require(r>=0);
                v|=U(r)<<(8*b);
            }
        }
        for (int y=1;y<243;++y) if (y%3) {
            cell[y][0]=lines[0][y-y/3-1];
            cell[y][1]=y%9==2 ? lines[0][162+y/9] : cell[y][0];
        }
    }
    require(in.peek()==std::char_traits<char>::eof());
}

// Return the left-closed scaled cell of a/b, whose octave edges
// are 20,40,... . The two scales in the grid are 640 u and 320 v.
int cell(I a,I b,int n) {
    require(b>0);
    if (a<20*b || a>=((20*b)<<(n/20))) return -1;
    int k=0;
    while (a>=40*b) { b*=2; k+=20; }
    return k+int(a/b)-20;
}

struct Interval { I l,h; };
// A true flag forbids editing the next slot.
using State=std::pair<int,bool>;
using Bag=std::array<std::vector<State>,C+1>;

struct Check {
    int x;                 // original start modulo 64
    int date=14;           // lower bound on the starting date
    bool terminal=false;
    I target=0;            // required new lower bound (later dates)
    I gain=0;              // required increase of L, in units 1/K
    int local=0, budget=30000;
    U visits=0, returns=0, boxes=0;
    int depth=0;

    // At level e the slope is 3^e q and the target is 3^e W+d,
    // W = q(x_original+1/2+L) - h. Test every intersected box.
    bool grid(int e,Interval q,Interval h,Interval L,Bag &z) const {
        I p=P[e], sl=p*q.l, sh=p*q.h;
        I cl=p*(h.l-(q.h*L.h+K-1)/K), ch=p*(h.h-q.l*L.l/K);
        int low=int(ch/D)-1, high=int(cl/D)+33;
        for (int d=low;d<=high;++d) {
            int y=(d%243+243)%243;
            if (y%3==0) continue;
            I vl=d*D-ch, vh=d*D-cl;
            if (vl<D/16 || vh>=32*D || vl*64<sh || vh>=16*sl) continue;
            int i0=cell(1280*vl,sh,200), i1=cell(1280*vh,sl,200);
            int j0=cell(320*vl,D,180), j1=cell(320*vh,D,180);
            require(0<=i0 && i0<=i1 && i1<200);
            require(0<=j0 && j0<=j1 && j1<180);
            bool ok=true,right=true;
            for (int i=i0;i<=i1 && ok;++i)
                for (int k=j0;k<=j1;++k) {
                    if (!(masks[i][k][y][0]>>x&1)) { ok=false; break; }
                    if (!(masks[i][k][y][1]>>x&1)) right=false;
                }
            if (!ok) continue;
            if (!e) return true;
            z[e].emplace_back(d,!right);
        }
        return false;
    }

    // Advance the available targets by either legal slot. The grid
    // may inject additional targets from the original start at each date.
    static bool extend(const Bag &in,Bag &out,int t,int v,int N) {
        for (int e=1;e<=C;++e) for (auto [d,blocked]:in[e]) {
            int k=((d+v)%2+2)%2, f=e+k-t;
            if (f==0) return true;
            if (f>C) continue;
            I m=P[k]*(2*I(d)+1)-1+2*P[f]*243*N;
            require(m%4==0 && std::abs(m)<10000000);
            out[f].emplace_back(int(m/4),false);
            if (!blocked && f+2<=C) out[f+2].emplace_back(int(9*m/4+2),true);
        }
        return false;
    }
    bool visit(int j,Interval q,Interval h,Interval L,Bag &&z) {
        if (++local>budget) return false;
        ++visits;
        depth=std::max(depth,j);
        require(-122*D<=h.l && h.l<=h.h && h.h<=122*D);
        require(top/3<=q.l && q.l<=q.h && q.h<=top);
        if (j+date>=6 && grid(0,q,h,L,z)) return true;
        if (j && !terminal && -h.h*K>=gain*q.h && -h.l*K<=(last-L.h)*q.l) {
            ++returns;
            return true;
        }
        if (j==bound) return false;
        for (int e=1;e<=C;++e) {
            if (j+date>=6) grid(e,q,h,L,z);
            auto &a=z[e];
            std::sort(a.begin(),a.end());
            a.erase(std::unique(a.begin(),a.end()),a.end());
        }
        // Both clock choices if the box straddles a clock boundary.
        for (int t:{0,1}) {
            Interval nq{std::max(top/3,P[t]*q.l/2),std::min(top,(P[t]*q.h+1)/2)};
            if (nq.l>nq.h) continue;
            for (int v=(j || terminal)?0:1;v<2;++v) {
                int N=v;
                auto cal=[&](I a){return P[t]*a+243*D*N;};
                if (cal(h.l)>=243*D) N-=2;
                if (cal(h.h)< -243*D) N+=2;
                Interval nh{(cal(h.l)-1)/2,(cal(h.h)+1)/2};
                Bag u;
                if (!extend(z,u,t,v,N) && !visit(j+1,nq,nh,L,std::move(u)))
                    return false;
            }
        }
        return true;
    }

    // Start at m = v_2(x+1), which has prescribed low bits.
    void first(int m,int level=0) {
        date=m;
        gain=base-start;
        local=0;
        budget=30000;
        Bag z;
        Interval q{top/3,top};
        if (m==14) {
            // All m>=14. Certified separately by separated_clocks.py.
            gain=650000-start;
            require(level==1 || level==2);
            if (level==1) q.l=7300000000LL;
            else q.h=7300000000LL;
            z[level].emplace_back(-1,false);
        } else {
            require(2<=m && m<14);
            int a=0;
            I p=1;
            while (p*3*D<=top*(I(1)<<m)) { p*=3; ++a; }
            q={p*D>>m,(p*D>>m)+1};
            // Every edited slot ends at 2 mod 9. For this short
            // enumeration we conservatively forbid a new edit
            // after any such value, even after an ordinary slot.
            std::vector<std::pair<int,I>> v{{0,-1}};
            for (int j=0;j<m;++j) {
                std::vector<std::pair<int,I>> u;
                for (auto [e,d]:v) for (int k:{int(d%2!=0),2+int(d%2!=0)})
                    if (e+k<=a+C && (k<2 || (d-2)%9)) {
                        I num=P[k]*(2*d+1)-1;
                        require(num%4==0);
                        u.emplace_back(e+k,num/4);
                    }
                v.swap(u);
            }
            for (auto [e,d]:v) {
                require(e>a && e<=a+C && std::abs(d)<10000000);
                z[e-a].emplace_back(int(d),(d-2)%9==0);
            }
        }
        require(visit(0,q,{0,0},{start,start},std::move(z)));
    }
    // Partition a closed rectangle until every leaf passes. Work
    // spent on a parent that failed plays no role in the conclusion.
    void prove(Interval q,Interval L,int split=0) {
        local=0;
        budget=split<6?400:split<16?3500:30000;
        gain=std::max(I(1),target-L.l);
        if (visit(0,q,{0,0},L,{})) { ++boxes; return; }
        require(split<=32);
        if ((q.h-q.l)*K>=(L.h-L.l)*D) {
            I m=(q.l+q.h)/2;
            prove({q.l,m},L,split+1);
            prove({m,q.h},L,split+1);
        } else {
            I m=(L.l+L.h)/2;
            prove(q,{L.l,m},split+1);
            prove(q,{m,L.h},split+1);
        }
    }
};
}


int main(int argc,char **argv) {
    require(argc==2);
    load(argv[1]);
    for (int x=63;x>=0;--x) if (x%8==7 || x%32==27) {
        Check s{x};
        for (int m=2;m<=14;++m) {
            int mod=1<<std::min(m+1,6);
            if ((x+1)%mod!=(1<<m)%mod) continue;
            if (m==14) { s.first(m,1); s.first(m,2); }
            else s.first(m);
        }
        Check c{x};
        I lower=base;
        for (I new_lower:{x==31?700000:650000,840000,1090000}) {
            c.target=new_lower;
            c.prove({top/3,top},{lower,last});
            lower=new_lower;
        }
        c.terminal=true;
        c.prove({top/3,top},{lower,last});
        std::cout<<x<<" initial visits "<<s.visits<<", later visits "
                 <<c.visits<<", boxes "<<c.boxes<<std::endl;
    }
    std::cout<<"PASS\n";
}
