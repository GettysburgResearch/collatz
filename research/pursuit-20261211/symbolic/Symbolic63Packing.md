# Joint limits on repeated factors in a high window

**Proposed written result.** Consider the shortcut map
\(T(x)=x/2\) on even integers and \(T(x)=(3x+1)/2\) on odd ones.
In a window of \(O(\log X)\) steps in which all states are
\(X^{1+o(1)}\), mark any fixed number of cuts spaced at least
\((1+\epsilon)\log_2 X\) apart. At each cut record the longest
parity prefix copied from an earlier marked cut, and the largest
number of odd departures in a matching parity suffix ending at an
earlier marked cut. Write \(\gamma=\log_2 3\). Then
\[
 \sum_{\text{cuts}}\left(\text{copied prefix length}
           +\gamma\,\text{copied suffix odd count}\right)
       \le (1+o(1))\log_2 X.                                           \tag{1}
\]
Use zero for a missing match. The two matches can use **different**
source cuts. The prefix and suffix orders may also be chosen independently.
One can even replace each kind of copying by an arbitrary forest of
matches between the marked cuts. The right side does not include a
factor counting the cuts. The argument needs their number to be fixed.

A second consequence applies to windows with substantial growth.
For \(p\) steps beginning at \(x\) and ending at \(y\), write \(q\)
for the number of odd steps. Suppose \(x=2^{hp+o(p)}\) with fixed
\(0<h<1\) and the smallest state is \(2^{hp+o(p)}\) too. Then
the congruence
\[
                     y\equiv Bx \pmod{3^q}                            \tag{2}
\]
cannot hold for arbitrarily large \(p\) with \(B\) a sum of a bounded
number of powers of two of exponents \(O(p)\) times signed integers
of bit length \(o(p)\). Negative exponents are allowed. In particular,
when \(x\) is prime to three, the least absolute exponent solving
\(2^\ell x\equiv y\pmod{3^q}\) satisfies \(|\ell|/p\to\infty\).
There is no conclusion here about the existence of an escape.

