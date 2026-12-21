// Finite checks for THREE.md. C++17, no dependencies beyond the standard library.
// Keep assertions enabled. OpenMP is optional.
#ifdef NDEBUG
#error "Run with assertions"
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <tuple>
#include <vector>
using namespace std;
using Z = int64_t;
using P = pair<int,int>;
constexpr int R = 13, N = 27000, L = 300;
Z power3(int q) { return q == 0 ? 1 : 3*power3(q-1); }
int mod(Z x, int m) { return int((x%m+m)%m); }
bool allowed(int r, Z e) {
    int a = mod(e,3), b = mod(r-2*a,3);
    return r && abs(r)<=R && (a*b*(a-b))%3==0;
}
bool distinct(int r, Z e) { return e && r!=2*e && r!=3*e; }

// Reach small signed pairs directly. For each new pair, run all three
// integers at every reference residue. A common lift makes them positive.
void small() {
    constexpr int n=80, B=2048;
    bool marked[2*n+1][2*n+1]={};
    vector<P> work;
    auto add = [&](int d,int e) {
        if (abs(d)>n || abs(e)>n || !d || !e || d==e || marked[n+d][n+e]) return;
        marked[n+d][n+e]=true;
        work.emplace_back(d,e);
    };
    add(-3,-9);
    int h[B]={}, q[B]={}, m[12]={1};
    for(int i=1;i<=11;i++) m[i]=m[i-1]*3;
    for(int i=0;i<B;i++){
        h[i]=i;
        for(int j=0;j<11;j++){
            int bit=h[i]%2;
            q[i]+=bit;
            h[i]=((1+2*bit)*h[i]+bit)/2;
        }
    }
    for(size_t t=0;t<work.size();t++) {
        auto [d,e]=work[t];
        for(int i=0;i<B;i++){
            int a=mod(i+d,B), b=mod(i+e,B);
            if(q[a]!=q[i] || q[b]!=q[i]) continue;
            add(h[a]+((i+d-a)/B)*m[q[i]]-h[i],
                h[b]+((i+e-b)/B)*m[q[i]]-h[i]);
        }
    }
    for(int r=-R;r<=R;r++) for(int e=-2;e<=2;e++)
        if(allowed(r,e) && distinct(r,e)) assert(marked[n+r-2*e][n+e]);
    printf("Initial closure: %zu pairs\n",work.size());
}

// Enumerate all word constants for k steps with q odd. Bucket by C mod M.
struct Words {
    int B, M;
    vector<Z> all;
    vector<int> first,quotient,keys;
    void generate(int k, int left, int at, Z c){
        if(left==0){all.push_back(c);return;}
        for(int i=at;i<=k-left;i++) generate(k,left-1,i+1,3*c+(Z(1)<<i));
    }
    Words(int k,int q):B(1<<k),M(int(power3(q))),first(M+1) {
        assert(k<=23 && q<=14 && q>=0 && q<=k);
        generate(k,q,0,0);
        for(Z c:all) first[c%M]++;
        int n=0;
        for(int i=0;i<M;i++){
            if(first[i]) keys.push_back(i);
            n+=first[i];
            first[i]=n;
        }
        first[M]=n;
        quotient.resize(n);
        for(Z c:all) quotient[--first[c%M]]=int(c/M);
    }
};

