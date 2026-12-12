# Ruling out prescribed differences on the intermediate scales

**Proposed written theorem.** Consider $N$ consecutive positive odd
states $s\le x_i<4s$, $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$,
with $s\to\infty$. Repetitions are allowed. Set $X=2s$,
$Y_i=C_i x_i\in[X,2X)$ by the unique dyadic lift,
$C_i\in\{1,2\}$, $u_i=\log_2(Y_i/X)$ and $y_i=2^{u_i}$.

Let $\mathcal B$ consist of **all** such folded odd labels that
have at least $\lceil\log_3 X\rceil$ odd transitions of past
inside $[s,4s)$. The past can be on another path. In particular
every label on a cycle in this band is in $\mathcal B$.

For fixed $\eta,\delta>0$ and fixed nonnegative integer d, there
exists $\sigma>0$ with the following property. Suppose $N\ge X^\eta$,
$0<\delta<1/2$, and P is any real polynomial in two variables
of degree at most d with maximum absolute coefficient
$$
                   X^\delta\le\|P\|\le X^{1-\delta}.
$$
Then
$$
 \boxed{\displaystyle
 \#\{0\le i<N:\ \exists Z\in\mathcal B,\quad
  |Z-Y_i-y_i P(i/N,u_i)|\le X^\sigma\}
                  \ll_{\eta,\delta,d} N X^{-\sigma}.}             \tag{1}
$$
Thus a launch rarely has even one partner at the prescribed
displacement. No correspondence between launches and partners
is required. The intermediate scales matter. Actual adjacent
dates can have ratios close to fixed powers of two times three.

One application to ordered cycles is given in §3. It handles
**unweighted** differences between rank errors at displacements
up to $p^{1-\epsilon}$ for every fixed $\epsilon>0$, for every
observation interval of polynomial length.

The only external Diophantine input to (1) is the classical finite
irrationality measure of $\gamma=\log_2 3$. For related methods see
[Endpoint §1](ENDPOINT.md) and [Ordered pairs](../curves/PAIRS.md).
Here a polynomial twist can be retained throughout all the
differencing steps. This permits a term on the scale of the
*actual* launch, whose approximation by a smooth exponential can
have a large error after insertion in the character.

## 1. Polynomial twists of a perturbed rotation

We give the details of the power estimate used below. Suppose
$u_{i+1}=u_i+\gamma+O(1/X)\pmod1$, $0\le u_i<1$, and
$N\ge X^\eta$. Constants can depend also on the fixed implied
constant in the angle errors. Write $e(z)=\exp(2\pi\mathrm i z)$.
For $X^\delta\le\|P\|\le X^{1-\delta}$ one has
$$
       \left|N^{-1}\sum_{i<N}e(2^{u_i}P(i/N,u_i))\right|
                      \ll X^{-\tau}                               \tag{2}
$$
for some $\tau>0$ depending only on the fixed data.

