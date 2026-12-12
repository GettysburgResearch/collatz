# A uniform bound for sums of leading parts on very high paths

**Proposed written theorem.** Take $n$ consecutive positive odd
states, $2^{a_i}x_{i+1}=3x_i+1$, with $a_i\ge1$. Put
$y_i=x_i/2^{\lfloor\log_2 x_i\rfloor}\in[1,2)$, indexing from zero.
For every fixed integer $r\ge1$, $\epsilon>0$ and $D>0$ there
exists $C>0$ such that if $\min x_i\ge n^{C+3}$, then
$$
 \boxed{\quad \sup_{b\in\mathbb R}
 \#\left\{(i_1,\ldots,i_r)\in[0,n)^r:
  \left|\sum_{j=1}^r c_j y_{i_j}-b\right|\le n^{-C}\right\}
      \ll_{r,\epsilon,D} n^\epsilon .\quad}                         \tag{1}
$$
Indices are integers, ordered, with repetitions allowed.
The $c_j$ are **arbitrary** real weights in $[n^{-D},1]$,
fixed for the count. The states need not lie in a common octave.
The same bound holds with separate paths in the r slots. There
is also a shortcut-time version for leading ternary digits.
The mechanism is a count of rational points near definable
sets, applied to the *integer clocks* in the two bases.

In particular round each $y_i$ down on a grid of mesh $n^{-C}$
or finer. Every target sum of r rounded values has at most
$O(n^\epsilon)$ representations, after increasing C if necessary.
Every subset of M indices has at least $\gg M^r/n^\epsilon$
distinct r-fold sums. These statements only need $O(\log n)$
leading bits, independent of the heights beyond the displayed
floor. One can take any fixed r on an escape by going sufficiently
far out for each n.

## 1. Counting near an exponential relation

Let $\alpha=\log_2 3$, or $\alpha=\log_3 2$, and let $d=2$ or
$3$ correspondingly. All that matters here is a fixed $d>1$ and
$$
                 \|j\alpha\|\ge c |j|^{-B}
                   \quad (j\in\mathbb Z\setminus\{0\}) .           \tag{2}
$$
For these slopes this is the classical theorem on linear forms in
logarithms, for instance
[Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19).
No optimal exponent is used.

Fix $r,D,\epsilon$ as in (1), and a fixed $F\ge1$. There is
$C_0>0$ with the following property. For coefficients of absolute
value at most one and each $T\ge2$, there are $O(T^\epsilon)$
integer tuples $z=(p_i,q_i)_{1\le i\le r}$ with
$|p_i|,|q_i|\le T$, satisfying
$$
 \begin{gathered}
 \ell_0=0,\qquad \ell_i(z)=\alpha p_i-q_i,\qquad
                       |\ell_i(z)|\le F,\\
 \left|\sum_{i=0}^r a_i d^{\ell_i(z)}\right|\le T^{-C_0},\qquad
 \min_{\varnothing\ne I\subsetneq\{0,\ldots,r\}}
         \left|\sum_{i\in I}a_i d^{\ell_i(z)}\right|\ge T^{-D}.
 \end{gathered}                                                     \tag{3}
$$
The constants are uniform in all the coefficients. The last
condition allows the coefficients to be signed and is automatic
with slightly enlarged D for positive sums approximating a
single target when the terms are bounded below by $T^{-D}$.

