// Lower bounds for all lifts of every unit target. See PACKING.md.
// c++ -O3 -std=c++17 capacity.cpp -o /tmp/capacity
// /tmp/capacity 12 | python3 -B capacity.py 12
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using Word = std::uint64_t;
constexpr Word scale = Word{1} << 50;
constexpr Word cap = Word{1} << 60;

int main(int argc, char** argv) {
    const int k = argc == 2 ? std::stoi(argv[1]) : 0;
    if (k != 10 && k != 12) return 1;
    int n = 1;
    for (int i = 0; i < k; ++i) n *= 3;
    constexpr int B = 240;
    std::vector<std::vector<Word>> row(B+1, std::vector<Word>(n));
    std::vector<Word> next(n);
    for (int e = 0; e <= 620; ++e) {
        for (int i = 1; i < n; i += 3)
            row[0][i] = row[0][i+1] = e == 0 ? scale : 0;
        for (int b = 1; b <= B; ++b) {
            const auto& low = row[b-1];      // (b-1,e)
            auto& old = row[b];             // (b,e-1), or zero
            for (int i = 1; i < n; i += 3) {
                const int u = (2*i) % n;
                const int v = (2*(i+1)) % n;
                const int x = (v-1)/3;
                next[i] = 2*old[u]/3;
                const Word sure = std::min({low[x], low[x+n/3], low[x+2*(n/3)]});
                next[i+1] = std::min(cap, 2*old[v]/3 + sure);
            }
            // Entries at multiples of three stay zero in both buffers.
            next.swap(old);
        }
        Word m = cap;
        for (int i = 1; i < n; i += 3)
            m = std::min({m, row[B][i], row[B][i+1]});
        if (e >= 400) std::cout << e << " " << m << "\n";
    }
}
