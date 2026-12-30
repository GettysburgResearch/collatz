# Superlinear word complexity of any nonconstant component indicator

**Explore · PROPOSED.** Let $T(2u)=u,T(2u+1)=3u+2$, and let
f on the positive integers take values in $\{0,1\}$ and obey
$f(Tx)=f(x)$ above a fixed bound. Suppose f takes both values
on arbitrarily large units modulo three. This includes every
nonconstant exactly invariant f, by [Drift](Drift.md).
Write $p_f(M)$ for the number of words
$$
                      (f(X),\ldots,f(X+M-1))
$$
occurring for arbitrarily large positive integers X. These
are consecutive labels on ordinary integers, not a single
orbit's successive parity bits.

For an absolute $\delta>0$ we obtain
$$
                  M^{1+\delta}\le p_f(M)
                          \le 2^{M^{\theta+o(1)}},                \tag{1}
$$
for all sufficiently large M, with $\theta\simeq0.96538444$
from [Width](Width.md). The proof of the lower bound uses
[Extensions §4](Extensions.md), with no angular or ordinary
pair limit law. The value of $\delta$ given by this construction
can be very small. We make no optimality claim.

In particular for $F$ the indicator of reaching one, even
$p_F(M)\le M^{1+o(1)}$ on an unbounded subsequence would prove
Collatz. The upper bound in (1) leaves a large gap.
The lower proof counts patterns arising from the rational
binary inputs whose chart paths land at zero.

## 1. The zero paths

Fix $g\ge1$. Put
$$
 \mathcal B_g=
 \left\{\sum_{i=1}^g 3^{g-i}2^{e_i}:
          0\le e_1<\cdots<e_g,\quad e_i\in\mathbb Z\right\}.
$$
Every b in this set is a positive unit modulo three.
For any integer m prime to three let
$$
           S_m=\{0\le x<M:\ m-3^g x\in\mathcal B_g\}.
$$
If this is a nonempty proper subset of the block, the
word having ones exactly there occurs for arbitrarily large X.

Indeed apply T to $x-m/3^g$ with parity in $\mathbb Z[1/3]$.
It reaches zero exactly on $S_m$. For q odd departures
at dates $e_i$ through t steps, multiplying the output
by $2^t$ gives
$$
              3^q(x-m/3^g)+\sum_{i=1}^q3^{q-i}2^{e_i}.
$$
A zero requires $q=g$ by the valuation at three, since
the numerator is prime to three. Conversely any representation
gives the indicated parities and zero. For example, assign
the parities first and invert the steps on zero in reverse
order. Each inverse has exactly the designated parity, and
the displayed expansion recovers its initial point.

Each of the finitely many other points eventually becomes
a nonzero integer. Until reaching an integer, each odd step
lowers the denominator exponent by one, and halving alone
cannot continue forever from a nonzero rational. Thereafter
the odd count through t dates is at least $t/2-O(1)$ by
[Isolation §2](Isolation.md).

Use the low t bits of $-m/3^g$ as a common prefix of X.
The charts for positions in $S_m$ have the identical grade
g and identical intercept at every sufficiently large t.
Indeed the difference from the rational starting point is
the same at every position, multiplied after t steps by
$3^g/2^t$ for these positions. All other grades are above
them by $t/2-O(1)$. The intercepts have log magnitude $O(t+1)$,
with the block fixed while t grows. Exactly as in
[Language §2](Language.md), this gives a finite two-part
certificate. Apply Extensions §4 to obtain the word.

## 2. A uniform upper bound on the number of ones

For the construction take $M=2^t$ and $0<m<3^g M$. Every
contributing b in $\mathcal B_g$ is below $3^g M$ and has
the same residue as m modulo $3^g$. Put $L=\lceil t+g\log_2 3\rceil$.
Then
$$
                  |S_m|\le { \lfloor (L+g)/2\rfloor\choose g}.   \tag{2}
$$
Choose exponents in descending order starting below L.
For any fixed previous choices there is at most one parity
allowed for the next exponent. This follows by subtracting
the higher powers of two already chosen, dividing by the
corresponding power of three and reducing modulo three.
Encode the new choice by how many increments of two it
lies below the largest allowed exponent. These g nonnegative
integers recover the choices. Their sum is at most $(L-g)/2$
by strict decrease and the lower bound zero. Counting them
proves (2).

## 3. Many distinct signed distances

Take a large fixed integer k. Later take a much larger
fixed integer l. Put $t=jl$ and $g=jk$ with $j\to\infty$.
We count ordered pairs $b,b'\in\mathcal B_g$ with
$$
 b\equiv b'\pmod{3^g},\qquad
 0\le e_i,e_i'<t,\qquad
 \text{all }2g\text{ exponents mutually separated by at least three}.
