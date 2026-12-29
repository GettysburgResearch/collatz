# Leading coefficient on a genuine integer octave

**PROPOSED, SOURCE-QUALIFIED.** We combine [Constants](Constants.md)
with the long-tape comparison of [Reference §§2–6][ref], the landing
calculation of [Single §§2–4][single] and the natural-mean and angular
inputs in [One §2](../one-even/One.md). We give the change to the
comparison because an additive $o(1)$ error in the original probability
space would not suffice here. We use no estimate for flips at a moving
bit position, or for the two counts of translates with large initial
separation before their nominal activation.

## 1. Claim

Use the ordinary shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$.
Fix $r\ge2$, integer offsets $d_i$, and **pairwise disjoint** sets
$A_i$ of natural densities $a_i$ whose indicators are invariant above
fixed cutoffs. Write $s=r(r-1)/4$ and $\alpha=1-\tfrac12\log_2 3$.
For $X$ uniform among integers in $[2^n,2^{n+1})$,
$$
     \boxed{\displaystyle
       \lim_{n\to\infty} n^s\Pr(X+d_i\in A_i\ \forall i)
             = \alpha^s c_r H(d_1,\ldots,d_r)\prod_i a_i .}       \tag{1}
$$
Here $H$ is [Constants (1)](Constants.md) on the arms $X+d_i$ with
initial grades zero, and $c_r$ is the Gaussian integral there.
For $r=3$ and offsets $0,1,-1$ the coefficient before the product
is strictly positive. The restriction on the sets is important.
In particular for three distinct outcomes there is no contribution
from the collision strata of the limiting process.

## 2. Freeze an early **whole** prefix

Fix $0<\lambda<1/4$ and take $h=\lfloor\lambda n\rfloor$.
Until $h$ the actual states are above all cutoffs by halving alone.
An affine join in that prefix rules out the event. The input has
exactly uniform low $h$ bits, so [Constants (2)](Constants.md)
applies **before** the change of probability space. Write $G_i(t)$
for the odd count from $X+d_i$ through $t$ departures and
$z_i=(G_i(h)-h/2)/\sqrt n$. Define a finite measure on the prefixes
by restricting to no join and multiplying by $n^s$. Its mass is bounded,
its sorted $z$ vector has a weak limit supported on strictly ordered
positions, and it has arbitrarily small tail outside large compact
sets. The real affine errors at $h$ in
$$
             T^h(X+d_i)=3^{G_i(h)}2^{-h}X+B_i
$$
are bounded by $n^D$ except on prefixes of vanishing **rescaled**
mass. Indeed their expected absolute values are $O(h+1)$ on the
original prefix law by the first-moment recursion, so use $D>s+2$.

It now suffices to work on any sequence of individual such prefixes
$X=2^h y+b$, $0\le b<2^h$, on which $z$ converges to a fixed vector
with distinct coordinates. All later errors need only be $o(1)$ in
the conditional law. We show that in this law the probability in (1)
differs by $o(1)$ from
$$
         F(z)\prod_i a_i,\qquad
 F(z)=\Pr_z(\text{independent Brownian motions of variance rate }
                1/4\text{ avoid collision for }1/\alpha-\lambda).
                                                                    \tag{2}
$$
In particular the limiting factor is symmetric in the coordinates
of $z$. A compact subsequence argument then permits integration
against the rescaled prefix measure. This includes all assignments
of the label names to the positions.

## 3. Long-tape comparison on that progression

We specify the extension of [Reference][ref] used to prove (2).
Compare $y$ uniform in a consecutive integer interval of length
$2^{(\rho-\lambda)n+o(n)}$ inside the possible range of $y$ with
a source having unrestricted fair later bits. Here
$\rho>\lambda$ and scaled observation dates are in $[\lambda,S]$
with $\alpha S<\rho$. For absolute date $u$ and grade $g$,
use reference states
$$
                   \lfloor 3^g 2^{-u}(2^h y+b)\rfloor + c,
                \qquad |g-u/2|\le K\sqrt n,\quad |c|\le n^D .
