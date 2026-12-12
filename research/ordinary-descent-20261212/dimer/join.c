/* Meet on the middle integer y = d + 3^j t. This routine handles one
   group (i,j) selected by join.py. All division is unsigned. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <inttypes.h>
#include <assert.h>
#ifndef JOIN_THREADS
#define JOIN_THREADS 1
#endif
#if JOIN_THREADS > 1
#include <pthread.h>
#include <stdatomic.h>
#define LOCAL _Thread_local
#else
#define LOCAL
#endif
typedef unsigned _BitInt(320) Wide;
typedef __uint128_t Mid;
typedef uint64_t Count;
typedef uint32_t Index;

static int K,cap,I,J,Q,H,R;
static Index *head,*prev;
typedef struct __attribute__((packed)) { Wide d; } Cell;
static Cell *prefix;
static Wide pow3[200];
static Mid inv;
static Index mask;
static Count num=0,expect;
static LOCAL Count suffixes,pairs,checked,extra;
static LOCAL unsigned longest;
static LOCAL Wide largest;

static void putwide(Wide x) {
    if (x>=10) putwide(x/10);
    putchar('0'+(unsigned)(x%10));
}
/* A positive middle ordinate must eventually exit if the suffix test
   passes. It suffices to prove exit from the end of the suffix. */
static void direct(Wide y) {
    if (!y) abort();
    unsigned steps=0;
    while (1) {
        if (steps>2048 || y>>316) {
            printf("UNRESOLVED ");putwide(y);putchar('\n');
            exit(2);
        }
        if (!(y&3)) y=3*(y>>2);
        else if ((y&7)==7) y=9*(y>>3)+8;
        else break;
        ++steps;
    }
    if (steps>longest) longest=steps;
    if (y>largest) largest=y;
    ++checked;
    extra+=steps;
}
static unsigned char valid[240][180];
static int counts(int i,int j) {
    return 18*(2*i-3*j)+5*(2*j-i);
}
static Index bucket(Mid z) {
    return (Index)(z>>R)&mask;
}
static void generate(int i,int j,Wide d) {
    if (i>I || j>J || !valid[i][j]) return;
    if (2*i-3*j>2*I-3*J || 2*j-i>2*J-I) return;
    if (counts(i,j)>=cap || i>=K) {
        if (i==I && j==J) {
            if (++num>expect) abort();
            if (I>=K) direct(d);
            else {
                Index b=bucket(inv*(Mid)d);
                prefix[num].d=d;
                prev[num]=head[b];head[b]=(Index)num;
            }
        }
        return;
    }
    Wide a=pow3[j];
    unsigned s=(0u-(unsigned)d)*(unsigned)a&3u;
    generate(i+2,j+1,3*((d+a*s)>>2));
    s=(7u-(unsigned)d)*(unsigned)a&7u;
    generate(i+3,j+2,9*((d+a*s)>>3)+8);
}
static void match(Index b,Mid w,Mid u,int k,Mid e,Mid a) {
    Mid m=((Mid)1<<k)-1;
    for (Index c=head[b];c;c=prev[c]) {
        ++pairs;
        Wide d=prefix[c].d;
        Mid t=(w-inv*(Mid)d)&m;
        if (t>>R) continue;
        Wide y=d+pow3[J]*(Wide)t;
        if (((Mid)y&m)!=u || y<u) abort();
        direct(e+(Wide)a*(y>>k));
    }
}
static void follow(int k,int l,Mid u,Mid e,Mid a) {
    if (!valid[I+k][J+l]) return;
    if (k>=H) {
        ++suffixes;
        Mid w=inv*u;
        Index b=bucket(w);
        match(b,w,u,k,e,a);
        if (mask) match((b-1)&mask,w,u,k,e,a);
        return;
    }
    unsigned s=(0u-(unsigned)e)*(unsigned)a&3u;
    follow(k+2,l+1,u+((Mid)s<<k),3*((e+a*s)>>2),3*a);
    s=(7u-(unsigned)e)*(unsigned)a&7u;
    follow(k+3,l+2,u+((Mid)s<<k),9*((e+a*s)>>3)+8,9*a);
}
#if JOIN_THREADS > 1
/* Each task is the first prefix of a suffix to consume 25 bits
   (or H if smaller). The earlier of these cutoffs is included. */
