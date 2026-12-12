// Exact verifier for BASIN.md. Compile as C++17, with assertions enabled.
// Reads basin_words.txt from standard input. Only integral arithmetic is used.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>
#ifdef NDEBUG
#error "This verifier requires assertions."
#endif
using namespace std;
using U = uint64_t;

// Verify an alternative inverse path. A pair (h,d) represents 2^h*x+d.
// Restricting 0 <= h <= 9 on intermediate dates only reduces the search.
bool verify_word(const string &word) {
    assert(1 <= word.size() && word.size() <= 25);
    for (char ch : word) assert(ch == '1' || ch == '2');
    if (word[0] != '2') return false;
    set<pair<int,U>> reachable{{0,0}}, next;
    for (int i = int(word.size()) - 1; i > 0; --i) {
        int a = word[i] - '0';
        next.clear();
        for (auto [h,d] : reachable) {
            assert(h >= 0 && h <= 9 && d < (U(1) << 50));
            for (int b = max(1,a-h); b <= 9+a-h; ++b) {
                int k = h+b-a;
                U num = (U(1) << k) + (d << b) - 1;
                if (num % 3 == 0) next.emplace(k, num/3);
            }
        }
        reachable.swap(next);
    }
    // The last backward step takes native exponent 1 in place of 2.
    for (auto [h,d] : reachable)
        if (h == 0 && d % 3 == 1 && d <= 10000) return true;
    return false;
}

// Automaton memory is a suffix which is also a proper prefix of a forbidden
// word. Number 0 denotes empty memory. A negative index means rejection.
struct Suffix { int len, total, id; };
struct Node {
    int length;
    vector<Suffix> append[2], back;
};
vector<Node> nodes;
constexpr int bits = 14, mask = (1 << bits) - 1;

void prepare() {
    string word;
    set<string> words;
    while (cin >> word) {
        assert(verify_word(word));
        words.insert(word);
    }
    assert(words.size() == 855);
    map<string,int> index;
    for (auto const &x : words) {
        for (int i = 0; i < int(x.size()); ++i) {
            string p = x.substr(0,i);
            if (words.count(p)) break;
            if (!index.count(p)) index.emplace(p,int(index.size()));
        }
    }
    assert(index.at("") == 0 && index.size() * 2 <= mask);
    nodes.resize(index.size());
    auto fill = [&](const string &y, vector<Suffix> &out) {
        for (int i = 0; i < int(y.size()); ++i) {
            string s = y.substr(i);
            int id = words.count(s) ? -1 : index.count(s) ? index.at(s) : 0;
            if (id != 0) {
                int total = 0;
                for (char x : s) total += x - '0';
                out.push_back({int(s.size()), total, id});
            }
        }
    };
    for (auto const &[x,id] : index) {
        nodes[id].length = int(x.size());
        for (int a = 1; a <= 2; ++a)
            fill(x+char('0'+a), nodes[id].append[a-1]);
        fill(x,nodes[id].back);
    }
    cout << "verified " << words.size() << " words, " << nodes.size()
         << " prefix states\n";
}

int advance_to[1 << bits][2], shorten[1 << bits], depth[1 << bits];
// An individual register encodes twice the memory index plus current tag.
// Recover the starting tag of each suffix from the ending tag and clocks.
void update(const vector<int> &B, int j) {
    int wind = B[j+1] - B[j];
    auto follow = [&](const vector<Suffix> &list, int z, int cap) {
        int out = 0;
        for (auto [l,t,id] : list) {
            if (l > cap || l > j+1 || z+B[j+1]-B[j+1-l]-t != 1) continue;
            if (id < 0) return -1;
            if (!out) out = id;
        }
        return 2*out+z;
    };
    for (int i = 0; i < int(nodes.size()); ++i) {
        for (int w = 0; w < 2; ++w) {
            int x = i*2+w;
            depth[x] = nodes[i].length;
            shorten[x] = follow(nodes[i].back,w,11);
            for (int z = 0; z < 2; ++z) {
                int a = wind + z - w;
                advance_to[x][z] = (1 <= a && a <= 2) ?
                    follow(nodes[i].append[a-1],z,25) : -1;
            }
        }
    }
}

