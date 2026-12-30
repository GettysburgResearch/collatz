// c++ -std=c++17 -O3 adaptive.cpp -o adaptive && ./adaptive
// High correction certificate. See Adaptive.md for the proof.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using U = uint64_t;
using W = __uint128_t;
constexpr int bits=10, mod=729, n=486, first=35, last=320;
constexpr U q=1<<bits, nc=32*q, unit=U(1)<<40;
constexpr U cells=n*nc, floor_height=U(3645)<<35;

// c(y) times q, in increasing order of trit units mod 729.
constexpr U table[] = {
  5832,10247,6721,6254,3773,10861,8450,7770,9805,4992,3372,12359,
  5218,17320,7289,3471,2648,21159,6360,9437,6483,4539,3153,7641,
  6667,8076,14148,4986,4109,13703,4996,11251,6955,3285,3044,12698,
  5216,10731,5215,6261,3619,9160,6621,7933,9919,4321,3806,13871,
  4881,11577,13335,4193,2962,19129,5869,9440,5974,5969,3522,10898,
  24929,7716,12600,6331,3293,13370,4642,16317,12368,4104,2796,28146,
  6466,8549,5470,4720,3124,7961,8156,7723,28860,4965,5071,15384,
  5057,11209,6734,4743,2983,15391,5352,20631,6253,5246,3813,10064,
  6657,7489,9858,4346,4896,25943,5398,15730,9457,3920,2992,45046,
  5592,11141,6517,8407,4011,8281,8775,7746,15518,4942,3542,11918,
  5365,46347,8415,3942,2898,25214,8204,8637,6455,4569,3114,8185,
  6696,7687,15297,4432,7898,23830,5345,11234,7874,3580,2989,13384,
  5191,10843,4715,6193,3250,7959,6658,8197,9834,4234,4003,21061,
  5079,15360,8483,4028,2800,51981,5959,10015,6643,7977,4230,13780,
  10619,7872,9791,5397,3431,12940,7232,23853,7456,3971,2647,20570,
  7598,8376,6467,4831,3219,7614,6694,9646,14172,5209,4105,14833,
  4955,11162,6694,3343,2961,11306,5295,11554,5053,7641,3397,7929,
  6704,9452,9799,3778,3868,17108,4944,11060,20231,3998,2698,21751,
  7436,9005,5844,6129,3476,9203,14972,7784,15019,5696,3349,12937,
  4636,16441,8663,3972,2903,30052,6472,8894,6314,5087,3152,7935,
  8483,8498,29184,4749,4519,16403,5007,11548,6690,3816,2736,17298,
  5642,13316,6256,5211,3526,8962,6624,7745,9850,4216,4349,28349,
  4998,12112,9469,3864,3083,28850,5603,11225,6591,13387,4412,7774,
  8726,8453,13838,4872,3363,13647,4994,23161,8409,3995,3419,21680,
  11874,8371,6542,4694,3164,7961,8227,7854,23172,4419,5280,18482,
  4963,11280,6794,4093,2970,13070,5186,10776,5802,5245,3258,8236,
  6595,7814,9916,4237,4335,18018,5097,21823,10804,3603,3001,30963,
  5759,10472,7358,6737,4007,9994,12853,7594,9451,5937,3470,12517,
  5756,20069,7467,3916,2673,20979,6556,8808,6316,4692,2891,7764,
  6647,12094,14171,5698,4162,14731,5038,11413,6738,3282,2985,12516,
  5245,13801,5111,6416,3490,8143,6693,8323,10059,4468,3816,15153,
  4872,11545,14671,3962,2943,21127,6095,9577,6425,5935,3491,9302,
  12625,7742,9648,7467,3402,12896,4762,16855,9318,3918,3043,41297,
  6429,8743,6476,4588,3125,7955,11934,7844,28384,4647,4566,18289,
  4877,11360,6718,4557,2960,12722,5298,14524,6308,5301,3989,8360,
  6670,7668,8544,4284,4444,36790,5057,14209,9431,3387,2976,37811,
  5609,13357,6450,8080,4704,8010,8875,7769,21628,4822,3283,12682,
  5122,27526,9410,3879,3257,30041,7752,8542,6016,4686,3138,7994,
  7576,7622,19232,4555,5239,18597,5049,13505,6633,3822,2948,13268,
  5236,10809,5195,5745,3296,7804,7931,7581,9824,4320,4198,25239,
  4953,15889,13155,3918,2961,53485,
};
static_assert(sizeof(table)/sizeof(U)==n);

static void ensure(bool ok){
  if(!ok){puts("FAILED");abort();}
}

// Round the positive integer r up to a grid index. An index beyond
// the last cell indicates a height at least 2^31 in real units.
static U encode(U r){
  if(r<2*q)return r;
  int h=63-__builtin_clzll(r)-bits;
  U v=(r+(U(1)<<h)-1)>>h;
  return v+h*q;
}
static U decode(U i){
  return i<2*q ? i : (q+i%q)<<(i/q-1);
}

int main(){
  vector<U> c(mod);
  vector<int> ids,loc(mod);
  for(int i=0;i<mod;i++)if(i%3){
    loc[i]=ids.size();
    c[i]=table[ids.size()];
    ids.push_back(i);
    ensure(c[i]>2*q && c[i]<64*q);
  }
  vector<U> values(cells),next(cells);
  vector<unsigned> even(cells),odd(cells);
  for(int y:ids){
    int e=(y*((mod+1)/2))%mod,o=((3*y+1)*((mod+1)/2))%mod;
    ensure(e%3!=0 && o%3!=0);
    U offset=nc*loc[y];
    for(U z=1;z<=c[y];z++)values[offset+encode(z)]+=unit;
    for(U i=0;i<nc;i++){
      U r=decode(i);
      ensure(encode(r)==i);
      auto move=[&](U w,int l){
        U j=encode(w);
        if(j>=nc)return cells;                 // pay the whole remaining tail
        ensure(decode(j)>=w);
        if(decode(j)<=c[l])return cells+1;     // killed
        return j+loc[l]*nc;
      };
      even[offset+i]=move((r+1)/2,e);
      odd[offset+i]=move((3*(r+q)+2)/2,o);
    }
  }
  W extra=0,total=0;
  for(int i=1;i<=last;i++){
    fill(next.begin(),next.end(),0);
    for(U j=0;j<cells;j++)if(values[j]){
      U u=values[j]/2+values[j]%2;
      for(U t:{even[j],odd[j]}){
        if(t<cells){
          ensure(next[t]<=UINT64_MAX-u);
          next[t]+=u;
        }else if(t==cells)extra+=u;
      }
    }
    swap(values,next);
    if(i>=first)for(auto u:values)total+=u;
  }
  for(auto u:values)extra+=u;
  total+=512*extra;
  W den=W(n)*q*unit;
  // The cap prevents overflow in the final products below.
  ensure(total<4*den && extra<den);
  printf("integrated bound %llu / %llu, tail units %llu\n",
    (unsigned long long)total,(unsigned long long)den,
    (unsigned long long)extra);
  // 2/9 times the harmonic factor, plus the terminal allowance.
  // The 2^34 floor is treated in the separate descent check.
  ensure(W(65)*50*10000000 < W(3)*floor_height);
  W num=2*1879*total, divisor=9*2520*den;
  // Allocate 10^-7 of the log budget for the terminal allowance.
  ensure(10000000*num < 604259*divisor);
  puts("PASS high log correction < 60426/10^6");
}