typedef struct {int k,l; Mid u,e,a;} Task;
static Task tasks[65536];
static unsigned total;
static _Atomic unsigned cursor;
static void split(int k,int l,Mid u,Mid e,Mid a) {
    if (!valid[I+k][J+l]) return;
    if (k>=H || k>=25) {
        if (total >= sizeof(tasks)/sizeof(Task)) abort();
        tasks[total++]=(Task){k,l,u,e,a}; return;
    }
    unsigned s=(0u-(unsigned)e)*(unsigned)a&3u;
    split(k+2,l+1,u+((Mid)s<<k),3*((e+a*s)>>2),3*a);
    s=(7u-(unsigned)e)*(unsigned)a&7u;
    split(k+3,l+2,u+((Mid)s<<k),9*((e+a*s)>>3)+8,9*a);
}
typedef struct { Count leaves,hits,calls,steps; unsigned depth; Wide peak; } Result;
static void *worker(void *target) {
    for (;;) {
        unsigned id=__c11_atomic_fetch_add(&cursor,1,__ATOMIC_RELAXED);
        if (id>=total) break;
        Task t=tasks[id];
        follow(t.k,t.l,t.u,t.e,t.a);
    }
    *(Result*)target=(Result){suffixes,pairs,checked,extra,longest,largest};
    return NULL;
}
static void run_suffixes(void) {
    pthread_t thread[JOIN_THREADS];
    Result rows[JOIN_THREADS];
    split(0,0,0,0,1);
    for(int i=0;i<JOIN_THREADS;++i)
        if(pthread_create(thread+i,NULL,worker,rows+i)) abort();
    for(int i=0;i<JOIN_THREADS;++i) {
        if(pthread_join(thread[i],NULL)) abort();
        Result z=rows[i];
        suffixes+=z.leaves; pairs+=z.hits; checked+=z.calls; extra+=z.steps;
        if(z.depth>longest) longest=z.depth;
        if(z.peak>largest) largest=z.peak;
    }
}
#else
static void run_suffixes(void) { follow(0,0,0,0,1); }
#endif
int main(int argc,char**argv) {
    if (argc!=7) return 1;
    K=atoi(argv[1]);cap=atoi(argv[2]);I=atoi(argv[3]);J=atoi(argv[4]);
    Q=atoi(argv[5]);expect=strtoull(argv[6],0,10);
    if (K<16 || K>204 || cap<1 || cap>2000 || I<1 || I>K+2 || J<1 ||
        J>2*I/3 || 3*J<0 || 2*J<I || Q<0 || Q>30 || expect>=UINT32_MAX) return 1;
    R=I>=K?0:K-I;
    H=R+Q;
    if (H>116) return 1;
    pow3[0]=1;
    for (int j=1;j<200;++j) pow3[j]=3*pow3[j-1];
    for (int i=0;i<240;++i)
        for (int j=0;j<180;++j) valid[i][j]=pow3[j]>=((Wide)1<<i);
    if (I<K) {
        head=calloc((Index)1<<Q,sizeof(Index));
        prefix=malloc((expect+1)*sizeof(Cell));
        prev=malloc((expect+1)*sizeof(Index));
        if (!head || !prefix || !prev) return 3;
        mask=((Index)1<<Q)-1;
        inv=1;
        for(int z=0;z<7;++z) inv*=2-(Mid)pow3[J]*inv;
        if (inv*(Mid)pow3[J]!=1) abort();
    }
    generate(0,0,0);
    if (num!=expect) abort();
    if(I<K) run_suffixes();
    else suffixes=1;
    printf("%d %d %d %d %d %"PRIu64" %"PRIu64" %"PRIu64" %"PRIu64" %"PRIu64" %u ",
        K,cap,I,J,Q,num,suffixes,pairs,checked,extra,longest);
    putwide(largest);putchar('\n');
    return 0;
}
