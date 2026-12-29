// Midpoint cover for the independent replay of Balance and the
// separated-slot variant. Include once in a single translation unit.
#pragma once
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>

namespace cut {
using I=std::int64_t;
using M=std::uint64_t;
constexpr M ALL=~M(0);
constexpr int U=200,V=180,A=U*V,T=162;
using Row=std::array<M,T>;
using Array=std::vector<Row>;
Array goal(A),seed(A);

void check(bool ok) {
    if (!ok) throw std::runtime_error("balance replay assertion failed");
}

int unit(int i) { return i+1+i/2; }
int pos(int y) { return y-y/3-1; }
I edge(int i) { return I(20+i%20)<<(i/20); }

// Cells indexed by the binary octave and position within it.
int cell(I n,I d,bool upper=false) {
    if (n<20*d+int(upper)) return -1;
    int t=int((n-int(upper))/d), oct=0;
    while (t>=40) { t/=2; ++oct; }
    return 20*oct+t-20;
}

struct Box {
    int i,I1,j,J1;
    bool good() const { return 0<=i && I1<U && 0<=j && J1<V; }
};

using Left=std::array<M,81>;
using Right=std::array<M,27>;
std::vector<Left> left;
std::vector<Right> right;
M perm[64][8][256];

void permutations() {
    // Inverse image of an arbitrary bit set under x -> k*x mod 64.
    for (int k=0;k<64;k++) for (int x=0;x<64;x++) {
        int r=k*x%64;
        for (int c=0;c<256;c++) if ((c>>(r%8))&1)
            perm[k][r/8][c]|=M(1)<<x;
    }
}

M inverse(M mask,int k,int w) {
    if (!mask || mask==ALL) return mask;
    w&=63;
    if (w) mask=(mask>>w)|(mask<<(64-w));
    M m=0;
    for (int j=0;j<8;j++) m|=perm[k&63][j][(mask>>(8*j))&255];
    return m;
}

template<class R> R common(const std::vector<R> &grid,Box b) {
    R mask=grid[b.i*V+b.j];
    for (int i=b.i;i<=b.I1;i++)
        for (int j=b.j+(i==b.i);j<=b.J1;j++) {
            auto &row=grid[i*V+j];
            for (std::size_t h=0;h<mask.size();h++) mask[h]&=row[h];
        }
    return mask;
}

// One still-possible seed per record. q[l] gives the unsolved
// residues C mod 64 at C=l mod Z, where F=2^r C+s.
struct Record { int x,y; M q[81]; };
std::array<Record,64*18> bank[16];
constexpr int first[]={1,1,1,3,3,9,27,27,81,243,243,729,729,2187,6561,6561};
constexpr int mod[]={81,81,81,27,27,9,3,3,1,1,1,1,1,1,1,1};

// The factor list is first[r] times powers of three. At r=0
// also allow powers of two. For all of them 81 divides k*mod[r].
struct Midpoint {
    int i,j,t;
    int depth=10;
    Right good{};

    void erase(int r,int &n,int k,int w,Box a,Box b) {
        // For each target group, take the inverse image of the source
        // mask of the second child under C -> k*C+w modulo 64.
        Right binary=common(right,b);
        bool any=false;
        for (int y=0;y<27;y++) {
            binary[y]=inverse(binary[y],k,w);
            any|=binary[y]!=0 && good[y]!=0;
        }
        if (!any) return;
        // For each C class, find sources valid on the first child.
        auto ternary=common(left,a);
        M allowed[81],some=0;
        for (int l=0;l<mod[r];l++) {
            allowed[l]=ternary[(k*l+w)%81];
            some|=allowed[l];
        }
        auto &records=bank[r];
        for (int z=0;z<n && some;z++) {
            auto &rec=records[z];
            M kill=binary[rec.y], bit=M(1)<<rec.x;
            if (!kill || !(some&bit)) continue;
            M live=0;
            for (int l=0;l<mod[r];l++) {
                if (allowed[l]&bit) rec.q[l]&=~kill;
                live|=rec.q[l];
            }
            if (!live) { --n; records[z]=records[n]; --z; }
        }
    }

