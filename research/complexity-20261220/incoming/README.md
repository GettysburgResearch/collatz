# Increment of the best incoming intercept

**PROPOSED.** The main result is an elementary exact limit for an inverse
optimization on the trit table. It counts escape components with explicit
weights that require no density theorem. Its vanishing is open. Extra
positive cycles are invisible to this particular limit.

**Stronger form.** [The product test](PRODUCT.md) uses the same finite
tables to detect **both** obstructions. The target limit is exactly
$4/3$ if and only if every positive orbit reaches 1.

**Exact family.** [The signed test](SIGNED.md) decides all smaller
meetings of bounded odd count and unrestricted time after a long
odd run, for every suffix satisfying $12h\le v_2(x+1)-1$. It also decides
which launches still maximize the intercept in this window.
[The savings theorem](SAVINGS.md) gives a sharp
$\Theta(h^{-1/2})$ proportion surviving and a mean
$\Theta(\sqrt h)$ saving in the initial run by relating signed
collisions to Leen's synchronization estimate.

**Complexity.** [The streaming lower bound](STREAM.md) shows that deciding a
specified one-step saving from the observed suffix needs linear
memory in a deterministic, chronological, single pass. It also
yields a linear lower bound on passes times state bits, even with
nondeterministic acceptance. The same bounds hold for the
ordinary binary-input decision $T^h(B)=T^h(3B+2)$ on an
$(h+1)$-bit positive integer, in either bit order. The
larger disjunction over all possible savings remains open in
this model.

**Time on one tape.** [The crossing argument](TAPE.md)
gives a tight $\Theta(n^2)$ worst-case time for computing
$T^{n-1}(B)$ from an n-bit positive integer on a one-head
single-tape machine. It covers even estimates of the odd count or output
bit length with additive error at most $\epsilon n$ for some
absolute $\epsilon>0$. Random-access time and bounded-error algorithms
are outside this argument. These notes are proposals for review.

The starting point is [Banthia's use of competing short incoming
histories](../sources/cycles/README.md). We let the depth go to infinity,
compare at the real multiplier $3$ and optimize over arrivals with exactly
the same number of odd departures. The score here is the affine intercept.
The [maximum gain](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/INVERSE.md)
and [class motion](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/bridge/MOTION.md)
of PR #244, and the [harmonic flux](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md)
and [record recursion](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/MINIMA.md)
of PR #246 motivate the question. We reprove the ingredients used below.
No numerical period estimate enters.

## 1. The finite test

Use the usual shortcut $T$ and work on positive odd units
$x$ (meaning $3\nmid x$) with
$Sx=(3x+1)/2^{a(x)}$, $a(x)=v_2(3x+1)$. Every positive integer
orbit enters these states after stripping factors of two and making
one odd return. Write $x_j=S^j x$, $A_j=\sum_{l<j} a(x_l)$ and
$g_j=3^j/2^{A_j}$. For an odd unit $y$, define

$$
 V_n(y)=\max_{S^n x=y}\{y-g_n(x)x\},\qquad V_0=0,\qquad
 M_n(y)=V_n(y)-V_{n-1}(y).
$$

All maxima use only positive odd units. For a last inverse step write
$B_a y=(2^a y-1)/3$. Exact recursion gives

$$
 V_n(y)=\max_{a\ge1\,:\ B_a y\ \mathrm{a\ unit\ integer}}
                \frac{1+3V_{n-1}(B_a y)}{2^a}.                     \tag{1}
$$

One can tabulate $V_n$ on units modulo $3^{n+1}$.
Only $a\le n+4$ need be tried. Indeed one of $a=1,2$ gives
an integer and increasing it by two replaces a multiple of three
by four times itself plus one. Thus at least $1/16$ is available.
Induction gives $V_{n-1}\le (3/2)^{n-1}-1$, so for $a>n+4$
the candidate is less than $1/16$. The trit dependence in (1)
follows by induction. The maximizing launch is unique since
odd $x$ is determined by $x/2^{A_n}$.

Let $I_n$ contain the odd units in $[1,2\cdot3^{n+1})$, one lift
per unit class. Merge escaping launches into components $C$ by
eventual intersection, allowing different odd times. Define

$$
 D(x)=1-\prod_{j\ge0}\frac{3x_j}{3x_j+1}
          \quad\text{for an escaping launch }x,\qquad
 D_C=\sup_{x\in C}D(x).
$$

**Theorem.** For the finite tables (1),

$$
 \boxed{\quad
 \lim_{n\to\infty}\sum_{y\in I_n}\frac{M_n(y)}{y}
                 =\sum_C D_C<\infty .\quad}                         \tag{2}
$$

Every summand on the left is positive. Every escaping component
has $D_C>0$. Thus even a subsequence tending to zero suffices to
exclude escape. This also gives a lower bound on the entire tail
of the finite tests from any fixed escaping input. Formula (2)
uses the **largest correction** in each component, independent of
how common that component may be among starting integers.

