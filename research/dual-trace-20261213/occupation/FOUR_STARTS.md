# Four starts subject to a prescribed binary sum

**Proposed written theorem, with the two repo inputs below.**
Unlike [ALL_COUNTS](ALL_COUNTS.md), here the simultaneous
restriction is on the **ordinary inputs**. Take independent X's
uniform on $1,\ldots,2^n$ and use $Q_n(X)$ for the number of odd
departures in n shortcut steps. Let $p_n$ denote the fair binomial
law with n trials.

For some absolute $c>0$ and any four odd integers $a_i$, possibly
depending on n, one has
$$
 \boxed{\quad
 \sum_{\mathbf j}\max_{z\bmod2^n}
 \left|2^n\Pr\left\{\mathbf Q_n=\mathbf j,\
           \sum_{i=1}^4 a_i X_i\equiv z \pmod {2^n}\right\}
                        -\prod_i p_n(j_i)\right|\ll n^{-c}.\quad}    \tag{1}
$$
Thus, for example, choose three independent starts and set the
fourth to the representative of **any fixed integer minus their
sum**. The four exact counts jointly approach independent binomials
in total variation. The conclusion also allows a prescribed target
depending arbitrarily on the four counts, with the normalized
probability of success $1+O(n^{-c})$. [THREE_STARTS](THREE_STARTS.md) now obtains
the conclusion with only three inputs. In §6 we allow many
simultaneous congruences with a condition on their columns.

Although at each count q the numerator satisfies
$C_n\equiv -3^q X\bmod 2^n$, switching from the numerator to
the input moves the frequency **by a different factor in each
count**. The mixed norm of ALL_COUNTS is not preserved.
Here a long initial interval of low phases has a different
cause. We bound the Fourier energy of all such intervals by
an ordinary arithmetic progression estimate.

The two additional inputs, including their dependencies, are