    void descend(int r,int s,int n) {
        // V in [p,q]/B and H in [f,g]/B.
        int E=1<<r;
        I B=720000LL*E;
        check(0<=s && s<E);
        for (int k0=first[r];n && 7*k0<68*E;k0*=3) {
            for (int k=k0;n && 7*k<68*E;k*=2) {
                if (r && k!=k0) break;
                check((k*mod[r])%81==0 && k<=330000);
                // D in [3.5,3.5001], theta in [t,t+1]/72.
                I f=2520000LL*k, g=f+72*k;
                I L=10000LL*k*(72*s+t), D=10000LL*k;
                for (int w=int((L+D)/B)+1;n;w++) {
                    I q=w*B-L, p=q-D;
                    if (2*(f-q)<=B) break;
                    check(p>0);
                    I lo=2*(f-q)-B, hi=2*(g-p)-B;
                    Box a={cell(edge(i)*p,g),cell(edge(i+5)*q,f),
                           cell(320*p,B),cell(320*q,B)};
                    if (!a.good()) continue;
                    Box b={cell(640*lo,B),cell(640*hi,B),
                           cell(edge(j)*lo,2*f),cell(edge(j+5)*hi,2*g)};
                    if (b.good()) erase(r,n,k,w,a,b);
                }
            }
        }
        auto &records=bank[r];
        if (r==depth) {
            for (int z=0;z<n;z++) good[records[z].y]&=~(M(1)<<records[z].x);
            return;
        }
        // Direct inverse image under C=2 C'+bit, separately modulo
        // 64 and modulo Z. Merge classes if the next Z is smaller.
        for (int bit=0;bit<2;bit++) {
            int m=0;
            for (int z=0;z<n;z++) {
                auto &a=records[z];
                if (!(good[a.y]>>a.x&1)) continue;
                auto &b=bank[r+1][m];
                b.x=a.x; b.y=a.y;
                M live=0;
                for (int l=0;l<mod[r+1];l++) {
                    M mask=0;
                    for (int l0=l;l0<mod[r];l0+=mod[r+1])
                        mask|=a.q[(2*l0+bit)%mod[r]];
                    b.q[l]=inverse(mask,2,bit);
                    live|=b.q[l];
                }
                if (live) ++m;
            }
            if (m) descend(r+1,s+bit*E,m);
        }
    }

    void solve() {
        check(depth>=0 && depth<=15);
        for (int x=i;x<i+5;x++) for (int y=j;y<j+5;y++)
            for (int h=0;h<T;h++) good[unit(h)%27]|=goal[x*V+y][h];
        // Failure on any theta interval removes the candidate.
        for (t=71;t>=0;--t) {
            int n=0;
            for (int y=0;y<27;y++) for (int x=0;x<64;x++) if (good[y]>>x&1) {
                auto &a=bank[0][n++];
                a.x=x; a.y=y;
                std::fill_n(a.q,81,ALL);
            }
            if (n) descend(0,0,n);
        }
        for (int x=i;x<i+5;x++) for (int y=j;y<j+5;y++)
            for (int h=0;h<T;h++) seed[x*V+y][h]=good[unit(h)%27]&goal[x*V+y][h];
    }
};

I mark() {
    for (int i=85;i<125;i+=5) {
        for (int j=45;j<90;j+=5) Midpoint{i,j,0}.solve();
        std::cout<<"row "<<i<<std::endl;
    }
    I total=0;
    for (auto &row:seed) for (M m:row) total+=__builtin_popcountll(m);
    std::cout<<"marks "<<total<<std::endl;

    left.clear(); left.shrink_to_fit();
    right.clear(); right.shrink_to_fit();
    return total;
}
} // namespace cut
