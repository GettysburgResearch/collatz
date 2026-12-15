# Joint normality in every base divisible by two or three

**Proposed theorem.** Let $(e_i,x_i)_{i\in\mathbb Z}$ be a
stationary process with $x_i$ profinite integers, $e_i\in\{0,1\}$,
and

$$
                   2x_{i+1}=3^{e_i}x_i+e_i .
$$

Assume the parity process alone is ergodic of positive entropy.
For every finite list of **distinct** integers $b\ge2$ with
$\gcd(b,6)>1$, almost surely the vectors

$$
              \left(\frac{x_0\bmod b^n}{b^n}\right)_b,\qquad
                        n=1,2,\ldots                            \tag{1}
$$

are uniformly distributed on the product of circles.
This includes, for example, the simultaneous bases
$2,3,4,6,10,12,14,18,24,35\cdot 6$. Normality is for
individual sampled origins. The result holds jointly even for
different bases having the same exact power of two, where a
single new block of binary digits contributes to several coordinates.

One may weight the centered tests by any prescribed uniformly
bounded sequence of functions of the entire part of $x_0$ away
from two and three. In particular along any subsequence of
positions selected using those other coordinates with positive
lower density, the same empirical conclusion holds. The
exceptional null set may depend on the prescribed rule.
[UNITS](UNITS.md) supplies the extra argument extending joint
normality to **all** distinct integer bases.

This extends [TAPES](TAPES.md). The two main ingredients are the
small Fourier spectrum in §2 and a bound on how often a sum of
powers can enter an arbitrary small set of frequencies in §3.
For a different result, [PR 237, JOININGS][join] treats finite
ordinary paths satisfying height and length conditions. It
allows all bases and can take growing depth simultaneously with
the path limit. Our conclusion for ordinary paths is in §5.

[join]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/JOININGS.md
[circle]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/CIRCLE.md

For the isometric extension argument in §1 and the use of
independent copies and addition in §2 see also
[PR 233, AUXILIARY §2][aux] and [ALTERNATING §§4–5][alt].

[aux]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/AUXILIARY.md
[alt]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/ALTERNATING.md

## 1. Coordinates and conditional laws

Write $S$ for the left shift and $\mu$ for the parity law. Its
odd mass $p$ is positive. The 2-adic and 3-adic parts of $x_i$
must be the future and past states $X_i,Y_i$ of
[INVERSE §1](INVERSE.md). Write $C_i$ for its other coordinates,
that is all residues of modulus prime to six.

Given the strict past of the tape at zero, further conditioning
on $C_0$ does not change the law of the tape. Indeed first use
$C_0\bmod q$ at a finite modulus $q$ prime to six. The entropy
of the next $n$ symbols given this extra datum and the past is
$n$ times the corresponding one-symbol entropy. This follows by
the chain rule and stationarity, since the labels between two
dates make the two $C$ residues determine one another. But the
difference from $nh$, for entropy rate $h$, is at most $\log_2 q$.
Thus the difference vanishes for every $n$, proving conditional
independence. Use increasing moduli to get the assertion for all
of $C_0$. This proof works also in reverse with the one-sided
future starting at zero. It does not require an ergodic extension
on the extra coordinates.

Use the two rows of [TAPES §1](TAPES.md) for $l=2,3$. We write
$Z=X_0$ or $Y_0$, $R_j$ for the tape shifted to the current
clock position, and $\mathcal H_j$ for its information so far.
In the binary case the clock position is $j$, in the ternary
case the position $t_j$ of the $j$-th previous odd, with
$t_0=0$. Write $\nu_r$ for the conditional law of $Z$ given
$\mathcal H_0$ at tape $r$. These laws are almost surely
nonatomic by [INVERSE (4)–(5)](INVERSE.md).

Two facts will be used repeatedly. Given $\mathcal H_j$, the law
of $Z(R_j)$ is $\nu_{R_j}$. The same is true after adjoining
$C_0$, by the preceding independence and invertibility on the
extra coordinates. In reverse, split on $t_j$ as in TAPES (2).
Also, given this information, the next $m$ digits of $Z$, above
its already known $j$ digits, are an affine image of
$Z(R_j)\bmod l^m$ with a known unit multiplier. These follow
from the exact two affine identities in TAPES §2.

## 2. A small conditional Fourier spectrum

