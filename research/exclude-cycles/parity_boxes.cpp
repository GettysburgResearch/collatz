// Finite certificate for Parity.md. Run under check_parity.py with g++.
// All counts use integers. The driver supplies certified upper weights.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

#ifdef NDEBUG
#error This verifier requires assertions.
#endif

namespace {
constexpr int n = 12;
constexpr int Q = 1 << n;
constexpr int L = 6;
constexpr int a[] = {0,26,26,27,28,30,30};
constexpr int b[] = {0,36,33,34,35,36,36};
constexpr int s[] = {0,3,2,2,2,2,2};
using U64 = std::uint64_t;
__extension__ typedef unsigned __int128 U128;

struct Point {
    int x, odds, change;
};
using Set = std::vector<Point>;
struct Table {
    int low;
    std::vector<U64> val;
};
Table weights[L+1];
Set slices[L][Q/2+1];
int active[L][Q/2+1];
U128 cost[L+1], maximum[L+1];
int cases = 0;

U128 multiply(U128 x, U128 y) {
    U128 z;
    assert(!__builtin_mul_overflow(x, y, &z));
    return z;
}
std::string decimal(U128 x) {
    std::string z;
    do { z.push_back('0' + x%10); x/=10; } while (x);
    std::reverse(z.begin(),z.end());
    return z;
}

// At depth r each surviving origin is marked with sums over 2^r
// vertices. The label change counts final forced bits minus initial ones.
void visit(const Set& points, int q, int r, int last, int rep, int mult) {
    if (r) {
        const auto& w = weights[r];
        U64 mass = 0;
        for (auto t : points) {
            int i = a[r]*t.odds - b[r]*t.change - w.low;
            assert(i>=0 && i<int(w.val.size()));
            assert(!__builtin_add_overflow(mass,w.val[i],&mass));
        }
        U128 z = U128(mass)*mass;
        if (s[r]==3) z=multiply(z,mass);
        assert(!__builtin_add_overflow(cost[r],multiply(z,mult),&cost[r]));
    }
    if (r==L) return;
    // Up to sign and permutation take 0 <= d_1 <= ... <= d_r <= q/2.
    int used=0;
    auto add = [&](int d, Point x, Point y) {
        auto& row = slices[r][d];
        if (row.empty()) active[r][used++]=d;
        row.push_back({x.x,x.odds+y.odds,x.change+y.change});
    };
    for (int i=0; i<int(points.size()); ++i) {
        auto x=points[i];
        if (!last) add(0,x,x);
        for (int j=i+1; j<int(points.size()); ++j) {
            auto y=points[j];
            int d=(x.x-y.x+q)%q;
            if (last<=d && 2*d<=q) add(d,x,y);
            if (last<=q-d && q<=2*d) add(q-d,y,x);
        }
    }
    for (int i=0; i<used; ++i) {
        int d=active[r][i];
        auto& row=slices[r][d];
        int repeats = d==last ? rep+1 : 1;
        int factor = mult * (r+1) * ((d && 2*d!=q) ? 2 : 1);
        assert(factor%repeats==0);
        visit(row,q,r+1,d,repeats,factor/repeats);
        row.clear();
    }
}

// A fresh odd letter has length 1 or 2 as prescribed by its label.
// A fresh even letter always has length 2. A forced initial bit is
// zero and is stripped before the homogeneous box count.
void check(int f, int labels) {
    int m=n-f, q=1<<m;
    Set points;
    for (int x0=0; x0<q; ++x0) {
        int used=0,j=0,x=x0;
        while (j<m) {
            int g=2;
            if (x&1) {
                g=1+((labels>>used)&1);
                ++used;
                x=3*x+1;
            }
            if (j+1<m && x% (1<<g)) break;
            x>>=g;
            j+=g;
        }
        if (j>=m) points.push_back({x0,used,j-m-f});
    }
    std::fill(cost,cost+L+1,U128(0));
    visit(points,q,0,0,0,1);
    for (int r=1;r<=L;++r)
        maximum[r]=std::max(maximum[r],cost[r]);
    ++cases;
}
void enumerate(int f,int left,int count,int labels) {
    if (left<=0) { check(f,labels); return; }
    enumerate(f,left-1,count+1,labels);
    enumerate(f,left-2,count+1,labels+(1<<count));
}
}

int main() {
    for (int r=1;r<=L;++r) {
        auto& w=weights[r];
        w.low= -b[r]*(1<<r);
        int high=(a[r]*n+b[r])*(1<<r);
        w.val.resize(high-w.low+1);
        for (auto& t : w.val) assert((std::cin>>t) && t>0);
    }
    enumerate(0,n,0,0);
    enumerate(1,n-1,0,0);
    assert(cases==610);
    for (int r=1;r<=L;++r)
        std::cout<<r<<" "<<decimal(maximum[r])<<"\n";
}
