# The shape of the ordinary trajectory between the two ends

**PROPOSED.** This applies to the actual shortcut path of a uniform
member of $A_n$ from [Count](COUNT.md). It uses [Transfer](TRANSFER.md)
and the two-ended estimate of [Bridge](BRIDGE.md). A direct rotation
argument handles the irrationally shifted lattice. In particular we
do not simply assert that $e-p$ is an integer-valued increment.

Let $v=p(1-p)$, $x_n=\{pn\}$ and let $X$ be uniform on $A_n$.
Interpolate linearly between the points
$$
        Z_n(i/n)=\frac{\log_3(T^i X/X)}{\sqrt{nv}},
              \qquad 0\le i\le n.
$$
Then $Z_n$ converges in law in $C[0,1]$ to the standard normalized
Brownian excursion $\mathfrak e$. In particular
$$
 \frac{\log_3(\max_{i\le n} T^i X/X)}{\sqrt{nv}}
                      \ \Longrightarrow\ \max_{t\le1}\mathfrak e(t).
$$
The conclusion persists conditional on any specified leading and
future label of [Labels](LABELS.md) with polynomially many cells.

More precisely the integer $J=Q_n-\lfloor pn\rfloor$ has, up to
$O(n^{-1/2})$ in total variation, the phase-dependent distribution
$$
             \pi_x(r)=\frac{\kappa\rho^{r-x}\Phi(r-x)}{F(x)},
                \quad r=1,2,\ldots,\qquad x=x_n.                \tag{1}
$$
For any fixed bounded continuous functional $f$ on $C[0,1]$,
$$
 \sum_{r\in\mathbb Z}\left|
    \mathbb E[f(Z_n)\mathbf1_{\{J=r\}}]
         -\pi_{x_n}(r)\mathbb E f(\mathfrak e)\right|\to0,       \tag{2}
$$
with zero mass assigned outside the indicated support. Thus the
terminal odd count can keep its phase dependence while the macroscopic
interior path has a single law. This is a population limit, with no
claim that one fixed orbit has random increments.

## 1. A bounded-height positive bridge

For fresh Bernoulli-$p$ letters, condition a centered path starting
at $a\ge0$ to be strictly positive after time zero and end at a
specified attainable $y>0$. For $a,y$ bounded above, the interpolated
height divided by $\sqrt{nv}$ tends to $\mathfrak e$ uniformly in the
sense that this holds along every such sequence of parameters.

First take $a=0$. Label the $n$ increments and fix the count
$q=pn+y$. Give the labels tiny distinct generic perturbations so that
all averages on disjoint nonempty subsets are different, and the sign
of every nonempty subset sum is unchanged. This is possible at each
$n$ because no original nonempty sum vanishes. Take the perturbations
smaller than $n^{-3}$ as well.

Represent a uniform permutation of the labels in disjoint cycles.
In each cycle rotate the increments to start after the minimum of
the partial sums centered by the cycle's own mean. This is unique
by genericity. Arrange the cycles in increasing mean and concatenate.
This is a bijection to ordered lists of labels. To invert it take the successive
faces of the lower convex minorant of the resulting partial sums.
Each piece lies strictly above its chord internally, with strictly
increasing chord slopes, so the faces recover exactly the cycles.
Conversely the faces of any list give that same reconstruction.
The resulting list is positive exactly when every cycle has positive
sum, since the first slope is the least prefix average. Signs agree
with the unperturbed signs. Consequently a uniform positive word at
the given count is obtained by conditioning all cycle sums to be
positive and forgetting labels.

The cycle containing a uniformly marked label has length $n-i$
with leftover size $i$ tight under this conditioning. To check this,
start with independent bits before fixing the total. The marked
cycle length is uniform on $1,\dots,n$ by direct permutation counting,
and the complement has a uniform permutation. The joint probability
of positivity and count $q$, with complement size $i$, is
$$
        \frac1n\sum_{b-pi<y} P_i^+(b)\,
                           \Pr(\operatorname{Bin}(n-i,p)=q-b).
$$
Divide by $P_n^+(q)\gg n^{-3/2}$ from Walk (2). For $i\le n/2$ the
result is $O(L_i)$ and the entire $i>n/2$ range costs $O(n^{-1/2})$
by the maximum atom bound and Walk (1).

