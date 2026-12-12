# Common factors between two arbitrarily distant pieces

**Proposed written result, source-qualified.** The main inputs
are [Curves](CURVES.md) with its two published p-adic theorems
and the counting statement (1) of
[PR 237, Wedge](https://github.com/GettysburgResearch/collatz/blob/b3e4294292cfa8d666ac609b67161d16fc25cae0/research/delayed-parity-20261212/cycles/WEDGE.md).
We use Wedge as an external repository argument with its
Subspace Theorem and finite-count inputs. We do not assume
Vojta, abc or a sharp irrationality exponent for the count.

Let a positive primitive odd Collatz cycle have minimum X, least
odd period p and \(M=\#\{i:x_i\ge4X\}\). Put
\(\sigma=1/3-10^{-4}\) and \(H=\log_2 X\). Throughout, the
states at distinct dates modulo p are different. Every one is
prime to six. For every fixed \(\delta>0\) there is a set of
\[
                         O_\delta(M+X^\sigma)                     \tag{1}
\]
dates whose deletion has the following consequences, all at once.

* In **any** two intervals of at most H consecutive odd dates,
  however far apart, there are only \(O_\delta(1)\) ordered pairs
  of remaining dates, distinct modulo p, with
  \(\gcd(x_i,x_j)\ge X^\delta\). The intervals may overlap.
  Here each date is taken at most once in each interval.
* In the graph of such pairs on remaining dates, each vertex has
  degree \(O_\delta(1+p/H)\) and the total number of edges is
  \(O_\delta((1+p/H)^2)\).
* Consequently, with **no** deletion and uniformly in nonzero
  cyclic shifts h,
  \[
        \#\{i:\gcd(x_i,x_{i+h})\ge X^\delta\}
              \ll_\delta M+X^\sigma+1+p/H.                         \tag{2}
  \]
  In particular if \(M=o(p)\) and \(p\ge X^{1/3-o(1)}\), this
  is \(o(p)\) uniformly.

The last implication uses the displayed extra period hypothesis.
See [PR 237, Nonconcentration](https://github.com/GettysburgResearch/collatz/blob/b3e4294292cfa8d666ac609b67161d16fc25cae0/research/delayed-parity-20261212/cycles/NONCONCENTRATION.md)
for its source in that project and for a per-shift gcd conclusion
using an additional Vojta assumption. The present argument gives
the quantitative bound (2) for gcd. It does not remove Vojta from
the corresponding **radical** assertion there.

## 1. A set of excluded starts

Take a fixed m so large that the smallest integer d with
\(\binom{d+2}{2}>m\) satisfies \(m\delta>d+1\).
Apply Wedge at \(\eta=0.00005\), giving fixed constants
\(L,\kappa>0\), decreasing \(\kappa\) if needed.
Since \(0.528/\log_2 3+0.00005<\sigma\), Wedge permits removing
\(O(X^\sigma)\) distinct **first** starts x that have even one
admissible partner y with
\[
 |y-qx|\le X^\kappa,\qquad q\in\mathbb Q_{>0},\qquad
       H_{\rm mult}(q)\le X^\kappa,\qquad
                 q\notin\langle2,3\rangle.                        \tag{3}
\]
Here \(H_{\rm mult}\) is the maximum of the absolute numerator
and denominator in lowest terms. Admissibility uses both starts
in \([X,4X)\) and the next \(L\lfloor\log_3 X\rfloor\)
departures, including the endpoint.

We can also exclude **all** x in the set of Curves admitting a y
in \([X,4X)\) such that the pair is on **any** irreducible
rational plane curve of degree between 2 and d with primitive
integer coefficients of absolute value at most \(X^\lambda\).
Indeed take \(\epsilon=0.01\) in (1) of Curves simultaneously
for these degrees, and choose \(0<\lambda<\kappa/4\) so small that
\[
               \rho/2+0.01+\lambda\binom{d+2}{2}<\sigma .
\]
Summing over the coefficient boxes costs \(O_d(X^\sigma)\)
first starts, regardless of how the curve or y is chosen.

Call a date qualified if its state lies in \([X,4X)\) and
the number of marks on the next
\[
              T=\max(\lceil4H\rceil,L\lfloor\log_3 X\rfloor)
\]
departures including the endpoint is at most \(\eta' H\).
Choose \(\eta'>0\) sufficiently small for Curves and for
**two** such windows to meet the Wedge condition together.
The qualifications fail on at most \(M+(T+1)M/(\eta'H)\)
dates by double counting, including multiplicities on a wrap.
Retain qualified dates outside both excluded sets. This proves
the cost (1).

## 2. Many pairs force a small equation

We will show that for all sufficiently large X, at any two
retained starts x,y there cannot be m distinct pairs of offsets
\(0\le i,j\le cH\) with
\[
        x_i\ne y_j,\qquad g_{ij}:=\gcd(x_i,y_j)\ge X^\delta,        \tag{4}
\]
where x and y now denote the two initial odd states and each
sequence is indexed from its own initial state. Here \(c>0\)
is a sufficiently small constant depending only on \(\delta\).
The starts themselves may agree.

On either segment all states are at least X and the initial
state is below \(4X\). Consequently
\[
          A_i=\sum_{l<i}a_l\le i\log_2 3+2+O(H/X)
\]
by multiplying the odd equations. Thus
\[
       x_i=u_i(x+b_i),\qquad y_j=v_j(y+c_j)
\]
where the multipliers and offsets have logarithmic heights
\(O(cH+1)\), the multipliers are units outside six, and
the offsets, strictly increasing on each side, have only
powers of three as denominators. Use the explicit expansion
in [Interpolation](INTERPOLATION.md). For any m distinct pairs
in (4) their points \(P_{ij}=(-b_i,-c_j)\) are distinct.
The logarithm of the gcd of any two of the m divisors is
\(O(cH+1)\), by the same-side difference calculation in
Interpolation (2).

There is a nonzero integer polynomial G of total degree at
most d passing through these m points and with coefficients
of logarithmic size \(O_m(cH+1)\). Indeed clear denominators
row by row in the monomial evaluation matrix, then solve
by maximal minors. Factor G over the rationals with primitive
integer factors. Each factor obeys the same type of height
bound. One elementary justification is to substitute
\(S=z,\ T=z^{d+1}\). This separates all the coefficients of
any factor. The leading coefficient of any primitive factor
in this univariate product is bounded by the absolute leading
coefficient of the product, and the ordinary root bound and
elementary symmetric functions give the claim.

Whenever a subproduct still vanishes at every \(P_{ij}\), its
value at x,y is divisible by every \(g_{ij}\). Therefore if
nonzero it would have log absolute value at least
\(m\delta H-O_m(cH+1)\). The log upper bound is
\(dH+O_m(cH+1)\). Take c small enough to separate these
bounds and to make every factor coefficient at most
\(X^\lambda\) in absolute value.

Discard every factor vanishing at none of the m points. By
the preceding argument there must be a surviving irreducible
factor F that also vanishes at x,y. It vanishes at some
\(P_{ij}\). The nonlinear exclusion in §1 forces F to be a
line. Both coordinate differences between the two points
are strictly positive, so this line has equation
\[
                  y=q x+b,\qquad
                 q=\frac{y+c_j}{x+b_i}>0.
\]
Its small integer coefficients give \(H_{\rm mult}(q)\le
X^\lambda\) and \(|b|\le X^\lambda\). Moreover
\(y_j/x_i=(v_j/u_i)q\). If q is supported on 2 and 3 this
forces \(y_j=x_i\), since both states are prime to six.
That contradicts (4). Otherwise (3) excludes x. This proves
the asserted bound on m.

## 3. Passing from short pieces to all shifts

Partition any H consecutive dates into a bounded number of
pieces of length at most \(cH\). Start each nonempty retained
piece at its first retained date and apply §2 to every pair
of pieces. This proves the first claim. Using a partition of
the whole period into \(O(1+p/H)\) intervals gives the degree
and edge bounds. For a fixed shift use this last partition on
the first date, and compare each interval only with its translate.
That costs \(O_\delta(1+p/H)\) pairs. Restoring the deleted
dates adds at most twice (1), proving (2).

The pair-of-pieces proof is local to the two future trajectories.
In particular it needs no upper bound on their chronological
separation. Its main limitation for excluding a cycle is that
an orbit with almost no large common factors is consistent with
all the counting estimates here.
