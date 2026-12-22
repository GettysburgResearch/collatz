// Constant-size input contraction test and small-state reachability.
// g++ -std=c++17 -O3 normalize.cpp -o normalize && ./normalize
#ifdef NDEBUG
#error "Run with assertions"
#endif
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>
using namespace std;
constexpr int H=120;

struct Row {
    int B;
    vector<int> y,q,m;
    explicit Row(int k): B(1<<k), y(B), q(B), m(k+1,1) {
        for(int j=1;j<=k;j++) m[j]=3*m[j-1];
        for(int i=0;i<B;i++){
            y[i]=i;
            for(int j=0;j<k;j++){
                int e=y[i]%2;
                y[i]=((1+2*e)*y[i]+e)/2;
                q[i]+=e;
            }
        }
    }
    int at(int i)const{ return ((i%B)+B)%B; }
    int eval(int i)const{
        int a=at(i);
        return y[a]+(i-a)/B*m[q[a]];
    }
    bool contract(int d,int e)const{
        for(int i=0;i<B;i++){
            int a=at(i+d), b=at(i+e), M=m[q[i]];
            if(M>=B || q[a]!=q[i] || q[b]!=q[i])continue;
            if(i!=a && (y[i]-y[a])%M==0)continue;
            if(i!=b && (y[i]-y[b])%M==0)continue;
            if(a!=b && (y[a]-y[b])%M==0)continue;
            return true;
        }
        return false;
    }
};

int main(){
    vector<pair<int,int>> pending={{0,0}};
    for(int k=1;k<=10;k++){
        Row f(k);
        for(int q=0;q<=k;q++)if(f.m[q]<f.B){
            int span=(f.m[q]-(1<<q))*((1<<(k-q))-1);
            assert(span<H*(f.B-f.m[q]));
        }
        vector<pair<int,int>> next;
        for(auto [a,b]:pending)for(int d:{a,a+f.B/2})for(int e:{b,b+f.B/2})
            if(!f.contract(d,e))next.emplace_back(d,e);
        pending.swap(next);
        printf("After length %d: %zu unresolved pairs\n",k,pending.size());
    }
    assert(pending.empty());
    Row f(11);
    bool done[2*H+1][2*H+1]={};
    done[H-3][H-9]=true;
    int remain=2*H*(2*H-1)-1;
    while(remain){
        int was=remain;
        for(int d=-H;d<=H;d++)for(int e=-H;e<=H;e++){
            if(!d||!e||d==e||done[H+d][H+e])continue;
            for(int i=0;i<f.B;i++){
                if(f.q[i]!=f.q[f.at(i+d)]||f.q[i]!=f.q[f.at(i+e)])continue;
                int u=f.eval(i+d)-f.y[i], v=f.eval(i+e)-f.y[i];
                if(abs(u)>H||abs(v)>H||!done[u+H][v+H])continue;
                done[d+H][e+H]=true;
                --remain;
                break;
            }
        }
        printf("Inside square: %d remaining\n",remain);
        assert(remain<was);
    }
}
