// Independent interval replay of the inverse turn lemma.
// Compile with C++17 on a compiler supporting signed 128-bit integers.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <vector>

namespace {
using Int = __int128_t;
using Mask = std::uint64_t;
using Grid = std::array<Mask,200*180>;
constexpr int S=200000*(1<<12), T=100*(1<<19);
constexpr int cutoff=99999*(S/100000), half=cutoff/2;
constexpr int E=6;
constexpr Mask full=~Mask(0);

void require(bool ok) {
    if (!ok) throw std::runtime_error("inverse replay assertion failed");
}

// Grids for all units and for each of the two unit classes modulo 3.
std::array<Grid,3> load(const char *file) {
    std::ifstream in(file,std::ios::binary);
    std::array<Grid,3> grids;
    for (auto &g:grids) g.fill(full);
    for (int j=0;j<200*180;++j) {
        for (int y=0;y<243;++y) {
            Mask m=0;
            for (int b=0;b<8;++b) {
                int v=in.get();
                require(v>=0);
                m|=Mask(v)<<(8*b);
            }
            if (y%3) grids[y%3][j]&=m;
        }
        grids[0][j]=grids[1][j]&grids[2][j];
    }
    require(in.peek()==std::char_traits<char>::eof());
    return grids;
}

int index(int scaled) {
    require(scaled>=20 && scaled<20480);
    int r=0;
    while (scaled>=40) { scaled/=2; r+=20; }
    return r+scaled-20;
}

// a,b bound the half-coordinate U/2, with denominator den.
// c,d bound the inverse slope, with the same denominator.
// The second coordinate V is (U/2) divided by that slope.
Mask cells(const Grid &grid,Int a,Int b,Int den,Int c,Int d,Mask wanted) {
    if (a*64<den || b>=16*den || a*16<d || b>=32*c) return 0;
    int i=index(int(1280*a/den)), j=index(int(320*a/d));
    Mask m=wanted&grid[i*180+j];
    if (!m) return 0;
    int I=index(int(1280*b/den)), J=index(int(320*b/c));
    require(i<=I && I<200 && j<=J && J<180);
    for (int u=i;u<=I && m;++u)
        for (int v=j;v<=J && m;++v) m&=grid[u*180+v];
    return m;
}

// Generate actual forward prefixes from 0. Their clocks also determine
// the resulting residues for every lift of an input divisible by 64.
struct Prefix { int p,q,y; }; // p=3^a, q=2^b
void prefixes(std::vector<Prefix> &out,int maxa,int maxb,
              int a=0,int b=0,int p=1,int y=0) {
    if (b) out.push_back({p,1<<b,y});
    if (b==maxb) return;
    int value=y, power=p;
    for (int k=0;k<=3 && a+k<=maxa;++k) {
        if (value%2==0)
            prefixes(out,maxa,maxb,a+k,b+1,power,value/2);
        value=3*value+1;
        power*=3;
    }
}

struct Token {
    int e,d,g;
    bool operator<(const Token &other) const {
        return std::tie(e,d,g)<std::tie(other.e,other.d,other.g);
    }
};
using Bag=std::vector<Token>;

void compact(Bag &z) {
    std::sort(z.begin(),z.end());
    std::size_t n=0;
    for (auto item:z) {
        if (n && z[n-1].e==item.e && z[n-1].d==item.d) --n;
        z[n++]=item; // keep the largest available allowance
    }
    z.resize(n);
}

int scale(int e) { require(-1<=e && e<=E); return 32<<(e+1); }

// At representative n, a token (e,d,g) has value 64*2^e*n+d.
// Doubling k times, then subtracting one and dividing by 3,
// computes the new offset directly. n+3j gives the same offset.
Bag next(const Bag &s,int n,int t,int child) {
    Bag out;
    out.reserve(2*s.size());
    for (auto [e,d,g]:s) if (e>0) {
        std::int64_t v=scale(e)*n+d;
        for (int k=0;e+k-t<=E;++k,v*=2) {
            if (!k && !g) continue;
            if ((v-1)%3) continue;
            int f=e+k-t;
            auto u=(v-1)/3-scale(f)*child;
            require(-1000000<u && u<1000000);
            out.push_back({f,int(u),k ? 2 : g-1});
        }
    }
    return out;
}

struct Replay {
    const Grid &grid;
    bool initial, raised;
    std::vector<Prefix> pre;
    std::uint64_t visits=0, boxes=0;
    int work=0;
    Replay(const Grid &m,bool init=false,bool high=false)
        :grid(m),initial(init),raised(high) {
        prefixes(pre,raised?6:3,raised?6:4);
    }

