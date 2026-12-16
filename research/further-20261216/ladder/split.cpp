// Simulation of two ternary addresses conditioned trit by trit.
// g++ -std=c++17 -O3 -fopenmp split.cpp -lgmpxx -lgmp -o split
#include "law.hpp"
namespace {
struct ArmPair {
    mpz_class delta;
    int a=0,b=0;
    int kind=0;
    double weight=0;
};
struct Category {int m=0,r[2]={},s[2]={};};
Category ok[12];
void prepare(){
    for(int k=0;k<12;k++) {
        int d=k/4,a=k/2%2,b=k%2;
        auto &z=ok[k];
        for(int g=1;g<=2;g++)for(int h=1;h<=2;h++){
            if((d+((a+h)%2?-1:1)-((b+g)%2?-1:1))%3==0){
                z.r[z.m]=1+(g%2);
                z.s[z.m++]=1+(h%2);
            }
        }
    }
}
using Engine=std::mt19937_64;
double u01(Engine &e){return (e()>>11)*0x1p-53;}
int draw(const Dist& D,int r,Engine &e){
    int g=D.first;if(g%2+1!=r)g++;
    const double u=D.mass[r]*u01(e);
    while(g+2<=G && u>=D.cdf[g-1])g+=2;
    return g;
}
struct Immigrants {
    double diagonal=0;
    vector<double> mass;
};
vector<Immigrants> inject(const Law &law){
    int W=law[0].size();
    vector<double> d(W),next(W);
    d[0]=1;
    vector<Immigrants> imm;
    for(const auto &table:law) {
        Immigrants curr;
        double cumul=0;
        std::fill(next.begin(),next.end(),0.);
        for(int t=0;t<W;t++){
            if (d[t]<1e-80) continue;
            const auto &D = table[t];
            double split=(D.mass[1]*D.mass[1]+D.mass[2]*D.mass[2])/3;
            for(int g=1;g<=G;g++){
                double p=D.cdf[g-1]-(g>2?D.cdf[g-3]:0);
                double p2=p*p/3;
                if (t+g<W)next[t+g]+=p2*d[t];
                split-=p2;
            }
            curr.mass.resize(t+1,cumul);
            cumul+=d[t]*std::max(0.,split);
            curr.mass[t]=cumul;
        }
        for(double v:next)curr.diagonal+=v;
        imm.push_back(std::move(curr));
        std::swap(d,next);
    }
    return imm;
}
vector<double> run_joint(const vector<Immigrants>& imm,const Law &law,Engine &e,int B,const vector<int>& marks){
    vector<ArmPair> x(B),y(B);
    vector<double> ans(marks.size());
    size_t slot=0;
    mpz_class temp;
    double result=0;
    for(int j=0;j<(int)law.size();j++){
        const auto& d=law[j];
        double mass=0;
        if(j>0)for(auto &p:x){
            int k=4*mpz_fdiv_ui(p.delta.get_mpz_t(),3)+2*(p.a%2)+(p.b%2);
            auto &z=ok[k]; p.kind=k;
            if(p.a>=(int)d.size()||p.b>=(int)d.size())std::abort();
            auto &D=d[p.a]; auto &F=d[p.b];
            p.weight=D.mass[z.r[0]]*F.mass[z.s[0]]/3;
            if(z.m==2)p.weight+=D.mass[z.r[1]]*F.mass[z.s[1]]/3;
            mass+=p.weight;
        }
        double gain=(result/B),old_mass=gain*mass;
        result=old_mass+imm[j].mass.back();
        double step=result/B;
        if(step<=0)break;
        if(j+1==marks[slot])ans[slot++]=result+imm[j].diagonal;
        if(j+1==(int)law.size())break;
        int h=0;
        double lower=0.;
        for(int k=0;k<B;k++){
            double target=step*(k+u01(e));
            auto &q=y[k];
            if(target>=old_mass) {
                const auto &cdf=imm[j].mass;
                int t=std::min(int(cdf.size())-1,int(std::upper_bound(cdf.begin(),cdf.end(),target-old_mass)-cdf.begin()));
                const auto &D=d[t];
                int g1,g2;
                do{
                    int r=(u01(e)*(D.mass[1]*D.mass[1]+D.mass[2]*D.mass[2])<D.mass[1]*D.mass[1]?1:2);
                    g1=draw(D,r,e);g2=draw(D,r,e);
                }while(g1==g2);
                q.a=t+g1;q.b=t+g2;
                q.delta=0;
            }else{
                double w=target/gain;
                while(h+1<B && w>=lower+x[h].weight)lower+=x[h++].weight;
                auto &p=x[h];
                auto &z=ok[p.kind]; const auto &D=d[p.a]; const auto &F=d[p.b];
                int a=(z.m==2 && 3*u01(e)*p.weight>=D.mass[z.r[0]]*F.mass[z.s[0]]);
                int g1=draw(D,z.r[a],e),g2=draw(F,z.s[a],e);
                q.a=p.a+g1; q.b=p.b+g2;
                q.delta=p.delta<<(g1+g2);
            }
            temp=1; temp<<=q.a; q.delta+=temp;
            temp=1; temp<<=q.b; q.delta-=temp;
#ifdef VERIFY
            if(mpz_divisible_ui_p(q.delta.get_mpz_t(),3)==0)std::abort();
            if(q.delta==0)std::abort();
#endif
            mpz_divexact_ui(q.delta.get_mpz_t(),q.delta.get_mpz_t(),3);
        }
        std::swap(x,y);
    }
    return ans;
}
}
int main(int argc,char**argv){
    theta=critical_bias();prepare();
    int m=argc>1?atoi(argv[1]):256,B=argc>2?atoi(argv[2]):8192,n=argc>3?atoi(argv[3]):128;
    int threads=argc>4?atoi(argv[4]):3,seed=argc>5?atoi(argv[5]):3;
    if(m<1||m>4096||B<1||n<1||threads<1)return 2;
    vector<int> marks;
    for(int k:{1,2,3,4,5,6,8,10,12,14,16,18,22,26,32,40,48,64,80,96,128,160,192,256,320,384,512,640,768,1024,1280,1536,2048,3072,4096})if(k<m)marks.push_back(k);
    marks.push_back(m);
    const Law law=gaps(m,262144,.16);
    auto immigrants=inject(law);
    printf("# split m=%d B=%d N=%d seed=%d threads=%d\n",m,B,n,seed,threads);
    printf("# depths");for(int a:marks)printf(" %d",a);printf("\n");
    fflush(stdout);
    auto start=std::chrono::steady_clock::now();
    for(int off=0;off<n;off+=threads*2){
        vector<vector<double>> out(std::min(threads*2,n-off));
        #pragma omp parallel for num_threads(threads) schedule(dynamic,1)
        for(int j=0;j<(int)out.size();j++){
            Engine rng((uint64_t(seed)<<32)+j+off);
            out[j]=run_joint(immigrants,law,rng,B,marks);
        }
        for(auto& row:out){for(double v:row)printf("%.10g ",v);printf("\n");}
        double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
        printf("# count %d elapsed %.3f\n",off+(int)out.size(),elapsed);fflush(stdout);
    }
}
