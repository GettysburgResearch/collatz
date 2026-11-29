#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>

// Exact census of the complete ternary intercept of all h-bit words of
// grade q. This tests a proposed uniform upper bound; it proves no limit.
// If the odd positions are j_0<...<j_(q-1), then
// B_w = sum_i 3^(q-1-i) 2^(j_i), and 2^h F_w(x)=3^q x+B_w.
static unsigned h, q;
static uint64_t mod;
static std::vector<uint64_t> twos, threes;
static std::vector<uint32_t> count;
static uint64_t total;

static void visit(unsigned next, unsigned left, uint64_t value) {
  if (left == 0) {
    auto &cell = count[value % mod];
    if (cell == UINT32_MAX) throw std::overflow_error("cell counter");
    ++cell;
    ++total;
    return;
  }
  for (unsigned j = next; j + left <= h; ++j)
    visit(j+1, left-1, value + threes[left-1]*twos[j]);
}

static uint64_t choose(unsigned n, unsigned k) {
  __uint128_t c=1;
  for (unsigned i=1;i<=k;++i) c=c*(n-k+i)/i;
  if(c>UINT64_MAX) throw std::overflow_error("binomial");
  return static_cast<uint64_t>(c);
}

int main(int argc, char **argv) {
  if(argc!=3) { std::cerr<<"usage: conditional_residues h q\n"; return 2; }
  h=std::stoul(argv[1]); q=std::stoul(argv[2]);
  if(q>h || h>36 || q>18) { std::cerr<<"certified range h<=36,q<=18\n"; return 2; }
  twos.resize(h+1,1); threes.resize(q+1,1);
  for(unsigned i=1;i<=h;++i) twos[i]=2*twos[i-1];
  for(unsigned i=1;i<=q;++i) threes[i]=3*threes[i-1];
  // The largest numerator is 2^(h-q)(3^q-2^q); verify the bound before
  // using uint64_t arithmetic in the enumerator.
  __uint128_t bound=static_cast<__uint128_t>(twos[h-q])*(threes[q]-twos[q]);
  if(bound>UINT64_MAX) throw std::overflow_error("intercept");
  mod=threes[q]; count.assign(mod,0); total=0;
  auto start=std::chrono::steady_clock::now();
  visit(0,q,0);
  if(total!=choose(h,q)) throw std::runtime_error("word coverage");
  uint64_t maxcount=0,argmax=0,occupied=0,sum=0;
  __uint128_t sq=0;
  for(uint64_t i=0;i<mod;++i) {
    uint64_t c=count[i]; sum+=c; sq+=static_cast<__uint128_t>(c)*c;
    occupied+=(c!=0);
    if(c>maxcount) {maxcount=c;argmax=i;}
  }
  if(sum!=total) throw std::runtime_error("mass");
  long double l2=static_cast<long double>(sq)*mod/total/total;
  double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
  std::cout<<"{\"h\":"<<h<<",\"q\":"<<q<<",\"modulus\":"<<mod
    <<",\"words\":"<<total<<",\"occupied\":"<<occupied
    <<",\"max_count\":"<<maxcount<<",\"argmax\":"<<argmax
    <<",\"max_density\":"<<static_cast<long double>(maxcount)*mod/total
    <<",\"density_l2_squared\":"<<l2<<",\"seconds\":"<<sec<<"}\n";
}
