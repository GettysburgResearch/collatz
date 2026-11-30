// Exact prefix edit distance to all positive ending-at-1 paths below a cap.
// CAP LAST_SEED certifies seed profiles. CAP --seed X prints one profile.
// CAP --words reads binary words, one per line, and reports capped prefix costs.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using Height = std::uint64_t;

Height shortcut(Height x) {
    if ((x & 1) == 0) return x / 2;
    if (x > (std::numeric_limits<Height>::max() - 1) / 3)
        throw std::overflow_error("native trajectory exceeds checked uint64 arithmetic");
    return (3 * x + 1) / 2;
}

struct CappedBasin {
    std::vector<int> next;
    std::vector<int> parity;

    explicit CappedBasin(int cap) {
        if (cap < 2 || cap > 10000000) throw std::invalid_argument("cap must lie in [2,10^7]");
        // Reverse breadth-first order is decreasing distance to the first hit.
        std::vector<int> labels = {1};
        std::vector<int> index(cap + 1, -1);
        index[1] = 0;
        for (std::size_t head = 0; head < labels.size(); ++head) {
            int z = labels[head];
            auto add = [&](int y) {
                if (y <= cap && index[y] < 0) {
                    index[y] = static_cast<int>(labels.size());
                    labels.push_back(y);
                }
            };
            add(2 * z);
            if (z % 3 == 2) add((2 * z - 1) / 3);
        }
        for (int z : labels) {
            next.push_back(index[static_cast<int>(shortcut(z))]);
            parity.push_back(z & 1);
            if (next.back() < 0) throw std::logic_error("uncapped successor in basin");
        }
    }

    // old[k] is the minimal number of edits to reach the physical k-th state.
    void consume(int bit, std::vector<int>& old, std::vector<int>& row) const {
        for (std::size_t k = 0; k < old.size(); ++k) row[k] = old[k] + 1;
        for (std::size_t k = 0; k < old.size(); ++k) {
            int& cost = row[next[k]];
            cost = std::min(cost, old[k] + (parity[k] != bit));
        }
        // Positive-cost insertions following the last charged native step.
        // All non-root edges point to an earlier index. The one root edge to
        // state 2 is processed last; repeating the cycle can improve no cost.
        for (std::size_t k = old.size(); k-- > 0;) {
            int& cost = row[next[k]];
            cost = std::min(cost, row[k] + 1);
        }
        old.swap(row);
    }
};

struct Certificate {
    int cost = 1;
    int date = 0;
    int first_hit = 0;
    Height peak = 1;
};

Certificate profile(const CappedBasin& basin, Height x, bool print_dates) {
    std::vector<int> bits;
    Height state = x;
    Certificate cert;
    for (; state != 1; state = shortcut(state)) {
        if (bits.size() >= 1000000) throw std::runtime_error("first hit not observed by 10^6");
        cert.peak = std::max(cert.peak, state);
        bits.push_back(static_cast<int>(state & 1));
    }
    cert.first_hit = static_cast<int>(bits.size());
    cert.date = cert.first_hit + 1;  // The native path can append the one even step.
    std::vector<int> old(basin.next.size(), 0), row(old.size());
    for (int i = 0; i < cert.first_hit; ++i) {
        basin.consume(bits[i], old, row);
        int date = i + 1;
        int upper = std::min(old[0], cert.first_hit - date);
        if (upper > cert.cost || (upper == cert.cost && date < cert.date)) {
            cert.cost = upper;
            cert.date = date;
        }
        if (print_dates) std::cout << date << ' ' << old[0] << ' ' << upper << '\n';
    }
    return cert;
}

int main(int argc, char** argv) {
    try {
        if (argc != 3 && argc != 4) throw std::invalid_argument("supply CAP LAST_SEED, or CAP --seed X");
        int cap = std::stoi(argv[1]);
        CappedBasin basin(cap);
        if (argc == 3 && std::string(argv[2]) == "--words") {
            std::string bits;
            while (std::getline(std::cin, bits)) {
                std::vector<int> old(basin.next.size(), 0), row(old.size());
                std::cout << 0;
                for (char bit : bits) {
                    if (bit != '0' && bit != '1') throw std::invalid_argument("binary word required");
                    basin.consume(bit - '0', old, row);
                    std::cout << ' ' << old[0];
                }
                std::cout << '\n';
            }
            return 0;
        }
        if (argc == 4) {
            if (std::string(argv[2]) != "--seed") throw std::invalid_argument("unrecognized option");
            Height x = std::stoull(argv[3]);
            if (x == 0) throw std::invalid_argument("positive seed required");
            Certificate c = profile(basin, x, true);
            std::cout << "summary " << x << ' ' << c.cost << ' ' << c.date << ' ' << c.first_hit << ' ' << c.peak << '\n';
            return 0;
        }
        int last = std::stoi(argv[2]);
        if (last < 1 || last > 10000000) throw std::invalid_argument("last seed must lie in [1,10^7]");
        int maximum = 0, max_source = 0, max_date = 0, normalized_source = 0;
        double normalized = 0;
        for (int seed = 1; seed <= last; ++seed) {
            Certificate c = profile(basin, seed, false);
            if (c.cost > maximum) {
                maximum = c.cost;
                max_source = seed;
                max_date = c.date;
            }
            // Use log2(x+1) so the standard seed x=1 has finite ratio.
            double ratio = c.cost / std::log2(seed + 1.0);
            if (ratio > normalized) { normalized = ratio; normalized_source = seed; }
        }
        std::cout << "cap vertices seeds max_upper attaining_seed first_date max_upper_per_log2(x+1) attaining_seed\n";
        std::cout << cap << ' ' << basin.next.size() << ' ' << last << ' ' << maximum << ' ' << max_source << ' ' << max_date << ' ' << std::setprecision(8) << normalized << ' ' << normalized_source << '\n';
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
