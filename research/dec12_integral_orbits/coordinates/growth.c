// Finite search on A(2v)=3v and B(8v+7)=9v+8.
// Build as C23 with Clang. See GROWTH.md for coverage and widths.
#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

typedef unsigned __int128 U;
typedef unsigned _BitInt(256) Big;
typedef uint64_t W;
typedef uint32_t Id;
#define ensure(e) do {if (!(e)) {fprintf(stderr,"guard at line %d\n",__LINE__);abort();}} while(0)
static Big pow3[150];
static W suffix_count[70];
static W choose[56][56];
static Id *offs, *high;
static W *low;
static unsigned K, P, p, q, R, bits, target;
static Id cap,entries;
static W inv;
static U scale;
static unsigned char short_tail[1<<16];

typedef struct {
    W ends, calls, zeros, steps;
    unsigned max_len, max_add;
    Big exit;
} Stats;

static void print_big(Big x) {
    if (x >= 10) print_big(x/10);
    putchar((int)(x%10)+'0');
}

static inline Id key(W x) {return (Id)(x>>R)&(cap-1);}

// Enumerate words with a As and b Bs, requiring final B if tail.
// All prefixes with this pair of counts have the same (p,q).
static void prefix(unsigned a, unsigned b, U d, U power, int tail, int fill) {
    if (a+b) {
        if (a) prefix(a-1,b,(d+(d&1)*power)/2*3, power*3,tail,fill);
        if (b) {
            U z = (-(d+1)*power)&7;
            prefix(a,b-1,(d+1+power*z)/8*9-1,power*9,tail,fill);
        }
        return;
    }
    if (tail) {
        U z = (-(d+1)*power)&7;
        d=(d+1+power*z)/8*9-1;
        power*=9;
    }
    ensure(power==scale && d<scale && d>>96==0);
    Id h=key((W)d*inv);
    if (fill) {
        Id j=--offs[h];
        ensure(j<entries);
        low[j]=(W)d;
        high[j]=(Id)(d>>64);
    } else {
        ++offs[h];
    }
}

static inline void examine(Stats *s, unsigned k, unsigned trits, W u, U d) {
    ++s->ends;
    W mask=(((W)1)<<k)-1;
    W lim=((W)1)<<R;
    Id h=key(u*inv);
    // Both buckets at once unless the predecessor wraps.
    Id begin=h ? offs[h-1] : 0;
    Id end=offs[h+1];
    for (;;) {
        for (Id j=begin; j<end; ++j) {
            W t=(u-low[j])*inv & mask;
            if (t>=lim) continue;
            U y=scale*t+(((U)high[j]<<64)|low[j]);
            ensure(((W)y&mask)==u);
            if (!y) {++s->zeros;continue;} // Unique start zero.
            ++s->calls;
            unsigned quick=(unsigned)pow3[trits]*(unsigned)(y>>k)+(unsigned)d;
            unsigned head=short_tail[quick&65535u];
            if (head<14 && p+k+head<=s->max_len) {
                s->steps+=head;
                if (s->max_add<head) s->max_add=head;
                continue;
            }
            Big z=pow3[trits]*(Big)(y>>k)+(Big)d;
            unsigned add=0;
            for (;;) {
                ensure(!(z>>252));
                if (!(z&1)) {z=3*(z>>1); add+=1;}
                else if ((z&7)==7) {z=9*(z>>3)+8; add+=3;}
                else break;
            }
            s->steps+=add;
            if (s->max_add<add) s->max_add=add;
            if (s->max_len<p+k+add) {
                s->max_len=p+k+add;
                s->exit=z;
            }
        }
        if (h || cap==1) break;
        h=cap;
        begin=offs[cap-1]; end=offs[cap];
    }
}

// Batch independent table probes. Prefetching has no logical effect.
typedef struct { U d; W u; unsigned k,trits; } Probe;
typedef struct { Stats s; unsigned n; Probe probes[128]; } Work;

static void flush(Work *w) {
    for(unsigned i=0;i<w->n;i++) {
        Id h=key(w->probes[i].u*inv);
        Id j=offs[h?h-1:0];
        if(j<entries) __builtin_prefetch(low+j);
    }
    for(unsigned i=0;i<w->n;i++) {
        Probe a=w->probes[i];
        examine(&w->s,a.k,a.trits,a.u,a.d);
    }
    w->n=0;
}

static void suffix(Work *s, unsigned k, unsigned trits, W u, U d, U power) {
    if (k>=target) {
        __builtin_prefetch(offs+key(u*inv));
        s->probes[s->n++]=(Probe){d,u,k,trits};
        if(s->n==128) flush(s);
        return;
    }
    W v=(W)(d&1);
    suffix(s,k+1,trits+1,u+(v<<k),(d+v*power)/2*3,power*3);
    v=(W)(-(d+1)*power)&7;
    suffix(s,k+3,trits+2,u+(v<<k),(d+1+v*power)/8*9-1,power*9);
}

// Split the suffix tree into AA on one core, AB and B on the other.
static void *worker(void *stats) {
    suffix((Work *)stats,4,3,10,17,27);
    suffix((Work *)stats,3,2,7,8,9);
    return NULL;
}