For any $\epsilon,\delta>0$, at almost every tape $r$ and all
sufficiently large $L$, the following holds. Write $P_r(z)$ for
the cell masses of $\nu_r$ modulo $l^L$. For **any** complex
weights $|\eta(z)|\le P_r(z)$,

$$
 \#\left\{u\bmod l^L\ \middle|\
     \left|\sum_z \eta(z)\exp(2\pi i u z/l^L)\right|\ge\delta
      \right\}\le l^{\epsilon L}.                              \tag{2}
$$

We give details since a single use of Parseval on the original
measure does not give this exponent.

Choose $0<\beta<1/10$ small in terms of $\epsilon$, and take
a fixed large block length $m$, $s=\lfloor\beta m\rfloor\ge1$.
Call a tape good when the largest cell mass of $\nu_r\bmod l^s$
is at most $1/2$. By nonatomicity take $m$ so large that the
exceptional measure is below $p\beta^2$. By Birkhoff, along
almost every tape the upper fraction of exceptions at positions
$R_j$ is at most $\beta^2$. For the ternary row restrict the
ordinary reverse shift to odd positions, which have density $p$.

Take $k$ independent samples of the tape conditional on the
**same** information $\mathcal H_0$ at $r$. At a position $j$,
reveal all $k$ histories through $\mathcal H_j$. The $k$ next
blocks of length $m$ are conditionally independent. Call the
position good if at least half the current tapes are good.
This is known from the histories. At each good tape the law
of the next block has all masses modulo $l^s$ at most $1/2$,
since its affine transformation is a unit permutation at every
level. At each character modulo $l^m$ of order at least $l^s$
its Fourier coefficient has modulus at most some fixed
$\rho<1$. Indeed equality would put the law in one coset of
the kernel, hence one cell modulo $l^s$. Use compactness and
the finite number of characters.

Choose a fixed $k$ large enough that $\rho^{k/2}\le l^{-m}$.
At any good position the probability of any prescribed next
block of the **sum** of the $k$ states is at most
$l^{-m+s}$. Fourier inversion gives this by counting the
$l^{s-1}$ characters of smaller order trivially. The carry
from the earlier digits is known.

For almost every initial history and almost every sampled
$k$-tuple, the upper fraction of bad positions is at most
$2\beta^2$, by applying the preceding Birkhoff conclusion to
each marginal. Hence for all large $L$ some alignment of
disjoint $m$-blocks in the first $L$ digits has at least
$(1-3\beta^2)(L/m-2)$ good blocks. For each alignment the
probability of having at least this many good blocks **and**
a prescribed sum modulo $l^L$ is bounded by

$$
                  l^{-(m-s)(1-3\beta^2)(L/m-2)} .
$$

Indeed for each successive block multiply its target indicator
by $l^{m-s}$ when the position is good and leave it alone
otherwise. The conditional mean of the factor is at most one.
The target for that block is fixed by the prescribed sum.

The contribution of tuples meeting the alignment condition thus
has mass per sum cell at most $l^{-(1-\epsilon/2)L}$ for large
$L$, on summing over $m$ alignments and taking $\beta$ small.
The remaining tuples have total conditional mass tending to zero.
Weight each sample by $\eta(z)/P_r(z)$ on its occupied cell,
using zero on empty cells. The distribution of the weighted
sum now represents the $k$-fold convolution of $\eta$, with the
same bounds on the absolute contributions. At every frequency
in (2) its Fourier coefficient has modulus at least $\delta^k$,
so the contribution of tuples meeting the condition has modulus
at least $\delta^k/2$ eventually. Parseval bounds the number
of such frequencies by $4\delta^{-2k}l^{\epsilon L/2}$. This
proves (2).

The same proof works when the $k$ samples are taken under the
unconditional law, with independent starting histories. In
particular the unconditional state law has the same bound on
large Fourier coefficients.

## 3. Avoiding a sparse set of frequencies

Here $l\in\{2,3\}$, $c=3$ for $l=2$ and $c=2$ for $l=3$.
Let

$$
 P(n)=\sum_{i=1}^d h_i u_i^{-n},
$$

where the $u_i$ are distinct positive integers prime to $l$
and the $h_i$ are nonzero integers. We consider frequencies

$$
                    c^{-Q_n} P(n)\pmod {l^L}                   \tag{3}
$$

