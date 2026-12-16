# A power-saving rank obstruction on a single ordinary trajectory

**Proposed written theorem, independent of the analytic chains in
PRs 234, 236 and 238.** The only external Diophantine fact used is a
fixed finite irrationality measure for $\gamma=\log_2 3$, available
from Baker and Wüstholz on linear forms in logarithms. An elementary
alternative with exponent 53 for the distance to an integer is in
[PR 241, LOG][L]. We need no value of the exponent and no recent
conjectural input. The construction uses the exceptional-prediction
argument of [Rigidity](RIGIDITY.md) but proves the relevant estimates
directly here. The quantitative rotation proof is related to
[PR 242, Individual §3][I].

Let $a,b,C>0$ and integer $r\ge1$ be fixed. Use distinct ordinary
positive odd states $x_0,\ldots,x_{N-1}$ satisfying
$$
 2^{a_t}x_{t+1}=3x_t+1,\qquad
 X\to\infty,\quad N\ge X^a,\qquad
               \sum_{t<N}1/x_t\le N/X.                            \tag{1}
$$
Take **any** set H of distinct lags in $[0,N)$ with $|H|\ge X^b$.
Use the table $A_{h,t}=x_{t+h}$ for $h\in H$, $0\le t<N$.
Use circular indexing on a primitive cycle. On a segment, entries
beyond the end are missing. A cell is selected if defined and
$x_{t+h}\le CX$.

**Theorem.** There is $\sigma=\sigma(a,b,C,r)>0$ such that for
all sufficiently large X and every real table L of rank at most r,
$$
 \boxed{\qquad
 \#\{(h,t)\text{ selected}:|A_{h,t}-L_{h,t}|\le X^\sigma\}
              \le X^{-\sigma}|H|N .
 \qquad}                                                         \tag{2}
$$

In particular any bounded number of separated real products
$f_j(h)g_j(t)$ fails on nearly every entry of a bounded-spread
primitive cycle even with a growing absolute tolerance. Indeed for
the harmonic mean X of a cycle the finite-type estimate
$\|n\gamma\|\gg n^{-D}$ and the identity
$\sum_t a_t-N\gamma=\sum_t\log_2(1+1/(3x_t))\ll N/X$ give
$N\gg X^{1/(D+1)}$. Take H all rows in this application. There is
no bound on the spreads of the unselected visits in (2).

## 1. A mechanical estimate

Fix $0<\alpha<1/100$. Let $T=\lfloor X^\alpha\rfloor$,
$v_t=\{t\gamma\}$, $e(y)=\exp(2\pi i y)$. There is a
$0<\nu<\alpha/10$ such that uniformly in any interval I in $[0,1)$,
any nondecreasing function $0\le w\le1$, and any real A with
$X^{\alpha/8}\le |A|\le X^2$,
$$
      \left|T^{-1}\sum_{t<T}\mathbf1_I(v_t)w(v_t)e(A2^{v_t})\right|
                            \ll X^{-\nu}.                         \tag{3}
$$
The discrepancy of $v_t$ on intervals is also $O(X^{-\nu})$.

To prove it take $D\ge1$ with $\|n\gamma\|\gg n^{-D}$.
The geometric sum bound and Erdős–Turán through
$T^{1/(2D+2)}$ give discrepancy $O(X^{-c})$, say
$c=\alpha/(4D+4)$. It suffices to prove (3) with $w=1$ by layer
integration. Put $d=c/4$ and fix $0<\xi<d/(8D+8)$.
For $X^{d/2}\le|A|\le X^d$ comparison with the integral costs
$O((1+|A|)X^{-c})$ by bounded variation. The integral costs
$O(1/|A|)$ by the first derivative test.

For $|A|>X^d$ choose $1\le q\le X^\xi$ by Dirichlet with
$q\gamma\equiv\zeta$ modulo one, $X^{-2D\xi}\le |\zeta|\le2 X^{-\xi}$.
Average the sum over shifts $jq$ with
$0\le j<J_0=\lfloor X^{\xi/4}\rfloor$. The ends cost
$O(J_0 q/T)$ and crossings of the fixed interval endpoints or the
unit cut cost $O(J_0|\zeta|+X^{-c})$ by discrepancy. Thus we can
replace the exponential on the original interval by the average
of $e(A2^{v_t}2^{j\zeta})$. Cauchy–Schwarz bounds the square
of the absolute normalized sum by a constant times the errors,
$1/J_0$, and the largest analogous absolute sum with parameter
$$
              A'=A(2^{j\zeta}-2^{l\zeta}),\qquad j\ne l.
