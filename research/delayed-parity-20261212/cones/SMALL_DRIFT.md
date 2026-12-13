# A small positive drift in the strict record test

**PROPOSED, source-qualified written proof.** The conclusions use the
record-cone estimates of
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
(hereafter RC), with their own inputs. No convergence of a prescribed
orbit is assumed. The exact value of the missing mass remains **OPEN**.

Write \(T(2x)=x,\ T(2x+1)=3x+2\) on the positive integers and let
\(Q_t\) count odd departures through t steps. Use
\[
 Z_t=t-2Q_t,\qquad S_t=Z_t+\phi t,\qquad
 D_t=22t-35Q_t,\qquad \nu=\log 2-\tfrac12\log 3 .
\]
Fix \(0<\phi<9/35\), eventually tending to zero from above.
For \(y\ge3\) write \(A_y^\phi\) for the positive integers x with
\(T^t x=y\) at a **strict** S record, i.e. \(S_t>S_s\) for \(0\le s<t\).
The empty path is allowed. Write \(A_y\) with no superscript for the
original RC cone using D. Every S record is a D record because
\(35 S_t=2D_t-(9-35\phi)t\). A unit here means \(3\nmid y\).

## Result

The ordinary densities exist and satisfy
\[
 d(A_y^\phi)=\frac{\lambda_y}{\nu y}\,p_\phi(y),
 \qquad p_\phi(y)=2\phi H_y+O(\phi^{3/2})                         \tag{1}
\]
uniformly on units, where \(\lambda_y\) is from RC (1) and
\(0<c\le H_y\le C\). Nonunits give density zero. There is also
a continuous function \(g\) on \(\mathbb Z_3\), zero on nonunits,
bounded above and below by positive constants on units, with
\[
 \int g\,d{\rm Haar}=1,\qquad
 \lambda_y H_y=g(y)+O(1/y).                                      \tag{2}
\]
Here \(\lambda_y H_y\) is set to zero on nonunits. The proof gives
a stopped expectation for \(H_y\). The **all-time** roots
\[
 E_\phi=\{y\ge3: S_t(y)\le0\ \text{for every }t\ge1\}
\]
partition the failure population by their cones. Consequently, if
\(d_{\rm fail}\) denotes the natural density of all starts missing 1,
\[
  2\phi\sum_{y\in E_\phi}\frac{g(y)}{y}
     =\nu d_{\rm fail}+O(\sqrt\phi).                               \tag{3}
\]
[The parity gap argument](PARITY_GAP.md) removes the weight g in
the limit. Each fixed \(y\) in the sum contributes \(O_y(\phi)\).
The mass in (3) requires roots varying with the drift.

## 1. The backward chain at the original records

The specific RC inputs are the disjoint cell representation,
(1), (3) including the uniform count \(O(X/y)\), (7) and its
simple-path lower bound, the all-moment statement (8), and (14)–(15).
Use the first positive D date \(\tau(z)\) for every \(z\ge3\),
possibly infinite, and let \(Pz=T^{\tau(z)}z\) when finite. From
a unit y move to a unit z with \(Pz=y\) by
\[
           p(y,z)=\frac{y\lambda_z}{z\lambda_y}.
\]
This sums to one. The edge carries the duration \(l=\tau(z)\) and
increment \(w=l-2Q_l(z)\). RC (14) gives a uniform exponential tail
for l. We have \(1\le D_l(z)\le22\) and
\(35w=2D_l(z)-9l\), hence \(-l\le w\le1\).

At successive states \(Y_0=y,Y_1,\ldots\) put
\(L_n=\sum_{i\le n}l_i,\ W_n=\sum_{i\le n}w_i,\ B_n=W_n+\phi L_n\),
with sums over edges starting at 1. Define
\[
               p_\phi(y)=\Pr_y\{B_n>0\text{ for all }n\ge1\}.
\]
In an ordinary path to y, every intervening raw date has no larger D
than the preceding D record, so its S score is also no larger than the
score of that preceding record. Thus the S test at the endpoint is
exactly the suffix test on the earlier D records.

Here are details for passing from any fixed number of record edges
to the full density. A prescribed backward sequence of n edges ending
at z cuts out \(A_z\) in \(A_y\) by concatenation. Its density relative
to \(A_y\) is the product of the n transition probabilities. A
nonunit z gives zero density and the all-unit products already sum
to one. For any subcollection, finite subsums on both sides therefore
give its density, including the zero-density exception of paths with
fewer than n edges. This argument alone only gives a finite-horizon
test.