Given the cycle's labels and counts and positivity, the cyclic ordering
is still uniform. Its sum is bounded between zero and $y$.
A uniformly ordered binary list of length $m$ at count $pm+O(1)$,
centered by its empirical mean and scaled by $\sqrt{mv}$, converges
to the standard Brownian bridge. For completeness, the probabilities
of specified counts on a fixed partition are products of binomial
masses divided by the full-count mass. Stirling on compact normalized
deviations gives the Gaussian increment densities conditioned on total
zero by Riemann summation. Tightness follows by domination on either
half because the density relative to fresh bits is the complementary
binomial atom divided by the specified full atom, bounded by a
constant when revealing at most two thirds of the list. Apply the
usual independent-increment functional central limit theorem on
the first two thirds and on the reversed last two thirds. These
overlapping intervals give tightness on the whole interval and
justify removing the compact cutoffs. The centering difference is
$O(1)$ before scaling.

[check_cycles.py](check_cycles.py) checks the labelled bijection
and the last counting identity at each count through length eight.
The permutation cycles here are a counting device and do not
represent periodic Collatz orbits.

The perturbations do not change this limit. The Brownian bridge has
an almost surely unique minimum, and the rotation at that minimum
is continuous there in the uniform topology on continuous bridges.
[Vervaat's theorem][vervaat] identifies the rotated limit as the
normalized Brownian excursion. The marked cycle has length $n-O_P(1)$,
so the other cycles add negligible height and duration, regardless
of their positions. Undoing the cycle centering adds only bounded
height. This proves the claim from zero. The negative version follows
by using the opposite increments and reflecting the sign.

For general $a>0$, split at the minimum as in Walk (3).
One of the two pieces has tight length. Indeed terms with both lengths at
least $K$ have mass $O(L_n/\sqrt K)$ by Walk (1) and bounded endpoint
heights, while the full mass is $\gg L_n$ by Bridge (1).
Condition on the split and counts. The long piece is either a
positive path from zero or the time reversal of a sign-reflected
negative path from zero, translated by bounded height. The normalized
excursion is invariant under time reversal, also immediate by reversing
the Brownian bridge before the minimum rotation. This proves the
bounded-height assertion.

## 2. Transfer through both tests

First work with a positive target word under $P$ and independent
Haar input. Impose the two tests of Bridge §3 at a **fixed** length
$K$ on both ends and prescribe bounded final score $s>0$. Given both
end blocks and the input test, the middle is exactly a bridge from
a bounded positive height to another such height. The terminal test
uses only the terminal block and $s$. Thus the preceding result
applies, even as $s$ passes close to a boundary. End pieces of length
$K$ disappear in the scaling. If a choice has zero mass there is
nothing to condition on. Equivalently the error in factorizing a
bounded continuous path test, at each bounded $s$, is $o_K(L_n)$
in unnormalized mass with $K$ held fixed and $n\to\infty$.

Increasing the two tests to $L=\lfloor n/10\rfloor$ loses at most
$O((1+s)^2 L_n/\sqrt K)$ for $K\le L$. For the initial test, split at
first failure $i>K$, use Entry (2), and complete the remaining
$n-i$ steps by Walk (1), canceling the harmonic weight, bounded
below by a constant times one plus the height. For the terminal test
use Bridge (3) and the same argument backwards, with the initial
piece ending at the height left by the last block. Both remaining
lengths are at least $9n/10$. Multiply by the counting weights
$2^{Hn}\rho^s$ and sum. The tail at large $s$ is uniformly small by
Walk (1). Let $K\to\infty$ after $n$. Bridge (4) gives (1) in this
model after normalization, with total variation error $O(n^{-1/2})$.
This argument proves (2) for the centered score process.

On ordinary words the total errors in Count §§2–4 and Transfer
hold also with arbitrary additional tests of all even-date counts
and the final count. For the comparison steps this follows by
discarding the very same exceptional sets. For the digit estimate
these counts are all visible. Equivalently the estimates are in
total variation on this record, since one may test any subset.
Linearly interpolating just these dates, including the end, changes
the full score process by $O(n^{-1/2})$ in uniform norm. For starts
$X\ge2^{0.8n}$ the actual log trajectory differs from the score by
$O(n2^{-0.8n})$ before scaling since all states through $n$ are at
least $X$. Small launches have exponentially small relative mass.
This proves (1)–(2) for ordinary starts by tightness and continuous
mapping. The same record and the same small-launch estimate suffice
after conditioning on a specified polynomial-size label by Labels (1).

[vervaat]: https://doi.org/10.1214/aop/1176995155
