// Bounds for exceptional binary classes. Use the slots.bin checked in Three.md.
// c++ -std=c++17 -O3 -Wall -Wextra -pedantic thin.cpp -o /tmp/thin
// /tmp/thin /path/to/slots.bin
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <vector>

namespace {
using U = std::uint64_t;
using I = std::int64_t;
void require(bool ok) {
    if (!ok) throw std::runtime_error("failed verification");
}
constexpr int K=96, low=269, high=275;
constexpr I p3[]={1,3,9,27,81,243,729};
U masks[200][180][243];

void load(const char *name) {
    std::ifstream in(name,std::ios::binary);
    for (auto &row:masks) for (auto &cell:row) for (auto &m:cell) {
        m=0;
        for (int b=0;b<8;++b) {
            int x=in.get();
            require(x>=0);
            m|=U(x)<<(8*b);
        }
    }
    require(in.peek()==std::char_traits<char>::eof());
}

int edge(int i) { return (20+i%20)<<(i/20); }
int cell(int n,I a,I b) {
    require(b>0);
    if (a<edge(0)*b || edge(n)*b<=a) return -1;
    int i=0;
    while (edge(i+1)*b<=a) ++i;
    return i;
}

// At an arbitrary selected date find either a single level-zero seed
// or two level-one seeds at distance 1 or 3, for the SAME input.
void cover() {
    U required=0;
    for (int x=0;x<64;++x)
        if (x%8==7 || x%32==27) required|=U(1)<<x;
    int singles=0, pairs=0;
    for (int s=0;s<K;++s) {
        std::array<U,243> ok{};
        U prev[36][243]={};
        for (int e=0;e<=1;++e) {
            I r=p3[e];
            for (int d=1;d<=r+32;++d) {
                I bottom=K*d-r*(s+1), top=K*d-r*s;
                int il=cell(200,128000*bottom,K*r*high);
                int ih=cell(200,128000*top,K*r*low);
                int jl=cell(180,320*bottom,K);
                int jh=cell(180,320*top,K);
                if (il<0 || ih<0 || jl<0 || jh<0) continue;
                require(il<=ih && jl<=jh);
                for (int t=0;t<243;++t) {
                    int y=int((r*t+d)%243);
                    if (y%3==0) continue;
                    U mask=required;
                    for (int i=il;i<=ih && mask;++i)
                        for (int j=jl;j<=jh && mask;++j)
                            mask&=masks[i][j][y];
                    if (e==0) ok[t]|=mask;
                    else {
                        prev[d][t]=mask;
                        for (int gap:{1,3}) if (d>=gap)
                            ok[t]|=mask & prev[d-gap][t];
                    }
                }
            }
            if (e==0) for (U m:ok) for (;m;m&=m-1) ++singles;
        }
        for (U m:ok) {
            require(m==required);
            for (;m;m&=m-1) ++pairs;
        }
    }
    std::cout<<"Single: "<<singles<<", additional pair: "<<pairs-singles<<'\n';
}

constexpr int cap=5;
using State=std::vector<int>;
using Count=std::map<State,U>;
void add(U &x,U y) {
    require(x<=std::numeric_limits<U>::max()-y);
    x+=y;
}

// Encode (e,d) as e+16d. A false return certifies success on the
// entire cylinder, including lifts of the unused high bits.
bool extend(const State& in,State& out,int advance,int bit) {
    out.clear();
    int shift=std::numeric_limits<int>::max();
    for (int token:in) {
        int e=token%16;
        I d=token/16;
        for (int k=int((d+bit)%2);k<=3;k+=2) {
            int f=e+k-advance;
            if (f<0) return false;
            if (f>cap) continue;
            I num=p3[k]*(2*d+1)-1+2*p3[f]*bit;
            require(num%4==0);
            I nd=num/4;
            require(nd*16+f<=std::numeric_limits<int>::max());
            shift=std::min(shift,int(nd/p3[f]));
            out.push_back(int(nd*16+f));
        }
    }
    require(!out.empty());
    for (int& token:out)
        token-=int(16*p3[token%16]*shift);
    std::sort(out.begin(),out.end());
    out.erase(std::unique(out.begin(),out.end()),out.end());
    return true;
}

void count() {
    Count states;
    for (State s:{State{0},State{1,17},State{1,49}}) states[s]=1;
    constexpr I scale=1000000000000LL;
    I q=high*(scale/100);
    for (int b=1;b<=84;++b) {
        q=(q+1)/2; // round upward throughout
        int advance=int(q*1000<=999*scale);
        if (advance) q*=3;
        Count next;
        State out;
        U total=0;
        for (const auto& [s,n]:states) for (int bit:{0,1})
            if (extend(s,out,advance,bit)) {
                add(next[out],n);
                add(total,n);
            }
        states.swap(next);
        if (b==65 || b==84) {
            std::cout<<b<<" divisions: "<<total<<", "<<states.size()<<" states\n";
            require(total<(U(1)<<(b==65?24:27)));
        }
    }
}
}
int main(int argc,char **argv) {
    require(argc==2);
    load(argv[1]);
    cover();
    count();
    std::cout<<"PASS\n";
}