$$
At the first date $u=h$ the given actual states are among these,
with a bounded increase of $D$. All later comparisons can use the
same reference $X$, since the offsets were included in $B_i$.

The necessary change to the joint record estimate of Reference §2
is the following. At an interior date $u$ followed by a piece of
length $l$, let $k$ be the bottom grade of the bounded range and
form the record of Reference (6) from $3^k2^{-u}X$. As a function
of $y$ its torus slope is
$$
                              3^k2^{h-u-l}.
$$
For separated interior pieces of sufficiently small total scaled
length the records have the same asymptotically independent uniform
laws as in Reference. Indeed take the margin in its Subspace Theorem
argument smaller than both $\rho-\lambda$ and $\rho-\alpha S$.
The bare slope has log size
$h-\alpha u-l+O_K(\sqrt n)$, so after multiplying by the sampled
length its log size is at least $(\rho-\alpha S)n-l+o(n)$.
In the case with a nonzero nearest integer the smallness bound on
the product of forms uses the sampled length
$2^{(\rho-\lambda)n+o(n)}$. In the zero case divide by a nonzero
summand as in Reference, using the preceding slope bound.
The two-orders of the summands now lie in
$[h-u-l,h-u+\xi n]$ for Fourier orders at most $2^{l+\xi n}$.
The gaps between these intervals and the distance from zero grow
linearly by choosing $\xi$ after the interior separations, including
separation from $h$. A rational relation would have a unique term
of least two-order. Heights are still $2^{O(n)}$. The constant
torus translates involving $b$ have no effect on the bound on the
modulus of each Fourier sum. The smoothing and phase rounding of
Reference §2 are unchanged. In particular no cost $2^h$ for
conditioning is paid.

For clarity about the remaining comparison, at the starting boundary
$u=h$, a short interval of low bits of $y$ is directly uniform up
to exponentially small error. Its length can be chosen less than
$(\rho-\lambda)n/2$. At this one boundary the starting states have
odd slopes $3^g$ in $y$. Their offsets share the common center
$b/2^h$ and have polynomial residuals. A comparison pair of
separated entering grades uses a displacement with logarithm at most
$O(\sqrt n+\log n)$. Thus the finite-list order and offset comparison
here follows by the same first-tie and residual estimates of
Reference §3. In particular a tie with polynomial residuals leaves
the two grade paths at distance $o_{\Pr}(\sqrt n)$ thereafter on
a short piece. One can burn $O(\log n)$ dates for polynomial
offsets; at a tie with $n^{1/3}$ steps left use Pair (P), otherwise
the remaining steps are negligible on this scale.

For the interior pieces the common record, residual contraction,
near-order for all possible incoming states, independent limits on
separated interiors and extension by inward approximation are
exactly Reference §§3–4 on one family of reference states. To
include the first boundary, delete a small initial scaled length
$\epsilon$ and bracket the finitely many actual inputs at that
interior date by deterministic grades a distance $O(\epsilon^{1/4})$
on either side of their scaled starts. The probability of missing
the brackets tends to zero as $\epsilon\downarrow0$ by the initial
binomial bound, and residuals there are polynomial with high
probability by (3) of Chambers. On the first remaining short piece
the limiting expected gap of each bracketing pair equals its initial
separation by the marginal mean and near-order. This is an
unconditional bound, so no independence of the brackets and the
deleted piece is needed. The tightness and finite-mesh argument
of Reference §5 applies from there, increasing the polynomial
residual allowance by a fixed amount at each of finitely many cuts.
This proves conditional convergence of the scaled count paths
$$
             (G_i(\lfloor nt\rfloor)-\lfloor nt\rfloor/2)/\sqrt n