struct Entry { int e=0, r=0; };
struct Split {
    Words last,first;
    vector<Entry> table;
    // Forward order is first, last. Store one allowed predecessor per
    // intermediate (r,e mod 3M_first). Omitting candidates can only lose hits.
    Split(int k,int q,int a,int b):last(k-a,q-b),first(a,b),
        table(size_t(2*L+1)*3*first.M) {
        const int B=first.B, M=first.M;
        assert(a<=12 && b<=9 && b>=1);
        int inv=1;
        while(Z(B)*inv%M!=1) inv++;
        for(Z c:first.all) for(Z j:first.all) for(Z h:first.all) {
            int e=mod((h-c)*inv,M);
            for(int r=-R;r<=R;r++) if(r) {
                Z num=M*r+j+2*h-3*c;
                if(num%B || abs(num/B)>L) continue;
                int t=int(num/B);
                for(int p=e;p<3*M;p+=M){
                    Z v=Z(B)*p+c-h;
                    assert(v%M==0);
                    int prev=int(v/M);
                    if(!allowed(r,prev)) continue;
                    assert(Z(B)*(t-2*p)+c-j==Z(M)*(r-2*prev));
                    table[(L+t)*(3*M)+p]={prev,r};
                }
            }
        }
    }
    // All candidates for one fixed low part. A shift by last.M*u in
    // e shifts the intermediate e by last.B*u and leaves its r unchanged.
    void choices(int r, int e, vector<P>& out) const {
        out.clear();
        const auto &a=last;
        Z X=(Z(r)-2*e)*a.B, Y=Z(e)*a.B;
        int i=mod(X,a.M),j=mod(Y,a.M);
        int u=int((X-i)/a.M),v=int((Y-j)/a.M);
        for(int c:a.keys){
            int d=c+i,g=c+j;
            int ia=d>=a.M,ib=g>=a.M;
            d-=ia*a.M;g-=ib*a.M;
            if(a.first[d]==a.first[d+1] || a.first[g]==a.first[g+1])continue;
            for(int l=a.first[c];l<a.first[c+1];l++)
            for(int x=a.first[d];x<a.first[d+1];x++)
            for(int y=a.first[g];y<a.first[g+1];y++){
                int E=v+ib+a.quotient[l]-a.quotient[y];
                int D=u+ia+a.quotient[l]-a.quotient[x];
                int t=D+2*E;
                if(abs(t)<=L)out.emplace_back(t,E);
            }
        }
    }
    // One witness removes this target. In the finite range demand
    // descent explicitly. Otherwise the bound is checked for the whole block.
    bool hit(Z e, Z shift,const vector<P>& out,bool finite) const {
        int m=first.M;
        int base=mod(shift,3*m);
        for(auto [t,v]:out){
            int p=mod(base+v,3*m);
            Entry h=table[(t+L)*(3*m)+p];
            if(!h.r)continue;
            if(!finite)return true;
            Z pre=h.e+((shift+v-p)/m)*first.B;
            assert(allowed(h.r,pre) && distinct(h.r,pre));
            if(abs(pre)<abs(e))return true;
        }
        return false;
    }
    void filter(int r,vector<Z>& pending,bool finite) const {
        if(pending.empty())return;
        int m=last.M;
        vector<P> out;
        vector<Z> keep;
        // Group queries on a low residue. Every item is kept or witnessed.
        sort(pending.begin(),pending.end(),[&](Z x,Z y){return mod(x,m)<mod(y,m);});
        int old=-1;
        for(Z e:pending){
            int low=mod(e,m);
            if(low!=old){choices(r,low,out);old=low;}
            if(!hit(e,((e-low)/m)*last.B,out,finite))keep.push_back(e);
        }
        pending.swap(keep);
    }
};

using Groups = array<vector<Z>,2*R+1>;
size_t total(const Groups &g) {
    size_t n=0;
    for(auto& v:g)n+=v.size();
    return n;
}

