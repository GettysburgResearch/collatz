# The first counted merger among several arithmetic copies

**PROPOSED written theorem, conditional on the short binary tape
theorem of [PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
with its listed inputs.** A diffusive limit at one deadline gives
an exponent for survival from fixed displacements by a geometric
sequence of deadlines. The first new threshold is at three copies.
The survival probability is then summable in the raw clock.
We use no statistical assumption on eventual component membership.

## 1. The bound

On a common Haar binary input n take $d\ge2$ starting points
$$
                 x_i=3^{e_i}n+b_i\qquad(1\le i\le d)
$$
with integers $e_i\ge0$ and arbitrary integer $b_i$. Let
$X_i(t)=T^t x_i$ for the shortcut T and
$g_i(t)=e_i+Q_t(x_i)$, where $Q_t$ counts odd departures.
A counted merger is equality of both state and g for a pair
of arms. It persists forever. Let $\tau$ be the first such
date for **any** pair, allowing zero. Write
$$
 K=\frac{d(d-1)}2,\qquad p=K/2,\qquad
 G=\max_i e_i-\min_i e_i,\quad
 D=\max_{e_i\le e_j}\left|3^{e_i-e_j}b_j-b_i\right|,\quad
 B=1+G^2+\log(2+D).
$$
Always use the natural log in B. For every $0<\lambda<p$,
uniformly over the parameters and integers $n_0\ge1$,
$$
 \boxed{\qquad
      \Pr(\tau> n_0)\ll_{d,\lambda}\min\big(1,(B/n_0)^\lambda\big).
       \qquad}                                                     \tag{1}
$$
For $d=3$ this gives $\mathbb E\tau\ll B$.
The exponent $p$ cannot be increased uniformly. For every
$\lambda'>p$ there are fixed starting data with
$\Pr(\tau>n_0)\gg n_0^{-\lambda'}$ for every sufficiently large
$n_0$. More precisely for every sufficiently large initial
separation scale, the lower estimate in §5 holds. A lower bound
for every possible fixed configuration is not claimed.

For ordinary positive integers n, write $E(n)$ for the event that
all starts are positive and **no two ever have a counted merger**.
This includes the case of d different components. It also includes
the case in which the d numbers
$$
                  3^{e_i} F(x_i),\qquad
     F(x)=\lim_{t\to\infty}\frac{3^{Q_t(x)}2^{-t}}{T^t x}
$$
are pairwise distinct. Indeed equality of grade and state implies
equality of these values, by the limit alone. For $d\ge3$ and
$0\le\eta<p-1$ we obtain
$$
        \boxed{\qquad
        \sum_{n\ge1}\frac{(1+\log n)^\eta}{n}1_{E(n)}
                                      \ll_{d,\eta} B^{1+\eta}.
         \qquad}                                                    \tag{2}
$$
The full event E can be replaced by failure to merge through
$\lfloor\log_2 n\rfloor$. In fact each complete octave with
$2^m\le n<2^{m+1}$ is a full binary period through date m.
On each prefix the states are affine in the unread coordinate
with slopes $3^{g_i(m)}$. Thus counted equality is a prefix
test. Sum (1) there with $1+\eta<\lambda<p$.

For any bounded antisymmetric function W on a set of labels,
the expression $W(A,B)+W(B,C)+W(C,A)$ vanishes whenever any two
labels agree. Consequently its absolute value is summable with
the weight of (2) when the three labels are the components or
the three displayed corrected values. The same is true for a
color invariant above a fixed cutoff: at large n use half the
octave clock as deadline, so every trajectory stays above the
cutoff. This conclusion concerns a sum of absolute circuit
errors, not the absolute mass of a single directed edge.

## 2. State estimates on restarting

Condition on a binary prefix up to date t. For a pair, orient the
smaller grade first, choosing a fixed tie convention. Then
$$
               X_j=3^s X_i+c,\qquad
                   s=g_j-g_i,\qquad z=c/3^s .
$$
The offset c is an ordinary integer determined by the prefix.
Take the current spread G of grades and put
$Z=\sum_{i<j}\sqrt{|z_{ij}|}$ with the above orientation on each
unordered pair. Initially $Z\le K\sqrt D$. All arms have a common
fresh Haar tail and odd slopes. In particular each individual
parity is fair given the past. One may restart using any minimal
grade arm as the new Haar input, subtracting that grade from all
grades. The new offsets are integers of size at most $3^G Z^2$.

If the next parities are $e,f$ for this ordered pair and the
ordering is preserved, the new offset before normalization is
$$
          c'=(3^f c+f-3^{s+f-e}e)/2.
$$
Hence $|z'|\le3^e|z|/2+1$. If the order reverses by crossing
zero, we had $s=0,e=1,f=0$ and direct inversion of the orientation
gives $c'=(1-3c)/2$ in the new order. The same bound holds.
Reorienting a tie has no effect on the absolute value.
Consequently for any number h of further steps,
$$
 \mathbb E Z_h\le\rho^h Z+C_d,\qquad
 \mathbb E G_h^q\le C_{d,q}(G^q+h^{q/2})\qquad(q\ge1),            \tag{3}
$$
where $\rho=(1+\sqrt3)/(2\sqrt2)<1$. For the first estimate take
square roots and iterate the conditional bound. For the second,
each grade minus its initial value is binomial $(h,1/2)$, so
the centered moments follow by integrating the exponential tail
bound. The constants are uniform even on an arbitrary fixed
prefix. The estimates here ignore all merger restrictions.

## 3. A Brownian calculation

Consider d independent Brownian motions of variance rate $1/4$
started at ordered positions $\mathbf u$. Until a collision, these
are the motions in the PR212 grade limit in our units. At time one
the density on ordered $\mathbf v$ with no intervening collision is
$$
       \det\big[p_1(v_j-u_i)\big]_{i,j=1}^d,                       \tag{4}
$$
where $p_1$ is the one-dimensional Gaussian density at this rate.
Indeed expand the determinant by permutations of the terminal
chambers. Paths having a collision cancel by exchanging the
two continuations after the first collision, choosing the colliding
pair by a fixed rule from the past. Exchangeability of the future
at that stopping time gives the cancellation. The remaining
paths are ordered throughout.

For $0\le u_1\le\cdots\le u_d\le1$, the density in (4) is bounded by
$$
       C_d \prod_{i<j}(u_j-u_i)
              \prod_j\big((1+|v_j|)^d e^{-c v_j^2}\big),                    \tag{5}
$$
where the Gaussian factor is inside the product over j.
For strictly ordered starts divide the determinant by the
Vandermonde by replacing row i by its divided difference at
$u_1,\ldots,u_i$. This triangular row operation has diagonal
$1/\prod_{j<i}(u_i-u_j)$. Each transformed entry is bounded by
the supremum of the corresponding derivative of order $i-1$
divided by $(i-1)!$, giving (5). Coincident starts have zero
survival. As all starts approach zero the quotient tends
uniformly on compact terminal sets to a positive constant times
$\prod_j p_1(v_j)\prod_{i<j}(v_j-v_i)$: the successive
derivatives in u divided by $p_1(v)$ are polynomials of degrees
$0,\ldots,d-1$ with positive leading coefficients. Thus on a
compact set of strictly ordered destinations the quotient has a
positive lower bound for sufficiently small starting spread,
after translating the smallest start to zero.

## 4. Upper exponent by a weighted block comparison

Fix $\lambda<p$ as in (1) and choose $q>2p$.
At scale n use the weight
$$
                   W_n=1+(G/\sqrt n)^q+Z/n.
$$
We claim that for some fixed large integer M and every large n,
uniformly in the current state and using $h=(M-1)n$,
$$
       \mathbb E\big[1_{\tau>h} W_{Mn}(\text{new state})\big]
                               \le M^{-\lambda} W_n .             \tag{6}
$$
Here $\tau$ is measured afresh. It is enough to consider
configurations without an existing merger.

By (3) the unrestricted left side is at most
$C(1+M^{-q/2} W_n)+\rho^h W_n/M$. For $W_n>R=4C M^\lambda$
this gives (6) once M is large. For $W_n\le R$, pass along any
sequence of counterexamples at growing n to a subsequence with
ordered initial grades, shifted by their minimum and divided by
$\sqrt n$, converging to $\mathbf u$ of spread
$g\le R^{1/q}$. Reorder arms if necessary. The restarted offsets
have logarithms $O_M(\sqrt n+\log n)=o(n)$. Apply PR212 at
horizon $M-1$ in n units. The terminal grade spread divided by
$\sqrt n$ and the indicator of no counted merger converge jointly
to the Brownian spread and the indicator of no collision. Indeed
that argument includes the pair fusion times with their vanishing
delay from first resonance. Equivalently, at the terminal time
one may use convergence of the positions and the individual
pair merger probabilities: in every joint subsequential limit
actual equality implies limiting equality, and equality of
their probabilities for each pair gives the converse almost
surely. A finite union handles the first merger.

The Z term has expectation tending to zero by (3). The grade
weight is uniformly integrable by (3) with exponent $2q$.
Since $q>2\lambda$, for large M we have $g\le\sqrt{M-1}$.
Scale the limiting process to time one and use (5) with starts
$\mathbf u/\sqrt{M-1}$. Integrating with the terminal polynomial
weight bounds the limiting left side in (6) by
$$
               C_{d,q} (M-1)^{-p} g^K .
$$
The right side has lower limit at least
$M^{-\lambda}(1+g^q)$. The former bound is strictly smaller
uniformly for large M since $q>K$ and $\lambda<p$.
This proves (6) by contradiction, with a single M and onset.

Take the first scale n larger than that onset and than a fixed
multiple of B, with $n\ll_{d,\lambda}B$. At this date the
unrestricted mean of $W_n$ is bounded by (3), choosing the
multiple large enough for the offset term. Iterate (6) at
$n,Mn,M^2 n,\ldots$ by conditional expectation. Since every
weight is at least one, monotonicity of the survival event
between these dates gives (1).

## 5. Lower exponent for separated arms

For each fixed $\lambda'>p$ choose M large enough. At scale n
take ordered starts with every adjacent grade gap between
$\sqrt n$ and $3\sqrt n$ and $Z\le n$. Uniformly for all sufficiently
large n, with probability at least $M^{-\lambda'}$ there is no
merger by the end of the next $(M-1)n$ dates and the same
conditions hold at scale $Mn$, in the same order. Indeed the
unrestricted probability of $Z_{(M-1)n}>Mn$ tends to zero by (3).
For the other conditions pass to the same scaled limit as above.
In time-one coordinates the ordered starting gaps are between
$1/\sqrt{M-1}$ and $3/\sqrt{M-1}$. Restrict the destinations,
after shifting off the initial common grade and drift, to
fixed small boxes about $2i$ for $1\le i\le d$. Then the new
gaps lie strictly inside the required range for M large. By
the lower estimate following (5), the chance of these boxes
and survival is at least $c_d M^{-p}$ in the limit. The box
boundaries have zero measure there, so the claim follows.

Start at any sufficiently large fixed scale $n_*$ with these
conditions, for example $b_i=0$ and
$e_i=(i-1)\lceil2\sqrt{n_*}\rceil$. Restart on each success.
After j successes the elapsed time is $(M^j-1)n_*$. This proves
the stated lower exponent by monotonicity between deadlines.

For three or more labels the weighted absolute summability in
(2) is the main point here. It does not exclude two distinct
components, nor show that a signed edge cost vanishes.
