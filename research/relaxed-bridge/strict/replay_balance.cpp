// Independent replay of the cap-three midpoint cover and charge test.
// Compile as C++17 and run with the verified slots.bin.
#include "midpoint.hpp"

namespace cut {
void init(std::istream &f) {
    left.resize(A);
    right.resize(A);
    I total=0;
    for (int z=0;z<A;z++) {
        left[z].fill(ALL);
        right[z].fill(ALL);
        for (int y=0;y<243;y++) {
            M m=0;
            for (int j=0;j<64;j+=8) {
                int c=f.get();
                check(c>=0);
                m|=M(c)<<j;
            }
            if (y%3) goal[z][pos(y)]=m;
            else check(!m);
            total+=__builtin_popcountll(m);
            left[z][y%81]&=m;
            right[z][y%27]&=m;
        }
    }
    check(total==255339717 && f.get()==std::char_traits<char>::eof());

    permutations();
}

// The image of a parent is half-open. The last included index at
// the upper edge is computed at (numerator-1)/denominator.
struct Step {
    int cost=6;
    Box box{};
};
using Steps=std::array<Step,8>;
constexpr int p3[]={1,3,9,27};
Step move(int i,int j,int k,bool suffix) {
    I a=edge(i), b=edge(i+1), c=edge(j), d=edge(j+1);
    I p=p3[k], num,den;
    Box box;
    if (suffix) {
        I q=80*(p-1);
        if (c<=q) return {};
        box={cell(a*(c-q),c),cell(b*(d-q),d,true),
             cell(2*(c-q),p),cell(2*(d-q),p,true)};
        num=c-q; den=c;
    } else {
        if (p*a<=640) return {};
        I l=p*a-640, h=p*b-640;
        box={cell(l,2),cell(h,2,true),
             cell(c*l,p*a),cell(d*h,p*b,true)};
        num=l; den=p*a;
    }
    if (!box.good()) return {};
    int e=0;
    for (I t=num;t<den;t*=2) ++e;
    check(e<=5 && (e || (box.i==i && box.j>j)));
    return {e,box};
}

M interleave[256];
std::vector<int> pred[4][T];

M spread(M m) {
    m&=m>>32;
    M out=0;
    for (int i=0;i<4;i++) out|=interleave[(m>>(8*i))&255]<<(16*i);
    return out;
}

void arithmetic() {
    for (int i=0;i<256;i++) for (int j=0;j<8;j++)
        if ((i>>j)&1) interleave[i]|=M(1)<<(2*j);
    for (int k=0;k<4;k++) for (int h=0;h<T;h++) {
        int p=p3[k];
        for (int lift=0;lift<p;lift++) {
            int v=2*(unit(h)+243*lift);
            bool legal=true;
            for (int n=0;n<k;n++) {
                if (v%3!=1) { legal=false; break; }
                v=(v-1)/3;
            }
            if (!legal || v%3==0) {
                pred[k][h].clear();
                break;
            }
            pred[k][h].push_back(pos(v%243));
        }
    }
}

void charge() {
    arithmetic();
    std::vector<Steps> moves(A);
    for (int i=0;i<U;i++) for (int j=0;j<V;j++) for (int k=0;k<8;k++)
        moves[i*V+j][k]=move(i,j,k%4,k>=4);
    Array past[6];
    past[0].swap(seed);
    for (int b=0;b<=73;b++) {
        Array &current=past[b%6];
        if (b) current=past[(b-1)%6];
        I count=0;
        for (int z=A-1;z>=0;--z) {
            Row &known=current[z];
            if (known==goal[z]) continue;
            Row add{};
            Row front[2]{};
            for (int k=0;k<8;k++) {
                const auto &a=moves[z][k];
                if (a.cost>b || a.cost>5) continue;
                auto child=common(past[(b-a.cost)%6],a.box);
                if (k<4) {
                    // Write the source as 2v + parity, v mod 64.
                    // Its slot endpoint is p*v+w. Later combine the
                    // two lifts v,v+32 of the same source modulo 64.
                    int parity=k&1;
                    int w=(p3[k]*(2*parity+1)-1)/4;
                    for (int t=0;t<T;t++) if (goal[z][t]!=known[t])
                        front[parity][t]|=inverse(child[t],p3[k],w);
                } else {
                    for (int t=0;t<T;t++) if (goal[z][t]!=known[t] && !pred[k-4][t].empty()) {
                        M mask=ALL;
                        for (int x:pred[k-4][t]) mask&=child[x];
                        add[t]|=mask;
                    }
                }
            }
            for (int t=0;t<T;t++) if (goal[z][t]!=known[t]) {
                M pull=spread(front[0][t])|(spread(front[1][t])<<1);
                known[t]|=goal[z][t]&(pull|add[t]);
                count+=__builtin_popcountll(goal[z][t]^known[t]);
            }
        }
        if (b%10==0 || b==73) std::cout<<"cost "<<b<<" missing "<<count
            <<std::endl;
        if (!count) { check(current==goal); return; }
    }
    check(false);
}

} // namespace cut

int main(int argc,char **argv) {
    using namespace cut;
    check(argc==2);
    std::ifstream in(argv[1],std::ios::binary);
    init(in);
    check(mark()==11593116);
    charge();
    std::cout<<"PASS"<<std::endl;
}