static void merge(Stats *to, Stats s) {
    to->ends+=s.ends;to->calls+=s.calls;to->zeros+=s.zeros;to->steps+=s.steps;
    if (s.max_add>to->max_add) to->max_add=s.max_add;
    if (s.max_len>to->max_len) {to->max_len=s.max_len;to->exit=s.exit;}
}

// Recover the root from the terminating endpoint. Verify the path again.
static Big verify(Stats s) {
    if (!s.max_len) {ensure(!s.exit);return 0;}
    Big u=s.exit;
    unsigned len=s.max_len;
    while(len) {
        if (u%3==0) {u=2*(u/3); --len;}
        else {ensure(u%9==8 && len>=3); u=8*(u/9)+7; len-=3;}
    }
    ensure(u>0 && u<((Big)1<<K));
    Big x=u;
    while (!(x&1) || (x&7)==7) {
        ensure(!(x>>252));
        if (x&1) {x=9*(x>>3)+8;len+=3;}
        else {x=3*(x>>1);len+=1;}
    }
    ensure(x==s.exit && len==s.max_len);
    return u;
}

static void report(Stats s, W n) {
    printf("%"PRIu64" %"PRIu64" %"PRIu64" %"PRIu64" %"PRIu64" %u %u ",
           n,s.ends,s.calls,s.zeros,s.steps,s.max_add,s.max_len);
    print_big(verify(s));putchar(' ');print_big(s.exit);putchar('\n');fflush(stdout);
}

int main(int argc,char **argv) {
    ensure(argc==5);
    K=(unsigned)atoi(argv[1]); P=(unsigned)atoi(argv[2]);
    int extra=atoi(argv[3]), threads=atoi(argv[4]);
    ensure(K>=12 && K<=90 && P>=5 && P<=51 && P+2<K);
    ensure(extra>=-3 && extra<=5 && (threads==1 || threads==2));
    for(unsigned x=0;x<(1u<<16);x++) {
        unsigned y=x,l=0;
        while(l<14) {
            if (!(y&1)) {y=3*(y>>1); l++;}
            else if ((y&7)==7) {y=9*(y>>3)+8; l+=3;}
            else break;
        }
        short_tail[x]=(unsigned char)l;
    }
    pow3[0]=1;
    for(unsigned i=1;i<150;i++) pow3[i]=pow3[i-1]*3;
    for(unsigned i=0;i<56;i++){
        choose[i][0]=choose[i][i]=1;
        for(unsigned j=1;j<i;j++) choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
    }
    for(unsigned i=0;i<70;i++)
        suffix_count[i]=i ? suffix_count[i-1]+(i>3?suffix_count[i-3]:1) : 1;
    printf("K %u P %u extra %d\n",K,P,extra);
    Stats total={0};
    unsigned frontier=0;
    W all_entries=0;
    for(p=P;p<=P+2;p++) {
        int tail=p>P;
        for(unsigned b=(unsigned)tail;3*b<=p;b++) {
            unsigned a=p-3*b;
            q=a+2*b; scale=(U)pow3[q];
            W n=choose[a+b-tail][a];
            ensure(n>0 && n<=45000000);
            entries=(Id)n;
            bits=0;while ((1u<<bits)<entries)++bits;
            R=K-p;
            target=(unsigned)((int)(R+bits)+extra);
            if (target<R) target=R;
            if (bits>25) bits=25;
            while (R+bits>target && bits) --bits;
            ensure(target>=R && target+2<=63 && bits<=25);
            cap=1u<<bits;
            if (p+target+2>frontier) frontier=p+target+2;
            inv=1;
            for(int i=0;i<6;i++) inv*=2-inv*(W)scale;
            ensure(inv*(W)scale==1);
            low=malloc((size_t)n*sizeof(*low));
            high=malloc((size_t)n*sizeof(*high));
            offs=calloc((size_t)cap+1,sizeof(*offs));
            ensure(low && high && offs);
            prefix(a,b-tail,0,1,tail,0);
            for(Id h=1;h<cap;h++) offs[h]+=offs[h-1];
            ensure(offs[cap-1]==entries);
            offs[cap]=entries;
            prefix(a,b-tail,0,1,tail,1);
            ensure(!offs[0]);
            Work work={0}, extra_work={0};
            if (threads==2 && target>=33) {
                pthread_t child;
                ensure(!pthread_create(&child,NULL,worker,&extra_work));
                suffix(&work,2,2,0,0,9);
                ensure(!pthread_join(child,NULL));

            } else suffix(&work,0,0,0,0,1);
            flush(&work);flush(&extra_work);
            Stats s=work.s;merge(&s,extra_work.s);
            ensure(s.ends==suffix_count[target]);
            ensure(s.zeros==(b==0));
            printf("%u %u %u %u ",p,q,bits,target);report(s,n);
            merge(&total,s);
            all_entries+=n;
            free(low);free(high);free(offs);
        }
    }
    ensure(all_entries==suffix_count[P] && total.zeros==1);
    printf("Total %u ",frontier);report(total,all_entries);
    return 0;
}
