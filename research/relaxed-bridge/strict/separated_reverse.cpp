// Inverse turn checker for separated edited slots. See SeparatedReverse.md.
// Compile as C++17. Supply the table exported by separated.cpp.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <vector>

namespace {
using Int = std::int64_t;
using Mask = std::uint64_t;
using Grid = std::array<Mask,200*180>;
constexpr Int S=200000*(1<<12);
constexpr int T=100*(1<<19);
constexpr int cutoff=99999*(S/100000), half=cutoff/2;
constexpr int E=6, horizon=80;
constexpr Mask full=~Mask(0);
std::uint64_t allVisits=0, allBoxes=0;

void require(bool ok) {
    if (!ok) throw std::runtime_error("separated inverse assertion failed");
}

int residue(int a,int m) {
    int r=a%m;
    return r<0?r+m:r;
}

// The second index is the outside edit flag on the left. On the
// right we always use the original (no outside edit) target row.
Mask table[200*180][2][189];
std::array<Grid,2> grid, tailgrid[9];
std::vector<int> tails;

void intersect(std::array<Grid,2> &g,int y) {
    require(0<y && y<243 && y%3);
    for (int f:{0,1}) for (int j=0;j<200*180;j++)
        g[f][j]&=table[j][f][y-y/3-1];
}

// Combine the targets in this test, and optionally remove a common
// terminal U D^h. The lift of the target changes the predecessor by
// a multiple of 81. Include all three possible lifts after this U.
void setup(int group,int mod) {
    require(0<group && group<mod && group%3);
    group%=243;
    mod=std::min(mod,243);
    std::vector<int> ys;
    for (int y=group;y<243;y+=mod) {
        require(y%9!=2 && y%9!=8);
        ys.push_back(y);
    }
    for (auto &g:grid) g.fill(full);
    for (int y:ys) intersect(grid,y);
    tails.clear();
    for (int h=1;h<=8;h++) {
        bool ok=true;
        for (int y:ys) if (((y<<h)-1)%3 || ((y<<h)-1)%9==0) ok=false;
        if (!ok) continue;
        tails.push_back(h);
        for (auto &g:tailgrid[h]) g.fill(full);
        for (int y:ys) for (int d:{0,81,162})
            intersect(tailgrid[h],(((y<<h)-1)/3+d)%243);
    }
}

int index(int scaled) {
    require(scaled>=20 && scaled<20480);
    int r=0;
    while (scaled>=40) { scaled/=2; r+=20; }
    return r+scaled-20;
}

// a,b bound U/2 and c,d bound the inverse slope with denominator den.
// The second coordinate V is (U/2) divided by that slope.
Mask cells(const Grid &g,Int a,Int b,Int den,Int c,Int d,Mask wanted) {
    if (a*64<den || b>=16*den || a*16<d || b>=32*c) return 0;
    int i=index(int(1280*a/den)), j=index(int(320*a/d));
    Mask m=wanted&g[i*180+j];
    if (!m) return 0;
    int I=index(int(1280*b/den)), J=index(int(320*b/c));
    require(i<=I && I<200 && j<=J && J<180);
    for (int u=i;u<=I && m;++u)
        for (int v=j;v<=J && m;++v) m&=g[u*180+v];
    return m;
}

Mask test(int f,Int l,Int u,Int den,Int a,Int b,Mask wanted,int available,bool extra) {
    Mask m=cells(grid[f],l,u,den,a,b,wanted);
    if (m==wanted || !extra) return m;
    for (int h:tails) if (h<=available) {
        int d=1<<h;
        m|=cells(tailgrid[h][f],d*l-b,d*u-a,d*den,3*a,3*b,wanted^m);
        if (m==wanted) break;
    }
    return m;
}

// Actual forward prefixes from zero, with at most six U and seven D.
struct Prefix { int a,b,p,y,prev; };
std::vector<Prefix> pre;
void prefixes(int a=0,int b=0,int p=1,int y=0,int prev=0) {
    if (b) pre.push_back({a,b,p,y,prev});
    if (b==7) return;
    int value=y, power=p;
    for (int k=0;k<=(prev?1:3) && a+k<=6;++k) {
        if (value%2==0) prefixes(a+k,b+1,power,value/2,k>=2);
        value=3*value+1;
        power*=3;
    }
}

struct Token {
    int e,d,g,edit;
    bool operator<(const Token &other) const {
        return std::tie(e,d,edit,g)<std::tie(other.e,other.d,other.edit,other.g);
    }
};
using Bag=std::vector<Token>;

void compact(Bag &z) {
    std::sort(z.begin(),z.end());
    std::size_t n=0;
    for (auto item:z) {
        if (n && z[n-1].e==item.e && z[n-1].d==item.d && z[n-1].edit==item.edit) --n;
        z[n++]=item; // keep the largest available allowance
    }
    z.resize(n);
}

int scale(int e) { require(-1<=e && e<=E); return 32<<(e+1); }

// The new offset can be evaluated at a representative n=0,1,2
// of W/64. Replacing n by n+3j changes only the new W term.
Bag next(const Bag &s,int n,int t,int child) {
    Bag out;
    out.reserve(2*s.size());
    for (auto [e,d,g,edit]:s) if (e>0) {
        Int v=scale(e)*n+d;
        for (int k=0;e+k-t<=E;++k,v*=2) {
            if (!k && !g) continue;
            if ((v-1)%3) continue;
            int f=e+k-t;
            auto u=(v-1)/3-scale(f)*child;
            require(-1000000<u && u<1000000);
            int allowance=k? ((k==1 && edit)?0:2) : g-1;
            int last=k?0:(g==2 || edit);
            out.push_back({f,int(u),allowance,last});
        }
    }
    return out;
}

// Keep only digits n on which all items of slope at most c fail.
// Each such item is a nonunit for just one digit.
unsigned remaining(unsigned need,const Bag &s) {
    for (auto item:s) if (item.e<=0) {
        int inv=item.e==-1?2:1;
        need&=1u<<residue(-inv*item.d,3);
    }
    return need;
}

struct Check {
    bool initial, raised, local;
    int jump, work=0;
    std::uint64_t visits=0, boxes=0;
    Check(bool init,bool high,bool refine,int gain)
        :initial(init),raised(high),local(refine),jump(gain) {}