## 2. Adjacent optimizers and a discrete jump

Write $X_n$ for the winning launch at $y$, $a_n=A_n(X_n)$ and
$G_n=3^n2^{-a_n}$. Take $X_0=y,a_0=0$. Prepend a unit step
of gap at most four to the previous optimizer. Conversely remove
the first step of the new optimizer. These two comparisons give

$$
 \frac{G_{n-1}}{16}\le M_n\le\frac{G_n}3,\qquad
 \frac{M_n}{G_{n-1}}=X_{n-1}-3\cdot 2^{a_{n-1}-a_n}X_n.           \tag{3}
$$

In the upper bound, equality holds exactly when $S X_n=X_{n-1}$.
For $b=a_n-a_{n-1}\ge0$, (3) says the positive integer
$2^b X_{n-1}-3X_n$ is at most one. Hence it equals one,
$b\ge1$ by parity, $S X_n=X_{n-1}$, and $b\le4$ by the lower
bound. Otherwise put $r=-b\ge1$. The only other possibility is

$$
        X_{n-1}=3\cdot2^r X_n+c,\qquad
           0<c<2^r,\quad c\ \text{odd},\quad 3\nmid c.             \tag{4}
$$

This switch really occurs. At $y=19$ the winners at depths four
and three are 59 and 709. Here $r=2,c=1$. A succession of maxima
cannot in general be read as one trajectory.

## 3. A sparse launch bound

Here is a short packing argument used twice below. In $[X,2X)$
with $X=2^l$ let $m=\min(l,n)$, and take any set of odd
launches whose endpoints after $n$ odd returns are pairwise
distinct. Its size is
$O(X 2^{-\delta m})$ for some absolute $\delta>0$.

Indeed the first $m$ shortcut parities are in bijection with the
residues modulo $2^m$. Toggling the next input bit toggles the next
parity by an odd multiplier. The starts with at least $3m/5$
ones therefore satisfy the bound by the binomial estimate. For
the others the endpoint after $m$ shortcuts is at most

