# How many independent signs fit at a common prime?

**Explore · PROPOSED, conditional on [Curves (2)](Curves.md) and its
inputs.** A fixed-list equidistribution theorem does not give the
bounds below. Using the same high degree at every coordinate would
also lose a factor of $\log k$ in the exponent of the required
prime size. We spend the polynomial degrees unevenly.

Use a single prime with the smooth law of Curves. Let $b_p(x)$ be
one if $z_p(x)>0$ and zero otherwise, including ties and discarded
primes. The inputs are any $k\ge1$ distinct positive integers prime
to three. As before $L=1+\sum_i\log(2x_i)$.

## 1. A bound exponential in the number of places tested

**S1.** For every $A>0$ there is $C_A$ such that for every binary
word $\omega$ of length $k$,
$$
 \left|\Pr_p\{(b_p(x_i))_i=\omega\}-2^{-k}\right|
 \ \ll_{w,A}\ 2^{-Ak}+
       2^{C_A k}\frac{L+\log^2(2P)}{\sqrt P}.                   \tag{3}
$$
More generally one may replace both occurrences of $k$ in the
error by **any** integer $h\ge k$. This lets the error go to
zero even for a single letter. The total variation error is at
most $2^{k-1}$ times the right side. For any fixed accuracy
exponent, prime scales polynomial in $L$ and exponential in $h$
suffice. The degree and conductor terms implicit here are uniform.

### Proof

For either half interval, denote its indicator by $f$. Use
$B_j(z)$ equal to the probability that a strict majority of
$2\cdot4^j+1$ independent coins of success probability
$(1+z)/2$ say yes. For the other half replace it by $1-B_j$.
This is a polynomial between zero and one. With $R_j(z)=(1-z^2)^{4^j}$,
$$
 |f-B_j|\le R_j,\qquad \int R_j\,d\sigma\le C2^{-j}.
$$
The binomial Chernoff bound at one half gives the first, also
valid at zero by the trivial bound. The second follows by
Gaussian integration. Put $\Delta_0=B_0$, $\Delta_j=B_j-B_{j-1}$
for $j>0$. Positive polynomial majorants for their absolute values
are $H_0=1$, $H_j=R_j+R_{j-1}$, with $\int H_j\,d\sigma\le C'2^{-j}$.
All these polynomials have supremum norm at most two and degree
at most $3\cdot4^j$. No series at the discontinuity is needed.

Expand the product of the $k$ desired indicators in order,
using a budget $J$. With $u$ units left, replace the next
indicator by $\sum_{j=0}^u\Delta_j+(f-B_u)$.
For a difference spend $j$ units and continue. At a remainder
stop and bound the absolute value by
$$
              H_{j_1}\cdots H_{j_l}\,R_{J-j_1-\cdots-j_l},
                        \qquad 0\le l<k .                       \tag{4}
