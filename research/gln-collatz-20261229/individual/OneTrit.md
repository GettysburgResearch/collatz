# One trit and one binary question

**Explore · PROPOSED.** The sign identity and the finite rational test
below are elementary. Neither uses a density, a class law, a lower
bound on a counterexample or a conjecture on L-functions. The version
with an unmodified total clock in §4 does use [Columns](Columns.md).
The sharp upper required to finish remains open.

[PR 253, Pressure](https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/PRESSURE.md)
already gives a signed one-trit test, with exponent $3/2$ on the
shortcut map. Here a harmonic difference on odds permits an exact
coboundary calculation with a positive remainder and a finite
word limit. Its sign, too, is sensitive to isolated small inputs.

On positive odd integers put $g(x)=v_2(3x+1)$,
$Sx=(3x+1)/2^{g(x)}$ and $B_n(x)=\sum_{i<n}g(S^i x)$.
Let $F$ be the odd starts that never visit 1, including both possible
types of failure. It satisfies $S^{-1}F=F$. Removing initial factors
of two leaves convergence of every positive integer unchanged.

## 1. A sign for any union of components

Use the following two short tests
$$
 \phi(0)=5,\quad\phi(1)=2,\quad\phi(2)=-7\quad\bmod 3,\qquad
 \beta(a)=1-64\,\mathbf1_{a>6}.
$$
Both have mean zero in their respective uniform trit and geometric
gap laws. In fact $g(x)>6$ just tests $x\equiv85\bmod128$ on
odd x. Put
$$
 c=21/64,\qquad W(x)=1/x-1/(x+c)=\frac{c}{x(x+c)} .
$$
For **every** set C of odd starts satisfying $C=S^{-1}C$ one has
$$
 \boxed{\displaystyle
 \frac14\sum_{x\in C}\frac1{x^3}
 \ \le\ \sum_{x\in C}\phi(x)W(x)
 \ \le\ \frac{105}{64}\sum_{x\in C}\frac1{x^2}.}                 \tag{6}
$$
In particular components cannot cancel one another. These inequalities
also hold for nonnegative bounded invariant weights in place of
the indicator.

To prove (6), at odd y the legal predecessors are $(2^a y-1)/3$
for $a\ge1$ satisfying $2^a y\equiv1\bmod3$. Therefore
$$
 R(y)=\sum_{a\ {\rm legal}} (3/2^a)^2
       =0,\ 3/5,\ 12/5\quad(y\equiv0,1,2\bmod3).
$$
Thus $\phi=5(1-R)$. Reindex absolutely convergent sums to get
$$
 \sum_C\phi(x)W(x)=5\sum_C
   \left(W(x)-(3/2^{g(x)})^2 W(Sx)\right).                        \tag{7}
$$
The term subtracted in brackets equals
$c/[(x+1/3)(x+1/3+2^{g(x)}c/3)]$ and is largest at gap one.
On taking that gap and bringing to a common denominator, the
numerator including the 5 is at least $5c(2-c)x/3$ and the
denominator at most $(4/3)^2(14/9)x^4$. Use $3/10<c<1/3$.
This proves the lower bound. Dropping the subtraction gives the
upper one. The sign belongs to the whole component. It does not
hold pointwise on the left of (7).

The coefficient $R$ is the depth-one exponent-two weight in
[PR 244, Mass (1)][mass]. Compare the reciprocal test on the much
smaller set of score origins in [PR 253, Ladder][ladder].
The map $Lx=64x+21$ below is an old sibling in the project, e.g.
[PR 180, Universal source §3][sibling]. The particular combination
with the exponent-two defect explains the choice of both short
tests. It does not solve the earlier sibling comparison problem.

## 2. A finite random word test at exponent one

Take $n\ge1$. For inverse gap letters $a_1,\ldots,a_n,a$ put
$s_i=\sum_{j\le i}a_j$, $s=s_n+a$, $s_{n+1}=s$ and
$$
 Z=\sum_{i=1}^{n+1}3^{i-1}2^{-s_i},\qquad
 b_n(a)=\mathbf1_{a\le n}-64\,\mathbf1_{6<a\le n+6}.
