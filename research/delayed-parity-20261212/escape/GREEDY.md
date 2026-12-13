# A basis ordered by real size sharpens the parity bounds

**Prior result.** See [PRIOR](PRIOR.md) for the closely
related approach in [rStation 173](https://rstation.ai/problems/collatz/papers/173)
and [HORIZON](HORIZON.md) for the explicit descent coefficient
obtained here.

**PROPOSED written results.** The key is that on a high segment
the affine corrections can be cut into terms of smaller
exponential size than the initial value. A basis chosen by
increasing real size then permits a simultaneous change of
coordinates at the binary place. We pay for every reference
location at most once. This gives an alternative to the
primitive polynomial relations of [HEIGHT_COST](HEIGHT_COST.md)
with stronger constants and a shorter arithmetic proof.

We use the classical rational S-adic Subspace Theorem,
the S-unit equation theorem as in [TILES §3](TILES.md),
and the elementary decompositions in
[COMPLEXITY §§2–3](COMPLEXITY.md),
[HEIGHT_COST §4](HEIGHT_COST.md) and
[PATCHES §§2–3](PATCHES.md). No recent preprint is used.
The thresholds are ineffective. The conclusions still permit
irregular escapes and do not exclude cycles.

## 1. Consequences

Use the positive shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$,
and $\gamma=\log_2 3$. Write $p_N(n)$ for the number of
distinct n-blocks among the first N departure parities.

**Height.** Fix $B,D\ge0$ and suppose $x_0\le2^{Bn}$ and
$p_N(n)\le Dn$ with $N\ge n$. Uniformly as $n\to\infty$,
$$
       \boxed{\quad
        \max_{i\le N-n}\frac{\log_2 x_i}{n}
           \le \gamma B+\gamma(\gamma-1)D+o(1).
         \quad}                                                   \tag{1}
$$
The coefficient of D is about $0.927$. One may add
$\gamma-1$ on the right to include all dates through N.
As in [FINITE](FINITE.md), for simple paths use
$K=\lfloor\gamma B+\gamma(\gamma-1)D\rfloor+1$ in the
polynomial bound $N\le (Dn)^K+Kn$ for large n. A fixed escape
therefore has $p(n)/n\to\infty$ and $\liminf p_N(n)/n\ge
r/(\gamma(\gamma-1))$ when $N\ge n^{r+\epsilon}$ for any fixed
positive integer r and $\epsilon>0$.

For example, if the binary log of $x_N$ is
$(\gamma-1-o(1))N$ from a fixed start, then for
$n/N\to\rho\in(0,1)$ one has
$$
                      \liminf p_N(n)/N\ge(1-\rho)/\gamma.         \tag{2}
$$
Use (1) and the cost of the last n steps on a subsequence
where $p_N(n)/n$ converges, and let B decrease to zero.

**Copying with literal bits.** The test in [PATCHES §1](PATCHES.md)
now works for every
$$
                       \alpha<1/\gamma=0.63092\ldots.             \tag{3}
$$
For any fixed piece bound, an escaping tape cannot have all
aligned n-blocks built from one common reference of length
$O(n)$ and up to $\alpha n$ literal bits per block at arbitrarily
large n. Each nonliteral piece is a power of a concatenation
of boundedly many substrings of the reference, all positions
freely chosen. In PATCHES (2) for bounded instruction lists,
the improved coefficient on the total literal length is
$\gamma(\gamma-1)$.

**Rational bases.** For $a>b\ge2$ coprime take any unbounded
solution in integers of $bX_{i+1}=aX_i+d_i$, with $d_i$
in a fixed finite set of integers. Changing $\gamma$ to
$\log_b a$, (2) holds for the digit tape for every
$n/N\to\rho\in(0,1)$. In particular for the nonconstant
centered binary itineraries admitting ordinary solutions of
[the 64 to 81 equation](RATIONAL_BASE.md), the lower bound
is about $0.9464(1-\rho)$. For the three-halves digits in
RATIONAL_BASE §1 it is about $0.6309(1-\rho)$.

## 2. Shifted columns with one large leading term

Here we give the arithmetic estimate for all these applications.
Use logs to a common fixed base, and normalized local absolute
values with $|p|_p=p^{-1}$. Take S a fixed finite set of
places of the rationals including infinity. Let $S_0$ be
a subset of its finite places.

Consider sequences indexed by n, with all rational numbers
below of logarithmic height $O(n)$. Use positive rational
S-units $U_i$, nonzero labels $b_s$ integral outside S,
a nonzero integer z and a nonzero rational Z with
$$
                    Z=z+\sum_{i=1}^k U_i b_{s_i}.                 \tag{4}
$$
The numbers of unit sequences and labels are fixed and the
indices $s_i$ may repeat. Fixed rational factors, including
negative signs on individual terms, are allowed. Pass to a
subsequence with the limits $\beta_v(y)=
\lim_n n^{-1}\log |y_n|_v$ for these quantities.
Put $h(y)=\sum_{v\in S}\beta_v(y)$, which is nonnegative
for labels integral outside S. Suppose that
$$
            \beta_\infty(U_i)+\beta_\infty(b_{s_i})
                                 <\beta_\infty(z)\quad(1\le i\le k).
                                                                    \tag{5}
$$
Then
$$
      \boxed{\quad
       -\sum_{v\in S_0}\beta_v(Z)
                       \le \beta_\infty(z)+\sum_s h(b_s).
             \quad}                                               \tag{6}
$$
The sum on the right is over labels, regardless of multiplicities.
Independence of the labels is **not** an assumption.

### Monomials

As in TILES §3 extract a subsequence deciding all rational
linear relations among monomials times labels, z or 1 as
eventual equalities or eventual failures. Monomials are
products of integer powers of the $U_i$. Modulo fixed
rational multiples their group is free abelian of finite
rank l, since it is finitely generated and torsion free
by positivity. Choose lifts of a basis and write $M^a$ for
monomials in these lifts, $a\in\mathbb Z^l$. Each $U_i$
is eventually a fixed rational multiple of $M^{m_i}$ for
fixed $m_i$. As in TILES §3 the S-unit equation theorem
implies that distinct lifted monomials are rationally
independent as sequences. A shortest relation would give
a nondegenerate S-unit equation with finitely many possible
ratios. The diagonal decision for each constant ratio would
then put two exponents in the same class.

Write $\lambda_v(a)=\beta_v(M^a)$, so $\sum_v\lambda_v(a)=0$.
Every fixed nonzero rational linear combination of distinct
lifted monomials has normalized real log tending to the
maximum real weight of its terms, as in [FULL_LIMIT (7)](FULL_LIMIT.md).
Indeed at infinity replace one largest coordinate by the
combination, keeping the other forms and using coordinate
forms at all finite places in S. A fixed exponential loss
is impossible by the Subspace Theorem, since the original
product is one and no fixed proper rational subspace recurs.
The triangle inequality gives the matching upper bound.

### The basis and its replacement

Let $A=[0,R)^l\cap\mathbb Z^l$ for a large fixed integer R.
Take an enlarged box B of side $R+O(1)$ containing A and
every $A+m_i$. In rank zero use singleton boxes. Form the
finite list of columns
$$
                   M^a z,\quad M^a b_s
                        \qquad(a\in B,\ \text{all }s).
$$
These are sequences modulo eventual equality. Greedily select
a rational basis by **increasing normalized real log**, putting
all z columns first at ties. Every z column is selected. If
one were skipped, a nontrivial combination of z columns,
including that one and possibly earlier ones, would be
a combination of columns of strictly smaller real weight.
The left has exactly the current weight by the monomial
estimate after factoring z. The right cannot have that weight.

For every $a\in A$, equation (4) expresses $M^a Z$ as
$M^a z$ plus columns of strictly smaller real weight by (5).
Each of the latter lies in the span of earlier basis columns
by the greedy rule. Consequently replacing **all**
$M^a z$, $a\in A$, by $M^a Z$ is a triangular change of
basis with diagonal one.

Use the original selected columns as rational coordinates.
Use the changed basis as linear forms at the places in $S_0$,
and the original basis at the other places. The limiting log
product divided by n is nonnegative by the rational S-adic
Subspace Theorem. In detail, the forms are fixed for fixed R,
the coordinates integral outside S and the height after
clearing S-denominators $2^{O_R(n)}$. A negative limit would
force infinitely many vectors in a fixed proper rational
subspace, contrary to independence and the diagonal choice.
Bounded primitive heights reduce to finitely many lines, and
dimension one uses the product formula.

Before the changes, each selected column costs $h(z)$ or
$h(b_s)$ since the monomials are S-units. All these costs
are nonnegative. The total is at most
$|B|(h(z)+\sum_s h(b_s))$. The saving from the changes is
exactly
$$
                   |A|\sum_{v\in S_0}(\beta_v(z)-\beta_v(Z)).
$$
Divide by $|A|$ and let R tend to infinity. Since z is
integral its remaining finite-place logs are nonpositive.
This gives (6).

## 3. A segment at a positive floor

Use the notation of PATCHES §2. A segment of
$\lfloor K n\rfloor$ steps starts at binary log height
$(m+o(1))n$ and stays at heights at least $(m-o(1))n$,
for fixed $m>0$. Suppose its parity word is a concatenation
of boundedly many powers of concatenations of boundedly
many substrings of a reference of length at most L n.
Then
$$
                         K\le m+\gamma L .                         \tag{7}
$$
There is no lower bound on m in terms of L.

For completeness, after extracting length limits, expand
powers whose unpowered length divided by n has positive
limit, since their exponents are bounded. Cut the reference
at every endpoint of the substrings used and subdivide
further to length at most $\theta n$ with $\gamma\theta<m$.
There are boundedly many intervals and their total length
is at most L n. For each interval of length l and grade q
write $2^l x'=3^q x+C$ and use the correction label $C/3^q$.
For the remaining powers, whose unpowered lengths are $o(n)$,
use the rational fixed point of their unpowered word. Multiply
all labels by a common integer $D_n=2^{o(n)}$ clearing only
the short fixed-point denominators. Omit zero terms. These
labels are integral outside $S=\{\infty,2,3\}$ and have
total h cost at most $\gamma L$ by $C\le3^l$. Their individual
real weights are at most $\gamma\theta$.

Use $z=D_n X$ for the initial state X and $Z=D_n V_* Y$ for
the final state Y, with $V_*$ the inverse multiplier
$2^{\lfloor Kn\rfloor}3^{-\text{grade}}$ of the segment.
Successive composition gives (4). Each ordinary reference
interval contributes its label times the corresponding
prefix inverse multiplier V. Each retained power contributes
its fixed-point label times the difference of the V's after
and before the power, split into two terms. All V's have
nonpositive real weight by the initial height and floor,
since their log corrections are $O(n 2^{-(m-o(1))n})$.
Thus (5) holds. With $S_0=\{2\}$ we have
$-\beta_2(Z)\ge K$, proving (7) by (6).

## 4. Deductions for the shortcut

To prove (1), suppose it fails by a fixed positive amount.
Take small fixed $\theta>0$. The graph construction of
HEIGHT_COST §4 with $k\ge(1-\theta)n$ gives distinct roads
of total length at most $(D+\theta)n$. Use their concatenation
as reference. Through date $N-k$ the path is tiled by powers
of bounded concatenations of these roads, with boundedly many
pieces beginning in any interval of n steps. This last property
follows since every pair of consecutive chunks in COMPLEXITY §3
has total length greater than $\lfloor k/4\rfloor$. Thus
any segment of $O(n)$ steps inside this coverage is described
as in §3 with $L=D+\theta$. At a cut through a power use two
partial copies and the remaining full copies, omitting empty
pieces.

Choose fixed $m>B$ close to B and $K>m+\gamma(D+\theta)$
close to this lower endpoint. For sufficiently small $\theta$
and choices close enough, the maximum height in the hypothesis
of a violation exceeds
$$
                        \big(m+(\gamma-1)K\big)n
$$
by a fixed multiple of n, since the coefficient tends to that
in (1). Start immediately after the last date below $2^{mn}$
before a maximizing date. The initial height is $mn+O(1)$,
and rises on the way to that maximum are at most
$\gamma-1+O(2^{-mn})$ per step. Hence there is room to take
$\lfloor K n\rfloor$ steps above this floor. This contradicts
(7) and proves (1). The final n steps use
$T(x)+1\le(3/2)(x+1)$.

For the claim (3) choose fixed $m>B$ and then K large
enough that
$$
                       K>m+\gamma(D+\alpha(K+2)).
$$
In any interval of $\lfloor K n\rfloor$ steps covered by
the aligned blocks in PATCHES, append all literals of the
at most $K+2$ intersected blocks to the reference. This costs
at most $\alpha(K+2)n$ additional positions. The segment
meets the description in §3, after clipping the outer
pieces as before. A maximum higher than $(m+K+2)n$ would
give such an interval above floor $2^{mn}$ by the same
last-crossing argument, allowing for an incomplete last
block. This contradicts (7).

For PATCHES (2) argue just as for (1), replacing D by
a subsequential limit of the total literal length divided
by the observation length, and taking $B\downarrow0$.
The bounded tree argument in PATCHES §5 uses only the local
segment estimate and thus has the same improvement.

## 5. Deductions for rational bases

Apply the same graph proof to the digit tape of
$bX_{i+1}=a X_i+d_i$, with logs to base b and
$\gamma=\log_b a$. As in [RATIONAL_BASE §2](RATIONAL_BASE.md),
the degree count works for any fixed finite alphabet and
we use $S$ consisting of infinity and the prime divisors
of ab. The analogues of the ordinary interval labels are
$C/a^l$ with $b^l X'=a^l X+C$, $|C|\ll a^l$. A short
fixed point is $C/(b^l-a^l)$. After clearing the short
denominators we again have total cost at most $\gamma L$,
now with individual real weights at most zero. All
prefix inverse multipliers $(b/a)^{\rm length}$ also
have real weight at most zero. The sign of a correction
does not affect the proof.

Use the log height $\log_b(|X|+A)$ with A a fixed sufficiently
large positive constant that this height increases by at most
$\gamma-1$ in one step, as in RATIONAL_BASE §2. On a high
segment with initial height $(m+o(1))n$, $m>0$, use (6)
at all primes in $S_0=\{p:p\mid b\}$. The left side is at
least K for a nonzero integer endpoint as
$\sum_{p\mid b} v_p(b)\log_b p=1$. This proves (7) for
these segments too, so (1) holds for this height.

On an unbounded solution the height at date i is
$(\gamma-1)i+O(1)$ by the geometric tail argument of
RATIONAL_BASE §3. Hence (1) implies (2). For the centered
tape v with $d_i=v_i-v_{i+1}$, apply this to the difference
tape, whose n-blocks are determined by the $(n+1)$-blocks of
v. Nonconstant v with an ordinary solution is unbounded in
state magnitude by RATIONAL_BASE §1. Here
$1/\gamma=\log_{81}64$.
