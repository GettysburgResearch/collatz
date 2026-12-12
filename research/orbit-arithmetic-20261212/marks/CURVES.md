# A determinant bound with a restriction on just one coordinate

**Proposed written theorem.** This combines a binary orbit count
with non-archimedean parametrization and a determinant. It works
on finite trajectories starting at arbitrary ordinary integers.
There is no cycle-period or conjectural arithmetic geometry input.

Write \(H=\log_2 X,\ \gamma=\log_2 3\) and
\[
              \rho=\frac{1-(2-\gamma)^2}{\gamma}
                           \quad (0.522<\rho<0.523).
\]
Take a positive odd integer \(x=x_0\in[X,4X)\) and the odd
Collatz trajectory \(2^{a_i}x_{i+1}=3x_i+1\). Call a date
**marked** if \(x_i\ge4X\). Let \(E_\eta(X)\) consist of the
starts for which the first \(\lceil4H\rceil\) odd departures
and their endpoint stay at least X, with at most \(\eta H\)
marked dates. No bound on a marked value is imposed.

For every fixed integer \(d\ge2\) and \(\epsilon>0\) there
exists \(\eta>0\) such that for every irreducible plane curve C
of degree d over the rationals,
\[
 \boxed{\quad
 \#\{(x,y)\in C(\mathbb Q)\cap\mathbb Z^2:
           x\in E_\eta(X),\quad |y|\le4X\}
                        \ll_{d,\epsilon} X^{\rho/d+\epsilon}.\quad} \tag{1}
\]
There is **no restriction** on the coefficients of C. In
particular any conic has exponent below 0.262, provided it
has no line component and the permitted mark rate is sufficiently
small. The hypothesis on y is just an ordinary size bound.

This is a binary version of the determinant method on a sparse
set. We use two published inputs, stated in §2. The important
point is to count residue classes of a chart parameter using
**conditional** restrictions on x, even if the projection to x
is very flat or the reduction of C modulo two is singular.

## 1. The conditional binary count

With \(0<\eta\) small, uniformly for integers \(t,b\ge0\) with
\(t+b\le H+6\), in any one class modulo \(2^t\) the number of
occupied classes of \(E_\eta(X)\) modulo \(2^{t+b}\) is at most
\[
                  H^{O(1)}2^{\rho b+O(\eta\log(2/\eta)H)}.         \tag{2}
\]

Here is a proof including the marks. Normalize
\(Y_i=2^{g_i}x_i\in[2X,4X)\) with \(g_i\in\mathbb Z\). Thus
\(g_i\in\{0,1\}\) off the marks and \(g_i<0\) on the marks.
Put \(b_i=a_i+g_i-g_{i+1}\). On any subword of length n in
our range, reindexed from zero,
\[
     \sum_{i<j} b_i
       =\left\lfloor \theta+j\gamma+
                   \sum_{i<j}\log_2(1+1/(3x_i))\right\rfloor
                 \quad(0\le j\le n),\qquad
      \theta=\log_2(Y_0/(2X)).
\]
In particular \(b_i=1,2\) and there are no consecutive ones,
as each increment before taking floors is strictly between
\(3/2\) and 2 for large X. There are \((2-\gamma)n+O(1)\)
ones. There are only polynomially many possible calendars
\((b_i)\). Indeed the unperturbed list changes at \(O(H)\)
cuts in \(\theta\). At most a bounded number of its entries
can change under the cumulative perturbations \(O(H/X)\).
Split into a bounded number of blocks of length at most H/4.
Two potential changes in one block would give
\(\|j\gamma\|\ll H/X\) for \(1\le j\le H/4\), impossible
since \(|3^j-2^k|\ge1\) for the nearest k and hence
\(\|j\gamma\|\gg 3^{-j}\).

