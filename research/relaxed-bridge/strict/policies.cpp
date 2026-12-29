// Integer check of the forward and backward finite policies in Typical.md.
// c++ -O3 -std=c++17 -Wall -Wextra -pedantic policies.cpp -o /tmp/policies
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

namespace {
using I = std::int64_t;
constexpr int two = 65536, three = 59049;
constexpr I scale = 1000000;
constexpr int p3[] = {1, 3, 9, 27};
void check(bool ok) { if (!ok) throw std::runtime_error("policy check failed"); }

struct Action { int b, k, z; };
using Actions = std::vector<std::vector<Action>>;
Actions options(bool forward) {
    const int m = forward ? two : three;
    Actions acts(m);
    for (int x=0; x<m; ++x) {
        if (forward) {
            for (int k=x%2; k<=3; k+=2) {
                const int a=p3[k]*(2*x+1)-1;
                check(a%4==0);
                acts[x].push_back({1,k,(a/4)%(m/2)});
            }
        } else {
            if (x%3==0) continue;
            for (int b=1; b<=8; ++b) for (int k=1; k<=3; ++k) {
                const int num=(x<<(b+1))+1-p3[k];
                if (num%(2*p3[k])) continue;
                const int z=num/(2*p3[k]);
                check(z>=0);
                if (z%3) acts[x].push_back({b,k,z%(m/p3[k])});
            }
        }
        check(!acts[x].empty());
    }
    return acts;
}

void solve(bool forward) {
    const int m = forward ? two : three;
    const int denom = forward ? 2 : 27;
    const auto acts=options(forward);
    std::vector<I> v(m), next(m);
    for (int r=0; r<=500; ++r) {
        I worst=-(I(1)<<50);
        for (int x=0; x<m; ++x) if (!acts[x].empty()) {
            I best=I(1)<<50;
            for (const auto a:acts[x]) {
                const int count=forward ? 2 : p3[a.k];
                const I cost=forward ? a.k*scale-2*scale/5
                                     : a.b*scale-993*scale/1000*a.k;
                I sum=0;
                for (int j=0; j<count; ++j) sum+=v[a.z+j*(m/count)];
                best=std::min(best,denom*(cost-v[x])+(denom/count)*sum);
            }
            worst=std::max(worst,best);
            // Potential search only. The check uses best before rounding.
            next[x]=v[x]+best/(2*denom);
            check(next[x]>=-10000000000LL && next[x]<=10000000000LL);
        }
        if (worst<=0) {
            std::cout<<(forward?"Forward":"Backward")<<" passed at iteration "
                     <<r<<", maximum scaled residual "<<worst<<'\n';
            return;
        }
        v.swap(next);
    }
    check(false);
}
}
int main() {solve(true);solve(false);}
