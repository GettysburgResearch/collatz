// Bounded changes of the inverse markers in Reverse.md.
// c++ -std=c++20 -O3 -Wall -Wextra -pedantic Reverse.cpp -o /tmp/reverse
// /tmp/reverse /path/to/slots.bin
#include <algorithm>
#include <compare>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>

namespace {
using I=std::int64_t;
using U=std::uint64_t;
constexpr I D=10000000000LL, K=1000000, top=D*99999/100000;
constexpr I jump=50000, mid=1500000, last=1740000;
constexpr int cap=6, limit=40;
U masks[200][180][243], table[200][180];
struct Box { I l,h; };

void require(bool ok) {
    if (!ok) throw std::runtime_error("failed verification");
}
void load(const char *name) {
    std::ifstream in(name,std::ios::binary);
    for (auto &row:masks) for (auto &cell:row) for (auto &m:cell) {
        m=0;
        for (int b=0;b<8;++b) {
            int x=in.get();
            require(x>=0);
            m|=U(x)<<(8*b);
        }
    }
    require(in.peek()==std::char_traits<char>::eof());
}

// Group 0 means every unit and groups 1,2 are the two residues mod 3.
void select_group(int group) {
    for (int i=0;i<200;++i) for (int j=0;j<180;++j) {
        U m=~U(0);
        for (int y=1;y<243;++y)
            if (y%3 && (!group || y%3==group)) m&=masks[i][j][y];
        table[i][j]=m;
    }
}

// Items are available integral predecessors 2^e W + d.
// g is how many more inverse U steps may be taken before a doubling.
struct Item { int e,d,g; auto operator<=>(const Item&) const = default; };
using Bag=std::vector<Item>;
int mod3(int x) { return (x%3+3)%3; }
int cell(I a,I b,int n) {
    require(b>0);
    if (a<20*b || a>=((20*b)<<(n/20))) return -1;
    int k=0;
    while (a>=40*b) { b*=2; k+=20; }
    return k+int(a/b)-20;
}

// l,u enclose half the first grid coordinate in units 1/scale.
// sl,sh enclose the inverse multiplier in those same units.
U available(I l,I u,I scale,I sl,I sh) {
    if (l<scale/64 || u>=16*scale || l*16<sh || u>=32*sl) return 0;
    int i0=cell(1280*l,scale,200), i1=cell(1280*u,scale,200);
    int j0=cell(320*l,sh,180), j1=cell(320*u,sl,180);
    require(i0>=0 && i0<=i1 && i1<200 && j0>=0 && j0<=j1 && j1<180);
    U mask=~U(0);
    for (int i=i0;i<=i1 && mask;++i)
        for (int j=j0;j<=j1;++j) mask&=table[i][j];
    return mask;
}
void grid(int e,Box q,Box h,Box r,Bag &z) {
    I p=1<<e;
    I lo=p*(h.l+q.l*r.l/K)-D/2, hi=p*(h.h+(q.h*r.h+K-1)/K)-D/2;
    int low=int(hi/D)-17, high=int(lo/D)+1;
    for (int d=low;d<=high;++d) {
        U mask=available(lo-d*D,hi-d*D,D,p*q.l,p*q.h);
        if (mask>>((d%64+64)%64)&1) z.push_back({e,d,int(d%2==0)});
    }
}

// Try a prescribed prefix from 2^e W, with W a multiple of 64.
// Bit k in the result corresponds to W/64 = k mod 64.
U prefix(int e,const char *digits,Box q,Box r) {
    I p=I(1)<<e, t=1, w=0;
    int a=0;
    for (const char *s=digits;*s;++s) {
        int k=*s-'0';
        require(0<=k && k<=3 && k%2==w%2);
        int m=1;
        for (int i=0;i<k;++i) m*=3;
        w=(m*(2*w+1)-1)/4;
        p*=m; t*=2; a+=k;
    }
    require(t<=64 && a<=6 && p<=1000);
    I l=p*(q.l*r.l/K)-t*(D/2+w*D);
    I u=p*((q.h*r.h+K-1)/K)-t*(D/2+w*D);
    U mask=available(l,u,t*D,p*q.l,p*q.h);
    if (!mask) return 0;
    U answer=0;
    for (int k=0;k<64;++k)
        if (mask>>((w+p*(k*64)/t)%64)&1) answer|=U(1)<<k;
    return answer;
}
void supplement(Box q,Box r,bool high,Bag &z) {
    for (int e=0;e<=5;++e) {
        U cover=0;
        for (auto word:{"2","20","201","2010"}) cover|=prefix(e,word,q,r);
        if (e==0 && high) {
            // Only even W/64 occur on the upper tier.
            cover|=0xaaaaaaaaaaaaaaaaULL;
            for (auto word:{"0","02","020","0201","02010","203","2030",
                            "2012","20300","20121","203001"})
                cover|=prefix(e,word,q,r);
        }
        if (cover==~U(0)) z.push_back({e,0,1});
    }
}

// v is the residue of W modulo three. Slopes at e=-1 or 0
// already suffice provided the resulting predecessor is a unit.
bool success(const Bag &z,int v) {
    for (auto [e,d,g]:z) {
        if (e>0) break;
        if (mod3((e%2?2:1)*v+d)) return true;
    }
    return false;
}
void extend(const Bag &z,int t,int v,int N,Bag &out) {
    for (auto [e,d,g]:z) if (e>0) {
        int w=mod3((1<<e)*v+d);
        if (!w) continue;
        for (int k=w-1;e+k-t<=cap;k+=2) {
            if (!k && !g) continue;
            int f=e+k-t;
            require(-1<=f && f<=cap && k<=7);
            I m=(32LL<<(f+1))*N+I(d)*(1<<k)-1;
            require(m%3==0 && std::abs(m)<1000000);
            out.push_back({f,int(m/3),k?2:g-1});
        }
    }
}

struct Check {
    bool initial=false,high=false;
    int local=0,budget=30000,depth=0;
    U nodes=0,boxes=0;
    bool visit(int j,Box q,Box h,Box r,Bag &&z,bool parked=false) {
        if (++local>budget) return false;
        ++nodes;
        depth=std::max(depth,j);
        require(h.l>=-33*D && h.h<=33*D && h.l<=h.h);
        require(q.l>=top/2 && q.l<=q.h && q.h<=D);
        if (j && h.l*K>=jump*q.h && h.h*K<=(last-r.h)*q.l
            && (parked || h.h*K<=(mid-r.h)*q.l)) return true;

        if (!initial || j) for (int e=0;e<=cap;++e) grid(e,q,h,r,z);
        if (!initial && !j) supplement(q,r,high,z);
        std::sort(z.begin(),z.end());
        z.erase(std::unique(z.begin(),z.end()),z.end());

        for (int v=j?0:1;v<3;++v) {
            if (success(z,v)) continue;
            if (j==limit) return false;
            for (int t:{1,2}) {
                int p=1<<t;
                Box nq{std::max(top/2,p*q.l/3),std::min(top,(p*q.h+2)/3)};
                if (nq.l>nq.h) continue;
                int N=mod3(p*v);
                auto cal=[&](I a){ return p*a+64*D*N; };
                if (cal(h.l)>=96*D) N-=3;
                if (cal(h.h)<-96*D) N+=3;
                Box nh{(cal(h.l)-2)/3,(cal(h.h)+2)/3};
                Bag w;
                extend(z,t,v,N,w);
                if (!visit(j+1,nq,nh,r,std::move(w),N==0)) return false;
            }
        }
        return true;
    }
    void prove(Box q,Box r,int split=0) {
        local=0;
        budget=split<5?300:split<11?1800:split<16?6500:30000;
        if (visit(0,q,{0,0},r,{})) { ++boxes; return; }
        require(split<32);
        if ((q.h-q.l)*K>=(r.h-r.l)*D) {
            I m=(q.l+q.h)/2;
            prove({q.l,m},r,split+1);
            prove({m,q.h},r,split+1);
        } else {
            I m=(r.l+r.h)/2;
            prove(q,{r.l,m},split+1);
            prove(q,{m,r.h},split+1);
        }
    }
};
}

int main(int argc,char **argv) {
    require(argc==2);
    load(argv[1]);
    select_group(0);
    Check start;
    start.initial=true;
    require(start.visit(0,{D,D},{0,0},{0,0},{}));
    std::cout<<"Initial visits "<<start.nodes<<std::endl;
    for (int group:{1,2,0}) {
        select_group(group);
        for (int level=group?1:0;level<=(group?2:0);++level) {
            Check c;
            c.high=level==2;
            constexpr I edges[]={jump,500000,mid,last};
            c.prove({top/2,top},{edges[level],edges[level+1]});
            std::cout<<"Group "<<group<<", tier "<<level<<": "<<c.boxes
                     <<" rectangles, "<<c.nodes<<" visits, depth "<<c.depth<<std::endl;
        }
    }
    std::cout<<"PASS\n";
}