along nondecreasing integer sequences $Q_n$ of at most linear
growth. The sequences used below can vary with $L$, on deleting
a finite initial part, but have a common bound on
$\limsup_n Q_n/n$ and are nonnegative. Write $\overline d$
for upper density in $n$.

**Claim.** There is $\epsilon>0$ and an unbounded sequence of
levels $L$ on which the upper density of visits in (3) to any
sets $E_L$ of size at most $l^{\epsilon L}$ tends to zero.
When $P$ is constant assume also that the upper fraction of
positions in long constant runs of $Q_n$ tends to zero
uniformly in $L$. It suffices that the upper density of
$n$ with $Q_{n+H}=Q_n$ tends uniformly to zero as $H$ grows.
The levels can be chosen independently of the path.

**One term.** If $u_1$ is a power of $c$, the exponent of $c$
is $Q_n+bn$ with $b\ge0$. Modulo $l^{L-v_l(h_1)}$, the order of
$c$ is comparable to $l^L$ as in TAPES §2. Each frequency is
therefore hit at most $O(1+N/l^L)$ times through $N$ on counting
only distinct exponents, by linear growth. If $b=0$, count at
most $H$ positions for each exponent plus the positions with
$Q_{n+H}=Q_n$. This proves the claim.

Otherwise $u_1,c$ are multiplicatively independent. We recall
the separation argument in [PR 237, CIRCLE §1][circle].
For arbitrarily large $J$ there is no relation
$c^i u_1^j\equiv1\bmod l^J$ with
$0<\max(|i|,|j|)\le l^{J/4}$. Indeed if such relations exist
at every large level, the determinant of two consecutive
relation vectors must be divisible by the order of $c$ at the
lower level. Its size is $O(l^{J/2})$, so they are proportional.
A fixed primitive vector on this line gives an $l$-adic unit
which is a positive rational different from one. Its order also
grows proportionally to $l^J$. This follows by raising to a
fixed power giving a nontrivial element of $1+l^2\mathbb Z_l$,
then successively raising to $l$ and using the binomial theorem.
This contradicts the short relations. Use $L=J+v_l(h_1)$.
Successive visits to one frequency must be separated by more
than $l^{J/4}$ in the increasing coordinate $n+Q_n$. Linear
growth proves the required bound.

**Several terms.** We give the small-value estimate needed here.
For the fixed $u_i$, let $d\ge2$ and $f(n)=\sum_i a_i u_i^{-n}$
with $a_i\in\mathbb Z_l$. If some $v_l(a_i)\le L/2$, then

$$
          \overline d\{n\mid f(n)\equiv0\bmod l^L\}
                       \ll l^{-L/(4d^2)} .                    \tag{4}
$$

Constants may depend on the fixed bases. To see this, split
$n=n_0+Mt$ with $M=(l-1)l^{K}$ for a sufficiently large fixed
$K$ depending on $d$. The distinct $z_i=u_i^{-M}$ all satisfy
$z_i\equiv1\bmod l^K$. For distinct nonnegative $t_j$ the
valuation of $\det(z_i^{t_j})$ equals

$$
 \sum_{i<j}v_l(z_i-z_j)+\sum_{i<j}v_l(t_i-t_j)
                       -\sum_{i=0}^{d-1}v_l(i!).               \tag{5}
$$

Indeed expand by the binomial theorem and Cauchy–Binet with
column indices $0\le k_1<\cdots<k_d$. The term indexed by
$0,\ldots,d-1$ has exactly (5), by the two Vandermonde formulas
for powers and binomial polynomials. For another term let
$D=\sum_i k_i-d(d-1)/2\ge1$. The determinant of powers of
$z_i-1$ is divisible as a polynomial over the integers by their
Vandermonde, leaving a homogeneous polynomial of degree $D$.
The binomial determinant, after multiplication by
$\prod_i k_i!$, is an integer polynomial divisible by the
Vandermonde in the $t_j$. These divisibilities follow by
alternation and the pairwise nonassociate prime linear factors.
Thus the excess valuation over (5) is at least
$KD-\sum_i v_l(k_i!)$. This is positive for $K>d^2+2$ since
$v_l(k!)\le k$. This proves (5).

