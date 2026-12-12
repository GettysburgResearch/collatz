# An effective lower bound for interruptions and changes of period

**PROPOSED written theorem.** Use the shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ and the odd iterates
$$
                 2^{1+u_i} X_{i+1}=3X_i+1,\qquad u_i\ge0,
$$
where all $X_i$ are positive odd integers. All logs are base two.
We count **positions** with $u_i>0$ irrespective of how many
additional factors of two they remove.

The external quantitative Subspace Theorem enters only via
[the span bound](SPANS.md). For each $K\ge1$ it gives a common
set of at most $2^{160K}$ dyadic scales $[2^j,2^{j+1})$ outside
which both of the following hold at **every** integer n in the
scale.

* If $\log(X_0+1)\le 3n/4$, then at least K of the first n odd
  departures have $u_i>0$. This includes all periodic trajectories.
* Let $x\ge1$, $\log(x+1)\le3n/4$ and suppose the first $n+1$
  shortcut states from x are distinct. One cannot write the
  first n parity bits as a concatenation of $k\le K$ powers
  $w_1^{h_1}\cdots w_k^{h_k}$ with each $h_i\ge1$, each
  $w_i$ nonempty and
  $$
                           \sum_i |w_i|\le n/(100K).
  $$
  The words and their lengths may depend arbitrarily on the
  trajectory and the scale.

The two clocks n are different. The common set refers to the
numerical scale of the length parameter. It is uniform over all
allowed changes of starting value. It bounds the number of bad
scales without providing a cutoff after the last one.

## 1. Counting interruptions on the odd clock

Put $r_j=\sum_{i<j}u_i$, $p=n+r_n$. By multiplying the equations
of the path and using $3X_i+1\le4X_i$ we get
$2^p X_n\le 4^n X_0$, hence $p\le3n$ under the size assumption.
The shifted height gives the exact positive sum
$$
 \frac{2^p}{3^n}(X_n+1)
       =X_0+1+\sum_{j=1}^n
          2^{j+r_{j-1}}3^{-j}(2^{u_{j-1}}-1).                      \tag{1}
$$
Indeed the one-step formula for the shifted height has additive
term $2(2^{u_i}-1)$ after clearing the denominator. This is the
shift also used in
[PR 230, DEFECT](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/sparse/DEFECT.md).

If there were fewer than K interruptions, deleting zero terms
would leave at most K terms including $X_0+1$. Their exponent
lists increase, the two-adic valuation of the sum is at least p,
and the cost of the integer coefficients is at most
$$
                     \log(X_0+1)+r_n\le p-n/4 .
$$
They are a sample in SPANS, which proves the first assertion.
In particular no upper bound on any individual $u_i$ is needed.

## 2. Changing periods on the shortcut clock

For a binary word w of length l with q ones let
$$
        f_w(z)=(3^q z+C_w)/2^l,\qquad
        c_w=C_w/(2^l-3^q)
$$
be its chronological affine map and fixed point. We have
$0\le C_w\le 3^l-2^l$ by comparison at zero with all ones.
The denominator is nonzero and odd for every nonempty word.
The fixed point is allowed to be negative.

