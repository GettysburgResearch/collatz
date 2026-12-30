# Simultaneous covariance for all components

**Explore · PROPOSED · source-qualified.** We extend the
nominal formula in [Flat](Flat.md) to bounded complex
invariant marks, with uniformity over the entire unit
ball. The matrix indexed by all ordinary components
has a trace-norm limit. The fixed-shift inputs are the
same as in [Spectrum](Spectrum.md), including the
three-class bound of [PR 251, Local law §2][local].
We need no quantitative rate in the natural density
theorem and no estimates on shrinking angular intervals.

## 1. Result

Two positive integers are in the same component if their
forward paths under $T(2u)=u,T(2u+1)=3u+2$ intersect,
possibly at different dates. Write $\mathcal C$ for this
countable set of components and $w_i$ for the ordinary
natural density of component i. We use $\sum_iw_i=1$
as in [Local law §6][local], from its cited bounded-floor
input. In particular every bounded invariant mark
$F=(F_i)_{i\in\mathcal C}$ has natural mean
$p_F=\sum_iw_i F_i$. Set
$$
 \begin{split}
   \operatorname{Cov}(F,G)&=\sum_i w_i F_i\overline{G_i}
                                         -p_F\overline{p_G},\\
   C_0&=\frac{(\ln2)^2}{4\pi^2}\,
                      2\sqrt{(1-\gamma/2)/\pi},
                        \qquad \gamma=\log_2 3,\\
   L_{M,I}(F,G)&=\frac1{\sqrt M}
         \sum_{\substack{1\le|n|<2^M\\n\gamma\bmod1\in I}}
              n^2\widehat P_F(n)\overline{\widehat P_G(n)} .
 \end{split}
$$
Here $P_F$ is the nominal one-trit profile in
[Nominal](Nominal.md). Then
$$
 \boxed{\quad
    \sup_{I,F,G}
       \left|L_{M,I}(F,G)-C_0|I|\operatorname{Cov}(F,G)\right|
                        \longrightarrow0 ,\quad}                 \tag{L1}
$$
where I runs over all circular arcs, with any endpoint
conventions, and F,G over all invariant complex marks
of supremum norm at most one. The error is absolute.

Let $E_i$ indicate component i, and put
$Q_{M,I}=(L_{M,I}(E_i,E_j))_{i,j\in\mathcal C}$.
With $\|\cdot\|_1$ the trace norm on $\ell^2(\mathcal C)$,
$$
  \boxed{\quad\sup_I\left\|
        Q_{M,I}-C_0|I|(\operatorname{diag}(w)-ww^*)
                  \right\|_1\longrightarrow0.\quad}              \tag{L2}
$$
In particular the trace over every component at once
differs by $o(1)$ from $C_0|I|(1-\sum_iw_i^2)$.
Since $w_i>0$ for every component by the positivity input
of Spectrum §1, proving a vanishing full-circle trace along
one subsequence would prove ordinary Collatz. We have
no such estimate.

## 2. Two classes at every fixed chart comparison

For a **fixed** bounded complex F let
$V=\operatorname{Cov}(F,F)$. We first prove the same
formula as (F6) and the angular weak limit of (N1)
with this V.

For two charts as in (S2), replace the probability of
disagreement by the mean of $|F_i-F_j|^2$, using i and j
here to denote the components seen at the two charts.
The same limit $2KVH$ holds. Indeed for a real simple
mark expand the square in indicators of a finite
partition, using the Boolean result on individual parts
and unions of two parts for the cross terms. Add the
formulas for real and imaginary parts. Finally approximate
uniformly by simple marks. The error in the squared
difference is $O(\epsilon)$ if the approximation costs
$\epsilon$, and vanishes when the two charts have fused.
Thus on the scaled mean the cost is $O(\epsilon)$ for
the fixed charts by (3) and its nonfusion proof in
Local law §2.

With a truncated finite set of offsets, compare any
two fixed residuals $R'$ of Nominal on a pair of
physical octaves as in (S7). For large arguments each
is a real linear combination of complex labels with
coefficients summing to zero. On a common binary chart
the probability that **three or more distinct** component
labels occur in the entire list is $o(l^{-1/2})$ at
octave l. Indeed on any fixed triple this requires three
unfused classes at date $\lfloor l/2\rfloor$, which has
that bound by Local law §2 and its cited triple estimate.
The common fixed prefixes, scaled interval, continuous
weight and finite fractional partition are dealt with
just as in Nominal §4. Take a finite union.

On the complementary event, if the two possible values
are $z_0,z_1\in\mathbb C$, each combination is a **real**
multiple of $z_1-z_0$. Thus the product of the first
with the complex conjugate of the second is real.
The exceptional event has negligible scaled integral.
Removing the truncation costs arbitrarily little by
(N5)–(N6) with the nonfusion bound on absolute label
differences. Consequently the limiting correlations
are real, including at nonzero rotation lags. Their real
parts are given by the squared-difference formula above
through the usual zero-sum identity.

