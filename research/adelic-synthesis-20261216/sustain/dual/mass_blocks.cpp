// Empirical dyadic decomposition of MASS (2). C++17, OpenMP.
// Example: g++ -O3 -std=c++17 -fopenmp mass_blocks.cpp -o /tmp/mass_blocks
//          /tmp/mass_blocks 0 16 320 2 > /tmp/mass-sample.csv
// Arguments: first shell, last shell (inclusive), odd steps, worker count.
// Shell k contains odd launches in [2^k, 2^(k+1)). Never continue after a
// word-size overflow. Floating values are diagnostics, not certificates.
// Optional environment variable MASS_PREFIX gives a private checkpoint path
// prefix. Use the same executable, depth and architecture for resumption.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <omp.h>
#include <vector>
#include <string>
using U = std::uint64_t;
using Wide = __uint128_t;
std::string decimal(Wide x){
    std::string s;
    do {s.push_back(char('0'+x%10)); x/=10;} while(x);
    std::reverse(s.begin(),s.end());return s;
}
struct Row {
    double mass=0, fourth=0, ongoing=0, maximum=0;
    U at=0, count=0;
    Wide end=0;
    void add(const Row &a) {
        mass+=a.mass; fourth+=a.fourth; ongoing+=a.ongoing; count+=a.count;
        if(a.maximum > maximum || (a.maximum == maximum && a.at < at)){
            maximum=a.maximum; at=a.at; end=a.end;
        }
    }
    void record(double v,U y,Wide x) {
        mass+=v; fourth+=v*v;
        if(x!=1){ongoing+=v; ++count;}
        if(v>maximum){maximum=v; at=y; end=x;}
    }
    Row later() const {
        Row b=*this;
        b.mass*=9./16; b.fourth*=81./256; b.maximum*=9./16;
        return b;
    }
};
using Table = std::vector<Row>;
void large_path(U y,Wide x,int j,int depth,double w,Table &out,Table &terminal){
    while(j<depth){
        if(x>(~Wide(0)-1)/3)std::abort();
        Wide t=3*x+1;
        double a=double(t-1)/double(t);
        w*=a*a;
        x=t;
        while((x & 1)==0)x>>=1;
        ++j;
        if(x==1){terminal[j].record(w,y,1);return;}
        out[j].record(w,y,x);
    }
}
void process(U lo,U hi,int depth,Table &out){
    Table terminal(depth+1);
    for(U y=lo|1; y<hi; y+=2) {
        U x=y;
        double w=1./(double(y)*double(y));
        int j=0;
        for(;;) {
            if(x==1){terminal[j].record(w,y,1); break;}
            out[j].record(w,y,x);
            if(j==depth) break;
            if(x>(std::numeric_limits<U>::max()-1)/3) {
                large_path(y,x,j,depth,w,out,terminal); break;
            }
            U t=3*x+1;
            double a=double(t-1)/double(t);
            w*=(a*a);
            x=t>>__builtin_ctzll(t);
            ++j;
        }
    }
    Row fixed;
    for(int j=0;j<=depth;j++){
        fixed=fixed.later(); fixed.add(terminal[j]); out[j].add(fixed);
    }
}
// Only reload trusted local checkpoints. These are native-format scratch
// files. Write a new file and rename it after the full state is flushed.
bool save(const std::string &file, U next, const Table &s) {
    std::string tmp=file+".tmp";
    auto f=std::fopen(tmp.c_str(),"wb");
    if(!f)return false;
    bool ok=std::fwrite(&next,sizeof(U),1,f)==1 &&
            std::fwrite(s.data(),sizeof(Row),s.size(),f)==s.size();
    return std::fclose(f)==0 && ok && std::rename(tmp.c_str(),file.c_str())==0;
}
int main(int argc,char **argv){
    if(argc!=5){std::fprintf(stderr,"usage: mass_blocks FIRST LAST DEPTH WORKERS\n");return 1;}
    int first=std::atoi(argv[1]),last=std::atoi(argv[2]),depth=std::atoi(argv[3]),workers=std::atoi(argv[4]);
    if(first<0||last<first||last>48||depth<1||depth>560||workers<1||workers>64)return 1;
    std::puts("shell,q,mass,fourth,ongoing,maximum,launch,endpoint,ongoing_count");
    for(int k=first;k<=last;k++){
        double start=omp_get_wtime();
        U lo=U(1)<<k,hi=lo*2;
        // Fixed subdivisions, then ordered reduction independent of worker count.
        // Each subdivision contains at most 65536 launches.
        const U stride=U(1)<<17;
        const int batch=256;
        Table sums(depth+1);
        std::vector<Table> buf(batch,Table(depth+1));
        U begin=lo;
        const char *prefix=std::getenv("MASS_PREFIX");
        std::string path;
        if(prefix && *prefix){
            path=std::string(prefix)+"."+std::to_string(k)+"."+std::to_string(depth);
            if(auto f=std::fopen(path.c_str(),"rb")){
                if(std::fread(&begin,sizeof(U),1,f)!=1 ||
                   std::fread(sums.data(),sizeof(Row),sums.size(),f)!=sums.size() ||
                   std::fgetc(f)!=EOF || begin<lo || begin>hi ||
                   (begin<hi && (begin-lo)%(stride*batch)!=0))return 3;
                std::fclose(f);
                std::fprintf(stderr,"resume shell %d at %llu\n",k,(unsigned long long)begin);
            }
        }
        for(U base=begin;base<hi;base+=stride*batch) {
            int parts=int(std::min<U>((hi-base+stride-1)/stride,batch));
            #pragma omp parallel for num_threads(workers) schedule(dynamic,1)
            for(int j=0;j<parts;j++){
                U l=base+j*stride;
                std::fill(buf[j].begin(),buf[j].end(),Row{});
                process(l,std::min(hi,l+stride),depth,buf[j]);
            }
            for(int j=0;j<parts;j++)
                for(int q=0;q<=depth;q++)sums[q].add(buf[j][q]);
            U next=std::min(hi,base+stride*batch);
            if(!path.empty() && (next==hi || ((next-lo)/(stride*batch))%8==0)){
                if(!save(path,next,sums))return 3;
                if(next==hi || ((next-lo)/(stride*batch))%64==0)
                    std::fprintf(stderr,"shell %d %.3f%% %.1fs\n",k,
                        100.*double(next-lo)/(hi-lo),omp_get_wtime()-start);
            }
        }
        for(int q=0;q<=depth;q++){
            auto &a=sums[q];
            if(!(a.mass>0) || a.maximum>a.mass*(1+1.e-12) ||
               (q>0 && a.mass>sums[q-1].mass*(1+1.e-12)))return 2;
            std::printf("%d,%d,%.17g,%.17g,%.17g,%.17g,%llu,%s,%llu\n",
                k,q,a.mass,a.fourth,a.ongoing,a.maximum,(unsigned long long)a.at,
                decimal(a.end).c_str(),(unsigned long long)a.count);
        }
        std::fflush(stdout);
        std::fprintf(stderr,"shell %d in %.3fs, %llu ongoing after %d odd steps\n",
             k,omp_get_wtime()-start,(unsigned long long)sums.back().count,depth);
    }
}
