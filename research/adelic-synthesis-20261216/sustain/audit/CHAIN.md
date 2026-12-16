# Arithmetic and scope checks for the finite comparison

**Internal reconstruction.** The claims below remain **PROPOSED**.
These are author-side checks for exploration, without independent
peer-review credit, integration status or a verdict on any later head.
All source identifiers in the table are for
[PR #244 at 9f51154366aa4470b9317cca6fe4459f12c99cb0](https://github.com/GettysburgResearch/collatz/tree/9f51154366aa4470b9317cca6fe4459f12c99cb0/research/adelic-synthesis-20261216)
under the common path prefix
**research/adelic-synthesis-20261216/**.
Section numbers and formulas identify claims within each file.

| Source path | Claim checked | Boundary |
| --- | --- | --- |
| powers/CONTINUATION.md | §§1–2, rational Hankel independence | Nonrepetition enters at the final contradiction. A short dependence first gives an actual periodic tail. |
| RIGIDITY.md | §§1–4, (1)–(3) | The integer step uses characteristic zero. A residue recurrence alone does not yield a periodic tail. |
| BUDGET.md | §§1–3, (1)–(2), exact prefix restriction of §4 | Tests of one integer sum matrix suffice. No global rational fit is constructed. |
| PROFILE.md | §§1–4, (2)–(4) | A single determinant counts each depth once. |
| rank/WRAPPED.md | §§2–7, (1)–(8) | Integer sums are retained across wraps. The improvement uses small ranks relative to the tested width. |
| CYCLE.md | §§1–3, (1)–(3) | Pair coverage does not force a single common order for all clocks. |
| CYCLE_THREE_CLOCK.md | §§1–2, pointwise target and example | The target is **REFUTED** only on one cube. The pinned copy has damaged mathematical markup. |
| FLOOR.md and adelic/ANCHOR.md | Floor §§1–2, (1), and the elementary lcm bound of Anchor §2 | Actual layers include all prime-power depths. No radical estimate is assumed. |
| ARRIVAL.md | Initial local lemma and error count | A prime at one arrival can force local high rank. |
| README.md | “What survives the comparison” and the two open alternatives | The finite comparisons leave both escape and nontrivial periodicity **OPEN**. |

No arithmetic contradiction was found in this finite chain as scoped.
The checks below isolate points where a stronger inference would fail.
The external moving-forms and tensor-price results, uses of other
research heads and the applications to their distinct notions of rank
were outside this reconstruction.

## 1. Exact continuation from a rational dependence

Write $2x_{t+1}=3^{u_t}x_t+u_t$ for the positive ordinary shortcut
map, with $u_t=x_t\bmod2$. With M terms and R columns, trimming the
kernel to indices $h,\ldots,h+d$ gives $M-R+1$ equations, so
$L=M-R+1+d$ available terms, beginning at $x_h$. Positivity eliminates
$d=0$. The extended recurrence is invertible because both end
coefficients are nonzero. The two branch factors have a common shift
space of dimension at most $d+1$, including constants. Their product
has shift dimension at most $(d+1)(d+2)/2$ and vanishes at $L-1$
consecutive dates. The hypothesis $M-R\ge R(R+1)/2$ suffices since
$d\le R-1$. Thus the product vanishes on the whole two-sided extension.

This does not immediately make either factor identically zero. For
example the two-cycle alternates branches. Pass to each residue class
modulo an exponent P of the torsion subgroup of the finitely generated
multiplicative group of nonzero characteristic roots. After taking
P-th powers, the resulting group is free abelian. Its group algebra
over polynomials in time is a domain. The evaluation map is injective
by independence of distinct polynomial-exponential sequences, so one
branch factor vanishes throughout each class. Ties need only be resolved
consistently within a class. Hence the P-step multiplier is
$A=3^q/2^P\ne1$, including the all-even word, and the P-step
inhomogeneous term is periodic. The minimal polynomial divides
$(z^P-1)(z^P-A)$. Both factors have rational coefficients and no common
root. The corresponding monic divisors Q and H have degrees e and f
with $e+f\le d$.

For $w_t=Q(S)y_t$, the values $2^tw_t$ at $0\le t<L-e$ are
integers, since Q divides $z^P-1$ integrally. The monic divisor
$2^f H(z/2)$ of $z^P-3^q$ is integral and has odd constant term.
If $f>0$, divisibility of the last f of those integers by $2^{L-e-f}$
therefore propagates backwards through the available interval. For
$0\le t<f$, the exponent in the desired strict comparison is
$$
  L-e-f-t-(h+t+2e)-\log_2 x_0
  =M-\log_2 x_0-(R-1-d+h+3e+f+2t).
$$
The parenthesis is at most $3R-5$, using $t\le f-1$,
$e+f\le d$ and $h+d\le R-1$. In particular the printed $7R$ slack
is sufficient. Since $|w_t|\le 2^{h+t+2e}x_0$, these f values
vanish, and invertibility gives $w=0$. At $f=0$ the minimal
polynomial already divides Q. The case $Q=1$ would force all y to
vanish. Otherwise Q propagates integrality, and $Q\mid z^P-1$
gives a periodic sequence. Of the two affine outputs on an integer
exactly one is integral, hence this is the actual future from $x_h$.
Reducing Q modulo 2 yields a binary register with at most $2^e$
states. Equal infinite bit words imply equality of ordinary launches
by subtraction modulo $2^k$ for every k. These steps give the period
bound without first assuming nonrepetition.

## 2. The recurrence after failures

For list length $l=r+1$, the annihilating coefficient spaces have
dimensions at least $l-r_1$ and $l-r_2$, both positive. Sort leading
degrees and multiply the first basis by the initial second vector,
then the last first vector by every remaining second vector. The
$2l-1-r_1-r_2$ distinct degrees give independent products. Only
$r_3$ third vectors survive contraction. Thus the sum matrix has
rank at most $r_1+r_2+r_3$. For the initial consecutive lists, each
position and third index has probability $O(n^{-2})$ of hitting a
specified cell under the two random translations, and each miss
eliminates at most one third index for that position. This gives
$O(l^2\epsilon n)$ bad dates, with the offset and trimming loss
bounded by $n/32+r$ at the left end. This is enough room for
$[n/10,9n/10]$ in the stated size range.

For $F_t=(x_t,\ldots,x_{t+d-1})^{\mathsf T}$ and invertible
companion T put $Y_t=T^{-t}F_t$. The difference
$F_{t+h}-T^h F_t$ is $T^{t+h}(Y_{t+h}-Y_t)$, which vanishes
exactly at equality of the normalized states. A single separating
functional exists by extending to an infinite field. The required
$2d$ or fewer shifts act on the third leg alone, so restricting
to the union of their third indices preserves the local clean-box
hypothesis. With $I=[n/8,3n/4]\cap\mathbb Z$ and $h\le n/32$,
all increments of the disagreement count involve only the above
interior recurrence dates.

In the signed progression test the sign points from the chosen t
toward the longer side of I. The positive displacements visit dates
in I since their size is at most $4n/1000$. For each of fewer than
$2l$ distinct positive displacements, the step gives an injection
into the dates. For U nonzeros this gives collision probability
$O(l^2U/n)$. The $O(r^4\epsilon n/U)$ error probability uses
$O(r\epsilon n^3)$ derived failures, $O(l^3)$ sites and
$\gg U n^2$ possible initial choices, with multiplicity at most
two at fixed step. The triangular tensor test requires only a common
pivot among the three annihilators. On the product support one has
$a,b\ge z\ge e$, so the relation $a+b\le2e$ permits only
$a=b=e=z$.

To check the averaging after the gap argument, if all lags through
$\lfloor n/32\rfloor$ have at most D disagreements, each longer
positive lag inside I has at most $40D$ disagreements by splitting
it into short lags. Each translated starting date stays in I while
the comparison is in use. Summing over lags and both orders gives
$O(nD)$ unequal ordered pairs. One normalized vector consequently
misses $O(D)$ dates. For Wrapped the larger $D\ll\delta n/l$
is acceptable because each correct vector supplies d consecutive
values. Distinct components require at least d missing starts
between them. Thus the largest run has length at least
$$
       \frac{n/2}{1+C_1\delta n/(ld)} .
$$
This exceeds $(d+1)(d+2)/2+1$ by taking $\delta$ small and
$n/l^2$ large, uniformly down to $d=1$.

A long correct run extends the branch product, even over a
characteristic-zero extension field. Starting from an actual integer,
a wrong branch creates a dyadic denominator two. On a reduced
dyadic with positive denominator exponent either branch raises that
exponent by one. The last agreement therefore forces every intervening
branch to be correct. For the resulting ordinary interval,
$M\ge n/2$ and $\log_2 x_s\le n/16+n/6=11n/48$.
Vanishing integer minors give the rational dependence required by
§1. None of this continuation follows from a congruence in a
single finite field.

## 3. The determinant and the local rings

A wholly successful rational box is p-integral. Saturating the
three distinguished spaces separately gives direct summands over
$\mathbb Z_{(p)}$. In integral adapted coordinates the tensor
continues to vanish outside the selected coordinate slabs, so
collecting its remaining coefficients by slab gives a local
decomposition with no increase in count. For an existing residue
ring decomposition it suffices to lift the first two sets of
distinguished vectors, saturate their rational spans and use the
integral annihilators. The independent coefficient lists modulo p
supply a pivot minor invertible at depth a. This explains the
factorization bound without using field rank over a ring.

For Budget's sampling, the expected loss on $l=2r+1$ columns is
at most $l/32$. The probability of losing more than $r/2$ is at
most $l/(16r)\le3/16$. Using only half the weight and
$l-r-\lfloor r/2\rfloor\ge r/2$ gives $Wr/4\le\log|D|$ for a
nonzero determinant D. Hadamard then gives
$W\le 4(l/r)(H+\tfrac12\log l)\le12(H+\tfrac12\log l)$.
When the sum matrix bound is used on signed lists, reversing both
lag lists preserves their common step. Third-coordinate combinations
are applied only after the rational bound, so their potentially
large coefficients carry no omitted modular or height cost.

For Profile, on the first two consecutive lists thresholding
square costs at $B l^4\mu$ loses $O(n/(B l^2))$ dates.
For $U\asymp\delta n/l^2$ the entire derived list costs
$O(l^3\cdot l\mu n^3/(U n^2))=O(l^6\mu/\delta)$ in expectation.
Multilinearity selects original columns with nonzero determinant.
The distinctness of the selected columns follows from this
nonvanishing. The cost control extends to their entire box since
each possible column was charged at every lag pair.

If $s_j$ are the Smith orders of the chosen nonsingular minor, the
number below depth a is the p-torsion dimension of the column
subgroup modulo $p^a$. The subgroup lies in a span of
$r_{p,a}+b_{p,a}$ generators, where b counts spoiled columns.
The subgroup killed by p embeds into the corresponding one of the
span, whose dimension is at most this generator count. Adding
$\#\{j:s_j\ge a\}$ over depths counts $v_p(D)$ exactly.
Charging $a\log p$ separately at every a would already fail for
the one-by-one matrix $[p^2]$. Finite selections suffice before
taking a monotone supremum, so choices at distinct layers need
no compatibility.

## 4. Wrapped offsets

For $T>2l$ prime and $q/T\in[1/2000,1/1000]$, different
$v=a+b$ give disjoint pairs of possible integer sums. For each v the
split into the two sums is controlled by $d_a\le d_v$ versus
$d_a>d_v$. In 2001 consecutive residues the fractional spacing
around a full turn is at most $1/1000$. A block of at least $l/100$
choices therefore supplies at least $\lfloor l/200100\rfloor$
points to each part when $d_v/T\in[.01,.99]$, strictly above
$\lfloor l/10^6\rfloor$ for $l\ge10^6$. The short blocks and edge
residues together contribute at most $.208l+84<.22l$ light classes.
For the annihilator matrix whose least occupied sum is z, ordering
the pairs at z by increasing first offset gives distinct rows and
columns and a triangular witness of size the representation count.
Thus the annihilator injects into the light classes. This step
uses a field before the local pivot lift of §3 above.

In the triangular test only $a=b$ is needed. For a fixed nonzero
$a-e$, the residue $2q(a-e)$ is injective in q, so the collision
probability is $O(lU/n)$, allowing $U\asymp\delta n/l$. The printed
$O(l^5\mu/\delta)$ cost is valid. It can be improved by averaging
over q for the full cube as well. A date w at a position with
$D=a+b-2e\ne0$ requires $qD\equiv s(w-t)\bmod T$. For fixed t,
that determines q, and then a prescribed cell determines the
initial triple. There are $O(l^3)$ such positions with hit
probability $O(n^{-3})$ apiece. For $D=0$ there are $O(l^2)$
positions. Their hit probability is $O(1/(U n^2))$ by the original
fixed-q count, which allows wrapped displacement by a multiple of T.
The expected cost is consequently $O(l^4\mu/\delta)$ after charging
the $2d$ original reads. The initial consecutive lists already cost
$O(l^4\mu)$. This gives a **PROPOSED** cubic error threshold for
Wrapped alone. The separate [three-dimensional proof](GRID.md)
supplies a rank-dependent version.

## 5. Primitive cycles

Fix distinct primes dividing the primitive period M. The two shifts
$M/p_i,M/p_j$ have different prime orders. If no mode sees both
full prime powers, the rectangular difference vanishes on every
translate, hence also on $u_t(2x_t+1)=2x_{t+1}-x_t$. All four
$2x_t+1$ are odd, distinct and positive. Reduction modulo two
requires zero, two or four ones. Two on the same side are excluded
by positivity and two on opposite sides by distinctness. Thus every
translate has constant parity across the rectangle. This makes the
infinite parity sequence periodic with a proper period, impossible
by ordinary uniqueness in §1.

The conjugate count in Cycle can even use 3 in place of 4, since
$\binom{s}{2}/2^{s-3}\le3$ for all $s\ge3$. For k distinct primes,
the elementary bound $\pi(X)\ll X/\log X$ gives
$r\gg k^4(\log k)^2$ for large k, by summing the pairs of primes
above a small multiple of $k\log k$. As $\log M\le k\log(2r)$,
the claimed $\log M\ll r^{1/4}\sqrt{\log(2r)}$ follows separately
for $k\le r^{1/8}$ and $k>r^{1/8}$. Inverting uses
$r\ge(\log M)^4$ as the trivial case and
$\log(2r)\ll\log\log M$ otherwise. The resulting cutoff applies
to a recurrence-backed period because its actual shift dimension
is bounded by the degree of Q. A bound only on the number of binary
register states would not imply that dimension bound.

For the pinned eight-point array the signed height totals are both
460 and the signed defect totals both 554. Bits change in each
direction. This defeats the pointwise inference. The array supplies
neither all translated constraints nor a primitive cycle.

## 6. Ordinary layers and the direction of the implication

At a future minimum X of a fixed escape all subsequent states exceed
or equal X. Such minima are unbounded, and even minima are impossible.
Writing $B=\log X$ and $T_i$ for odd departure times measured in
shortcut steps, one gets $T_i\ge i$ and
$2^{T_i}\le3^i\exp(m/(3X))$ for $i\le m$ by the floor. Every
subsequent odd state is prime to six. For $1\le i<j\le m$, any
common divisor divides the positive intercept bounded by
$(j-i)3^{j-1}2^{-i}\exp(m/(3X))$. Summing its log gives
$$
 \sum_{i<j}\log\gcd(x_i,x_j)
 \le \frac{2\log3-\log2}{6}m^3+O(m^2\log(m+1)).
$$
At each p, sorting the valuations shows that all but the largest
sum to at most the sum of pairwise minima. With
$b=\log(9/2)$ and $m=\lfloor\sqrt{2B/b}\rfloor$, subtraction from
$mB$ therefore gives
$(\tfrac23\sqrt{2/b}-o(1)) B^{3/2}$ for the log lcm lower bound.
The layer weight W is exactly this log lcm. The upper scale is
$O(m(B+m))$. Also $T_m=o(n)$ and $H=O(B)$ for
$n=\lceil16\log_2 X\rceil$. Multiplying Profile (3) by
$l\asymp\sqrt B$ and dividing by W gives the asserted bounded
weighted mean saving in rank units. Counting only distinct primes
would require additional input in that argument.

At an arrival after a shortcut steps the a successive zero residues
end at the arriving odd state. Its next residue is $1/2$ for $p>3$.
A translated cube of side $l\le a+1$ beginning at sum $t+2-l$
thus has a zero lower region and a nonzero constant plane at
$l-1$. Greatest-index pivots force rank l as stated. In the count
over multiple arrivals, use **distinct arrival dates**. A failed cell
and its three local coordinates fix the starting triple, hence the
arrival date. The multiplicity is at most $l^3$. If a list were
allowed repeated copies of one arrival the counting statement would
be false. This local argument is a lower bound, so it supplies no
low-rank representation of the full cube.

## 7. Computation and unresolved step

Local files used above were compared to the pinned GitHub blob
identifiers before replay. The following commands from the research
directory completed on this reconstruction.

| Command | Bounded checks reported |
| --- | --- |
| `python3 -B check_profile.py` | 1,296 Smith layers, 43 nonzero derived minors, 4,256 surviving rectangles |
| `python3 -B rank/check_rigidity.py` | 1,920 scalar dates, 7,597 echelon triples, 15 rational shift tests |
| `python3 -B rank/check_wrapped.py` | Three lists of length one million, 4, 5 and 5 light classes, 19,943 arrival planes |
| `python3 -B rotation/check_three_clock.py` | One eight-point counterexample |

The checks exercise finite identities only. A complete checkout
validator, automated proof checker and all-depth computation were not
run for this note. The central missing escape implication is still
that no descent on one ordinary trajectory must produce enough
accurate modular fits on its own cube to exceed the height bound.
A structural restriction on primitive spectra leaves a separate
cycle-exclusion problem.