First the joint discrepancy of $(i/N,u_i)$ on rectangles in
$[0,1]^2$ is $O(X^{-c})$ for some $c>0$. Indeed, translate the
indices by the first $H=\lfloor X^{\min(\eta,1)/3}\rfloor$
nonnegative lags. The time endpoints cost $O((H+1)/N)$.
The rotated angles at those lags have discrepancy $O(H^{-c'})$
for a fixed $c'>0$ before perturbation. For example, use
$\|q\gamma\|_{\mathbb R/\mathbb Z}\gg q^{-B}$ for some $B\ge1$,
the geometric sum estimate and Erdős–Turán up through
$H^{1/(2B+2)}$. The perturbation enlarges angle intervals by
$O(H/X)$. Lower and upper bounds follow by enlarging and
shrinking, also at the circular cut.

Here is an elementary sublevel estimate we will use twice.
For any such degree bound there is $c_d>0$ such that a
nonzero bivariate polynomial F satisfies
$$
       |\{(t,u)\in[0,1]^2: |F(t,u)|\le a\|F\|\}|
                  \ll_d a^{c_d}\qquad (0<a\le1).                 \tag{3}
$$
For degree at least one, the univariate estimate with exponent
$1/d$ follows by interpolating at $d+1$ points of the sublevel
set separated by at least its measure divided by $3(d+1)$.
Such points can be chosen successively by deleting the forbidden
neighborhoods. A coefficient of F as a polynomial in u is a
polynomial in t of norm $\|F\|$. Use the univariate estimate
on this polynomial at relative threshold $\sqrt a$, and on all
remaining u slices at threshold at most $\sqrt a$. Degree zero
is immediate. The same sublevel bound for empirical points holds,
up to an additional power saving, when $a$ is at least a
sufficiently small inverse power of X. In fact use a square
grid of mesh comparable to $X^{-c/4}$. On each cell $F/\|F\|$
changes by $O_d(X^{-c/4})$, and the total discrepancy error is
$O(X^{-c/2})$.

Put $A=\|P\|$. The continuous integral of the phase in (2) is
$O_d(A^{-c''})$ for $A\ge1$ and some $c''>0$. Its phase
derivative in u is $2^u Q$ where
$Q=(\partial_u+\log 2)P$. This operator is invertible on
polynomials of degree at most d, so $\|Q\|\asymp_d A$.
Use (3) to discard $|Q|\le\sqrt A$. For each fixed t,
the remaining u set splits into boundedly many intervals of
monotone phase derivative of magnitude at least $\sqrt A$,
using the zeros of $Q\pm\sqrt A$ and
$(\partial_u+\log 2)Q$. Identically zero polynomials in a
slice need no cuts. The first derivative test gives the claim.

Choose $0<\rho<\min(c/10,\delta)$. If
$X^{\rho/2}\le A\le X^\rho$, comparison with this integral
using the same grid costs $O_d(X^{\rho-c/4}+X^{-c/2})$,
which proves the needed assertion in this range.

For larger A take a fixed $\xi>0$ sufficiently small in terms
of $\rho,B,\eta,\delta$. Dirichlet gives $1\le q\le X^\xi$
with $q\gamma$ congruent to a signed $\omega$ satisfying
$$
                 X^{-2B\xi}\le|\omega|\le 2X^{-\xi}
$$
for large X. Use van der Corput with
$J=\lfloor X^{\xi/4}\rfloor$ translations in steps of q.
For $h=jq$, $1\le j<J$, let $\theta=j\omega$.
Except for $O(N(X^{-\xi/2}+X^{-c}))$ indices near the cut, and
the $O(h)$ end indices, the differenced phase equals
$$
     2^{u_i}P_h(i/N,u_i)+O_d(Ah/X),\qquad
     P_h(t,u)=2^\theta P(t+h/N,u+\theta)-P(t,u).                 \tag{4}
$$
Indeed $|\theta|\le X^{-\xi/2}$ and the angle error is
$O(h/X)$. We can require $h/N=o(|\theta|)$ uniformly.
On the fixed finite-dimensional polynomial space the operator
$P\mapsto P_h/\theta$ then converges in norm to the invertible
operator $\partial_u+\log 2$. Consequently
$$
             A X^{-3B\xi}\le \|P_h\|\le A X^{-\xi/3}.             \tag{5}
$$
Take $3B\xi<\rho/2$ and $2\xi<\min(\eta,\delta)$, decreasing
$\xi$ further for $h/N=o(|\theta|)$.
All errors in (4) after normalized averaging save a fixed power.
By Cauchy on the average of the translated sums, the square of
the normalized original absolute value is bounded by a constant
times $1/J$, the largest absolute mean with $P_h$ in place
of P, and those errors, added together. Repeat while the norm
exceeds $X^\rho$. The number of steps is bounded in terms of
$\xi$ by (5) and the terminal norm is at least $X^{\rho/2}$.
This proves (2).

## 2. The trit obstruction

At every odd step,
$$
     2^{b_i}Y_{i+1}=3Y_i+C_i,\qquad
 b_i=\lfloor u_i+\gamma+\log_2(1+1/(3x_i))\rfloor.
$$
In particular the angle hypothesis of §1 holds. Choose a small
fixed $\beta>0$ later, with $\beta<\delta/2$, and put
$m=\lfloor\beta\log_3 X\rfloor$, $Q=3^m$. Discard the first
m indices and indices with $u_i$ within $X^{-\delta/2}$ of any
of the $m+1$ circular cuts $\{j\gamma\}$ for $0\le j\le m$.
This costs a power saving by the angular discrepancy, allowing
the logarithmic factor.

If i remains and is counted in (1), with $\sigma<\delta/2$,
the angle of Z differs from $u_i$ by $O_d(X^{-\delta})$.
Through the last m steps on either path, the angles differ
from the same backward mechanical rotation by
$O_d(X^{-\delta}+m/X)$. Thus both lists of windings agree with
its mechanical calendar. The list has $O(m+1)$ possibilities.

The signed differences of the forces are letters in
$\{-1,0,1\}$. For each winding one pair its date with the next
date when present. These pairs are disjoint. In either path the
two forces after subtracting one are $00,01,11$, since the
native positive valuation forbids $2,1$ at a winding one.
Hence there are at most seven signed differences per pair.
There are $(2-\gamma)m+O(1)$ pairs. Unpaired dates have at
most three possibilities. Forward iteration modulo Q therefore
places $Z-Y_i$ in a common set of at most
$$
            O((m+1) Q^{1-\kappa})\quad\text{residues},\qquad
                     \kappa=(2-\gamma)\log_3(9/7)>0 .             \tag{6}
$$
The starting difference vanishes after multiplication by $3^m$,
and the powers of two are invertible.

On the other hand the phases $y_i P(i/N,u_i)/Q$ have interval
discrepancy $O(1/Q+X^{-\tau}\log Q)$ by Erdős–Turán through Q
and (2) applied to $(l/Q)P$, $1\le l\le Q$. Here $\tau$ can
be fixed using lower exponent $\delta/2$ before choosing $\beta$.
Take $\beta<\tau/2$. Each residue in (6) requires a circular arc
of radius $X^\sigma/Q$ about the residue divided by Q. The
resulting count divided by N is
$O((m+1) X^\sigma Q^{-\kappa})$, including a harmless discrepancy
term of this size. Choosing $\sigma$ small enough that
$3\sigma<\beta\kappa$ and decreasing it further for the discarded
indices proves (1).

## 3. Unweighted differences in the rank chart

Use the assumptions, notation and arithmetic inputs of
[Ordered pairs §1](../curves/PAIRS.md). The minimum is s,
the period is p, $X=2s$, $e_0=A-p$ is the rank advance and
$$
    Y_r=2^{r/p}(X+E_r),\qquad E_{r+p}=E_r,\qquad
                |E_r|\ll p,\qquad p^2\ll X\le p^B .
$$
Here subscripts r on Y indicate **rank**. For fixed
$0<\epsilon<1$ and d there exists $\sigma'>0$ such that,
for every $1\le j\le p^{1-\epsilon}$, any starting rank
$r_*$, $N\ge p^\epsilon$, $r_i=(r_*+i e_0)\bmod p$, and
every real polynomial P of degree at most d,
$$
 \boxed{\displaystyle
 \#\{0\le i<N:\ |E_{r_i+j}-E_{r_i}-P(i/N,r_i/p)|\le p^{\sigma'}\}
                      \ll_{\epsilon,d} Np^{-\sigma'}.}            \tag{7}
$$
This allows more than a period of observation. In particular
when P depends only on rank and $N=p$, it is an estimate on the
whole rank grid. The weight on the first error in (7) is one
even for a growing rank displacement.

To prove (7), $r_i/p$ itself satisfies the angular hypothesis
of §1 since $A/p=\gamma+O(1/X)$. Discard wraps $r_i+j\ge p$
at cost a power saving. Two elementary reductions permit
unrestricted polynomial coefficients. If $\|P\|>p^{1+v}$
for a small fixed $v>0$ and $\sigma'<v$, then on the tested
set $|P|/\|P\|\ll p^{-v}$. Estimate (3) with the grid comparison
gives a power saving depending on v. Otherwise put
$\lambda_j=2^{j/p}$ and
$$
              P_*(t,u)=(\lambda_j-1)X+\lambda_j P(t,u).
$$
At a tested index without wrap, set
$u_i=\log_2(Y_{r_i}/X)$, $y_i=2^{u_i}$. We have
$u_i-r_i/p=O(p/X)$. Substitution of the defining identity for
$E_{r_i+j}$ shows
$$
 \big|Y_{r_i+j}-Y_{r_i}-y_i P_*(i/N,u_i)\big|
          \ll_d p^{\sigma'}+p^{2+v}/X\ll_d p^v .                 \tag{8}
$$
The maximum norm of $P_*$ is at most
$O_d(Xp^{-\epsilon}+p^{1+v})$. It is also $\gg_d X/p$
if any such index exists, by (8) and the lower bound $s/p$ on
a single rank gap in Ordered pairs. In particular its norm
lies between $X^\delta$ and $X^{1-\delta}$ for some fixed
$\delta>0$ depending on $\epsilon,B$, uniformly for $0<v<1/4$.
Use (1) with $\eta=\epsilon/B$, then choose v small enough for
(8) and the grid comparison. Finally decrease $\sigma'$ for
all the power savings. This proves (7).

As in [Variation](../curves/VARIATION.md), take
$W_q(r)=\sum_{i<q} X/x(r+i e_0)$, where $x(r)$ is the native
odd state at rank r. For any integer interval $J\subset[0,p]$
of cardinality at least $p^\epsilon$ and any polynomial P of
degree at most d, (7) implies
$$
 \#\{q\in J:\ |W_q(r+j)-W_q(r)-P(q)|\le p^{\sigma'}\}
                   \ll_{\epsilon,d} |J|p^{-\sigma'}              \tag{9}
$$
for every r and $1\le j\le p^{1-\epsilon}$, after decreasing
$\sigma'$ if needed. Indeed, with $\lambda=A/p$ and
$a=2^{\gamma-\lambda}$, the rank recurrence gives
$$
 E_{r+e_0}-E_r=(a-1)(X+E_r)
             +2^{-\lambda}(1+E_r/X) X/x(r).
$$
Summing to q costs only $O(p^2/X)=O(1)$ in terms involving
$E_r$ on the right. Subtract the identity at rank r from that
at rank $r+j$ to cancel the deterministic drift, and reindex
the interval in (7).

**Open.** The loss in (1) need not exceed the number of possible
locations of an unknown partner. The argument supplies no bound
excluding an arbitrary cycle. In (7) and (9), rank displacements
comparable to p can include a fixed number of actual odd steps,
for which the unweighted difference of errors can stay bounded.
