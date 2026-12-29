// Verify a peak bound for separated edits. See SeparatedBalance.md.
// Compile as C++17. Supply the checked separated.bin.
#define SEPARATED_TABLE_ONLY
#include "separated.cpp"
#include "midpoint.hpp"

namespace {
using Grid=std::vector<Cell>;
Grid goal;
Cell universal;

// Use integer charges c in half-bits. Insertions made at time t
// in cell z have budget t - potential(z). Every edge to w
// therefore reads a table with delay potential(z)-potential(w)+c.
constexpr int levels=18;
constexpr int fee[]={2,-1,-4,-7};
int potential(int z) { return (z%ny)/10; }
int now=0;
Grid snapshot[levels];
struct Event { int parent,wait; };
std::vector<std::vector<Event>> events(nx*ny);
std::vector<int> queue[levels];
bool pending[levels][nx*ny]{};
void schedule(int t,int z) {
    int r=t%levels;
    if (!pending[r][z]) {
        pending[r][z]=true;
        queue[r].push_back(z);
    }
}
void update(int z) {
    for (auto e:events[z]) schedule(now+e.wait,e.parent);
}
int delay(int z,int w,int c) {
    int delta=potential(z)-potential(w)+c;
    require(delta>=0 && delta<levels);
    return delta;
}
void linkBox(int z,Box box,int c) {
    for (int i=box.i.lo;i<box.i.hi;i++) for (int j=box.j.lo;j<box.j.hi;j++) {
        int w=id(i,j),dt=delay(z,w,c);
        auto &v=events[w];
        if (std::none_of(v.begin(),v.end(),[&](Event e){return z==e.parent && dt==e.wait;}))
            v.push_back({z,dt});
    }
}
// Before the cost pass, the enlarged table is built without fees.
// During it, a zero delay uses the table already reached this step.
Lines known(int z,Box box,int left,int c) {
    if (goal.empty()) return common(box,left);
    Lines out{};
    if (!box.valid()) return out;
    out.fill(all);
    for (int i=box.i.lo;i<box.i.hi;i++) for (int j=box.j.lo;j<box.j.hi;j++) {
        int w=id(i,j),dt=delay(z,w,c);
        const auto &m=dt?snapshot[(now+levels-dt)%levels][w][left]:table[w][left];
        for (int y=0;y<rows;y++) out[y]&=m[y];
    }
    return out;
}

// An expansion step adds a bit if an end removal takes all
// possible lifts to known states. The table need not be complete.
bool extend(int z) {
    auto &m=table[z];
    const auto &v=goal.empty()?universal:goal[z];
    if (m==v) return false;
    Lifts pre[2][rows]{};
    for (auto link:moves[z].pre) {
        const auto &w=words[link.word];
        auto lines=known(z,link.box,w.last,0);
        for (int y=0;y<rows;++y) if ((m[0][y]!=v[0][y] || m[1][y]!=v[1][y]) && lines[y]) {
            auto &dest=pre[w.first][y];
            for (int j=0;j<8;++j) {
                const auto &bits=w.pull[j][(lines[y]>>(8*j))&255];
                for (int t=0;t<8;++t) dest[t]|=bits[t];
            }
        }
    }
    bool changed=false;
    for (int l=0;l<2;++l) {
        Lines post[4];
        for (int k=0;k<4;++k) post[k]=known(z,moves[z].post[k],l,fee[k]);
        for (const auto &s:suffixes) {
            int y=s.parent;
            if (m[l][y]==v[l][y]) continue;
            Bits ok=all;
            for (int t=0;t<8;++t) ok&=pre[0][y][t]|pre[!l][y][t];
            Bits rest=v[l][y]&~(ok|m[l][y]);
            if (rest) {
                Bits via=rest;
                for (const auto &child:s.child) {
                    Bits b=0;
                    for (int k=0;k<4;++k) if (child[k]>=0) b|=post[k][child[k]];
                    via&=b;
                    if (!via) break;
                }
                ok|=via;
            }
            Bits add=v[l][y]&ok&~m[l][y];
            if (add) { m[l][y]|=add; changed=true; }
        }
    }
    return changed;
}

Int sizeOf(const Grid &grid) {
    Int count=0;
    for (const auto &cell:grid) for (const auto &line:cell)
        for (Bits b:line) count+=__builtin_popcountll(b);
    return count;
}

int spread() {
    for (int z=0;z<nx*ny;z++) {
        for (auto link:moves[z].pre) linkBox(z,link.box,0);
        for (int k=0;k<4;k++) linkBox(z,moves[z].post[k],fee[k]);
    }
    std::cout<<"events ready"<<std::endl;
    Grid seed;
    seed.swap(table);
    table.resize(nx*ny);
    // Ring of zero-initialized snapshots. At t=0 all previous
    // times represent the empty table.
    for (auto &snap:snapshot) snap.resize(nx*ny);
    int need=0;
    for (now=0;now<=160;now++) {
        int r=now%levels;
        long long visits=0;
        // Introduce a mark at the first budget covering its cut.
        for (int i=105;i<150;i++) for (int j=55;j<90;j++) {
            int z=id(i,j),cost=0;
            while ((f(j)<<cost)<35*sy) cost++;
            if (now==potential(z)+cost) {
                for (int y=0;y<units;y++)
                    table[z][0][y]|=seed[z][0][y];
                update(z);
                need=std::max(need,cost);
            }
        }
        // A zero-delay event may append to the same queue.
        for (std::size_t k=0;k<queue[r].size();k++) {
            int z=queue[r][k];
            pending[r][z]=false;
            visits++;
            if (extend(z)) {
                update(z);
                need=std::max(need,now-potential(z));
            }
        }
        queue[r].clear();
        snapshot[r]=table;
        if (visits || now%10==0)
            std::cout<<"time "<<now<<" visits "<<visits<<" need "<<need<<" count "<<sizeOf(table)<<std::endl;
        if (table==goal) return need;
    }
    return 0;
}

void enlarge(int limit) {
    std::vector<unsigned char> dirty(nx*ny,1);
    for (int t=0;t<limit;t++) {
        bool changed=false;
        for (int i=0;i<nx;i++) for (int j=0;j<ny;j++) {
            int z=id((t&1)?i:nx-1-i,(t&2)?j:ny-1-j);
            if (!dirty[z]) continue;
            dirty[z]=0;
            if (extend(z)) {
                changed=true;
                for (int p:moves[z].parents) dirty[p]=1;
            }
        }
        if (t%3==0 || !changed)
            std::cout<<"sweep "<<t+1<<" count "<<sizeOf(table)<<std::endl;
        if (!changed) break;
    }
}

// Force the first child to end in an ordinary digit by imposing
// the external right guard. The second can then start freely.
void markSeparated() {
    goal.swap(table);
    cut::left.resize(cut::A);
    cut::right.resize(cut::A);
    for (int z=0;z<nx*ny;z++) {
        cut::left[z].fill(all);
        cut::right[z].fill(all);
        for (int y=0;y<243;y++) {
            auto &a=cut::left[z][y%81];
            auto &b=cut::right[z][y%27];
            if (y%3==0) { a=b=0; continue; }
            const auto &v=goal[z][0];
            a&=v[row(y,true)];
            b&=v[row(y,false)];
            cut::goal[z][cut::pos(y)]=v[row(y,false)];
        }
    }
    cut::permutations();
    for (int i=105;i<150;i+=5) {
        for (int j=55;j<90;j+=5) cut::Midpoint{i,j,0,15}.solve();
        std::cout<<"split row "<<i<<std::endl;
    }
    table.resize(nx*ny);
    for (int z=0;z<nx*ny;z++)
        std::copy_n(cut::seed[z].begin(),162,table[z][0].begin());
    cut::Array().swap(cut::seed);
    cut::Array().swap(cut::goal);
    cut::left.clear(); cut::left.shrink_to_fit();
    cut::right.clear(); cut::right.shrink_to_fit();
}
} // namespace

int main(int argc,char **argv) {
    require(argc==2);
    std::ifstream file(argv[1],std::ios::binary);
    for (auto &m:table) for (auto &line:m) for (Bits &b:line) {
        b=0;
        for (int k=0;k<64;k+=8) {
            int c=file.get();
            require(c>=0);
            b|=Bits(c)<<k;
        }
    }
    require(file.get()==std::char_traits<char>::eof() && sizeOf(table)==347675346);
    prefixes();
    targets();
    geometry();
    for (int i=0;i<nx;i++) for (int j=0;j<ny;j++) {
        auto box=moves[id(i,j)].post[0];
        if (box.valid()) require(box.i.lo==i && box.i.hi==i+1 && box.j.lo>j);
    }
    for (auto &line:universal) line.fill(all);
    enlarge(12);
    std::cout<<"enlarged "<<sizeOf(table)<<std::endl;
    markSeparated();
    std::cout<<"marked "<<sizeOf(table)<<std::endl;
    int cost=spread();
    require(table==goal && cost>0 && cost<=72);
    std::cout<<"PASS "<<cost<<" half-bits"<<std::endl;
}
