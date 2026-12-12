# Joint parity statistics of polynomial images of one integer

For a longer-horizon Brownian limit and terminal labels see
[PR230](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md)
and [the extension to common leading terms](BRANCHES.md).
The point here is simultaneous block frequencies with an error
estimate and the option of conditioning on an atypical grade.

**Proposed written theorem.** Let $P_0(X)=X$ and let
$P_1,\ldots,P_d\in\mathbb Z[X]$ be nonconstant. Assume that
no two derivatives are constant multiples of one another.
In particular one may take any list of distinct positive
powers including the first power. Use the shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ on integers. Negative values cause
no difficulty for these finite parity observations.

For x uniform modulo $2^n$, read n consecutive dates of
$$
              E_t(x)=\big(T^t P_i(x)\bmod2\big)_{0\le i\le d}.
$$
At any fixed length r the empirical distribution of consecutive
r-blocks, using all $n-r+1$ possible origins, satisfies
$$
 \boxed{\quad
   \Pr\left(\big\|\widehat\lambda_r-
       {\rm Unif}(\{0,1\}^{(d+1)r})\big\|_{\rm TV}>\epsilon\right)
        \ll_{\epsilon,r,P_1,\ldots,P_d}\exp(-c n^{1/3}).
 \quad}                                                         \tag{1}
$$
Here and below $c>0$ can depend on the fixed parameters. The
comparison law is independent in **all** coordinates and dates.
This concerns empirical distributions. The whole array at length
n depends on only n input bits.

For one image $P=P_1$ there is a biased version. Give each x
the mass $p^{Q_n(x)}(1-p)^{n-Q_n(x)}$, where $Q_n$ counts odd
departures through n steps. Uniformly for p in a compact subset
of $(0,1)$, (1) holds with comparison law the product over r
dates of a Bernoulli p bit and an independent fair bit. Thus
one can prescribe $Q_n(x)=k$ exactly for any
$\eta n\le k\le(1-\eta)n$ and use $p=k/n$. The loss of
$O_\eta(\sqrt n)$ in conditioning is absorbed by decreasing c.

We prove these statements using [SLOPES](SLOPES.md), including
the attribution there to the entropy argument of rStation 301.
The rest of the proof is given below. No pressure, synchronization,
Subspace Theorem or conjectural Diophantine estimate is needed.

## 1. What the polynomial looks like after reading many bits