$$
       2X(3^{3/5}/2)^m+(3/2)^m
                 \ll X 2^{-\delta' m}
$$

for some $\delta'>0$. The additive term follows by applying
the largest possible multiplier $3/2$ at every step to the
accumulated intercept. At a fixed count $q$ of ones, the odd
part of this endpoint is $S^q x$, so these endpoints are
distinct since $q\le n$. The $m+1$ possible counts are absorbed
by a smaller $\delta$.

One can also use $m=l$ whenever the endpoints are distinct at
**every** equal odd depth. Such a set has finite reciprocal sum,
bounded absolutely by summing the octaves. The odd states of a
single escaping ray have this property since none repeats.

For the winners $X_n(y)$, $y\in I_n$, the first version gives
a uniform bound for every $K\ge1$,

$$
       \sum_{y\in I_n:\ X_n(y)\ge K}1/X_n(y)
                      \ll K^{-\epsilon}                           \tag{5}
$$

with some absolute $\epsilon>0$. For $l\le n$ sum the geometric
bound for $l\ge\lfloor\log_2 K\rfloor$. For $n<l\le4n$
the cost is $O(n2^{-\delta n})$ and this range matters only if
$\log_2 K\le 4n+1$. For $l>4n$ use at most $3^{n+1}$ targets,
giving $O(3^n/\max(K,2^{4n}))$. All three terms save powers of $K$.
By (3) and $G_n X_n\le y$ the same bound applies to the sum of
$M_n/y$ over this tail.

## 4. The two-sided limit on an escaping component

On an escape put $H(x)=x/(1-D(x))$. This is finite by the
reciprocal sum in §3. The following identities are immediate from
the product and telescoping,

$$
 H(S^j x)=g_j H(x),\quad
 D(x)-D(Sx)=\frac1{3H(x)},\quad
 D(x)=\frac13\sum_{j\ge0}\frac1{H(S^j x)}.                         \tag{6}
$$

Partition a component into classes by intersection at equal odd
depth. The induced shift is injective by definition and surjective
by existence of a unit predecessor. A periodic class would imply
repetition of an ordinary state on an escaping orbit. Any two
classes in the component are related by an integer shift since
the two trajectories meet. Thus we can number the classes
$C_i$, $i\in\mathbb Z$, with $S C_i\subset C_{i+1}$.
Corrected heights within a class differ by powers of two by (6).

Put $m_i=\min_{C_i}H(x)$, attained because $H(x)\ge x$.
Choosing one minimizer per class, even across all components,
gives pairwise distinct endpoints at every equal odd depth.
Consequently $\sum_{C,i}1/m_i<\infty$ by §3. In one component
write $D_i=\sup_{x\in C_i}D(x)$. Then

$$
       0<D_i\le\frac13\sum_{j\ge i}\frac1{m_j},\qquad
       D_i\ge D_{i+1}.
$$

For the second assertion prepend a unit step. In particular $D_i$
tends to zero to the right and to $D_C$ to the left.

**Strictness and attainment.** If $D_i>D_{i+1}$ then (6) confines
all sufficiently close competitors for $D_i$ to bounded $H(x)$,
so a maximum occurs. The maximum is unique since equality of
$x/H(x)$ would make the two odd launches differ by a power of
two. Prepending one unit step to this maximizer makes
$D_{i-1}>D_i$. There are strict steps arbitrarily far to the
right by positivity and the zero limit. Thus every step is strict
and every maximum is attained. Write its launch as $z_i$ and
$d_i=D_i-D_{i+1}>0$.

Fix any $x\in C_i$ and $y=S^n x$. For every $u$ with $S^n u=y$,

$$
      1-\frac{g_n(u)u}{y}
              =\frac{D(u)-D(y)}{1-D(y)}.                           \tag{7}
$$

Eventually $z_i$ reaches $y$ in $n$ steps since $z_i$ and $x$
meet at equal depth. Likewise $z_{i+1}$ reaches it in $n-1$
steps. Therefore for all sufficiently large n,

$$
 X_n(y)=z_i,\quad X_{n-1}(y)=z_{i+1},\qquad
 \frac{M_n(y)}y=\frac{d_i}{1-D(y)}\longrightarrow d_i.              \tag{8}
$$

These endpoints are in $I_n$ eventually because
$Sx+1\le(3/2)(x+1)$. In particular the dichotomy of §2 applies
to $z_i,z_{i+1}$. The ratio $H(z_{i+1})/H(z_i)$ is either
$3/2^b$ along a genuine step of gap $1\le b\le4$, or at least
six at a switch (4).

## 5. Passing to the limit

Index the sum on the left of (2) by its winning launches, giving
zero to unused odd units. For a fixed launch with a bounded orbit,
only finitely many endpoints are possible. At any fixed $y$,
$M_n(y)\to0$ since $V_n(y)$ increases and is bounded by $y$.
For a fixed unbounded launch the orbit escapes by determinism.
Equation (8) gives its limiting entry, $d_i$ if it is $z_i$,
zero otherwise. Now (5) justifies passage in sum norm. Summing
the $d_i$ telescopes to (2).

In particular the sorted entries converge in sum norm to the
sorted $d_i$ over all components, with zero padding as necessary.
For finite lists this follows by uncrossing pairs in absolute
distance, and truncation proves the summable case. Thus the
maximum alone detects escape as well.

## 6. The quantitative obstacle

Although (2) has a positive limit on any escape, the **uniform**
mean of the increments decays exponentially. Let $Y$ be uniform
on the units modulo $3^{n+1}$. For $1<s<2$,

$$
 \mathbb E M_n(Y)^s\le
       3^{-s}\left(\frac{3^{s-1}}{2^s-1}\right)^n.                 \tag{9}
$$

Indeed a given inverse word of n positive gaps totaling t is legal
with unit launch on exactly two unit classes modulo $3^{n+1}$.
At each inverse step integrality fixes one trit and the next map
of the remaining trits is bijective. Equivalently, composing the
forward affine maps modulo $3^{n+1}$ sends the two starting unit
classes modulo three to two distinct unit endpoints. The word has
probability $3^{-n}$. Sum its $s$-power gain over all words and use
(3). The base is strictly below one by strict convexity of
$(s-1)\log 3-\log(2^s-1)$ with zeros at 1 and 2.

For instance, for $s=3/2$, put
$\lambda=\sqrt3/(2^{3/2}-1)<1$. Hölder's inequality and
$\sum_{y\ge L} y^{-3}\ll L^{-2}$ bound the part of (2) from
$y\ge L$ by $O((3^{n}\lambda^n/L)^{2/3})$. Thus the large-lift
part goes to zero whenever $L/(3\lambda)^n\to\infty$. A
distinguished escaping endpoint from a fixed launch can lie
far below that range. The open step is to bound the increments
at **small** positive representatives. An unweighted mean bound
like (9) cannot by itself supply that estimate.


## 7. Bounded checks

Run `python3 check_incoming.py` here, or add `--depth 12`.
The [checker](check_incoming.py) maintains exact dyadic intercepts,
decodes and runs every maximizing launch back to its stated endpoint,
compares with direct inverse enumeration through depth four and tests
(3) and (4). The positive sums use outward rounding on each row.

| Depth | Unit rows | Switches | Distinct $(r,c)$ | Enclosure for (2) at this depth |
|---:|---:|---:|---:|---:|
| 4 | 162 | 8 | 1 | [0.299175946427, 0.299175946589] |
| 8 | 13,122 | 1,128 | 3 | [0.256054129115, 0.256054142237] |
| 12 | 1,062,882 | 98,748 | 15 | [0.241093491926, 0.241094554808] |

At depth twelve, 80,172 switches have $(r,c)=(2,1)$ but four
already have $(r,c)=(9,325)$. These are finite checks only.
We infer neither monotonicity nor decay from this sample.
