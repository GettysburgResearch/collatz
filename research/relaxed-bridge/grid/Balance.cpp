// Certify midpoint splits after a bounded number of end removals.
// Build with c++ -O3 -std=c++17 Balance.cpp -o balance
// Invoke on the separately verified little-endian slots.bin from Three.
#define CAP_THREE_TABLE_ONLY
#include "slots.cpp"

namespace balance {
using Vector = std::vector<Mask>;
Vector goal(nx*ny);

// The first child sees the middle target modulo 81, the second
// child sees the original target modulo 27. Demand every omitted lift.
constexpr int h = 81, g = 27;
struct Common {
    Bits a[h], b[g];
};
Common cells[nx][ny];
int eu[nx+1], ev[ny+1];
void prepare() {
    for (int i=0;i<=nx;++i) eu[i]=d(i);
    for (int j=0;j<=ny;++j) ev[j]=f(j);
    for (int i=0;i<nx;++i) for (int j=0;j<ny;++j) {
        auto &m=cells[i][j];
        std::fill_n(m.a,h,all);
        std::fill_n(m.b,g,all);
        for (int y=0;y<Y;++y) {
            m.a[y%h]&=goal[id(i,j)][y];
            m.b[y%g]&=goal[id(i,j)][y];
        }
        auto &a=moves[id(i,j)];
        for (int k=0;k<=max_k;++k) {
            a.pre[k]=child(i,j,k,false);
            a.post[k]=child(i,j,k,true);
        }
    }
}
int iu(Int n,Int den) {
    require(n>=0 && den>0);
    return int(std::upper_bound(eu,eu+nx+1,n/den)-eu)-1;
}
int iv(Int n,Int den) {
    require(n>=0 && den>0);
    return int(std::upper_bound(ev,ev+ny+1,n/den)-ev)-1;
}

// Bit c of the result is bit (2c+e) mod 64 of x.
Bits lift(Bits x,int e) {
    x=(x>>e)&0x5555555555555555ULL;
    x=(x|(x>>1))&0x3333333333333333ULL;
    x=(x|(x>>2))&0x0f0f0f0f0f0f0f0fULL;
    x=(x|(x>>4))&0x00ff00ff00ff00ffULL;
    x=(x|(x>>8))&0x0000ffff0000ffffULL;
    x=(x|(x>>16))&0xffffffffULL;
    return x|(x<<32);
}

constexpr int levels=10, mesh=72, group=5;
constexpr Int scale=10000, Dlo=35000, Dhi=35001;
using Groups=std::array<Bits,g>;
using Pending=Bits[g][h][X];
Pending pending[levels+1];

// A failure of one branch removes the proposed seed. At depth r,
// F = 2^r C + s. Index pending[r][y][l][x] is a mask of C mod 64
// for C = l mod Z and the indicated residues x,y.
struct Splits {
    int i,j;
    Groups good{};

    void search(int t,int r,int s,int P,int Z,Groups active) {
        const int E=1<<r;
        auto &out=pending[r];
        require(P>=1 && P<=6561 && Z>=1 && (P*Z)%h==0);
        require(s>=0 && s<E);
        for (int m=P;m*Dlo<34*scale*E;m*=2) {
            if (r>0 && m!=P) break;
            for (int k=m;k*Dlo<34*scale*E;k*=3) {
                const Int R=Int(E)*mesh*scale;
                const Int H=k*Dlo*mesh, K=k*Dhi*mesh;
                const Int L=Int(k)*(s*mesh+t)*scale;
                const Int U=L+k*scale;
                require(k<=10000);
                for (Int w=L/R+1;w*R<U+K;++w) {
                    // Candidate z=k*C+w. All coordinates have exact bounds.
                    const Int p=w*R-U,q=w*R-L;
                    const Int a=2*(H-q)-R,b=2*(K-p)-R;
                    if (p<=0 || a<=0) continue;
                    const int I=iu(eu[i]*p,K), A=iu(eu[i+group]*q,H);
                    const int J=iv(sy*p,R), B=iv(sy*q,R);
                    const int f0=iu(sx*a,R), f1=iu(sx*b,R);
                    const int v0=iv(ev[j]*a,2*H),v1=iv(ev[j+group]*b,2*K);
                    if (I<0 || A>=nx || J<0 || B>=ny ||
                        f0<0 || f1>=nx || v0<0 || v1>=ny) continue;

                    Groups right;
                    right.fill(all);
                    for (int x=f0;x<=f1;++x) for (int y=v0;y<=v1;++y)
                        for (int z=0;z<g;++z) right[z]&=cells[x][y].b[z];
                    Bits keep=0;
                    for (int y=0;y<g;++y) if (right[y]) keep|=active[y];
                    if (!keep) continue;
                    Bits left[h];
                    std::fill_n(left,h,keep);
                    for (int x=I;x<=A;++x) for (int y=J;y<=B;++y)
                        for (int z=0;z<h;++z) left[z]&=cells[x][y].a[z];
                    Bits allowed[h],some=0;
                    for (int l=0;l<Z;++l) {
                        allowed[l]=left[(k*l+w)%h];
                        some|=allowed[l];
                    }
                    for (int y=0;y<g;++y) if (right[y] && (some&active[y])) {
                        Bits remove=0;
                        for (int c=0;c<X;++c)
                            if (right[y]&bit((k*c+w)%X)) remove|=bit(c);
                        if (!remove) continue;
                        for (int l=0;l<Z;++l)
                            for (Bits v=allowed[l]&active[y];v;v&=v-1)
                                out[y][l][__builtin_ctzll(v)]&=~remove;
                    }
                }
            }
        }
        if (r==levels) {
            for (int y=0;y<g;++y) for (int l=0;l<Z;++l)
                for (Bits v=active[y]&good[y];v;v&=v-1)
                    if (out[y][l][__builtin_ctzll(v)]) good[y]&=~(v&-v);
            return;
        }
        int Q=P, W=Z;
        if (P*Dlo<11500*E) {
            Q*=3;
            if (W>1) W/=3;
        }
        auto &next=pending[r+1];
        for (int e=0;e<2;++e) {
            Groups live{};
            bool any=false;
            // Allow both parities of C. The new quotient is (C-e)/2.
            for (int y=0;y<g;++y) if (active[y]&good[y]) {
                for (int l=0;l<W;++l) {
                    const int j0=(2*l+e)%W;
                    for (Bits v=active[y]&good[y];v;v&=v-1) {
                        int x=__builtin_ctzll(v);
                        Bits b=out[y][j0][x];
                        if (W!=Z) b|=out[y][j0+W][x]|out[y][j0+2*W][x];
                        Bits m=lift(b,e);
                        next[y][l][x]=m;
                        if (m) live[y]|=bit(x);
                    }
                }
                any|=live[y]!=0;
            }
            if (any) search(t,r+1,s+e*E,Q,W,live);
        }
    }

