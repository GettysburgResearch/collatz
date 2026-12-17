
// Exact finite check for BINARY.md. Compile as C++20 with optimization.
// No external solver, external data, or floating-point arithmetic is used.
#include <algorithm>
#include <array>
#include <bit>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <tuple>
#include <vector>

using namespace std;
using Vec = array<int, 4>;
using Matrix = array<Vec, 4>;
using Word = uint64_t;                     // Polynomials over F_2 in Z = T^b
using Poly = bitset<256>;                  // Coefficients indexed by powers of T
using Support = vector<int>;

namespace {
constexpr int limit = 100;
Vec d, m, e, s;
Matrix q, cap;
int upper[4][4][41];
int N, total, active, a, b;
array<Word, 4> P;                          // P_i = 1 + g_i
vector<pair<int, int>> options;
vector<tuple<int, int, array<Word, 4>>> rejected;
long long orders_tested, pairs_tested, faces_tested, systems_tested;

int sum(const Vec &v) { return accumulate(v.begin(), v.end(), 0); }
int ceiling(int n, int k) { return (n + k - 1) / k; }
int order(Word v) { return countr_zero(v); }
int degree(Word v) { return int(bit_width(v)) - 1; }
int residue(int t) { return t * a % b; }

Word polynomial_gcd(Word u, Word v) {
    while (u) {
        if (degree(u) < degree(v)) swap(u, v);
        u ^= v << (degree(u) - degree(v));
    }
    return v;
}

// Test the relaxed clock by intersecting rational intervals for z = 200 theta.
bool clock() {
    int lo = 200, l = 1, hi = 317, h = 1;
    auto row = [&](int p, int u) {           // p <= u*z
        if (!u) return p <= 0;
        if (u > 0 && p*l > lo*u) { lo = p; l = u; }
        if (u < 0 && p*h > hi*u) { hi = -p; h = -u; }
        return lo*h <= hi*l;
    };
    for (int j = 0; j < 4; ++j) {
        if (!row(200*d[j], m[j])) return false;
        for (int i = 0; i < j; ++i) {
            if (!row(200*(d[j]-d[i]), m[j]-m[i])) return false;
            int k = d[j] - m[i];
            for (int u = i; u < j; ++u)
                for (int v = u+1; v <= j; ++v)
                    k = min(k, e[u]+e[v]+1);
            if (!row(117*d[i]+200*d[j]-317*k, m[j]-k)) return false;
        }
    }
    return true;
}

// Upper bound on q_ij as a function of q_ii. Cache the two power-test bounds.
void edge_bounds(int i, int j) {
    static short memo[101][41][101][41][2];
    short *key = memo[d[i]][e[i]][d[j]][e[j]];
    if (!key[1]) {
        int bound = min(d[i], d[j]-m[i]-1), cost = 10000;
        for (int k = 1; k <= 12; ++k) for (int l = 1; l <= k; ++l) {
            int top = max(k*d[i], l*d[j]);
            bound = min(bound, top-min(k*m[i], l*m[j]));
            if (l == 1 && k*m[i] < m[j])
                cost = min(cost, d[i]+e[i]+top-min((k+1)*m[i], m[j]));
        }
        key[0] = short(bound);
        key[1] = short(cost);
    }
    int bound = key[0];
    if (!e[i]) bound = min(bound, 2*e[j]);
    if (!e[j]) bound = min(bound, e[i] == 1 ? 0 : 2*e[i]);
    for (int t = 0; t <= e[i]; ++t)
        upper[i][j][t] = min(bound, (key[1]-t)/2);
    cap[i][j] = cap[j][i] = upper[i][j][0];
}

// Fast projection of the linear system to exponents divisible by 2b.
bool projected() {
    Word rows[64]{}, right = 0;
    for (int i = 0; i < 4; ++i) {
        Word p = 1;
        for (int j = 0; j < 4; ++j) if (j != i) {
            Word z = p;
            for (Word g = P[j]^1; g; g &= g-1) p ^= z << order(g);
        }
        for (Word g = P[i]^1; g; g &= g-1)
            if (!(order(g)%2)) right ^= p << (order(g)/2);
        for (int t = ceiling(m[i], 2*b); t <= d[i]/(2*b); ++t) {
            Word v = p << t;
            while (v && rows[order(v)]) v ^= rows[order(v)];
            if (v) rows[order(v)] = v;
        }
    }
    while (right && rows[order(right)]) right ^= rows[order(right)];
    return !right;
}

// Arithmetic in the quotient by the ideal of valuation >= 1.
Support multiply(const Support &p, const Support &q0) {
    Poly w;
    for (int i : p) for (int j : q0)
        if (residue(i)+residue(j) < b) w.flip(i+j);
    Support out;
    for (int i = 0; i <= total; ++i) if (w[i]) out.push_back(i);
    return out;
}

Poly shift(const Support &p, int t) {
    Poly w;
    for (int i : p) if (residue(i)+residue(t) < b) w.set(i+t);
    return w;
}

bool linear_system(const array<Support, 4> &G) {
    ++systems_tested;
    array<Support, 4> F;
    Support B{0};
    for (int i = 0; i < 4; ++i) {
        F[i] = {0};                         // (1+G_i)^2
        for (int n : G[i]) F[i].push_back(2*n);
        Support h = G[i];
        h.push_back(0);
        B = multiply(B, h);
    }
    array<Poly, 256> basis{};
    auto reduce = [&](Poly row) {
        for (int i = 0; i <= total; ++i) if (row[i]) {
            if (basis[i][i]) row ^= basis[i];
            else { basis[i] = row; return false; }
        }
        return true;
    };
    Poly right;
    for (int i = 0; i < 4; ++i) {
        Support u{0};
        for (int j = 0; j < 4; ++j) if (j != i) u = multiply(u, F[j]);
        for (int t : G[i]) right ^= shift(u, t);
        for (int t = m[i]; t <= d[i]; ++t) reduce(shift(u, t));
    }
    for (int t = 1; t <= total/2; ++t) if (2*residue(t) >= b) {
        Poly row = shift(B, t);
        row.flip(2*t);
        reduce(row);
    }
    return reduce(right);
}

// Dyadic single-digit restriction, also applied to the fractional coefficients.
bool allowed(int t) {
    if (t >= m[1]) return true;
    for (int u = 1; u*m[0] <= t; u *= 2)
        if (t%u == 0 && t/u <= d[0] && (t*a/b+1)%u == 0) return true;
    return false;
}

bool lift() {
    if (!projected()) return false;
    array<Support, 4> G;
    vector<pair<int, int>> extra;
    for (int i = 0; i < 4; ++i) {
        for (int t = ceiling(m[i], 2); t <= d[i]/2; ++t) {
            if (!residue(t)) {
                if ((P[i] >> (t/b)) & 1) G[i].push_back(t);
            } else if (2*residue(t) < b && allowed(t)) {
                extra.emplace_back(i, t);
            }
        }
    }
    auto visit = [&](auto &self, size_t pos) -> bool {
        if (pos == extra.size()) return linear_system(G);
        if (self(self, pos+1)) return true;
        auto [i, t] = extra[pos];
        G[i].push_back(t);
        if (self(self, pos+1)) return true;
        G[i].pop_back();
        return false;
    };
    return visit(visit, 0);
}


// Enumerate on-circle pair degrees, which are all multiples of b.
bool circle_counts() {
    Matrix y{};
    for (int i = 1; i < 4; ++i) for (int j = i+1; j < 4; ++j)
        y[i][j] = min(q[i][j]/b, 2*degree(polynomial_gcd(P[i], P[j]))) * b;
    for (int u = 0; u <= y[1][2]; u += b)
    for (int v = 0; v <= y[1][3]; v += b)
    for (int w = 0; w <= y[2][3]; w += b) {
        Vec twice{0, 2*s[1]-u-v, 2*s[2]-u-w, 2*s[3]-v-w};
        bool ok = true;
        for (int i = 1; i < 4; ++i)
            if (twice[i] < 0 || twice[i] > 2*q[i][i] || twice[i]%(2*b)) ok = false;
        if (ok) return true;
    }
    return false;
}

bool face(int i) {
    if (i == 4) {
        if (!circle_counts()) return false;
        auto key = make_tuple(a, b, P);
        if (find(rejected.begin(), rejected.end(), key) != rejected.end()) return false;
        ++faces_tested;
        if (lift()) return true;
        rejected.push_back(key);
        return false;
    }
    if (!(active >> i & 1)) {
        P[i] = 1;
        s[i] = 0;
        return face(i+1);
    }
    int h = 2*q[i][i];
    for (int j = 1; j < 4; ++j) if (i != j && (active >> j & 1)) h += q[i][j];
    Word choices = 0;
    for (int t = ceiling(m[i], 2*b); t <= h/(2*b); ++t)
        if (allowed(t*b)) choices |= Word(1) << t;
    for (Word g = choices; g; g = (g-1)&choices) {
        P[i] = g | 1;
        s[i] = degree(g)*b;
        if (face(i+1)) return true;
    }
    return false;
}

// Necessary capacity for the on-circle degrees, given upper bounds on pairs.
bool fits(const Matrix &edges, const Vec &loops, int mask, int v) {
    for (int i = 1; i < 4; ++i) if (mask >> i & 1) {
        int capacity = 2*(loops[i]/v);
        for (int j = 1; j < 4; ++j)
            if (i != j && (mask >> j & 1)) capacity += edges[i][j]/v;
        int need = 2*ceiling(m[i], 2*v);
        if (need > capacity || v*need > d[i]) return false;
    }
    return true;
}

void check_pairs() {
    ++pairs_tested;
    int g = e[3]-q[3][3];
    if (g < 2 && !q[0][1] && !q[0][2] && !q[1][2]) return;
    if (!g && N%2) {
        for (int i = 0; i < 3; ++i)
            if (q[i][3]%2 == 0 && d[i] == q[i][3]+2*q[i][i]) return;
    }
    Vec loops{0, q[1][1], q[2][2], q[3][3]};
    for (auto [mask, v] : options) if (fits(q, loops, mask, v)) {
        active = mask;
        b = v;
        for (a = 1; a < b; a += 2) if (gcd(a,b) == 1 && face(0)) {
            fprintf(stderr, "Surviving case at degree %d\n", N);
            exit(1);
        }
    }
}

void enumerate_pairs() {
    options.clear();
    for (int mask : {10, 12, 14}) {
        int stop = d[(mask&2) ? 1 : 2]/2;
        for (int v = 2; v <= stop; v += 2)
            if (fits(cap, e, mask, v)) options.emplace_back(mask, v);
    }
    if (options.empty()) return;
    rejected.clear();                       // d and m are now fixed
    int k1 = d[1]/4+1, k2 = d[2]/3+1;
    for (int t = N/8+1; t <= e[3]; ++t) {
        q[3][3] = t;
        int p = total/2-N+t;
        for (int x = 0; x <= min(p,e[0]); ++x)
        for (int y = 0; y <= min(p-x,e[1]); ++y)
        for (int z = 0; z <= min(p-x-y,e[2]); ++z) {
            q[0][0] = x; q[1][1] = y; q[2][2] = z;
            int c0 = d[0]-2*x, c1 = d[1]-2*y, c2 = d[2]-2*z;
            // u=q01, v=q02, w=q12. Their sum is l.
            int l = p-x-y-z;
            int wl = max(0, l-c0), wh = min({l, l-c0+upper[0][3][x], upper[1][2][y]});
            int vl = max(0, l-c1+k1), vh = min({l, l-c1+upper[1][3][y], upper[0][2][x]});
            int ul = max(0, l-c2+k2), uh = min({l, l-c2+upper[2][3][z], upper[0][1][x]});
            for (int u = max(ul,l-vh-wh); u <= min(uh,l-vl-wl); ++u)
            for (int v = max(vl,l-u-wh); v <= min(vh,l-u-wl); ++v) {
                int w = l-u-v;
                q[0][1] = q[1][0] = u; q[0][2] = q[2][0] = v; q[1][2] = q[2][1] = w;
                q[0][3] = q[3][0] = c0-u-v;
                q[1][3] = q[3][1] = c1-u-w;
                q[2][3] = q[3][2] = c2-v-w;
                check_pairs();
            }
        }
    }
}

void orders(int i, bool monomial) {
    if (i == 4) {
        ++orders_tested;
        if (!clock()) return;
        for (int j = 1; j < 4; ++j)
            for (int k = 0; k < j; ++k) edge_bounds(k, j);
        if (cap[1][3]*4 <= d[1] || cap[2][3]*3 <= d[2]) return;
        for (int k = 0; k < 4; ++k) if (sum(cap[k]) < d[k]-2*e[k]) return;
        enumerate_pairs();
        return;
    }
    int gap = d[i]-(i ? d[i-1] : 0);
    int low = max(ceiling(200*d[i],317), d[i]-2*gap/5);
    if (i) low = max(low, m[i-1]+ceiling(200*gap,317));
    int hi = d[i]-int(monomial);
    if (i == 3) hi = min({hi, total/2, (7*N-1)/8});
    for (m[i] = low; m[i] <= hi; ++m[i]) {
        e[i] = d[i]-m[i];
        if (i && 117*gap < min(317*e[i], 200*e[i]+117*m[i-1])) continue;
        orders(i+1, monomial || !e[i]);
    }
}
} // namespace

int main() {
    for (N = 1; N <= limit; ++N) {
        d[3] = N;
        for (d[0] = 1; 4*d[0] < N; ++d[0])
        for (d[1] = max(d[0]+1, N/12+1); 2*d[1] < N; ++d[1])
        for (d[2] = max(d[1]+1, N/8+1); 3*d[2] < 2*N; ++d[2]) {
            total = sum(d);
            if (total%2 == 0) orders(0, false);
        }
        if (N%5 == 0 || N == limit) {
            printf("Through degree %d: %lld order lists, %lld pairings, "
                   "%lld faces, %lld full systems, no survivors.\n",
                   N, orders_tested, pairs_tested, faces_tested, systems_tested);
            fflush(stdout);
        }
    }
}
