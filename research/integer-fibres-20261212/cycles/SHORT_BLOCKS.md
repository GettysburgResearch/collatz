# Exact comparison on selected blocks of the short Fourier interval

**Proposed written theorem.** Consider either of the products in
[WIENER](WIENER.md) and [RANK_MASK](RANK_MASK.md), or the more
general balanced calendars below. Write \(Q=3^n\).
Test the frequencies k in a short interval of length \(K=Q^\kappa\),
\(0<\kappa<1\), with an arbitrary real center. There is an exact
transfer to the full-period average for trigonometric polynomials
on **any bounded number of blocks of total length less than**
\((\kappa-\epsilon)n\), provided a short final strip is omitted.
In moment bounds the strip can be restored at a subpower cost.
The blocks may move with n and need not have comparable lengths.

For example take the product of \(W(k)^2\) factors from RANK_MASK
on such a selection of whole letters. Its short average is at
most a constant times the full average after removing the strip.
For **the full product** this gives a bound using a higher complete
moment, with the exponent of that moment increased by a factor
arbitrarily close to \(1/\kappa\). The cost of this increase
still matters in both proposed Fourier tests.

The proof uses the three-place argument of [INTERIOR §4](../bands/INTERIOR.md)
and compares with the masks in
[PR 230, Projection](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/PROJECTION.md).
Here we need a separation result for **every** union of a bounded
number of intervals and for arbitrary signed digits, allowing
exact cancellations within a block.

## 1. Reading an integer at separated dates

Let \(B_0=0\), \(b_i=B_{i+1}-B_i\) positive integers, with
\(\left|B_i-i\log_2 3\right|\le C\) throughout \(0\le i\le n\).
Take integer states and errors
\[
               2^{b_i} y_{i+1}=3y_i+e_i,\qquad |e_i|\le n^D
                                                                    \tag{1}
\]
for fixed nonnegative C and D. We use the following assertion.
Suppose \(|y_0|\le Q^\rho\) for fixed \(0\le\rho<1\). On each of
at most J disjoint nonempty intervals \([t_i,t_i+l_i)\) of dates
the errors vanish identically and \(y_{t_i}\ne0\).
For every fixed \(\epsilon>0\), for all large n,
\[
                       \sum_i l_i\le(\rho+\epsilon)n.              \tag{2}
\]
All bounds are uniform with the stated fixed parameters.

To prove this, argue along a violating sequence and fix the
number of intervals, ordering them from left to right. Set
\[
    z_i=2^{B_{t_i}}3^{n-t_i}y_{t_i}
       =3^n y_0+\sum_{j<t_i}2^{B_j}3^{n-1-j}e_j .
\]
Thus the nonzero integers \(z_i\) have size \(O(Q^{1+\rho}n^{D+1})\),
pairwise differences of size \(O(Qn^{D+1})\), and
\[
      |z_i|_2\le 2^{-B_{t_i+l_i}},\qquad
      |z_i|_3\le 3^{-(n-t_i)} .                                    \tag{3}
\]
The first bound uses \(2^{B_{t_i+l_i}-B_{t_i}}\mid y_{t_i}\)
by (1) and coprimality.

Choose a rational subspace V of least dimension d containing
infinitely many vectors z, and restrict to them. View the coordinate
projections as fixed rational linear forms on V. Each is nonzero.
Take the greedy bases E and F in order from left to right and
from right to left, respectively. We claim
\[
            \sum_{i\in F}(t_i+l_i)-\sum_{i\in E}t_i
                                      \ \ge\ \sum_i l_i.           \tag{4}
\]
Indeed across a cut just after i, the excess of F over E strictly
to the right is the dimension of the intersection of the two
spans across the cut. This follows by counting the rank of the
prefix using E and that of the suffix using F. When \(i\notin F\)
the nonzero i-th form lies in both spans. Multiply the excess by
\(t_{i+1}-t_i\) and sum over cuts. This pays at least \(l_i\)
for every i omitted from F. The final index belongs to F.

