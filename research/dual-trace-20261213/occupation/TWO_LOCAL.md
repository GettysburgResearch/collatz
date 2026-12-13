# Pointwise bounds for the two counts

**Proposed written theorem.** In the notation and hypotheses
of [TWO_STARTS](TWO_STARTS.md), for $n\ge200(1+|e|)$ and
all integer counts i,j one has
$$
 \boxed{\displaystyle
 |P_n(i,j)-p_n(i)p_n(j)|\ll_\alpha
  n^{-3/2}+\frac{|e|}{n^2}+\frac1{n(1+|e+j-i|)} .}                 \tag{1}
$$
In particular each atom is $O_\alpha(1/n)$, uniformly in the
translation b. There is a local limit with absolute error
$o(1/n)$ if $e=o(n)$ and $|e+j-i|\to\infty$. The final grade
difference, including e, matters.

One application is to two independent length-n words with
numerators $C,C'$ and counts $i,j$ respectively. Write $Q,Q'$
for the random counts. Then for any fixed signed odd rational
$\beta\notin3^{\mathbb Z}$, any z modulo $2^n$, and
$n\ge200(1+|i-j|)$,
$$
         2^n\Pr\{Q=i,Q'=j,\ C'-\beta C\equiv z\bmod2^n\}
                                                \ll_\beta 1/n .    \tag{2}
$$
Indeed on these counts the congruence is equivalent to
$Y=\beta3^{i-j}X-3^{-j}z$ on the start grid. This is (1)
with final grade difference zero, so only the upper bound
follows in this application. One can take $\beta=-1$ for sums.

The proof refines the localization in
[TWO_STARTS §§4–5](TWO_STARTS.md). It uses that result, including
its dependence on the Subspace Theorem.

## 1. A localized heat kernel

Write $T_0=100(1+|e|)$ as in TWO_STARTS. The symbols
$P_k,H_k,g_k,K,L$ have the meanings in §§1 and 4 there.
We work on the grid of the two counts and use the maximum norm
$|\cdot|$ for coordinate pairs. For a target $z\in\mathbb R^2$
at date n, let
$$
                z_k=z-(n-k)(1/2,1/2).
$$
Fix a nonnegative smooth function $\psi$ on the line supported
on $[-2,2]$, at least one on $[-1,1]$. For $W\ge1$ use the
product test $\Psi_W(x)=\psi(x_1/W)\psi(x_2/W)$. For an incoming
pair x at date $k<n$ the test at z after
$L*K^{*(n-1-k)}$ has absolute value bounded by
$$
   C\min\{W^{-2},W^2/r^2\}\,
               \exp(-c|x-z_k|^2/U^2),
       \qquad r=n-k,\quad U=\sqrt r+W .                             \tag{3}
$$
Here the test is $\Psi_W(\cdot-z)$. When $r\le W^2$ apply
both differences to the test and use its support and binomial
tails. When $r>W^2$ apply the differences to the independent
binomials instead. Indeed
$$
 p_{r-1}(a)-p_{r-1}(a-1)
        =2\frac{r-2a}{r}p_r(a)
        \ll r^{-1}\exp(-c(a-r/2)^2/r)
$$
in absolute value, by the elementary Gaussian upper bound
from the ratio of successive binomial probabilities. Summing
the product of these bounds over the support of the test
proves (3). The same estimate holds at $W=1$ for a point
test at an integer z by using these differences directly.

## 2. Induction on square masses

We prove that for a sufficiently large fixed W,
$$
     \sup_z P_n\{|x-z|\le W\}\le
                    \frac{M W^2}{n-T_0+1}\qquad(n\ge T_0),          \tag{4}
$$
where $W,M\ge1$ depend only on $\alpha$. The variable x in
this inequality denotes the argument of the count measure.
Suppose the result holds at all earlier dates from $T_0$ on,
and put $N=n-T_0$. Take $N\ge 4$, smaller cases being immediate
on increasing M. We will use (3) in the expansion
$$
   P_n=P_{T_0}*K^{*N}
               +\sum_{T_0\le k<n}H_k*L*K^{*(n-1-k)} .              \tag{5}
$$
The independent term tested by $\Psi_W(\cdot-z)$ costs
$O(W^2/N)$. The dates $k-T_0<N/2$ also cost $O_\alpha(W^2/N)$
by (3) and $\|H_k\|_1\le1$.

Choose a large integer $G_0$ and take $W\ge G_0$. Use the
near and far parts of $H_k$ from TWO_STARTS §5, split at
$|e+j-i|=G_0$. Group the recent dates $k-T_0\ge N/2$ by
$R/2<n-k\le R$ with dyadic $R\ge1$. Put
$U=\sqrt R+W$ for the whole group. The constants in (3)
can be fixed uniformly with this replacement. We claim
$$
 \begin{split}
  &\sum_{k\ {\rm in\ group}}\sum_x
      |H_k^{\rm near}(x)|\,\exp(-c|x-z_k|^2/U^2)
            \ll_\alpha \frac{M G_0\sqrt R\,U^2}{N},                \\
  &\sum_x |H_k^{\rm far}(x)|\,\exp(-c|x-z_k|^2/U^2)
            \ll_\alpha \frac{M G_0^{-2} W U}{N}
                         \qquad(k\text{ in the group}).             \tag{6}
 \end{split}