Suppose there is a decomposition as in the second assertion.
Let $P=\sum |w_i|$ and use
$$
 D=\prod_i |2^{|w_i|}-3^{\#1(w_i)}|,\qquad c_i=c_{w_i}.
$$
Then $D$ is odd, $D\le3^P$, $D c_i$ is an integer of
absolute value at most $3^P$. Write $a_i,b_i$ for the length
and ones count strictly before the i-th power, and $b$ for the
full ones count. Across that power the quantity $x-c_i$ is
simply multiplied by its slope, where x denotes the local state.
Thus
$$
     D(x-c_1)+\sum_{i=2}^k D(c_{i-1}-c_i)\,2^{a_i}3^{-b_i}
               = 2^n3^{-b}D(T^n x-c_k).                            \tag{2}
$$
The prefix through the term indexed i equals
$2^{a_i}3^{-b_i}D(T^{a_i}x-c_i)$. It cannot vanish since the
first copy of $w_i$ would return the same state among the first
$n+1$ states. Delete individual zero terms. The first term survives
and there is no vanishing prefix afterwards, though arbitrary
other subsets could cancel. This is where the signed form of
SPANS is used.

At $p=n$ the right side has valuation at least p. The total cost
of the coefficients is bounded by
$$
       \log(x+1)+k(P\log 3+1)
         \le 3n/4+(1+\log 3)n/100 \le 4n/5,
$$
using $kP\le n/100$ and $P\ge1$. This is again a sample
in SPANS. This proves the second assertion.

## 3. A bound with no exceptional N

For the odd clock put $x=X_0$ and
$$
 j_0=\left\lceil\log(8\log(x+1))\right\rceil,\qquad
 J=\max(0,\lfloor\log N\rfloor-j_0),\qquad
 R_N=\#\{i<N:u_i>0\}.
$$
Then at every integer $K\ge1$
$$
                  \boxed{R_N\ge K(J-2^{160K}).}                     \tag{3}
$$
In fact use the disjoint windows $[2^j,2^{j+1})$ for
$j_0\le j<\lfloor\log N\rfloor$. At their starting dates
$$
 \log(X_{2^j}+1)
       \le \log(x+1)+2^j\log(3/2)<(3/4)2^j,
$$
since $X_{i+1}+1\le(3/2)(X_i+1)$. Apply §1 to each good
window with $n=2^j$. This gives (3). In particular when
$J\ge2^{320}$ take $K=\lfloor(\log J)/320\rfloor$, so
$R_N\ge J\log J/1280$. We obtain for every fixed odd start
$$
 R_N\gg\log N\log\log N,\qquad
 X_N\ll_x (3/2)^N\,2^{-\Omega(\log N\log\log N)}
                                                                    \tag{4}
$$
in the second estimate provided the orbit is simple. For the
height estimate write the exact product with an extra factor
$\prod_{i<N}(1+1/(3X_i))$. On any simple path
$\sum_{i<N}1/X_i=O(1)$ uniformly, by the elementary interval
packing proof of [CLOCK §3](CLOCK.md#3-the-only-analytic-input-and-a-transfer-inequality)
summed on dyadic octaves. Indeed the odd states are distinct
members of one shortcut orbit. Now $r_N\ge R_N$ gives (4).
The lower bound (3) itself needs no simplicity.

## 4. Periods growing with the observation horizon

Let the first $N+1$ shortcut states from a fixed positive x
be distinct. For any fixed $0\le\theta<1$, every parsing of the
N parities into powers of words of lengths at most $N^\theta$
has at least
$$
                         \gg_\theta\log N\log\log N                 \tag{5}
$$
pieces for all sufficiently large N, with an effective onset
depending on x and $\theta$. Indeed take the windows of §3
with $2^j\ge N^{(1+\theta)/2}$. The shortcut bound
$T(x)+1\le(3/2)(x+1)$ gives the same starting-size condition.
Let J now denote the number of these windows satisfying the
$j_0$ condition. For large N it is at least
$(1-\theta)\log N/3$. Take the same K as in §3.
For large N, $100 K^2 N^\theta\le N^{(1+\theta)/2}$.
Cut each power at the window boundaries. A surviving portion
consists of a power of a cyclic rotation of its word and possibly
one shorter literal word, omitting empty pieces. Hence if the
window intersects at most $K/2$ original pieces, it has a
parsing of the type excluded by §2. At least $J-\sqrt J$
windows must each intersect more than $K/2$ original pieces.
The sum of intersections counts each original piece once plus
at most one extra for each cut through a piece. There are at
most $J+1$ such cuts, giving (5).

For instance one may allow words as long as $\lfloor\sqrt N\rfloor$
with no fixed vocabulary. The estimated constants are extremely
small. None of these bounds gives a positive limiting proportion
of even steps or rules out an aperiodic trajectory with enough
interruptions. Universal convergence is **open**.

## 5. Formal scope

[Runs.lean](Runs.lean) verifies the finite implication of §1.
The relation `Path x n p r y` uses exactly n positive odd
transitions from x to y, p halvings and r transitions with
extra halvings. Theorem `Path.terms` constructs the ordered
list for (1) with the denominator cleared, coefficient bounds and
costs in quarter bits. Theorem `interruptions` proves $K\le r$
given the absence of the explicitly defined sample at this n.
Positivity and the bound on the sum of the charges make every
such sample a special case of SPANS (1), with cost at most
$p-n/4$. The external interval bound for the samples, the
variable-period case and the summation over scales are written
arguments. [Spans.lean](Spans.lean) independently checks the
finite signed selection in the general arithmetic argument.
