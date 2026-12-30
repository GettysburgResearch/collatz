// Cyclic Boolean box moments. C++17, unsigned 128-bit extension.
#include <algorithm>
#ifdef NDEBUG
#error "This verifier requires enabled assertions"
#endif
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>

using U = unsigned long long;
using V = __uint128_t;
constexpr int k=12, hmax=5;
struct Entry { int x, link; };
struct Shelf {
    std::vector<int> heads, counts, many, used;
    std::vector<Entry> entries;
};
Shelf shelves[k];
int M;
V proper[k+1][hmax+1];
// Accumulate differences W_r(s)-W_r(s-1) only at intersections
// with n>=2 points. All singleton terms cancel in these differences.
void update(int d,U n,U mult){
 V tmp=V(n)*mult;
 for(int s=2;s<=hmax;s++){
 V add=0;assert(!__builtin_mul_overflow(tmp,n-1,&add));
 assert(!__builtin_add_overflow(proper[d][s],add,&proper[d][s]));
 assert(!__builtin_mul_overflow(tmp,n,&tmp));
 }
}
std::string integer(V a){std::string v;do{v.push_back(char(48+a%10));a/=10;}while(a);std::reverse(v.begin(),v.end());return v;}
int opposite(int d) {return d+d==M;}

// A lists x such that x+omega.h belongs to the type for every vertex.
// At each step add a nonzero absolute displacement >= the previous one.
// One shelf per depth stores linked lists grouped by displacement.
void dfs(int depth, int last, int rep, U multiplicity,
         const std::vector<int>& A) {
    const U n=A.size();
    if (depth) {
        update(depth,n,multiplicity);
        // Two points with generic separation have no intersection
        // of size two at any nonzero displacement.
        if (depth>=k || (n==2 && !opposite(std::abs(A[0]-A[1])))) return;
    }
    auto& sh=shelves[depth];
    auto& count=sh.counts;
    auto& head=sh.heads;
    auto& points=sh.entries;
    auto& used=sh.used;
    auto& many=sh.many;
    int lo=std::max(last,1);
    auto push=[&](int d,int x){
        if(!count[d])used.push_back(d);
        if(++count[d]==2)many.push_back(d);
        if(depth+1<k){
            points.push_back({x,head[d]});
            head[d]=static_cast<int>(points.size())-1;
        }
    };
    for (U i=1;i<n;i++)for(U j=0;j<i;j++){
        int d=A[i]-A[j];
        int y=A[j];
        if(d<0){d=-d;y=A[i];}
        if(d>M/2){d=M-d;y=A[i]+A[j]-y;}
        if(d<lo)continue;
        push(d,y);
        if(opposite(d))push(d,(y+d)%M);
    }
    std::vector<int> B;
    for(int d:many){
        int r=last==d?rep+1:1;
        assert(multiplicity*(depth+1)%r==0);
        U mult=multiplicity*(depth+1)/r*(opposite(d)?1:2);
        if(depth+1==k){
            update(k,count[d],mult);
        }else{
            B.clear();
            for(int i=head[d];i>=0;i=points[i].link)B.push_back(points[i].x);
            assert(B.size()==U(count[d]));
            dfs(depth+1,d,r,mult,B);
        }
    }
    for(int d:used) head[d]=-1,count[d]=0;
    used.clear();many.clear();points.clear();
}
// 1 and 2 are S with their indicated caps. A,B form the pair P.
void generate(std::vector<int>& A,const std::string& S,int j,int cap,int z,int t){
    if(j==int(S.size())){A.push_back(z);return;}
    int maxh=S[j]=='1'||S[j]=='B'?1:2;
    int e=S[j]=='A'?1:2;
    for(int h=0;h<=std::min(maxh,cap);++h)
        generate(A,S,j+1,h+e-1,3*z+(4>>h)*t,t<<e);
}
int main(int argc,char**argv){
    assert(argc==4);
    std::string S=argv[1];
    int cap=std::atoi(argv[2]),next=std::atoi(argv[3]);
    assert((S=="1ABAB" && cap==1 && (next==1 || next==2)) ||
           (S=="1ABAB2ABABAB" && cap==1 && next==1) ||
           (S=="2ABAB2ABABAB" && cap==2 && next==1));
    int cut=2-(S[0]-'0');
    M=1;for(char ch:S)M<<=(ch=='A'?1:2);
    M=M*(4>>next)>>cut;
    for(auto& s:shelves){
       s.heads.assign(M/2+1,-1);s.counts.resize(M/2+1);
    }
    std::vector<int> A;
    generate(A,S,0,cap,0,1);
    for(auto& x:A){assert(x%(1<<cut)==0);x=(x>>cut)&(M-1);}
    assert(A.size()<=6766);
    std::sort(A.begin(),A.end());
    assert(std::adjacent_find(A.begin(),A.end())==A.end());

    proper[0][1]=A.size();update(0,A.size(),1);
    dfs(0,0,0,1,A);
    std::printf("%s %d %d %zu\n",argv[1],cap,next,A.size());
    for (int r=0;r<=k;++r) {
        for(int s=2;s<=hmax;++s)
            assert(!__builtin_add_overflow(proper[r][s],proper[r][s-1],&proper[r][s]));
        if(r<k) {
            // Over ordered nonzero displacements, sum |A[d]|=n(n-1).
            proper[r+1][1]=proper[r][2]-proper[r][1];
        }
        std::printf("%2d",r);
        for(int s=1;s<=hmax;++s){
            U bin=1;V c=0;
            for(int j=0;j<=r;++j){
                V term=0;
                assert(!__builtin_mul_overflow(proper[j][s],bin,&term));
                assert(!__builtin_add_overflow(c,term,&c));
                bin=bin*(r-j)/(j+1);
            }
            std::printf(" %s",integer(c).c_str());
        }
        std::puts("");
    }
}
