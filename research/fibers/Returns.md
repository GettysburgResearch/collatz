# Bounded common mass at finite precision

**Explore · PROPOSED.** Use [Recovery](Recovery.md) and its
bias interval about $\alpha=\log_3 2$. This includes some fixed
$p<\alpha$. We extend [Ternary rigidity][tr] through that interval,
and prove a uniform finite-depth version. The change is to replace
the real first-crossing argument, unavailable with negative drift,
by lists of bounded size at **every** gap depth.

## 1. A criterion independent of the depth

Use the address law $\sigma$ of Recovery, its reduction $\sigma_h$
modulo $3^h$, and the binary maps $F_U$. An affine isometry has the
form $G(x)=a x+b$, $a\in\mathbb Z_3^\times$, $b\in\mathbb Z_3$.
All affine congruences below are coefficientwise.

For arbitrary affine isometries $G_h$ varying with $h\to\infty$,
$$
 \boxed{\begin{aligned}
 &\liminf_h\operatorname{ov}(\sigma_h,(G_h)_*\sigma_h)>0\\
 &\quad\Longleftrightarrow\quad
 \exists C\ \forall h\text{ sufficiently large}\ \exists U,V:\\
 &\qquad |U|,|V|\le C,\quad \#1(U)=\#1(V),\quad
            G_h\equiv F_V F_U^{-1}\pmod{3^{h-C}} .
 \end{aligned}}                                                   \tag{1}
$$
In particular the constants in the conclusion can be taken to
depend only on $p$ and a fixed positive lower bound for the
overlap. The boundary of $C$ trits is important. Agreement
through the entire precision would be too much to ask, as seen
by translating by $3^{h-1}$. At a fixed $G$ the answer becomes
exact equality with one of the indicated maps, and the mass
is given by [Recovery (3)](Recovery.md).

At infinite precision an affine $G(x)=a x+b$ over $\mathbb Q_3$
with $a\ne0$ has positive overlap if and only if
$G=F_VF_U^{-1}$ for some binary words, now without the
equal-grade requirement. For a 3-adic analytic map the common
part comes entirely from balls on which the map agrees with
such a replacement.

The scale in (1) differs from the subexponential one in
[Moving](Moving.md) and [Offsets](Offsets.md). Here the
allowed clocks and precision loss are bounded, and the
translation is restricted as well as the slope.

## 2. No positive mass close to the identity away from the last trits

We include details to check the finite-depth uniformity.
Suppose
$$
        G(x)=x+3^n(Ax+B),\qquad
        A,B\in\mathbb Z_3,\qquad
        \max(|A|_3,|B|_3)=1 .
$$
Then
$$
  \operatorname{ov}(\sigma_h,G_*\sigma_h)\longrightarrow0
                \quad(n\to\infty,\ h-n\to\infty).              \tag{2}
$$
Use subprobability couplings dominated on each tape by the
independent law, with $Z'\equiv G(Z)\bmod3^h$. Such couplings
realize common mass by lifting conditionally on the trit cell.

We need short lists of ternary descendants. For any $\epsilon>0$
there is $K$ such that at every $k$, a list of at most $K$
possible prefixes of $k$ **gaps** per $k$-trit cell captures
all but $\epsilon$ of the mass on average. Retain conditional
probabilities at least $1/K$ and apply Markov's inequality to
their negative logarithms, using [Recovery (5)](Recovery.md).
Consequently for any fixed $H_g<H<\log3$, for large $l$ there
are lists of at most $\exp(Hl)$ descendants at depth $k+l$
per cell catching all but $2\epsilon$ of the mass uniformly
in $k$. Use each retained prefix and a typical set for the next
$l$ gaps of size at most $\exp((H_g+H)l/2)$ by the law of large
numbers. The next trits are determined by the combined prefix.

