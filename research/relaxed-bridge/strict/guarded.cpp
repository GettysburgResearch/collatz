// Adapted from ../grid/slots.cpp. The allowed digits are 0,1,2,3.
// Adjacent pairs 23 and 33 are forbidden. See Guards.md.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <string>
#include <stdexcept>
#include <vector>

namespace {
using Bits = std::uint64_t;
using Int = std::int64_t;
constexpr int X = 64, Y = 243, dx = 20, dy = 20;
constexpr int nx = 10 * dx, ny = 9 * dy, sx = 32 * dx, sy = 16 * dy;
constexpr int max_k = 3, p3[] = {1,3,9,27};
constexpr int base = 32 * p3[max_k-1];
constexpr Bits all = ~Bits(0) >> (64-X);
// row[l][r][y] is a mask over the binary residues of x.
// l means the preceding digit was edited. r means the next digit is 3.
using Lines = std::array<Bits,Y>;
using Mask = std::array<std::array<Lines,2>,2>;
constexpr Bits bit(int x) { return Bits(1)<<x; }
void require(bool v) { if (!v) throw std::runtime_error("certificate failure"); }

// Half-open intervals with integer endpoints after scaling by sx or sy.
int edge(int i, int mesh) { return (mesh+i%mesh) << (i/mesh); }
int d(int i) { return edge(i,dx); }
int f(int j) { return edge(j,dy); }
struct Range {
    int lo=0, hi=0;
    bool valid() const { return lo<hi; }
};
// Cells hit between a lower closed and upper open rational endpoint.
Range cover(int (*edge_at)(int), int n, Int a, Int b, Int c, Int e) {
    require(b>0 && e>0);
    if (a<edge_at(0)*b || c>edge_at(n)*e) return {};
    int l=0,h=n;
    while (edge_at(l+1)*b<=a) ++l;
    while (edge_at(h-1)*e>=c) --h;
    require(0<=l && l<h && h<=n);
    return {l,h};
}
struct Box {
    Range i,j;
    bool valid() const { return i.valid() && j.valid(); }
};
Box child(int i, int j, int k, bool suffix) {
    Int p=p3[k], a=d(i), b=d(i+1), c=f(j), e=f(j+1);
    if (!suffix) {
        Int l=p*a-sx, h=p*b-sx;
        if (l<=0) return {};
        return {cover(d,nx,l,2,h,2), cover(f,ny,c*l,p*a,e*h,p*b)};
    }
    Int l=4*c-(p-1)*sy, h=4*e-(p-1)*sy;
    if (l<=0) return {};
    return {cover(d,nx,a*l,4*c,b*h,4*e), cover(f,ny,l,2*p,h,2*p)};
}

// For C = 2^(b+1)y - 3^a(2x+1), test membership by peeling the
// first slot. The parity condition at each step follows from integral
// endpoints, as explained in the accompanying proof.
bool representable(int p, int q, int c, bool left, bool right) {
    if (c < -1) return false;
    // Empty words and strings of zeros.
    if (p==1) return c==-1 && (q>2 || !left || !right);
    if (q==2 || c%2==0) return false;
    for (int k=0;k<=max_k && p3[k]<=p;++k) {
        if (left && k==3) continue;
        int r=p/p3[k];
        if (representable(r,q/2,(c-r)/2,k>=2,right)) return true;
    }
    return false;
}
constexpr int id(int i,int j) { return i*ny+j; }
std::vector<Mask> table(nx*ny);
void initialize() {
    for (auto &m:table) for (auto &l:m) for (auto &r:l)
        for (int y=1;y<Y;++y) if (y%3) r[y]=all;
    int failures=0;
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
                if (representable(p,q,c,l,r)) continue;
                for (int y=1;y<Y;++y) if (y%3 && (q*y-c)%std::min(p,Y)==0)
                    table[id(i,j)][l][r][y]&=~bad;
                ++failures;
            }
        }
    }
    std::cout<<"Base exclusions (p,q,c,l,r): "<<failures<<'\n';
}

