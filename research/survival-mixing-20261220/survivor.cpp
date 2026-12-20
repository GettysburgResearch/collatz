#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <unordered_set>
#include <vector>
#include <unordered_map>
#include <algorithm>
using namespace std;
using U=uint64_t;
U step(U x){
    assert(x <= (UINT64_MAX-1)/3);
    return (x&1)? (3*x+1)/2:x/2;
}
struct Row{
    array<U,64> hits{};
    U tot=0,odd=0;
    void add(U y){++hits[y&63]; ++tot; odd+=y&1;}
    double tv(unsigned b) const{
        int m=1<<b;
        U s=0;
        for(int i=0;i<m;++i){
            U h=0;
            for(int j=i;j<64;j+=m)h+=hits[j];
            s+=llabs((long long)(m*h)-(long long)tot);
        }
        return double(s)/(2*m*tot);
    }
    void show(){cout<<" "<<tot<<" "<<odd<<" "<<double(odd)/tot<<" "<<tv(3)<<" "<<tv(6);}
};
int main(){
    unordered_map<U,vector<U>> groups;
    constexpr int N=25;
    vector<bool> lo(1ULL<<(N+5));
    unordered_set<U> hi;
    auto insert=[&](U y){
        if(y>=lo.size())return hi.insert(y).second;
        if(lo[y])return false;
        lo[y]=true; return true;
    };
    insert(1);insert(2);
    vector<U> path;
    U lead[N+1][N+1]={};
    Row a[N+1],g[N+1],b[N+1];
    for(U x=2; x<(1ULL<<N); ++x){
        U y=x;
        path.clear();
        while(insert(y)){
            path.push_back(y);
            assert(path.size()<5000);
            y=step(y);
        }
        // Require a hit in an older orbit, never a new cycle.
        for(U t:path)assert(t!=y);
        if(x==27)assert(path.size()==59 && y==23);
        if(!(x&1))continue;
        int h=64-__builtin_clzll(x);
        y=x;
        for(int i=1;i<=N;++i){
            y=step(y);
            if(y<=x)break;
            if(i<h || i<8)continue;
            g[i].add(y);
            if(i<(int)path.size()){
                a[i].add(y);
                if(i==25){
                    U z=x,word=0;
                    for(int j=0;j<25;++j){word |= (z&1)<<j;z=step(z);}
                    assert(z==y);
                    // Sort each pair inside [floor(25/3),floor(25/2)).
                    for(int j:{8,10})if(((word>>j)&3)==2)word-=1ULL<<j;
                    groups[word].push_back(y&63);
                }
                if(i==25 && x<32)assert(x==27);
                ++lead[i][i-h];
                if(i==h)b[i].add(y);
            }
        }
    }
    U count=0,hits=0,support=0,largest=0;
    for(auto &p:groups){
        auto &v=p.second;
        assert(v.size()<=4);
        sort(v.begin(),v.end());
        U h=0,d=0;
        for(U a:v){
            h=max(h,U(std::count(v.begin(),v.end(),a)));
        }
        count+=v.size();
        hits+=h;
        largest=max(largest,U(v.size()));
        d=unique(v.begin(),v.end())-v.begin();
        support+=d*v.size();
    }
    cerr<<"launches records max_class best_guesses weighted_support TV_numer TV_denom\n"
        <<count<<" "<<groups.size()<<" "<<largest<<" "<<hits<<" "<<support<<" "
        <<64*count-support<<" "<<64*count<<endl;
    cout<<setprecision(6);
    for(int n=8;n<=N;++n){
        cout<<n;g[n].show();a[n].show();b[n].show();
        U c=a[n].tot;
        for(int k=1;k<n;k++){
            c-=lead[n][k-1];
            cout<<" "<<c;
        }
        cout<<endl;
    }
}
