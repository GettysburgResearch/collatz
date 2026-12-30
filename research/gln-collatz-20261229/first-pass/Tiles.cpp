// Exhaustive integer verification of the two-word tables. C++17.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;

void words(int a, int b, int i, int N, vector<int>& values) {
    if (b==0) { values.push_back(N); return; }
    if (a-i>b) words(a,b,i+1,N,values);
    if (a-i>=b) words(a,b-1,i+1,3*N+(1<<i),values);
}

struct Tile { int a,b,C,sumMin,diffMin; };
void check(Tile u) {
    int A=1<<u.a,B=1; for(int j=0;j<u.b;j++) B*=3;
    vector<int> v;
    words(u.a,u.b,0,0,v);
    sort(v.begin(),v.end());
    assert(adjacent_find(v.begin(),v.end())==v.end());
    int M=v.back();
    cout<<"tile "<<u.a<<" "<<u.b<<" words "<<v.size()<<" max "<<M<<endl;
    for(int sign:{1,-1}) {
        int origin=sign==1?0:M;
        vector<int> c(2*M+1);
        for(int x:v) for(int y:v) ++c[origin+x+sign*y];
        auto count=[&](int val){
           int j=origin+val;
           return j<0||j>2*M?0:c[j];
        };
        int L=sign==1?3:4;
        int C=sign==1?u.C:0;
        bool last=u.a==13&&u.b==5;
        int need=(sign==1?u.sumMin:u.diffMin);
        int R=((2*L+1)*B+(last?0:A))/2;
        int low=1000000000;
        int radius=0;
        for(int r=0;r<=2*M+1;r++) {
            if(sign==-1&&r%2==0) continue;
            int m=1000000000;
            for(int x:{-r,r}) {
                if(last) { m=min(m,count(C+x)); continue; }
                int s[2]={0,0};
                for(int j=-L;j<=L;j++) s[abs(j)%2]+=count(C+x+j*A);
                m=min(m,sign==1?s[0]+s[1]:min(s[0],s[1]));
            }
            if(r<=R) low=min(low,m);
            if(m<need) break;
            radius=r;
        }
        cout<<(sign>0?"sum ":"odd difference ")<<"C "<<C<<" required radius "<<R
            <<" min "<<low<<" verified radius "<<radius<<" extra "<<radius-R<<endl;
        if(low<need||radius<R-(sign==-1)) exit(1);
    }
}
int main(){
    for(auto t:vector<Tile>{{16,10,694938,26,10},{17,11,2020922,2,3},
       {13,8,64904,6,2},{13,5,9130,1,1}}) check(t);
}