$$
For large X the ratio $|A'/A|$ is between $X^{-3D\xi}$ and
$X^{-\xi/2}$. After a bounded number of steps we reach the
integral range without passing below it. All discarded terms save
fixed powers, proving (3) for some $\nu>0$ made smaller if necessary.

## 2. Predicting many target rows is impossible

Fix $d_0=r$ source lags $h_1,\ldots,h_{d_0}$ and put
$$
 \alpha=\frac{\min(a,b,1)}{200(d_0+1)},\qquad
 0<\mu<\min(\nu,\alpha)/1000,\qquad \delta=\mu/10000,
$$
where $\nu$ comes from §1 at this $\alpha$. We show that fewer
than $X^{b/2}$ distinct target lags h admit coefficients
$|c_{h,j}|\le1$ such that
$$
           \left|x_{t+h}-\sum_j c_{h,j}x_{t+h_j}\right|\le X^\delta
                                                                    \tag{4}
$$
on $N X^{-\delta}$ or more dates with all involved cells selected.

Suppose there are at least this many targets. Put
$k=\lfloor\mu\log_2 X\rfloor$, $M=2^k$, $B=X^\delta$.
All but $O(k+k2^{-k/50}N)$ selected target dates have their
terminal integer modulo M in a fixed set $R_k$ of size $\le M^{.98}$.
Indeed discard the last k dates and any date with any one of the
next k odd states (or itself) below $X2^{-k/50}$. This costs the
displayed bound by (1). In k shortcut steps $z\mapsto(3^e z+e)/2$
where $e=z\bmod2$, a surviving selected launch reaches a value
at least $X2^{-k/50}$, since the next odd integer is one of those
observed. If q of these departures are odd, the result is at most
$3^q2^{-k}CX+(3/2)^k$ by direct expansion. Thus $q>3k/5$
since $(3/5)\log_2 3<.96$ and $(3/2)^k=o(X2^{-k/50})$.
Each word fixes the launch modulo M by oddness of 3. The binomial
tail has size $\le 2^{k H_2(3/5)}<M^{.98}$ using binary entropy
in bits. The same discard works for every target, since t maps
injectively to the terminal date for a given h.

Also discard hits with a source below $X^{1-2\delta}$, at cost
$O_{d_0}(N X^{-2\delta})$ per target. There remain at least
$N X^{-\delta}/2$ hits for each target. Pigeonhole the source
grades $g_j=\lfloor\log_2(x_{t+h_j}/X)\rfloor$. Since there are
$O((\log X)^{d_0})$ vectors, a common vector works for
$\gg X^{b/2}/(\log X)^{d_0}$ targets, each having at least
$N X^{-2\delta}$ hits with this vector. Put
$$
   u_{j,t}=\{\log_2(x_{t+h_j}/X)\},\qquad
   Y_{j,t}=X2^{u_{j,t}},\qquad
   v_{h,j}=c_{h,j}2^{g_j},\qquad P_h(t)=\sum_j v_{h,j}Y_{j,t}.
$$
Only the common source prefix is used on a segment, and all t
on a cycle. Each coefficient vector lies in a fixed box because
$2^{g_j}\le C$. Partition this box into $O(X^{4\alpha d_0})$
cubes of side $X^{-4\alpha}$. One cube contains
$J=\lfloor X^\alpha\rfloor$ distinct targets or more. Keep exactly
J in that cube. At the specified hits, $P_h$ approximates $x_{t+h}$
within B. At all other dates with available sources it is still a
defined predictor, without any accuracy claim.

## 3. A terminal residue forces a test

Use $R=X^{\alpha/4}$, $m=X^{\alpha/2}$.
Let $\phi$ be even, one on $[-2R,2R]$, zero outside $[-4R,4R]$
and linearly decreasing in the intermediate positive range.
Take $\psi$ similarly with cutoffs m and $2m$. Define
$$
        n_h=\sum_s\phi(P_h-P_s),\qquad g_h^*=\psi(n_h).
$$
The sums over h or s now run over the J targets. At any date,
a specified hit with $g_h^*<1$ has more than m neighbors s with
$|P_h-P_s|\le4R$. Each s can be a neighbor of at most
$1+8R+2B$ such hits by distinctness of actual terminal integers.
Thus the total lost per date is at most
$J(1+8R+2B)/m=o(JX^{-2\delta})$.

