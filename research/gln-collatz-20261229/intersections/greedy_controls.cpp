// Exact dynamic programming for finite windows of coherent unit winners.
// Compile with g++ -O3 -std=c++17 -Wall -Wextra greedy_controls.cpp -o /tmp/greedy
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <vector>
using U = unsigned long long;
using W = __uint128_t;
struct Best {
    U value; // best intercept times 2^(4*n)
    int total; // halving count of greedy path
    bool good;
    int first;
};
int main() {
    std::vector<Best> older(3, Best{0,0,true,0});
    for (int d=1; d<=13; ++d) {
        int q=older.size();
        std::vector<Best> now(q*3);
        int hist[3][3][53]={};
        int total=0;
        for (int y=1; y<3*q; ++y) {
            if (y%3==0) continue;
            W best=0;
            int b=0, z=0;
            W least=0;
            for (int g=1; g<=d+5; ++g) {
                U a=(U(y)<<g)-1;
                if (a%3 || !(a%9)) continue;
                int x=(a/3)%q;
                assert(x%3);
                W score=((W(1)<<(4*(d-1)))+3*W(older[x].value))<<(d+5-g);
                if (!b) {b=g;z=x;least=score;}
                best=std::max(best,score);
            }
            // Previous optima have denominator dividing 2^(4*(d-1)).
            // Test the corresponding bound at this depth too.
            assert((best & ((W(1)<<(d+1))-1))==0);
            W val=best>>(d+1);
            assert(b && b<=4 && val==U(val));
            int sum=b+older[z].total;
            bool good=older[y%q].good && older[z].good && best==least;
            int initial=d==1 ? z%3 : older[z].first;
            now[y]={U(val),sum,good,initial};
            if(good) {++hist[initial][y%3][sum]; ++total;}
        }
        std::printf("%d %d %d",d,2*q,total);
        for(int i=1;i<=2;++i)for(int y=1;y<=2;++y)
            for(int j=d; j<=4*d; ++j)std::printf(" %d",hist[i][y][j]);
        std::puts("");
        older.swap(now);
    }
}
