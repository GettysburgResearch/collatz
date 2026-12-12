# A summable defect and the current entering an escape

**Proposed written theorem.** For an arbitrary union B of escaping
components, an explicit local weight on the odd states has absolutely
summable error in the conservation law, even after weighting the error
by any fixed power of the logarithm of the state. Its **signed total**
is strictly negative if B is nonempty. The amount missing at infinity
can be measured both by a continuous singular distribution of normalized
heights and by letting an odd clock tend to minus infinity. At the
other end of that clock the weighted mass tends to zero.

These are identities under the escape hypothesis. They do not give a
contradiction. The arithmetic at finite modulus and the finite form of
the conservation calculation are [checked in Lean](Symbolic63Defect.lean).
The proof uses the written [transfer theorem](Symbolic63Transfer.md),
the [height estimates](Symbolic63Crossings.md), and the published inputs
specified below.

## Definitions

Use the shortcut T and next-odd map S. For odd x write
\(a(x)=v_2(3x+1)\), so \(Sx=(3x+1)/2^{a(x)}\). On B use
\[
 H_x=\lim_t 2^t 3^{-Q_t(x)} T^tx,\qquad u_x=x/H_x.
\]
Here \(Q_t\) counts odd departures. As in
[the crossing estimates](Symbolic63Crossings.md), for absolute K,
\[
 x+1<H_x\le Kx,\qquad H_{2x}=2H_x,\qquad
 H_{Sx}=3H_x/2^{a(x)},\qquad u_{Sx}=u_x+1/(3H_x).
\]
The last two identities are for odd x. Use \(g:B\to\mathbb Z\)
increasing by one on odd departures and unchanged on even departures.
Its origins on the components can be arbitrary and independent. Write
\(B_o\) for the odd part of B.

For independent positive geometric gaps \(G_i\), of probabilities
\(2^{-a}\) at a, put
\[
 D_i=\sum_{b=1}^i G_b,\qquad Z_k=\sum_{i=1}^k3^{i-1}2^{-D_i},
 \qquad W_k(y)=3^k\Pr(Z_k\equiv y\pmod {3^k}).
\]
Use \(W_0=1\). Set \(m(x)=\lfloor\log_2 x\rfloor\),
\(d(x)=\lfloor m(x)/200\rfloor\) and \(\delta=(\log_2 3)/200\).
The unused margin in this small choice of depth simplifies the estimates.
Define on \(B_o\)
\[
 w(x)=\frac{W_{d(x)}(x)}{H_x},\qquad
 J(y)=w(y)-\sum_{Sx=y} w(x),\qquad
 F(v)=\sum_{u_x\le v<u_{Sx}} w(x).
\]
Every parent is in \(B_o\). Write \(c=\tfrac12\log(4/3)\), using
natural logarithms without a subscript.

## Results

For every fixed \(A>0\), uniformly over B and all the grade origins,
\[
 \sum_{y\in B_o}(1+\log y)^A |J(y)|\ll_A 1.                         \tag{1}
\]
There is a finite positive measure \(\mu_B\) on \([1/K,1]\), possibly
zero, given on continuous functions f by
\[
 \int f\,d\mu_B=
     \lim_{\sigma\downarrow0}\sigma\sum_{x\in B}
                H_x^{-1-\sigma}f(u_x).
                                                                    \tag{2}
\]
This uses **all** starts in B. It is atomless and supported on a
Lebesgue null set. At every real v,
\[
 F(v)=\sum_{\substack{y\in B_o\\u_y\le v}} J(y)
                  +c\mu_B(({-}\infty,v]).
                                                                    \tag{3}
\]
In particular \(\sum J=-c\mu_B(\mathbb R)\). If
\(h=\underline d(B)\) denotes lower natural density, then
\[
 h\asymp \mu_B(\mathbb R),\qquad
 \#(B\cap [1,R])\ll hR\quad(R\ge1),\qquad
 \sum_{y\in B_o}|J(y)|\ll_\epsilon h^{1-\epsilon}
                        \quad(0<\epsilon<1).                         \tag{4}
\]
Thus a nonempty B gives strictly positive h.

