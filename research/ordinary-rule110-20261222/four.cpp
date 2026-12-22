// Four ordered labels, unrestricted signed integer differences. See JOIN.md.
#ifdef NDEBUG
#error "Run with assertions"
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <vector>
#include <string>
using namespace std;
constexpr int N=24;
using Pattern=array<int,3>;
struct Block {
    int B;
    vector<int> y,q,m;
    explicit Block(int k):B(1<<k),y(B),q(B),m(k+1,1) {
        for(int i=1;i<=k;i++)m[i]=3*m[i-1];
        for(int i=0;i<B;i++){
            int x=i;
            for(int t=0;t<k;t++){
                int e=x%2;
                q[i]+=e; x=((1+2*e)*x+e)/2;
            }
            y[i]=x;
        }
    }
    // Try all translations. Different residues must have distinct terminal
    // values modulo M, so arbitrary high lifts cannot collide.
    bool shrinks(Pattern p)const{
        for(int i=0;i<B;i++){
            int M=m[q[i]];
            if(M>=B)continue;
            int a=(i+p[0])%B,b=(i+p[1])%B,c=(i+p[2])%B;
            if(q[a]!=q[i]||q[b]!=q[i]||q[c]!=q[i])continue;
            auto bad=[&](int x,int z){return x!=z&&(y[x]-y[z])%M==0;};
            if(bad(i,a)||bad(i,b)||bad(i,c)||bad(a,b)||bad(a,c)||bad(b,c))continue;
            long long hi=0,lo=1LL<<50;
            for(int t:{i,a,b,c}){
                long long C=1LL*B*y[t]-1LL*M*t;
                hi=max(hi,C); lo=min(lo,C);
            }
            if(hi-lo<=(B-M)*N)return true;
        }
        return false;
    }
};

// Quotient by translation and permutation only. Fix one of the four
// residues as origin and sort the differences to the other three.
Pattern canonical(Pattern p,int B){
    int v[]={0,p[0],p[1],p[2]};
    Pattern best={B,B,B};
    for(int t=0;t<4;t++){
        Pattern d{};
        for(int i=0,j=0;i<4;i++)if(i!=t)d[j++]=(v[i]+B-v[t])%B;
        sort(d.begin(),d.end());
        best=min(best,d);
    }
    return best;
}
void contract(){
    vector<Pattern> alive={{0,0,0}};
    for(int k=1;k<=17;k++){
        Block row(k);
        vector<Pattern> cand;
        for(auto p:alive)for(int mask=0;mask<8;mask++){
            Pattern t=p;
            for(int j=0;j<3;j++)if(mask&(1<<j))t[j]+=row.B/2;
            cand.push_back(canonical(t,row.B));
        }
        sort(cand.begin(),cand.end());
        cand.erase(unique(cand.begin(),cand.end()),cand.end());
        alive.clear();
        for(auto v:cand)if(!row.shrinks(v))alive.push_back(v);
        printf("k=%d tested %zu orbits, %zu remaining\n",k,cand.size(),alive.size());
    }
    assert(alive.empty());
}

// Work backwards inside the cube. Here labels keep their ordering.
void normalize(bool emit){
    constexpr int S=2*N+1;
    bool done[S][S][S]={};
    done[N+1][N+3][N+4]=true;
    int rem=(S-1)*(S-2)*(S-3)-1;
    for(int k=11;k<=17;k++){
        Block f(k);
        int B=f.B;
        vector<vector<int>> d(S,vector<int>(B));
        for(int a=-N;a<=N;a++)for(int i=0;i<B;i++){
            int j=(i+a+B)%B;
            int shift=f.y[j]+((i+a-j)/B)*f.m[f.q[i]]-f.y[i];
            if(f.q[j]==f.q[i] && abs(shift)<=N)d[a+N][i]=shift;
        }
        int prev;
        vector<int> possible;
        do{
            prev=rem;
            for(int a=0;a<S;a++)if(a!=N)
            for(int b=0;b<S;b++)if(b!=N&&b!=a){
                possible.clear();
                for(int i=0;i<B;i++)
                    if(d[a][i]&&d[b][i]&&d[a][i]!=d[b][i])possible.push_back(i);
                for(int c=0;c<S;c++)if(c!=N&&c!=a&&c!=b&&!done[a][b][c]){
                    for(int i:possible){
                        // A zero entry marks a collision or unusable row.
                        // Such states are never put into done.
                        if(!done[N+d[a][i]][N+d[b][i]][N+d[c][i]])continue;
                        if(emit)printf("edge %d %d %d %d %d\n",a-N,b-N,c-N,k,i);
                        done[a][b][c]=true;
                        rem--;
                        break;
                    }
                }
            }
        }while(rem && rem<prev);
        printf("small closure through k=%d: %d remaining\n",k,rem);
    }
    assert(rem==0);
}

int main(int argc,char **argv){
    contract();
    normalize(argc==2 && string(argv[1])=="--paths");
}
