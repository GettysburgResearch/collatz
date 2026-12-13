// Exact real interval cover for STEERING.md, using signed 128-bit integers.
// c++ -O3 -std=c++17 check_adaptive.cpp -o /tmp/cover && /tmp/cover
#include <algorithm>
#include <iostream>
#include <iterator>
#include <map>

using Int = __int128;
constexpr int last = 50;
Int scale, weight[last + 1], epsilon;
int length;
std::map<Int, Int> gaps;

// The closed intervals in gaps contain every point not yet covered.
void remove_interval(Int a, Int b) {
    auto it = gaps.lower_bound(a);
    if (it != gaps.begin() && std::prev(it)->second > a) --it;
    while (it != gaps.end() && it->first < b) {
        auto [low, high] = *it;
        it = gaps.erase(it);
        if (low < a) gaps.emplace(low, a);
        if (high > b) gaps.emplace(b, high);
    }
}

// These tests only prune the search. Skipping any branch is safe.
bool useful(Int a, Int b) {
    auto it = gaps.upper_bound(a);
    if (it != gaps.end() && it->first < b) return true;
    return it != gaps.begin() && std::prev(it)->second > a;
}

// x is the scaled sum of i terms, with latest exponent q.
void search(Int x, int i, int q) {
    if (i == length) {
        Int extra = std::min((x * epsilon) >> 45, weight[q] << i);
        remove_interval(x, x + extra);
        return;
    }
    for (int j = q; j <= last; ++j) {
        Int term = weight[j] << i;
        if (x + term > scale) continue;
        Int limit = x + (term << std::min(length - i + 1, length < 9 ? 2 : 3));
        if (!useful(x, limit)) break;
        if (useful(x + term, limit)) search(x + term, i + 1, j);
    }
}

int main() {
    scale = 1;
    for (int j = 0; j < last; ++j) scale *= 3;
    weight[0] = scale;
    for (int j = 1; j <= last; ++j) weight[j] = weight[j-1] / 3 * 2;
    gaps.emplace(2 * scale / 3, scale);
    Int n = 1, d = 1;
    for (length = 1; length <= 11 && !gaps.empty(); ++length) {
        n *= 343;
        d *= 40;
        epsilon = (d << 45) / (n - d);
        search(0, 0, 0);
        std::cout << "length " << length << ", remaining gaps " << gaps.size() << '\n';
    }
    return gaps.empty() ? 0 : 1;
}
