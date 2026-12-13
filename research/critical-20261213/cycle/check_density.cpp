// Exact six-copy contraction tests for DENSITY.md. No floating point.
// c++ -O3 -std=c++17 check_density.cpp -o /tmp/check_density
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
#include <utility>

namespace {
using Int = std::int64_t;

using Exponents = std::array<std::array<int,2>,3>;
using Permutation = std::array<int,3>;
constexpr int M=27, N=9, L=18, R=N*N;
constexpr Int cap=100000000;
std::array<int,L> unit;

void require(bool b) {
    if (!b) throw std::runtime_error("certificate failed");
}

// Most significant limb first, with a length prefix for comparison.
std::vector<int> powers(std::initializer_list<std::pair<int,int>> terms) {
    std::vector<int> digits{1};
    constexpr Int base=1000000000;
    for (auto [a,k] : terms) for (int i=0;i<k;i++) {
        Int carry=0;
        for (auto& d : digits) {
            Int n=Int(d)*a+carry;
            d=n%base;
            carry=n/base;
        }
        if (carry) digits.push_back(carry);
    }
    digits.push_back(digits.size());
    std::reverse(digits.begin(),digits.end());
    return digits;
}

struct Normal {
    Exponents exponents;
    Permutation permutation;
    int shift;
};

// Common shifts modulo 18, swaps within pairs and permutations of pairs.
// A lexicographic minimum starts with zero, so six shifts suffice.
Normal normalize(Exponents input) {
    Normal best{};
    best.exponents[0][0]=L;
    for (auto pair : input) for (int i : pair) {
        int shift=(L-i)%L;
        Exponents x=input;
        for (auto& h : x) {
            for (int& j : h) j=(j+shift)%L;
            std::sort(h.begin(),h.end());
        }
        Permutation p{0,1,2};
        std::sort(p.begin(),p.end(),[&](int a,int b) {
            return x[a]!=x[b] ? x[a]<x[b] : a<b;
        });
        Exponents y{x[p[0]],x[p[1]],x[p[2]]};
        if (y<best.exponents) best={y,p,shift};
    }
    return best;
}

using Lift = std::array<unsigned short,R>;
struct Edge { int row, lift; };
std::vector<Lift> lifts;
std::vector<std::array<Edge,64>> edges;

void build_graph() {
    unit[0]=1;
    for (int i=1;i<L;i++) unit[i]=2*unit[i-1]%M;
    require(2*unit[L-1]%M==1);
    for (int i=1;i<L;i++) require(unit[i]!=1);

    std::map<Exponents,int> states;
    for (int a=0;a<L;a++) for (int b=0;b<L;b++)
    for (int c=b;c<L;c++) for (int d=b;d<L;d++) for (int e=d;e<L;e++) {
        Exponents x{{{0,a},{b,c},{d,e}}};
        if (normalize(x).exponents==x) states.emplace(x,states.size());
    }
    require(states.size()==47170);
    edges.resize(states.size());
    std::map<std::array<int,6>,int> indices;

    for (const auto& [key,row] : states) for (int mask=0;mask<64;mask++) {
        auto x=key;
        int digit[3]={};
        for (int i=0;i<3;i++) for (int k=0;k<2;k++) {
            const int letter=1+((mask>>(2*i+k))&1);
            int& j=x[i][k];
            j=(j+L-letter)%L;
            digit[i]+=unit[j];
        }
        auto y=normalize(x);
        const auto& p=y.permutation;
        const int f=unit[(L-y.shift)%L]%N;
        const int a=(digit[0]-digit[2]+2*M)%M;
        const int b=(digit[1]-digit[2]+2*M)%M;
        std::array<int,6> code{p[0],p[1],p[2],f,a,b};
        auto [it,inserted]=indices.emplace(code,indices.size());
        if (inserted) {
            // Undo pair reordering, then the common unit. Each new
            // target modulo 9 gives one old target modulo 27.
            Lift table;
            std::array<bool,M*M> seen{};
            for (int r=0;r<R;r++) {
                int t[3]={};
                t[p[0]]=r/N;
                t[p[1]]=r%N;
                int i=(a+3*f*(t[0]-t[2])+M*M)%M;
                int j=(b+3*f*(t[1]-t[2])+M*M)%M;
                require(!seen[i*M+j]);
                seen[i*M+j]=true;
                table[r]=i*M+j;
            }
            lifts.push_back(table);
        }
        edges[row][mask]={states.at(y.exponents),it->second};
    }
    std::cout<<states.size()<<" rows, "<<lifts.size()<<" lift tables"<<std::endl;
}

void certify(int u, int v, int numerator, int millibits) {
    // R_pi=numerator/100000. Since u>=v, 1.585 bounds gamma from above.
    require(u>=v && numerator>=12500);
    require(powers({{numerator,1000},{u+v,6000}}) <
        powers({{2,millibits},{100000,1000},{u,2490},{v,3510}}));
    Int den=0, wt[64];
    for (int mask=0;mask<64;mask++) {
        wt[mask]=1;
        for (int i=0;i<6;i++) wt[mask]*=((mask>>i)&1)?v:u;
        den+=wt[mask];
    }
    require((__int128)cap*den+cap < (Int(1)<<62));
    std::vector<std::uint32_t> V(edges.size()*R,cap);
    std::vector<Int> W(V.size());
    for (int iter=0;iter<=80;iter++) {
        for (std::size_t i=0;i<edges.size();i++) {
            Int work[M*M]={};
            for (int mask=0;mask<64;mask++) {
                const auto& e=edges[i][mask];
                const auto& table=lifts[e.lift];
                const auto* in=&V[e.row*R];
                for (int r=0;r<R;r++) work[table[r]]+=wt[mask]*in[r];
            }
            auto* out=&W[i*R];
            std::fill(out,out+R,0);
            for (int g=0;g<M;g++) for (int h=0;h<M;h++) {
                auto& entry=out[(g%N)*N+h%N];
                entry=std::max(entry,work[g*M+h]);
            }
        }
        bool pass=true;
        for (std::size_t i=0;i<V.size();i++) {
            require(1<=V[i] && V[i]<=cap);
            if ((__int128)100000*W[i]>(__int128)den*numerator*V[i])
                pass=false;
        }
        if (pass) {
            std::cout<<"u="<<u<<" v="<<v<<" iteration="<<iter
                     <<" min="<<*std::min_element(V.begin(),V.end())
                     <<" max="<<*std::max_element(V.begin(),V.end())<<std::endl;
            return;
        }
        Int scale=(*std::max_element(W.begin(),W.end())+cap-1)/cap;
        require(scale>0);
        for (std::size_t i=0;i<V.size();i++) V[i]=W[i]/scale;
    }
    throw std::runtime_error("no contraction");
}
}
int main() {
    require(powers({{3,200}})<powers({{2,317}}));
    require(powers({{3,10000}})>powers({{2,15849}}));
    require(powers({{23,5}})>powers({{2,1},{20,5}}));
    build_graph();
    certify(1,1,13020,3060);
    certify(23,20,13035,3185);
}