// Check three lifts e + x*M simultaneously using the full word alphabet.
// The input list for this stage contains e modulo M. The output list
// consists of the remaining targets modulo 3*M.
struct Direct {
    Words w;
    vector<uint8_t> present;
    Direct(int k,int q):w(k,q),present(2*w.M) {
        assert(q<=16 && k<=25);
        for(int c:w.keys)present[c]=present[c+w.M]=1;
    }
    int lifts(int r,int e) const {
        int m=w.M;
        Z u=Z(r-2*e)*w.B, v=Z(e)*w.B;
        int a=mod(u,m), b=mod(v,m);
        int d0=int((u-a)/m),e0=int((v-b)/m);
        int mask=0;
        for(int c:w.keys){
            int i=c+a,j=c+b;
            if(!(present[i]&present[j]))continue;
            int di=i>=m,dj=j>=m;
            i-=di*m; j-=dj*m;
            for(int l=w.first[c];l<w.first[c+1];l++)
            for(int x=w.first[i];x<w.first[i+1];x++)
            for(int y=w.first[j];y<w.first[j+1];y++){
                int D=d0+di+w.quotient[l]-w.quotient[x];
                int E=e0+dj+w.quotient[l]-w.quotient[y];
                int t=D+2*E;
                if(!t || abs(t)>R)continue;
                for(int z=0;z<3;z++)if(allowed(t,E+(w.B%3)*z))mask|=1<<z;
                if(mask==7)return mask;
            }
        }
        return mask;
    }
    void refine(int r,vector<Z>& v)const{
        vector<Z> next;
        #pragma omp parallel
        {
            vector<Z> local;
            #pragma omp for schedule(dynamic,64)
            for(size_t i=0;i<v.size();i++){
                int e=int(v[i]);
                int hit=lifts(r,e);
                for(int j=0;j<3;j++) if(!(hit&(1<<j)))local.push_back(e+j*w.M);
            }
            #pragma omp critical
            next.insert(next.end(),local.begin(),local.end());
        }
        v.swap(next);
    }
};

void extend(Groups &g,int old,int next){
    assert(next>=old);
    for(auto& v:g){
        size_t n=v.size();
        v.reserve(n*power3(next-old));
        for(Z j=1;j<power3(next-old);j++)for(size_t i=0;i<n;i++){
            Z x=v[i]+j*power3(old);
            v.push_back(x);
        }
    }
}

void check_size(int k,int q) {
    Z B=Z(1)<<k,M=power3(q);
    assert(M>B && (M-B)*N>M*(Z(1)<<(k-q)));
}

int main(){
    small();
    Groups finite,classes;
    for(int r=-R;r<=R;r++){
        for(int e=-N;e<=N;e++)if(allowed(r,e)&&distinct(r,e)&&abs(e)>2)
            finite[R+r].push_back(e);
        for(int e=0;e<3;e++)if(allowed(r,e))classes[R+r].push_back(e);
    }
    printf("Finite targets: %zu\n",total(finite));
    for(auto [k,q,a,b]:vector<array<int,4>>{
        {14,9,6,4},{17,11,7,5},{19,12,7,5},{22,14,8,6},{25,16,9,7},
        {30,19,11,8},{30,19,10,7},{30,19,9,7}
    }) {
        Split test(k,q,a,b);
        #pragma omp parallel for schedule(dynamic)
        for(int r=-R;r<=R;r++)test.filter(r,finite[r+R],true);
        printf("Finite: %d/%d first=%d/%d remaining=%zu\n",k,q,a,b,total(finite));
        fflush(stdout);
    }
    assert(total(finite)==0);
    int digits=1;
    for(auto [k,q]:vector<P>{{1,1},{3,2},{6,4},{9,6},{11,7},
                            {14,9},{17,11},{19,12},{22,14},{25,16}}){
        check_size(k,q);
        extend(classes,digits,q);
        Direct test(k,q);
        for(int r=-R;r<=R;r++)test.refine(r,classes[r+R]);
        digits=q+1;
        printf("Tail: %d/%d remaining=%zu mod 3^%d\n",k,q,total(classes),digits);
        fflush(stdout);
    }
    for(auto [k,q,a,b]:vector<array<int,4>>{
        {30,19,10,7},{30,19,11,8},{30,19,9,7},{30,19,8,6},{33,21,11,8}
    }){
        check_size(k,q);
        extend(classes,digits,q+1);
        digits=q+1;
        Split test(k,q,a,b);
        #pragma omp parallel for schedule(dynamic)
        for(int r=-R;r<=R;r++)test.filter(r,classes[r+R],false);
        printf("Tail: %d/%d first=%d/%d remaining=%zu mod 3^%d\n",
               k,q,a,b,total(classes),digits);
        fflush(stdout);
    }
    assert(total(classes)==0);
    puts("PASS: no uncovered pairs");
}