$$
from $\lambda$ through $S$ to the same process as on a long fair
tape with those starting positions. For that tape the process is
coalescing Brownian motion. Indeed until first contact use Chambers
§2, and at contact tie-to-join delay is negligible on the scaled
horizon. Restart the remaining merged system, using the same
argument at each of at most $r-1$ contacts. Simultaneous first
collisions from strictly distinct positions have probability zero.
The reference comparison also supplies the polynomial error
control of Reference (4) through the fixed scaled horizon.
This reasoning uses the comparison results in Reference for the
interior map argument, not just a scalar central limit theorem.

## 4. Reading the labels after transfer

Use $N=\lfloor\kappa n\rfloor$ with $\kappa>0$ small and fixed,
$S=(1-\kappa)/\alpha$. Use the full progression for tightness a
little beyond $S$, and cells in $X$ of length
$\lfloor2^{n-N-\sqrt n}\rfloor$ for localization up to $S-\delta$.
The cells give consecutive $y$ intervals with $\rho=1-\kappa$
in §3. As in Reference §6 freeze on the last $\delta$ of scaled
time and bound the mean conditional cost on the full progression
by tightness. This gives mean conditional convergence in bins over
cells up to $S$. In the crossing calculation of [Single (4)–(5)][single]
the common baseline $X$ gives the same landing position
$2^{N-1+\{v+q\log_2 3\}}$ for an odd count $q$ and
$v=\log_2 X-n$. Through crossing, the actual states are above
the fixed cutoffs with high probability. At the first $h$ dates
this holds deterministically, thereafter use the polynomial real
errors and the common crossing rule. The scaled landing grades
relative to $(n-N)/(2\alpha)$ converge in bins to the Brownian
positions at $S$ divided by $\alpha$.

Use the common-bin rounding argument of Single §3 on each of the
finitely many coordinates. Its anchor is still uniform to $o(1)$
on the required low bits. The discrete-to-real discrepancy for
a range of anchor length $O(2^N)$ now costs
$O(2^{N+h-n})=o(1)$ because the step in $X$ is $2^h$.
A union bound with the bin probabilities costs $O_r(\xi/\sqrt\kappa)$
for scaled bin width $\xi$, without a reciprocal-width factor.
Thus, at arbitrarily small limiting cost for each fixed $\kappa$,
the labels are read from the limiting positions, drawn independently
of the input phase, as in Single (8). Equal limiting positions use
identical rounded grades and cannot give the prescribed disjoint
labels.

The off-diagonal position law before collision has the density
(5) of Chambers, scaled by $1/\alpha$ and reordered to the given
labels. As $\kappa\downarrow0$ it converges in $L^1$ to its
counterpart at time $1/\alpha-\lambda$ from the start of comparison.
Approximate that density by finite combinations of boxes as in
Single §4. Each grade interval in a box has length comparable to
$\sqrt n$. The rotation averages of the respective labels tend
to their means in circle $L^2$ in the successive limits by
[Angular][ang]. The discrete phase discrepancy times total variation
is again $O(2^{N+h-n})$. Products of the bounded averages converge
in the required integral by telescoping. This proves (2).

## 5. Evaluation

The limit prefix density from Constants (2), at time $\lambda$
in $\sqrt n$ units, integrated against $F$ is the same as the
survival mass at time $1/\alpha$. For example, start ordered
Brownian motions at $\epsilon u$ with any fixed strictly ordered
$u$. Apply the killed semigroup at $\lambda$ and divide by
$\epsilon^{2s}P(u)$. The divided-difference argument of Constants
§4 gives the entrance density at $\lambda$ and justifies dominated
convergence. The total mass at time $1/\alpha$ in this normalization
is $\alpha^s c_r$ by Brownian scaling. Multiplication by $H$ and
the product of label means gives (1).

The extraction of the **constant** uses more input than the
two-sided order of magnitude. For that order alone use
[Neighbors §1](Neighbors.md) with Constants §3 in place of
the exponent losses in Chambers. It needs no long-tape comparison.

[ref]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/SINGLE.md
[ang]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
