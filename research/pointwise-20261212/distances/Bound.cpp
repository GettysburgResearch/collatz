// g++ -O3 -std=c++17 Bound.cpp -o bound && ./bound
// Distances at the right side of the rotation cut, using exact integers.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>
#include <vector>

#ifdef NDEBUG
#error Run with assertions enabled
#endif

using U = std::uint64_t;
constexpr int length = 384, chunk = 8, blocks = length / chunk;
constexpr U limit = U(1) << 32;
constexpr U modulus = 6561;  // 3^chunk
static_assert(chunk*blocks == length && chunk == 8);

struct Entry {
    int initial, last;
    U image;
    bool valid;
};

struct Block {
    unsigned bits = 0;
    std::vector<Entry> rows;
};

int main() {
    // The inequalities determining these ceilings are checked in Cut.py.
    std::array<int, length+1> ceiling{};
    for (int t = 1; t <= length; ++t)
        ceiling[t] = (485*t+305)/306;
    std::array<Block, blocks> tables;
    for (int l=0; l<blocks; ++l) {
        int t = length - chunk*l;
        Block& tab = tables[l];
        tab.bits = ceiling[t]-ceiling[t-chunk];
        assert(tab.bits < 17);
        for (U r=0; r<modulus; ++r) {
            U d=r;
            int previous=0, initial=0;
            bool valid=true;
            for (int j=0; j<chunk; ++j) {
                int b = ceiling[t-j]-ceiling[t-j-1];
                assert(b==1 || b==2);
                U z=d<<b, next=(z+1)/3;
                int w = int(z)-3*int(next);
                assert(-1<=w && w<=1);
                if (j==0 && b==1) initial=w;
                if (b==1 && previous*w<0) valid=false;
                previous=w;
                d=next;
            }
            tab.rows.push_back({initial,previous,d,valid});
        }
    }
    std::set<U> results;
    U survivors=0;
    for (U d0=1; d0<=limit; ++d0) {
        U d=d0;
        int previous=0, l=0;
        for (; l<blocks; ++l) {
            const Block& t = tables[l];
            const Entry& e=t.rows[d%modulus];
            if (!e.valid || previous*e.initial<0) break;
            previous=e.last;
            assert(d <= 2*limit+2*length);
            d=((d/modulus)<<t.bits) + e.image;
        }
        if (l==blocks) {
            ++survivors;
            results.insert(d);
        }
    }
    std::cout<<"surviving inputs "<<survivors<<"\noutput distances";
    for (auto d : results) std::cout<<" "<<d;
    std::cout<<std::endl;
    assert(survivors==11);
    assert((results==std::set<U>{5,9,117}));
}
