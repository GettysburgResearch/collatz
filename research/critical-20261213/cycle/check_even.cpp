// Exact six-copy Markov contraction for EVEN.md
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
using namespace std;
using Int = int64_t;
constexpr int K=4;
void require(bool b) {
    if(!b) throw runtime_error("certificate failed");
}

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

using PairE=array<int,2>;
using Exponents=array<PairE,3>;
using Permutation=array<int,3>;
constexpr int M=1<<K,N=M/2,L=N/2,R=N*N;
int unit[L];

struct Normal {
    Exponents x;
    Permutation p;
    int f;
};
Normal normalize(Exponents x) {
    Normal best{};
    best.x[0][0]=2*L;
    for (int a=0;a<3;a++) for(int sign=0;sign<2;sign++) {
        int shift=(L-x[a][sign]%L)%L;
        Exponents y=x;
        for (int i=0;i<3;i++) for(int j=0;j<2;j++) {
            int h=x[i][j^sign];
            y[i][j]=(h/L)*L+(h+shift)%L;
        }
        Permutation p{0,1,2};
        sort(p.begin(),p.end(),[&](int i,int j) {
            return y[i]!=y[j]?y[i]<y[j]:i<j;
        });
        Exponents z{y[p[0]],y[p[1]],y[p[2]]};
        if (z<best.x) best={z,p,(sign?-1:1)*unit[(L-shift)%L]};
    }
    return best;
}
using Lift=array<unsigned short,R>;
struct Edge { int row,lift,nb,nn; };
vector<Lift> lifts;
vector<vector<Edge>> edges;
void build() {
    unit[0]=1;
    for(int i=1;i<L;i++) unit[i]=unit[i-1]*3%M;
    require(unit[L-1]*3%M==1);
    map<Exponents,int> states;
    for(int a:{0,L}) for(int b=0;b<2*L;b++)
    for(int c=a;c<2*L;c++) for(int d=0;d<2*L;d++)
    for(int e=c;e<2*L;e++) for(int f=0;f<2*L;f++){
        Exponents x{{{a,b},{c,d},{e,f}}};
        if(normalize(x).x==x) states.emplace(x,states.size());
    }
    edges.resize(states.size());
    map<array<int,6>,int> indices;
    long nedge=0;
    for(auto& [x,row]:states){
        int mask=0;
        for(int i=0;i<6;i++) if(x[i/2][i%2]<L) mask|=1<<i;
        for(int word=mask;; word=(word-1)&mask) {
            auto y=x;
            int d[3]={};
            for(int i=0;i<6;i++) {
                int& t=y[i/2][i%2];
                if(word>>i&1) {
                    t=(t+L-1)%L;
                    d[i/2]+=(i%2? -1:1)*unit[t];
                }
                else t=(t+L)%(2*L);
            }
            auto z=normalize(y);
            auto p=z.p;
            int f=(z.f+2*N)%N;
            int a=(d[0]-d[2]+3*M)%M;
            int b=(d[1]-d[2]+3*M)%M;
            array<int,6> code{p[0],p[1],p[2],f,a,b};
            auto [it,inserted]=indices.emplace(code,indices.size());
            if(inserted){
                Lift table;
                array<bool,M*M> seen{};
                for(int r=0;r<R;r++){
                    int t[3]={};
                    t[p[0]]=r/N;
                    t[p[1]]=r%N;
                    int i=(a+2*f*(t[0]-t[2])+M*M)%M;
                    int j=(b+2*f*(t[1]-t[2])+M*M)%M;
                    require(!seen[i*M+j]);
                    seen[i*M+j]=true;
                    table[r]=i*M+j;
                }
                lifts.push_back(table);
            }
            edges[row].push_back({states.at(z.x),it->second,__builtin_popcount(word),__builtin_popcount(mask)});
            nedge++;
            if(!word)break;
        }
    }
    cerr<<edges.size()<<" vertices, "<<nedge<<" edges, "<<lifts.size()<<" lift tables"<<endl;
}

void certify(int u,int v,int num) {
    // 6h < -(246 log p + 72 log q)/65 and 6h+log R<1.996.
    require(u*u>v*(u+v));
    require(powers({{num,3250},{u+v,15900}}) <
            powers({{100000,3250},{2,6487},{u,12300},{v,3600}}));
    require(powers({{u+v,1060}})<
            powers({{2,845},{u,820},{v,240}}));
    constexpr Int cap=100000000;
    Int wt[7][7]={},den=1;
    for(int i=0;i<6;i++) den*=u+v;
    for(int i=0;i<=6;i++)for(int j=0;j<=i;j++){
        wt[i][j]=1;
        for(int k=0;k<6;k++)wt[i][j]*=k<j?u:k<i?v:u+v;
    }
    for(const auto& row:edges){
        Int sum=0;
        for(auto e:row)sum+=wt[e.nn][e.nb];
        require(sum==den);
    }
    require(64*cap*den<(Int(1)<<61));
    vector<Int> V(edges.size()*R,cap),W(V.size(),0);
    for(int iter=0;iter<=100;iter++){
        for(size_t i=0;i<edges.size();i++){
            Int work[M*M]={};
            for(auto& e:edges[i]){
                auto w=wt[e.nn][e.nb];
                auto in=&V[e.row*R];
                const auto& t=lifts[e.lift];
                for(int r=0;r<R;r++)work[t[r]]+=w*in[r];
            }
            auto out=&W[i*R];
            for(int r=0;r<R;r++){
                int j=r/N*M+r%N;
                out[r]=max(max(work[j],work[j+N]),
                           max(work[j+M*N],work[j+M*N+N]));
            }
        }
        bool pass=true;
        for(size_t i=0;i<W.size();i++){
            require(V[i]>=1&&V[i]<=cap);
            if((__int128)W[i]*100000>(__int128)num*den*V[i])pass=false;
        }
        if(pass) {
            cout<<"u="<<u<<" v="<<v<<" iteration "<<iter<<" passed"<<endl;
            return;
        }
        Int scale=1+*max_element(W.begin(),W.end())/cap;
        for(size_t i=0;i<W.size();i++)V[i]=W[i]/scale+1;
    }
    throw runtime_error("no certificate");
}
int main(){
    require(powers({{3,41}})<powers({{2,65}}));
    require(powers({{17,30},{4,15},{13,15}})>
            powers({{3,4},{6,15},{23,15},{9,30}}));
    build();
    certify(9,4,26880);
    certify(17,6,28680);
}
