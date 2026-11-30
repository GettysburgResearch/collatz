#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <stdexcept>
#include <vector>

// The highest bit cap is exclusive. Entry k of a bit vector means that the
// ordinary, nonreduced sum of two terminal affine carries is exactly k.
using Words = std::vector<uint64_t>;
using Wide = unsigned __int128;

static void addShift(Words& to, const Words& from, uint64_t shift,
                     size_t wordCap) {
    if (from.empty() || shift >= 64ULL * wordCap) return;
    size_t offset = shift / 64;
    unsigned b = shift % 64;
    size_t count = std::min(from.size(), wordCap - offset);
    size_t out = std::min(wordCap, offset + count + (b != 0));
    if (to.size() < out) to.resize(out);
    if (b == 0) {
        for (size_t i = 0; i < count; ++i) to[offset + i] |= from[i];
        return;
    }
    for (size_t i = 0; i < count; ++i) to[offset + i] |= from[i] << b;
    size_t higher = std::min(count, wordCap - offset - 1);
    for (size_t i = 0; i < higher; ++i) to[offset+i+1] |= from[i] >> (64-b);
}

static uint64_t power3(int e) {
    uint64_t v=1;
    for (int i=0; i<e; ++i) v *= 3;
    return v;
}

static Words sumCarries(int t, int g, size_t cap) {
    size_t wordCap = (cap+63)/64;
    const int side = g+1;
    std::vector<Words> current(side*side);
    current[0] = {1};
    for (int d=0; d<t; ++d) {
        std::vector<Words> next(side*side);
        int least = std::max(0,g-(t-d-1)), most=std::min(g,d+1);
        for (int i=least; i<=most; ++i) for (int j=i; j<=most; ++j) {
            Words &dest=next[i*side+j];
            for (int left=0; left<=1 && left<=i; ++left)
                for (int right=0; right<=1 && right<=j; ++right) {
                    int a=i-left, b=j-right;
                    // The new odd digit, when present, is odd number i or j.
                    uint64_t shift=0;
                    if (left) shift += power3(g-i) << d;
                    if (right) shift += power3(g-j) << d;
                    const auto& source=current[std::min(a,b)*side+std::max(a,b)];
                    addShift(dest,source,shift,wordCap);
                }
        }
        current.swap(next);
    }
    return std::move(current[g*side+g]);
}

static bool present(const Words& bits, size_t k) {
    return k/64 < bits.size() && ((bits[k/64] >> (k%64)) & 1);
}

static bool hasRun(Wide mask, int length) {
    // A 1 at position i in block represents 2^j successive initial bits.
    Wide block=mask, possible=~Wide(0);
    int used=0;
    for (int width=1; width<=length; width*=2) {
        if (length & width) {
            possible &= block >> used;
            if (!possible) return false;
            used += width;
        }
        if (2*width<=length) block &= block >> width;
    }
    return possible != 0;
}

static void checkHigh() {
    constexpr int q=1<<22, p=4782969; // 3^14
    constexpr size_t cap=size_t(16)*q;
    auto carries=sumCarries(22,14,cap);
    std::vector<uint8_t> reverse(p);
    for (size_t d=6ULL*q; d<cap; ++d)
        if (present(carries,d)) ++reverse[d%p];
    int reverseMin=*std::min_element(reverse.begin(),reverse.end());
    if (reverseMin<1) throw std::runtime_error("uncovered reverse high residue");
    std::vector<uint16_t> window(q);
    std::vector<uint8_t> step(q);
    for (int m=0; m<q; ++m) {
        int residue=(q-(int64_t(p)*m)%q)%q;
        for (int j=0; j<16; ++j)
            if (present(carries,size_t(j)*q+residue)) window[m] |= 1u << j;
        auto ceilImage = [=](int64_t v){return (p*v+q-1)/q;};
        step[m]=ceilImage(int64_t(m)+1)-ceilImage(m);
    }
    // Window bit j is the sum ceil(p*m/q)+j. The table repeats after q,
    // translated by p. Insert successive adjacent source sums by the recurrence.
    std::vector<Wide> current(q), next(q);
    for (int len=1; len<=94; ++len) {
        for (int m=0;m<q;++m) {
            next[m]=Wide(window[m]) | (current[(m+1)&(q-1)] << step[m]);
            if (!hasRun(next[m],len+1))
                throw std::runtime_error("forward interval fails to grow");
        }
        current.swap(next);
    }
    std::printf("High 22/14, all %d reverse residues covered in [6q,16q), minimum %d.\n",p,reverseMin);
    std::printf("All %d starts at each of 94 interval sizes have an output run one longer.\n",q);
}

static void checkLow() {
    constexpr int t=11,g=6,q=1<<t,p=729;
    // A single forward word has intercept below (3/2)^g, hence this sum
    // of two intercepts is below 24.
    constexpr size_t cap=24*q;
    auto carries=sumCarries(t,g,cap);
    std::vector<uint8_t> seen(p);
    for (size_t d=0;d<cap;++d) if (present(carries,d)) seen[d%p]=1;
    if (*std::min_element(seen.begin(),seen.end())==0)
        throw std::runtime_error("uncovered reverse low residue");
    std::printf("Low 11/6, all %d reverse residues covered in [0,24q).\n",p);
}

static void checkSmall() {
    for (int t=1; t<=8; ++t) {
        std::vector<std::vector<size_t>> byGrade(t+1);
        for (int word=0; word<(1<<t); ++word) {
            size_t carry=0;
            int grade=0;
            for (int i=0; i<t; ++i) if ((word>>i)&1) {
                carry=3*carry+(1u<<i);
                ++grade;
            }
            byGrade[grade].push_back(carry);
        }
        for (int g=0;g<=t;++g) {
            const auto& row=byGrade[g];
            size_t cap=1+2*(*std::max_element(row.begin(),row.end()));
            std::vector<uint8_t> exact(cap);
            for (auto a:row) for (auto b:row) exact[a+b]=1;
            auto computed=sumCarries(t,g,cap);
            for (size_t i=0;i<cap;++i)
                if (present(computed,i)!=bool(exact[i]))
                    throw std::runtime_error("small word-pair cross-check failed");
        }
    }
    std::printf("Complete pair-word cross-check matched at all grades through eight ticks.\n");
}

int main() {
    checkSmall();
    checkHigh();
    checkLow();
}