For a nonempty B use
\[
 P_j(v)=\sum_{\substack{x\in B_o\\ g(x)=j,\ u_x\le v}}w(x),
 \qquad M_j=\min\{x\in B:g(x)\ge j\},
 \qquad V_j=\min\{x\in B:g(x)\le j\}.
\]
Both minima exist. There are arbitrarily high grades by forward
iteration and arbitrarily low ones by iterated unit predecessors of
any odd unit. For every integer j,
\[
 \begin{aligned}
 P_j(1)&=-\sum_{\substack{y\in B_o\\g(y)>j}}J(y)
                    \ll_A (1+\log M_{j+1})^{-A},\\
 \sup_v|P_j(v)-c\mu_B(({-}\infty,v])|
      &\ll_A(1+\log V_j)^{-A}.                                     \tag{5}
 \end{aligned}
\]
Thus \(P_j\) converges uniformly to zero as \(j\to+\infty\), and to
the continuous distribution function in (5) as \(j\to-\infty\).
Indeed the indicated minima tend to infinity at their respective ends
since there are only finitely many integers below each bound. These
rates use the minima, with no assumed rate for their growth in j.

## A local calculation and absolute summability

Removing the first reverse gap gives
\[
 W_{k+1}(y)=\sum_{\substack{a\ge1\\2^ay\equiv1\bmod3}}
           3\,2^{-a} W_k((2^ay-1)/3) .                            \tag{6}
\]
Indeed \(Z_{k+1}=2^{-a}(1+3Z'_k)\) given that gap. For positive
odd y the argument on the right is a positive odd parent. In
[the Lean file](Symbolic63Defect.lean), `enumerate` and `unique`
give the exhaustive list for gaps bounded by R, and `encoded`
checks the mass after multiplication by \(2^{Rk}\). The signed
congruence cancellation is `peel`, and `recursion` gives (6) at
finite cap with the same rescaling. Letting R increase gives (6)
by monotone convergence.

Each \(W_k\) is periodic of period \(3^k\), has mean one on a
period and satisfies \(0\le W_k\le3^k\). Moreover for
\(E_k=|W_{k+1}-W_k|\),
\[
 3^{-k-1}\sum_{b\bmod3^{k+1}} E_k(b)\ll_A(1+k)^{-A}
                                                                    \tag{7}
\]
for every fixed A. This is ordinary coarse-to-fine smoothing
[as used in §5 of the observation proof](Symbolic63Horizon.md).
One can lift from depth \(\lfloor k/2\rfloor\) to \(k+1\) and
project once to k. The projection is exactly the law of \(Z_k\)
since the last term is divisible by \(3^k\). The triangle inequality
gives (7).

Take \(R=2^m\), \(R\le y<2R\), and \(k=\lfloor m/200\rfloor\).
In units of \(1/H_y\), subtract the exact relation (6) at depth k
from the formula for J. This bounds the absolute value by
\[
 E_k(y)+\sum_{Sx=y}3\,2^{-a(x)}|W_k(x)-W_{d(x)}(x)|.
\]
For \(a\le m/8\), at large m the depths in the difference lie between
\(k-1\) and \(2k\). Telescope using the corresponding \(E_i\).
For fixed a the compatible y form a progression of stride six, and
the corresponding x a progression of stride \(2^{a+1}\), coprime to
three. Hence each \(E_i\) sums over the x progression to at most
\(O_A(R(1+m)^{-A})\) by (7), since \(3^{2k+1}\le R\).
The initial \(E_k(y)\) has the same estimate on the full interval.
One extra power handles the telescoping. For \(a>m/8\) use
\(W_{d(x)}(x)\le x^\delta\), \(x\le 2^{a+1}R\).
The contribution to the octave after division by \(H_y\) is
\(O(2^{m\delta-m(1-\delta)/8})\). This proves (1) on summing
octaves with sufficiently many powers. In particular each parent
sum converges.

## Density comparison and the size of the absolute error

[Weaver, Paper 12, Theorems 14 and 17](https://rstation.ai/problems/collatz/papers/12)
give the comparison needed in (4). Here is the deduction from the
first-landing form, which also covers arbitrary unions without
assuming existence of their densities. Each odd unit y in B at most R
receives at least \(c_0 X/R\) odd starts in \((X/4,X]\) first
landing at or below R exactly at y for all sufficiently large X.
These sources are disjoint as y varies and belong to B. Taking the
lower limit after division by X yields the bound \(O(hR)\) for
the number of odd units. One may round R up.

For an odd multiple x of three in B with \(x\le R\), the shortcut
\((3x+1)/2\) gives an injective image among units up to \(2R\).
Count even units there by grouping them according to the exponent of
two and applying the odd-unit bound at the divided radii. This gives
\(O(hR)\) also for the odd multiples of three. Another geometric
sum over even parts proves the count in (4). Alternatively, Weaver's
odd-unit embedding \(x\mapsto4x+1\) on nonunits gives the same
estimate directly, since it preserves S. The finite arithmetic for
this version is `embed`.

We record why summation of the weights below a cutoff costs just one
logarithm. Iterating (6) and the height identity gives
\[
 W_k(y)/H_y=\sum_{S^k x=y} 1/H_x .
\]
For variable k equal to \(d(y)\), an odd x belongs to at most two such
sums. If \(k_2>k_1\) are two possible indices, then
\(y_2=S^{k_2-k_1}y_1\le2^{k_2-k_1}y_1\), so
\(k_2-k_1\le1+(k_2-k_1)/200\). For \(y\le2^L\), the preimages
with \(x\le2^{2L}\) therefore contribute \(O(h(1+L))\) by the count
in (4) and dyadic summation. Larger x require the total of the k gaps
to exceed L, since \(x\le2^{D_k}y\). Their contribution for each y
is at most
\[
 \frac{3^k}{H_y}\Pr(D_k>L)
 \le H_y^{-1} 2^{-L/2}(3(1+\sqrt2))^k
\]
by the geometric moment at \(\sqrt2\). Here \(k\le L/200\).
This proves \(\sum_{y\le 2^L}w(y)\ll h(1+L)\).

For \(y\le2^L\), the parent contribution from \(x\le2^{2L}\)
is now bounded by the same estimate at \(2L\), because S is a
function. Larger parents require \(a>L\), so the earlier geometric
tail estimate and the count in (4) give \(O(h(1+L))\) as well.
Together with (1) this bounds \(\sum |J|\) by
\(O_A(h(1+L)+(1+L)^{-A})\). Taking \(L=h^{-\epsilon}\)
and sufficiently large A proves the last estimate of (4) when h is
positive. At zero density the count has already forced B empty.

## The Abel limit

Begin with a Lipschitz function f on \([0,1]\). Let \(D_\sigma(f)\)
denote the expression before the limit in (2), for
\(0<\sigma\le1/4\). It is uniformly bounded in terms of
\(\lVert f\rVert_\infty\). For each fixed positive integer a we claim
\[
 \sigma\!\sum_{\substack{x\in B_o\\a(x)=a}}
           w(x)H_x^{-\sigma}f(u_x)
    =2^{-a-1}D_\sigma(f)+o(1)\qquad(\sigma\downarrow0).              \tag{8}
\]
The same formula holds upon restricting the sum on the left to
\(g(x)\ge j\) and restricting the sum defining D on the right to
\(g\ge j+2\).

Indeed the initial shortcut parity word is a one, \(a-1\) zeros and
one more one. It gives a single residue class modulo \(2^{a+1}\).
The endpoint
\[
 z=T^{a+1}x=\lambda x+b,\qquad
 \lambda=9/2^{a+1},\qquad b=(3+2^a)/2^{a+1}
\]
has \(H_z=\lambda H_x\), \(u_z=u_x+b/H_z\) and grade \(g(x)+2\).
For each input octave with fixed d, prescribing also
\(x\bmod3^d\) gives exactly one progression of z of stride
\(3^{d+2}\) in the transformed interval. This follows by varying x
in steps of \(2^{a+1}3^d\). Replacing \(f(u_x)\) by \(f(u_z)\)
costs \(o(1)\) after the factor \(\sigma\), by the Lipschitz bound
and \(W_{d(x)}\le x^\delta\).

On the transformed interval apply the
[single-residue estimate](Symbolic63Transfer.md) to each of these
progressions. The bounded test needed is
\[
 \mathbf1_B(z) u_z^{1+\sigma} f(u_z),
\]
with the extra grade restriction if present, and with value zero
off B. Through \(t=\lfloor m/4\rfloor\) steps from this interval
the change of u is \(O_a(2^{t-m})\), since every state at step i
is at least \(z/2^i\). The test can therefore be taken at the exact
terminal pair to this accuracy, uniformly in \(\sigma\). For the grade
restriction subtract \(Q_t\) from the terminal grade. The functions
\(u^{1+\sigma} f(u)\) have uniformly bounded Lipschitz constants.

For clarity, divide the transformed interval into blocks of
\(2^{\lfloor m/2\rfloor}\) consecutive integers and a final remainder.
The single-residue inequalities hold with fixed margins for time t
and depth \(d+2\). The weight \(z^{-1-\sigma}\) is constant up to
relative \(O_a(2^{-m/2})\) on each block. Replacing the sum on one
progression by \(3^{-d-2}\) times the unrestricted sum incurs an
absolute error
\[
 O_{a,f,A}\big(3^{-d-2}2^{-m\sigma}(1+m)^{-A}\big)
\]
on the whole transformed octave. Rounding the progression counts and
the last block are exponentially cheaper since \(3^{d+2}\ll2^{m/100}\).
Now sum against the \(3^d\) residue weights \(W_d(r)\), whose sum
is \(3^d\). The transformed octaves cover all sufficiently large z
exactly once. The remaining coefficient
\(\lambda^{1+\sigma}/9\) tends to \(2^{-a-1}\), proving (8).
All finite initial ranges disappear in this Abel limit.

For use in summing the drift, on an octave the weighted sum
\[
 \sum_{\substack{x\in B_o\\m(x)=m,\ a(x)=a}} w(x) H_x^{-\sigma}
\]
is \(O(2^{-m\sigma}2^{-a})\) if \(a\le m/2\), by averaging
\(W_d\) along the dyadic progression. For larger a the bound
\(O(2^{-m\sigma}2^{m\delta}(2^{-a}+2^{-m}))\) follows from the
size bound alone, and \(a\le m+3\). These bounds still give summable
tails in a after multiplication by
\[
 |1-(2^a/3)^\sigma|/\sigma \ll (1+a)2^{a/4}
\]
and the Abel factor \(\sigma\), uniformly for the indicated
\(\sigma\). In particular all rearrangements with the regulator
present are absolutely convergent.

Write \(r_x=2^{a(x)}/3\). We have the identity
\[
\begin{aligned}
 \sum_{y\in B_o} J(y)H_y^{-\sigma}f(u_y)
   &=\sum_{x\in B_o}w(x)H_x^{-\sigma}(f(u_x)-f(u_{Sx}))\\
   &\quad+\sum_{x\in B_o}w(x)H_x^{-\sigma}(1-r_x^\sigma)f(u_{Sx}).
\end{aligned}                                                       \tag{9}
\]
The first term has an absolutely convergent limit since the u-increment
is \(1/(3H_x)\). Replacing \(f(u_{Sx})\) in the second by \(f(u_x)\)
costs \(o(1)\) by dominated convergence, using \(r_x\le 2x\).
By (8) and the uniform tails the second term is
\[
 -D_\sigma(f)\sum_{a\ge1}2^{-a-1}\log(2^a/3)+o(1)
                 =-cD_\sigma(f)+o(1).
\]
The left side of (9) has a limit by (1). Since c is positive,
\(D_\sigma(f)\) has a limit. Uniform approximation extends this
conclusion to continuous f, defining the measure in (2). By the
density comparison, partial summation and \(x<H_x\le Kx\) its mass
is between \(h/K\) and an absolute multiple of h. This proves the
remaining assertion of (4).

## The source term and the clock limits

Each distinct numerical height H supports disjoint half-open crossing
intervals. Their contributions at that height are bounded by
\(H^{-1+\delta}\). The [height count](Symbolic63Crossings.md)
with exponent \(0.939<1-\delta\) gives uniform convergence when
summing over heights, also on restriction to any subset. Consequently
F is right continuous, with left limits and jumps precisely
\(\sum_{u_y=v} J(y)\). Indeed both the starting and ending masses
at v converge absolutely by the same bound. For compactly supported
smooth f on the line, (9) at the limit gives
\[
 -\int F(v) f'(v)\,dv
        =\sum_{y\in B_o}J(y)f(u_y)+c\int f\,d\mu_B .
\]
Both sides use the absolutely convergent integrated increments.
Taking the right continuous primitive vanishing below zero proves
(3). Comparison of the jumps shows that \(\mu_B\) has no atoms.
Its support is contained in the closure of the \(u_x\), a null set
by [the stopping-set estimate](../arithmetic/STOPS.md) with empty
stopping set, reflecting its correction coordinate about \(1/2\).

For fixed j the set of starts with \(g\ge j\) in B has density
zero. To see this, first restrict to starts reaching some integer at
most N. The number of odd departures up to that visit is bounded by
the largest grade of the finitely many eligible targets minus j.
The total duration for starts at most X is \(O_{N,j,B,g}(1+\log X)\)
by the height identity. Each target and word determine at most one
start. Thus these starts are at most polynomially many in \(1+\log X\)
with fixed N and grade choices. The remaining starts avoid
\([1,N]\) forever and their upper density tends to zero as N grows,
by the fixed-barrier theorem, for example
[Wren, Paper 55](https://rstation.ai/problems/collatz/papers/55).
This last use only requires convergence to zero.

For a grade tail the drift term in (9) now tends to zero by (8)
with its extra grade condition, using density zero and the same
uniform tails. At the boundary there is a contribution from grade
\(j-1\). More explicitly,
\[
\begin{aligned}
\sum_{g(y)\ge j} J(y) H_y^{-\sigma} f(u_y)
 &=\sum_{g(x)\ge j} w(x) H_x^{-\sigma}(f(u_x)-f(u_{Sx}))\\
 &\quad-\sum_{g(x)=j-1}w(x)H_{Sx}^{-\sigma} f(u_{Sx})+o(1),
\end{aligned}
\]
where all these sums use odd states. The finite identity before
dropping the drift is the grade split in `flux` of the Lean file,
stated there for integer weights after clearing denominators. At
\(f=1\), monotone convergence gives the first identity of (5)
with j replaced by \(j-1\), including finiteness of the boundary
sum. Its bound follows from (1).

For general f one may now take the limit throughout. Taking
right continuous primitives as above, and writing \(F_{\ge j}\)
for crossings restricted to grades at least j, gives
\[
 F_{\ge j}(v)
    =\sum_{\substack{g(y)\ge j\\u_y\le v}} J(y)
          +\sum_{\substack{g(x)=j-1\\u_{Sx}\le v}} w(x).
\]
Adding the crossings at grade \(j-1\) and subtracting (3) gives
\[
 P_{j-1}(v)-c\mu_B(({-}\infty,v])
       =\sum_{\substack{g(y)<j\\u_y\le v}}J(y)-F_{<j-1}(v).
\]
The right side in absolute value is bounded by the tail in (1)
from \(V_{j-1}\) on, plus
\(O(V_{j-1}^{0.939-1+\delta})\) by the height count.
This is the second assertion of (5).

## What remains

Absolute summability of J allows a signed sum over all states.
It does **not** justify summing the two terms defining J separately
and cancelling them. Their equal infinite masses would discard the
last term in (9). Formula (5) locates this same error in the negative
grades. At positive grades the weighted crossing mass tends to zero
while a particular forward path can retain all its earlier predecessors.
For example, a lower bound \(w(y)\ge c' d(\mathcal P(y))\) with
fixed positive \(c'\) along an unbounded sequence of grades on the
path would contradict (5) for any escaping odd unit. The known
domination in [Weaver, Paper 12, Corollary 5](https://rstation.ai/problems/collatz/papers/12)
has the opposite direction. Neither a positive escape nor a nontrivial
cycle has been excluded.