    void seed() {
        for (int y=0;y<g;++y) if (y%3) good[y]=all;
        for (int t=0;t<mesh;++t) {
            for (auto &row:pending[0]) for (auto &mask:row) std::fill_n(mask,X,all);
            search(t,0,0,1,h,good);
        }
        for (int u=i;u<i+group;++u) for (int v=j;v<j+group;++v)
            for (int y=0;y<Y;++y)
                table[id(u,v)][y]=goal[id(u,v)][y]&good[y%g];
    }
};

// Each end removal charges e when it keeps at least 2^{-e} of the
// normalized remaining gap. The only free move doubles v exactly.
Vector history[6];
int price(int z,int k,bool last) {
    int p=p3[k];
    int den=last?4*f(z%ny):d(z/ny)*p;
    int num=den-(last?(p-1)*sy:sx);
    require(num>0);
    int e=0;
    while ((num<<e)<den) ++e;
    require(e<=5 && (e>0 || (last && k==0)));
    return e;
}
Mask available(int budget,int z,int k,bool last,Box box) {
    int e=price(z,k,last);
    if (e>budget) return Mask{};
    if (e==0) return common(box);
    auto &earlier=history[(budget-e)%6];
    earlier.swap(table);
    Mask m=common(box);
    earlier.swap(table);
    return m;
}

void include(int z,int budget) {
    const auto &a=moves[z];
    const auto &wanted=goal[z];
    if (table[z]==wanted) return;
    Mask yes{},lo{},hi{};
    for (int k=0;k<=max_k;++k) {
        if (a.pre[k].valid()) {
            Mask m=available(budget,z,k,false,a.pre[k]);
            for (int y=1;y<Y;++y) if (m[y] && table[z][y]!=wanted[y]) {
                for (int j=0;j<X/8;++j) {
                    int b=int((m[y]>>(8*j))&255);
                    lo[y]|=pull[k][0][j][b];
                    hi[y]|=pull[k][1][j][b];
                }
            }
        }
        if (a.post[k].valid()) {
            Mask m=available(budget,z,k,true,a.post[k]);
            for (int y=1;y<Y;++y) if (table[z][y]!=wanted[y] && !targets[k][y].empty()) {
                Bits b=wanted[y];
                for (int y1:targets[k][y]) b&=m[y1];
                yes[y]|=b;
            }
        }
    }
    for (int y=1;y<Y;++y)
        table[z][y]|=wanted[y] & (yes[y]|(lo[y]&hi[y]));
}

void run(const char *filename) {
    std::ifstream in(filename,std::ios::binary);
    require(bool(in));
    std::uint64_t n=0;
    for (auto &m:goal) for (Bits &b:m) {
        b=0;
        for (int i=0;i<8;++i) {
            int byte=in.get();
            require(byte>=0);
            b|=Bits(byte)<<(8*i);
        }
        n+=__builtin_popcountll(b);
    }
    require(in.get()==std::char_traits<char>::eof() && n==255339717);
    for (int c=0;c<64;++c) for (int e=0;e<2;++e)
        for (int j=0;j<64;++j)
            require(((lift(bit(j),e)>>c)&1)==Bits((2*c+e)%64==j));

    arithmetic();
    prepare();
    for (int i=85;i<125;i+=group) {
        for (int j=45;j<90;j+=group) Splits{i,j}.seed();
        std::cout<<"Split tests through row "<<i+group-1<<std::endl;
    }
    n=0;
    for (const auto &m:table) for (Bits b:m) n+=__builtin_popcountll(b);
    std::cout<<n<<" initial states"<<std::endl;
    for (int t=0;t<=80;++t) {
        for (int i=0;i<nx;++i) for (int j=ny-1;j>=0;--j) include(id(i,j),t);
        if (t%10==0) std::cout<<"Checked cost "<<t<<std::endl;
        if (table==goal) {
            std::cout<<"PASS at cost "<<t<<std::endl;
            return;
        }
        history[t%6]=table;
    }
    require(false);
}
} // namespace balance

int main(int argc,char **argv) {
    require(argc==2);
    balance::run(argv[1]);
}
