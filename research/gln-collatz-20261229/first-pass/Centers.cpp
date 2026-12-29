// Exact certificate for Centers.md. Standard C++17, no external libraries.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>

using std::vector;
using U = std::uint64_t;
constexpr int depth = 19;
constexpr int steps = 1024;

// Chronological words stored with the first departure in the highest bit.
// When appending bit b to a word of length n, the intercept numerator
// stays fixed for b=0 and becomes 3*C+2^n for b=1.
bool centered(const vector<U>& sorted, U c) {
    std::size_t i = 0, j = sorted.size() - 1;
    while (i < j) {
        U s = sorted[i] + sorted[j];
        if (s == 2*c) return true;
        if (s < 2*c) ++i;
        else --j;
    }
    return false;
}

// Base 2^32 limbs. No count is allowed to overflow.
struct Count {
    std::array<std::uint32_t,16> a{};
    void add(const Count& b) {
        U carry=0;
        for (int i=0; i<16; ++i) {
            U x=U(a[i])+b.a[i]+carry;
            a[i]=std::uint32_t(x);
            carry=x>>32;
        }
        if (carry) throw std::overflow_error("more than 512 bits");
    }
    int bits() const {
        for (int i=15; i>=0; --i) if (a[i]) {
            int k=0;
            for (U v=a[i]; v; v>>=1) ++k;
            return 32*i+k;
        }
        return 0;
    }
};

int main() {
    vector<U> C{0};
    vector<int> weight{0}, allowed{0};
    vector<int> index;
    for (int n=1; n<=depth; ++n) {
        const int half=1<<(n-1);
        vector<U> next(2*half);
        vector<int> wt(2*half);
        vector<vector<U>> layer(n+1);
        for (int v=0; v<half; ++v) for (int b=0; b<2; ++b) {
            int t=2*v+b;
            next[t]=b ? 3*C[v]+half : C[v];
            wt[t]=weight[v]+b;
            layer[wt[t]].push_back(next[t]);
        }
        for (auto& a:layer) {
            std::sort(a.begin(),a.end());
            if (std::adjacent_find(a.begin(),a.end())!=a.end())
                throw std::logic_error("duplicate numerator at fixed weight");
        }
        C.swap(next);
        weight.swap(wt);
        index.assign(half,-1);
        for (int i=0; i<int(allowed.size()); ++i) index[allowed[i]]=i;
        vector<int> keep;
        for (int v:allowed) for (int b=0; b<2; ++b) {
            int t=2*v+b;
            // The prefix is allowed by construction. Test the suffix
            // and then the whole word against ALL same-weight numerators.
            if (index[t&(half-1)] >= 0 && !centered(layer[weight[t]],C[t]))
                keep.push_back(t);
        }
        allowed.swap(keep);
        std::cout<<"length "<<n<<" allowed "<<allowed.size()<<'\n';
    }
    int vertices=std::count_if(index.begin(),index.end(),[](int i){return i>=0;});
    if (vertices!=3566 || allowed.size()!=4752) return 1;
    std::vector<std::pair<int,int>> edges;
    for (int t:allowed)
        edges.emplace_back(index[t>>1],index[t&((1<<(depth-1))-1)]);
    vector<Count> paths(vertices);
    for (auto& v: paths) v.a[0]=1;
    for (int j=0; j<steps; ++j) {
        vector<Count> next(vertices);
        for (auto [u,v]:edges) next[u].add(paths[v]);
        paths.swap(next);
    }
    int bits=0;
    for (const auto& v:paths) bits=std::max(bits,v.bits());
    std::cout<<"vertices "<<vertices<<" edges "<<edges.size()
             <<" extensions "<<steps<<" maximum bit length "<<bits<<'\n';
    return bits==507 ? 0 : 1;
}
