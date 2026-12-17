# A ternary transfer difference with an explicit relative sign

**Proposed written theorem.** The estimates use [Record cones (1)–(5) and §§1–4][R] and [local progression comparison (1)][P], including the stated dependencies. The test concerns ordinary positive trajectories. Its clock can tend to infinity arbitrarily slowly. Its limiting sign on any union of failing components has explicit constants, independent of both the minimum and the unknown lower constant for strict cones.

The relevant earlier comparison is [Moving §2][M]. There the stationary odd law is compared with the ordinary density to within a factor involving an ineffective constant. We use a different statistic, a transfer difference tested with the strict ternary weight. The distinction matters for the constants.

## 1. A finite test

Write $T x=(3^e x+e)/2$ for $e=x\bmod2$. Let $Q_j$ count odd departures and $D_j=22j-35Q_j$. Put
$$
        a=\ln2,\quad b=\ln3,\quad \nu=a-b/2.
$$
For an ordinary target $y\ge1$ let
$$
    \Lambda_j(y)=
      \sum_{\substack{T^j x=y,\ x\ge1\\ D_j(x)>D_i(x)\ (0\le i<j)}}
                      3^{Q_j(x)}2^{-j}.
$$
This is a finite function modulo $3^j$. Use $\Lambda_0=1$. The ternary transfer on functions of positive integers is
$$
        Lg(y)=\tfrac12g(2y)+\tfrac32\mathbf1_{y\equiv2\bmod3}
                                              g((2y-1)/3),
$$
with the second term evaluated only when indicated. For integer $Y\to\infty$ choose any integers $j=j(Y)\to\infty$ and $h=h(Y)\to\infty$. Form
$$
      S(Y)=\sum_{\substack{1\le y\le Y\\ T^h y>2}}
                    \frac{(L-I)\Lambda_j(y)}y .
$$
Let $d_{\rm f}$ be the natural density of starts failing to visit one. Then the limit exists and
$$
        \boxed{\quad
        \frac{\nu}{9}d_{\rm f}\le
              \lim_{Y\to\infty} S(Y)\le\nu d_{\rm f}.
        \quad}                                                     \tag{1}
$$
Thus even $\liminf S(Y)\le0$ suffices for positive Collatz, and under convergence $S(Y)\to0$. The inequality needed to conclude convergence is open.

For example one can take $j=h=\lfloor\ln\ln(Y+3)\rfloor$. In fact one can also remove the trajectory test $T^h y>2$ from the summand **after subtracting** the contribution with $T^h y\le2$. This latter contribution is a finite sum on the inverse trees at 1 and 2, with all origins at most $2^{h+1}$. We specify a resulting formula in §4.

## 2. Separated strict records

Call a time $t$ a record for $x$ if $D_t(x)>D_i(x)$ for all $0\le i<t$. This includes zero. A strict segment ends at a record from its start. Every suffix of such a segment is strict, so in particular the segment between two records is strict.

For $y\ge3$, let $A_y$ be the set of starts reaching $y$ at a record. By [Record cones][R],
$$
 {\rm dens}(A_y)=\frac{\lambda_y}{\nu y},\qquad
         0\le\Lambda(y):=\lim_j\Lambda_j(y)\le\lambda_y .
                                                                    \tag{2}
$$
The same limit $\Lambda$ extends to the ternary integers with uniform error $O_A((1+j)^{-A})$ for any fixed $A$. Indeed the record criterion requires every nonempty suffix of the parity word to have odd fraction below $22/35$. Each word of grade $q$ is invertible to a positive integer on one trit class modulo $3^q$. This gives the period assertion, and the uniform convergence and inequality in (2) are [Record cones §4][R] (test $g(u)=u$ there). To cover $y=1,2$ in the convergence assertion one can take arbitrarily large positive representatives of the needed finite trits. Write
$$
          p_*=\int_{\mathbb Z_3}\Lambda\,dm_3
$$
for the Haar mean. This equals the probability that a fair walk from zero with increments $22,-13$ is strictly positive at every positive time, by [Record cones (9)][R]. In particular
$$
                       \frac18\le p_*\le1 .                         \tag{3}