Here is the external input. Use
[Habegger, *Diophantine Approximations on Definable Sets*,
Theorem 10](https://arxiv.org/pdf/1608.04547#page=24) with degree
one. In a fixed polynomially bounded o-minimal structure, let Z
be a closed definable family with bounded parameter projection.
The theorem gives $c_1\ge1$, $\theta>0$ depending only on Z
and $\epsilon$. For each parameter a, $T\ge1$ and
$\lambda\ge1/\theta$, points of $Z_a$ within
$c_1^{-1}T^{-\lambda}$ of rational points of height at most T
are covered by the $T^{-\theta\lambda}$ neighborhoods of
$O(T^\epsilon)$ pieces. Each piece belongs to a fiber with
parameter within $T^{-\theta\lambda}$ of a, and is connected
and open in the nonsingular locus of a real algebraic set.
We need the allowance for nearby parameters.

Take
$$
 Z=\{(b,z): |b_i|\le2,\ |\ell_i(z)|\le F,\
                       \sum_{i=0}^r b_i d^{\ell_i(z)}=0\}.
$$
This family is closed and definable in $\mathbb R_{\rm an}$,
since the exponential is used only on a compact interval.
The variables z are unscaled. In particular the family is
independent of T. One subtlety is that the small residual in (3)
could require a *different* exact parameter at each point. We
avoid this by using a single extra spatial coordinate t, taking
instead the family
$$
 \widetilde Z=\{(b,z,t): |b_i|\le2,\ |\ell_i(z)|\le F,\
                    \sum_{i=0}^r b_i d^{\ell_i(z)}=t\}.           \tag{4}
$$
Every solution of (3) gives a point $(z,t)$ of the **same**
fiber with parameter a, close to the integer point $(z,0)$.
If the height convention takes the maximum of the individual
heights, this integer point has height at most T. A fixed
polynomial increase in T could equally be paid by decreasing
the counting tolerance and increasing $C_0$.

Choose $\theta\lambda>\max(D,B,1)+3$ and $C_0>\lambda+1$.
For T sufficiently large, each covering piece meeting one of
the specified neighborhoods has a point $(z',t')$ at which
all proper nonempty subsums of the terms
$b_i d^{\ell_i(z')}$ are nonzero. Indeed the exponentials have
bounded derivatives in the prescribed range, and both the
point and the parameters move by $O(T^{-\theta\lambda})$.

**On such a piece every $\ell_i$ is constant.** To see this
group the indices including 0 by the equivalence that their
linear forms differ by a constant on the piece. The coordinate
t in (4) is an algebraic function and joins the group of 0 as a
coefficient. In a local algebraic coordinate chart on the smooth
locus all the linear forms are algebraic functions too. If two
forms differ nonconstantly on the piece they do so on every
open subchart by analytic continuation. Restrict to a line in
local parameters along which all the nonconstant differences
remain nonconstant. Such a line exists by avoiding the finitely
many zero sets of the relevant derivatives, and choosing a
direction off the corresponding hyperplanes. Local coordinates
can be taken from a coordinate projection with a nonsingular
minor, so the restrictions are algebraic germs in one variable.
The zero-dimensional case is immediate.

Exponentials of these germs with distinct exponents modulo
constants are linearly independent over algebraic germs. Indeed
divide a minimal relation by one term and differentiate. The
shorter relation forces, for any other term $f\exp(g)$,
$df/f=-dg$ with f a nonzero algebraic function and g nonconstant
algebraic. On the compact smooth complex curve of a common finite
function field, $df/f$ has only simple poles, whereas at a pole
of g the differential $dg$ has a pole of order at least two.
This is impossible. Thus each group in (4) must vanish separately.
Any group away from 0 would be a proper nonempty subsum vanishing
identically, which was excluded. Hence all indices belong to
the group of 0, proving constancy.

Two integer tuples covered by the same such piece now have
corresponding $\ell_i$ values within $O(T^{-\theta\lambda})$
of each other. For different pairs this contradicts (2), or
integer separation when the p coordinates coincide. This proves
(3) by counting pieces. Bounded T is covered by enlarging the
constant.

## 2. Applying the count on the actual clocks

Let $L_i=\lfloor\log_2 x_i\rfloor$, $A_i=\sum_{j<i}a_j$ and
$S=\min x_i$. The exact formula is
$$
 y_i=y_0\,2^{i\alpha-q_i}
                \prod_{j<i}(1+1/(3x_j)),\qquad q_i=A_i+L_i-L_0 .
$$
Thus $|i\alpha-q_i|\le 2$ for the stated floors even when the
$a_j$ are large. The product is $1+O(n/S)$ uniformly. In (1)
each slot supplies the integer pair $(i,q_i)$ and its own
initial multiplier $y_0$. The total replacement error is
$O_r(n/S)$. For a nonempty test $|b|\le 2r+1$. Scale all
coefficients including the target down by $4r+4$, take $T=5n$
and use (3) with $F=2$, $D$ increased by two and $C>C_0+2$.
Each positive term is at least a constant times $n^{-D}$.
A proper sum including the negative target differs from the
negative complementary sum by the small total error, so all
the required proper sums are large enough. The pairs determine
the original dates, proving (1).

For the shortcut clock let $x_i$ be the ordinary successive
states and $y_i=x_i/3^{\lfloor\log_3 x_i\rfloor}$. Now the
first exponent is $-i\log_3 2$, the integer adjustment adds
the number of odd departures and subtracts the change in the
ternary length. The correction product is taken only over odd
departures. The proof therefore uses $(p_i,q_i)$ with $p_i=-i$
and the same bounds after a fixed enlargement of constants.

## 3. Consequences

For the grid assertion use (1) on the interval of length
$r n^{-C}$ incurred by rounding, increasing C or covering by
a bounded number of tests. Summing the multiplicity bound over
$M^r$ tuples gives the asserted r-fold size. In particular the
number of collisions between two r-sums is
$O(n^\epsilon M^r)$, uniformly on every subset of M dates.

There is a useful Fourier version. For complex coefficients
$w_i$ and $V\ge n^C$ one has
$$
 \frac1{2V}\int_{-V}^{V}\left|\sum_i w_i
             \exp(2\pi\mathrm i v y_i)\right|^{2r}\,dv
           \ll n^\epsilon\left(\sum_i |w_i|^2\right)^r .           \tag{5}
$$
Indeed majorize the cutoff by twice the triangle function
on $[-2V,2V]$. Its normalized transform is bounded by a
constant times $(1+V|s|)^{-2}$. In the moment expansion, for
each first tuple the sum of these bounds over second tuples
is $O(n^\epsilon)$ by (1) on intervals of length $1/V$ and
the summable tail. Apply $2|ab|\le |a|^2+|b|^2$ to the two
tuple weights. One obtains (5) also with arithmetic averages
on integer frequencies $|v|\le V$ by the discrete triangle
kernel, using distance to the nearest integer. Only $O(r)$
integer translates can arise.

**Boundary.** This gives strong control averaged over test
frequencies on very high segments. It does not imply a bound
at a selected frequency such as the one reading a specified
binary position, nor does it force descent.

## Check in Lean

[FewSums.lean](FewSums.lean) checks the separation of the clock
pairs conditional on (2) and distance to a constant level, the
cardinality inequality for rounded images, and the weighted
kernel inequality in (5) conditional on the row sums.
Use Lean 4.36.0 with Mathlib on the search path and
`lean -DwarningAsError=true FewSums.lean`. The definable-set
theorem, independence of the exponentials, the clock comparison
and the integral identity are written or external arguments.
