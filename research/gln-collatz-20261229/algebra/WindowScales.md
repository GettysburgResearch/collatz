# How many scales can exceed the low-period length budget?

**Explore · PROPOSED, SOURCE-QUALIFIED.** This is a quantitative
version of [Windows](Windows.md). We use [Evertse and Ferretti,
Theorem 1.2, (1.7) and Lemma 15.3][ef] as in [PR 265,
Scales][scales]. The choice of coordinates is important.
The successive differences used at the real place in Windows
are now the coordinates at every place. The gain at two can
still be retained with just one sum form.

## 1. A bound on the number of exceptional length ranges

Use the definitions in [Windows §1](Windows.md). Fix $0<\eta<1$
and an integer $k\ge1$. At most
$$
                           \exp(O_\eta(k))                      \tag{1}
$$
dyadic values $N=2^l$, $l\ge0$, have **any** of the following
witnesses. Take a positive path of B shortcuts with
$N/2<B\le N$, all states distinct, and $1\le m\le k$ disjoint
ordered windows of departures with periods $p_j$. Require
$$
 \begin{split}
   \sum_j p_j &\le H=\eta N/(10^5 k),\\
   W&>\log_2 x_{a_1}+\sum_{j=2}^m R(b_{j-1},a_j)+\eta N .
 \end{split}                                                    \tag{2}
$$
The initial state, windows and their patterns are all free.
The count (1) does not locate the exceptional ranges.
The allowance in (2) uses the upper endpoint N, so the
same count with B in its place follows by applying (1)
with $\eta/2$ and a factor two reduction in the first budget.

A consequence for any fixed escaping start is as follows. For
each $0<\alpha<1$, covering all but at most $n^\alpha$ of the
first n departures by disjoint windows of periods at most
$n^\alpha$ requires at least
$$
                         c_\alpha\log n\log\log n               \tag{3}
$$
windows for all sufficiently large n. Thus the periodic
patterns can be arbitrarily chosen and grow as a fixed
sublinear power of the entire observation length. Uncovered
dates are allowed between windows. The result does not
cover arbitrary edits inside a window at no charge.

## 2. Preparing the coordinates

Ignore $N<(10^6 k/\eta)^2$, which costs $O_\eta(1+\log k)$
dyadic values. Thus $H\ge1$ and
$\log_2(N+2)\le\eta N/(1000k)$. Remove all windows of length
at most $\eta N/(64k)$. The removed total length is at most
$\eta N/64$. The charge after removal is at most the old
charge plus $(\gamma-1)\eta N/64+\log_2(N+1)$ by the estimates
in Windows §2. Indeed use subadditivity and the length bound
for R on each removed interval. For a group removed at the
start, apply the estimate for $x_v$ there just once across
the whole group. At least one window remains and the excess
in (2) is still at least $3\eta N/4$.

Use $Z_j$ and the periodic extensions from Windows §2.
Whenever
$$
                     v_2(Z_j)\ge a_{j+1}+\lceil8H\rceil ,
$$
merge these two windows by the proof of (4) there. Indeed
the two templates agree modulo $2^{\lceil8H\rceil}$ inside
the second window and the numerator of their difference
after clearing denominators is at most $2\cdot3^{2H}$ in
absolute value. The period of the first window still works
on the union and intervening gap. This merge keeps every
bound above and lowers the window count. Continue until
there is no such pair.

Reindex the resulting windows $1,\ldots,m$. Their $Z_j$
have strictly increasing valuations at two since each
window has length greater than $\lceil8H\rceil$. None is zero,
by distinctness and the bound on periods. Use the new vector
$$
               Y_1=Z_1,\qquad Y_j=Z_j-Z_{j-1}\quad(j>1).
$$
Every nonempty subsum of Y is a nontrivial combination
of the Z with coefficients in $\{-1,0,1\}$. Hence none
vanishes, by the unique nonzero term of least valuation at two.

At infinity and three use the coordinate forms on Y. At two
replace the first by the sum of all coordinates, which equals
$Z_m$. All three lists are independent. Upper bounds for
the base-two logarithms of the absolute values of these forms
are the following entries, plus a common allowance
$E=\log_2(N+2)+\gamma H$ per row and place.
$$
 \begin{array}{c|ccc}
         &\infty &2 &3\\ \hline
 1& \log_2 x_{a_1}-h_{a_1}&-b_m&\gamma Q_{a_1}\\
 j>1& -\min_{b_{j-1}\le i\le a_j}h_i &-b_{j-1}&\gamma Q_{a_j}
 \end{array}                                                     \tag{4}