To control the remainder define
\[
 V_y(t,j)=\sum_{\substack{x\in A_y(t,j)}} y/x,\qquad
 E_y(t,j)=V_y(t,j)-\tfrac12V_y(t-1,j)-\tfrac12V_y(t-1,j-1)
\]
for the original D cells in RC, with zero extension outside
\(0\le j\le t\). Use the same recursion at \(t=0\). By RC (8),
\(\sum_{t,j}(1+t)^a|E_y(t,j)|\ll_a1\) for every a, uniformly in
\(y\ge3\). Thus \(V_y=K*E_y\) with \(K(t,j)=2^{-t}\binom tj\).
For fixed \(\phi>0\) this implies
\[
 \sum_{j\ge (1+\phi)t/2} V_y(t,j)\ll_{a,\phi}(1+t)^{-a}.           \tag{4}
\]
Indeed split the convolution at shift \(\phi t/2\), using the
binomial tail for smaller shifts and absolute moments otherwise.
If a reversed suffix first violates the S test after n edges, its
length t is at least n, its earlier vertex z belongs to that
D cell at y, and the full source belongs to \(A_z\).
RC's \(O(X/z)\) bound and (4) give a total
\(o_{n\to\infty,\phi}(X/y)\), uniformly in X and y. This proves
the first identity of (1). Nonunits are covered by containment
in their original cones.

## 2. Two bounded correctors from the signed arrays

For \(k=t-2j\), define
\[
 \lambda_y=\sum E_y(t,j),\quad
 \lambda_y c_y=\sum k E_y(t,j),\quad
 \lambda_y d_y=\sum(k^2-t) E_y(t,j),                              \tag{5}
\]
summing over all cells. The first formula agrees with RC (2) by
summing the convolution row and taking its limit. All right sides
are bounded and the two correctors are bounded on units. On a
nonunit the only source in row t is the pure halving source with
\(V_y(t,0)=2^{-t}\). All three signed sums vanish there.

Cut a nonempty D path at the previous strict D record. This gives
the array identity
\[
 E_y=\delta_{(0,0)}-\tfrac12\delta_{(1,0)}
          -\tfrac12\delta_{(1,1)}
       +\sum_{Pz=y}\frac yz\,\delta_{(l,Q_l(z))}*E_z.              \tag{6}
\]
For example the corresponding identity for V has just the empty
path and the shifted V terms, and convolution by the first three
point masses yields (6). Apply the expansion of
\(e^{u(t-2j)}(\cosh u)^{-t}\) through degree two. It is multiplicative
under addition of the two indices, and the first three point
masses in (6) cancel. Each coefficient is absolutely summable by
RC (8) and (14). No infinite exponential moment of the signed
array is needed. This also proves the nonunit assertion in (5)
by applying the expansion to the geometrically summable halving rows.

For a single transition \(y\to z\) the resulting identities are
\[
       \mathbb E_y[w+c_z]=c_y,\qquad
       \mathbb E_y[w^2-l+2w c_z+d_z]=d_y.                           \tag{7}
\]
In particular \(M_n=W_n+c_{Y_n}\) and
\(W_n^2+2 W_n c_{Y_n}+d_{Y_n}-L_n\) are martingales.
Uniformly over starting units,
\[
       \mathbb E_y(M_n-M_0)^2=\mathbb E_y L_n+O(1),\quad
       n\le\mathbb E_y L_n\ll n,\quad
       \mathbb E_y(M_n-M_0)^4\ll n^2.                              \tag{8}
\]
For the fourth moment expand the fourth power after adding the next
martingale difference. The linear term in that difference has zero
expectation and the other increments in the expected fourth power
are \(O(n+1)\) by the second moment and conditional moment bounds.

## 3. Uniform overshoot and the zero-drift stopping time

Use \(\sigma_\phi=\inf\{n\ge1:B_n\le0\}\) for \(\phi>0\).
The right-hand zero-drift convention is instead
\(\sigma_*=\inf\{n\ge1:W_n<0\}\). A tie at drift zero is allowed
because \(L_n>0\) for \(n\ge1\). For the estimates below we can
start the walk at any additional height \(s\ge0\) and apply either
boundary to the shifted height. On a finite hit write U for the
nonnegative undershoot. There are absolute constants \(a,C>0\)
such that, uniformly for all sufficiently small positive drift
and also with the starred convention,
\[
                \Pr(U\ge u,\ \text{hit})\le C e^{-a u}.            \tag{9}
\]

To prove this, (8) implies that for all large N, an N-edge block
has \(W_N\le-b\sqrt N,\ L_N\le C_1 N\) with probability at least q
for fixed \(b,q>0\), uniformly in the initial unit. In fact
interpolation of the second and fourth moments gives
\(\mathbb E|M_N-M_0|\gg\sqrt N\). Its mean is zero so the
negative part has the same lower order. Cauchy–Schwarz then gives
the probability bound after absorbing bounded correctors, and
Markov's inequality discards the large lengths. Fix N large and
then take \(\phi\) sufficiently small that each such block decreases
the height by at least \(b\sqrt N/2\).