$$
Use $s_n\le7n/4$, $a\le n+6$ and **one** endpoint y per word,
the unique positive odd lift of Z modulo $3^{n+1}$ below $2\cdot3^{n+1}$.
One more trit of Z suffices to evaluate
$\phi(2^s(y-Z)/3^{n+1})$. Define the finite rational sum
$$
 P_n=\sum_{\rm words}
    3^{n+1}2^{-s}\,\frac{b_n(a)}{y-Z}\,
                        \phi\left(\frac{2^s(y-Z)}{3^{n+1}}\right).  \tag{8}
$$
Equivalently the gap law has probabilities $2^{-a}$ before
applying the displayed cutoffs. Its last-letter marginal has
$\mathbb E b_n=0$ exactly. The source probe uses one trit and,
apart from truncating two geometric tails, a single gap threshold.
The whole experiment still uses the real intercept and the
endpoint at growing precision.

**Claim.** One has
$$
              \lim_n P_n=\sum_{x\in F}\phi(x)W(x).                 \tag{9}
$$
In particular a nonpositive liminf would prove full Collatz.
By (6) even one odd failure x forces a limit at least $1/(4x^3)$.
No growth assumption on the exceptional orbit enters.

Indeed by [Columns §1](Columns.md) the inverse word corresponds to
an exact positive odd source x. The last inverse letter is its
first forward gap. Replacing a by $a+6$ sends x to
$$
        Lx=64x+21,\qquad S(Lx)=Sx,\qquad g(Lx)=g(x)+6.
$$
It leaves the endpoint, the preceding n inverse letters and the
trit of x unchanged. It is a bijection onto the terms with the
second cutoff in $b_n$. The two real weights subtract as
$1/x-64/(64x+21)=W(x)$. Thus the whole sum is exactly
$$
 \sum_{x>0\ {\rm odd}}\phi(x)W(x)
   \mathbf1_{g(x)\le n}\,
   \mathbf1_{B_n(Sx)\le 7n/4}\,
   \mathbf1_{S^{n+1}x<2\cdot3^{n+1}}.                             \tag{10}
$$
The last indicator tends to one for fixed x by
$Sx+1\le3(x+1)/2$. On a failure the middle one is eventually
one since $B_n(Sx)\le n\log_2(10/3)+\log_2 Sx$ and
$(10/3)^4<128$. On every other start $B_n(Sx)=2n+O_x(1)$.
Absolute domination by $7c/x^2$ proves (9). The limit is zero
exactly when the conjecture holds.

## 3. A finite ceiling that is still needed

For a test $A$ with values in $[0,1]$ of finite support, (7)
becomes
$$
 \sum_x A(x)\phi(x)W(x)=5\sum_x A(x)
      (W(x)-(3/2^{g(x)})^2W(Sx))
  +5\sum_x (3/2^{g(x)})^2W(Sx)(A(x)-A(Sx)).
$$
The last sum tends to zero for the masks of (10) by the same
domination. Thus the sign after transporting the weight is the
**wrong direction** for the missing upper. Replacing the trit by
a uniform one before testing the growing word also erases the
entire expression. One needs a bound on the signed expression
before either simplification. This is an exact reduction, with
no claimed independent saving on the small ordinary starts.

[mass]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/MASS.md
[ladder]: https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/LADDER.md
[sibling]: https://github.com/GettysburgResearch/collatz/blob/7cfd911d35382d9d3bc988060ba88ade78a4267e/research/central-step-20261122/UNIVERSAL_SOURCE.md

## 4. One total clock and a fixed residue probe