    void inject(Bag &z,int e,int depth,Int q0,Int q1,Int h,int L,int H,Int err) {
        Int l=h-err+q0*L/T, u=h+err+(q1*H+T-1)/T;
        int p=1<<e;
        Int low=p*l-S/2, high=p*u-S/2;
        int start=int(high/S)-(depth?5:17), finish=int(low/S)+1;
        int available=(initial?depth:6+depth)+e;
        for (int d=start;d<=finish;++d) {
            Mask bit=Mask(1)<<residue(d,64);
            auto fits=[&](int flag) {
                return test(flag,low-d*S,high-d*S,S,p*q0,p*q1,bit,available,e<=1);
            };
            bool left=fits(1);
            if (left || fits(0)) z.push_back({e,d,int(d%2==0),!left});
        }
        if (depth) return;
        // Try the extra offset-zero test for all binary lifts.
        require(!initial && h==0 && err==0);
        int base=raised?1024:64;
        Mask missing=full;
        for (auto [i,j,power,y,prev]:pre) {
            int b=1<<j, r=p*power;
            if (base*p%b) continue;
            Int bias=b*(S/2+y*S);
            Mask m=test(prev,r*l-bias,r*u-bias,S*b,r*q0,r*q1,full,9+e-j,i<6);
            if (!m) continue;
            for (int n=0;n<64;++n) {
                int source=(y+Int(r)*base*n/b)%64;
                if ((m>>source)&1) missing&=~(Mask(1)<<n);
            }
            if (!missing) {
                z.push_back({e,0,1,1});
                break;
            }
        }
    }