If the walk visits \([k,k+1)\) alive, the probability of a hit
within the next \(mN\) steps is at least \(q^m\), where
\(m=1+\lceil 2(k+1)/(b\sqrt N)\rceil\). This follows by requiring
m successive favorable blocks, continuing the unabsorbed process
if necessary. Cover visits greedily by blocks of \(mN\) consecutive
indices starting at an alive visit, and resume at the first uncovered
visit. The expected number of visits is at most \(mN q^{-m}\).
By enlarging the fixed N, this is \(O_\eta(e^{\eta k})\) for any
chosen \(\eta>0\), with a corresponding drift restriction.
A hit from this strip with \(U\ge u\) requires \(l\ge k+u\).
Using the conditional exponential tail of l and summing with
\(\eta\) smaller than its rate proves (9), independently of s.

For the starred walk from zero stop on first exit from
\([0,h)\), \(h\ge1\), at edge \(\rho\). The visit estimate makes
the mean exit index finite. Since \(w\le1\), the upper exit is
at most \(h+1\), and the lower exit has (9). Optional stopping
of the first martingale in §2 gives upper exit probability
\(O(1/h)\). Stopping the second then gives
\(\mathbb E L_\rho\ll 1+h\). These statements follow first at
\(\rho\wedge n\) and then by dominated convergence for the height
terms and monotone convergence for the duration. In particular
\(\sigma_*\) is a.s. finite and
\[
        \Pr_y(L_{\sigma_*}>u)\ll(1+u)^{-1/2}.                     \tag{10}
\]
Take \(h=\sqrt u\) for \(u\ge1\) and charge either upper exit or an
exit duration above u.

For later use couple the drifted and starred walks with the same
edges. Define
\[
 A_\phi=\mathbb E_y[-B_{\sigma_\phi}-c_{Y_{\sigma_\phi}}\,;\,
                            \sigma_\phi<\infty],\qquad
 A_*=\mathbb E_y[-W_{\sigma_*}-c_{Y_{\sigma_*}}].
\]
Then \(A_\phi=A_*+O(\sqrt\phi)\) uniformly. In fact if
\(L_{\sigma_*}\le u=1/(2\phi)\), the two hits agree by integrality
of W and the cost is at most \(\phi L_{\sigma_*}\), with expectation
\(O(\sqrt\phi)\) by (10). On the rest consider the first index
\(J\) with \(L_J>u/2\). If \(J<\sigma_*\), both walks are still
eligible at J and the event has probability \(O(u^{-1/2})\) by
(10). Their conditional expected future undershoots there, counted
only on a hit, are uniformly bounded by (9). If \(J=\sigma_*\)
and \(L_{\sigma_*}>u\), this edge has \(l>u/2\) among at most
\(1+u/2\) possible indices. Its probability is exponentially small
and Cauchy–Schwarz with (9) handles both undershoots. Bounded
correctors obey the same estimates.

## 4. The small-drift law

For \(r=2\phi+O(\phi^2)\) put \(h_r(y)=1-r c_y+r^2d_y/2\).
For one step, (7) and the exponential tail of l give
\[
 \mathbb E_y[e^{-r(w+\phi l)}h_r(z)]-h_r(y)
       =(r^2/2-r\phi)\mathbb E_y l+O(\phi^3).                     \tag{11}
\]
The error is uniform for \(r\in[\phi,3\phi]\). Thus with a
sufficiently large fixed constant C, at \(r=2\phi-C\phi^2\)
the process \(e^{-rB_n}h_r(Y_n)\) is a supermartingale and at
\(r=2\phi+C\phi^2\) it is a submartingale. It is positive for
small drift. Stop at \(\sigma_\phi\wedge n\) and let n grow.
On survival \(B_n\to+\infty\) a.s. since \(W_n/n\to0\) by (8)
and Borel–Cantelli, and \(L_n\ge n\). Before a hit the process
is bounded, and at a hit (9) bounds its expectation and the
quadratic remainder in the expansion. Thus the stopped limit
has expectation
\[
                 1-p_\phi(y)+r A_\phi+O(r^2).
\]
Comparison in both directions with \(h_r(y)\) proves (1) with
\[
                  H_y=c_y+A_* .                                  \tag{12}
\]
The upper bound on \(H_y\) follows from (9). For the lower bound
first take m consecutive backward doublings, each of probability
at least a fixed positive constant by RC (1). They give
\(B_m=m(1+\phi)\). From this height the supermartingale bounds
the hit probability by \(e^{-rB_m}\sup h_r/\inf h_r\).
Fix m larger than \(2\sup|c_y|+2\) to obtain a lower bound
\(\gg\phi\) on the original survival probability. This completes
the proof of (1).

## 5. The ternary normalization