Fix $\epsilon$ small. Outside mass $\epsilon$, the valuation
$j=\nu_3(AZ+B)$ is at most a fixed $J$, by atomlessness and
compactness (if $A$ is a nonunit then $j=0$). Choose $l$ large,
then $r>J+l$ large. For large $n$ the first $r$ gaps agree
except on mass $o(1)$, by decoding on the shared first $n$
trits. Write their common prefix map as
$F_U(x)=b_U+3^r 2^{-s}x$ with $s$ the sum of these gaps.
The tails $X,Y$ then satisfy
$$
       Y\equiv X+3^{n-r+j}2^s u\pmod{3^{h-r}},
       \qquad u=3^{-j}(AZ+B).
$$
On $j\le J$, the value of $j$ and $u\bmod3^l$ are fixed by
the first $J+l$ gaps. In the first dominating tape, given
these and $X$, the remaining $r-J-l$ gaps through $r$ mix
$2^s u$ to within $\epsilon$ of uniform on units modulo $3^l$.
Indeed 2 generates the units, by the usual successive cubing
of 4, and the geometric law gives every residue of the
exponent modulo $2\cdot3^{l-1}$ positive mass. Subtract a
positive uniform part at each convolution.

Take $k=n-r+j$. For $h-n\ge J+l$, membership of $Y$ in the
selected descendants of the common $k$-cell now costs mass
at most $\epsilon+\exp(Hl)/(2\cdot3^{l-1})$ by the first tape.
Failure costs at most $2\epsilon$ by the second tape, since
$j$ can be read there too and its tail after $r$ is independent
of those gaps under its own dominating law. Take $l$ large
enough for the displayed ratio to be small, then let $\epsilon$
decrease. This proves (2).

For later use this proves **finiteness** of the affine isometries
having infinite-depth overlap at least any fixed $\delta>0$.
Indeed otherwise pass to a convergent subsequence of distinct
ones. Write $f_i\le1$ for densities of the common parts with
respect to $\sigma$. Arbitrarily far along the sequence two
distinct terms have $\int f_i f_j\,d\sigma\ge\delta^2/2$,
by expanding the squared norm of their sum over a sufficiently
large finite collection. The measure $f_i f_j\,d\sigma$ is
dominated by both images. Invert one isometry. The resulting
nonidentity comparison tends to the identity with common
mass bounded below, contradicting (2) by taking sufficiently
large precisions.

## 3. Infinite precision by bounded lists

Suppose an affine isometry $G$ gives a coupling of mass
$\delta>0$ at infinite precision. At any gap depth $k$ the
input trit cell determines the output cell and conversely.
Outside mass $\delta/4$ both gap prefixes $U,V$ are on lists
of size at most $K=K(p,\delta)$ by §2. Their lengths in bits
are $s,t$ and their weights have ratio $(1-p)^{s-t}$.
Discard pairs with $|s-t|>D$. Summing the smaller prefix
weight against the larger costs at most
$2K(1-p)^D$, since each prefix has at most $K$ partners.
Choose $D$ for cost below $\delta/8$.

Given the prefixes, the new isometry of tails is
$$
                         J=F_V^{-1}G F_U.
$$
A pair for which $J$ has overlap below $\eta$ contributes at
most $\eta\max(w(U),w(V))$ by marginal domination after
removing the prefixes. The total is at most $2K\eta$.
Choose $\eta$ so this costs less than $\delta/8$. Thus at
**every** depth, mass at least $\delta/2$ has $|s-t|\le D$
and $J$ in a **fixed finite** set, by §2. Neither real
expansion nor a bound on the real offsets was used.

By the upper limit of those event masses, some positive mass
has infinitely many such returns. Choose a sample for which
no input tail is rational, possible by atomlessness. Infinitely
many returns have the same $J$. From the first of these to each
later return the added blocks $U',V'$ satisfy
$JF_{U'}=F_{V'}J$. The two block maps thus have equal slopes,
hence equal lengths and equal positive grades. Their fixed
points $B/(2^{\mathrm{length}}-3^{\mathrm{grade}})$ are
rational, with $J$ taking input fixed points to output fixed
points. At least two input fixed points are distinct, since
otherwise their common value would lie in every nested input
tail cylinder, giving a rational input tail. Thus $J$ and $G$
are rational. This is the two-return argument of [Ternary
rigidity §4][tr].

