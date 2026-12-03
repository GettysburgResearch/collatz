// Directed prime sums for the (13,14,14;27) logarithm certificate.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using Integer = std::int64_t;
using Wide = __int128_t;
constexpr Integer limit = 1LL << 27;
constexpr Integer unit = 1LL << 30;
constexpr Integer fixed_point = 1LL << 44;
constexpr Integer divisions = 8192;

int exponent(Integer value) { return 63 - __builtin_clzll(value); }

Integer ceil_ratio(Wide numerator, Wide denominator) {
    return static_cast<Integer>((numerator + denominator - 1) / denominator);
}

Integer ceil_root(Integer value) {
    Integer root = static_cast<Integer>(std::sqrt(static_cast<double>(value)));
    while (Wide(root) * root < value) ++root;
    while (root && Wide(root - 1) * (root - 1) >= value) --root;
    return root;
}

struct Bounds { Integer low, high; };
std::vector<Bounds> theta_table;
std::vector<Integer> powers, power_sums, logarithms;

Integer table_index(Integer value) {
    if (value < (1 << 15)) return value;
    int e = exponent(value), shift = e - 15;
    return (Integer(shift + 1) << 15) + ((value - (1LL << e)) >> shift);
}

void prepare_tables() {
    for (Integer j = 0; j <= divisions; ++j) {
        Integer z = Wide(fixed_point) * j / (2 * divisions + j);
        Integer z_squared = Wide(z) * z / fixed_point;
        Integer term = z, sum = 0;
        for (int h = 1; h <= 41; h += 2) {
            sum += term / h;
            term = Wide(term) * z_squared / fixed_point;
        }
        logarithms.push_back(2 * sum / (fixed_point / unit));
    }
    std::vector<bool> composite(limit + 1);
    for (Integer p = 2; p * p <= limit; ++p) {
        if (!composite[p]) {
            for (Integer x = p*p; x <= limit; x += p) composite[x] = true;
        }
    }
    Bounds running{0, 0};
    std::vector<std::pair<Integer, Integer>> proper_powers;
    for (Integer x = 0; x <= limit; ++x) {
        if (x >= 2 && !composite[x]) {
            int e = exponent(x);
            Integer j = ((x * divisions) >> e) - divisions;
            Integer low = e * logarithms[divisions] + logarithms[j];
            Integer high = e * (logarithms[divisions] + 2) + logarithms[j + 1] + 2;
            running.low += low;
            running.high += high;
            if (x * x <= limit) {
                for (Integer y = x*x; y <= limit; y *= x) proper_powers.push_back({y, high});
            }
        }
        if (table_index(x) == static_cast<Integer>(theta_table.size())) theta_table.push_back(running);
    }
    theta_table.push_back(running);
    std::sort(proper_powers.begin(), proper_powers.end());
    Integer sum = 0;
    for (auto [x, h] : proper_powers) {
        sum += h;
        powers.push_back(x);
        power_sums.push_back(sum);
    }
}

Wide lower_theta(Integer x) {
    if (x < limit) return theta_table[table_index(x)].low;
    return Wide(unit)*x - ceil_ratio(Wide(unit)*x, 50000000)
           - ceil_ratio(Wide(237)*unit*ceil_root(x), 100);
}

Wide upper_theta(Integer x) {
    if (x < limit) return theta_table[table_index(x) + 1].high;
    return Wide(unit)*x + ceil_ratio(Wide(unit)*x, 50000000);
}

Wide upper_psi(Integer x) {
    if (x >= limit) return upper_theta(x) + ceil_ratio(Wide(94)*unit*ceil_root(x), 100);
    auto count = std::upper_bound(powers.begin(), powers.end(), x) - powers.begin();
    return upper_theta(x) + (count ? power_sums[count - 1] : 0);
}

int main() {
    int count;
    if (!(std::cin >> count) || count != 180) throw std::runtime_error("expected 180 prime ranges");
    std::vector<std::array<Integer, 4>> bands(count);
    for (auto &band : bands) {
        for (auto &x : band) {
            if (!(std::cin >> x) || x <= 0) throw std::runtime_error("invalid prime range endpoint");
        }
    }
    prepare_tables();
    constexpr Integer start = 16000000, finish = 1LL << 36;
    Integer worst = 0, location = 0, cells = 0;
    for (Integer low = start; low < finish;) {
        Integer high = std::min(finish, low + low/48000);
        Wide cost = upper_psi(28*high/27 + 4)
                    + Wide(2)*(exponent(2*high + 4) + 1)*(logarithms[divisions] + 2);
        for (auto [a, b, c, d] : bands) {
            Integer left = Wide(high)*a/b, right = (Wide(low)*c - 1)/d;
            if (left < right) {
                cost -= std::max(Wide(0), lower_theta(right) - upper_theta(std::max(Integer(7), left)));
            }
        }
        Integer cost_per_billion = ceil_ratio(cost*1000000000LL, Wide(low)*unit);
        if (cost_per_billion > worst) { worst = cost_per_billion; location = low; }
        ++cells;
        low = high;
    }
    if (cells != 401606 || worst != 981128701 || location != 29860317)
        throw std::runtime_error("prime cost transcript mismatch");
    std::cout << "joined " << cells << " cells from " << start << " through " << finish
              << ", maximum cost in billionths " << worst << " at " << location << '\n';
}