For each edge with \(b_i=1\) joining two unmarked dates there
are just three possible tag pairs, since \(a_i\ge1\) forbids
\(g_i=1,g_{i+1}=0\). These edges are disjoint. Discarding the
edges meeting marks costs at most twice the number of marks
in the count of edges. Enumerate the positions of the marks
at a cost \(2^{O(\eta\log(2/\eta)H)}\), by the binomial bound.
Negative tags on a run of l marks following an unmarked date
can be supplied in \(2^{O(l)}\) ways. In fact
\(g_{i+1}\ge g_i-1\), and on negative dates one can encode
the nonnegative increments \(g_{i+1}-g_i+1\) whose sum up to
the last mark is at most l. For a subword starting inside
a marked run sum also over the \(O(1+\eta H)\) possible
initial tags, allowing an additional \(\eta H+O(1)\) in this
first increment budget. This bound on tags follows from the
same one-step inequality and the initial unmarked date of
the whole path.

The unmarked tag count is bounded by \(2^{n+1}(3/4)^w\)
where w counts the retained disjoint edges. Tags and calendar
determine all \(a_i\). Thus the number of exponent words of
length n on these subintervals is at most
\[
       H^{O(1)} 2^{(1-(2-\gamma)^2)n+O(\eta\log(2/\eta)H)} .        \tag{3}
\]
The tag argument is related to the fourfold calendar in
[PR 229, Order](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).

Now fix the low t bits of x. If \(t>0\) the successive full
valuations with partial sums **strictly below** t are determined
up to the first edge meeting or crossing t. Indeed after a partial
sum A the current value is specified modulo \(2^{t-A}\). The
next valuation is either determined below \(t-A\), or is at
least \(t-A\) for every completion. From the last determined
date continue up to the first exponent sum at least \(t+b\).
One boundary edge can cost \(O(1+\eta H)\) extra bits by
\(a_i=b_i-g_i+g_{i+1}\). On any subword of length n the sum
of exponents is \(\gamma n+O(1+\eta H)\), so the continuation
has length at most \(b/\gamma+O(1+\eta H)\), and ends within
our horizon. The case \(t=0\) simply starts at date zero.
Each such complete word fixes the low \(t+b\) bits by the
affine equation and the odd leading coefficient \(3^n\).
Summing (3) over the possible lengths gives (2).

## 2. Two parametrization inputs

We work over \(\mathbb Q_2\) in the semialgebraic language. In
a definable family of plane curves take the part in
\(\mathbb Z_2^2\). The varying coefficients are parameters.
We may work with the one-dimensional members of this family.
An isolated rational point on a curve with no one-dimensional
2-adic locus must be singular, by the implicit function theorem,
so such points cost \(O_d(1)\) by intersection with a nonzero
partial derivative. The same applies to isolated points of
the other curves.