$$
Indeed after a first $+22$, the process $\exp(-D_t/64)$ is a supermartingale because $(e^{-22/64}+e^{13/64})/2<1$. The chance to reach a nonpositive score is at most $e^{-22/64}<3/4$. Both numerical inequalities follow from the exponential series.

Let $F$ be a union of components disjoint from the basin of one, writing also $F(x)$ for its indicator. Let $d_F$ be its natural density. For nonempty $F$ put $M=\min F$. We use $M\ge10^6$, checked by the short [finite computation](check_flux.py). No large external verification is needed. Between any two records along an orbit in $F$, the values $x,y$ in chronological order satisfy
$$
                      y\le(19/20)x.                                  \tag{4}
$$
In fact if the length and grade are $t,q$, the linear multiplier $A=3^q2^{-t}$ is at most $243/256$. For $1\le t\le20$ use $q\le\lfloor(22t-1)/35\rfloor$ directly. For $t\ge21$ use $A\le e^{-\gamma t}$ with $\gamma=a-22b/35>1/400$. The affine offset is at most $1/(2(1-e^{-\gamma}))<201$ by summing the suffix bounds as in [Record cones (7)][R]. Thus $y/x\le243/256+201/M<19/20$.

For any nonnegative function $g$ on $F$ this gives the following packing inequality,
$$
 \boxed{\quad
   \sum_{y\in F}\frac{\lambda_y}y g(y)\ \le\
       \nu d_F\sup_{\substack{Y_1,\ldots,Y_r\in F\\
                      Y_{i+1}\le(19/20)Y_i}}
                              \sum_{i=1}^r g(Y_i).
 \quad}                                                              \tag{5}
$$
Indeed restrict the left side to a finite set of targets. At each starting point $x$, sum the corresponding weights $g(y)\mathbf1_{A_y}(x)$. This vanishes off $F$ and is bounded on $F$ by the displayed supremum by (4). Take natural means and use (2), then exhaust the targets. In particular
$$
     \sum_{y\in F}\frac{\Lambda(y)}{y^s}
       \le\sum_{y\in F}\frac{\lambda_y}{y^s}
       \le\frac{\nu\,d_F M^{1-s}}{1-(19/20)^{s-1}}
                       \qquad(s>1).                                  \tag{6}
$$
This estimate on **all** sites of $F$ also controls the mean of any other nonnegative mark bounded above by the same weight. No lower comparison constant in (2) entered its proof.

## 3. The transfer identity

Let $g$ be bounded and uniformly approximable by functions modulo $3^r$ as $r\to\infty$, with Haar mean $\bar g$. Then
$$
  \boxed{\displaystyle
     \lim_{Y\to\infty}\sum_{y\le Y}
                \frac{F(y)(L-I)g(y)}y
       =\nu\,d_F\bar g-\sum_{\substack{x\in F\\x\ {\rm odd}}}
                                      \frac{g(x)}{x(3x+1)} .}        \tag{7}
$$
No rate of approximation is needed in this formula. To prove it, first observe that $F$ has density $d_F$ within each fixed progression modulo $2\cdot3^r$. For odd modulus this follows directly from [local progression comparison][P] on dyadic blocks whose lengths tend to infinity, applied to the future label. For clarity, on any interval of $2^{4H}$ consecutive positive integers, the conditional distribution of the endpoint at date $H$ in the fixed class differs from its unconditional distribution by $O_A(H^{-A})$ in total variation for large $H$. The label of the endpoint equals the starting label. This proves the density assertion by partitioning $[1,X]$ into blocks with $2^{4H}\asymp\sqrt X$ and a shorter remainder. With parity also specified, apply one genuine $T$ step to get a progression of odd modulus and use invariance. Consequently on each parity the function $F g$ has mean $d_F\bar g$, by uniform approximation.

For the $L$ term reindex by predecessors $x$ of $y$. On even $x$ the summand becomes $F(x)g(x)/x$ with cutoff $x\le2Y$. On odd $x$ it becomes
$$
          \frac{F(x)g(x)}x-\frac{F(x)g(x)}{x(3x+1)}