// Reorder the two pairs and the two members of either pair. Reading from
// the low bits reverses the resulting list, also preserving pair equality.
U encode(int a, int b, int c, int d) {
    if (a > b) swap(a,b);
    if (c > d) swap(c,d);
    if (a > c || (a == c && b > d)) { swap(a,c); swap(b,d); }
    return (((((U(a) << bits) | b) << bits) | c) << bits) | d;
}

// Flat hash table. Keys are compared in full. Multiplication in the hash
// alone uses unsigned wraparound. All count sums are overflow checked.
constexpr int table_bits = 20, size_table = 1 << table_bits;
struct Table {
    U keys[size_table], vals[size_table];
    int used[size_table], count;
    void push(U key, U x) {
        int h = U((key ^ (key >> 23)) * 0x9e3779b97f4a7c15ULL) >> (64-table_bits);
        while (keys[h] && keys[h] != key+1) h = (h+1) & (size_table-1);
        if (!keys[h]) {
            keys[h] = key+1;
            vals[h] = 0;
            used[count++] = h;
            assert(count < size_table/2);
        }
        assert(vals[h] <= UINT64_MAX-x);
        vals[h] += x;
    }
    void clear() {
        for (int i = 0; i < count; ++i) keys[used[i]] = 0;
        count = 0;
    }
} first_table, second_table;

constexpr int quartet[] = {0,15,5,9,6,10};
constexpr U scale = 1000000000000ULL;
constexpr U start[] = {970*scale,1980*scale,4780*scale};
int group(int w) { return w == 0 ? 0 : w == 15 ? 1 : 2; }

void run() {
    // These winding floors and the two rotation blocks are verified
    // independently by basin_rotation.py, using powers of two and three.
    vector<int> B;
    for (int i = 0; i <= 971; ++i) B.push_back((i+13)*15849625LL/10000000);
    Table *cur = &first_table, *nxt = &second_table;
    for (int w : quartet) {
        U mass = start[group(w)] / (group(w) == 2 ? 4 : 1);
        cur->push(encode(w&1,(w>>1)&1,(w>>2)&1,(w>>3)&1),mass);
    }
    for (int j = 0; j < 971; ++j) {
        update(B,j);
        nxt->clear();
        U total[3] = {};
        for (int k = 0; k < cur->count; ++k) {
            int cell = cur->used[k];
            U key = cur->keys[cell]-1;
            int x[4];
            for (int i = 0; i < 4; ++i) { x[i] = key & mask; key >>= bits; }
            U mass = cur->vals[cell];
            U v = mass/3 + (mass%3 != 0); // upward rounding
            for (int z : quartet) {
                int y[4], best = 0;
                bool legal = true;
                for (int r = 0; r < 4; ++r) {
                    y[r] = advance_to[x[r]][(z>>r)&1];
                    if (y[r] < 0) { legal = false; break; }
                    if (depth[y[r]] > depth[y[best]]) best = r;
                }
                if (!legal) continue;
                for (int r = 0; r < 4; ++r) if (r != best) {
                    y[r] = shorten[y[r]];
                    assert(y[r] >= 0);
                }
                nxt->push(encode(y[0],y[1],y[2],y[3]),v);
                int g = group(z);
                assert(total[g] <= UINT64_MAX-v);
                total[g] += v;
            }
        }
        swap(cur,nxt);
        if (j+1 == 665 || j+1 == 971) {
            cout << "block " << j+1 << ", registers " << cur->count << ", mass";
            for (int g = 0; g < 3; ++g) {
                cout << ' ' << total[g];
                assert(total[g] < 9*(start[g]/10));
            }
            cout << " < 0.9 of input componentwise\n";
        }
    }
}

int main() {
    prepare();
    run();
}