This verifies (S7) for the nominal signal with conjugation
in the second factor and the very same universal array
as in Nominal §4. The localization estimates used in
passing to (N1) hold for bounded complex labels, either
directly by absolute values or by decomposing a real
mark of norm at most one as an integral of signed
threshold indicators. For that decomposition (W1) and
(N7) are uniform in the indicator because their proofs
use only counted mergers, boundedness and the common
invariance cutoff. The sample formula (N9) uses
[PR 239, Rigid (3)][rig], already stated for complex
invariant marks. This proves (N1) with V as above.
Use $\mathcal D=du/2$ from Flat and the conversion (N2)
to obtain
$$
     L_{M,I}(F,F)\longrightarrow C_0|I|V .                       \tag{L3}
$$
By positivity and bracketing arbitrary endpoints between
points on a fixed fine partition, the convergence is
uniform in I for each fixed F.

## 3. A tail estimate for varying labels

Enumerate the components in any fixed order. If there
are only finitely many, the tail arguments below are
empty. Define the finite-vector operator
$$
       T_M F=(M^{-1/4} n\widehat P_F(n))_{1\le|n|<2^M}.
$$
At **fixed M**, the operator norm on $\ell^\infty$ of
its restriction to coordinates $i>J$ tends to zero as
J increases. Here is the needed continuity detail.
Every nonzero coefficient of $P_F$ is a pointwise
limit in F of linear functionals with absolutely
summable component weights. Indeed use Rigid (3)
cutting off the transform of A at finite endpoints.
The p and b functionals have summable weights by the
probability inputs. On a compact t interval the sum
in A is absolutely bounded uniformly in t for
$\|F\|_\infty\le1$ by the inverse-square bound on f.
The limit as the interval expands exists for every
bounded complex mark by that formula.

A sequence of summable weights converging on every
bounded test is Cauchy in sum norm. Otherwise choose
differences between increasingly late pairs of terms
with sum norms above some $\epsilon>0$. Each fixed
coordinate tends to zero in these differences. Inductively
choose a subsequence of differences and successive
disjoint finite intervals of coordinates so that each
chosen difference has sum norm outside its interval
below $\epsilon/4$. This is possible by first skipping
late enough to make the previous coordinates negligible
and then cutting off a summable tail. On each interval
choose a single bounded test matching the phases to
make every product real nonnegative. The combined
test has absolute pairing at least $\epsilon/2$ with
each chosen difference, a contradiction. Thus the
limit weights for each coefficient are summable,
proving the fixed-M assertion.

In fact we have
$$
  \lim_{J\to\infty}\limsup_{M\to\infty}
     \sup_{\substack{\|F\|_\infty\le1\\ F_i=0\ (i\le J)}}
        \|T_M F\|_2=0 .                                         \tag{L4}
$$
Suppose the left side exceeds $\epsilon>0$. Choose
$J_0$ with $C_0\sum_{i>J_0}w_i<\epsilon^2/16$.
Starting there, choose increasing $M_k$ and cutoffs
$J_k>J_{k-1}$ so that a mark $F^{(k)}$ on indices
$(J_{k-1},J_k]$ of norm at most one satisfies
$\|T_{M_k}F^{(k)}\|_2>3\epsilon/4$, and so that all
later coordinates together have operator norm at most
$\epsilon/8$ for $T_{M_k}$. Indeed select $M_k$ using
the supposed failure of (L4) and then truncate by the
fixed-M assertion. Choose the signs in
$F=\sum_k\pm F^{(k)}$ successively to ensure the first
k terms together have image under $T_{M_k}$ of norm
at least $3\epsilon/4$. This is possible by the
parallelogram identity. Later terms cannot bring this
below $\epsilon/2$. But (L3) on the full circle for F
bounds the limit of the squared norm by
$C_0\sum_{i>J_0}w_i$. This contradiction proves (L4).

The same tail estimate holds after restricting the
frequencies to any arc. On each fixed finite head of
coordinates, (L3) and complex polarization give (L1)
uniformly by expanding in the finitely many basis
pairs. The limiting covariance has small tails by
$\sum_i w_i=1$. Apply Cauchy–Schwarz and (L4) to remove
the finite restriction, proving (L1).

## 4. Trace norm

