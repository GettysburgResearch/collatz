# The missing weight at a sharp input boundary

**Proposed written theorem.** We use [TAO (1)](../harmonic/TAO.md)
and [CURRENT §§2–4](../harmonic/CURRENT.md). The external analytic
input there is Tao's Proposition 7.3. A label C denotes an escaping
component of the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$. There may be
no such labels. This result is about ordinary starts in every such
component. We make no growth assumption.

Write $q_j$ for the odd count before date j and put
$$
 \lambda_j(x)=3^{q_j(x)}2^{-j},\qquad
 H(x)=\lim_{j\to\infty}T^jx/\lambda_j(x),\qquad V(x)=x/H(x).
$$
Thus $H(T^jx)=\lambda_j(x)H(x)$ exactly,
$V(x)=\prod_{v\text{ odd on the path}}3v/(3v+1)$ and
$c_0\le V(x)\le1$ with absolute $c_0>0$ by the reciprocal estimate
for simple paths in CURRENT §4. We have $V(2x)=V(x)$ and
$V((2x-1)/3)=(1-1/(2x))V(x)$ for $x\equiv2\bmod3$.
Such corrections have been studied at fixed and moving grades,
for example in [PR 231, Ordered heights](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/GRADED.md).
Here we sum **all** grades. The limiting distribution below
has no atoms even in a single component.

## 1. A positive distribution from a signed series

Use $\nu=\log2-\tfrac12\log3$ with natural logs. Let
$$
 F_{C,X}(u)=\sum_{x\in C,\ x\le X}
 \left[
 \frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}
        \mathbf1_{\{(1-1/(2x))V(x)\le u\}}
       -\frac1{2x}\mathbf1_{\{V(x)\le u\}}\right].
$$
There is a nonnegative atomless measure $\sigma_C$ on $[c_0,1]$
of mass $\nu d_C$, with $d_C$ the logarithmic density of C.
For every $A>0$, uniformly for $X\ge2$,
$$
 \boxed{\displaystyle
     \sum_C\sup_{u\in\mathbb R}
     |F_{C,X}(u)-\sigma_C((-\infty,u])|
                   \ll_A(1+\log X)^{-A}.}                         \tag{1}
$$
For any Borel set I whose boundary has $\sigma_C$-measure zero,
the logarithmic density of the starts in C with $V(x)\in I$
is $\sigma_C(I)/\nu$. Also, for $0<h<1/2$,
$$
       \sum_C\sup_{u\in\mathbb R}\sigma_C([u,u+h])
                  \ll_A (1+|\log h|)^{-A}.                        \tag{2}
$$
The individual cutoffs and intervals in these bounds can thus be
chosen separately for every component.

## 2. Avoiding small intervals on one octave

Take $Y=2^i$ with large integer i. Choose an interval of length
at most $Y^{-7/8}$ separately for each component. For some
$\zeta>0$, at most $O(Y^{1-\zeta})$ escaping starts in $[Y,2Y)$
have V in their chosen interval.

Indeed the parity bijection and the binomial tail discard
$O(Y^{1-\zeta})$ starts with $q_i>0.54i$. For every remaining
start the pair $(q_i,T^i x)$ belongs to a list of size
$O(i\,3^{0.54i})$, since the accumulated affine correction is
less than $(3/2)^i$ and the homogeneous term is at most
$2\cdot 3^{q_i}$. Within each pair the component and H are
fixed. Since $H\le 2Y/c_0$, V varies on a grid of spacing at
least $c_0/(2Y)$, giving $O(Y^{1/8})$ possibilities. The
inequality $0.54\log_2 3+1/8<1$ proves the claim.

## 3. Convergence uniform in the thresholds

For any choices $u_C$ and signs $\epsilon_C$, consider the sum
of signed increments of $F_{C,X}(u_C)$ over any part of the
octave, meaning one interval. In the positive term one can
replace $(1-1/(2x))V(x)$ by $V(x)$, losing $O(Y^{-\zeta})$
by §2. Write $r=\lfloor i/16\rfloor$. The change from V at x
to V at $T^r x$ is at most $O(2^r/Y)$ since $T^j x\ge x/2^j$.
This replacement in both terms costs another $O(Y^{-\zeta})$.
The remaining test, including the sign and zero on bounded
orbits, can be read entirely from $T^r x$.

The coefficient is now
$b(x)=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(1/x^2)$.
To apply TAO (1), partition any subinterval into consecutive
pieces of length $2^{4r}$ with one shorter remainder. The total
unweighted discrepancy is $O_A(Y i^{-A}+2^{4r})$ for every A.
Partial summation gives $O_A(i^{-A})$ on the octave, also for
the choices of signs and thresholds maximizing each absolute
component increment. Summing the octaves with a larger A proves
uniform convergence with the error in (1). Call the limits $F_C$.

## 4. Positivity, mass and continuity

For any interval I let
$D(X)=\sum_{x\in C,\ x\le X,\ V(x)\in I}1/x$.
Use the signed interval mass in place of the cumulative function.
Changing variables in the first term gives for integer Y
$$
                2F_{C,3Y}(I)=2D(2Y)-D(Y)-D(3Y).                   \tag{3}
$$
Indeed the odd inputs are exactly those up to $2Y$ in the
selected set, and the even ones there have weight $D(Y)/2$.
The identity holds to $O(1/Y)$ for real Y.

For a half-line, average (3) at $Y=e^v$ over $0\le v\le L$.
By bounded harmonic mass in fixed-ratio intervals, integration
of $D(ae^v)-D(e^v)$ gives $(\log a)D(e^L)+O_a(1)$. Consequently
$F_C(u)=\nu\lim_{L\to\infty}D(e^L)/L$. In particular it is
nondecreasing with the stated total mass. It is right continuous
by uniform convergence, so defines $\sigma_C$. On taking a
difference of thresholds the tail error in (1) increases by at
most a factor two, also for closed intervals by left limits.

For small h choose a dyadic Y comparable to $h^{-1}$ in (3).
Only starts in $[Y,3Y]$ occur after cancellation, and §2 bounds
the sum of the absolute values of the right sides by
$O(Y^{-\zeta})$ even with different intervals for different C.
Here $h\le(2Y)^{-7/8}$ for sufficiently large Y. The uniform
tail gives (2), hence atomlessness. The statement for sets with
null boundary follows by weak convergence of the finite
logarithmically weighted measures.

In the sharp boundary formula the full signed series matters.
Replacing the first threshold by $V(x)$ on **all** octaves
without an edge correction would change (3).