Let \(V_y^\phi(t)\) be the t-th row sum of \(y/x\) restricted
to \(A_y^\phi\). For fixed positive drift, uniformly in \(y\ge3\),
\[
                 V_y^\phi(t)\longrightarrow
                 \lambda_y p_\phi(y),                             \tag{13}
\]
where the product is zero on nonunits. To see this, the original
rows \(V_y(t)=\sum_j V_y(t,j)\) are uniformly bounded and
converge uniformly to \(\lambda_y\) by (5). Test just the first
n reversed record edges. For fixed n, the weight of a chain ending
at z with total duration L is \( (y/z)V_z(t-L)\), interpreted as
zero for \(L>t\). The sum of \(y/z\) over all such n-edge chains
with \(L>M\) is \(O_n(e^{-cM})\) by iterating RC (14), including
nonunits. Paths with fewer than n edges have the same tail estimate
at \(L=t\) because their remaining path is empty. Thus the limiting
row with these n tests is the corresponding finite chain probability
times \(\lambda_y\), with uniform error for fixed n. Longer failing
tests cost at most
\[
 C\sum_{s\ge n}\sum_{j\ge(1+\phi)s/2}V_y(s,j)
\]
by appending an arbitrary original row at the earlier record.
This tends to zero uniformly by (4). The same bound applies to
the difference of the limiting finite tests and the infinite one,
which proves (13).

Replace the weight \(y/x\) in this row by \(3^j/2^t\), and call the
new row \(F_t^\phi\). For each parity word of grade j the inverse
word is integral exactly on one residue class modulo \(3^j\).
Indeed the inverse halving branch doubles, and at each inverse
odd branch \((2u-1)/3\) one new trit is prescribed. Integral
branches remain positive. Thus \(F_t^\phi\) depends only on
\(y\bmod 3^t\), extending to a continuous function on
\(\mathbb Z_3\). The original affine bound RC (7) gives
\[
  x=(y-\beta)2^t3^{-j},\qquad 0\le\beta\le C_0,\quad
  0\le V_y^\phi(t)-F_t^\phi(y)\le (C_0/y)V_y^\phi(t).              \tag{14}
\]
By taking arbitrarily large positive lifts of all trits needed for
two finite rows and using (13), these functions are uniformly Cauchy.
Their continuous limit \(F^\phi\) satisfies (14) with
\(V_y^\phi(t)\) replaced by \(\lambda_y p_\phi(y)\). Consequently
\[
    F^\phi(y)/(2\phi)=\lambda_y H_y+O(\sqrt\phi+1/y).
\]
Once again arbitrarily large lifts, now using continuity for each
fixed drift, show that \(F^\phi/(2\phi)\) is uniformly Cauchy as
\(\phi\downarrow0\). Its limit g has the claimed bounds and ordinary
approximation in (2).

The Haar integral of \(F_t^\phi\) is exactly the probability that a
simple symmetric walk R has \(R_i+\phi i>0\) for \(1\le i\le t\),
since legal words occur with frequency \(3^{-j}\) and the suffixes
are read backwards. Its infinite-horizon survival probability is
\(2\phi+O(\phi^{3/2})\). For completeness the proof in §§3–4
applies verbatim to a single-state chain with independent increments
\(\pm1\), \(l=1,\ c_y=d_y=0\). Equations (7) hold and the strict
negative undershoot at zero drift is identically 1. This proves the
integral in (2).

## 6. Population identity

By RC §1, on every failure \(D_t\to-\infty\), while on the standard
cycle the S score has positive drift. Hence each failure has a first
global S maximum, cannot have visited the standard pair, and has
its vertex at that maximum in \(E_\phi\). Conversely every path
in \(A_y^\phi\) with \(y\in E_\phi\) has that first maximum and
is a failure. The cones are disjoint. For fixed \(\phi>0\),
\(\sum_{y\in E_\phi}1/y<\infty\), by counting the first k bits on
\([2^k,2^{k+1})\) and using \(Q_k\ge(1+\phi)k/2\).
The bound \(O(X/y)\) passes (1) through the sum to give
\[
           \nu d_{\rm fail}=\sum_{y\in E_\phi}
                             \lambda_y p_\phi(y)/y.                \tag{15}
\]
Thus on the unit roots \( \phi\sum 1/y\ll d_{\rm fail}\) by (1).
Replacing \(\lambda_y p_\phi(y)/(2\phi)\) by g costs
\(O(\sqrt\phi\,d_{\rm fail}+\phi)\) in (15) by (2) and
\(\sum_y 1/y^2<\infty\). This proves (3).

All arguments in (15) also hold for the failure component of a fixed
source, or any union of such components, restricting the roots accordingly.
Here a component identifies two positive starts if their forward orbits
intersect. No density lower bound uniform in the component is asserted.
