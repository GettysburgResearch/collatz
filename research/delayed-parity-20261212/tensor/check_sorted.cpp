// Integer calculation for SORTED.md. The wrapper checks the printed
// histograms and all scalar comparisons. C++17 with 128-bit integers.

#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>

using i64 = std::int64_t;
using i128 = __int128;
using Pair = std::pair<i64, i64>;

constexpr i64 scale = i64(1) << 45;
#if defined(LAYER_MOMENT)
constexpr int depth = 26;
constexpr int precision = 62;
constexpr int extra = 70;
#elif defined(DEEP_MOMENT)
constexpr int depth = 24;
constexpr int precision = 61;
constexpr int extra = 18;
#else
constexpr int depth = 20;
constexpr int precision = 60;
constexpr int extra = 2;
#endif
constexpr i64 large = i64(1) << precision;
constexpr i64 circle = 226375608064910088LL; // floor(2*pi*2^55)
constexpr int length = 1 << depth;

static void require(bool condition) {
    if (!condition) {
        std::cerr << "sorted moment control failed\n";
        std::exit(EXIT_FAILURE);
    }
}

struct Complex {
    i64 x, y;
};

static Complex narrow(i128 x, i128 y) {
    require(x >= -64*scale && x <= 64*scale);
    require(y >= -64*scale && y <= 64*scale);
    return {i64(x), i64(y)};
}

static Complex product(Complex a, Complex b) {
    return narrow((i128(a.x)*b.x - i128(a.y)*b.y)/scale,
                  (i128(a.x)*b.y + i128(a.y)*b.x)/scale);
}

static std::vector<Complex> roots() {
    const i128 t = circle >> (depth+55-precision);
    const i128 c = large - t*t/(i128(2)*large);
    const i128 s = t - ((t*t/large)*t)/(i128(6)*large);
    i128 x = large, y = 0;
    std::vector<Complex> table(length);
    for (auto& value : table) {
        value = narrow(x/(large/scale), y/(large/scale));
        auto nx = (x*c - y*s)/large;
        auto ny = (y*c + x*s)/large;
        x = nx;
        y = ny;
    }
    return table;
}

static std::vector<Complex> fourier(int weight, const std::vector<Complex>& table) {
    std::vector<Complex> previous(1, {scale, 0});
    for (i64 modulus = 2; modulus <= length; modulus *= 2) {
        const i64 half = modulus/2;
        const i64 inverse = (modulus%3 == 2 ? modulus+1 : 2*modulus+1)/3;
        require((inverse*3)%modulus == 1);
        std::vector<Complex> next(modulus);
        for (i64 t = 0; t < modulus; ++t) {
            const i64 v = (t*inverse)%modulus;
            const auto root = table[(modulus-v)%modulus*(length/modulus)];
            const auto a = previous[t%half];
            const auto b = product(root, previous[v%half]);
            next[t] = narrow(((1000-weight)*a.x + weight*b.x)/1000,
                             ((1000-weight)*a.y + weight*b.y)/1000);
        }
        previous.swap(next);
    }
    return previous;
}

static void transform_squares(std::vector<Complex>& a,
                              const std::vector<Complex>& table) {
    // Input for the unnormalized positive-sign transform is |F|^2.
    for (auto& z : a) {
        z = narrow((i128(z.x)*z.x + i128(z.y)*z.y)/scale, 0);
    }
    // Bit reversal followed by radix-two butterflies.
    for (int j = 0; j < length; ++j) {
        int r = 0;
        for (int k = 0; k < depth; ++k) r = 2*r + ((j >> k)&1);
        if (j < r) std::swap(a[j], a[r]);
    }
    for (int size = 2; size <= length; size *= 2) {
        for (int start = 0; start < length; start += size) {
            for (int j = 0; j < size/2; ++j) {
                auto& low = a[start+j];
                auto& high = a[start+j+size/2];
                const auto y = product(high, table[j*(length/size)]);
                high = narrow(low.x-y.x, low.y-y.y);
                low = narrow(low.x+y.x, low.y+y.y);
            }
        }
    }
}

static i64 upper(i64 numerator) {
    // Unit of the input is 1/(2*scale). Include the certified error,
    // round strictly upward, and report in units of 10^-5.
    return i64(i128(std::abs(numerator))*100000/(2*scale)) + extra;
}

static void histogram(int weight, const std::vector<Complex>& table) {
    auto a = fourier(weight, table);
    transform_squares(a, table);
    std::vector<i64> coarse(length/2), fine(length/2);
    for (int j = 0; j < length/2; ++j) {
        coarse[j] = upper(a[j].x + a[j+length/2].x);
        fine[j] = upper(a[j].x - a[j+length/2].x);
    }
#ifdef LAYER_MOMENT
    // Odd multipliers preserve the valuation on the reduced group.
    // Keep the zero residue in a singleton block. Both arrays get
    // exactly the same block sizes before sorting.
    for (int j = 0; j < length/2; ++j) {
        const int layer = (j ? __builtin_ctz(unsigned(j)) : depth-1);
        const i64 tag = i64(layer) << 30;
        require(coarse[j] < (1<<30) && fine[j] < (1<<30));
        coarse[j] += tag;
        fine[j] += tag;
    }
#endif
    std::sort(coarse.begin(), coarse.end());
    std::sort(fine.begin(), fine.end());
    for (int j = 0; j < length/2;) {
        int k = j+1;
        while (k < length/2 && coarse[k] == coarse[j] && fine[k] == fine[j]) ++k;
#ifdef LAYER_MOMENT
        require((coarse[j] >> 30) == (fine[j] >> 30));
        std::cout << (coarse[j] >> 30) << ' ' << coarse[j]%(1<<30)
                  << ' ' << fine[j]%(1<<30) << ' ' << k-j << '\n';
#else
        std::cout << weight << ' ' << coarse[j] << ' ' << fine[j]
                  << ' ' << k-j << '\n';
#endif
        j = k;
    }
}

int main() {
    auto table = roots();
#if defined(DEEP_MOMENT) || defined(LAYER_MOMENT)
    histogram(622, table);
#else
    for (int weight : {550, 570, 580, 600, 621, 645}) histogram(weight, table);
#endif
}
