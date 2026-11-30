#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>

// Independent finite exploration of the hereditary boundary cover.
// The source and its neighbor are advanced by precisely h shortcut ticks.
// No infinite language classification or Collatz conclusion is inferred.
using u128 = unsigned __int128;
struct Trace { unsigned grade; u128 value; };
Trace trace(std::uint64_t input, unsigned h) {
  u128 x = input;
  unsigned q = 0;
  for (unsigned i = 0; i < h; ++i) {
    if (x & 1) { x = (3*x+1)/2; ++q; }
    else x /= 2;
  }
  return {q,x};
}
bool separated(std::uint64_t r, unsigned h) {
  auto a=trace(r,h), b=trace(r+1,h);
  return a.grade!=b.grade || a.value!=b.value;
}
int main(int argc, char** argv) {
  unsigned maximum = argc>1 ? static_cast<unsigned>(std::stoul(argv[1])) : 30;
  if (maximum>50 || maximum<1) throw std::runtime_error("depth must be 1..50");
  std::vector<std::uint64_t> previous{0};
  std::cout << "{\"scope\":\"finite neighbor-merger forbidden language\",\"levels\":[";
  for (unsigned h=1;h<=maximum;++h) {
    std::unordered_set<std::uint64_t> membership(previous.begin(),previous.end());
    std::vector<std::uint64_t> next;
    const std::uint64_t mask=(std::uint64_t(1)<<(h-1))-1;
    for (auto prefix:previous) for (unsigned b=0;b<2;++b) {
      auto r=2*prefix+b;
      if (membership.count(r&mask) && separated(r,h)) next.push_back(r);
    }
    if (h==13 && next.size()!=313) throw std::runtime_error("independent depth-13 mismatch");
    if (h>1) std::cout << ",";
    std::cout << "{\"depth\":"<<h<<",\"survivors\":"<<next.size()<<"}"<<std::flush;
    previous.swap(next);
  }
  std::cout << "]}\n";
}
