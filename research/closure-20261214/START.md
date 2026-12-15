# Three attacks on the ordinary Collatz problem

*Gettysburg Research review • 14 December 2026 • Exploratory mathematics*

The strongest bet I see is to exploit the **one-sided arithmetic of positive integer endpoints**. My second bet is to work in the exact linear equations over the field of two elements, where distinct paths can cancel. My third is to study how much positive mass the inverse tree can carry when its source is restricted to trajectories that have resisted contraction.

These are proposed derivations and research priorities. Collatz remains open. I read the integrated status and selected proof files across the draft branches, without rebuilding Lean or independently reviewing every dependency. The first and third reductions below use elementary calculations. The second uses the change of coordinates in PR 238. I make no priority claim.

Throughout, the shortcut map is $T(x)=x/2$ on even integers and $(3x+1)/2$ on odd integers. The odd map is $S(x)=(3x+1)/2^{v_2(3x+1)}$. A trit is a base-three digit.

## 1. A test for an exceptionally long run of zero trits

### The proposed bound

Put $s=5/4$. Take independent positive gaps with
$$
\Pr(G_i=a)=(2^s-1)2^{-sa},\qquad
L_i=G_1+\dots+G_i,\qquad
Z_g=\sum_{i=1}^g3^{i-1}2^{-L_i}\pmod{3^g}.
$$
Use modular inverses of two. Write $[Z_g]$ for the representative in $[0,3^g)$, $Y=3^k$ and
$$
B(g,k)=\left(\frac{3^s}{2^s-1}\right)^g
       \left(\frac{g}{Y}\right)^s
       \Pr\{Y\le[Z_g]<3Y\}.
$$
The event prescribes zeroes in the highest $g-k-1$ positions, a nonzero digit immediately below them and no conditions on the low $k$ digits.