**Source-qualified variant.** Use n inverse letters, $s=s_n\le
\lfloor7n/4\rfloor=t$ and the least positive odd endpoint below
$2\cdot3^n$. Use $Z$ of depth n and replace $b_n(a)$ by
$\beta(a_n)$ in (8), with $n+1$ changed to n everywhere in
that sum. In particular the initial probe now has fixed period
384 in the ordinary start. The limit (9) is unchanged.

Indeed write $A_{n,t}(x)=\mathbf1_{B_n(x)\le t,\ S^nx<2\cdot3^n}$.
The expression is $\sum_x A_{n,t}(x)\phi(x)\beta(g(x))/x$.
Using $L$ as before, the exact decomposition is
$$
 \sum_x A_{n,t}(x)\phi(x)W(x)
   +\sum_x (A_{n,t}(x)-A_{n,t-6}(x))\frac{\phi(x)}{x+c}.          \tag{11}
$$
The first sum tends to (9). In the second sum every fixed
start eventually drops out, so the replacement of $1/(x+c)$ by
$1/x$ costs $o(1)$ by dominated convergence. The remaining signed
sum tends to zero by the large-octave estimate of [Columns §2](Columns.md)
with $M=3$. Indeed the cutoffs are functions of the exact retained
endpoint and clock, and $\phi$ sums to zero over the three classes.
The tail above X costs $O((\log X)^{-3})$ uniformly in n for
sufficiently large X. This proof uses PR 237, Progressions (1).

For a fixed $0<\varepsilon<1/2$ one may use any integer clock
cutoff in $[(\log_2(10/3)+\varepsilon)n,(2-\varepsilon)n]$
when the interval is nonempty. Only the two eventual tests
and the estimate $\log_2 U\le 4n$ for large contributing
octaves in Columns need to be checked. Both persist.

## 5. What the unmarked trit sees

For comparison, take the three columns of [Columns (1)](Columns.md)
at **fixed** $M=3$. Let C range over classes of odd failures
under meeting after the same number j of odd steps, with
equal $B_j$ as well. Define
$$
 D_C(r)=\lim_{X\to\infty}\sum_{\substack{x\in C\\x\le X}}
           (\mathbf1_{x\equiv r\bmod3}-1/3)/x .
$$
This is a sum in ordinary size order. Then the 1-norm and
supremum norm of each column tend respectively to the 1-norm
and supremum norm of $(D_C(r))_C$. In fact for fixed X the
finitely many remaining sources eventually have the stated
partition into distinct rows, with the successful ones removed.
Above X the same uniform bound as in (11) applies, including
in counting sum norm before dropping the output labels. It
also applies to a finite interval above X by cutting the
first and last octaves into intervals and using summation by
parts or discarding short ends. Taking n large for that
finite interval gives the Cauchy bound for the grouped series.

If there is an escaping component, on it use the corrected
height $H(x)=x\prod_{j\ge0}(1+1/(3S^j x))$. It is finite by
the simple-path estimate in [Finite §2](../diagonal/Finite.md).
It obeys $H(Sx)=3\cdot2^{-g(x)}H(x)$ and $H(x)\ge x$.
Consequently it has a minimum on the component. All members of
the synchronized class of a minimizer have the same height,
so the class is finite. None is 2 modulo 3. Otherwise the
gap-one predecessor $(2x-1)/3$ would have two thirds of that
height. Thus $D_C(2)<0$ at this class. No cancellation with
a cycle can occur there. Compare the different positive total
in [PR 246, Increments][inc], with the correction in the weight.

On a cycle this height is infinite. The minimum argument
breaks down. [Green](../geometry/Green.md) and the stronger
[Scalar](../geometry/Scalar.md) answer this question for cycles
using a separate renewal estimate. The extra binary question
in (11) gives an alternative with no need to keep endpoint rows. Merely replacing the total clock by a
class modulo the period of a candidate cycle does not justify
a positive minimum or absolute convergence of the harmonic
mass in one such class.

[inc]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md

[check_trit.py](check_trit.py) tests the finite identities (8),
(10), (11) and the pointwise defect, with exact arithmetic.