Use the rational [Subspace Theorem, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
at infinity, 2 and 3. Use E as integral input coordinates, F
at 2 and E at 3. At infinity keep one E coordinate and subtract
it from each other E coordinate. By (3) and (4) the product of
these absolute values is at most
\[
           Q^{d+\rho+o(1)}3^{-dn-\sum_i l_i+O(1)}
                   \le Q^{-\epsilon+o(1)} .
\]
The inputs have at most exponential size in n. In dimension at
least two this gives a finite union of proper rational subspaces,
contradicting minimality. In dimension one use the product
formula directly. This proves (2), ineffectively.

For instance if two actual distinct folded launches have the
same windings for n dates, the total length of any fixed number
of intervals on which their tags agree is at most
\[
               \log_3|Y_i-Y_j|+o(n) .
\]
Here we subtract the two iterations. Distinctness at every
compared date is required, as holds when comparing two different
positions of a primitive lap. The displayed form follows by
passing to a subsequential limit of the normalized log difference,
the case of a limit at least one being automatic.

## 2. No nearby nonzero harmonics

Let \(\mathcal B\) be a union of at most J intervals of dates in
\([0,n)\), of total length at most \((\kappa-\epsilon)n\).
Use integers \(|e_i|\le n^D\) supported there and let h be the
centered representative modulo Q of
\[
             \sum_{i<n} e_i d'_i,\qquad
             d'_i=3^{n-1-i}2^{B_i-B_n}\pmod Q .                  \tag{5}
\]
There is a constant \(C_1=C_1(C)\) such that for all large n
\[
     |h|\le C_1 n^{D+1}\qquad\text{or}\qquad
                 |h|>Q^{1-\kappa+\epsilon/3}.                     \tag{6}
\]
Moreover, if the final \(\lceil(D+3)\log_3 n\rceil\) dates
are outside \(\mathcal B\), the first alternative forces \(h=0\).

Indeed, prescribe \(y_n=h\) in (1), computing backwards. All
states are integers. For example
\[
        3^n y_0=2^{B_n}h-\sum_{i<n}3^{n-1-i}2^{B_i}e_i
\]
defines an integer \(y_0\) by (5), and cancellation at each
successive step gives integrality throughout. More explicitly
for any t the expression
\(2^{B_n}h-\sum_{t\le i<n}3^{n-1-i}2^{B_i}e_i\)
is divisible by \(3^{n-t}\) by the same congruence and by
\(2^{B_t}\) termwise. Its quotient by their product is \(y_t\).
By balance, from any zero state to the end the errors contribute
at most \(C_1 n^{D+1}\) in absolute value.

If neither alternative in (6) holds then no state is zero, and
\(|y_0|\le Q^{1-\kappa+\epsilon/2}\) for large n. Apply (2) on
the at most \(J+1\) complementary intervals of combined length
at least \((1-\kappa+\epsilon)n\), with tolerance \(\epsilon/4\).
This is a contradiction. A final error-free interval of length l
implies \(3^l\mid h\), proving the additional assertion.
The need for an endpoint qualification can be seen by choosing
\(e_{n-1}=2^{b_{n-1}}\) and all other errors zero, giving \(h=1\).

## 3. Exact averaging with positive weights

Use the final strip in §2. A polynomial test takes the form
\[
     T(k)=P\big((\exp(2\pi\mathrm i k d'_i/Q))_{i\in\mathcal B}\big),
\]
where P is any Laurent polynomial with individual exponents
bounded by \(n^D\). There is **no bound on the number or sizes
of the coefficients**. Put
\[
      \psi(x)=\left(\frac{\sin(\pi x/2)}{\pi x/2}\right)^2,
       \qquad \psi(0)=1 .
\]
For every real v, for all sufficiently large n, one has
\[
 \boxed{\quad
   \frac1{2K}\sum_{k\in\mathbb Z}
              \psi((k-v)/K)T(k)
                 =\frac1Q\sum_{k\bmod Q}T(k).\quad}               \tag{7}
\]
Indeed every nonconstant cyclic harmonic from P has distance
greater than \(1/K\) from the nearest integer in frequency by
(6). The Fourier transform of \(\psi\), in cycles per unit,
is supported on \([-1/2,1/2]\) and equals 2 at zero. Apply
Poisson summation to each harmonic, or periodize the translated
squared sinc times that harmonic and compute its Fourier series.
The periodization converges uniformly on a compact period by
quadratic decay. Only the constant cyclic harmonic survives,
and it is reproduced exactly.

If \(T(k)\ge0\) on the integers, its mean over \(|k-v|\le K\)
is at most a constant times its full mean, by the positive
lower bound for \(\psi\) on \([-1,1]\). There is also an
asymptotic for the unweighted interval mean. To see this take
\(K'=Q^{\kappa-\epsilon/6}\), so (7) holds unchanged with K'
in place of K by (6). Denote the full mean by m. Integrate
(7) at this new scale over centers in the desired interval.
The resulting weight differs from the interval indicator at
an integer k by
\(O(\min(1,K'/d))\) where d is distance to the nearer end,
using the integral tail of the squared sinc. For \(d>K\)
outside the interval use \(O(KK'/d^2)\). On every interval
of length K' the T mass is \(O(K'm)\) by the previous bound.
Summation gives
\[
     \sum_{|k-v|\le K}T(k)
              = 2Km+O\big(K'm(1+\log(K/K'))\big).                \tag{8}
\]
In particular this error scales with the actual full mean.

For a letter of length l starting at i, the phase coefficient
used in the two mask products is
\(d_i=3^{n-i-l}2^{B_i-B_n}\). Thus a power \(j d_i\) with
bounded integer j can be written using the positions of this
letter in (5), when the monomial comes from the **digit**
choices. For arbitrary monomials we must also check divisibility.
In fact \(d'_i=3^{l-1}d_i\) and
\(d'_{i+l-1}=2^{B_{i+l-1}-B_i}d_i\).
Their coefficients are coprime, so a bounded integer
combination gives \(d_i\) itself for bounded l and windings.
It follows that (7) and (8) apply to arbitrary fixed even
powers of the absolute products on such whole letters.

## 4. What this yields for the entire product

Write the absolute mask product \(W(k)=\prod_i R_i(k)\), over
letter starts. The factors are uniformly bounded and nonnegative.
Allow \(R_i\) to be the absolute value of a fixed-degree polynomial
in the letter phase, with coefficients from a fixed finite list.
The following is one precise full-length consequence. Suppose
there are numbers \(L_i\ge 1\) such that under the complete
uniform frequency law
\[
           \mathbb E(R_i^{2a}\mid k\bmod 3^i)\le L_i               \tag{9}
\]
for a fixed positive integer a. For any fixed \(0<\theta<\kappa\),
\[
 \frac1{2K}\sum_{|k-v|\le K} W(k)^{2a\theta}
                        \le Q^{o(1)}\prod_i L_i^\theta.            \tag{10}
\]
All implied factors can depend on the fixed parameters. To
prove it omit the final strip, losing at most a polynomial in n.
Partition the remaining letters into m consecutive groups of
nearly equal **date lengths**, with bounded rounding errors.
For rational \(\theta=l/m\) take the m cyclic runs of l groups
each. Each run is a union of at most two intervals and each
letter is used l times. Apply (8) to the \(2a\)-th power of
the product on each run, followed by (9), removing letters
from the end of the run backwards. The previous factors are
measurable modulo \(3^i\) by construction. Hölder with m equal
exponents gives (10). For irrational \(\theta\) use a larger
rational less than \(\kappa\), then the power mean inequality.
For exponents that are not even integers in (9), one can first
approximate the single-letter powers from above by fixed
nonnegative trigonometric polynomials with arbitrarily small
uniform error and then send the error to zero, provided the
\(L_i\) are uniformly bounded. This gives the same subpower
statement.

These bounds control the short mean of a fractional power by
a full mean estimate of higher order. For example with the
second moments of [RANK_MASK §4](RANK_MASK.md), for any fixed
\(\theta<1-1/2.52\) this gives
\[
              \frac1K\sum_{1\le k<K} W(k)^{2\theta}
                    \le Q^{0.55\theta+o(1)} .
\]
Already for \(\theta=1/2\) the exponent here is 0.275. The
full-period first moment has the smaller upper exponent 0.197
there. Passing from the selected blocks to the whole product
without such losses, especially for the near-ratio test, is
still unresolved.

[ShortBlocks.lean](ShortBlocks.lean) checks (4) for the indicated
prefix rank bounds, the homogeneous transport over an interval,
and integrality of every backward step from the single final
congruence. The Subspace Theorem, the use of spans to give the
rank hypotheses and the harmonic analysis are written arguments.
