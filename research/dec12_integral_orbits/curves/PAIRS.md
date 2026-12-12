# Ordered pairs cannot often fit a smooth exponential

**Proposed written theorem with a finite computation.** Consider a
primitive positive odd cycle with least odd period p and minimum s,
\[
             2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad x_i<4s.
\]
Take the increasing rearrangement \(Y_0,\ldots,Y_{p-1}\) of the
dyadic lifts into \([2s,4s)\). Extend by \(Y_{r+p}=2Y_r\).
The tag \(C_r\) is the multiplier 1 or 2 from the corresponding
odd state, extended by \(C_{r+p}=2C_r\). Put
\[
 F_r=2^{-r/p}Y_r,\qquad E_r=F_r-2s .
\]
These last two arrays are periodic. In fact \(E_r=O(p)\).

For every fixed integer \(d\ge0\) there exists \(\sigma>0\) such
that, uniformly in **all** integer offsets \(1\le h\le p/2\),
either choice of sign and arbitrary real polynomials P of degree
at most d,
\[
 \boxed{\quad
 \#\{0\le r<p:\ |2^{h/p}E_{r+h}\pm E_r-P(r/p)|\le p^\sigma\}
                  \ \ll_d\ p^{1-\sigma}.
 \quad}                                                         \tag{1}
\]
For the plus sign we include \(h=0\), giving the bound on a single
array as well, up to a constant scaling. Offsets in the other
half can be read in the opposite direction, retaining the
multiplier on the point forward by the **shorter** displacement.

In particular no fixed number of low-degree polynomial pieces
can describe even a fixed positive fraction of the normalized
rank errors to the indicated accuracy. And for
\(1\le h\le p^{\sigma/2}\) one can omit the multiplier
\(2^{h/p}\) on E after reducing the exponent to \(\sigma/2\).
This follows from \(|E_r|\ll p\). Thus even the first differences
of the normalized errors avoid every bounded interval at a
power rate. A direct statement about the original gaps is
\[
       \#\{r:\ |Y_{r+1}-Y_r-2^{r/p}P(r/p)|\le p^\sigma\}
                    \ll_d p^{1-\sigma}.                           \tag{2}
\]
There is no upper bound here contradicting the cycle equations.

The inputs are the order, rank rotation and strict convexity of
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
with its use of finite Diophantine type of \(\log_2 3\).
Only a finite exponent is used. The idea of studying real
corrections is related to [CORRECTIONS](../tensor/CORRECTIONS.md).
Here the ordered ranks form an exact uniform grid. We can use
finite differencing on that grid and get a power bound without
an estimate for perturbed rotations. The other ingredient is an
alphabet bound on the *entire* half circle of offsets. The
doubling of the second tag after it crosses the rank cut is
important in this bound.

## 1. Geometry of the lifted pairs

Let \(\gamma=\log_2 3\), \(A=\sum a_i\), \(e=A-p\) and
\(\lambda=A/p\). By ORDER the rank advances by e modulo p,
with \(\gcd(e,p)=1\). In unwrapped coordinates
\[
                      2Y_{r+e}=3Y_r+C_r.                         \tag{3}
\]
The product formula gives
\(0<\lambda-\gamma=O(1/s)\). Finite Diophantine type gives
\(s\le p^B\) for an absolute finite B and all large s, with
\(p\to\infty\). In a fundamental period (3) says
\[
      F_{r+e}=2^{\gamma-\lambda} F_r+
                         2^{-r/p-e/p} C_r/2 .
\]
Thus \(|F_{r+e}-F_r|=O(1)\). Since \(F_0=2s\) and the rank
rotation is transitive, \(E_r=O(p)\) uniformly.

The successive gaps increase strictly up to the double of the
first. They sum to \(2s\), are positive integers, and hence lie
between \(s/p\) and \(4s/p\) on a fundamental period, with
\(s\gg p^2\). Consequently either signed measurement
\[
                  Z_r=Y_{r+h}\pm Y_r
\]
has \(c p\le Z_r\le p^{B+1}\) on this period for an absolute
\(c>0\), when the minus sign requires \(h>0\).

## 2. An alphabet strictly smaller than the trit grid

