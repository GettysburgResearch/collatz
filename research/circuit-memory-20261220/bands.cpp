// Complete finite tests for direct synthesis in WIRE.md.
// c++ -O3 -std=c++17 bands.cpp -o /tmp/bands && /tmp/bands
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <vector>

struct Differences {
    int B, M = 1;
    std::vector<int> cols;
    std::vector<unsigned char> seen;
    void generate(int k, int start, int left, int c) {
        if (!left) { cols.push_back(c); return; }
        for (int j=start; j<=k-left; ++j)
            generate(k, j+1, left-1, 3*c+(1<<j));
    }
    Differences(int k, int s): B(1<<k) {
        for (int i=0; i<s; ++i) M *= 3;
        generate(k, 0, s, 0);
        std::sort(cols.begin(), cols.end());
        seen.resize(cols.back()-cols.front()+1);
        // Only these two parameter pairs are used. Absolute values are < 2^27.
        for (size_t i=0; i<cols.size(); ++i)
            for (size_t j=i; j<cols.size(); ++j)
                seen[cols[j]-cols[i]]=1;
        std::printf("%d/%d: %zu columns, span %zu\n", k, s, cols.size(), seen.size()-1);
    }
    int hit(int x) const {
        size_t v=std::abs(x);
        return v<seen.size() && seen[v];
    }
};

int main() {
    const int n=9;
    const Differences a(18,12), b(17,11);
    int mrow=n, mcol=n;
    for (int r=1-a.B; r<a.M; ++r) {
        std::array<int,n> rows{}, cols{};
        for(int i=0;i<n;++i) for(int j=0;j<n;++j) {
            int val=a.hit(r+a.B*j-a.M*i);
            rows[i]+=val;
            cols[j]+=val;
        }
        auto good=[](auto counts) {
            return int(std::count_if(counts.begin(), counts.end(),
                                     [](int count){ return count>=5; }));
        };
        mrow=std::min(mrow,good(rows));
        mcol=std::min(mcol,good(cols));
    }
    int mlast=n;
    for(int u=0;u<b.M;++u) {
        int best=0;
        for(int q=-64;q<=64;++q) {
            int count=0;
            for(int i=0;i<n;++i) count+=b.hit(u-b.M*(q+i));
            best=std::max(best,count);
        }
        mlast=std::min(mlast,best);
    }
    std::printf("min good rows %d, min good columns %d, min best terminal support %d\n",
                mrow,mcol,mlast);
    if (mrow<6 || mcol<6 || mlast<4) return 1;
}