Now if there were $d$ solutions in one progression with their
$t$ values distinct modulo $l^s$,
$s=\lfloor L/(4d^2)\rfloor$, (5) would give a determinant of
valuation below $L/2$ for large $L$. Multiplying the congruences
by its adjugate contradicts the assumed coefficient valuation.
Thus each progression uses at most $d-1$ such classes, proving
(4).

Return to (3). Discard the positions with $v_l(P(n))\ge L/3$,
of vanishing upper density by (4) at the smaller level.
Fix a positive lag $t$. At visits to $v,w\in E_L$ at both
$n,n+t$, with $s=Q_{n+t}-Q_n$, we have

$$
           v P(n+t)-c^s w P(n)\equiv0\bmod l^L .
$$

For bounded $s$ this is covered by (4). Some coefficient has
valuation at most $L/3+O_t(1)$ since the differences of
$v u_i^{-t}-c^s w$ for two indices are $v$ times fixed nonzero
rationals and $v_l(v)<L/3$. The exceptional positions with
$s>H$ have upper density $O(t/H)$ by summing increments and
using linear growth. Sum (4) over the pairs and $s\le H$,
take $\epsilon<1/(10d^2)$, then send $L$ and then $H$ to
infinity. The upper density of two visits at distance $t$ tends
to zero. This holds for every fixed $t$, so the upper density of
visits tends to zero by counting positions in blocks of each
fixed length and then increasing the length. This proves the claim.

## 4. Proof of the joint theorem

Fix nonzero integer Fourier coefficients $h_b$ on a nonempty
subset of the indicated bases. If some active base is even,
take $l=2$. Otherwise take $l=3$. Let
$A=\max_b v_l(b)\ge1$. For the bases achieving this maximum
write $b=l^A u_b$ and set

$$
                 P(n)=\sum_{v_l(b)=A} h_b u_b^{-n}.
$$

The Chinese remainder theorem writes the character of (1) as
the product of
$\chi_{An}(P(n)Z)$, in the notation of TAPES, and characters on
the other coordinates and lower $l$-powers. For fixed $L$ and
all large $n$ the latter factors are known at
$\mathcal H_{An-L}$ after adjoining $C_0$. In the binary case
the other coordinates include $Y_0$ from the past. In the
ternary case there is no active binary coordinate. Any prescribed
weight of modulus at most one using only $C_0$ is also known.

Put $j=An-L$. By the affine identities in TAPES §2, the
conditional expectation of the leading factor has modulus

$$
        F_L(R_j,g_jP(n)),\qquad
 F_L(r,u)=\left|\int\chi_L(u z)\,d\nu_r(z)\right|,              \tag{6}
$$

where $g_j=3^{-Q_j}$ in the binary row with $Q_j$ the count of
ones through the first $j$ symbols, and $g_j=2^{t_j}$ in the
ternary row. Subtracting the conditional expectation of the
weighted test has vanishing almost sure Cesàro contribution,
for each fixed $L$. Indeed the full product is measurable at
$\mathcal H_{An}$ with $C_0$ adjoined, so splitting $n$ into
residue classes modulo $L+1$ gives bounded martingale differences
as in TAPES §4.

We show that the expectation of the upper Cesàro limit in (6)
tends to zero along the levels of §3. Fix $\delta>0$ and take
$E_L(r)=\{u\mid F_L(r,u)\ge\delta\}$. Almost everywhere these
sets eventually meet the size bound in §3 by (2).

**Binary row.** For fixed $L$ the average in (6) has an almost
sure limit. The state of the tape and the group multiplier evolve
by the $A$-th power of the measure preserving skew product in
TAPES §3. One can include a cyclic counter for $n$, since
$P(n)\bmod2^L$ is periodic. The finite group and counter carry
uniform measure. Birkhoff applies to each fixed initial phase
and hence also after the finite starting offset in $j$. Thus the
expectation of the limit is the limit of the averaged expectations.

In the expectation at each $n$ shift the tape to
$r=S^{An-L}e$. It has law $\mu$. At this fixed endpoint tape
the frequency is now (3) with $Q_n$ the count in the
$An-L$ positions strictly **before** zero in $r$. These counts
are nondecreasing with a linear bound. For the possible constant
$P$, the upper density with $Q_{n+H}=Q_n$ is at most
$A\mu\{e_0=\cdots=e_{AH-1}=0\}$ for typical $r$, by counting
in the whole reverse shift rather than only every $A$-th
position. This bound is simultaneous in $L,H$ and tends to
zero as $H\to\infty$ since $p>0$ and the parity law is ergodic.
Apply §3 for almost every $r$ to the sets $E_L(r)$. More
explicitly, for each $L$ the upper limit of the averaged
expectations is bounded by $\delta$ plus the integral of the
upper visit density, by reverse Fatou for bounded variables.
That integral tends to zero by dominated convergence.

