// Exact certificate generator for no adjacent edited slots.
// See Separated.md. Build with c++ -O3 -std=c++17 separated.cpp -o separated.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {
using Bits = std::uint64_t;
using Int = std::int64_t;
constexpr int X=64, Y=243, dx=20, dy=20, nx=200, ny=180;
constexpr int sx=32*dx, sy=16*dy, base=288, p3[]={1,3,9,27};
constexpr int units=162, rows=units+27;
constexpr Bits all = ~Bits(0);
constexpr Bits bit(int x) { return Bits(1)<<x; }
constexpr int id(int i,int j) { return i*ny+j; }
void require(bool v) { if (!v) throw std::runtime_error("certificate failure"); }

// An external edit on the right matters only at y = 2 modulo 9.
int row(int y,bool right) {
    require(0<=y && y<Y && y%3);
    return right && y%9==2 ? units+y/9 : y-y/3-1;
}
using Lines = std::array<Bits,rows>;
using Cell = std::array<Lines,2>; // indexed by the external left edit
std::vector<Cell> table(nx*ny);

// Geometry from ../grid/slots.cpp. Each range is half-open.
int edge(int i, int mesh) { return (mesh+i%mesh) << (i/mesh); }
int d(int i) { return edge(i,dx); }
int f(int j) { return edge(j,dy); }
struct Range { int lo=0,hi=0; };
Range cover(int (*at)(int), int n, Int a, Int b, Int c, Int e) {
    require(b>0 && e>0);
    if (a<at(0)*b || c>at(n)*e) return {};
    int l=0,h=n;
    while (at(l+1)*b<=a) ++l;
    while (at(h-1)*e>=c) --h;
    require(0<=l && l<h && h<=n);
    return {l,h};
}
struct Box {
    Range i,j;
    bool valid() const { return i.lo<i.hi && j.lo<j.hi; }
};
Lines common(Box b,int left) {
    Lines out{};
    if (!b.valid()) return out;
    out.fill(all);
    for (int i=b.i.lo;i<b.i.hi;++i) for (int j=b.j.lo;j<b.j.hi;++j) {
        const auto &v=table[id(i,j)][left];
        for (int y=0;y<rows;++y) out[y]&=v[y];
    }
    return out;
}

// Base exclusions. Remove a first digit, including the left guard test.
bool fits(int p,int q,int c,bool left,bool right) {
    if (c < -1) return false;
    if (p==1) return c==-1 && (q>2 || !left || !right);
    if (q==2 || c%2==0) return false;
    for (int k=0;k<=3 && p3[k]<=p;++k) {
        if (left && k>=2) continue;
        int r=p/p3[k];
        if (fits(r,q/2,(c-r)/2,k>=2,right)) return true;
    }
    return false;
}
[[maybe_unused]] void initialize() {
    for (auto &m:table) for (auto &v:m) v.fill(all);
    for (int p=1;p<=32*base;p*=3) for (int q=2;q<=16*base;q*=2) {
        for (int c=1;c<=base;c+=2) {
            if (32*c<p || 16*c<q || c>=32*p || c>=32*q) continue;
            if (p>1 && c%3==0) continue;
            int i=0,j=0;
            while (d(i+1)*p<=sx*c) ++i;
            while (f(j+1)*q<=sy*c) ++j;
            require(i<nx && j<ny);
            Bits bad=0;
            for (int x=0;x<X;++x)
                if ((p*(2*x+1)+c)%std::min(2*X,q)==0) bad|=bit(x);
            for (int l=0;l<2;++l) for (int r=0;r<2;++r) {
                if (fits(p,q,c,l,r)) continue;
                for (int y=1;y<Y;++y)
                    if (y%3 && (!r || y%9==2) && (q*y-c)%std::min(p,Y)==0)
                        table[id(i,j)][l][row(y,r)]&=~bad;
            }
        }
    }
}

// A prefix word maps x to z by 2*d*z = p*(2*x+1)+h.
// For each byte of the child mask tabulate inverse images for all 8 lifts.
using Lifts = std::array<Bits,8>;
struct Word {
    int p,d,h;
    bool first,last;
    Lifts pull[8][256]{};
};
std::vector<Word> words;
void prefixes(int m=0,int p=1,int den=1,int h=-1,bool first=false,bool last=false) {
    if (m) {
        require(33*den+h <= 3*base);
        words.emplace_back();
        auto &w=words.back();
        w.p=p; w.d=den; w.h=h; w.first=first; w.last=last;
        for (int t=0;t<8;++t) for (int x=0;x<X;++x) {
            int v=p*(2*(x+t*X)+1)+h;
            if (v%(2*den)) continue;
            int z=(v/(2*den))%X;
            for (int b=0;b<256;++b)
                if (b>>(z%8)&1) w.pull[z/8][b][t]|=bit(x);
        }
    }
    if (m==3) return;
    for (int k=0;k<=3;++k) if (!last || k<2)
        prefixes(m+1,p*p3[k],den*2,p3[k]*h+(p3[k]-1)*den,m?first:k>=2,k>=2);
}

// For each target lift store the child row required by each legal suffix.
struct Suffix {
    int parent;
    std::vector<std::array<int,4>> child;
};
std::vector<Suffix> suffixes;
void targets() {
    for (int y=1;y<Y;++y) if (y%3) for (int r=0;r<2;++r) if (!r || y%9==2) {
        int max_k=r ? 1 : 3;
        Suffix s{row(y,r),{}};
        for (int t=0;t<p3[max_k];++t) {
            std::array<int,4> child{-1,-1,-1,-1};
            for (int k=0;k<=max_k;++k) {
                int p=p3[k], v=4*(y+t*Y)+1-p;
                if (v%(2*p) || v/(2*p)%3==0) continue;
                child[k]=row((v/(2*p))%Y,k>=2);
            }
            if (std::find(s.child.begin(),s.child.end(),child)==s.child.end())
                s.child.push_back(child);
        }
        suffixes.push_back(s);
    }
}

