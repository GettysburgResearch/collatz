# No positive escaping coefficient in the odd deformation

This note finishes [All](All.md), using (2) there and the
conclusions of [Edges](Edges.md). The inputs below are proposed
written lemmas of [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALL_DILATIONS.md), especially
the local comparison in [Sliding](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/SLIDING.md). We give
the change of variables and the checks that allow their use in
characteristic three. The main changes are to retain all positive
units, including even addresses, and to use a reverse path with
exactly one odd step per long block.

## 1. The positive unit series

By Edges there is no negative unit support. Every supported
negative odd address is greater than $-1/3$ and maps to a
positive unit. In particular $R_i$ is now an ordinary Laurent
series in W with t-series coefficients. Define
$$
   Y_i(W)=\sum_{\substack{n>0\\3\nmid n}}
                         \Xi_{i,n/m} W^n .
$$
Write $Y_i^{(r)}$ for the part with $n/m\equiv r\bmod3$.
The coefficient laws of All give exactly
$$
    Y_i^{(2)}(W^2)=b W^m R_{i-1}(W)^3,\qquad
    Y_i^{(1)}(W^4)=ab W^m R_{i-2}(W)^3.                            \tag{1}
$$
Indeed the odd inverse addresses are respectively
$(2y-1)/3$ and $(4y-1)/3$. All supported odd addresses are
included, even if the inverse happens to be negative.
Thus all dyadic rotations of $Y_i(W^{2^i})$ for i sufficiently
large have jointly bounded transcendence degree over $k((W))$
by the corresponding assertion for $R_i$. Use a common late
starting phase N. Algebraic relations valid in the t ordering
are still valid in the W ordering because each odd series has
a uniform lower W bound over all its t-degrees in that phase.

The shift $\theta$ takes P-th roots of t-series coefficients,
fixing t. Work in the perfect closure of $k((t))$.
We may replace h by a sufficiently large multiple throughout,
enlarging p by the same factor and taking the corresponding
iterate for $\theta$. Choose h so large that from every positive
unit y there is a reverse path of **exactly h steps** to a
positive unit x with
$$
                        2y<x\le\ell y/3.                          \tag{2}
$$
In fact choose $h-5\le B\le h$ with
$2^B y\equiv4\bmod9$, apply $B-1$ doublings and one inverse odd
step, and finish with $h-B$ doublings. The result is
$x=(2^h y-2^{h-B})/3$. Its numerator before the final doublings
has exactly one factor of three. Since $y\ge1/m$ the displayed
bounds hold for h sufficiently large. In the forward direction
any h shortcut steps stay at positive units and end at
$y'\le(3/2)^h y+O_h(1)$.

Put $z_n=\Xi_{N,n/m}$ for positive n prime to three and $z_n=0$
for other positive n. Let K be the perfect field generated over
k by the $z_n$. It contains every positive unit coefficient at
every integer phase. Indeed one can move any earlier phase
forward to N and any later phase backwards by arbitrary
doublings. Membership in a perfect field is unchanged along a
legal edge, by (2) of All. Thus $\theta K=K$ by the same phase
laws. The field is countable. Also K has a supported positive
unit coefficient on an escaping orbit, by moving the coefficient
from Edges to phase N. Here the escape is on the exponent
lattice, which is allowed to have denominator m.

## 2. The perfect coefficient field is finitely generated up to perfection

The rotations of $Y_N$ have finite transcendence degree over
$k((W))$ by (1). Also a finite list of the series
$Y_{N+jh}(W^{\ell^j})$ is dependent over that field. To undo
the common substitution by $2^N$ in these statements, split
the coefficients of a relation on the finite basis of the
Laurent field over its substituted copy and take a nonzero
component. In a minimal dependent sublist of dilations pass to
the separate maximal powers of three so that all evaluated
first partials of the relation are nonzero. The variables become
$$
    U_j=\sum_{n\ge1}(\theta^j z_n)^{B_j} W^{D_j n},\qquad
           B_j=P^j3^{b_j},\qquad D_j=\ell^j3^{b_j}.                \tag{3}
$$
The $D_j$ are distinct.