* By [Cluckers, Comte and Loeser, Definitions 3.2.1–2 and
  Theorem 3.2.3](https://arxiv.org/pdf/1404.1952#page=24),
  for each fixed r there are boundedly many definable maps
  \(\phi:P\subset\mathbb Z_2\to\mathbb Z_2^2\) covering the
  one-dimensional locus, in a definable family uniform in the
  curve parameters. The number of charts is bounded since the
  indexing residue ring is finite. They satisfy \(T_r\). At
  every parameter in the domain the Taylor coefficients of
  orders below r are integral, and the errors at any other
  parameter have norm at most the r-th power of the distance.
  In particular the maps are 1-Lipschitz.
* Apply the [Cluckers–Halupczok preparation theorem, Theorem 3.3,
  Definitions 1.1, 1.3, 3.2](https://rcluckers.perso.math.cnrs.fr/prints/Selecta_Lip.pdf#page=6)
  to the first coordinate f of the charts, taking preparation order zero and
  the curve parameters as base variables. This gives boundedly many cells
  in the parameter line. On each cell f is constant in the
  fibre, or on each ball in that cell
  \[
               v_2(f(t)-f(t'))=e+v_2(t-t')                      \tag{4}
  \]
  with an integer e fixed on the ball. Here \(e\ge0\) by the
  Lipschitz bound. Cells consisting of one point are harmless.
  We only need the Jacobian and cell conclusions of preparation.

For clarity about uniformity in this application, a nontrivial
cell over a fixed base point restricts the valuation of \(t-c\)
and specifies a congruence class of the valuation and an angular
component of fixed precision. In one shell \(v_2(t-c)=l\) this
gives at most a bounded number of balls of depth \(l+O(1)\).
All the shells of depth at least h lie in one class modulo
\(2^h\). A center outside the unit ball gives only one possible
shell for parameters in the unit ball. These assertions follow
also directly from the definition of the cells in that paper.

Take an integer \(0<h\le H\). We claim that the points of
interest are covered by
\[
            H^{O_{d,r}(1)} 2^{\rho h+O(\eta\log(2/\eta)H)}         \tag{5}
\]
parameter classes modulo \(2^h\), apart from \(O_{d,r}(1)\)
points on constant projections. The latter count follows
because a vertical line has at most d intersections unless
it is a component. There are only \(O_{d,r}(H)\) balls to
treat, plus boundedly many single residue classes from the
deep shells. On a ball of depth l below h (including the fixed angular
precision in l), (4) identifies
occupied parameter classes modulo \(2^h\) with the occupied
x classes modulo \(2^{h+e}\) in one class modulo \(2^{l+e}\).
If \(h+e>H+6\), truncate at \(L=\lceil H\rceil+4\), since x
is an integer in \([X,4X)\) and so no two distinct such x's
are congruent modulo \(2^L\). If also \(l+e\ge L\) there is
at most one x. Otherwise the number of newly exposed bits is
at most \(h-l\), so (2) gives (5).

## 3. The determinant

If the rationally irreducible polynomial is not geometrically
irreducible, its rational points are singular, since they lie on
all conjugate components. This case costs \(O_d(1)\). Otherwise
fix a graded monomial order and use all monomials of total degree
at most n except those divisible by the leading monomial of C.
Write k for their number and S for the sum of their degrees.
For \(n\ge d\), in each degree from d to n there are exactly d
retained monomials. Thus
\[
            k=dn+O_d(1),\qquad S=dn^2/2+O_d(n).
\]
No nonzero linear combination of the retained monomials vanishes
identically on C. Take n sufficiently large depending on d and
a small \(\tau>0\) that
\(S/\binom{k}{2}<1/d+\tau/2\). Use the chart theorem with
\(r=k\), and take \(h=\lceil(1/d+\tau)H\rceil\le H\).

Evaluate these k monomials on any k of our ordinary points whose
chart parameters lie in a single class modulo \(2^h\) on the
same chart. The resulting determinant is an integer, and
\[
                  |\det|_\infty\le k!(4X)^S,\qquad
                     2^{h\binom{k}{2}}\mid\det .                 \tag{6}
\]
For the divisibility, center the Taylor expansions at the first
parameter. Products preserve the integral coefficients and
order-k error by truncation. Each column is a sum of multiples
of the k vectors of powers of the parameter differences, of
orders 0 through \(k-1\), plus a vector divisible by \(2^{hk}\).
In a nonzero term of the multilinear expansion no two chosen
power vectors can have the same order. Each order j costs at
least hj in valuation and each error costs hk. The sum is at
least \(h\binom{k}{2}\).

By the choices of n,h the determinant vanishes for large X.
Thus there is a nonzero rational linear combination vanishing
on **all** the points in this class, using row rank. Bézout
bounds their count by dn. Combining with (5) and choosing first
\(\tau\), then \(\eta\), sufficiently small proves (1).
The argument uses the two cited parametrization results as
published theorems. Their proofs have not been independently
verified here.

More generally, the proof after §1 only needs the conditional
residue estimate (2) with some rate \(\rho\), and the bound on
ordinary archimedean sizes. A bound just on the number of
occupied residues at each depth from the root would not justify
the step at a flat projection in (4).
