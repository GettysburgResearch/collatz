// Optional all-generations check of the crossing proof in Final.md.
// g++ -std=c++17 -O3 -march=native check_train.cpp -o check_train
// ./check_train           checks one bit
// ./check_train --two     checks two independent data bits, both queries
// Runs the literal row update, bit packed, on a full data block against
// over a thousand query words. The sufficient asymptotic slack N>=4W from
// the theorem is replaced here by checking the actual timing inequalities.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#ifdef NDEBUG
#error Remove NDEBUG to run the checks
#endif

static int final_bit(const std::string& data, int depth) {
    assert(int(data.size()) == 2*depth+1);
    using word = std::uint64_t;
    std::vector<word> row((data.size()+63)/64+1);
    for (int i = 0; i < int(data.size()); ++i)
        if (data[i]=='1') row[i/64] |= word(1) << (i%64);
    for (int t = depth-1; t >= 0; --t) {
        const int n = (2*t+64)/64;
        for (int i = 0; i < n; ++i) {
            const word a = row[i], next = row[i+1];
            const word b = (a >> 1) | (next << 63);
            const word c = (a >> 2) | (next << 62);
            row[i] = (b|c)&~(a&b&c);
        }
    }
    return row[0]&1;
}

int main(int argc, char** argv) {
    for (int i = 0; i < 8; ++i) {
        std::string triple = "000";
        for (int j = 0; j < 3; ++j) triple[2-j] += (i >> j)&1;
        assert(final_bit(triple,1) == ((110 >> i)&1));
    }
    assert(argc==1 || (argc==2 && std::string(argv[1])=="--two"));
    const int w = argc;
    const int W = 15912, N = w==1?11000:30000, s = 12, t = 1;
    const int depth = 60*N+3*s+t, b = 20*N+w*W;
    const int read[7] = {-7,-6,-5,-11,-10,-2,-8};
    const std::string P = "11111000100110", A = "100110", E = "111011011101011100110";
    const int X[20] = {15752,15312,14844,14404,11612,8820,6028,5588,5148,4708,
                       4268,3828,3360,2920,2480,2040,1600,1160,720,280};
    for (int q = 0; q < w; ++q) {
        const int x = 20*N+q*W+8820;
        const int u = read[((20*N+s+2*t-x)%7+7)%7];
        const int m = (x-20*N-s-2*t+u)/7;
        assert(m > 1000 && 6+286*w+8*m < N);
        assert(x+100*N-7*m+5*s+u == 2*depth);
        for (int bits = 0; bits < (1<<w); ++bits) {
            std::string data(20*N,'0');
            auto pad = [&](int end) {
                while (int(data.size()) < end) data += P;
                assert(int(data.size()) == end);
            };
            for (int j = 0; j < w; ++j) {
                const int bit = (bits>>j)&1;
                for (int z = 19; z >= 0; --z) {
                    pad(20*N+j*W+X[z]-(z==5?56*bit:0));
                    data += A;
                }
            }
            pad(b);
            for (int l = 0; l < m; ++l) {
                pad(b+182+441*l);
                data += E;
            }
            assert(int(data.size()) < 2*depth+1);
            while (int(data.size()) < 2*depth+1) data += P;
            data.resize(2*depth+1);
            const int answer = final_bit(data,depth);
            std::cout << "Depth " << depth << ", " << m << " query words, input "
                      << bits << ", queried bit " << q << " gives " << answer << std::endl;
            assert(answer==((bits>>q)&1));
        }
    }
}
