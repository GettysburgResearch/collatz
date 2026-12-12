/*
  Positive-integer descent-or-exit test for the two-branch map
    4b -> 3b, 8b+7 -> 9b+8.
  Compile with clang -O3 -std=c23 hscan.c -o hscan
  Usage: ./hscan BITS [SPLIT_DEPTH INDEX MODULUS]
*/
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <inttypes.h>

#ifndef WIDTH
#define WIDTH 192
#endif
#if WIDTH == 128
typedef __uint128_t Wide;
#else
typedef unsigned _BitInt(WIDTH) Wide;
#endif
typedef uint64_t Count;
static int bits,split;
static uint64_t index_,modulus=1,task;
static Count visits[200],pruned[200],visited,concrete;
static Count hist[512],maxsteps=0;
static Wide hardest;
static void putwide(Wide x) {
    if (x>=10) putwide(x/10);
    putchar('0'+(unsigned)(x%10));
}
static void check_one(Wide n,Wide y,unsigned height) {
    if (!n) return;
    concrete++;
    while(y>=n) {
        if(y>> (WIDTH-4) || height>=511) {
            printf("EXCEPTION ");putwide(n);putchar(' ');putwide(y);printf(" %u\n",height);
            exit(2);
        }
        if (!(y&3)) y=3*(y>>2);
        else if ((y&7)==7) y=9*(y>>3)+8;
        else break;
        ++height;
    }
    hist[height]++;
    if(height>maxsteps || (height==maxsteps && n<hardest)) maxsteps=height, hardest=n;
}
/* Starts r+2^k t have images d+a t, a an odd power of 3
   (including exponent zero). Input residue r is canonical. */
static void visit(int k,Wide r,Wide d,Wide a,unsigned height) {
    if (k>=bits) {
        if (r>>bits==0) check_one(r,d,height);
        return;
    }
    ++visits[k];
    if (a<((Wide)1<<k) && d<r) {
        ++pruned[k];return;
    }
    if (split && k>=split && !height) abort();
    unsigned s=(unsigned)((0u-(unsigned)d)*(unsigned)a)&3u;
    if (!split || k>=split || k+2<split || (task++%modulus)==index_)
        visit(k+2,r+((Wide)s<<k),3*((d+a*s)>>2),3*a,height+1);
    s=(unsigned)((7u-(unsigned)d)*(unsigned)a)&7u;
    if (!split || k>=split || k+3<split || (task++%modulus)==index_)
        visit(k+3,r+((Wide)s<<k),9*((d+a*s)>>3)+8,9*a,height+1);
}
int main(int argc,char **argv){
    if(argc!=2 && argc!=5)return 1;
    bits=atoi(argv[1]);
    if (bits<3 || bits>165 || 106*(bits+3)+800>WIDTH*100)return 1;
    if (argc==5) {
        split=atoi(argv[2]); index_=strtoull(argv[3],0,10);modulus=strtoull(argv[4],0,10);
        if(split<1 ||split>=bits ||index_>=modulus)return 1;
    }
    visit(0,0,0,1,0);
    printf("bits %d split %d index %"PRIu64" modulus %"PRIu64" prefix_tasks %"PRIu64"\n",
        bits,split,index_,modulus,task);
    for (int i=0;i<bits;++i) {
        printf("k %d %"PRIu64" %"PRIu64"\n",i,visits[i],pruned[i]);
        visited+=visits[i];
    }
    for (unsigned i=0;i<512;++i)if(hist[i])printf("h %u %"PRIu64"\n",i,hist[i]);
    printf("OK nodes %"PRIu64" leaves %"PRIu64" latest %"PRIu64" first ",visited,concrete,maxsteps);
    putwide(hardest);putchar('\n');
}