On the unit circle convolve the indicator of the arcs of radius
$(B+1)/M$ around $R_k/M$ with the normalized Fejér kernel of order
$M^2$, then multiply by two. This gives a nonnegative polynomial f
of degree $<M^2$, bounded by two, majorizing one on the arcs of
radius $B/M$. Indeed the kernel mass outside $[-1/M,1/M]$ modulo
one is $O(1/M)$ by the sine quotient. Its constant Fourier mode
after convolution and doubling is
$\le4(B+1)M^{-.02}=o(X^{-2\delta})$.

Write $\mathbb E$ for the sum over the common source dates divided
by N, even when these dates form a prefix. We obtain
$$
     \sum_h\mathbb E\,[g_h^* f(P_h/M)]\ge J X^{-2\delta}/2.
$$
Since each coefficient of f is bounded by two, some
$1\le|l|<M^2$ satisfies
$$
   \left|\mathbb E\sum_h g_h^* e(lP_h/M)\right|\gg J X^{-3\mu}.
                                                                    \tag{5}
$$

## 4. The cross terms follow one mechanical angle

By Cauchy–Schwarz the square in (5) is bounded above by
$$
             \sum_{h,s}\mathbb E\,[g_h^*g_s^* e(l(P_h-P_s)/M)] .
                                                                    \tag{6}
$$
Split the common prefix into full blocks of length
$T=\lfloor X^\alpha\rfloor$, losing at most T dates. The increment
error in every source angle is $\log_2(1+1/(3x_{t+h_j}))$.
Discard blocks where their joint sum exceeds $X^{2\alpha-1}$.
This loses $O(N X^{-\alpha})$ dates by (1).

On a retained block let $0\le u<T$ be the local time and let
$\theta_j$ be the initial angles. Replace each folded source by
$X2^{\{\theta_j+u\gamma\}}$. Except when $\{u\gamma\}$ is
within $X^{2\alpha-1}$ of one of the $d_0$ cuts, this costs
$O(X^{2\alpha})$ per source. The exceptional proportion is
$O(X^{-\nu})$ by §1. Crucially, on the other dates **every
difference** $P_h-P_s$ changes by just $O(X^{-2\alpha})$ since
the coefficient vectors are in one small cube. The exponential
in (6) then changes by $O(M X^{-2\alpha})$. The change in each
$g_h^*$ is $O(J X^{-2\alpha}/(mR))$ by the two Lipschitz constants.
Thus the total transition cost in (6) is $O(J^2 X^{-\nu})$.

On each of the at most $d_0+1$ angular pieces cut out by the
$\theta_j$, every mechanical prediction difference is $2^v D$
with $v=\{u\gamma\}$ and constant D depending on the pair and
piece. Its absolute value increases weakly with v. Hence both
weights $g_h^*,g_s^*$ are nondecreasing on that piece.

For terms where the absolute difference is at least R the piece
can be trimmed to an interval, and the phase parameter $A=lD/M$
has $|A|\ge R/(2M)\ge X^{\alpha/8}$ and $|A|\le X^2$.
By (3) their total normalized contribution is $O(J^2 X^{-\nu})$.
For the other terms count pairs at each date. Each h with
$g_h^*>0$ has fewer than $2m$ neighbors at distance below R.
These terms cost at most $2mJ$ in total. Thus
$$
                J^2 X^{-6\mu}\ll J^2X^{-\nu}+mJ,
$$
a contradiction by the chosen constants. This proves §2.

## 5. From prediction to rank

Take $\sigma=\delta/(10(r+1))$. If (2) fails, choose $r+1$
rows independently uniformly from H. The expected number of columns
with all chosen cells selected and fitted is at least
$N X^{-\sigma(r+1)}$ by convexity applied to the good fraction in
each column. Repeated rows cost $O_r(N/|H|)$, which is negligible.
A proportion $\gg X^{-\sigma(r+1)}$ of ordered tuples therefore
have distinct rows and at least $NX^{-\sigma(r+1)}/4$ joint hits.

In each such tuple choose one nonzero dependence of the corresponding
rows of L. Solve for a row with coefficient of largest absolute value,
so every coefficient in the resulting prediction is bounded by one.
On the joint hits this predicts the true target row within
$(r+1)X^\sigma\le X^\delta$. By §2 at most $O_r(|H|^r X^{b/2})$
tuples are possible, a proportion $O_r(X^{-b/2})$, which is too
small. This proves (2).

**Open.** We have no comparable upper-rank construction forced by
the arithmetic orbit equations. The theorem tests polynomially many
lags at heights polynomial in the observed duration. A fast escape
need not supply this regime. The exponent in (2) depends on r, and
choosing r as a growing function of X is not justified by the proof.

[L]: https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md
[I]: https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/visits/INDIVIDUAL.md
