// Fixed-grid upper probabilities for a parity survival test.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>

using U = std::uint32_t;
using W = std::uint64_t;
using I = unsigned __int128;
using namespace std;

#ifdef NDEBUG
#error This checker requires assertions
#endif

#ifdef TERNARY_ANCESTORS
constexpr int d = 10, h = 512, L = 800, H = h*21;
constexpr bool extended = true;
#else
constexpr int d = 8, h = 512, L = 800, H = h*25;
constexpr bool extended = false;
#endif
constexpr W S = 1<<20, b = 6*S;
constexpr U A = (1U<<31)-1;

// The output uses units of 2^-20. Nonunits stay at zero.
vector<W> potential(int j){
    if (j==1) return {0,b,b};
    auto prev = potential(j-1);
    int M = prev.size()*3;
    vector<W> B(M);
    for(int r=1; r<M; r++) if(r%3){
        W q = b;
        int y=r;
        for(int t=1;t<=8;t++){
            y=2*y%M;
            if(y%3==1 && y%9!=1)
                q=max(q, (3*(S+prev[y/3])+(1<<t)-1)>>t);
        }
        B[r]=q;
    }
    return B;
}

// Lower bound for the maximum gain over legal inverse paths.
// Start from one, then multiply by 3/2^t at a legal incoming odd step.
// Values are rounded down in units of 1/S.
vector<W> gain(int j){
    if (j==0) return {S};
    auto prev=gain(j-1);
    int M=prev.size()*3;
    vector<W> G(M,S);
    for(int r=0;r<M;r++){
        int y=r;
        for(int t=1;t<=8;t++){
            y=2*y%M;
            if(y%3==1) G[r]=max(G[r], (3*prev[y/3])>>t);
        }
    }
    return G;
}

void output(I n){
    if(n>=10)output(n/10);
    cout<<int(n%10);
}

int main(){
    auto B=potential(d);
    int M=B.size();
    auto gains=gain(d);
    map<W,size_t> groups;
    assert((4*S)%h==0);
    assert(*max_element(B.begin(),B.end())<=1023*S);
    // Grid values and raw updates all share the potential denominator.
    vector<W> G(H),odd(H),even(H);
    vector<int> jump(H);
    for(int i=0;i<H;i++) G[i]=(4*S/h*(h+i%h))<<(i/h);
    assert(is_sorted(G.begin(),G.end()));
    for(int i=0;i<H;i++){
        assert(G[i]%2==0);
        even[i]=G[i]/2; odd[i]=(3*G[i]+3*S)/2;
        jump[i]=lower_bound(G.begin(),G.end(),odd[i])-G.begin();
        assert(i<h || even[i]==G[i-h]);
    }
    struct Res {int r,e,o,ie,io;};
    struct Cell {int r,i; W width; size_t group;};
    vector<Res> residues;
    vector<Cell> cells;
    auto half=[M](int x){x%=M;return x%2?(x+M)/2:x/2;};
    auto index=[](const vector<W>& grid,W val){return int(lower_bound(grid.begin(),grid.end(),val)-grid.begin());};
    for(int r=1;r<M;r++) if(r%3){
        int e=half(r),o=half(3*r+1);
        assert(B[e] && B[o] && B[r]<=2*B[e]);
        int ie=index(even,B[e]), io=index(odd,B[o]);
        assert(ie>=h);
        residues.push_back({r,e,o,ie,io});
        // Twice the interval for V_1. Its length divided by 3*S
        // is the corresponding width for the starting charge.
        W lo=2*B[o],hi=3*(S+B[r]);
        assert(lo>2*G[0] && hi<=2*G.back());
        for(int i=index(G, (lo+1)/2); i<H && 2*G[i-1]<hi;i++){
            W l=max(lo,2*G[i-1]),u=min(hi,2*G[i]);
            if(u>l){
                auto it=groups.emplace(gains[r],groups.size()).first;
                cells.push_back({o,i,u-l,it->second});
            }
        }
    }
    // a stores A times an upper survival probability for m-1 bits.
    // Column H is the absorbing overflow state with value A.
    vector<vector<U>> a(M),z(M);
    for(auto r:residues){
        a[r.r].assign(H+1,A);
        z[r.r].assign(H+1,A);
    }
    cout<<d<<" "<<M<<" "<<h<<" "<<L<<" "<<A<<" "<<S<<" "<<cells.size()<<" "<<*max_element(B.begin(),B.end())<<endl;
    if(extended){
        for(auto kv:groups) cout<<kv.first<<" ";
        cout<<'\n';
    }
    for(int m=1;m<=L;m++){
        I t=0;
        vector<I> tg(groups.size(),0);
        for(auto c:cells){
            I v=I(c.width)*a[c.r][c.i];
            tg[c.group]+=v;
            t+=v;
        }
        cout<<m<<" "; output(t);
        if(extended) for(auto kv:groups){cout<<" ";output(tg[kv.second]);}
        cout<<'\n';
        if(m==L)break;
        for(auto r:residues){
            auto* E=a[r.e].data();auto* O=a[r.o].data();auto* out=z[r.r].data();
            // The child threshold tests are monotone in the grid index.
            int lo=min(r.ie,r.io), hi=max(r.ie,r.io);
            fill(out,out+lo,0);
            for(int i=lo;i<hi;i++){
                U u=i>=r.ie?E[i-h]:0, v=i>=r.io?O[jump[i]]:0;
                out[i]=(u+v+1)/2;
            }
            for(int i=hi;i<H;i++) out[i]=(E[i-h]+O[jump[i]]+1)/2;
        }
        swap(a,z);
    }
}
