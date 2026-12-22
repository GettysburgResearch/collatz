// Exact ordinary counts. Growth uses a strict inequality at each positive date.
// Compile with c++ -std=c++17 -O3 retention.cpp -o /tmp/retention
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>

using U = std::uint64_t;

U step(U x) {
    if (x % 2 == 0) return x / 2;
    if (x > (std::numeric_limits<U>::max() - 1) / 3)
        throw std::overflow_error("shortcut numerator");
    return (3 * x + 1) / 2;
}

struct Covered {
    std::vector<U> dense;
    std::unordered_set<U> high;

    explicit Covered(int n) : dense(U{1} << (n - 1)) {
        insert(1);
        insert(2);
    }

    bool insert(U y) {
        if (y / 64 >= dense.size()) return high.insert(y).second;
        U& word = dense[y / 64];
        const U mask = U{1} << (y % 64);
        if (word & mask) return false;
        word |= mask;
        return true;
    }

    bool contains(U y) const {
        if (y / 64 >= dense.size()) return high.count(y) != 0;
        return (dense[y / 64] >> (y % 64)) & 1;
    }
};

struct Counts {
    U growth = 0, least = 0, growthNext = 0, leastNext = 0;
    U lostWhileGrowing = 0;
};

int main(int argc, char** argv) {
    const int n = argc == 2 ? std::stoi(argv[1]) : 20;
    if (n < 2 || n > 31 || argc > 2)
        throw std::invalid_argument("choose an integer horizon from 2 to 31");
    Covered covered(n);
    std::array<Counts, 32> counts{};
    std::vector<U> path;
    int bits = 2;
    std::cout << "n,growth,least,growth_next,least_next,least_lost_while_growing\n";
    for (U x = 2; x < (U{1} << n); ++x) {
        if (x == (U{1} << bits)) ++bits;
        // The old union is forward closed. Read it before inserting this orbit.
        path.clear();
        U y = x;
        while (!covered.contains(y)) {
            path.push_back(y);
            if (path.size() > 10000)
                throw std::runtime_error("unresolved orbit, no certificate");
            y = step(y);
        }
        const auto first = path.size();
        for (U z : path)
            if (!covered.insert(z)) throw std::runtime_error("unexpected repetition");

        // Index i is the number of departures, starting with x at index 0.
        y = x;
        for (int i = 1; i <= n; ++i) {
            y = step(y);
            if (y <= x) break;
            if (i < bits) continue;
            const auto j = static_cast<std::size_t>(i);
            Counts& c = counts[i];
            ++c.growth;
            if (j < first) ++c.least;
            if (step(y) > x) {
                ++c.growthNext;
                if (j + 1 < first) ++c.leastNext;
                if (j + 1 == first) ++c.lostWhileGrowing;
            }
        }
        if (x + 1 == (U{1} << bits)) {
            const Counts& c = counts[bits];
            if (c.leastNext + c.lostWhileGrowing > c.least ||
                c.leastNext > c.growthNext || c.least > c.growth)
                throw std::logic_error("inconsistent count");
            std::cout << bits << ',' << c.growth << ',' << c.least << ','
                      << c.growthNext << ',' << c.leastNext << ','
                      << c.lostWhileGrowing << std::endl;
        }
    }
}
