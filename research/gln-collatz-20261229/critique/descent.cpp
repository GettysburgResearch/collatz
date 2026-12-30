// c++ -O3 -std=c++17 -fopenmp descent.cpp -o descent
// OMP_NUM_THREADS=4 ./descent
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using U = uint64_t;
using W = __uint128_t;
using Byte = uint8_t;
constexpr int k=34, d=11, split_at=16, h=15;
constexpr U low=U(1)<<k, high=3645*(U(1)<<35);
constexpr U step=9*low, mask=(1<<h)-1;
constexpr int blocks=100;
U pow3[k+3];
uint32_t mul[mask+1],add[mask+1];
vector<Byte> gap[d+1];
bool faster[k+1][k+1][d+1][d*4+1];
struct Node{U start,end;int time,grade;};
struct Count { U residues=0,checked=0; int maximum=0; };
vector<Node> work;


[[noreturn]] static void fail(U x){
  fprintf(stderr,"Failed at %llu\n",(unsigned long long)x);
  abort();
}

static void setup(){
  pow3[0]=1;
  for(int j=1;j<=k+2;j++)pow3[j]=pow3[j-1]*3;
  for(U x=0;x<=mask;x++){
    U y=x,p=1;
    for(int j=0;j<h;j++){
      if(y&1){y=y*3+1;p*=3;}
      y/=2;
    }
    add[x]=y;mul[x]=p;
  }
  // Bounded odd inverse paths through units at each trit depth.
  gap[0].resize(3);
  for(int i=1;i<=d;i++){
    gap[i].resize(pow3[i+1],4*d+1);
    for(U y=1;y<pow3[i+1];y++)if(y%3){
      int best=4*d+1;
      for(int g=1;g<=2*d;g++){
        U w=(y<<g)-1;
        if(w%3 || w%9==0)continue;
        best=min(best,g+gap[i-1][(w/3)%pow3[i]]);
      }
      if(best>4*d)fail(y);
      gap[i][y]=best;
    }
  }
  for(int t=0;t<=k;t++)for(int q=0;q<=t;q++)
    for(int i=1;i<=d;i++)for(int g=1;g<=4*d;g++)
      faster[t][q][i][g]=((W(1024)*pow3[i]<<t)>(W(1025)*pow3[q]<<g));
}

static int slow(U x,W y,int j){
  U target=x-(x>>11)-(x%2048!=0);
  while(y>target && j<blocks){
    if(y>>(127-h))fail(x);
    unsigned r=y&mask;
    y=(y>>h)*mul[r]+add[r];
    j++;
  }
  if(y>target)fail(x);
  return j;
}

static int test(U x,U y){
  U target=(2047*x)>>11;
  int j=0;
  while(y>target && j<blocks){
    // Each table multiplier and offset fits in 24 bits.
    if(y>>55)return slow(x,y,j);
    unsigned r=y&mask;
    y=(y>>h)*mul[r]+add[r];
    j++;
  }
  if(y>target)fail(x);
  return j;
}

static void check(const Node& u,Count& count){
  count.residues++;
  U x=u.start,a=pow3[u.grade+2];
  W w=u.end;
  if(x<low){x+=step;w+=a;}
  if(x>=high)return;
  U number=1+(high-1-x)/step;
  count.checked+=number;
  if(w+W(number)*a<=UINT64_MAX){
    U y=w;
    int largest=0;
    for(U j=0;j<number;j++,x+=step,y+=a)
      largest=max(largest,test(x,y));
    count.maximum=max(count.maximum,largest);
  }else{
    for(U j=0;j<number;j++,x+=step,w+=a)
      count.maximum=max(count.maximum,slow(x,w,0));
  }
}

static void process(Node u,Count* count){
  int t=u.time,q=u.grade;
  U x=u.start,y=u.end;
  if(1024*W(pow3[q])<=(W(1023)<<t))return;
  if(!count && t==split_at){work.push_back(u);return;}
  if(t==k){check(u,*count);return;}
  if(q<=d)for(int i=1;i<=q;i++){
    Byte g=gap[i][y%pow3[i+1]];
    if(faster[t][q][i][g])return;
  }
  // Lift the class modulo 9 times the next binary power.
  U ax=U(9)<<t,ay=pow3[q+2];
  for(U j=0;j<2;j++,x+=ax,y+=ay){
    if(y&1)process({x,(3*y+1)/2,t+1,q+1},count);
    else process({x,y/2,t+1,q},count);
  }
}

int main(){
  setup();
  for(U v:{1,4,5,7})process({v,v,0,0},nullptr);
  U residues=0,checked=0,done=0;
  int maximum=0;
  printf("subtrees %zu\n",work.size());fflush(stdout);
  #pragma omp parallel for schedule(dynamic,1)
  for(U i=0;i<work.size();i++){
    Count c;
    process(work[i],&c);
    #pragma omp critical
    {
      residues+=c.residues;checked+=c.checked;maximum=max(maximum,c.maximum);
      if(++done%64==0 || done==work.size()){
        printf("through %llu subtrees, %llu residues, %llu launches, %d blocks\n",
          (unsigned long long)done,(unsigned long long)residues,
          (unsigned long long)checked,maximum);
        fflush(stdout);
      }
    }
  }
  puts("PASS");
}
