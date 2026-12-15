# An elementary single-date test using the first signed response

**Proposed written proof.** Use the elementary negative-excursion bound [TWO_DATES §2](../coordinator/TWO_DATES.md), notation $T,Q_n,b_n,F_n,D$ there, and the simple-path reciprocal bound of [PASCAL §3](PASCAL.md). We show that the sufficient two-date test can be reduced to one date even for the first derivative, without an analytic input. In fact every v avoiding one satisfies
$$
            \liminf_n F_n(T^n v)\ge\frac1{8v}.                    \tag{1}
$$
We cannot prove the upper bound tending to zero. The converse of the resulting sufficient test for Collatz follows with the analytic inputs of [RESPONSE](RESPONSE.md).

## 1. Saving a power at a nonperiodic target

Write $D_n=\lceil\sqrt n\log(2+n)\rceil$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Uniformly for nonperiodic $y\ge3$ and fixed $C>0$ we claim
$$
          \sum_{\substack{T^n x=y\\ |b_n(x)|\le C D_n}}\frac1x
                          \ll_C n^{1/4}\log^2(2+n).               \tag{2}
$$
All paths to y are simple. Hence
$\log_2 x=\log_2 y+\mu n+O_C(D_n)$ by the corrected product bound on simple paths. Take $W=D_n$. Except for reciprocal cost smaller than every inverse power of n, these x satisfy
$$
              |b_i(x)|\le \sqrt W\log(2+n)\qquad (i\le W).
$$
Indeed in each of the $O_C(D_n)$ possible dyadic octaves the first W bits are exactly fair over the entire octave, since its lower endpoint is at least $2^W$ for large n. The binomial tail bound and a union give the claim before imposing the target.

On each retained path there are $\gg W$ strict record dates $1\le w\le W$ of $11w-20Q_w$. This integer score is $W-10b_W\ge W/2$ at W and increases by at most eleven per step. Charge x at every such cut, with $u=T^w x$. The cut endpoints lie in
$$
                    \log_2 u=\log_2 y+\mu n+O_C(D_n)
$$
since a step changes the logarithm by at most one. Each u occurs at only one cut date w among all paths, because $T^{n-w}u=y$ and y is nonperiodic.

For fixed u and $q=Q_w(x)$ put $L=2^w3^{-q}$. Strictness gives $L\ge1$ and $u=x/L+O(1)$, since every suffix of length j through w has multiplier at most $(3^{11/20}/2)^j$ and the additive shifts sum geometrically. Thus only $O(L)$ integers are possible. Also $x\gg Lu$ by simplicity. Each grade costs $O(1/u)$ and at most $O(\sqrt W\log(2+n))$ grades occur at the cut. Summing $1/u$ in the displayed range costs $O_C(D_n)$. Divide by the $\gg W$ charges per x to get (2).

By TWO_DATES (2) the terms with $b_n<-D_n$ cost less than every inverse power in reciprocal mass, uniformly at each target, including the trivial $2^{-n}$ bound for $x>4^n$. By (2) the rest of the negative part of $F_n(y)$ is at most $O(n^{-1/4}\log^3(2+n))$ at nonperiodic y. This proves (1) on escape from the single contribution of v, since $b_n(v)/n\ge 2\ln2/\ln(10/3)-1-o(1)>1/8$.

## 2. Converting a negative contribution into a positive one on a cycle

Fix a cycle disjoint from the standard pair. Let L be its period and $a>1/8$ its imbalance per step, using the same growth inequality as above. Take y on the cycle. Discard the rapidly small exceptional set in TWO_DATES (2), so $b_i(x)\ge-D_n$ for every $i\le n$. For a remaining negative term $T^n x=y$, $b_n(x)<0$, the total length of whole laps is $O(D_n)$ since each increases the imbalance by $aL$. The terminal partial lap costs at most L more steps. The simple part has bounded logarithmic correction, and each step costs a bounded correction. Therefore
$$
                    \log_2 x=\log_2 y+\mu n+O_L(D_n).
$$

By the octave argument of §1, now using the first $\lfloor n/10\rfloor$ bits, discard rapidly small mass to ensure $|b_i(x)|\le D_n$ for $i\le n/10$. This is possible since $\mu>1/10$. The score $11i-20Q_i=i-10b_i$ at $\lfloor n/10\rfloor$ exceeds its maximum through $\lfloor n/20\rfloor$ by $\gg n$. Hence there are $\gg n$ strict record dates in $(n/20,n/10]$. Round each **down** to a multiple w of L, retaining each rounded date just once. There are $\gg_L n$ such dates and $w\gg n$. Charge x at each rounded cut with $u=T^w x$. The state u is nonperiodic since cycle entry is later than w. It satisfies
$$
                 T^n u=y,\qquad
       b_n(u)=b_n(x)-b_w(x)+aw\ge aw/2
$$
for large n. Thus u contributes positively to the **same** response.

For fixed w and u, at grade $q=Q_w(x)$ write $R=2^w3^{-q}$. We still have $u=x/R+O_L(1)$ and $R\gg_L1$. Indeed extending any suffix through w to the actual record adds fewer than L bits of multiplier at least $2^{-L}$. The extended suffix has multiplier bounded by $(3^{11/20}/2)$ raised to its length, so the shortened suffix retains that bound up to $2^L$. As before $x\gg Ru$ and the total charge in reciprocal mass at one grade is $O_L(1/u)$. There are $O(D_n)$ grades by the bound on $b_w$.

For a fixed u, simplicity up to w gives
$$
                  \log_2 u=\log_2 y+\mu(n-w)+O_L(D_n).
$$
Thus only $O_L(D_n)$ rounded dates can give the same u. Dividing by the number of charges per x, the total reciprocal mass of the retained negative terms is at most
$$
         O_L(D_n^2/n)\sum_{u\ {\rm charged}}\frac1u .
$$
Since each charged u has $b_n(u)/n\gg1$, the last sum is bounded by a constant times the positive part of $F_n(y)$. The negative response costs a further factor $D_n/n$, and $D_n^3/n^2\to0$. Thus the negative part is a vanishing fraction of the positive part up to a vanishing additive error. The single positive contribution of v now proves (1) for eventual periodicity as well.
