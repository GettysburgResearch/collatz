// Verify a peak bound for separated edits. See SeparatedBalance.md.
// Compile as C++17. Supply the checked separated.bin.
#define SEPARATED_TABLE_ONLY
#include "separated.cpp"
#include "midpoint.hpp"

namespace {
using Grid=std::vector<Cell>;
Grid goal;
Cell universal;

// An expansion step adds a bit if an end removal takes all
// possible lifts to known states. The table need not be complete.
bool extend(int z) {
    auto &m=table[z];
    const auto &v=goal.empty()?universal:goal[z];
    if (m==v) return false;
    Lifts pre[2][rows]{};
    for (auto link:moves[z].pre) {
        const auto &w=words[link.word];
        auto lines=common(link.box,w.last);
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
        for (int k=0;k<4;++k) post[k]=common(moves[z].post[k],l);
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

// In the second phase j increases at fixed i. Every suffix of
// digit zero therefore reads a state present before this sweep.
int expand(bool second,int limit) {
    std::vector<unsigned char> dirty(nx*ny,1);
    for (int t=0;t<limit;t++) {
        bool changed=false;
        for (int i=0;i<nx;i++) for (int j=0;j<ny;j++) {
            int z=id((t&1)?i:nx-1-i,second || (t&2)?j:ny-1-j);
            if (!dirty[z]) continue;
            dirty[z]=0;
            if (extend(z)) {
                changed=true;
                for (int p:moves[z].parents) dirty[p]=1;
            }
        }
        if (t%3==0 || !changed)
            std::cout<<"sweep "<<t+1<<" count "<<sizeOf(table)<<std::endl;
        if (!changed || (second && table==goal)) return t+1;
    }
    return limit;
}

// Force the first half to end in an ordinary digit by imposing
// the external right guard. The second can then start freely.
void markSeparated(bool inner) {
    if (inner) {
        cut::goal.resize(cut::A);
        cut::seed.resize(cut::A);
    } else goal.swap(table);
    // On the second pass parents still come from the enlarged
    // table, but both child masks use the partial recovery.
    const auto &children=inner?table:goal;
    cut::left.resize(cut::A);
    cut::right.resize(cut::A);
    for (int z=0;z<nx*ny;z++) {
        cut::left[z].fill(all);
        cut::right[z].fill(all);
        for (int y=0;y<243;y++) {
            auto &a=cut::left[z][y%81];
            auto &b=cut::right[z][y%27];
            if (y%3==0) { a=b=0; continue; }
            const auto &v=children[z][0];
            a&=v[row(y,true)];
            b&=v[row(y,false)];
            cut::goal[z][cut::pos(y)]=goal[z][0][row(y,false)];
        }
    }
    cut::permutations();
    for (int i=105;i<150;i+=5) {
        for (int j=55;j<90;j+=5) cut::Midpoint{i,j,0,15}.solve();
        std::cout<<"split row "<<i<<std::endl;
    }
    table.assign(nx*ny,Cell{});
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
    expand(false,12);
    std::cout<<"enlarged "<<sizeOf(table)<<std::endl;
    markSeparated(false);
    std::cout<<"marked "<<sizeOf(table)<<std::endl;
    expand(true,28);
    std::cout<<"partial "<<sizeOf(table)<<std::endl;
    markSeparated(true);
    std::cout<<"inner marks "<<sizeOf(table)<<std::endl;
    int cost=expand(true,100);
    require(table==goal && cost<=61);
    std::cout<<"PASS "<<cost<<" sweeps"<<std::endl;
}
