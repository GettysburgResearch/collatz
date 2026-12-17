# A sixfold interval by repeating the difference argument

**Proposed theorem with integer certificate.** Fix any nonzero odd integer $c$. Use positive odd trajectories of
$$
         2^{a_i}x_{i+1}=3x_i+c,\qquad a_i\ge1.
$$
Put $\gamma=\log_2 3$, $\tau=2^{-18}$,
$$
         I=[S,6S],\qquad
         l=\lceil(\log_2 S+14)/(16\gamma)\rceil,\qquad n=24l .
$$
For every sufficiently large real $S$, at most $S^{.499}$ distinct odd starts satisfy
$$
     x_0,x_n\in I,\qquad \#\{0\le i<n:x_i\notin I\}\le\tau n.        \tag{1}
$$
The inputs are the classical rational Subspace Theorem, [RECURSE](RECURSE.md) and the integer replay [check_double.cpp](check_double.cpp).

This extends the launch method of the earlier [six-copy bound through spread 4096/729](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/SIX.md). The new step is to couple two actual words agreeing on the whole complementary half. Their signed differences satisfy another projection problem of their own. Solving it by the same mechanism introduces a moment on 24 letters. The computation below bounds this moment using only eight letters at a time.

### Consequences

On a simple segment of $M\ge4(S^{.499}+n)$ odd states, more than $M/2^{20}$ lie outside $I$. Otherwise the number of launches losing an endpoint is at most $2M/2^{20}$, and those with more than $\tau n$ exceptions number at most $M/4$. The remaining launches contradict (1). In particular no escape can eventually have $A j^\delta\le x_j\le B j^\delta$ with $0<A\le B<6A$ and $0<\delta<1/.499$. Apply the bound on $[J,(1+\eta)J]$ with $S=AJ^\delta$ and $\eta>0$ sufficiently small.

Subject also to the period input below, on every sufficiently large primitive cycle with $p$ odd states and harmonic mean $X$, for every real $1\le S\le X^{1.001}$,
$$
                     \#\{i:x_i\notin[S,6S]\}>p/2^{20}.             \tag{2}
$$
Take $S$ equal to the actual minimum to count dates **above six times the minimum**. Indeed a failure gives at least $p/2$ good launches by the same argument with cyclic windows. Then $S\to\infty$ by distinctness, and $p/2\le S^{.499}\le X^{.499499}$ contradicts $p\ge X^{1/2-o(1)}$.

For (2) we use the external input of the earlier [square-root period lower bound](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/CLOCK.md), from the [OpenAI CurvePeriods theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64), without rebuilding it. Namely $|\gamma-A/q|\ge q^{-2-\epsilon}$ eventually for every fixed $\epsilon>0$. For fixed $c$ the same deduction works since
$$
   \left|\frac{\sum_i a_i}{p}-\gamma\right|
       \le p^{-1}\sum_i |\log_2(1+c/(3x_i))|\ll_c 1/X
$$
for valid positive dates. Also $X\to\infty$ since $p$ distinct positive integers have reciprocal sum at most $1+\log p$. The reduced denominator tends to infinity and is at most $p$. The inequalities are asymptotic and do not bridge any finite verification gap.

## 1. Folding and fixing exceptions

Use the unique integer $g_i$ with $Y_i=2^{g_i}x_i\in[4S,8S)$, and let $b_i=a_i+g_i-g_{i+1}$. With $\theta_i=\log_2(Y_i/(4S))$,
$$
 2^{b_i}Y_{i+1}=3Y_i+c2^{g_i},\qquad
 \theta_{i+1}=\theta_i+\gamma+\log_2(1+c/(3x_i))-b_i.
$$
Mark the exceptional dates in (1). Every date is followed within $\tau n$ steps by an unmarked one, including itself as an option. Since $x_{i+1}+|c|\le(3/2)(x_i+|c|)$, we have $x_i\ge S2^{-\tau n}$ eventually. Thus $b_i\in\{1,2\}$ and $g_{i+1}\ge g_i+1-b_i$. Unmarked grades are in $\{0,1,2\}$.

Fix the marks and all marked grades. The marks cost at most $(18+2)\tau n$ bits by the binary entropy bound. On a run of $k$ marked dates fix the preceding grade in three ways. The $k$ nonnegative numbers $1+g_i-g_{i-1}$ sum to at most $k+3$ by the following unmarked date. There are at most $3\binom{2k+3}k\le2^{6k}$ possibilities. Thus the total cost is at most $26\tau n$ bits.

Write $\alpha=\gamma-1$. The windings are exactly
$$
       b_i=\lfloor f_i+\gamma\rfloor,\qquad f_i=\{u+i\gamma\}
