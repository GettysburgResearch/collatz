// Finite Fourier bounds used by FOURTH.md. C++17 and compiler 128-bit integers.
// All analytic comparisons, including the error bound, are in the note.

#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

using i64 = std::int64_t;
using u64 = std::uint64_t;
using i128 = __int128;
using u128 = unsigned __int128;

static void require(bool condition) {
    if (!condition) {
        std::cerr << "Fourier control failed\n";
        std::exit(EXIT_FAILURE);
    }
}

constexpr i64 scale = i64(1) << 29;
constexpr i64 large = i64(1) << 55;
constexpr i64 circle = 226375608064910088LL;  // floor(2*pi*large)
constexpr int warmup = 128;

struct Complex {
    std::int32_t x, y;
};

static Complex narrow(i64 x, i64 y) {
    require(x >= -2*scale && x <= 2*scale && y >= -2*scale && y <= 2*scale);
    return {std::int32_t(x), std::int32_t(y)};
}

static Complex product(Complex a, Complex b) {
    return narrow((i64(a.x)*b.x - i64(a.y)*b.y)/scale,
                  (i64(a.x)*b.y + i64(a.y)*b.x)/scale);
}

template<i64 weight>
static Complex mix(Complex a, Complex b) {
    return narrow(((1000000-weight)*a.x + weight*b.x)/1000000,
                  ((1000000-weight)*a.y + weight*b.y)/1000000);
}

using Table = std::array<Complex, 65536>;
static Table first, second;

static void prepare(Table& table, unsigned shift) {
    const i128 t = circle >> shift;
    const i128 c = large - t*t/(2*large);
    const i128 s = t - ((t*t/large)*t)/(6*large);
    i128 x = large, y = 0;
    for (auto& value : table) {
        value = narrow(i64(x/(large/scale)), i64(y/(large/scale)));
        auto nx = (x*c - y*s)/large;
        auto ny = (y*c + x*s)/large;
        x = nx;
        y = ny;
    }
}

static Complex phase(u64 k, u64 modulus) {
    const auto bits = (k << 32)/modulus;  // 0 <= k < modulus < 2^32
    return product(first[bits >> 16], second[bits & 65535]);
}

struct Energy {
    u128 value = 0;
    void add(Complex a) {
        const auto norm = u128(i64(a.x)*a.x + i64(a.y)*a.y);
        const auto before = value;
        value += norm*norm;
        require(value >= before);
    }
    // Ceiling in units of 2^-40.  scale^4 = 2^116.
    u64 upper() const {
        return u64(value >> 76) + ((value & ((u128(1) << 76)-1)) != 0);
    }
};

template<i64 weight>
static u64 binary() {
    // Keep all frequencies, retaining only odd ones in the final energy.
    std::vector<Complex> previous(1, {scale, 0});
    for (u64 modulus = 2; modulus <= (u64(1) << 20); modulus *= 2) {
        const u64 half = modulus/2;
        const u64 inverse = (modulus%3 == 2 ? modulus+1 : 2*modulus+1)/3;
        require((inverse*3)%modulus == 1);
        std::vector<Complex> next(modulus);
        for (u64 t = 0; t < modulus; ++t) {
            const u64 v = (t*inverse)%modulus;
            const auto root = phase((modulus-v)%modulus, modulus);
            next[t] = mix<weight>(previous[t%half], product(root, previous[v%half]));
        }
        previous.swap(next);
    }
    Energy total;
    for (std::size_t t = 1; t < previous.size(); t += 2) {
        total.add(previous[t]);
    }
    return total.upper();
}

static u64 ternary() {
    // Primitive frequencies in order 1,2,4,... modulo consecutive powers of 3.
    std::vector<Complex> previous(1, {scale, 0});
    unsigned modulus = 1;
    for (int n = 1; n <= 18; ++n) {
        const unsigned period = 2*modulus;
        modulus *= 3;
        unsigned frequency = 1, index = 0;
        Complex state{0, 0};
        std::vector<Complex> next(n < 18 ? period : 0);
        Energy total;
        for (unsigned j = 0; j < period + warmup; ++j) {
            if (j >= warmup) {
                if (n < 18) {
                    next[j%period] = state;
                } else {
                    total.add(state);
                }
            }
            const auto root = phase(frequency, modulus);
            state = mix<627000>(state, product(root, previous[index]));
            if (++index == previous.size()) index = 0;
            frequency *= 2;
            if (frequency >= modulus) frequency -= modulus;
            if (j+1 == period) require(frequency == 1 && index == 0);
        }
        if (n == 18) return total.upper();
        previous.swap(next);
    }
    std::abort();
}

int main() {
    prepare(first, 16);
    prepare(second, 32);
    const auto two = binary<626878>();
    std::cout << "Binary primitive fourth moment in units of 2^-40: "
              << two << std::endl;
    require(two == 6379509);
    const auto internal = binary<611460>();
    const auto final_word = binary<601054>();
    std::cout << "Tilted binary moments in units of 2^-40: "
              << internal << " " << final_word << std::endl;
    require(internal == 3118929 && final_word == 1858065);
    const auto three = ternary();
    std::cout << "Ternary primitive fourth moment in units of 2^-40: "
              << three << std::endl;
    require(three == 2356307649ULL);
}
