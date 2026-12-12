// Exact finite check for Pointwise63Carry.md. Compile with a C++17 compiler
// supporting unsigned __int128, e.g. g++ -O3 -std=c++17 Pointwise63Carry.cpp
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <utility>
#include <vector>

namespace {
using U64 = std::uint64_t;
using U128 = __uint128_t;
constexpr int M=16, H=M/2;
constexpr U64 scale=U64(1)<<48;
constexpr U64 bound=1599*scale;
using Row=std::array<int,4>;

void verify(bool ok) {
  if (!ok) { std::fputs("Verification failed\n",stderr); std::abort(); }
}

// An entry is a unit modulo M and one of three trailing-run states.
int pack(int u,int a) { return 3*(u/2)+a; }
int unit(int x) { return 2*(x/3)+1; }
int run(int x) { return x%3; }
int inverse(int u) {
  for(int v=1;v<M;v+=2) if(u*v%M==1) return v;
  std::abort();
}

// Permute the four coordinates, and scale by a common odd unit.
// Return the multiplier too, since the residual must be scaled with the row.
std::pair<Row,int> canonical(Row s) {
  std::pair<Row,int> best{};
  for(int j=0;j<4;++j) {
    const int v=inverse(unit(s[j]));
    Row t;
    for(int k=0;k<4;++k) t[k]=pack(unit(s[k])*v%M,run(s[k]));
    std::sort(t.begin(),t.end());
    auto choice=std::make_pair(t,v);
    if(j==0 || choice<best) best=choice;
  }
  return best;
}

// For every cell store eight moves for each of the two possible lifts.
struct Edge { int next; U64 weight; };
using Cell=std::array<Edge,16>;
std::vector<Cell> build() {
  std::map<Row,int> ids;
  for(int a=0;a<3;++a)
    for(int b=a;b<3*H;++b)
      for(int c=b;c<3*H;++c)
        for(int d=c;d<3*H;++d) {
          Row s={a,b,c,d};
          if(canonical(s).first==s) ids.emplace(s,int(ids.size()));
        }
  verify(ids.size()==2226);
  std::vector<Cell> T(ids.size()*H);
  for(const auto& [s,i]:ids) {
    int count[2]={};
    for(int mask=0;mask<16;++mask) {
      Row t;
      int delta=0,hits=0;
      U64 weight=1;
      for(int k=0;k<4;++k) {
        const bool bit=(mask>>k)&1;
        int u=unit(s[k]),a=run(s[k]);
        if(bit) {
          weight*=15;
          if(a==2) ++hits;
          u=u*inverse(3)%M;
          delta+=u;
        }
        t[k]=pack(u,bit?std::min(2,a+1):0);
      }
      // At most 15^4 times 2^48, strictly below 2^64.
      weight<<=12*(4-hits);
      auto [next,mul]=canonical(t);
      const int j=ids.at(next);
      const int place=count[delta%2]++;
      verify(place<8);
      for(int r=delta%2;r<M;r+=2) {
        const int y=mul*((r+delta)/2)%H;
        T[i*H+(r%H)][place+8*(r/H)]={j*H+y,weight};
      }
    }
    verify(count[0]==8 && count[1]==8);
  }
  return T;
}
}

int main() {
  const auto T=build();
  std::vector<U64> V(T.size(),1);
  for(int step=1;step<=600;++step) {
    auto W=V;
    for(std::size_t i=0;i<T.size();++i) {
      for(int lift=0;lift<2;++lift) {
        U128 sum=0;
        // Eight terms, each below 2^64 times 2^20.
        for(int b=0;b<8;++b) {
          const Edge& edge=T[i][8*lift+b];
          sum+=U128(edge.weight)*V[edge.next];
        }
        U128 need=(sum+bound-1)/bound;
        verify(need<=U128(1)<<20);
        W[i]=std::max(W[i],U64(need));
      }
    }
    if(W==V) {
      std::printf("Verified %zu cells at round %d, largest label %llu\n",
        T.size(),step,(unsigned long long)*std::max_element(V.begin(),V.end()));
      return 0;
    }
    V.swap(W);
  }
  std::fputs("No certificate reached\n",stderr);
  return 1;
}