$$
for a common $u\in[0,1)$, with $|f_i-\theta_i|\ll_c n2^{\tau n}/S$ in the ordinary interval metric. In fact the cumulative error from the logarithmic terms is at most this order. The thresholds $\{-j\gamma\}$, $-1\le j\le n$, have spacing $2^{-o(n)}$ or larger. To see this it suffices that $\|k\gamma\|\ge2^{-\epsilon k}$ eventually for each $\epsilon>0$. Otherwise apply the rational Subspace Theorem to $(3^k,2^a)$ with nearest $a$, using coordinate forms at $2,3$ and difference and second coordinate at infinity. The product is $|3^k-2^a|/3^k\ll2^{-\epsilon k}$, yet the vectors meet any fixed rational line at most once. Thus cumulative error can disturb at most one floor. If it does, displace the initial phase by the cumulative error at that index. This preserves all other floors, including the initial floor, and proves the assertion. There are $O(n)$ possible calendars including the tests $f_i<\alpha$ by cutting at those thresholds.

An unmarked grade zero has $\theta_i\le\alpha$. At most one such date has $f_i\ge\alpha$ by the spacing. Record that index or its absence. Replace that grade by one. Replace a marked grade by two if greater than two, and by one otherwise. The resulting tags $t_i=2^{g'_i}$ satisfy
$$
 t_i\in\{1,2,4\},\quad t_i=1\Rightarrow f_i<\alpha,\qquad
                    t_{i+1}\ge 2^{1-b_i} t_i .                    \tag{3}
$$
Indeed $f_i<\alpha$ implies the preceding winding is two whenever present. On a winding one no clipped grades in $[1,2]$ decrease, and retaining zero at the source only weakens the rule. On a winding two a retained zero output has original input grade at most one, preserved by the replacements. All changes are fixed within the group. In counting words only the transitions among the $n$ departure dates are required.

## 2. Applying the iterated projection

Split into 24 consecutive pieces of length $l$. On piece $i$ with local indices $j$ write
$$
 C_i=\sum_{j=0}^{l-1}3^{l-1-j}2^{\sum_{h<j} b_h}t_j,
 \qquad
 P_i(d)=\#\{(w,v): C_i(w)-C_i(v)=d\}.
$$
The words satisfy (3) internally. The sums in $C_i$ use local windings. Write $B_i$ for the sum of all windings strictly before piece $i$, indexed $i=1,\ldots,24$, and $K$ for the full winding sum. With $L=\gamma l$, one has $B_i=(i-1)L+O(1)$, $K=24L+O(1)$, $|C_i|\ll l2^L$ by bounded winding discrepancy. All launches in the group obey a congruence
$$
           Y_0+\sum_i2^{B_i}3^{-il} c C_i\equiv z_*\pmod {2^K}
$$
with a single translate, by subtracting the recurrences for two starts. Original tags at marked dates may be fractional, but their changes cancel under subtraction, and both endpoints are integral. A word determines its launch since $Y_0\in[4S,8S)$ and its odd part is $x_0$.

These are the hypotheses of [RECURSE §1](RECURSE.md) with $m=24,r=16$. Multiplication of every label by $c\ne0$ does not change the iterated moment sums. By (5) there with $q_1=q_2=3$, the base-two logarithm of the number per group is at most
$$
       \frac1{24}\sum_i\log_2\sum_e
             \left(\sum_d P_i(d)^2 P_i(d-e)^2\right)^3+o(l).
$$
In §3 we prove that each moment sum here is $O(2^{3\cdot4.217l})$. Including the earlier groups gives (1) since
$$
          \frac{3\cdot4.217+24\cdot26\tau}{16\gamma}<.499.
$$

## 3. A transfer for the nested moment

Drop the piece index. Reducing differences modulo $3^l$ and multiplying by a fixed unit can only increase the moment. Indeed, the moment counts six pairs of pairs with the two differences in each pair of pairs equal, and three resulting differences of differences equal. Integer equalities imply their modular counterparts.

For a prefix of length $j$ with winding sum $B$, use differences in $G_j=\mathbb Z/3^j$, normalized by $2^{-B}$. Take four ordered pairs of words, with normalized differences $H_0,H_1,H_2,H_3$. Define $F_{u,v}^m(e)$ to be the count with
$$
 H_0-H_1=u,\qquad H_2-H_3=v,\qquad H_0-H_2=e .
$$
The eight-bit mask $m$ permits last tag four only on the indicated words. Write $C(e)=F_{0,0}^{255}(e)$. Then $C(e)=\sum_d P(d)^2P(d-e)^2$ for the normalized modular histogram, and the desired modular moment is $\|C\|_3^3$ with counting measure.

Take $N=81$, and $j\ge4$. Track upper bounds for
$$
           z(u,v,r,m)=\|F_{u,v}^m\|_{\ell^3(e\equiv r\bmod N)}
$$
when $0\le v\le u\le14$. Swapping the two pairs in the first group replaces $(u,v,e)$ by $(-u,v,e-u)$, swapping in the second gives $(u,-v,e+v)$, and exchanging groups gives $(v,u,-e)$. Permute the mask accordingly. This explains the ordering operation in the code.

There is a pointwise cap even for untracked offsets. Discard the mask and write the count as a sum over $d$ of
$$
                 P(d)P(d-u)P(d-e)P(d-e-v).
$$
Cauchy applied to the two possible matchings of the left two with the right two gives
$$
       F_{u,v}^m(e)\le
       \sqrt{\min\{C(e)C(e-u+v),\ C(e-u)C(e+v)\}}.
$$
By Hölder this remains true for the class norms, replacing each $C(t)$ by $z(0,0,t\bmod N,255)$, and $e$ by its class $r$. Use this cap both for overflow on the input and to tighten the output.

At phase $f$ let $b=\lfloor f+\gamma\rfloor$ and $w=2^b$. Enumerate all eight new tags permitted by (3). If $f<\alpha$, all three tags are allowed and a previous four requires the new tag to be at least two. Otherwise two and four are allowed and a previous four requires four. The chosen tags thus specify a previous mask. They also specify the mask of the new fours. Let their four pair differences be $d_0,d_1,d_2,d_3$.

For requested new offsets $u,v$ and new output class $s\bmod 3N$, the required old offsets and class are
$$
       (wu-d_0+d_1)/3,\qquad(wv-d_2+d_3)/3,\qquad
                             (ws-d_0+d_2)/3\pmod N.
$$
Reject nonintegral values. This follows from $wH'_k=3H_k+d_k$. On the indicated class the map from $e'$ to $e=(we'-d_0+d_2)/3$ is a bijection onto the old class since $w$ is a unit. Therefore Minkowski bounds the new norm in class $s$ by the sum of the corresponding old bounds, over choices of tags. The code sums over last masks contained in the permitted mask. For each $r\bmod N$ combine the three disjoint classes $s=r,r+N,r+2N$ by taking the cube root of the sum of cubes. Apply the cap. This defines an order-preserving, positively homogeneous transfer on nonnegative bounds.

## 4. Two returns and exact replay

Use $q=53,Q=41$, $a=\{q\gamma\}$, $b=\{-Q\gamma\}$ and the interval $[0,a+b)$. From $[0,b)$ take a word of length $q$ and from $[b,a+b)$ take a word of length $Q$. The final phases are $f+a$ and $f-b$ respectively, again in $[0,a+b)$. The calendars are constant on both starting intervals since cuts can only occur at $\{-j\gamma\}$ for $-1\le j\le q$, and the only cuts in the return interval are $0,b$. The script checks this with $G=158496250072115$, $D=10^{14}$ and $G<D\gamma<G+1$. For example the inequality follows by enclosing $\log x$ for $x=2,3$ between
$$
           2\sum_{k=0}^{29}\frac{z^{2k+1}}{2k+1}
       \quad\text{and this sum plus}\quad
             \frac{2z^{61}}{61(1-z^2)},\qquad z=\frac{x-1}{x+1},
$$
using natural logarithms in this display. Index identities handle equality at cuts. Other comparisons have margin since the indices have magnitude at most 100 and phase numerators are checked away from a wrap.

The script produces a strictly positive vector $V$ by 51 preliminary transfers and tests both calendar products on that same vector. Only positivity and the two inequalities matter for the choice of $V$. Build with assertions enabled and a compiler supporting unsigned 128-bit integers.
~~~
c++ -O3 -std=c++17 check_double.cpp -o /tmp/check_double
/tmp/check_double
~~~
The replay prints length, cumulative normalization shift, and numerator and denominator of the largest entrywise ratio to $V$ after normalization.
~~~
53 223 91 73
41 173 66 73
~~~
All bounds are rounded upward. The roots start from floating estimates but the code computes the ceiling with integer comparisons. Tracked entries are at most $2^{26}$ by the cap and normalization. Overflow entries have the same bound. Each raw sum has at most $6561$ terms, so it is below $2^{39}$, the sum of three cubes fits in 128 bits and a new norm is below $2^{40}$. The cap uses products in 128 bits. Dividing by a power of two with upward rounding and imposing a floor of one preserve the upper bound. The final ratios are compared by integer cross-products.

Since $(91/73)^2\le2$ and $2(66/73)^8\le1$, the two products send $V$ below $2^{4.217j}V$ for their respective lengths $j$. Every orbit of the irrational rotation enters the return interval after a bounded number of steps, by compactness applied to the inverse translates of its interior. Start looking for this entrance after at least four steps. The bounded initial prefix gives bounds dominated by a constant times $V$. Iterate the two products and absorb a final bounded prefix into the constant. Shorter lengths can be covered by increasing it. Thus $\|C\|_3\ll 2^{4.217l}$ uniformly, proving the needed estimate.