    // q and h have denominator S. The original marker is in
    // [L/T,H/T]. For the first test only, res modulo mod tracks
    // the known low ternary digits of the current W/64.
    bool explore(int depth,Int q0,Int q1,Int h,int L,int H,
                 int parked,Bag s,Int err=0,int res=0,int mod=1,int splits=0) {
        if (--work<0) return false;
        ++visits;
        require(0<q0 && q0<=q1 && q1<=S);
        require(-32*S<=h && h<32*S && 0<=err && err<1000000);
        int cap=(parked>=4?174:100)*(T/100);
        if (depth>=(initial?6:1) && 100*(h-err)>=jump*q1 && (h+err)*T<=(cap-H)*q0)
            return true;
        unsigned need=depth?7:6;
        if (mod>1) need&=1u<<(res%3);
        need=remaining(need,s);
        if (!need) return true;
        if (depth || !initial) {
            inject(s,0,depth,q0,q1,h,L,H,err);
            need=remaining(need,s);
            if (!need) return true;
            for (int e=1;e<=(depth?4:E);e++) inject(s,e,depth,q0,q1,h,L,H,err);
        }
        compact(s);
        for (int n=0;n<3;++n) if ((need>>n)&1) {
            if (depth==horizon) return false;
            for (int t:{1,2}) {
                int p=1<<t;
                Int a=std::max(p*q0/3,Int(half));
                Int b=std::min((p*q1+2)/3,Int(cutoff));
                if (a>b) continue;
                // Center h' and compute the new W/64 at this representative.
                Int raw=p*(64*n*S+h);
                int child=int((raw+288*S)/(192*S))-1;
                Int rem=(raw-192*child*S)/3;
                int stable=(3*child==p*n)?parked+t:0;
                int m=mod>1?mod/3:1;
                int v=mod>1?residue(child+p*(res-n)/3,m):0;
                auto z=next(s,n,t,child);
                // Optional local subdivision keeps the inherited items.
                // A wider parent interval certified them on both halves.
                auto sub=[&](auto &&self,Int x,Int y,int lo,int hi,int split)->bool {
                    if (explore(depth+1,x,y,rem,lo,hi,stable,z,(p*err+4)/3,v,m,split))
                        return true;
                    if (!local || work<0 || split>=7 || depth>=32) return false;
                    if ((y-x)*T>=Int(hi-lo)*S) {
                        if (y-x<S/1024) return false;
                        Int mid=(x+y)/2;
                        return self(self,x,mid,lo,hi,split+1) &&
                               self(self,mid,y,lo,hi,split+1);
                    }
                    if (hi-lo<T/1024) return false;
                    int mid=(lo+hi)/2;
                    return self(self,x,y,lo,mid,split+1) &&
                           self(self,x,y,mid,hi,split+1);
                };
                if (!sub(sub,a,b,L,H,splits)) return false;
            }
        }
        return true;
    }

    void cover(int a,int b,int l,int h,int d=0) {
        work=local ? (d<3?10000:d<7?75000:d<12?120000:150000)
                   : (d<3?1500:d<9?5000:d<15?15000:50000);
        if (explore(0,a,b,0,l,h,0,{})) {
            ++boxes;
            return;
        }
        require(d<36);
        if (Int(b-a)*T>=Int(h-l)*S) {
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
        std::cout<<"  "<<boxes<<" boxes, "<<visits<<" visits"<<std::endl;
        allBoxes+=boxes;
        allVisits+=visits;
    }
};

void start(int y,int mod,int gain) {
    setup(y,mod);
    std::cout<<"start "<<y<<" mod "<<mod<<" gain "<<gain<<std::flush;
    Check s(true,false,false,gain);
    int res=0;
    while (64*res%mod!=y) ++res;
    s.work=1000000;
    require(s.explore(0,S,S,0,0,0,0,{},0,res,mod));
    s.report();
}

void range(int y,int mod,int low,int high,int gain,bool refine=false) {
    setup(y,mod);
    std::cout<<y<<" mod "<<mod<<" ["<<low<<","<<high<<"]"<<std::flush;
    Check s(false,low>=100,refine,gain);
    s.cover(half,cutoff,low*(T/100),high*(T/100));
    s.report();
}
} // namespace

int main(int argc,char **argv) {
    require(argc==2);
    std::ifstream in(argv[1],std::ios::binary);
    in.read(reinterpret_cast<char*>(table),sizeof table);
    require(bool(in) && in.peek()==std::char_traits<char>::eof());
    prefixes();
    for (int y:{1,4,5}) start(y,9,42);
    for (int y:{16,25}) start(y,27,42);
    for (int y:{7,34}) start(y,81,32);
    for (int y:{142,223}) start(y,243,32);
    for (int y:{61,304}) start(y,729,32);
    range(61,243,25,25,7,true);
    range(7,27,32,42,3,true);
    for (int y=1;y<27;y++) if (y%3 && y%9!=2 && y%9!=8) {
        range(y,27,42,100,3);
        range(y,27,100,174,3);
    }
    std::cout<<"passed "<<allBoxes<<" boxes, "<<allVisits<<" visits\n";
}