**Ternary row.** First work under the conditional parity law
at an odd origin, and allow a fixed multiplier $2^{-s}$,
$s\ge0$, and any fixed integer offset in $j=An-L$.
The shift to the previous odd preserves this law. This follows
by splitting into gaps and shifting each piece to its other
end, since both previous and next odds exist almost surely.
The shift combined with multiplying the group element by
$2^{-\text{gap}}$ preserves its product with uniform measure
on the finite unit group. The same Birkhoff and counter argument
therefore gives an almost sure limit at each fixed $L$.

Now in the expectation at $n$, shift to this previous odd of
index $j$. At the resulting tape $r$ with the same conditional
law, (3) uses $Q_n=s$ plus the number of ordinary dates from
zero to the $j$-th **next** odd. The numbers are strictly
increasing and $Q_n/n\to A/p$ almost surely by Birkhoff on
the original tape. Hence §3 and the same bounded convergence
argument apply.

For an unrestricted origin split on $t_1=-s$, $s\ge1$.
The shifted tape $S^{-s}e$ on this event has a subprobability
law dominated by $p$ times the odd-origin law, by stationarity.
For $j\ge1$ we are back in the preceding calculation with a
fixed extra multiplier $2^{-s}$ and the index reduced by one.
Sum first over $s$ up to a fixed cutoff and then let the cutoff
increase. The contribution of the omitted events is at most
their probability, tending to zero.

Let $\delta$ decrease to zero in both arguments. For each
fixed Fourier test the absolute upper limit of its weighted
averages is bounded almost surely by the upper limit of the
averages of (6), simultaneously for the countably many levels
used. Its expectation is therefore zero. This proves the
character assertion. By the uniform distribution criterion
and approximation of intervals as in TAPES, this gives (1)
and the stated weighted version.

## 5. Ordinary interpretation

Consider positive shortcut segments whose parity-window laws
converge to a stationary ergodic law of positive entropy.
For any fixed finite list of bases from the theorem and fixed
list of digit words, average the indicator of seeing the words
at the same positions among the first $D$ positions from the
units ends. For each fixed tolerance,

$$
 \lim_{D\to\infty}\ \limsup_{\text{segments}}
   \Pr_{\text{uniform date}}\{\text{frequency differs from the
               product of fair frequencies by more than the tolerance}\}
   =0.                                                         \tag{7}
$$

For this formulation suppose also that the finite residue
window laws converge, so the full profinite process has a
limiting law. Indeed the joint limit satisfies the hypotheses
by the exact recurrence and stationarity. Fixed $D$ tests use
only finitely many residues. Apply the almost sure result in
that law and bounded convergence. This argument alone does not
assert uniformity over a family of different extension laws.

One can remove the extra residue convergence assumption in
(7). For each fixed $q$ prime to six, the law of $C_0\bmod q$
need not be specified in advance, but a uniform argument is
needed since the test moduli grow with $D$. For a fixed
nonconstant character, the conditional-expectation subtraction
in §4 costs at most $O_L(D^{-1/2})$ in mean absolute value
over the first $D$ positions. This follows by orthogonality on
the same residue classes and boundedness. The other bound
averages (6), whose expectation depends **only** on the common
parity law. It tends to zero on taking first $D\to\infty$ and
then the indicated levels $L\to\infty$. Thus the mean absolute
character averages tend to zero uniformly over all stationary
extensions. For any fixed box, approximate its indicator from
above and below by trigonometric polynomials with arbitrarily
small integral gap. The bound for each such polynomial is
uniform. Finally for fixed $D$ every subsequential limit of the
finite test probabilities is obtained on some stationary
extension, by compactness of the profinite path space and
negligible boundary effects. This proves (7) as stated using
only convergence of the parity-window laws.

The depth limit here comes **after** the segment limit. No rate
of empirical parity convergence or growth restriction on the
states is required. The theorem gives no conclusion at the full
height of a specified integer or with $D$ chosen to grow
arbitrarily fast along the segments.