Here are the inputs to [First unknown §§2–5](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/FIRST_UNKNOWN.md).
For a perfect subfield E containing k, write $n_j$ for the
first exponent with coefficient outside E in $U_j$, allowing
infinity. If the minimum is large and finite,
$\min_j(n_j+c_j)$ is attained twice, with $c_j$ the order of
the j-th evaluated partial. Indeed truncate before the first
outside terms. All nonlinear errors begin at least at twice the
smallest outside index minus a fixed constant. A unique first
linear term would force its coefficient into E. By the same
argument on projections to dyadic classes, along any sequence
of E with first outside indices of $Y_N$ tending to infinity,
those indices have only finitely many **2-adic** limit points.
For each modulus, the projections in classes occurring infinitely
often would otherwise have a dependence. Pass to the separate
powers, choose a class with least power then least partial
order, and take the subsequence first outside in that class.
Its minimum is unique for large indices, impossible.

As a first application K is the perfect field generated by
the two-sided shifts of a finite initial list A of coefficients.
Otherwise for arbitrary initial lengths take E generated up to
perfection by those shifts. The outside indices in (3) are
$D_j n$ for the first outside index n of $Y_N$, violating the
tie. Now let $s\in\{1,-1\}$ and
$$
             E_q=k(\theta^a A:sa\le q)^{\rm perf}.
$$
If this chain does not stabilize, the first outside indices
$m_q$ of $Y_N$ are finite, nondecreasing and tend to infinity.
Since $\theta^s E_q=E_{q+1}$, (2) and its forward counterpart
give
$$
     m_{q+1}\le(\ell/3)m_q\quad(s=1),\qquad
     m_{q+1}\le (3/2)^h m_q+O(1)\quad(s=-1).                      \tag{4}
$$
For the first inequality take h backward steps, landing at
phase $N-h$ with a coefficient outside $E_q$. Moving back to
N by the phase identity gives a coefficient outside
$\theta E_q$. For the second use h forward steps and then
$\theta^{-1}$. By (3) and the tie above,
$$
               \min_j(D_j m_{q-sj}+c_j)
                        \quad\text{is attained twice}.             \tag{5}
$$

Use the numerical minimum recurrence lemma of
[First unknown §4](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/FIRST_UNKNOWN.md). Its proof uses
only a finite set of distinct positive factors, the twice
attained minimum with bounded additive terms, $m_q\to\infty$
and exponential upper growth with bounded one-step ratios
as in (4). It gives $\Lambda=\liminf m_q^{1/q}>1$, a positive
integer r and an unbounded set of q in one residue class modulo
r with bounded gaps such that
$$
                m_q=L_0\Lambda^q+O(1),\qquad L_0>0 .
$$
Here $\Lambda^r$ is rational and a positive multiple of r
occurs as a tie difference, so some positive integral power
$\Lambda^a$ with $r\mid a$ equals $\ell^{sa}$ times an integral
power of three. If $s=-1$ it has even denominator. If $s=1$,
(4) gives $\Lambda\le\ell/3<\ell$, forcing the denominator to
be divisible by three. Thus $\Lambda^r$ is nonintegral.

For convenience we spell out the denominator argument that also
finishes §4 below. Suppose integers $u_j\to\infty$ have finitely
many 2-adic limit points and
$u_{j+1}=r_j u_j+O(1)$ for $r_j$ in a fixed finite set of
rationals greater than one with a common prime dividing all the
reduced denominators. Pick nearest limit points $\alpha_j$.
Then $u_j-\alpha_j\to0$ dyadically. The bounded errors are
rational in a finite set, and so are the possible expressions
$\alpha_{j+1}-r_j\alpha_j$ in a finite set of 2-adic numbers.
Their difference tends to zero dyadically, so eventually
$$
                 u_{j+1}-\alpha_{j+1}=r_j(u_j-\alpha_j).