$$
Different such pairs have different signed differences.
To decode a difference, its valuation at two gives the least
remaining exponent. Divide by that power of two and read
modulo eight. The residues of positive powers of three
including one are 1 and 3, and their negatives are 7 and 5.
All later terms vanish. Thus the sign is recovered, and
the exact coefficient is known from the number of terms
of that sign already removed. Subtract and repeat.

Use j successive blocks of l consecutive exponents, assigning
k exponents from each word to each block. Work from largest
exponents to smallest. The highest block in the exponents
has powers of three $0,\ldots,k-1$ in each word. Each
successive block raises these powers by k. At the start
of block h, starting with zero, the signed difference
already chosen is divisible by $3^{hk}$. To maintain the
congruence through the next k trits, after dividing by
this power the fresh difference must attain one prescribed
residue modulo $3^k$. This prescription may depend on
all previous choices.

In a block of length l the number of legal ordered choices
for **any** such prescribed residue is at least
$$
                      N=\tfrac14\,3^{-k}{l\choose k}^{2}         \tag{3}
$$
for l sufficiently large depending on k. Here are details.
The k exponents in one uniformly chosen increasing list
have residues modulo $P=2\cdot3^{k-1}$ tending jointly to
independent uniforms as $l\to\infty$, uniformly in the
block start. Split the interval into periods of length P.
Ignoring incomplete periods and repeated periods among
the k choices costs $O_k(1/l)$. Given distinct whole
periods the assertion is exact. Since two generates the
units modulo $3^k$ by [Labels §3](Labels.md), the largest
exponent supplies an independent uniform unit, and all
the other summands are multiples of three. The resulting
sum after removing the common power of three is therefore
asymptotically uniform on the units. For two independent
uniform units the probability of any prescribed difference
is at least $\tfrac34\,3^{-k}$, since at least $3^{k-1}$
choices of the first leave the second a unit. The cost of
discarding pairs with any two exponents at distance below
three or within two places of either block boundary is
$O_k(1/l)$. This proves (3), ensuring the required separation
also across boundaries. The fixed choice of k before l is
important for this use of residue equidistribution.

Thus there are at least $N^j$ distinct signed differences.
Both numbers in each pair are less than $3^g M/4$, by the
geometric sum of the coefficients times $2^{t-1}$.

## 4. Counting translations and avoiding overcount

For every ordered pair from §3 put $d=(b-b')/3^g$. Choose
an integer $M/4\le u<M/2$ and let $m=b+3^g u$.
Then $0<m<3^g M$, and $S_m$ contains both u and $u+d$
in the block. The resulting triple of a word and two
marked positions determines u and the signed difference,
hence determines the entire choice. For each word there
are at most the square of (2) choices of the two marked
positions. For the parameters below the bound (2) is
less than M, so all the sets are proper. It follows that
$$
             p_f(M)\ge\frac M4\,N^j
                     { \lfloor (L+g)/2\rfloor\choose g}^{-2}.     \tag{4}
$$

To check the gain explicitly, the binomial in (4) is
bounded by $(e(l+4k)/(2k))^{jk}$, using $\log_2 3<2$.
This is less than M for fixed k and l sufficiently large.
The factor per block after division is bounded below by
$$
                R=N\left(\frac{2k}{e(l+4k)}\right)^{2k}.
$$
As l tends to infinity with k fixed this tends to
$$
              \tfrac14(4/3)^k
                   \left(\frac{k^k}{e^k k!}\right)^2 ,
$$
which tends to infinity with k by Stirling's formula.
First choose k so that this limit exceeds two. Fix l
large enough for (3) and $R>1$. Equation (4) gives
$p_f(M)\ge M^{1+(\log_2 R)/l}/4$ on these scales.
Monotonicity of word complexity and the bounded scale
ratio $2^l$ give the lower bound of (1) on all large
lengths after decreasing the positive exponent gain.

For the upper bound, on a block of length $2^t$ first fix
the starting residue modulo $2^t$. Each label is then
one of the $w_t$ sections from [Width](Width.md) evaluated
at the common high input or its successor, by
[Labels (4)](Labels.md). Thus there are at most
$2^t 2^{2w_t}$ words on tails. Round M up to the next
power of two and use the width bound. This proves (1).

The construction does not estimate onset or typical
word frequencies. The order of limits holds M fixed
when producing ordinary occurrences. In particular
the lower bound counts rare configurations as well
as any frequent ones.