Let \(x\in[0,1)\) be an initial rank divided by p and
\(y=x+h/p\). For \(j\ge0\) put
\[
 L_j=\lfloor x+j\lambda\rfloor,\quad R_j=\lfloor y+j\lambda\rfloor,
 \quad \beta_j=R_j-L_j,\quad
 b_j=L_{j+1}-L_j,\quad b'_j=R_{j+1}-R_j .
\]
Then \(\beta_j\in\{0,1\}\), and the two b's are 1 or 2.
Write \(a_j,a'_j\in\{1,2\}\) in this section for the two
*fundamental* tags at these dates. A transition with \(b_j=1\)
requires \(a_{j+1}\ge a_j\), since the native valuation
\(b_j+\log_2(a_{j+1}/a_j)\) is at least one. Similarly with
primes. The signed measurement followed at the moving fundamental
rank \(r_j=p\{x+j\lambda\}\) obeys
\[
       2^{b_j} Z_{r_{j+1}}=3Z_{r_j}+V_j,\qquad
                V_j=2^{\beta_j}a'_j\pm a_j .                      \tag{4}
\]
The equation uses (3) on both arrays, including when the
second rank is in the next period.

**Finite bound.** Given both floor lists, the number of possible
outputs \((V_0,\ldots,V_{41})\), allowing arbitrary tags subject
only to the two indicated transition rules, is at most
\[
         K=70368744177664000000,\qquad K^{125}<3^{124\cdot42}.    \tag{5}
\]
Here it suffices that \(\lambda\) be strictly between \(84/53\)
and \(65/41\), as it is eventually by the integer power comparisons
\(2^{84}<3^{53},\ 3^{41}<2^{65}\).

For details, cut \([0,1)\) at \(\{-j\lambda\}\) for \(0\le j<42\).
Use the same cuts and their shifts by one on \([0,2)\).
There are at most 42 cells for x. For its cell \([u,u')\)
use the cells \([v,v')\) for y starting with the one of x and
satisfying \(v-u'<1/2\). The floor lists through date 41 are
constant in each pair. Their combinatorics and the half-circle
comparison are unchanged on replacing \(\lambda\) by \(84/53\).
Indeed a change would require a rational of denominator at most
82 between the two endpoints, including the left endpoint for a
possible tie. In the open interval every denominator is at least
\(53+41\), by the determinant one identity. At the left end no
nonzero difference of indices of size at most 41 gives an integer
or half integer since 53 is odd and larger.

[check_calendar.py](check_calendar.py) enumerates 945 cell
pairs for each sign with integer arithmetic. It keeps a table of
numbers of distinct prefixes, indexed by the subset of the four
possible last tag pairs that can produce each prefix. From a
subset list all allowed next pairs, group by the next output,
and use each resulting nonempty group as the next subset. The
old count contributes once to each group, including separate
outputs leading to the same subset. This counts distinct strings
because different old prefixes or different new outputs give
different strings. Initially allow all four pairs. The two
maxima are both K. Brute force through length six checks the
subset recursion.

For a common displacement, the floor lists through m steps from
an arbitrary starting rank take \(O(m+1)\) possible pairs, by
cutting x at the two lists of thresholds. Use (5) on disjoint
42-blocks and a constant for the incomplete block. Iterating (4)
gives
\[
       2^{L_m}Z_{r_m}=3^m Z_{r_0}
                   +\sum_{j<m}3^{m-1-j}2^{L_j} V_j .
\]
Each output word fixes the terminal measurement modulo \(3^m\)
given the floors. Every rank has a predecessor m dates earlier.
Thus for \(Q=3^m\), uniformly in the allowed offset and sign,
\[
               \#\{ Z_r\bmod Q:0\le r<p\}
                       \ll (m+1)Q^{124/125}.                      \tag{6}
\]

## 3. A uniform estimate on the rank grid

Here is the elementary exponential sum estimate we need. Write
\(\|P\|_c\) for the largest coefficient magnitude of a real
polynomial of degree at most d. For each fixed \(B_1>1\) there
is \(\tau>0\) such that for \(p^{1/2}\le\|P\|_c\le p^{B_1}\),
\[
       \left|\sum_{r=0}^{p-1}
             \exp(2\pi\mathrm i\,2^{r/p} P(r/p))\right|
                            \ll p^{1-\tau}.                       \tag{7}
\]

Write \(\|P\|_c=p^a\), choose an integer \(k>2B_1+2\), and put
\(H=\lfloor p^{1-(a-1/4)/k}\rfloor\).
Apply k ordinary differencing steps with lags \(1\le h_j\le H\).
With sums normalized by p, the \(2^k\)-th power of the left hand
mean is bounded by a constant times \(1/H\) plus a constant times
the average absolute differenced mean over the k lags. Indeed,
extend the interval sum by zeros and average H translates before
Cauchy–Schwarz. The diagonal costs \(O(1/H)\), each positive shift
has coefficient \(O(1/H)\), and the negative shifts are conjugate.
Use Jensen on the averages and repeat on the overlap intervals.
Discard tuples with some \(h_j<Hp^{-1/(16k)}\) at a power cost.

Set \(G(t)=2^t P(t)/p^a\). Its \((k+1)\)-st derivative is \(2^t\)
times a polynomial whose coefficient norm is between two positive
constants, by invertibility of \((d/dt+\log 2)^{k+1}\) on this
finite-dimensional space. The set of \(t\in[0,1]\) where its
magnitude is below \(p^{-1/16}\) has length
\(O(p^{-1/(16\max(1,d))})\). For positive d, if the set has
length u, choose \(d+1\) points in it with pairwise separations
at least \(u/(3d+3)\). Lagrange interpolation of the polynomial
bounds every coefficient by \(O_d(p^{-1/16}u^{-d})\).
The constant polynomial case is immediate. Cut at the zeros
of the next derivative as well. There are boundedly many intervals,
since the next derivative is also an exponential times a nonzero
polynomial. Trim another \(kH/p\) at the right of each good
interval so the whole differencing box remains inside one piece.
The discarded grid points have power-small proportion.

On each piece the derivative with respect to r of the k-fold
differenced phase is monotone and has magnitude between
\(\gg p^{-1+1/8}\) and \(O(p^{-1+1/4})\). In fact it is \(p^{a-1}\)
times the integral of \(G^{(k+1)}\) on the box of side lengths
\(h_j/p\), with argument \(r/p\) plus the sum of the box coordinates.
The upper length choice gives \(p^{a}(H/p)^k\asymp p^{1/4}\),
and the two lower losses are each at most \(p^{1/16}\) up to
constants. The sum on the piece is \(O(p^{1-1/8})\). To see this
directly, the consecutive phase increments v are monotone with
one sign in the same bounds. Telescope consecutive exponential
differences with weights \(1/(\exp(2\pi\mathrm i v)-1)\).
The supremum and variation of the weights are \(O(p^{1-1/8})\)
by the derivative bound \(O(1/v^2)\) on these weights. This
proves (7) with a fixed power saving.

## 4. A power bound for approximation

We prove the equivalent estimate with
\[
                        |Z_r-2^{r/p}P(r/p)|\le 2p^\sigma.         \tag{8}
\]
Indeed multiplying the condition in (1) by \(2^{r/p}\) only
requires adding a constant to the polynomial. Suppose there
are at least \(p^{1-\sigma}\) successes. At any such r, the
polynomial magnitude is at least \(c p/4\) for large p and at
most \(2p^{B+1}\). Hence \(\|P\|_c\gg_d p\), and interpolation
on \(d+1\) success points with spacings \(\gg_d p^{-\sigma}\)
in the scaled variable gives \(\|P\|_c\ll_d p^{B+1+d\sigma}\).
Use (7) with \(B_1=B+d+4\).

Choose a fixed \(0<\kappa<\min(1/4,\tau/4)\), let
\(m=\lfloor\kappa\log_3 p\rfloor\), \(Q=3^m\), and take
\(0<\sigma<\kappa/500\). For every integer \(1\le j\le Q\),
the polynomial \(jP/Q\) satisfies the hypotheses of (7)
eventually. Consequently the fraction of points
\(2^{r/p}P(r/p)/Q\bmod1\) in any arc of radius \(2p^\sigma/Q\)
is \(O(p^\sigma/Q+p^{-\tau})\). For instance a Fejér kernel of
order \(\lfloor Q/(10p^\sigma)\rfloor\), centered in the arc,
is bounded below there by a fixed positive multiple of its order.
Its constant coefficient is one and its other coefficients are
bounded by one. Apply (7) and divide by the order.

By (6), (8) restricts these points to a union of at most
\(O((m+1)Q^{124/125})\) such arcs. The fraction is at most
\[
            O\big((m+1)(p^\sigma Q^{-1/125}
                                  +Q^{124/125}p^{-\tau})\big)
                           =o(p^{-\sigma}),
\]
a contradiction. This proves (1) and (2). A change of the fixed
constant multiplying the accuracy in (8) has no effect.

## 5. Temporal implication

In the order of odd departures the change of \(E_r\) per step
is absolutely bounded. For a fixed h the same is true of
\(2^{h/p}E_{r+h}\pm E_r\). By (1) the set of values at all
dates cannot lie in an interval of length \(p^\sigma\). More
locally a uniform positive fraction cannot be covered by
\(o(p^\sigma)\) intervals of that length. For the individual
array this constrains the cumulative normalized corrections
around the whole lap. For the signed pairs it applies even
when the two observations are far apart in time. The possible
range \(O(p)\) is much larger than the accuracy here. No upper
bound on these fluctuations of the needed strength is known
from this argument.

## 6. Verification boundary

[Calendar.lean](Calendar.lean) verifies that the subset recursion
counts exactly the possible output strings of a finite
time-dependent transition rule, starting with a nonempty set
of states. In the application the states are the four tag pairs.
The equivalent computation in Python groups prefixes by their
current subset before processing the next symbol. The Lean file
also checks that a common output and winding string fixes the
terminal trit residue for integer measurements of either sign.
The 945-cell calculation and numerical inequality in (5) are
checked in Python. The cycle reduction and analysis are written
arguments.