The argument uses the [primitive support theorem](../descent/PLUCKER.md)
and its [moving-coefficient version](../descent/SLOW.md). Those are
written arguments based on the [p-adic Subspace Theorem, Theorem 1.1
in Evertse's notes](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
The finite word implications are separated below.

## Heights and adjacent carries

Let \(p\to\infty\) be a scale. Write \(x_i=T^{t_i}x_1\)
at cuts \(0=t_1<t_2<\dots<t_m=O(p)\), with fixed \(m\).
Let \(Q_i\) count the odd departures before \(t_i\). After passing
to subsequences take the limits
\[
 h_i=\lim\frac{\log_2 x_i}{p},\qquad
 \tau_i=\lim\frac{t_i}{p},\qquad
 b_{ij}=\lim\frac{\log_2 \min_{t_i\le t\le t_j} T^t x_1}{p}
         \quad(i<j).
\]
Assume all the heights are bounded and all states in the window are
at least \(2^{bp}\) for some fixed \(b>0\). For \(i<j\),
\(d=t_j-t_i\), \(q=Q_j-Q_i\), put
\(M_i=2^{-t_i}3^{Q_i}\) and
\[
                  A_{ij}=2^d x_j-3^q x_i .
\]
Each odd departure from \(z\) multiplies the ratio to the homogeneous
evolution by \(1+1/(3z)\). Thus
\[
 x_i=M_i x_1(1+O(p2^{-bp})),\qquad
 0\le A_{ij}\le 2^d x_j\,2^{-b_{ij}p+o(p)}.                          \tag{3}
\]
The second bound follows by using the minimum on the indicated
subinterval in the same product estimate.

For a nonempty ordered subset \(J=\{j_1<\dots<j_r\}\) define
\[
 W(J)=h_{j_1}+\sum_{a=2}^r(h_{j_a}-b_{j_{a-1},j_a}).
\]
It is nondecreasing under inclusion. Inserting a cut \(j\) between
\(i,k\) adds \(h_j-\max(b_{ij},b_{jk})\), which is nonnegative.
The endpoint cases use \(b_{ij}\le\min(h_i,h_j)\).

## Rank of separated cuts

Use a stabilized field of sequences as in [SLOW](../descent/SLOW.md).
The finitely many positive rational units supported at two and three
include every \(2^{t_i},3^{Q_i}\) and may also include any prescribed
finite list of such units of logarithmic height \(O(p)\). Take limits
of the normalized valuations and stabilize all required polynomial
tests by passage to subsequences. The field \(L\) of coefficients
of logarithmic height \(o(p)\) is taken within this stabilized field.
Choose unit generators \(u_1,\ldots,u_D\) modulo the units in \(L\)
by lifting a group basis of the normalized valuation pairs. Use
\(R=L[u_1^{\pm1},\ldots,u_D^{\pm1}]\) and \(K=\operatorname{Frac} R\).
Write \(\beta,\chi\) for the weights
\[
             \beta=\lim v_2/p,\qquad \chi=\lim \gamma v_3/p .
\]
A unit is a Laurent monomial times an element of \(L\).
On Laurent monomials the real weight is \(w=\beta+\chi\).
By SLOW, these monomials are independent over \(L\) and every nonzero
Laurent polynomial has normalized real log absolute value tending to
the maximum \(w\) of its support.

Let \(I=\{1,\ldots,m\}\). We claim that the \(x_i\) are independent
over \(K\) provided
\[
       \tau_i-\tau_{i-1} > W(I\setminus\{i\})\quad (2\le i\le m).      \tag{4}
\]
If \(m=1\) this is immediate. Otherwise suppose there is an inclusion
minimal dependent subset \(C\). It has at least two elements and rank
\(r=|C|-1\). Represent the columns in a basis of their span over \(K\),
clearing denominators to use a matrix over \(R\). Divide its maximal
minors by their common gcd. The resulting signed primitive minors
\(P_i\) on \(C\setminus\{i\}\) are nonzero and satisfy
\(\sum_{i\in C}P_i x_i=0\). Let \(\beta_*,\chi_*\) be the separate
minima over all their supports.

Fix \(i\in C\), \(J=C\setminus\{i\}=\{j_1<\dots<j_r\}\).
**Append the adjacent carries** \(A_{j_{a-1},j_a}\) for \(2\le a\le r\)
to the original columns of \(C\). They are integral sequences. No
such carry vanishes eventually since its two columns belong to the
independent set \(J\). All new columns are Laurent combinations of
the old ones with coefficients having nonnegative \(\beta,\chi\).
The common gcd of maximal minors does not change by multilinearity,
since all old minors remain and all new ones are combinations of
them. With that same normalization the two separate minima do not
change either. The determinant on \(x_{j_1}\) followed by these
\(r-1\) carries is triangular in the \(J\)-columns. Its primitive
minor is, up to sign,
\[
                   2^{t_{j_r}-t_{j_1}}P_i.
\]
By (3), its total normalized real height bound is
\(\tau_{j_r}-\tau_{j_1}+W(J)\). Applying (1) of PLUCKER to this
minor subtracts exactly the same time difference on the left.
Consequently **each monomial** \(a\) of \(P_i\) satisfies
\[
   0\le(\beta(a)-\beta_*)+(\chi(a)-\chi_*)\le W(C\setminus\{i\}).      \tag{5}
\]
Appending carries separately for the different \(J\)'s gives the same
minima throughout.

In particular the \(\beta\)-support of \(P_iM_i\) lies in
\[
       [\beta_*-\tau_i,\ \beta_*-\tau_i+W(C\setminus\{i\})].
\]
These intervals for \(i\in C\) are disjoint by (4) and monotonicity
of \(W\). Hence \(\sum_{i\in C}P_i M_i\) is a nonzero Laurent polynomial
whose normalized real log absolute value tends to the same limit as
that of \(\max_i|P_iM_i|\). Yet the circuit relation and (3) give
\[
  \left|\sum_{i\in C}P_i M_i\right|
       \ll p2^{-bp}\max_{i\in C}|P_i M_i|.
\]
This is impossible, proving (4)'s rank assertion.

## A simultaneous bound at two and three

Assume (4). At each \(v=2,3\), choose an arbitrary total order
\(\prec_v\) on \(I\) and forms
\[
             F_{v,i}=x_i+\sum_{j\prec_v i}P_{ijv}x_j,\qquad
             P_{ijv}\in R .
\]
Then
\[
 \limsup\frac{1}{p}\sum_{i\in I}
      \big(v_2(F_{2,i})+\gamma v_3(F_{3,i})\big)\le W(I).              \tag{6}
\]
Here forms and supports are fixed as elements of the sequence field,
with all the extra units and coefficients included in the stabilization.
At the real place put \(F_{\infty,1}=x_1\) and
\(F_{\infty,i}=x_i-(M_i/M_{i-1})x_{i-1}\) for \(i>1\). By (3)
the sum of their normalized real log absolute values has upper
limit at most \(W(I)\).

For the proof translate each \(x_i\) by all monomials \(u^a\) in
a large fixed box \([-N,N]^D\). The resulting coordinates are
independent over \(L\) by full rank over \(K\). They are rational
S-integers. At each place replace \(u^a x_i\) by \(u^a F_{v,i}\)
for all translates in the same interior box, inset by a fixed width
sufficient for all the coefficient supports. These are \(L\)-bases
by triangularity, including the unchanged boundary. For a given
translate the three local costs of the monomial cancel. Boundary
translates cost at most \(\sum_i h_i\) each, since the \(x_i\)
are integers. If (6) fails by a fixed margin along a subsequence,
the total cost per interior translate is strictly negative in the
limit. One can take a further subsequence with all local normalized
costs convergent since these nonzero expressions have logarithmic
height \(O(p)\). Choose \(N\) large and fixed so that the entire sum
is negative, as the interior fraction tends to one. This contradicts
(1) of SLOW applied to these bases. The argument also works with only
one translate if there are no generators.

## Copying and padding

For (1), use \(p=\log_2 X\) and \(h_i=b_{ij}=1\). Every nonempty
subset has \(W=1\). The spacing makes (4) strict. Equal future
parity strings of length \(L\) give \(2^L\mid x_i-x_j\).
Equal past strings with \(k\) ones give \(3^k\mid x_i-x_j\).
Both follow by subtracting affine formulas with a common carry.
Take a rooted forest for each kind of matching. Order its vertices
parent before child and use the child minus parent as each nonroot
form, using \(x_i\) at roots. Equation (6) proves (1) since root
valuations are nonnegative. Orders and forests can be fixed on a
subsequence. Any failure of the asymptotic bound by a fixed positive
margin would persist on such a subsequence, so the conclusion holds
for every choice. In particular the cuts cannot be identical states
along an unbounded subsequence.

For (2), take just the two cuts at times zero and \(p\). We have
\(1>h_1=h=b_{12}\) and \(W(I)=h_2\), taking subsequences as needed.
Use \(F_{3,2}=y-Bx\) and all other finite forms equal to their
original coordinates. The stated sums \(B\) are elements of \(R\).
By (6) their ternary valuations obey
\[
             \gamma v_3(y-Bx) \le (h_2+o(1))p,
        \qquad \gamma q=(1+h_2-h+o(1))p
\]
where the last equality is (3). This rules out (2). Here \(q>0\)
eventually, and the final state is prime to three after an odd
departure. For \(x\) prime to three the congruence with \(B=2^\ell\)
always has a solution. Indeed \(v_3(4^{3^a}-1)=a+1\) by cubing
inductively, so 2 generates the unit group modulo \(3^q\).
A bounded ratio \(|\ell|/p\) on a subsequence would contradict
what we just proved.

Any unbounded orbit would supply such windows for every sufficiently
large integer \(p\), by taking the last upcrossing of
\(2^{\lfloor p/4\rfloor}\) before reaching \(2^{2p}\).
The new state \(x\) is prime to three, lies between the threshold
and twice the threshold, and has at least \(p\) more steps above it
because \(T(z)\le 2z\).

For nonnegative \(\ell\) with \(2^\ell x\ge y\), the congruence with
\(B=2^\ell\) has the following exact interpretation. Let \(w\) be the
length-\(p\) word from \(x\). One can prepend a copy of \(w\)
and then \(\ell\) even steps so that the trajectory spells
\(w0^\ell w\) and reaches \(x\) at the second copy. Indeed
\(z=x+2^p(2^\ell x-y)/3^q\) works. Necessity is the past matching
divisibility. Thus in the above high windows the required even
padding has superlinear length.

[Symbolic63Packing.lean](Symbolic63Packing.lean) imports
[Climb.lean](../complexity/Climb.lean). The lemmas `future` and
`past` verify the two matching divisibilities using natural subtraction
(apply them in both orders). `lift` verifies translation of a word,
and `padding_iff` and `padding_consequences` verify the congruence
criterion and the concatenated word. The asymptotic rank and valuation
bounds in this note are written mathematics outside Lean.