* [DYADIC §§2–5](https://github.com/GettysburgResearch/collatz/blob/50af3ef79bc1843d02a494f2842566f43ad48fb0/research/ordinary-rigidity-20261212/jets/DYADIC.md),
  specifically the bound (5) there on a single segment at fair
  bias, based on a binomial first-passage calculation and finite
  Diophantine type. The arithmetic coding of a whole path is not
  needed.
* [WINDOW (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md)
  for just the precritical count on a translated interval in
  one specified odd class, with the progression estimates cited
  there. We use an empty set of dates and discard the later
  outputs.

We have not replayed those analyses in Lean. The subsampled
frequency estimate in §4 is related to the
[terminal projections](https://github.com/GettysburgResearch/collatz/blob/d02b1cbb8fa845e5333b0567da039120cd056abb/research/pointwise-20261212/capacity/TERMINAL_PROJECTIONS.md)
but needs no Brownian approximation.

## 1. Reduction and an elementary low-order estimate

Write
$$
 B_n(a)_j=\mathbb E_X {\bf1}_{Q_n(X)=j}\ e(aX/2^n),\qquad
                   M_n(a)=\sum_j|B_n(a)_j| .
$$
We claim the power bound
$$
             \boxed{\quad \sum_{0\ne a\bmod2^n}M_n(a)^4
                                         \ll n^{-c} .\quad}         \tag{2}
$$
Indeed Fourier inversion followed by summing the absolute errors
uses at most $\sum_{a\ne0}\prod_i M_n(a_i a)$, bounded by (2)
by Hölder and permutation. The term at frequency zero is exactly
the product of the four binomial probabilities.

The parity bijection is used throughout. The next unused binary
digit toggles the next parity since its coefficient at that date
is a power of three. Thus X gives n independent fair parities.
By Parseval on each count,
$$
     \sum_{a\bmod2^n}\sum_j |B_n(a)_j|^2=1,\qquad
                     \sum_a M_n(a)^2\ll\sqrt n.                    \tag{3}
$$
For the latter use $\sum_j\sqrt{p_n(j)}\ll n^{1/4}$.
When restricting the sum norm to
$|j-n/2|\le\sqrt n\log n$, the discarded part has
$\ell^2$ norm over a smaller than any inverse power of n
by the binomial tail and the same triangle inequality.

For a frequency of order $2^d$, say $a=2^{n-d}u$ with u odd,
we have $B_n(a)=B_d(u)*p_{n-d}$ in the count coordinate by
conditioning on the first d parities. Thus $M_n(a)\le M_d(u)$.
Also for $1\le d<n$,
$$
                         M_n(a)\ll\sqrt{d/(n-d)}.                   \tag{4}
$$
Indeed replace $p_{n-d}(j-Q_d)$ by
$p_{n-d}(j-\lfloor d/2\rfloor)$ inside the expectation.
The resulting entries vanish by orthogonality, and the cost
in sum norm is bounded by twice the maximum binomial mass
times $\mathbb E|Q_d-\lfloor d/2\rfloor|$.
On the whole subgroup of orders dividing $2^k$, $k<n$,
Parseval applied to the conditional count probabilities gives
$$
          \sum_{2^{n-k}\mid a}\sum_j |B_n(a)_j|^2
                         =\sum_j p_{n-k}(j)^2\ll(n-k)^{-1/2}.     \tag{5}
$$

## 2. A quarter power and the exceptional arcs

Write $\mu=1-\frac12\log_2 3>0$. For odd u and every fixed
$\epsilon>0$,
$$
           M_d(u)\ll_\epsilon d^{-1/4+\epsilon}.                    \tag{6}
$$
There is an absolute $\delta>0$ for which the stronger
$M_d(u)\ll d^{-1/4-\delta}$ holds **except** if for some
integer $0\le j\le d^{.01}$,
$$
                \|2^j u/2^d\|\le 2^{-\mu d+d^{.78}} .              \tag{7}
$$
The norm is distance to the nearest integer.

To prove this put $t=2\lfloor(d-d^{.70})/2\rfloor$. The first
t parity bits with count q contribute the prefix
$$
   Y=-\sum_{i<t} b_i2^i 3^{-\sum_{j\le i} b_j}
                              \quad\text{modulo }2^d .
$$
The full input modulo $2^d$ equals $Y+2^t3^{-q}X'$ with
$X'$ an independent uniform input of length $d-t$ whose
count adds to q. It follows that
$$
 M_d(u)\le \sum_q |A_q| M_{d-t}(3^{-q}u),\quad
 A_q=\mathbb E {\bf1}_{Q_t=q}e(uY/2^d),                             \tag{8}
$$
with $\sum|A_q|\le1$ and $\max|A_q|\ll d^{-1/2}$.

On any interval of q of length at most $(d-t)/4$,
$\sum_q M_{d-t}(3^{-q}u)^2\ll_\epsilon d^\epsilon$.
Indeed the per-count argument of ALL_COUNTS (4) needs only
the conditional uniform law on a set of distinct residues of
mass $p_{d-t}(j)$, true of the inputs. For a finite list
of inverse powers multiply its base frequency by the last
inverse power and reverse the list before applying that argument.
The interval $|q-t/2|\le\sqrt d\log d$ qualifies for large d,
and other counts contribute less than every inverse power.
Cauchy–Schwarz in (8) proves (6). For the improvement off (7)
it suffices to show $\sum |A_q|\ll d^{-c_0}$ with $c_0>0$.

## 3. A prefix that has not yet used up its conductor

Pair the bits starting at date zero. The counts $l_i$ of
the pairs are independent $\mathrm{Bin}(2,1/2)$.
Write $S_i=\sum_{h<i} l_h$, and take as centered phases
$$
        r_i=\left\langle 4^i3^{-1-S_i}u/2^d\right\rangle,
$$
where modular inversion of three is used in the numerator.
At a mixed pair, exchanging the two bits changes the character
by $e(\pm r_i)$. Thus $\sum_q |A_q|$ is bounded by the
expectation of the product over $i<t/2$ of
$|\cos(\pi r_i)|$ for mixed pairs and 1 otherwise.
The phases have the law of the walk of DYADIC §1 through
this date, with original conductor $2^d$. We continue that
walk with fresh labels to its full terminal site.

Take $\rho=1/32$. Each site with $|r_i|\ge\rho$ is hot.
Just as in TWO_COPIES §3, paths with more than $c_1\log d$
hot sources in the prefix contribute $O(d^{-c})$ for any
fixed $c_1>0$ by the one-row discount. Otherwise a cold
run of length $\lceil d^{.002}\rceil$ begins at some date
$i\le d^{.004}$ among the first $1+\lfloor c_1\log d\rfloor$
cold beginnings. We condition on the history up to such a
beginning. These beginnings are stopping times.

Here is precisely the part of DYADIC we need. From a cold
beginning use its single segment rule on the **full** remaining
walk. The first part follows
$$
                  4^h3^{-(S_{i+h}-S_i)} r_i
$$
as an ordinary real number up to first return to size at
least $\rho$, or up to the last site before the division
cutoff in DYADIC §2. The first return is hot, or division
without a prior return gives a hot destination immediately.
If K is the dyadic size of the first return time or division
destination time, the segment extends at most
$O(K^{1/8}+\log(2K))$ further edges. With J the number of hot
destinations in the full segment, formula (5) of that proof
gives, for any fixed $\kappa>0$,
$$
           \mathbb E[1_{\text{scale } K}\exp(-\kappa J)]
                              \ll_\kappa K^{-c_2},\quad c_2>0 .     \tag{9}
$$
The constants are uniform in the starting dyadic phase with
odd numerator and in the remaining horizon. This use of (9)
does not require any claim about the law of a truncated terminal
phase.

For the long cold run, $K\ge d^{.002}/3$.
If the segment ends at a date strictly below $t/2$, then
$J\le c_1\log d$ on the paths under consideration. Sum
(9) over these dyadic K, with $\kappa=1$ and $c_1$ small enough.
The resulting power saving absorbs the logarithmic number of
run beginnings. In taking this bound we do not condition on
a long run.

Otherwise the initial real lift is still below $\rho$ after
$h=\lfloor d/2-d^{.71}\rfloor$ edges from i. Indeed the segment
extension takes only $O(d^{1/8}+\log d)$ edges, and i is
at most $d^{.004}$. Except on an event of probability
$O(\exp(-c d^{.2}))$ the relative count $S_{i+h}-S_i$
is at most $h+d^{.6}$ by the binomial bound. Hence
$$
          |r_i|\le \rho\,4^{-h}3^{h+d^{.6}}.
$$
Multiply by $3^{1+S_i}\le3^{1+2i}$ to recover (7) with
$j=2i$. This finishes the improvement outside those arcs.

## 4. Little energy on all exceptional arcs together

Suppose $n-n^{.80}<d\le n$, $a=2^{n-d}u$. Condition (7)
puts $a/2^n$ in the **single** set
$$
 E=\{\theta:\|2^b\theta\|\le 2^{-\mu n+n^{.85}}\},
                     \qquad b=\lceil n^{.01}\rceil .               \tag{10}
$$
Indeed multiply up to b and absorb the loss $b+\mu(n-d)+d^{.78}$
in $n^{.85}$. We claim
$$
            \sum_{a/2^n\in E}\sum_j |B_n(a)_j|^2\ll n^{-.03}.       \tag{11}
$$

Let $U=\lfloor2^{\mu n-2n^{.85}}\rfloor$. Translate uniform
X by $2^b Y$, where Y is uniform in $[0,U)$ on the integers.
The Fourier multiplier from averaging these shifts has
magnitude at least $1/2$ on (10), by the triangle inequality
against 1. By Parseval the left side of (11) is at most
$$
              4\mathbb E_X\sum_j\Pr_Y(Q_n(X+2^bY)=j)^2.           \tag{12}
$$
Represent X by a positive integer. The first b parities are
fixed on this progression. If their count is v, the remaining
input runs through
$$
                         T^bX+3^vY .
$$
In particular this is an actual odd-modulus class inside a
translated interval of length $3^v U$.

Take $s=n-\lceil n^{.90}\rceil$. By WINDOW (1) with
$\alpha=.1$ and any fixed large saving, the count over the first $s-b$
departures on that translated class has the fair binomial distribution
up to TV error $O(n^{-2})$, uniformly in X. In fact its
logarithmic length is
$L=(\log2)\mu n-2(\log2)n^{.85}+O(n^{.01}+1)$,
and $3^v\le\exp(L^{.1})$. The time $s-b$ is below
$(L-L^{.6})/((\log2)\mu)$ for large n. This verifies all
parameters for the single early count. Thus $Q_s(X+2^bY)$
conditional on X has probability $O(n^{-.03})$ in any interval
of length $3n^{.47}$, by the maximum atom bound.

Unconditionally, $X+2^bY$ is uniform modulo $2^n$, so the
last $n-s$ parities are fair and the probability of a deviation
from $(n-s)/2$ above $n^{.47}$ is $O(\exp(-c n^{.04}))$.
For fixed X the sum of squares in (12) is bounded by the
largest atom, which is at most $O(n^{-.03})$ plus the conditional
probability of this deviation. Average to prove (11).

## 5. Summing the fourth powers

First treat all orders with $d\le n-n^{.80}$ as one subgroup
including zero in the energy bound. Using the central counts
in (3) and (5) with $k=\lfloor n-n^{.80}\rfloor$ gives
$$
                 \sum_{2^{n-k}\mid a} M_n(a)^2
                                    \ll n^{.10}\log n .
$$
For nonzero frequencies here (4) when $d\le n^{2/3}$ and (6)
when $d>n^{2/3}$ give $M_n(a)\ll n^{-1/6+\epsilon}$.
This suffices for a power saving in (2).

For larger d off E the improved estimate of §2 and (3)
give a fourth power sum $O(n^{-2\delta})$. On E use (11)
and central counts to get
$\sum_{a/2^n\in E}M_n(a)^2\ll n^{.47}\log n$.
For $d>n-n^{.80}$ multiply this by $O(n^{-1/2+2\epsilon})$
using (6). This gives the required saving for small $\epsilon$.
Thus (2) and (1) follow.

## 6. Simultaneous restrictions and exact integer sums

Let A have m rows and r columns over $\mathbb Z/2^n$, and
suppose it has four pairwise disjoint blocks of m columns,
each making an invertible square matrix. Use r independent
uniform starts as a column vector X. The assertion of (1)
for $AX=z$ holds with $2^{mn}$ in place of $2^n$ and an
error at most
$$
                      (1+C n^{-c})^m-1.                             \tag{13}
$$
Indeed at a nonzero dual vector y the arguments of the r
transforms are the entries of $A^\top y$. Bound each unused
factor by one. Apply Hölder with exponent four over the four
blocks. Within a block the vector of arguments runs over
every nonzero m-tuple once. The fourth power sum of that
block product is
$(\sum_a M_n(a)^4)^m-1$, proving (13).
Thus $m=o(n^c)$ is allowed. For example the counts of all
the vertices of a fixed family of disjoint four-input sums
are asymptotically independent when each sum is prescribed,
even with additional inputs shared among the equations.

For a complementary test on a **single** congruence one may
choose each coefficient to be an arbitrary odd integer depending
on n. One may translate each start by a multiple of $2^n$
chosen using the entire vector of inputs. This preserves all
observed counts. If an exact integer sum with coefficients
one is desired, choose any integers representing the first
three inputs and use their exact complement for the fourth.
All four counts survive, with no reduction of that complement
needed. Positivity of the fourth input can be arranged when
the prescribed ordinary total exceeds $3\cdot 2^n$, using
the indicated positive representatives for the first three.
Neither assertion conditions on four entire parity words.