$$
A recurring center must be rational by iteration between two
returns, as the product of the factors exceeds one. Subsequent
centers are rational with bounded denominators by finiteness.
At the common prime the nonzero deviations would acquire
unbounded denominators. Zero deviations would contradict
$u_j\to\infty$. This is impossible. Applying it on the bounded
gap subsequence proves stabilization of each chain. Finite
expressions for generators in the two stabilization identities,
translated to the two ends of one large finite interval of shifts,
now give
$$
                     K=k(A')^{\rm perf}
$$
for a finite list $A'$ of coefficients and shifts, as in
[First unknown §5](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/FIRST_UNKNOWN.md).

## 3. Pole growth

Use [Eigenheight §§1–4](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/EIGENHEIGHT.md) with Frobenius
three. This is a separate input concerning a countable perfect
closure of a finitely generated field and an automorphism.
The value $\ell/P=2^h/3^p$ is separated from any rational
power of three as needed in that lemma. More explicitly the
purely inseparable degree there becomes $3^z$, the rank-r
comparison becomes $[E:E^3]=3^r$ and the comparison constant
is $3^{z/r-l}$ for a choice of Frobenius correction l. The
divisor-degree and discounted supremum arguments are otherwise
unchanged. A coefficient whose trajectory is eventually periodic
has finite $\theta$-orbit, by returning to its phase after a
multiple of h steps and comparing positive t-orders, as in
[Edges §1](Edges.md). Thus the escaping-coefficient version in
§4 there applies. One can also see the two cases directly.
If the escaping coefficients are all algebraic over the field of
periodic coefficients and their shifts, each has finite orbit by
the finite root-set argument. One can use the supremum of the
pole order over each finite orbit, choosing a place where an
escaping element has a pole. Otherwise take the algebraic
closure of the periodic field as constants and apply the general
lemma to the field generated up to perfection by a finite list
of escaping elements over those constants.

The input supplies $\eta>0$, $P\eta\ne\ell$, and for arbitrarily
small $\epsilon>0$ a finite-valued nonnegative measurement H
on the coefficient field, positive on some escaping coefficient,
zero on k, satisfying
$$
  H(u+v)\le\max(H(u),H(v)),\quad H(uv)\le H(u)+H(v),\quad
  H(u^a)=a H(u),\quad
  e^{-\epsilon}\eta H(u)\le H(\theta u)\le e^\epsilon\eta H(u)
                                                                    \tag{6}
$$
for positive integer a. It follows that
$H(uv)\ge H(u)-H(1/v)$ for $v\ne0$ and multiplication by a
nonzero scalar in k preserves H. Positive measurement transfers
both ways along the paths and shifts. Set
$$
        A_\epsilon^0=\limsup_{n\to\infty}
              \frac{\log(1+H(z_n))}{\log n}.
$$

If $P\eta<\ell$, take a positive unit with positive measurement
and an escaping orbit at phase N. Follow it forward for qh
shortcut steps, r of them odd, and let $n_q$ be the resulting
integer index. By escape and (2) of All,
$$
        n_q=n\,3^r\ell^{-q}\exp(o(q)),\qquad
        H(z_{n_q})\ge3^r(P\eta e^\epsilon)^{-q}H(z_n).
$$
The correction is the product of $1+m/(3v)$ at odd departure
indices v, whose logarithms tend to zero. For the second
inequality, the coefficient at phase $N+qh$ is a signed
$3^r$-th power and we move back by $\theta^{-q}$ and the
$P^q$-th root. Thus the ratio of H to the spatial index grows
at least exponentially in q and
$\log n_q\le qh\log(3/2)+o(q)$. In particular
$$
 A_\epsilon^0\ge 1+\frac{\log(\ell/(P\eta))-\epsilon}{h\log(3/2)}.
$$

If $P\eta>\ell$, instead apply (2) in reverse blocks q times.
There are exactly q odd steps in the blocks. Returning to N
now gives
$$
         2^q n<n_q\le n(\ell/3)^q,\qquad
         H(z_{n_q})\ge 3^{-q}(P\eta e^{-\epsilon})^q H(z_n).
$$
Here every block goes one phase period back, and the move to N
uses $\theta^q$ and the $P^q$-th power. Consequently
$$
            A_\epsilon^0\ge
                  1+\frac{\log(P\eta/\ell)-\epsilon}{\log(\ell/3)}.
                                                                    \tag{7}
$$
The crucial strict spatial bound $\ell/3<\ell$ uses one inverse
odd step per block. Arbitrary reverse doubling would give only
the weak inequality needed for growth, losing the denominator
test below.

For the common upper bound use the coefficient estimate of
[Pole records §3](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/POLE_RECORDS.md) on the polynomial
relation in (3). Its hypotheses are exactly distinct $D_j$,
powers $B_j$ with comparable measurements by (6), bounded
scalar measurements, and a nonzero partial at the index k
of smallest $D_k$. To recall the bound, take successive large
records of $h_n/n^T$ with $h_n=H((\theta^k z_n)^{B_k})$ if
unbounded for a sufficiently large fixed T. At the spatial
degree $D_k n+c_k$, with $c_k$ the order of that partial, all
products not using the k-th series at an index above $3n/4$
have measurement at most $h_n/2+O_H(1)$, since all factors
have indices at most $\tau n$ for fixed $\tau<1$. A larger
index can occur at most once. Grouping by that factor uses
the coefficients of the partial as multipliers, so indices
above n give nothing and the one at n has measurement at least
$h_n-O_H(1)$. The group at $n-d$, $0<d<n/4$, has bound
$$
      h_n\big((1-d/n)^T+C_1((d+C_2)/n)^T\big)+O_H(1).
$$
For T large the parentheses are at most $1-d/(2n)$ uniformly.
This isolates the target by (6), a contradiction. Hence
$1+c\le A_\epsilon^0\le C$ for fixed $c>0,C<\infty$ and all
sufficiently small slack parameters.

## 4. The final numerical inputs

Apply [Sliding §§1–6](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/SLIDING.md) to (3) and (6).
The numerical lemma is used with $D_j=\ell^j3^{b_j}$ and
$B_j=P^j3^{b_j}$, so $B_j/D_j=(P/\ell)^j$. The proof uses
this ratio identity and distinct spatial scales, the valuation
inequalities (6), and the nonvanishing partials with scalar
coefficients in a fixed finite span. Those coefficients here
are in k itself. There is no parity restriction on n. We state
precisely the consequences needed. For a limit
$A_*=\lim A_\epsilon^0$ along a sequence of slack parameters
tending to zero, put
$$
 \Lambda=(P\eta/\ell)^{1/(A_*-1)},\qquad
 G(x,u)=\sup_{a\in\mathbb Z}
 e^{-2\epsilon|a+\log_\Lambda x|}\eta^{-a}H(\theta^a u),\qquad
 w_n=G(n,z_n)/n^{A_*}.
$$
For fixed sufficiently small $\epsilon$ in that sequence,
$w_n\le M+O(1/n)$ for some $M>0$. At a fixed L the near-maxima
$w_n\ge M-L/n$ include arbitrarily long decreasing chains with
uniformly bounded additive errors in the indices, continuing
to a bounded range. Reversing from the bounded range and using
finite branching gives an increasing infinite chain with
$$
              n'= \Lambda^r n+O(1),\qquad
              \Lambda^r=D_j/D_k>1,\qquad r=j-k
$$
for pairs of indices in a fixed finite set. This is the chain
conclusion of Sliding read as in
[Pole records §5](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/POLE_RECORDS.md).

Use [Pole records §4](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/POLE_RECORDS.md) with dyadic
projections to conclude that these near-maxima have only finitely
many 2-adic limit points. We recall the hypotheses in this
application. Set $\nu=2\epsilon/|\log\Lambda|$ and take
$0<c'<A_*-1-\nu$. For each near-maximum n choose $y\le n$
maximizing $G(y,z_y)/y^{A_*-c'}$. Then $n-y=O_L(1)$ by the upper
bound on $w_y$, and at fixed y the pole function $G(y,\cdot)$
obeys the first three inequalities of (6). It satisfies
$$
        G(y,z_u)\le G(y,z_y)(u/y)^{A_*-c'-\nu},\qquad 1\le u\le y.
$$
The exponent exceeds one and every fixed scalar and its inverse
cost $O(y^\nu)=o(G(y,z_y)/y)$. The projection argument there
applies to any classes modulo $2^a$ visited infinitely often by
these y. In a proposed relation use the separate powers
$3^{b_j}$, choose a least such power and then a least partial
order at that power. Along the corresponding class, products
with all indices at most $(1-\tau)y$ for fixed sufficiently
small $\tau>0$ fall strictly below the target by the last
display and the common degree constraint. A larger index can
occur only once and must have the minimum power, since any
larger power is at least three times that one. Grouping by
that factor and using its partial, as in §3, excludes the
indices above y and separates the one at y from all smaller ones
by a fixed multiple of $G(y,z_y)/y$. Thus the projections would
have to be algebraically independent. The rotation dimension
bound of §1 bounds the number of such classes at every modulus,
giving the required finiteness. The bounded offsets $n-y$
preserve it.

Finally the growth factors in the chain have a common prime
in their denominators. For $P\eta<\ell$, r is negative and
$\Lambda^r=\ell^r3^{b_j-b_k}$ has even denominator.
For $P\eta>\ell$, r is positive and (7) gives
$\Lambda\le\ell/3<\ell$. Thus the denominator is divisible by
three. The denominator argument of §2 contradicts the chain
in both cases. This proves the asserted exclusion and finishes
the reduction of [All](All.md) to the cited written inputs.