    // q and h have denominator den. L,H are the original marker
    // endpoints with denominator T. The only rounding here is in
    // enclosing the product q times the original marker.
    void inject(Bag &z,bool root,Int q0,Int q1,Int den,Int h,int L,int H) {
        Int l=h+q0*L/T, u=h+(q1*H+T-1)/T;
        for (int e=0;e<=E;++e) {
            int p=1<<e;
            Int low=p*l-den/2, high=p*u-den/2;
            int start=int(high/den)-17, finish=int(low/den)+1;
            for (int d=start;d<=finish;++d) {
                Mask bit=Mask(1)<<((d%64+64)%64);
                if (cells(grid,low-d*den,high-d*den,den,p*q0,p*q1,bit))
                    z.push_back({e,d,int(d%2==0)});
            }
            if (!root) continue;
            // Signed offset 0. All possible lifts require a prefix
            // witness. The upper marker range guarantees n is even.
            Mask missing=raised ? 0x5555555555555555ULL : full;
            for (auto [a,b,y]:pre) {
                int r=p*a;
                Int bias=b*(den/2+y*den);
                Mask m=cells(grid,r*l-bias,r*u-bias,den*b,r*q0,r*q1,full);
                if (!m) continue;
                for (int n=0;n<64;++n)
                    if ((m>>((y+r*64*n/b)%64))&1)
                        missing&=~(Mask(1)<<n);
                if (!missing) {
                    z.push_back({e,0,1});
                    break;
                }
            }
        }
    }

    bool explore(int depth,Int den,Int q0,Int q1,Int h,int L,int H,
                 bool parked,Bag s) {
        if (--work<0) return false;
        ++visits;
        require(0<q0 && q0<=q1 && q1<=den);
        require(-32*den<=h && h<32*den);
        int cap=(parked?174:150)*(T/100);
        if (depth && 20*h>=q1 && h*T<=(cap-H)*q0) return true;
        if (depth || !initial) inject(s,!depth,q0,q1,den,h,L,H);
        compact(s);
        for (int n=depth?0:1;n<3;++n) {
            bool success=false;
            for (auto [e,d,g]:s) {
                if (e>0) break;
                if ((scale(e)*n+d)%3) { success=true; break; }
            }
            if (success) continue;
            if (depth==40) return false;
            for (int t:{1,2}) {
                Int dn=3*den;
                int p=1<<t;
                Int a=std::max(p*q0,half*(dn/S));
                Int b=std::min(p*q1,cutoff*(dn/S));
                if (a>b) continue;
                // Use a centered representative h' of p*(64*n+h)/3.
                // Child carries are computed with n in {0,1,2}.
                Int raw=p*(64*n*den+h);
                int child=int((raw+288*den)/(192*den))-1;
                Int rem=raw-64*child*dn;
                bool stable=(3*child==p*n);
                if (!explore(depth+1,dn,a,b,rem,L,H,stable,next(s,n,t,child)))
                    return false;
            }
        }
        return true;
    }

    void cover(int a,int b,int l,int h,int d=0) {
        work=d<5?300:d<11?1800:d<16?6500:30000;
        if (explore(0,S,a,b,0,l,h,false,{})) {
            ++boxes;
            return;
        }
        require(d<36);
        if (std::int64_t(b-a)*T>=std::int64_t(h-l)*S) {
            int mid=(a+b)/2;
            require(a<mid && mid<b);
            cover(a,mid,l,h,d+1); cover(mid,b,l,h,d+1);
        } else {
            int mid=(l+h)/2;
            require(l<mid && mid<h);
            cover(a,b,l,mid,d+1); cover(a,b,mid,h,d+1);
        }
    }
    void report() const {
        std::cout<<"Boxes "<<boxes<<" visits "<<visits<<std::endl;
    }
};
}

int main(int argc,char **argv) {
    require(argc==2);
    auto grids=load(argv[1]);
    Replay start(grids[0],true);
    start.work=100000;
    require(start.explore(0,S,S,S,0,0,0,false,{}));
    start.report();
    for (int i:{1,2}) {
        Replay high(grids[i],false,true);
        high.cover(half,cutoff,150*(T/100),174*(T/100));
        high.report();
        Replay middle(grids[i]);
        middle.cover(half,cutoff,50*(T/100),150*(T/100));
        middle.report();
    }
    Replay low(grids[0]);
    low.cover(half,cutoff,5*(T/100),50*(T/100));
    low.report();
    std::cout<<"PASS\n";
}
