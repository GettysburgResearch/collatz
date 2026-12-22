// Reconstruct the table using odd starts and only possible merger states.
// c++ -std=c++17 -O3 check_retention.cpp -o /tmp/check-retention
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <unordered_set>
#include <vector>

using U = std::uint64_t;

U next_state(U x) {
    if ((x & 1) == 0) return x >> 1;
    if (x > std::numeric_limits<U>::max() / 2)
        throw std::overflow_error("odd state too large");
    return x + (x >> 1) + 1;
}

class Mergers {
    std::vector<bool> bits;
    std::unordered_set<U> overflow;
public:
    explicit Mergers(int n) : bits(U{1} << (n+4)) {
        bits[0] = true;  // 2 belongs to the orbit of 1.
    }
    bool seen(U i) const {
        return i < bits.size() ? bits[i] : overflow.count(i) != 0;
    }
    void mark(U i) {
        if (i < bits.size()) bits[i] = true;
        else overflow.insert(i);
    }
};

int main(int argc, char** argv) {
    int n = argc == 2 ? std::stoi(argv[1]) : 20;
    if (argc > 2 || n < 2 || n > 31) throw std::invalid_argument("expected 2..31");
    std::ifstream csv("retention.csv");
    std::string line;
    if (!std::getline(csv, line)) throw std::runtime_error("missing retention.csv");
    Mergers earlier(n);
    std::array<std::array<U, 5>, 32> counts{};
    std::vector<U> pending;
    for (int width = 2; width <= n; ++width) {
        for (U x = (U{1} << (width-1))+1; x < (U{1} << width); x += 2) {
            pending.clear();
            U y = x;
            int j = 0;
            do {
                if (++j > 10000) throw std::runtime_error("unresolved descent");
                y = next_state(y);
                if (y <= x) {
                    if (y == x) throw std::runtime_error("return to launch");
                    break;
                }
                if (y % 3 == 2) {
                    if (earlier.seen(y/3)) break;
                    pending.push_back(y/3);
                }
            } while (true);
            for (U i : pending) earlier.mark(i);
            // j is the first failure of either test. Continue for growth alone.
            int drop = j;
            while (y > x && drop <= n+1) {
                ++drop;
                y = next_state(y);
            }
            for (int k = width; k <= n && k < drop; ++k) {
                auto& c = counts[k];
                ++c[0];
                c[1] += k < j;
                c[2] += k+1 < drop;
                c[3] += k+1 < j;
                c[4] += k+1 == j && j < drop;
            }
        }
        std::ostringstream computed;
        computed << width;
        for (auto value : counts[width]) computed << ',' << value;
        if (!std::getline(csv, line) || line != computed.str())
            throw std::runtime_error("unexpected row, computed " + computed.str());
        std::cout << "verified " << width << std::endl;
    }
}
