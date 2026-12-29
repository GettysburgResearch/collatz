// Construct and independently replay every affine row in Three.md.
// Build with g++ -O3 -std=c++17 check_three.cpp -o /tmp/check_three
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

using Word = unsigned __int128;
constexpr int MaxClock = 82;
constexpr int MaxOdds = 12;
constexpr int MaxEdits = 3;
constexpr int Block = 8;
struct Certificate {
    Word edits;  // bit zero is the first departure
    unsigned gaps;  // low two bits are the first inverse block length
};

void require(bool test) {
    if (!test) {
        std::fputs("certificate error\n", stderr);
        std::abort();
    }
}

Word checked(Word x, unsigned a, unsigned b = 0) {
    require(x <= (~Word(0) - b) / a);
    return x * a + b;
}

// Only this replay and the binary splitting in main are needed for soundness.
// The search below can discard legal candidates without compromising a pass.
int replay(int b, Word r, Certificate w, bool delayed) {
    Word width = Word(1) << b;
    Word slope = width, offset = r;
    int edits = 0, odds = 0;
    for (int i = 0; i < b; ++i, w.edits >>= 1) {
        require(slope % 2 == 0);
        unsigned ups = offset % 2;
        if (w.edits & 1) {
            require(slope % 4 == 0 && offset % 4 == 3);
            if (delayed)
                require(i > 0 && slope % 3 == 0 && offset % 3 != 0);
            ups += 2;
            ++edits;
        }
        for (unsigned j = 0; j < ups; ++j) {
            slope = checked(slope, 3);
            offset = checked(offset, 3, 1);
        }
        require(offset % 2 == 0);
        slope /= 2;
        offset /= 2;
    }
    require(!w.edits && edits <= MaxEdits);
    for (; w.gaps; w.gaps >>= 2) {
        unsigned h = w.gaps & 3;
        require(h > 0 && ++odds <= MaxOdds);
        slope = checked(slope, 1u << h);
        offset = checked(offset, 1u << h) - 1;
        require(slope % 3 == 0 && offset % 3 == 0);
        slope /= 3;
        offset /= 3;
        require(slope % 2 == 0 && offset % 2 == 1);
    }
    require(slope > 0 && checked(slope, 50) <= 49 * width);
    require(offset > 0);
    // Skip n=1 on the residue r=1.
    if (r == 1) {
        require(offset <= ~Word(0) - slope);
        offset += slope;
        r += width;
    }
    require(checked(offset, 50) <= 49 * r);
    return edits;
}

namespace search {
struct Inverse { unsigned cost, gaps; };
struct Move { unsigned add, odd, count, mask; };
Word power[75];
std::vector<Inverse> inverse[MaxOdds + 1];
std::vector<Move> moves[Block + 1][2 << Block];

void generate(std::vector<Move>& list, int length, int i, Move m) {
    if (i == length) {
        list.push_back(m);
        return;
    }
    unsigned x = m.add;
    bool odd = x & 1;
    generate(list, length, i + 1, {
        (odd ? 3*x+1 : x) / 2, m.odd + odd, m.count, m.mask});
    if (m.count < MaxEdits && x % 4 == 3)
        generate(list, length, i + 1, {
            (27*x+13) / 2, m.odd + 3, m.count + 1, m.mask | (1u << i)});
}

void prepare() {
    power[0] = 1;
    for (int i = 1; i < 75; ++i) power[i] = 3 * power[i - 1];
    // Minimum 3^(d-p) * 2^L for at most d inverse blocks and total length L.
    inverse[0].push_back({1, 0});
    for (int d = 1; d <= MaxOdds; ++d) {
        for (unsigned y = 0; y < power[d]; ++y) {
            Inverse best{unsigned(power[d]), 0};
            for (unsigned h = 1; h <= 3; ++h) {
                unsigned x = y << h;
                if (x % 3 != 1) continue;
                auto v = inverse[d - 1][(x / 3) % unsigned(power[d - 1])];
                if ((v.cost << h) < best.cost)
                    best = {v.cost << h, (v.gaps << 2) | h};
            }
            inverse[d].push_back(best);
        }
    }
    for (int len = 1; len <= Block; ++len) {
        for (unsigned x = 0; x < (2u << len); ++x) {
            auto& list = moves[len][x];
            generate(list, len, 0, {x, 0, 0, 0});
            std::stable_sort(list.begin(), list.end(),
                [](Move a, Move b) { return a.count < b.count; });
        }
    }
}

int clock, limit;
unsigned cap[75];
Word width;

void setup(int b) {
    clock = b;
    width = Word(1) << b;
    limit = 0;
    for (int i = 0; i < 75; ++i) {
        int d = std::min(i, MaxOdds);
        cap[i] = unsigned(std::min(power[d], 49*width / (50*power[i-d])));
        if (cap[i] >= (1u << d)) limit = i;
    }
}

bool visit(Word y, int a, int left, unsigned used, Word mask, Certificate& result) {
    if (!left) {
        int d = std::min(a, MaxOdds);
        auto v = inverse[d][y % unsigned(power[d])];
        if (v.cost > cap[a]) return false;
        result = {mask, v.gaps};
        return true;
    }
    int len = std::min(left, Block);
    // One further bit decides the allowed class of the last edit in a block.
    bool last = left == len;
    unsigned low = unsigned(y) & (((last ? 1u : 2u) << len) - 1);
    Word hi = (y - low) >> len;
    for (auto m : moves[len][low]) {
        if (used + m.count > MaxEdits) break;
        if (last && (m.mask >> (len - 1))) continue;
        if (a + int(m.odd) > limit) continue;
        if (visit(hi * power[m.odd] + m.add, a + m.odd, left - len,
                  used + m.count, mask | (Word(m.mask) << (clock - left)), result))
            return true;
    }
    return false;
}
}  // namespace search

void cover(bool delayed) {
    std::vector<Word> open{1};
    unsigned totals[MaxEdits + 1] = {};
    int end = delayed ? MaxClock : 59;
    int depth = 1;
    for (int b = 2; b <= end && !open.empty(); ++b) {
        std::vector<Word> next;
        search::setup(b);
        for (Word base : open) {
            for (Word r : {base, base + (Word(1) << (b - 1))}) {
                Certificate w;
                bool found = delayed
                    ? search::visit((3*r+1)/2, 1, b-1, 0, 0, w)
                    : search::visit(r, 0, b, 0, 0, w);
                if (found)
                    ++totals[replay(b, r, w, delayed)];
                else
                    next.push_back(r);
            }
        }
        open.swap(next);
        depth = b;
    }
    require(open.empty());
    std::printf("delay %d, depth %d, edit counts %u %u %u %u\n",
        int(delayed), depth, totals[0], totals[1], totals[2], totals[3]);
    std::fflush(stdout);
}

int main() {
    search::prepare();
    cover(false);
    cover(true);
    std::puts("PASS");
}