// A byte table implements inverse images of x masks for each bit lift.
Bits pull[max_k+1][2][X/8][256]{};
std::vector<int> targets[max_k+1][Y];
void arithmetic() {
    for (int k=0;k<=max_k;++k) {
        const int p=p3[k];
        for (int t=0;t<2;++t) for (int x=k%2;x<X;x+=2) {
            int v=p*(2*(x+t*X)+1)-1;
            require(v%4==0);
            int z=(v/4)%X;
            for (int m=0;m<256;++m)
                if (m>>(z%8)&1) pull[k][t][z/8][m]|=bit(x);
        }
        for (int y=1;y<Y;++y) if (y%3) {
            int v=4*y+1-p;
            if (v%(2*p)) continue;
            int z=v/(2*p);
            require(z>=0);
            if (z%3==0) continue;
            for (int t=0;t<p;++t) targets[k][y].push_back((z+2*t*(Y/p))%Y);
        }
    }
}
struct Moves { Box pre[max_k+1], post[max_k+1]; };
std::vector<Moves> moves(nx*ny);
Lines common(Box box,int left,int right) {
    Lines out;
    out.fill(all);
    for (int i=box.i.lo;i<box.i.hi;++i)
        for (int j=box.j.lo;j<box.j.hi;++j) {
            const Lines &v=table[id(i,j)][left][right];
            for (int y=0;y<Y;++y) out[y]&=v[y];
        }
    return out;
}
bool prune(int z, int l, int r) {
    const auto &a=moves[z];
    auto &m=table[z][l][r];
    if (std::none_of(m.begin(),m.end(),[](Bits v){return v!=0;})) return false;
    Lines yes{},lo{},hi{};
    for (int k=0;k<=max_k;++k) {
        if (!(l && k==3) && a.pre[k].valid()) {
            Lines v=common(a.pre[k],k>=2,r);
            for (int y=1;y<Y;++y) if (m[y] && v[y]) {
                for (int j=0;j<X/8;++j) {
                    unsigned b=(v[y]>>(8*j))&255;
                    lo[y]|=pull[k][0][j][b];
                    hi[y]|=pull[k][1][j][b];
                }
            }
        }
        if (!(r && k>=2) && a.post[k].valid()) {
            Lines v=common(a.post[k],l,k==3);
            for (int y=1;y<Y;++y) if (m[y] && !targets[k][y].empty()) {
                Bits w=m[y];
                for (int t:targets[k][y]) w&=v[t];
                yes[y]|=w;
            }
        }
    }
    bool changed=false;
    for (int y=1;y<Y;++y) {
        Bits b=m[y] & (yes[y]|(lo[y]&hi[y]));
        if (b!=m[y]) { changed=true; m[y]=b; }
    }
    return changed;
}
void solve() {
    for (int i=0;i<nx;++i) for (int j=0;j<ny;++j) {
        auto &a=moves[id(i,j)];
        for (int k=0;k<=max_k;++k) {
            a.pre[k]=child(i,j,k,false);
            a.post[k]=child(i,j,k,true);
        }
    }
    for (int r=0;;++r) {
        bool changed=false;
        for (int i=0;i<nx;++i) for (int j=0;j<ny;++j)
            for (int l=0;l<2;++l) for (int t=0;t<2;++t)
                changed |= prune(id((r&1)?i:nx-1-i,(r&2)?j:ny-1-j),l,t);
        if (!changed) { std::cout<<"Sweeps: "<<r+1<<'\n'; return; }
    }
}
void finish() {
    std::uint64_t count=0;
    for (auto &m:table) for (auto &l:m) for (auto &r:l)
        for (Bits b:r) for (;b;b&=b-1) ++count;
    std::cout<<"Surviving states: "<<count<<'\n';
    Bits reached=0;
    for (int i=0;i<nx;++i) {
        Bits mask=all;
        for (int j=0;j<dy;++j) for (int y=1;y<Y;++y)
            if (y%3) mask&=table[id(i,j)][0][0][y];
        reached|=mask;
    }
    require(reached==all);
    std::cout<<"All "<<X<<" start residues covered for all unit target residues. PASS\n";
}
} // namespace
int main(int argc,char** argv) {
    initialize();
    arithmetic();
    solve();
    finish();
    if (argc==2 && std::string(argv[1])=="--export") {
        std::ofstream out("guards.bin",std::ios::binary);
        for (const auto &cell:table) for (const auto &l:cell) for (const auto &r:l)
            for (Bits v:r) for (int k=0;k<8;++k) out.put(char((v>>(8*k))&255));
        out.close();
        require(bool(out));
    }
}
