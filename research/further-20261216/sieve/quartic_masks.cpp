// Fourth-power packet boundary certificate. C++17, GCC or Clang.
// All arithmetic except the verified square-root seed is integral.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

using I=int64_t;
using W=__int128;
constexpr I U=I(1)<<51, halfpi=3537118876014220;
constexpr I OUT=I(1)<<29;
constexpr int B=20,N=1<<B, LASTQ=15, MESH=64;
constexpr I SCALE=I(N)*MESH;
constexpr int H=B;
I p3[B+1],fac[19];

struct C{I x,y;};
C add(C a,C b){return {a.x+b.x,a.y+b.y};}
C sub(C a,C b){return {a.x-b.x,a.y-b.y};}
C mul(C a,C b){
 return {I((W(a.x)*b.x-W(a.y)*b.y)/U),I((W(a.x)*b.y+W(a.y)*b.x)/U)};
}
I product(I x,I y){return I(W(x)*y/U);}
C phase(I num,I den){
 // e(-num/den) with at most 128 units of complex error.
 I n=4*(num%den);
 I k=(n+den/2)/den;
 n-=k*den;
 I x=I(W(halfpi)*std::abs(n)/den),v=product(x,x),r=0,s=0;
 for(int j=8;j>=0;--j){
  r=U/fac[2*j]-product(r,v); s=U/fac[2*j+1]-product(s,v);
 }
 s=product(s,x);
 if(n>0)s=-s;
 switch(k){
 case 0: case 4: return {r,s};
 case 1: return {s,-r};
 case 2: return {-r,-s};
 case 3: return {-s,r};
 default: std::abort();
 }
}

struct Term{int slot; I d;};
std::vector<Term> cells[B+1];
std::vector<C> f(N),roots(N/2);
void words(int t,int q,I d){
 if(t==B){
  int r=0;
  for(int i=0;i<B;++i)r=r*2+int((d>>i)&1);
  cells[q].push_back({r,d});return;
 }
 words(t+1,q,d);
 words(t+1,q+1,3*d+(I(1)<<t));
}
void transform(int q,int grid){
 std::fill(f.begin(),f.end(),C{0,0});
 I w=I(W(U)*(I(1)<<(B-q))/p3[B]);
 for(auto [j,d]:cells[q]){
  // Bit reversal is injective on this grade by the parity dictionary.
  if(grid>=0) f[j]=mul({w,0},phase(d*grid,SCALE));
  else{
   // Approximate coefficient for the linear interpolation remainder.
   W v=std::min(W(2)*SCALE*SCALE,W(5)*d*d);
   f[j]={I(W(w)*v/SCALE/SCALE),0};
  }
 }
 for(int len=1;len<N;len*=2){
  int step=N/(len*2);
  for(int j=0;j<N;j+=len*2){
   for(int i=0;i<len;++i){
    C a=f[j+i], b=mul(f[j+i+len],roots[i*step]);
    f[j+i]=add(a,b); f[j+i+len]=sub(a,b);
   }
  }
 }
}
W pow4(C z){
 // Ceiling the norm in units OUT, plus three units for FFT and input errors.
 W a=W(z.x)*z.x+W(z.y)*z.y;
 constexpr I d=U/OUT;
 I k=I(std::sqrt(double(a))/d);
 while(W(k)*k*d*d<a)++k;
 while(k>0&&W(k-1)*(k-1)*d*d>=a)--k;
 k+=3;
 return W(k)*k*k*k;
}
std::string show(W n){
 assert(n>=0);
 if(n<10)return std::to_string(int(n));
 return show(n/10)+char('0'+int(n%10));
}
using Vec=std::array<W,H+1>;
void sample(int q,int grid, Vec& cmax,Vec& dmax){
 I mult=p3[q];
 assert(4*mult<SCALE);
 Vec c{},d{};
 I lim=N/(2*mult)+2;
 std::vector<W> mid(2*lim+1);
 for(int j=-N/2;j<N/2;++j){
  W a=pow4(f[(j+N)%N]);
  I num=mult*std::abs(I(j)*MESH+grid);
  I L=(num+SCALE/2)/SCALE;
  I delta=std::abs(num-SCALE*L);
  I near=L%3?delta:SCALE-delta;
  if(near<=SCALE/2+mult){
   I lo=std::max<I>(1,near-mult);
   int h=lo==1 ? H : std::min(H, int(__builtin_clzll(lo-1))-64+25);
   assert(h>=0);
   c[h]+=a;
  }
  if(num+mult>=SCALE/8 && num<=SCALE/2+mult){
   assert(std::abs(j)<=lim);
   mid[lim+j]=a;
   d[q]+=a;
  }
  // At most one multiple of three lies within half a unit plus the mesh.
  if(q>1){
   I u=(num+3*SCALE/2)/(3*SCALE);
   I dist=std::abs(num-3*SCALE*u);
   if(u && dist+mult>=SCALE/8 && dist<=SCALE/2+mult){
    int r=1;
    while(u%3==0){u/=3;++r;}
    assert(r<q);d[r]+=a;
   }
  }
 }
 for(int h=H-1;h>=0;--h)c[h]+=c[h+1];
 for(int r=q-1;r>0;--r)d[r]+=d[r+1];
 // For r>q group the j in the central arc by their residue modulo 3^(r-q).
 int len=mid.size();
 for(int r=H;r>q;--r){
  int stride=int(std::min<I>(len,p3[r-q]));
  if(stride==len && r<H) d[r]=d[r+1];
  else{
   for(int j=stride;j<len;++j)mid[j%stride]+=mid[j];
   d[r]=*std::max_element(mid.begin(),mid.begin()+stride);
  }
  len=stride;
 }
 for(int i=0;i<=H;++i){
  cmax[i]=std::max(cmax[i],c[i]);dmax[i]=std::max(dmax[i],d[i]);
 }
}
int main(){
 p3[0]=fac[0]=1;
 for(int i=1;i<=B;++i)p3[i]=3*p3[i-1];
 for(int i=1;i<19;++i)fac[i]=i*fac[i-1];
 for(int j=0;j<N/2;++j)roots[j]=phase(j,N);
 words(0,0,0);
 for(int q=1;q<=LASTQ;++q){
  Vec c{},d{};
  transform(q,-1);
  W error=0;
  for(auto z:f)error+=pow4(z);
  for(int m=0;m<=MESH/2;++m){
   transform(q,m);
   sample(q,m,c,d);
  }
  std::cout<<q<<" "<<show(error);
  for(auto v:c) std::cout<<" "<<show(v);
  for(auto v:d) std::cout<<" "<<show(v);
  std::cout<<std::endl;
 }
}