$$
For the bounds at infinity use Windows §3. At two the
valuation of $Y_j$ for $j>1$ equals $v_2(Z_{j-1})$.
At three use $Q_{a_{j-1}}\le Q_{a_j}$ and the ultrametric
inequality. Away from the three places the sum of the
logs of the local maximum norms is at most $\gamma H$.
Indeed for each window use a **common** denominator
$|2^{p_j}-3^{q_j}|\le3^{p_j}$ of all its cyclic rational
states, where $q_j$ is the number of ones per period.
The product of these denominators clears all non-three
denominators of Y.

The entries in (4), before the common allowance, sum to at
most $-3\eta N/4$ as in Windows §3. For $m=1$ these bounds
already contradict the product formula. We may take $m\ge2$.

## 3. Rounding and the interval count

Divide (4) by N and round every entry upwards to a multiple
of $\eta/(32m)$. Denote the results by $r_{jv}$. Then
$$
         |r_{jv}|\le3,\qquad \sum_{j,v}r_{jv}\le-\eta/2.
$$
The number of possible arrays at this m is $\exp(O_\eta(m))$.
Indeed the last two columns after the first row are monotone.
For the first column after the first row, choose one minimizing
date in each gap. They are ordered and the total variation
of h through all dates is at most N. Thus after rounding
and scaling by the mesh the successive integer entries have
sum of absolute differences $O_\eta(m)$. Recording their
first value, absolute differences and signs costs
$\exp(O_\eta(m))$ possibilities by the composition bound.
This argument works for the other two columns as well,
with at most polynomially many choices for row one.

For each array put $K=32$, $Q=2^{KN}$ and
$$
       \bar r_v=\frac1m\sum_j r_{jv},\qquad
       c_{jv}=(r_{jv}-\bar r_v)/K,\qquad
       \delta=\eta/(4Km).
$$
Outside these three places set the c values to zero and
use coordinate forms. The local c sums vanish, and
$\sum_v\max_j c_{jv}\le18/K<1$. These are the allowed
forms and weights of [Evertse–Ferretti (1.5)–(1.6)][ef].
For their twisted height with rational coordinates the
local maximum at v is taken after multiplying the absolute
value of form j by $Q^{-c_{jv}}$. Hence
$$
       \log_2 H_Q(Y)
             \le N\sum_v\bar r_v+3E+\gamma H
             \le-\frac{\eta N}{4m}.
$$
The last inequality uses $m\le k$ and the bounds in §2.
Thus $H_Q(Y)\le Q^{-\delta}$. The special proper subspace
in [Theorem 1.2][ef] is defined by vanishing nonempty
subsums, by their (1.7) and Lemma 15.3. Our Y avoids it.
Therefore $Q\le m^{1/\delta}$ or Q belongs to one of
$\exp(O_\eta(m))$ intervals $[Q_0,Q_0^\omega)$ with
$\omega=\delta^{-1}\log(6m)$. The small range and each
interval contain $O_\eta(1+\log m)$ dyadic N since
$\log_2 Q=KN$. Sum over the arrays and $m\le k$. This
proves (1).

## 4. Consequence for coverings

Take $\eta=.04$, $\beta=(1+\alpha)/2$ and consider the
disjoint blocks of departures $[N,2N)$ with N dyadic,
$n^\beta\le N\le n/2$. There are $\gg_\alpha\log n$ such
blocks. Apply (1) with $k=\lfloor c\log\log n\rfloor$
for a sufficiently small absolute c. At most
$O(\sqrt{\log n})$ of these N are exceptional.

For an escaping start $x_0$ we have
$\log_2(x_N+1)\le (\gamma-1)N+O_{x_0}(1)$. In a
nonexceptional block the first inequality of (2) holds
for any collection of at most k window fragments of the
proposed cover since $kn^\alpha\le\eta N/(10^5 k)$
eventually. Shortening a periodic word preserves its
period, or one can use its length when shorter. Using
the calculation of Windows (2), the covered length by
these fragments is at most
$$
       \frac{2(\gamma-1)+\eta}{\gamma}N+O_{x_0}(1)<0.8N
$$
eventually. Thus the cover, which misses at most
$n^\alpha=o(N)$ dates, must have more than k fragments
in each of these blocks. Cutting at the block boundaries
creates $O(\log n)$ extra fragments in all. This proves
(3).

[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
[scales]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/grid/Scales.md
