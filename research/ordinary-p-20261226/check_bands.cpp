// Independent finite coverage tests for Neighbor.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <set>
#include <utility>

constexpr int k = 18, B = 1 << k, M = 531441;
using i64 = long long;

std::pair<int, int> iterate(int x, bool &above, int credit=0) {
    int q = 0, p = 1;
    above = true;
    for (int j=0; j<k; ++j) {
        if (x%2) { x=(3*x+1)/2; ++q; p*=3; }
        else x/=2;
        if (i64(p)*(credit ? M : 1) <= i64(2<<j)*(credit ? B : 1))
            above = false;
    }
    return {q, x};
}

int main() {
#ifdef NDEBUG
    return 1;
#endif
    std::vector<int> c(B, -1), V, ports;
    for (int x=0; x<B; ++x) {
        bool rises;
        auto [q,y] = iterate(x, rises);
        if (q!=12) continue;
        const auto z = i64(B)*y - i64(M)*x;
        assert(0 < z && z < (1<<26));
        c[x] = int(z);
        V.push_back(c[x]);
        if (x%2==1 && c[x-1]>0 && rises && M+c[x]-c[x-1]==-6*B)
            ports.push_back(y+6);
    }
    assert(V.size()==18564 && ports.size()==30);
    bool ok;
    auto [q, y] = iterate(72359-6, ok, 1);
    assert(ok && q==12 && c[72359]>0);
    assert(-6*M+c[72359-6]-c[72359]==-6*B);
    int bad=0;
    i64 inv = (M+1)/2, step = 1, p = inv;
    for (int i=0; i<18; ++i) step=step*inv%M;
    bool previous = false;
    for (int j=0; j<=19683; ++j) {
        if (j==19683) assert(p==inv);
        std::vector<int> z;
        for (int r:ports) z.push_back(int(r*p%M));
        std::sort(z.begin(),z.end());
        z.push_back(z.front()+M);
        int gap=0;
        for (int i=0;i<30;++i) gap=std::max(gap,z[i+1]-z[i]);
        bool skip = gap>=M/4-1;
        assert(!skip || !previous);
        if (j<19683) bad+=int(skip);
        previous=skip;
        p=p*step%M;
    }
    assert(bad==432);
    std::cout << ports.size()<<" ports, "<<bad<<" skipped lengths, no adjacent skips\n";

    std::set<int> R{-6};
    for (int i=0;i<3;++i) {
        std::set<int> next;
        for (int e:R) for (int x=0;x<B;++x) {
            if (c[x]<0) continue;
            int j=(x+e+B)%B;
            if (c[j]<0) continue;
            i64 t=i64(M)*e+c[j]-c[x];
            assert(t%B==0);
            next.insert(int(t/B));
        }
        R.swap(next);
        std::cout<<"reachable after "<<i+1<<" blocks: "<<R.size()<<"\n";
    }
    for (int i=-400;i<=400;++i) assert(R.count(i));
    std::sort(V.begin(), V.end());
    int span=V.back()-V.front();
    std::vector<unsigned char> seen(span+1);
    for (int hi:V) for (int lo:V) {
        if (lo>hi) break;
        seen[hi-lo]=1;
    }
    for (int i=0;i<9;++i) assert(seen[i*M]);
    int row_min=9, col_min=9;
    for (int u=1-B;u<M;++u) {
        std::array<int,9> row{}, col{};
        for (int i=0;i<9;++i)
            for (int j=0;j<9;++j) {
                int v=std::abs(u+B*j-M*i);
                if (v<=span && seen[v]) {++row[i]; ++col[j];}
            }
        int nr=0,nc=0;
        for (int i=0;i<9;++i) {nr+=row[i]>=5;nc+=col[i]>=5;}
        row_min=std::min(row_min,nr);
        col_min=std::min(col_min,nc);
    }
    std::cout<<"minimum good rows and columns: "<<row_min<<" "<<col_min<<"\n";
    assert(row_min>=6 && col_min>=6);
}
