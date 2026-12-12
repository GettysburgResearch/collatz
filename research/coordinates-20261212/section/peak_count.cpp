// Exact first-arrivals at the negative fixed point via reflected odd inputs.
#include <cstdint>
#include <iostream>
#include <array>
#include <algorithm>
using I = std::uint64_t;
constexpr int K = 48;
std::array<I,K+1> counts{};
void visit(I v,int used) {
  ++counts[used];
  if (v%3 == 0) return;
  // 2^g v = 3u - 1. At v=1 skip the trivial edge.
  int e = v == 1 ? 2 : v%3==1 ? 0 : 1;
  for (; e+used<=K; e+=2)
    visit(((v << (e+1)) + 1)/3,used+e);
}

int main(){
  visit(1,0);
  I numer=0;
  for (int k=0;k<=K;k++){
    numer += counts[k] << (K-k);
    std::cout << k << " " << counts[k] << " " << numer << "\n";
  }
}