We may use an infinite random input $X\in\mathbb Z_2$ with
iid Bernoulli p shortcut parities, with $p=1/2$ for more than one
image. The choice of lift beyond n bits does not affect (1).
Write $\mathcal F_t$ for its t low binary digits, equivalently
its first t parities. Let
$$
 s_i=v_2(P_i'(X)),\qquad Y_i(t)=T^{t+s_i} P_i(X),
 \qquad g_i(t)=Q_{t+s_i}(P_i(X)).
$$
The $s_i$ are finite almost surely. These shifted observations
will be used only after the orders are known from the prefix.
The shift aligns all the fresh input parities. For $t>s_i$
and $x_t=X\bmod 2^t$ write $X=x_t+2^t z$. Taylor expansion
over the integers gives
$$
 P_i(X)=P_i(x_t)+2^{t+s_i}
             \left(2^{-s_i}P_i'(x_t)z+2^{t-s_i}R_i(z)\right),
 \qquad R_i\in\mathbb Z[z].                                      \tag{2}
$$
Thus $g_i(t)$ is prefix measurable. Put $U_t=T^t X$. Since
$U_t=T^t x_t+3^{g_0(t)}z$, we obtain, modulo $2^{t-s_i}$,
$$
 Y_i(t)\equiv A_i(t)U_t+B_i(t),\qquad
 A_i(t)=3^{g_i(t)-g_0(t)}2^{-s_i}P_i'(x_t),                         \tag{3}
$$
with a prefix-measurable intercept $B_i(t)$. Indeed this is
the affine formula for $T^{t+s_i}$ on the class of $P_i(x_t)$,
applied to (2). Take $A_0=1,B_0=0$. All slopes are units.
At any fixed precision, for $t-\max s_i$ large the slopes update
exactly by multiplication by $3^{e_i(t)-e_0(t)}$ where
$e_i(t)=Y_i(t)\bmod 2$. In particular, a pair of parities is
already known to agree or differ before the fresh input bit
is read. The sign at a mixed date is still random.

We will exclude a limiting equality of two slopes. For this,
knowing only that their formal expressions are different is
insufficient. A randomly chosen date might be in a very long
wait with nearly equal slopes.

## 2. Excluding extremely close derivatives

Here is a uniform small-ball observation. Fix D. For any
polynomial of degree at most D with coefficients in $\mathbb Z_2$
at least one of which is a unit, the probability that its
value at X is zero modulo $2^b$ is $\ll_D e^{-c b}$, uniformly
for the permitted p. For $D\ge1$, the sublevel set is covered
by D residue classes modulo $2^{\lfloor b/(D+1)\rfloor}$.
Otherwise take $D+1$ points pairwise distinct at this precision
and interpolate. In each Lagrange term the denominator has
valuation less than b, so every coefficient would be even.
Each such residue has mass at most $\max(p,1-p)^{\lfloor b/(D+1)\rfloor}$.
The constant case is immediate.

Fix $0<\xi\le1$ and set $u=\lfloor \xi n^{1/3}\rfloor$.
Except with probability $O(e^{-c_\xi n^{1/3}})$ all $s_i<u$
and simultaneously for $i\ne j$ and $|z|\le 2n$,
$$
       v_2\!\left(3^z 2^{-s_i}P_i'(X)-2^{-s_j}P_j'(X)\right)<u .
                                                                    \tag{4}
$$
First apply the observation to the fixed derivatives with their
common coefficient powers removed. For each pair and each
trial $s_i,s_j<u$, clear the negative two-powers by
$2^{\max(s_i,s_j)}$. The polynomial obtained has coefficient
content of bounded 2-adic valuation uniformly in all choices.
Indeed the two derivative coefficient vectors have a fixed
nonzero two-by-two minor. At least one of the two multipliers
is a unit, so taking a determinant against the other vector
bounds the content valuation by that of the minor. The required
sublevel has precision at least u. The polynomial number of
choices is harmless. This proves (4). In particular, for
$3u\le t\le n$ the valuation of $A_i(t)-A_j(t)$ is below u
and is read correctly using any prefix through date t,
on this good event.

## 3. Occupation of nearby slopes

For each fixed $b\ge3$ and each fixed $\delta>0$, outside
probability $O_{b,\delta}(e^{-c_{b,\delta}n^{1/3}})$,
$$
 \frac1n\#\{t\in[3u,n]: A_i(t)=A_j(t)\bmod 2^b\}
                  \le C(b+1)2^{-b}+\delta .                       \tag{5}
$$
Here u can be chosen as in §2 with $\xi$ sufficiently small
in terms of $\delta$. Adding or deleting $O(n^{1/3})$ initial
or terminal dates has no effect after allowing arbitrary slack.

To prove this bound, start at $3u$ and group the dates into
successive runs at a fixed level $D_t=g_i(t)-g_j(t)$, including
the final mixed departure in its run and allowing a shortened
last run. After each jump a new run starts. In the fair case the
jump queue is a simple symmetric walk, since a mixed departure
is known from the prefix and its direction uses a fresh fair bit.
For the biased two-coordinate case use $D=g_1-g_0$, whose jump
is $+1$ with probability $1-p$. One can sample jumps and
nonjumps from separate independent iid input queues as needed,
completing the jump walk up to $n+1$ visits even if fewer
are used. This construction gives the original law conditional
on the starting prefix when $s_i,s_j<u$.

We record the elementary walk estimate being used. For a
nearest-neighbor walk with fixed step probabilities, either
direction uniformly bounded away from zero, simultaneously
for all residue classes modulo every power of two $R\le n^{1/3}$,
its first $n+1$ positions spend at most
$$
                    (n+1)/R+C n^{2/3}                             \tag{6}
$$
visits there except with probability $O(e^{-c n^{1/3}})$.
Indeed on the R-cycle solve
$(P-I)g=1_{\{a\}}-1/R$. The kernel is constant and the uniform
average of the right side is zero. The first differences
$d_i=g(i)-g(i-1)$ satisfy
$\pi d_{i+1}-(1-\pi)d_i=1_{\{i=a\}}-1/R$ for step probability
$\pi$. By reflection take $\pi\ge1/2$. The forward ratio
$(1-\pi)/\pi$ is at most one. Iteration for at most R dates
starting from a nonpositive difference bounds every positive
difference by two. Starting from a nonnegative difference
bounds negative ones in magnitude by two as well (use the
total negative forcing at most one). The differences sum to
zero, so both starting signs exist. Hence the oscillation of
g is $O(R)$ and the martingale increments in the telescoping
sum are bounded absolutely. The bounded-increment exponential
inequality with threshold $n^{2/3}$ proves (6) by a union bound.
For larger powers of two use containment in a class of the
largest power below $n^{1/3}$, at cost $O(n^{2/3})$.

On (4), within each run let v be the common valuation of the
slope difference. It is obtained with the fixed derivatives
at X in place of those at the prefix. For $m\ge3$, having
$v\ge m$ requires a **single** class for D modulo $2^{m-2}$,
by the order of three, or no such class. The choice can depend
on the whole input since (6) is simultaneous. Thus the number
of runs with $v\ge m$ is $O(n 2^{-m}+n^{2/3})$.
Summing these bounds and accounting for the first b units
of length gives
$$
      \sum_{\rm runs:\ v\ge b} v
               \ll n(b+1)2^{-b}+u n^{2/3}.                       \tag{7}
$$

For clarity we control extra waiting time **without conditioning
on** (4) or (6). At a run entrance, stop if the orders or the
current v fail their bounds, and cap a run at $2u+1$ dates
for the estimate. The probability of matching the next l bits
for $l\le2u$, conditionally on the prefix, is at most
$\max(p,1-p)^{(l-v)_+}$. Indeed matching is equality of the
two current states modulo $2^l$, and by (3) this fixes
$U_t\bmod2^{l-v}$ when $l>v$. The fresh $U_t$ has law
$\nu_p$. The probability of ever needing a cap is at most
$O(n\max(p,1-p)^u)$. The positive part of the capped run
length minus v therefore has bounded conditional exponential
moment at some fixed positive parameter. Use it only on runs
with $v\ge b$, a predictable selection at entrance. Iterating
conditional expectations, except with probability $e^{-c n^{2/3}}$
the selected excess sum is at most C times the number of
selected runs plus $n^{2/3}$. Equivalently, exponentiate the
sum and divide by the conditional moment bound once per
selection, padding to $n+1$ runs with zeros. Combine this
with (7) and choose $\xi$ sufficiently small. This proves (5).

## 4. Passing to a stationary law even on an exceptional event

Suppose the estimate (1) fails. There is a sequence $n\to\infty$
and events of probability $\exp(-o(n^{1/3}))$ on which one
particular r-word frequency has a discrepancy with fixed sign
and magnitude bounded below. Pass to a subsequence and a limit
of p in the biased case. Restrict to fixed choices of the
$s_i$ at each n, costing only a polynomial factor by §2
(the choices may vary with n). We may insist $s_i\le n^{1/3}$.
In fact on these events the estimates for any fixed $\xi>0$
in §2 still hold with probability tending to one, by the
exponential error there, so the fixed orders are $o(n^{1/3})$.

Use the conditional law on these events. Its relative entropy
cost against the product input law is $o(n^{1/3})$. For each
fixed r, the mean over t of the expected total variation
distance between the conditional law of the next r input
bits **of the parity tape**, given $\mathcal F_t$, and the
r-fold product law is $o(1)$ on the first n dates. Indeed
sum the chain rule for relative entropy over disjoint blocks
at each of the r origins, then use Pinsker and Cauchy–Schwarz.
Thus after shifting the origin to a uniform such date and
passing to a weak limit, the fresh input is independent of
all data read from the prefix. This statement only needs
finite tests of the data and of the input, and remains valid
after any deterministic translation of the observation dates
by $O(n^{1/3})$, discarding end dates. Here and below the input
in this assertion means the unread **state** $U_t$, coded by
its future parities.

First consider the aligned process of (3) at a uniform date
in $[3\lceil n^{1/3}\rceil,n]$. Take subsequential weak limits
of states, coefficients and parity tapes on compact product
spaces. These limits are stationary by averaging over dates,
and (3) and its slope update hold exactly by testing each fixed
precision. The independence condition of SLOPES holds by the
previous paragraph. By (5) the limiting probability of equality
of each pair of slopes is zero, first taking arbitrary slack
and then sending b to infinity. SLOPES therefore proves the
product law for these **aligned** observations.

## 5. Returning to the original dates

A shift of each tape by a different bounded amount can be
removed using stationarity. To justify removal also for
growing orders, pass to a further subsequence so that all
pairwise differences $s_i-s_j$ are constant or tend to
plus or minus infinity. Group the indices with bounded
differences, ordered by **decreasing** $s_i$. Work with the
unshifted observations $T^jP_i(X)$ at a uniform date j and
take joint limits including the auxiliary states of the next
paragraph for every group. End effects are $o(1)$.

In a group of minimum order s let $t=j-s$. Include the
reference variable $U_t$ and (3) at this common t for the
group indices. Their aligned dates on the original tapes
are $j+(s_i-s)$, fixed nonnegative offsets. In applying
SLOPES use as C the unshifted tapes from **all earlier groups**
at dates j and later. For each fixed finite observation of
those tapes all its data are readable from $\mathcal F_t$
for large n, away from the ends. Indeed for an earlier
index k one has $s_k-s\to\infty$, and (2) shows that
$P_k(X)\bmod 2^{j+r}$ is already determined at precision t.
The group orders have been fixed, and the earlier orders
are visible at precision t on the prefixes in question.
Consequently the independence assertion in §4 includes this C.
The estimates for slopes in the group include their comparisons
with the reference, excluding a duplicate index zero.
All these limits are stationary under a common date shift.

SLOPES makes the aligned group an independent product also
independent of C. When the group consists solely of the
reference this follows directly from the fresh-input argument.
Dropping the auxiliary reference when it is not a group member,
one can move all tapes forward by a common fixed number of
dates exceeding the offsets and use stationarity to recover
the unshifted group law jointly with C. Induct on groups.
This proves the independent product assertion on the original
dates, contradicting the fixed signed discrepancy and proving
(1).

## 6. Consequences for actual integers

All statements can be applied on $[2^n,2^{n+1})$ since that
interval contains one representative per class. For $P(X)=X^d$,
$d\ge2$, take x uniform on that interval conditional on **any**
$k=Q_n(x)$ with $k/n$ bounded away from zero and one. Outside
a fraction $O_\epsilon(e^{-c n^{1/3}})$ one has
$$
       \left|n^{-1}\log_2(T^n(x^d))-(d-1+\tfrac12\log_2 3)\right|
                                                  <\epsilon.      \tag{8}
$$
Indeed $T^n y=3^{Q_n(y)}2^{-n}y+\beta$ with
$0\le\beta\le (3/2)^n-1$, and (1) in its biased version
controls $Q_n(x^d)$. For $k/n>\log_3 2$ bounded away from this
threshold, the original x grows exponentially relative to
its starting value through those n steps, while its d-th
power typically shrinks exponentially in relative terms.

This still works on further conditioning that **no** prefix
of x through n has slope less than one, provided
$k/n\ge\log_3 2$. In fact at least one cyclic rotation of
each word of weight k has this property. Begin at a minimum
of the partial sums of $e_i\log 3-\log 2$. The condition
therefore costs a factor at most n. Likewise all the block
laws survive an additional conditioning of probability
$\exp(-o(n^{1/3}))$ in their respective ensembles.

### Independent Brownian count limits in the fair case

The processes
$$
       \left(\frac{2Q_{\lfloor nt\rfloor}(P_i(x))-\lfloor nt\rfloor}
                              {\sqrt n}\right)_{0\le i\le d},
       \qquad 0\le t\le1,
$$
with linear interpolation, converge jointly to **independent**
standard Brownian motions under the fair law. Here x can again
be uniform on a complete interval of length $2^n$.
For detail, use an infinite lift X. Outside probability tending
to zero the orders in §1 are bounded by $n^{1/4}$, hence the
shifts aligning dates and discarding the first $3n^{1/4}$
dates cost $o(1)$ in the scaled uniform norm. On that initial
prefix test the order bounds, using zero increments on failure.
Thereafter use the aligned signed increments $2e_i(t)-1$.
These are bounded martingale differences with predictable
pair products by (3). By §4, the empirical frequencies at
aligned dates converge in probability to the fair product
on every fixed positive proportion of the time interval
starting at the left, since the same argument works for
each shorter horizon. Thus the predictable covariance sums
after division by n converge to $tI$, first at each t and
then uniformly by bounded increments.

One can see the finite-dimensional limit directly. Multiply
the scaled vector differences by fixed scalar test rows that
are constant on each of finitely many time subintervals,
and let $D_j$ be the resulting real differences and $v_j$
their conditional variances. The expectation of
$\exp(i\sum D_j+\tfrac12\sum v_j)$ differs from one by
$O(n^{-1/2})$, by Taylor expansion one step at a time,
since $|D_j|\ll n^{-1/2}$ and $\sum v_j=O(1)$.
The variance sum converges in probability to the integral
of the squared row norm. This gives the Gaussian limits by
characteristic functions. Tightness follows coordinatewise,
since after the initial prefix each coordinate on success
has independent fair signs, with the initial cutoff costing
$o(1)$. For instance, the maximal exponential inequality
on consecutive blocks of length $\lceil\delta n\rceil$
bounds the probability of oscillation exceeding a fixed
positive tolerance on any block by
$O(\delta^{-1}\exp(-c/\delta))$ in limsup.

These results stop at the input precision n. Even a statement
for every fixed list of powers at the high grades above cannot
be specialized to a single exceptional input by taking powers
of it. The error probabilities are measured over the original
parameter x.