**Sufficient theorem, open.** Prove $B(g,k)\le1$ for every power of two $g\ge512$ and every integer $k\ge0$ with $12Y>g$ and $k\le0.38g$. If one uses [Bařina’s published verification](https://doi.org/10.1007/s11227-025-07337-0) below $2^{71}$, the first required power can be raised to $2^{72}$. No external verification is needed for the 512 version.

### Why both kinds of failure would violate it

Take the least positive integer $m$ that never reaches one. It is odd and $m>200$ by direct iteration. Every odd state $x_i=S^i m$ satisfies $x_i\ge m$. Let $g$ be the first power of two at least $2m$, so $2\le g/m<4$ and $g\ge512$. Set
$$
t=\sum_{i<g}v_2(3x_i+1),\qquad
U=\prod_{i<g}\frac{3x_i}{3x_i+1},\qquad y=x_g.
$$
Then $U\ge e^{-g/(3m)}$ and $3^g/2^t=yU/m$. Choose $k=\lfloor\log_3 y\rfloor$. Since $y\ge m$, we have $12Y>g$. Also $S(x)+1\le 3(x+1)/2$, giving
$$
 \frac{k}{g}\le\log_3(3/2)+\frac{\log_3(g/2+1)}g
 \le 0.37894<0.38 .
$$
In particular $y<3^g$. Taking the actual valuations **in reverse order** as the gaps gives $[Z_g]=y$ by expanding the affine recurrence. The contribution of this single word to $B(g,k)$ is
$$
 \left(\frac{g3^g}{Y2^t}\right)^s
 =\left(\frac{g}{m}\frac yY U\right)^s
 \ge\left(\frac{g}{m}e^{-g/(3m)}\right)^s>1.
$$
The minimum of $u e^{-u/3}$ on $[2,4]$ occurs at an endpoint and both values exceed one. The proof needs neither a cycle length nor an escape rate.

### What I would attack first

Against the uniform trit law the observable equals
$$
 2g^sY^{1-s}\left(\frac{3^{s-1}}{2^s-1}\right)^g.
$$
The reciprocal exponential base is about $1.04737$. That suggests room for a lossy bound. The following two facts sharply limit what this comparison buys.

* Moving the interval to the other end of the grid destroys any uniform version of the estimate. The all-one gap word gives $Z_g=-1\bmod 3^g$. At $Y$ comparable to $g$, its contribution to the corresponding top-end test grows as $(g/Y)^s(3/2)^{sg}$. A generic small-interval estimate cannot work.
* A single word in the correct region can already be fatal. For the witness above $1<g3^g/(Y2^t)<12$. For fixed $g,k$, this leaves at most four possible integer totals $t$. An estimate for typical clocks can miss all four.

A useful finite calculation is to cut the word into two pieces. For fixed split depth $j$, condition on the first $j$ gaps with sum $a$ and partial address $z$. A possible endpoint $D$ must satisfy $D\equiv z\pmod{3^j}$. The remaining independent word has to land at
$$
                  2^a(D-z)/3^j\pmod{3^{g-j}} .
$$
Here $z$ is the exact dyadic sum. If $j\ge k+1$ there is at most one candidate $D$ per prefix. I would test an upper bound after summing these **coupled** prefix and suffix probabilities, retaining $a$ and the representative of $z$ at full precision. Averaging the suffix target independently loses the correlation in question. A useful first success would be a uniform estimate on a nonempty interval of $k/g$ that includes every dangerous clock total for those $k$.

### A rigorous truncation for a proof attempt

Each gap word in the event can be read backwards from $D=[Z_g]$ to give a positive odd integer $x$ after $g$ inversions $v\mapsto(2^a v-1)/3$. The congruence ensures integrality at every inversion. Every inverse is positive and odd. In forward order all but possibly the last gap are the exact odd-map valuations. The last gap may leave a power of two attached to $S^g x$. For a fixed $x,g$ at most two such endpoints can lie in $[Y,3Y)$, since their ratio is a power of two. The contribution per word is at most $(3g/x)^s$.

Thus sources $x>g^6$ together contribute at most $8\cdot3^{5/4}g^{-1/4}$. Among the remaining sources, words with
$$
               t\ge g\log_2 3-\log_2 Y+6\log_2 g
$$
contribute at most $2g^{-1/4}$ in total, since each summand is at most $g^{-5s}$. Every word satisfies $t>g\log_2 3-\log_2(3Y)$ by the positive affine offset. This leaves an explicit strip of width $O(\log g)$ for the probability bound. The principal problem survives this truncation.

The raw inputs are inspired by [PR 231 on tilted laws](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md), [PR 237 on trit potentials](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/GREEN.md), and [PR 240 on inverse moments](https://github.com/GettysburgResearch/collatz/blob/9bceead4b1ef147b1fcccdf761a2df8bf38d20fe/research/lichtman-sieve/SHORT_WORDS.md). The proposed bound goes beyond qualitative convergence. A sufficiently delayed finite excursion could violate it. The proof of sufficiency works for every $s>0$ with the displayed gap probabilities.

## 2. A binary linear system with long forced stretches

[PR 238, TRANSFORM](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md) represents invariant binary labels $f(Tx)=f(x)$ by coefficients $h_n$ in $\mathbf F_2$. Subtract the constant label to arrange $f(1)=h_2=0$. A nonconstant invariant label exists exactly if some positive input misses one.

Write $P_j$ for the positive integers first reaching one under the negative-magnitude map $S_-(m)=m/2$ on evens and $(3m-1)/2$ on odds with $j$ even steps. The paper gives $m\le2^j$ on $P_j$. The two sets of equations used here are
$$
 h_{2^a b}=\sum_{i=1}^a h_{2^{a-i}3^i b}\quad ((b,6)=1),
 \qquad
 h_n=\sum_{\substack{j\ge1,\ m\in P_j,\ d\ge2\\2^j d-m+1=n}}h_d\quad(3\mid n).
$$
The second rule always decreases the index. The first sets odd indices prime to three to zero. Recursively eliminate all multiples of three on the right of the first rule and cancel duplicate terms in pairs. This defines a row-finite matrix $K$ on even indices $n>2$ prime to three, with $h=Kh$.

**Sufficient theorem, open.** For each row $n$, find a polynomial $p_n$ over $\mathbf F_2$ with $p_n(1)=1$ such that row $n$ of $p_n(K)$ is supported strictly below $n$. Applying that row to $h$ and using strong induction proves $h=0$. A single power $K^{j(n)}$ suffices too. The polynomial version also allows cancellations between different depths.

**An obstruction to fixed depth.** For any $L\ge1$ let
$$
 b_i=3\cdot9^i8^{6L-i}-1,\qquad q_i=4b_i\quad(0\le i\le L).
$$
For each $i<L$, the reduced row is exactly $h_{q_i}=h_{q_{i+1}}$ with $q_{i+1}>9q_i/8$. Hence no one fixed polynomial with value one at one can give strict descent for all rows, even allowing binary cancellation.

To see this put $r=6L-i$ and $b=b_i$. Expand $h_{4b}=h_{6b}+h_{9b}$. In the two expansions the required $m$ equals 7 or 10 respectively modulo $2^{\min(j,3r)}$. For $j\le3r$ use $1\le m\le2^j$ and the cycle $5\to7\to10\to5$ of $S_-$. The only terms are $m=3,j=2$ in the first expansion and $m=2,j=1$ in the second. The former gives $(3b+1)/2$, odd and prime to three. The latter gives $(9b+1)/2=q_{i+1}$.

For $j>3r$, another candidate must be $m=m_0+2^{3r}u$ for $m_0=7$ or 10 and $u\ge1$. It follows the reference cycle for $3r$ steps and arrives at $m_0+9^r u$ having spent $r$ even steps. Hence $2^j\ge18^r$. But $2^j<n\le9b<27\cdot9^i8^r<18^r$ since $r\ge5i+6$. This contradiction proves the row identity.

I tested the support graph by depth-first search for all 166,665 eligible starting rows $4\le n<500000$. All branches terminated. The graph reached 201,784 distinct vertices with largest index 2,434,378,064. This is a finite check of the equations. For each $j$ with $2^j<n$ the only candidate is $m=1+((-n)\bmod 2^j)$, which makes the test easy to reproduce. I also checked the displayed stretches for $L=1,2,3,6,10,15$.

### A family where cancellation really works

Here is a complementary positive result from this review. Put
$$
       n=5744+D,\qquad D=3u2^M,\qquad 1\le u\le 2^{M/4}
$$
for positive integers $M,u$. For all sufficiently large $M$, **every** power $K^j$, $0\le j\le5$, has a term at or above $n$ in row $n$. Yet $K^3+K^4+K^5$ has only terms strictly below $n$ there. The equality $1+1+1=1$ in $\mathbb F_2$ turns this into a valid descent equation.

Write $(v,r)$ for the index $v+rD$. Here are all the terms at or above $n$.

| Power | Surviving high indices |
|---|---|
| 0 | $(5744,1)$ |
| 1 | $(14540,81/32)$ |
| 2 | $(16358,729/256)$ |
| 3 | $(9842,14348907/8388608)$ |
| 4 | $(9842,14348907/8388608)$ and $(7382,43046721/33554432)$ |
| 5 | $(7382,43046721/33554432)$ |

The five indices left after addition are
$$
 (44,129140163/17179869184),\quad (512,729/8192),\quad
 (3068,2187/4096),\quad (3452,19683/32768),\quad
 (3884,177147/262144).
$$

**Why the finite calculation lifts.** In each of the first five iterations all symbolic indices have the form $v+c u2^r$ where $c$ is a fixed positive multiple of three, $r=M-O(1)$ and $v\ge2$ is fixed. The first equation preserves this form, with $v_2$ of the index fixed. In the second equation, for an index $N=v+cu2^r$ divisible by three, consider grades $j\le r$. The candidate $m=1+((-v)\bmod 2^j)$ is independent of $u,M$. For $2^j\ge v$ it is $2^j+1-v$. This cannot belong to $P_j$ for large $j$, since a member of $P_j$ other than $2^j$ has at least one growing odd step of factor at least $4/3$, hence is at most $3\cdot 2^j/4$. For the finitely many remaining grades with $2^j\ge v$, the child has constant part one, and is odd and prime to three for large $M$, giving zero. For $2^j<v$ the child has constant part at least two and less than $v$, allowing recursion.

There are no contributing grades $j>r$ once $M$ is large. Such a candidate must be $m=2^r w-(v-1)$ with $w\ge1$. Let $q$ be the odd count in the first $r$ positive shortcut steps from $v-1$. Parity agreement with the negative of that start gives
$$
            S_-^r m=3^q w-T^r(v-1).
$$
The bounds $1\le T^r(v-1)\le 2^{2q-r}(v-1)$ and $T^r(v-1)\le v(3/2)^r$ give $q\ge r/2-O_v(1)$ and $S_-^r m\ge3^q/2$ for large $r$. Since $j>r$, the first visit has not yet occurred, and $r-q$ even steps were spent. Consequently
$$
       2^j\ge 2^{r-q}3^q/2\gg_v 2^r(3/2)^{r/2}.
$$
But $2^j<N=O(2^{r+M/4})$, impossible since $(3/2)^{1/2}>2^{1/4}$. This proves the asserted reduction to bounded grades. The finitely many distinct affine expressions stay distinct for all large $M$.

**Reproducing the table.** The following exact Python calculation retains the slope as well as the constant part, including a possible constant part two since its lifted index would exceed two.

```python
from fractions import Fraction as F
from functools import lru_cache

def valid(j, m):
    while m != 1:
        if m > 2**j:
            return False
        if m % 2:
            m = (3*m-1)//2
        else:
            m //= 2
            j -= 1
    return j == 0

@lru_cache(None)
def expand(v):
    if v % 3:
        return {(v, F(1))} if v % 2 == 0 else set()
    out = set()
    for j in range(1, (v-1).bit_length()):
        m = 1 + (-v) % 2**j
        if valid(j, m):
            d = (v+m-1)//2**j
            out ^= {(b, a/2**j) for b, a in expand(d)}
    return out

def row(v):
    out, i = set(), 0
    while v % 2 == 0:
        v = 3*v//2
        i += 1
        out ^= {(b, a*F(3, 2)**i) for b, a in expand(v)}
    return out

terms, combined = {(5744, F(1))}, set()
for j in range(6):
    print(j, sorted((b, a) for b, a in terms if a > 1 or (a == 1 and b >= 5744)))
    if j >= 3:
        combined ^= terms
    nxt = set()
    for v, a in terms:
        nxt ^= {(b, r*a) for b, r in row(v)}
    terms = nxt
print(sorted(combined))
```

I also compared these lifted rows to direct integer expansion at $M=46,60,80,128,220,500$ with $u=1,2,13,2^{\lfloor M/4\rfloor}$. The comparison covered powers zero through five. The family demonstrates a mechanism in the transformed equations. The original positive inputs $n-1$ already share the 12-step drop of 5743 for large $M$. The next test is to find cancellation that applies uniformly across families with unbounded time to first drop.

The $0.099$ estimate in [ALIGNMENT](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALIGNMENT.md) concerns a different operator.

## 3. A contraction for part of the actual weighted problem

Use $B=10^6$. I checked by integer iteration that each $2\le x\le B$ drops strictly below its start within 176 shortcut steps. This proves convergence up to $B$ by induction. Extend all functions below by zero at $x\le B$. On larger integers define
$$
 a(x)=3^{x\bmod2}/2,\qquad (Vf)(x)=a(x) f(Tx),\qquad
 b(x)=1/x,\qquad g_N=\sum_{j=0}^{N-1}V^j b .
$$
Before the first visit to the cutoff, $(V^jb)(x)=U_j(x)/x$, with $U_j$ the product of $3z/(3z+1)$ at the odd departures among the first $j$ shortcut steps. Thus $0\le g_N(x)\le N/x$.

**Sufficient theorem, open.** A uniform bound $\|g_N\|_{\ell^2}\le2$ would settle both cases. At a least failure $m$, every future value is at least $m$, giving
$$
 g_N(m)\ge m^{-1}\sum_{j<N}\left(\frac{3m}{3m+1}\right)^j
 \longrightarrow 3+1/m.
$$
This asks for quantitative control even of trajectories that eventually converge.

### The part that contracts

Let $Q_t$ count odd departures and $A_t=3^{Q_t}/2^t$. Put
$$
 H(x)=\left\lfloor\frac{\sqrt x}{1+\log(x/B)}\right\rfloor,
 \qquad d_t=\frac1{100(t+1)^3}.
$$
Here the logarithm is natural. Stop at the first $1\le t\le H(x)$ with $A_t\le d_t$. Define $E$ to be the starts $x>B$ with no such time. The test uses the ordinary trajectory, even if it crosses the cutoff. In particular, for $x\in E$ every $1\le t\le H(x)$ satisfies
$$
 Q_t>t\log_3 2-\log_3 100-3\log_3(t+1).
$$

For a stopped start define $(Lf)(x)=A_t f(T^t x)$ and set $Lf=0$ on $E$. Then
$$
                         \|L\|_{2\to2}<0.1 .
$$
Indeed $d_t/2<A_t\le d_t$ at a first crossing, since the crossing step halves the multiplier. Thus for fixed $t$ only one grade is possible. Write
$$
 T^t x=A_t x+\beta_t,\qquad
 \beta_t=\tfrac12\sum_{0\le i<t,\ T^i x\ \mathrm{odd}} A_t/A_{i+1}.
$$
Each summand before the factor $1/2$ is at most one by first crossing. For fixed terminal $y$ and $t$, the possible sources lie in an interval of length $t/(2A_t)$. The squared column mass is at most
$$
 \sum_{t\ge1}(d_t^2+t d_t/2)<0.01 .
$$
For example this is at most $0.0051\sum_{t\ge1}(t+1)^{-2}$. Every row has at most one entry, proving the norm estimate.

For each stopped input the cost up to the crossing is at most $H(x)/x$ and the continuation contributes at most $(Lg_N)(x)$. An earlier cutoff or end of the time window only lowers the cost. The sum of $(H(x)/x)^2$ is at most one by integrating $1/[u(1+\log(u/B))^2]$ from $B$ to infinity. With disjoint supports for the exceptional part and the initial cost on stopped inputs this gives
$$
 \|g_N\|_2\le\sqrt{1+\|\mathbf1_E g_N\|_2^2}+0.1\|g_N\|_2.
$$
Thus it would suffice to prove the following finite estimate for arbitrarily large $N$.
$$
                   \sum_{x\in E,\ x\le4N^2}g_N(x)^2\le1 .
$$
The excluded tail costs at most $1/4$ by $g_N(x)\le N/x$. The resulting norm bound is at most $1.5/0.9<2$ and extends to all $N$ by monotonicity. A least failure $m$ itself belongs to $E$ because $A_t=U_t(m)T^tm/m\ge e^{-t/(3m)}$ for $t\le H(m)$. Thus the exceptional estimate would already exclude failure directly. The additional conclusion from the contraction is control of the entire norm. A power saving in the count of $E$ alone cannot supply that estimate.

### A different way to attack the outstanding term

For a nonnegative finitely supported function $h$ on $x>B$, define its positive excess $d=(h-V^*h)_+$, where
$$
 (V^*h)(y)=\tfrac12 h(2y)+\tfrac32\mathbf1_{y\equiv2\ (3)} h((2y-1)/3),\qquad y>B.
$$
Terms at nonintegral arguments are omitted. The claim $\sup_N\|\mathbf1_Eg_N\|_2\le C$ is equivalent to
$$
              \sum_{x>B}\frac{h(x)}x\le C\|d\|_2
              \quad\text{whenever }\operatorname{supp} d\subseteq E.
$$
For one direction, given finitely supported $f\ge0$ on $E$, take $h=\sum_{j<N}(V^*)^j f$. Then $d\le f$ and the left side equals $\langle g_N,f\rangle$. For the other direction, restrict $V^*$ to the finite support of $h$, calling this matrix $M$. We have $h\le d+Mh$. Every path inside the support either exits or enters a cycle. The product of edge weights on a cycle equals the product of the odd correction factors around it and is strictly below one. Hence $M^j h\to0$. Iterate the inequality and dominate each restricted iterate by its unrestricted version to obtain the stated bound.

This provides a way to look for the worst possible finite configuration. I would ask whether a configuration with a large ratio must concentrate on one long path, or whether unrelated starting points can combine to give a larger ratio. The first case calls for the arithmetic of a single path. The second calls for a quantitative estimate on how distinct inverse branches merge. No universal contraction for the original one-step operator is possible. A unit vector supported at a large $y\equiv2\pmod3$ has squared output norm $1/4+9/4$.

## Where I would redirect effort

* [PR 230 on the reciprocal mass at 4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/FOUR.md) makes a useful reference theorem. Its formalized reduction keeps the counting inputs explicit. The reverse inequality for the limit still needs an independent argument.
* [PR 242 on simultaneous first hits](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/TARGET.md) is strong evidence of the power of controlling free input digits. Its quantifiers allow many different targets. The next step worth funding is forcing an intersection with a prescribed ordinary trajectory, including its otherwise fixed high bits.
* [PR 241 on crossings](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sc/CROSSINGS.md) constrains slow or regular escapes. I would prioritize an argument that charges every large upward crossing, including a rapid one. On cycles I would insist that the bound tolerate arbitrary spread.
* For any proposed statistical proof, redirect the edge $5\to8$ of the shortcut map to $5\to5$. This produces a second basin while preserving every finite segment that stays above five. A proof based solely on statistics of those segments needs an additional argument using the exact integer boundary. For any claimed one-sided digit bound, repeat the test at the residue $-1$.

No branch was changed. Source links in this note refer to draft revisions inspected in the review.