$$
with cutoff $x\le(2Y-1)/3$. Subtract the identity term. The difference of harmonic bands converges to
$\frac12 d_F\bar g(\ln2-\ln(3/2))$ by partial summation on each parity. The correction converges absolutely. This proves (7).

Taking $g=\Lambda$ shows that the right side of (7) lies in
$$
 \left[\nu d_F\left(p_*-\frac{20}{3M}\right),\
                         \nu d_F p_*\right],                     \tag{8}
$$
by (6) at $s=2$. This gives a positive coefficient for every nonempty such union $F$. Its density is positive by [Record cones (1),(3)][R], since a nonempty union contains a ternary unit $y\ge3$ and contains all of $A_y$. The regularizing factor $\Lambda$ is useful in (7). For $g=1$, the correction would instead require an unweighted estimate on all the odd sites of $F$.

## 4. Uniform removal of the unknown label

For $V_h(y)=\mathbf1_{T^hy>2}$ and $g=\Lambda_j$ the contribution on **any subinterval** of $[X,2X)$ has the uniform estimate
$$
       \left|\sum_y \frac{V_h(y)(L-I)g(y)}y\right|
                 \ll_A (1+\ln X)^{-A}
                     \qquad(h,j\ge0,\ A>0).                        \tag{9}
$$
It holds also with $V_h$ replaced by an invariant indicator $F$, and with $j=\infty$ denoting $\Lambda$.

Here are details of the uniformity. Put $H=\lfloor(\log_2 X)/10\rfloor$ for large $X$ and $U=2^{4H}$. If $h<H$, then $T^hy\ge y2^{-h}>2$ throughout, so the test is constant. Otherwise the test is a function of the terminal value after $H$ steps. For each fixed accuracy $A$ choose a sufficiently small fixed $\epsilon>0$ and replace $g$ by $\Lambda_{\min(j,\lfloor\epsilon H\rfloor)}$. This costs $O_A(H^{-A})$ on the whole band by uniform rapid approximation, also after applying $L-I$. The new transfer difference is uniformly bounded, periodic modulo $m=3^{1+\min(j,\lfloor\epsilon H\rfloor)}$, and of mean zero. Indeed $L$ preserves the trit Haar mean by the two changes of variable. Choose $\epsilon$ small enough for $m\le U^{c_A}$ with the exponent of [local progression comparison (1)][P], and $m\le\sqrt U$.

On each full block of $U$ consecutive integers apply the comparison in each residue class to $V_h$. Averaging with the signed periodic weight costs $O_A(H^{-A}+m/U)$ in the normalized block average, including class count errors. Using a constant reciprocal weight within the block costs in total $O(U/X)$ across the band, and the clipped ends cost the same. This proves (9).

With $A>2$, (9) makes the tails on the positive half-line uniformly negligible **in the ordinary order of summation**. On a fixed finite initial segment $V_h$ tends to the failure indicator as $h\to\infty$, since the set $\{1,2\}$ is absorbing, and $\Lambda_j\to\Lambda$. Thus $S(Y)$ has limit (7) with $F$ the set of all failures and $g=\Lambda$. Equations (3) and (8) yield (1). The same proof permits replacing $T^h y>2$ by any test depending on $T^h y$ when $h\ge H$ in (9). The case of shorter clocks in (9) used the specific absorbing-set test.

For a finite version using just the inverse trees, take $h\to\infty$, $Y=2^{h+1}$ and any $j=j(h)\to\infty$. Then the sum with no terminal restriction has limit
$$
      \nu p_*-\sum_{x\ge1\ {\rm odd}}\frac{\Lambda(x)}{x(3x+1)}
$$
by the same proof of (7) with $F=1$ and by (9). Subtract
$$
          \sum_{y:T^hy\in\{1,2\}} \frac{(L-I)\Lambda_j(y)}y
$$
to obtain the limit in (1). This is an exact comparison of two convergent quantities. Their equality is not established here.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[M]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/trits/MOVING.md