$$
The unexpanded indicators cost at most one. The retained sum has
$\binom{J+k}{k}$ terms. There are at most $k2^{J+k}$ remainder
bounds, by counting weak compositions. For independent $\sigma$
coordinates the **sum of their integrals** is bounded by
$$
       \sum_{l<k}\sum_{j_1+\cdots+j_l\le J}
                         (C'')^{l+1}2^{-J}
                 \le (C''')^k\,2^{-J/2}.
$$
For the last inequality remove $2^{-J/2}$ and sum the remaining
geometric series in each $j_i$. Every retained term and every
bound (4) has product of the polynomial norms of Curves §4 at
most $2^{O(J+k)}$. The logarithm of two plus the sum of degrees
is $O(J+k)$. Transfer each retained term and each positive bound
by Curves (2). Summing the errors and taking $J$ a sufficiently
large constant times $h$ proves (3), since $\sigma$ gives both
half intervals mass one half. In particular ties need no
separate uniform estimate.

## 2. A common prime along a single orbit

Let $x_0,\ldots,x_{N-1}$ be a simple string of positive odd
Collatz states prime to three, with $\log(2x_0)\le C N$.
The exponents $a_i=v_2(3x_i+1)$ are unrestricted.
Write $W_i=(b_p(x_i),\ldots,b_p(x_{i+k-1}))$ for all
$M=N-k+1$ starting positions. Let $i$ be uniform on these
positions. At the fixed prime $p$ write $\mathcal L_i$ for
this empirical law. The observation $Y_i$ is any fixed
partition of the positions into at most $B$ cells, chosen
before the prime. It can use the entire trajectory.

**S2.** For each fixed $A>0$ some $D=D(A,C)$ suffices for
all $P\ge N^D$, $1\le k\le 4\log_2 N$, and $N$ sufficiently
large. For a uniform prime $p$ in $[P,2P]$,
$$
 \mathbb E_p\, d_{\rm TV}\big(
       \mathcal L_i(Y_i,W_i),\mathcal L_i(Y_i)\otimes
                             {\rm Unif}(\{0,1\}^k)\big)
       \ \ll_{A,C,w}\ \sqrt{B\,2^k/M}+N^{-A}.                   \tag{5}
$$
Thus with $k=\lfloor\log_2 N\rfloor-\omega(1)$ and no observation
the empirical distribution approaches independent bits in probability.
With more than $\log_2 N+\omega(1)$ bits its distance tends to one
by support size. For instance $Y_i$ may reveal whether the next
odd step has one halving or more, and whether the trajectory to
that date has exceeded its launch value.

For $i\ne j$ the event $W_i=W_j$ under independent signs has
probability $2^{-k}$ even with overlap. The $k$ equality edges
are a forest of paths at spacing $|i-j|$ on the dates.
Under the smooth prime law, (3) with $h=\lceil8\log_2 N\rceil$
gives the same probability up to $O(N^{-2A-12})$ on choosing
the exponent and then $D$ sufficiently large. Indeed at most
$2k$ distinct curves are used, $x_i\le2^i x_0$, and a union
over their assignments costs at most $N^8$.
In a cell of size $m$ the expected sum of the squared differences
of the empirical word masses from $2^{-k}$ is thus at most
$1/m+O(N^{-2A-12})$ by expanding the collision probability.
Apply Cauchy–Schwarz over words, weight by $m/M$, sum over cells
and use $\sum\sqrt m\le\sqrt{BM}$. Transfer the **nonnegative**
distance to uniform primes by domination. This proves (5).
It is the choice of law on primes, not randomness of the input
or of the trajectory, that gives the estimate.

## 3. How long a repeated word can persist

**S3.** For every fixed $\epsilon>0$, with probability tending to
one at a polynomial prime scale as above, the longest repeated
contiguous sign word on this simple string has length between
$(2-\epsilon)\log_2 N$ and $(2+\epsilon)\log_2 N$. Integer
rounding can be absorbed by shrinking $\epsilon$.

It suffices to prove this for $0<\epsilon<1/2$. The upper bound
follows from the same pair test and a union bound. For the lower
take $k=\lfloor(2-\epsilon)\log_2 N\rfloor$ and split the dates
into $m=\lfloor N/k\rfloor$ disjoint blocks. Count unordered
pairs with equal words. In the independent model this count
has mean $\binom m2 2^{-k}\to\infty$ and variance at most its
mean. Two different indicators are pairwise independent even
if they share a block. All terms in its second moment involve
at most $4k$ dates. Take $h=\lceil 12\log_2 N\rceil$ in (3)
and choose constants so the probability errors per event are
$O(N^{-10})$, allowing for the union over all assignments.
Both moments change by $o(1)$. Use Chebyshev under the smooth
law, then domination for the probability of absence of a pair.

For **one fixed escape** these conclusions apply to all prefixes
after omission of a possible initial multiple of three. For a
primitive positive cycle they apply to one lap, uniformly as
the least odd period grows. Indeed the lap has distinct states,
total clock at most $2N$ by multiplying the step equations and
$3+1/x\le4$, and the positive integer $2^{\sum a_i}-3^N$
divides the affine numerator, itself bounded by $N\,3^N4^N$.
This proves the required initial height bound.

## 4. What the normality leaves open

No assertion here holds for a prime selected adversarially,
and the polynomial scale grows with $N$. On any given finite
list the same conclusions hold for **every** ordering of
distinct positive units of the stated heights, when that
ordering is fixed before the prime. Thus these bounds alone
cannot forbid a deterministic choice of the halving counts.
What the new arithmetic input buys is a faithful family of
observables and estimates uniform as the conductors grow.
To refute escape by this route one needs a competing estimate
that uses the specific dependence of the *next* state on the
current one.
