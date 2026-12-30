# The binary grids inside a short powers-of-two cycle

**Explore · PROPOSED · source-qualified.** This supplies the
arithmetic input to [PowerClock](PowerClock.md). We follow the
prospective interval method of [PR 230, Flow §2][flow], with
real separation there replaced by a 3-adic valuation estimate.
We use the classical rational finite-place Subspace Theorem
in the coordinate form explained in §3. No result of the GL
development is needed.

## 1. Conditional grids

Keep $d,Q,H,p_s,\delta,\alpha$ of [Powers](Powers.md). We
work either without conditioning, denoted by $m'=0$, or
conditional on *any* prescribed value of
$p_s\bmod3^{m'}$ in the units at $m'=\lfloor\alpha d\rfloor$.
Set $\beta=\lim m'/d$. Fix $0<t_*<2(1-\beta)$.
Put $n_u=\lfloor ud\rfloor$ and write $[x]_r$ for the
canonical representative modulo $3^r$, with powers of two
inverted as needed. For a time index n and grade g define
$$
        R(n,g)=3^{g-d}[2^{-n}p_s]_{d-g}\in(0,1)
                       \quad(0\le g<d).
$$
For the path starting at $p_s/Q$, if the grade at date n is
g, its **fractional part** equals $R(n,g)$. Indeed the
ordinary numerator at denominator $3^{d-g}$ is congruent
to $2^{-n}p_s$ there. This also holds with an integral
translation of the initial point.

**Grid claim.** There exists $\lambda>0$ depending only on
$\delta,t_*,\beta$ with the following property. Take any fixed
number of disjoint, strictly separated intervals
$[u_i,v_i]\subset[0,t_*]$ of positive lengths summing to
at most $\lambda$. Use $\ell_i=n_{v_i}-n_{u_i}$ and arbitrary
deterministic $g_i=n_{u_i}/2+O(\sqrt d)$, $0\le g_i<d$,
$0\le B_i=O(\sqrt d)$ integral. Put
$$
  R_i=R(n_{u_i},g_i).
$$
The joint law of
$$
       \big(R_i\bmod2^{\ell_i},\,
                        \lfloor3^{B_i}R_i\rfloor\big)_i           \tag{G1}
$$
approaches product uniform in total variation, uniformly in
the starting segment and the allowed conditioning. Fixed
interval endpoints may be perturbed by $o(1)$.

To verify the encoding, put $\theta_i=R(n_{v_i},g_i)$.
Then $\{2^{\ell_i}\theta_i\}=R_i$ and
$R_i\bmod2^{\ell_i}=-\lfloor 2^{\ell_i}\theta_i\rfloor$
modulo $2^{\ell_i}$. Thus the observations are precisely
equal cells of sizes $(2^{\ell_i}3^{B_i})^{-1}$ in the
$\theta_i$ variables. The second coordinate is needed because
$R(n_{u_i},g_i+e)=3^eR_i-\lfloor3^eR_i\rfloor$ for
$0\le e\le B_i$.

## 2. Incomplete character sums

Write $\mathrm e(x)=\exp(2\pi i x)$. For any fixed $\kappa>0$
there is a $c>0$ such that, for $m'+\kappa d\le q\le d$
and $3\nmid B$,
$$
              \left|\mathbb E_s\,\mathrm e(B p_s/3^q)\right|
                              \ll 3^{-cd}.                       \tag{G2}
$$
The estimate includes the indicated conditioning and is
uniform in B.

Choose an integer M with
$$
    m'\le M\le\delta d/3,\quad M\gg d,\quad
    q=jM+e,\quad j\ge1,\quad e\gg d,\quad M-e\gg d.
$$
All implicit constants may depend on $\delta,\kappa$.
Choose $M/d$ in a closed interval of positive length inside
$(\beta,\min(\delta/3,\beta+\kappa/2))$.
The possible positive integers j are bounded. Exclude tiny
intervals about all $(q/d)/i$ for the finitely many relevant
positive i, including $j+1$. Choosing their radii sufficiently
small leaves positive length uniformly and gives the desired
distance after rounding.

Further condition on $s\bmod\varphi(3^M)$. This refines
the given condition, since the powers of two generate all
units. In any such class the sample has length
$N\gg 3^{\delta d-M}$ and consists of
$$
                  P(1+3^M c_0)^u\bmod3^q,\qquad 0\le u<N,
$$
with $3\nmid Pc_0$. This follows from
$v_3(4^{3^{M-1}}-1)=M$ and reduction of the initial unit.
The argument of $\mathrm e$ is represented modulo one by
$$
          P B\, 3^{-q}\sum_{i=0}^j\binom ui (3^M c_0)^i.
$$
Its degree-j coefficient times $j!$ has reduced denominator
$L=3^e$. Here L grows exponentially and $L/N$ is
exponentially small since $e<M\le\delta d/3$.

For $j=1$ geometric summation suffices. Otherwise difference
$j-1$ times by independent shifts $0,\ldots,L-1$. Concretely
for any unit phase sequence on the integers, shifting the
length-N mean costs $O(L/N)$. Average the shifts, apply
Cauchy–Schwarz in u and expand. The square modulus is
bounded by the average absolute mean of differences at
lags $a-b$ for independent uniform shifts a,b, plus $O(L/N)$
after translating by b. Iterate by Jensen. After $j-1$
differences the phase is linear, and its slope is the
degree-j coefficient times $j!$ times the product of the
lags. Unless L divides that product the mean costs
$O(L/N)$. Divisibility has probability at most
$(j-1)3^{-\lceil e/(j-1)\rceil}$ since each lag is uniform
modulo L and at least one must have the required valuation.
Taking boundedly many square roots gives (G2), independently
of the further conditioning.

## 3. Preventing frequency cancellation

Put $\kappa=(1-\beta-t_*/2)/4>0$. Choose $\lambda$ sufficiently
small given $\kappa$ and the c of (G2). For each fixed family
of intervals choose $\xi>0$ small relative to their positive
gaps and with
$$
        \lambda\log_3 2+(\#\text{intervals})\xi
                                      <\min(\kappa,c)/4 .
$$
Set $M_i=\lfloor 2^{\ell_i}3^{\xi d}\rfloor$. For every
nonzero integer vector with $|b_i|\le M_i$ we claim
$$
        v_3\left(\sum_i b_i3^{g_i}2^{-n_{v_i}}\right)
                         <d-m'-\kappa d                           \tag{G3}
$$
for all sufficiently large d. The threshold may be ineffective.

Suppose otherwise along a sequence. Restrict to the fixed
nonzero support by subselection. With $N=\max_i n_{v_i}$ put
$Y_i=2^{N-n_{v_i}}3^{g_i}b_i$. A singleton support already
satisfies (G3) by the size bound. Otherwise use the rational
finite-place Subspace Theorem as in [Flow §2][flow], at
$\infty,2,3$, with all coordinate forms except at 3, where
one coordinate $Y_j$ is replaced by the sum of all coordinates.
A violation gives
$$
 \left|\sum_i Y_i\right|_3/|Y_j|_3
     \le 3^{-d+m'+\kappa d+g_j+v_3(b_j)}\le 3^{-2\kappa d},
$$
since $g_j\le t_*d/2+o(d)$. The full product of absolute
values is at most this bound times $\prod_i |b_i|$, an
exponentially small quantity. The maximum ordinary size of
a coordinate is at most exponential in d. Dividing out the
common divisor cannot increase this product, by the product
formula. The theorem places all such vectors in a finite
union of proper rational subspaces (including finitely many
lines if the primitive heights are bounded).

A fixed rational linear dependence is impossible infinitely
often. Indeed the 2-adic valuations lie in the intervals
$$
      [N-n_{v_i},\ N-n_{u_i}+\xi d\log_2 3].
$$
Choose $\xi$ so these have gaps tending to infinity.
After multiplying by the fixed nonzero coefficients, there
is a unique least valuation. This proves (G3).

## 4. Reading the cells

In the Fourier coefficient of the vector $\theta_i$ at this
frequency the argument modulo one is
$$
       3^{-d}p_s\sum_i b_i3^{g_i}2^{-n_{v_i}},
$$
using inverses modulo $3^d$. Thus (G3) lets us apply (G2).
After smoothing by independent normalized Fejér kernels of
orders $M_i$, the density differs from one uniformly by at
most $O(3^{-cd}\prod_i(2M_i+1))=o(1)$. The smoothing moves
coordinate i by more than $2^{-\ell_i}3^{-\xi d/2}$ with
probability $O(3^{-\xi d/2})$ by integrating the kernel bound
$O(1/(M_i\|x\|^2))$. By near-uniformity the smoothed point
is that close to a cell boundary with probability
$O(3^{B_i-\xi d/2})=o(1)$. Thus the original cell law also
approaches product uniform in total variation. This proves
the grid claim, including the case of an interval starting
at zero.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
