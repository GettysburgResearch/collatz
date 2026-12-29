// Certify entry to the signed interval in Corridor.md.
// Input is a previously checked export of ../grid/slots.cpp.
// Build with c++ -std=c++17 -O3 corridor.cpp -o corridor.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>

namespace {
using Int = std::int64_t;
using Wide = __int128_t;
using Bits = std::uint64_t;
constexpr Int S=5LL<<38, period=243*S, D=1LL<<19;
constexpr int horizon=80;
Bits table[200][180][243];
Int edge[201];
void check(bool b) { if (!b) throw std::runtime_error("failed check"); }

struct Range { Int lo,hi; };
using Union = std::vector<Range>;
// Parameter enclosures are closed. Unions of z intervals are open on
// the left and closed on the right, ordered and pairwise disjoint.
void append(Union &out, Range v) {
    if (v.lo>=v.hi) return;
    if (!out.empty() && out.back().hi>=v.lo) {
        check(out.back().lo<=v.lo);
        out.back().hi=std::max(out.back().hi,v.hi);
    } else out.push_back(v);
}
Union combine(Union &a) {
    std::sort(a.begin(),a.end(),[](Range x,Range y){return x.lo<y.lo;});
    Union out;
    for (auto v:a) append(out,v);
    return out;
}
Union intersect(const Union &a,const Union &b) {
    Union out;
    std::size_t i=0,j=0;
    while (i<a.size() && j<b.size()) {
        auto x=a[i],y=b[j];
        append(out,{std::max(x.lo,y.lo),std::min(x.hi,y.hi)});
        if (x.hi<y.hi) ++i; else ++j;
    }
    return out;
}
// Forward 2 z' = r z + 243 t. Backward r z = 2 z' - 243 t.
// Clip before division to keep all rounded numerators nonnegative.
Union transition(const Union &a,int r,bool backward=false) {
    Union out;
    for (auto [l,h]:a) for (int t=-2;t<=1;++t) {
        Int x=backward ? 2*l-period*t : r*l+period*t;
        Int y=backward ? 2*h-period*t : r*h+period*t;
        Int den=backward ? r : 2;
        x=std::max(Int(0),x);
        y=std::min(period*den,y);
        if (x<y) out.push_back({x/den,(y+den-1)/den});
    }
    return combine(out);
}
int below(Int n) { return int(std::upper_bound(edge,edge+201,n)-edge-1); }
int above(Int n) { return int(std::lower_bound(edge,edge+201,n)-edge); }

// Remove visits and immediate grid certificates. For a fixed y,v cell,
// merge contiguous accepted u cells before intersecting over q.
Union possible(Range q,int x) {
    Union good[243];
    Union removed{{period-5*q.lo/4,period-(q.hi+3)/4}};
    for (int j=0;j<180;++j) {
        Int l=edge[j]*S/320,h=edge[j+1]*S/320;
        int a=std::max(0,below(1280*l/q.hi));
        int b=std::min(200,above((1280*h+q.lo-1)/q.lo));
        if (a>=b) continue;
        for (int y=1;y<243;++y) if (y%3) {
            for (int i=a;i<b;) {
                if (!(table[i][j][y]>>x&1)) { ++i; continue; }
                int start=i;
                while (i<b && (table[i][j][y]>>x&1)) ++i;
                // v uses [lo,hi), so z=y-v uses (y-hi,y-lo].
                append(good[y],{std::max(l,(q.hi*edge[start]+1279)/1280),
                                std::min(h,q.lo*edge[i]/1280)});
            }
        }
    }
    for (int y=1;y<243;++y) for (auto [l,h]:good[y]) {
        removed.push_back({S*y-h,S*y-l});
        if (S*y<h) removed.push_back({S*y-h+period,S*y-l+period});
    }
    Union bad;
    Int pos=0;
    for (auto [l,h]:combine(removed)) {
        if (l>=period) break;
        append(bad,{pos,l});
        pos=std::max(pos,h);
    }
    append(bad,{pos,period});
    return bad;
}
std::array<Range,horizon> ratio;
std::array<int,horizon> multiplier;
std::array<Union,horizon> survivors;

bool first_pass(int x) {
    Union active{{0,period}};
    for (int j=0;j<horizon;++j) {
        survivors[j]=intersect(active,possible(ratio[j],x));
        if (survivors[j].empty()) return true;
        active=transition(survivors[j],multiplier[j]);
    }
    for (int j=horizon-2;j>=0;--j)
        survivors[j]=intersect(survivors[j],transition(survivors[j+1],multiplier[j],true));
    return false;
}

// Given a prefix x' = P(x+1) - (W+1)/2, require a common y for all
// z in (l,h], q and P in their enclosures, and every child cell.
// p and w store P and W scaled by D. If P varies, 0 <= W <= P.
struct Prefix { Range p; int x; Int w; };
bool covers(Int l,Int h,Range q,Prefix prefix) {
    auto [p,x,w]=prefix;
    check(p.lo>=D && w<=p.lo && (p.lo==p.hi || w>=0));
    for (int y=int(l/S)+1;y<=int(h/S)+18;++y) if (y%3) {
        Int a=y*S-h,b=y*S-l;   // [a,b) encloses S*(y-z)
        if (a<0) continue;
        Wide vl=2*Wide(a)*p.hi-Wide(q.hi)*(p.hi-w);
        if (vl<=0) continue;
        Wide vh=2*Wide(b)*p.lo-Wide(q.lo)*(p.lo-w);
        Wide ul=Wide(q.hi)*w+Wide(2*a-q.hi)*(2*a>=q.hi?p.lo:p.hi);
        if (ul<=0) continue;
        Wide uh=Wide(q.lo)*w+Wide(2*b-q.lo)*(2*b>=q.lo?p.hi:p.lo);
        if (uh>32*Wide(q.lo)*D) break;
        int i0=below(Int(640*ul/(Wide(q.hi)*D)));
        int i1=above(Int((640*uh+Wide(q.lo)*D-1)/(Wide(q.lo)*D)));
        if (i0<0 || i1>200) continue;
        int j0=below(Int(320*vl/(2*Wide(p.hi)*S)));
        int j1=above(Int((320*vh+2*Wide(p.lo)*S-1)/(2*Wide(p.lo)*S)));
        if (j0<0 || j1>180) continue;
        check(i0<i1 && j0<j1);
        bool ok=true;
        for (int i=i0;i<i1 && ok;++i) for (int j=j0;j<j1;++j)
            if (!(table[i][j][y%243]>>x&1)) { ok=false; break; }
        if (ok) return true;
    }
    return false;
}
void refine(Union &v,Int l,Int h,Range q,Prefix prefix) {
    if (covers(l,h,q,prefix)) return;
    if (h-l<=S/64) { append(v,{l,h}); return; }
    Int m=(l+h)/2;
    refine(v,l,m,q,prefix);
    refine(v,m,h,q,prefix);
}
Union remove(const Union &a,Range q,Prefix prefix) {
    Union out;
    for (auto [l,h]:a) refine(out,l,h,q,prefix);
    return out;
}
std::vector<Prefix> prefixes;

// At most 15 low-bit slots here. The supplied representative has another
// six bits, so the residue of each prefix endpoint is determined.
void generate(int n,int j,Int x,Int w=D,Int p=D) {
    if (j>0 && D<=p && p<=25*D) prefixes.push_back({{p,p},int(x%64),w});
    if (j==n) return;
    for (Int r=x%2?3:1;r<=27;r*=9) if (p*r/2<=(25*D<<(n-j-1))) {
        check((r*(2*x+1)-1)%4==0 && (r*w-D)%2==0 && (p*r)%2==0);
        generate(n,j+1,(r*(2*x+1)-1)/4,(r*w-D)/2,p*r/2);
    }
}

int runs=0;
bool run(Range p={0,0},int x=-1) {
    ++runs;
    Union active{{0,period}};
    for (int j=0;j<horizon;++j) {
        auto q=ratio[j];
        Union v=intersect(active,survivors[j]);
        if (x>=0) {
            // The long signed prefix, with optional extra ordinary D.
            v=remove(v,q,{p,x,D});
            if (!v.empty()) {
                Range half{p.lo/2,(p.hi+1)/2};
                Union left=remove(v,q,{half,x/2,0});
                Union right=remove(v,q,{half,x/2+32,0});
                left.insert(left.end(),right.begin(),right.end());
                v=combine(left);  // retain both possible lifts
            }
        }
        for (auto f:prefixes) {
            if (v.empty()) break;
            v=remove(v,q,f);
        }
        if (v.empty()) return true;
        active=transition(v,multiplier[j]);
    }
    return false;
}
bool split_long(Range p,int x) {
    if (run(p,x)) return true;
    if (p.hi-p.lo<=D/256) return false;
    Int middle=(p.lo+p.hi)/2;
    return split_long({p.lo,middle},x) && split_long({middle,p.hi},x);
}
bool short_run(int m,int w=1,int bits=1) {
    prefixes.clear();
    generate(m+bits-6,0,(w<<m)-1);
    if (run()) return true;
    if (bits>=12) return false;
    return short_run(m,w,bits+1) && short_run(m,w+(1<<bits),bits+1);
}
void verify(int low,int high) {
    ratio[0]={low*S/100000,Int((high*S+99999)/100000)};
    for (int j=0;j<horizon;++j) {
        auto q=ratio[j];
        check(q.lo*4>S && q.hi<=S);
        int r=q.hi*3*100000>=2*S*99999 ? 1 : 3;
        multiplier[j]=r;
        if (j+1<horizon) ratio[j+1]={r*q.lo/2,(r*q.hi+1)/2};
    }
    runs=0;
    for (int x:{7,15,23,27,31,39,47,55,59,63}) {
        if (first_pass(x)) continue;
        if (x!=63) {
            for (int v:{x,x+64}) {
                prefixes.clear();
                generate(1,0,v);
                check(run());
            }
            continue;
        }
        for (int m=6;m<=9;++m) check(short_run(m));
        prefixes.clear();
        generate(4,0,1023);
        for (int y=0;y<64;y+=2) check(split_long({2*D,13*D/2},y));
    }
    std::cout<<"Anchor "<<low<<".."<<high<<" (1e-5 units), prefix passes "<<runs<<". PASS"<<std::endl;
}

// The arcs [0.936,0.99999]*2^j up to powers of 3 cover the positive
// reals. Sort 2^j / 3^floor(log_3(2^j)) with common denominator 3^18.
void net() {
    Int power=1;
    for (int j=0;j<18;++j) power*=3;
    Int v=power;
    std::vector<Int> points;
    for (int j=0;j<=18;++j) {
        points.push_back(v);
        v*=2;
        if (v>=3*power) { check(v%3==0); v/=3; }
    }
    std::sort(points.begin(),points.end());
    points.push_back(3*power);
    for (int j=0;j<19;++j) check(points[j+1]*93600<=points[j]*99999);
}
} // namespace

int main(int argc,char **argv) {
    check(argc==2);
    std::ifstream in(argv[1],std::ios::binary);
    in.read(reinterpret_cast<char*>(table),sizeof(table));
    check(bool(in) && in.peek()==std::char_traits<char>::eof());
    // Decode the export's little-endian 64-bit masks on all hosts.
    Bits one=1;
    if (!*reinterpret_cast<unsigned char*>(&one)) {
        for (auto &m:table) for (auto &v:m) for (auto &t:v) t=__builtin_bswap64(t);
    }
    for (int i=0;i<=200;++i) edge[i]=(20+i%20)<<(i/20);
    net();
    verify(93600,94000);
    verify(94000,96000);
    verify(96000,98000);
    verify(98000,99999);
}