struct Link { int word; Box box; };
struct Moves { std::vector<Link> pre; Box post[4]; std::vector<int> parents; };
std::vector<Moves> moves(nx*ny);
void record(int z,Box b) {
    if (!b.valid()) return;
    for (int i=b.i.lo;i<b.i.hi;++i) for (int j=b.j.lo;j<b.j.hi;++j)
        moves[id(i,j)].parents.push_back(z);
}
void geometry() {
    for (int i=0;i<nx;++i) for (int j=0;j<ny;++j) {
        int z=id(i,j);
        for (int a=0;a<int(words.size());++a) {
            const auto &w=words[a];
            Int p=w.p, den=w.d, h=w.h;
            Int l=p*d(i)-sx*(h+den), r=p*d(i+1)-sx*(h+den);
            if (l<=0) continue;
            Box b={cover(d,nx,l,den,r,den),cover(f,ny,f(j)*l,p*d(i),f(j+1)*r,p*d(i+1))};
            if (b.valid()) { moves[z].pre.push_back({a,b}); record(z,b); }
        }
        for (int k=0;k<=3;++k) {
            Int p=p3[k], c=f(j), e=f(j+1);
            Int l=4*c-(p-1)*sy, r=4*e-(p-1)*sy;
            if (l<=0) continue;
            Box b={cover(d,nx,d(i)*l,4*c,d(i+1)*r,4*e),cover(f,ny,l,2*p,r,2*p)};
            moves[z].post[k]=b;
            record(z,b);
        }
    }
}

bool prune(int z) {
    auto &m=table[z];
    if (std::none_of(m[0].begin(),m[0].end(),[](Bits b){return b!=0;}) &&
        std::none_of(m[1].begin(),m[1].end(),[](Bits b){return b!=0;})) return false;
    Lifts pre[2][rows]{};
    for (auto link:moves[z].pre) {
        const auto &w=words[link.word];
        auto lines=common(link.box,w.last);
        for (int y=0;y<rows;++y) if ((m[0][y] || m[1][y]) && lines[y]) {
            auto &dest=pre[w.first][y];
            for (int j=0;j<8;++j) {
                const auto &bits=w.pull[j][(lines[y]>>(8*j))&255];
                for (int t=0;t<8;++t) dest[t]|=bits[t];
            }
        }
    }
    bool changed=false;
    for (int l=0;l<2;++l) {
        Lines post[4];
        for (int k=0;k<4;++k) post[k]=common(moves[z].post[k],l);
        for (const auto &s:suffixes) {
            int y=s.parent;
            if (!m[l][y]) continue;
            Bits ok=all;
            for (int t=0;t<8;++t) ok&=pre[0][y][t]|pre[!l][y][t];
            Bits rest=m[l][y]&~ok;
            if (rest) {
                Bits via=rest;
                for (const auto &child:s.child) {
                    Bits v=0;
                    for (int k=0;k<4;++k) if (child[k]>=0) v|=post[k][child[k]];
                    via&=v;
                    if (!via) break;
                }
                if (via!=rest) { m[l][y]&=ok|via; changed=true; }
            }
        }
    }
    return changed;
}
[[maybe_unused]] void solve() {
    std::vector<unsigned char> dirty(nx*ny,1);
    for (int r=0;;++r) {
        bool changed=false;
        for (int i=0;i<nx;++i) for (int j=0;j<ny;++j) {
            int z=id((r&1)?i:nx-1-i,(r&2)?j:ny-1-j);
            if (!dirty[z]) continue;
            dirty[z]=0;
            if (prune(z)) {
                changed=true;
                for (int p:moves[z].parents) dirty[p]=1;
            }
        }
        if (!changed) { std::cout<<"Sweeps: "<<r+1<<std::endl; break; }
    }
    // Full final check independent of the dirty-set optimization.
    for (int z=0;z<nx*ny;++z) require(!prune(z));
}
int ordinary(int x) { return x%2 ? (3*x+1)/2 : x/2; }
[[maybe_unused]] void finish() {
    Bits reached=0;
    for (int i=0;i<nx;++i) {
        Bits mask=all;
        for (int j=0;j<dy;++j) for (int y=0;y<units;++y)
            mask&=table[id(i,j)][0][y];
        reached|=mask;
    }
    for (int x=0;x<256;++x) {
        int t=ordinary(x), et=ordinary(9*t+2);
        require(reached & (bit(x%64)|bit(t%64)|bit(et%64)));
    }
    std::uint64_t count=0;
    for (const auto &m:table) for (const auto &v:m)
        for (Bits b:v) for (;b;b&=b-1) ++count;
    std::cout<<"States: "<<count<<", entrance: "<<std::hex<<reached<<". PASS\n";
}
} // namespace
#ifndef SEPARATED_TABLE_ONLY
int main(int argc,char** argv) {
    initialize();
    prefixes();
    targets();
    geometry();
    solve();
    finish();
    if (argc==2 && std::string(argv[1])=="--export") {
        std::ofstream out("separated.bin",std::ios::binary);
        for (const auto &m:table) for (const auto &v:m) for (Bits b:v)
            for (int k=0;k<8;++k) out.put(char((b>>(8*k))&255));
        out.close();
        require(bool(out));
    }
}
#endif