By [Moving §1](Moving.md) the slope must be a power of two.
Now [Recovery (2)](Recovery.md) forces the coupling to be
supported on the exact prefix pairs there. For nonunit affine
slopes, strip fixed counts of gaps on the two sides whose
difference (output minus input) is the valuation of the
slope. On each pair of prefixes meeting in positive mass
the new map on tails is an isometry, giving the asserted
form by composition. Conversely any replacement gives
common mass using a shared tail.

For an analytic isometry the list argument still gives
infinitely many returns with bounded length difference and
overlap at least $\eta$ on a positive mass of samples. Here
one need not assert finiteness for the normalized maps.
Use [Ternary rigidity §5][tr] from that step onward. Along
a subsequence with $s-t$ constant the normalized maps tend
uniformly to an affine isometry of slope $2^{t-s}G'(Z)$,
by compactness of the constant terms and first-order
approximation on the shrinking input ball. A weak limit of
common measures gives it overlap at least $\eta$. Thus the
derivative is rational at a positive mass of points. On a
nonaffine power-series ball this is impossible, since each
rational level of the derivative has isolated points.

For a general analytic map remove locally constant pieces
(their images are atoms) and the countable remaining set of
critical points. On a small ball at any remaining point the
map scales distances by the norm of the derivative, by
dominance of the linear term. Restrict both tapes to
sufficiently long fixed gap prefixes with the grade difference
as in the affine argument. This normalizes the restriction
to an isometry on the unit ball whenever the images meet.
These countably many restrictions cover all possible common
mass and give the assertion for analytic maps.

## 4. Finite precision

For necessity in (1), if no bound works, extract a sequence
with overlap uniformly bounded below, failing the conclusion
for $C$ tending to infinity. By compactness the maps converge
along a subsequence to an affine isometry $G$, and the lifted
couplings converge weakly on pairs of infinite binary tapes.
Their marginals remain dominated by product measure.
The limit is supported on the exact graph. Indeed the trits
of any fixed depth are determined once enough ones have
appeared, an event of full measure by marginal domination.
Equivalently, check the congruence on cylinder sets with
enough ones, then increase their lengths.

By §3 and [Recovery (2)](Recovery.md), there are fixed
prefixes $U,V$ of the same grade $k$ with $GF_U=F_V$ and
with positive limiting paired mass. Restriction to these
prefixes and removal of them gives couplings of positive
mass for the maps $J_h=F_V^{-1}G_h F_U$ at depth $h-k$,
still with dominated marginals. For large $h$ these are
isometries converging to the identity. For any fixed $R$
eventually $J_h$ cannot agree with the identity through
$h-k-R$ trits, since that would give a bounded $C$ in (1)
by undoing the fixed prefixes. Thus for $J_h$ both the
depth of agreement and the number of remaining trits diverge.
This contradicts (2).

Conversely use $U,V$ in (1). After removing them, for
$k=\#1(U)$ the map on tails is an isometry congruent to the
identity through $h-C-k$ trits. Couple the same first $h-C-k$
gaps on the two tails, at the initial cost of the smaller
prefix mass only. On each of the remaining $C$ trits the
choices of next gap 1 or 2 give two different values on
each side. The image of one such set intersects the other,
since two two-element subsets of three points intersect.
Keep one pair at a factor at least $p(1-p)$ per trit.
This gives a positive lower bound independent of $h$, proving
(1).

**Scope.** Neither this compactness proof nor the neighborhood
in Drift specifies numerical values of the constants.
The finite conclusion for arbitrary moving isometries concerns
overlap bounded away from zero. It makes no assertion of a
uniform exponential rate of decay outside that regime.

[tr]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/measure/TERNARY_RIGIDITY.md
