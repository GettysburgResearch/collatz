// Ordinary finite endgame for route.py. No grid or input files.
// c++ -std=c++17 -O3 -Wall -Wextra -pedantic End.cpp -o /tmp/end
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

int main() {
    using U=std::uint64_t;
    constexpr unsigned N=1U<<26;
    std::vector<std::uint16_t> steps(N);
    unsigned record=1;
    U peak=1;
    for (unsigned n=2;n<N;++n) {
        U x=n;
        unsigned length=0;
        do {
            if (x%2) {
                if (x>(std::numeric_limits<U>::max()-1)/3)
                    throw std::overflow_error("raw step");
                x=3*x+1;
                if (x>peak) peak=x;
            }
            x/=2;
            if (++length>4096) throw std::runtime_error("no descent");
        } while (x>=n);
        length+=steps[x];
        if (length>4096) throw std::runtime_error("too long");
        steps[n]=std::uint16_t(length);
        if (length>steps[record]) record=n;
    }
    std::cout<<"All "<<N-1<<" positive starts, longest "<<steps[record]
             <<" slots at "<<record<<", peak "<<peak<<"\nPASS\n";
}
