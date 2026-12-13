// Exact modular autocorrelations of the biased binary parity address.
// Compile with c++ -std=c++17 -O3 moment.cpp -o moment.
// The proof of the rational bounds and the entry point are in check_moment.py.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

using u8 = std::uint8_t;
using u32 = std::uint32_t;
using u64 = std::uint64_t;
using u128 = __uint128_t;
constexpr int depth = 24;
constexpr u32 n = u32(1) << depth;
constexpr std::array<u32,7> primes = {
    1107296257, 1224736769, 1711276033, 1811939329,
    2013265921, 2113929217, 2130706433
};

static void require(bool b) {
    if (!b) { std::cerr << "Arithmetic check failed.\n"; std::exit(1); }
}

template <u32 p> u32 mul(u32 a, u32 b) {
    return u32(u64(a) * b % p);
}

template <u32 p> u32 power(u32 a, u32 e) {
    u32 b = 1;
    for (; e; e >>= 1) {
        if (e & 1) b = mul<p>(a,b);
        a = mul<p>(a,a);
    }
    return b;
}

template <u32 p> void ntt(std::vector<u32>& a, u32 root) {
    static_assert(p < (u32(1) << 31));
    for (u32 i = 0, j = 0; i < n; ++i) {
        if (i < j) std::swap(a[i],a[j]);
        if (i+1 < n) {
            u32 bit = n/2;
            while (j & bit) { j ^= bit; bit >>= 1; }
            j ^= bit;
        }
    }
    std::vector<u32> twiddle(n/2);
    for (u32 h = 1; h < n; h <<= 1) {
        const u32 step = power<p>(root,n/(2*h));
        twiddle[0] = 1;
        for (u32 j = 1; j < h; ++j) twiddle[j] = mul<p>(step,twiddle[j-1]);
        for (u32 i = 0; i < n; i += 2*h) {
            for (u32 j = 0; j < h; ++j) {
                const u32 u = a[i+j], v = mul<p>(twiddle[j],a[i+h+j]);
                a[i+j] = u+v >= p ? u+v-p : u+v;
                a[i+h+j] = u >= v ? u-v : u+p-v;
            }
        }
    }
}

template <u32 p, u32 g> void add_residue(std::vector<u64>& out,
                                        const std::vector<u8>& grade) {
    static_assert((p-1)%n == 0);
    const u32 omega = power<p>(g,(p-1)/n);
    require(power<p>(omega,n/2) == p-1);
    std::vector<u32> a(n);
    u32 weights[depth+1];
    for (int j = 0; j <= depth; ++j)
        weights[j] = mul<p>(power<p>(13,j),power<p>(8,depth-j));
    for (u32 i = 0; i < n; ++i) a[i] = weights[grade[i]];
    ntt<p>(a,omega);
    a[0] = mul<p>(a[0],a[0]);
    for (u32 i = 1; i <= n/2; ++i)
        a[i] = a[n-i] = mul<p>(a[i],a[n-i]);
    ntt<p>(a,power<p>(omega,p-2));
    u32 f = n;
    for (u32 q : primes) if (p != q) f = mul<p>(f,q);
    const u32 inv = power<p>(f,p-2);
    require(mul<p>(f,inv) == 1);
    // Unsigned wraparound retains the fractional part on the scale 2^64.
    for (u32 i = 0; i < n; ++i)
        out[i] += u64((u128(mul<p>(a[i],inv)) << 64)/p);
    std::cerr << "Prime " << p << " done.\n";
}

static u32 upper(u128 x) {
    const u128 y = ((x+14)*218513996*1000000 >> 65)+1;
    require(y < (u128(1) << 32));
    return u32(y);
}

int main() {
    std::vector<u8> grade(n);
    for (u32 i = 0; i < n; ++i) {
        u64 x = i;
        for (int t = 0; t < depth; ++t) {
            const u64 b = x & 1;
            grade[i] += u8(b);
            x = (x + b*(2*x+1))/2;
        }
    }
    std::vector<u64> a(n);
    add_residue<primes[0],10>(a,grade);
    add_residue<primes[1],3>(a,grade);
    add_residue<primes[2],29>(a,grade);
    add_residue<primes[3],13>(a,grade);
    add_residue<primes[4],31>(a,grade);
    add_residue<primes[5],5>(a,grade);
    add_residue<primes[6],3>(a,grade);

    std::vector<u32> b(n/2),d(n/2);
    for (u32 j = 0; j < n/2; ++j) {
        const u64 x = a[j], y = a[j+n/2];
        b[j] = upper(u128(x)+y);
        d[j] = upper(x>y ? x-y : y-x);
    }
    std::sort(b.begin(),b.end());
    std::sort(d.begin(),d.end());
    for (u32 j = 0; j < n/2;) {
        u32 i = j+1;
        while (i < n/2 && b[i] == b[j] && d[i] == d[j]) ++i;
        std::cout << b[j] << ' ' << d[j] << ' ' << i-j << '\n';
        j=i;
    }
}