The summable weights proved in §3 put $Q_{M,I}$ in
trace class at each M. It is positive. On any finite
set of coordinates beyond J, insert independent
equiprobable signs as F there and zero elsewhere.
The expected value of $L_{M,I}(F,F)$ is the sum of
the corresponding diagonal entries. By (L4), increasing
the finite set to the entire tail shows that the tail
traces vanish uniformly in I in the successive limits
of (L4). The full traces are therefore bounded for
large M. For a positive matrix written $UU^*$, the
trace norm of its block between head and tail is at
most the product of the two Hilbert–Schmidt norms
of the row restrictions of U. This is the geometric
mean of the two diagonal block traces. These arguments
apply to the limit matrix as well, whose tail trace
is bounded by $C_0\sum_{i>J}w_i$. The finite head
converges in trace norm by (L1), proving (L2).

## 5. Different labels at different rotation dates

With the additional inputs of [Rotation arcs](RotationArcs.md)
one can vary the label with **each translation** in
[Gram (G3)](Gram.md). For fixed $0<b<1$, use
$$
   X_{M,F}^{b}(v)=\sum_{bM\le m_n<M}
                     n\widehat P_F(n)e(nv),
       \qquad m_n=\lfloor\log_2|n|\rfloor .
$$
Then for some $\tau>0$ and $R\le M^{1/2+\tau}$,
$$
   \frac1{\sqrt M}\int_0^1
          \left|\sum_{j=0}^{R-1}X_{M,F_j}^b(v+j\gamma)\right|^2dv
   =(1-\sqrt b)C_0\sum_{j=0}^{R-1}\operatorname{Cov}(F_j,F_j)
                                                  +o(1)           \tag{L5}
$$
uniformly over all complex invariant marks with
$\sum_j\|F_j\|_\infty^2\le1$.

For details, define for every integer k
$$
 Z_M(k)=\sup_{F,G}
   \left|
    \frac1{\sqrt M}\sum_{bM\le m_n<M}
        n^2\widehat P_F(n)\overline{\widehat P_G(n)}e(nk\gamma)
           -{\bf1}_{k=0}(1-\sqrt b)C_0\operatorname{Cov}(F,G)
   \right| ,
$$
using the individual unit balls. For each fixed k the
supremum tends to zero by (L1) at two cutoffs. Use step
approximation on the circle for $e(ku)$, with total
variation bounded by Cauchy–Schwarz and (L1).
We claim
$$
                 \sum_{|k|\le M^{1/2+\tau}} Z_M(k)\to0 .         \tag{L6}
$$

Here uniformity of the **summed suprema** matters. We
record the details of how to read (A9)–(A10).

* In (A9) use two marks F and G of norm at most one,
  conjugating the second signal, and take the supremum
  **inside** both sums there. All bounds remain valid.
  The distant physical offsets use the uniform band
  estimate (N7). At the near offsets use
  [Dilation](Dilation.md) §§2–4. The truncation and
  smoothing costs of (D9) use just boundedness and
  uniform merger or trit estimates. The lists of
  coefficients in (D8) are independent of the label.
  After subtracting a representative in each family,
  the absolute block integral is still bounded by
  (D12) times four, since each complex label difference
  has modulus at most two and vanishes on the same
  counted join as before. The right side of (D12)
  has **no dependence** on either mark. Thus (D11) and
  (D13) apply even when the choice of both marks
  depends on both shift indices and the octave.
* In the passage to (A10) the errors use only individual
  band bounds. The correction $C'(n)-c_n$ in Nominal §5
  has rapidly decreasing band norm uniformly on the
  unit ball. For instance apply uniform boundedness to
  the maps sending F to the vector of this correction
  on band m multiplied by $(1+m)^D$, at each fixed D.
  They are pointwise bounded by (N9) and its concluding
  estimate. They are continuous on $\ell^\infty$ by §3,
  with the same argument for the residual samples
  $C'(n)$ using finite cutoffs. Thus the same errors apply
  to the two marks at each k. Finally in the conversion
  from $c_n$ to $n\widehat P_F(n)$ the product for two
  marks has the identical scalar conversion factor
  as the diagonal. The omitted terms on this range
  have exponentially small total by (N2) with uniform
  constants, from (N7) and the uniform correction.

It follows that the positive dyadic ranges away from zero
in (L6), beginning at any sufficiently large K within the
allowed range, have sums on $[K,2K)$ bounded by
$O_b(K^{-\eta}+K/M)$ by (A10). Negative indices follow
by interchanging F and G. The same choice of $\tau$
as in Rotation arcs §4 permits summing these bounds and
then using fixed-k convergence, proving (L6).
Expand the integral in (L5). For each k the absolute
error is at most $Z_M(k)$ times
$\sum_{j}\|F_j\|_\infty\|F_{j+k}\|_\infty\le1$, where
absent terms are zero. This proves (L5).

The allowed choice of a different mark at every date
is still subject to full invariance in the **launch**
variable. In particular a mark selected by an arbitrary
parity prefix need not qualify.

[local]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[rig]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RIGID.md