$$
Constants may depend on c, which can be any fixed positive
number.

For the first bound let $k_0$ be the earliest date of the
group and condition on the history there. Suppose the incoming
count pair w is at distance D from $z_{k_0}$. By the
conditional occupation bound (10) of TWO_STARTS the expected
weighted occupation of the near region is at most
$$
                     C_\alpha G_0\sqrt R\,e^{-c' D^2/U^2}.
$$
Indeed the weight has this exponential bound while the pair
stays at distance at least $D/2$ from its moving target.
The probability of ever getting closer is $O(e^{-c'D^2/R})$
by the maximal inequality for the two centered count
martingales. At the first such time apply the same conditional
occupation bound to the remaining dates. Integrating over w
costs $O(M U^2/N)$ for the exponential factor, by covering
successive annuli of radii $jU$ with W-squares and applying
the induction hypothesis. Here $k_0-T_0\ge N/2$ and $U\ge W$.
This proves the first line of (6).

For the second bound take a dyadic band
$G\le|e+j-i|<2G$ with $G=2^l G_0$, $l\ge0$, and use the
window in (9) of TWO_STARTS, with $A=6$. The argument there
gives the bound $C_\alpha G^{-6}$ on the conditional first
norm, with the starting level restricted to $|g|\le14G$.
If $W_G>N/4$ this estimate alone suffices for that band,
since then $N\ll G$. Otherwise condition at $k-W_G$, at an
incoming count pair w. Every possible ending pair x satisfies
$$
             \exp(-c|x-z_k|^2/U^2)
                  \le C\exp(-c'|w-z_{k-W_G}|^2/(U+G)^2)
$$
by bounded speed. Crucially this bound is applied to the
**output** of the conditional signed-measure estimate, so
there is no loss of cancellation within the window.

At the starting date we have $k-W_G-T_0\ge N/4$. Apply the
induction hypothesis and cover the strip $|e+j-i|\le14G$ in
each successive annulus of width $U+G$ by W-squares. The
number needed in the ball of radius $j'(U+G)$ is
$O((1+G/W)(1+j'(U+G)/W))$ for $j'\ge1$, by using the first
coordinate and the coordinate difference as axes. The
probability weighted by the last exponential, restricted to
the strip, is therefore at most
$$
                     C M (G+W)(U+G)/N .
$$
This bound also holds trivially when $W_G>N/4$. Multiply by
$C_\alpha G^{-6}$ and sum over G, using $W,U\ge1$, to obtain
the second line of (6).

Combining (3) and (6) uses just the two dyadic sums
$$
 \begin{split}
  \sum_R\min(W^{-2},W^2/R^2)\sqrt R\,(\sqrt R+W)^2&\ll W,\\
  \sum_R\min(W^{-2},W^2/R^2)R W(\sqrt R+W)&\ll W^2.
 \end{split}
$$
Split each at $R=W^2$. The resulting estimate for the square
in (4) is at most
$$
          \frac{W^2}{N+1}
          \left(C_\alpha+C'_\alpha M(G_0/W+G_0^{-2})\right).
$$
Choose $G_0$ large, then W large, making the coefficient of M
in parentheses at most $1/2$. Choosing M sufficiently large
closes the induction, uniformly in b and e.

## 3. Off the final diagonal

Fix the constants in (4). For a point target $z=(i,j)$ put
$D=|e+j-i|$. Assume $n\ge2 T_0$. Use (5) with the point
version of (3). The difference between
$P_{T_0}*K^{*N}$ and $K^{*n}$ at z is $O(T_0/n^2)$ by
expanding the first $T_0$ steps and using the point bound
in (3). On $k-T_0<N/2$ the terms cost $O_\alpha(n^{-3/2})$
in total, since [TWO_STARTS §5](TWO_STARTS.md) gives
$\|H_k\|_1\ll_\alpha (k-T_0+1)^{-1/2}$ there.

For recent dates use the same groups and (6), with the
fixed W used to prove (4). The point kernel has factor
$O(R^{-2})$ and Gaussian decay at scale $\sqrt R$. The
unrestricted cost of each group is therefore
$O_\alpha(1/(n\sqrt R))$. This finishes the proof if
$D\le 8G_0$. Otherwise, at $|e+x_2-x_1|<D/2$ the Gaussian
contributes a further factor $\exp(-c' D^2/R)$, by reserving
half its exponent and using the unchanged gap of $z_k$.
Summing the resulting dyadic series costs $O_\alpha(1/(nD))$.
On the remaining region only bands $G\ge D/4$ occur in the
proof of the second line of (6). Summing there starting at
$D/4$ gives $O_\alpha(D^{-2})$ in place of the fixed
$G_0^{-2}$. The total is $O_\alpha(1/(n D^2))$. This proves (1).

These estimates do not identify the leading coefficient when
the final grade difference stays bounded. That problem concerns
the same small-gap region in which conditional parity agreement
can retain arithmetic information.
