# Three separate coefficient bounds and growing runs with arbitrary decorations

**PROPOSED.** This strengthens [MINORS](MINORS.md) in three
respects. For the ratio $64/81$ the uniform period range is **483**,
with no increasing-differences hypothesis at either prime. The
periodic coefficient may also vanish in any proper subset of the
classes. In the near-neutral regime the sufficient range grows as
$1.93/\delta^2$. The proof gives a linear bound in the starting bit
length for positive integers following the growing-run schedules in
§6. It is independent of any conjectural orbit statistics.

## 1. Statement

Use the notation of [MINORS §1](MINORS.md), but allow $q_j=0$
provided at least one periodic value is nonzero. Thus
$$
 f_j=q_j2^{U_j}3^{-V_j},\quad
 U_j=L(Aj^2/2+Bj)+u_j,\quad V_j=H(Aj^2/2+Cj)+v_j,\quad
 \delta=1-\rho,\quad \rho=\log_{3^H}2^L\in(0,1).
$$
The real and dyadic values of $\sum_{j\ge0} f_j$ are denoted by
$F_\infty$ and $F_2$. The latter is irrational, with both quantitative
estimates of MINORS, under the following criterion. Take a rational
$d>2$ and $0<l<b$, set $v=1/(6(d-1))$, and require
$$
\begin{aligned}
 p_d(x)&=\rho x+\tfrac12-\delta[(x+d)^2/2+d]-v>0
                                                 &&(x=l,b),\\
 \delta(l+1)^2/2&>v,\qquad
 \delta(b-l)(b+l+d)/2>rv.                             \tag{1}
\end{aligned}
$$
For $64/81$ take $(d,l,b)=(5.9,1.32,22.185)$. Using
$0.94639<\rho<0.9464$ gives the last ratio above 483.41 and
positive margins throughout. As $\delta\to0^+$ take
$d\sim c/\delta$ for $c=31/100$, with $\delta l,\delta b$
slightly inside the roots $1-c\pm\sqrt{1-2c}$ as in MINORS.
The limiting bound on $\delta^2r$ as the margins shrink is
$6c(2-c)\sqrt{1-2c}>1.93$.

The proof gives a direct box count. The key is that the costs of
imposing nonuniform divisibility near both ends are compensated by
smaller sizes of the images of the boxes.

## 2. Building the relation

Let $n\to\infty$ with $M=dn$ integral. Write $Q=1/\rho$ and
$$
 g_{a,k}=\left\lfloor A[(M+an)k-k^2/2]\right\rfloor,\qquad
 W_k=2^{L g_{Q,k}}3^{-H g_{1,k}},\qquad
 u=1-\rho/2+v.
$$
In particular $\log_P W_k=-\delta A(Mk-k^2/2)+O(1)$.
We construct a nonzero integer vector $c_0,\ldots,c_M$ with
$$
 \sum_{k=0}^M c_k W_k f_{M+i-k}=0\qquad(0\le i<n).               \tag{2}
$$
Use normalized column coordinate $x=k/n$ and the profiles
$$
 B_2(x)=
 \begin{cases}Q(1-x)-(1-x^2)/2&0\le x\le1,\\0&x\ge1,\end{cases}
 \qquad B_3(x)=\tfrac12\max(x-d+1,0)^2 .
$$
Require, up to rounding down for the valuations,
$$
 \frac{v_2(c_k)}{LAn^2}\ge B_2(x),\quad
 \frac{v_3(c_k)}{HAn^2}\ge B_3(x),\quad
 \frac{\log_P |c_k|}{An^2}\le u+\epsilon_n-\delta B_3(x)        \tag{3}
$$
on nonzero columns, where $\epsilon_n=n^{-1/2}$.

Take independent nonnegative multiples of the prescribed prime
powers, through the real bound. The exponent available after
the two divisibilities is at least v, since the two profiles
are disjoint and $\rho B_2(0)=(1+\delta)B_3(d)=1-\rho/2$.
The log of the number of vectors, to base P divided by $An^3$,
is at least
$$
 d(u+\epsilon_n)-\int_0^d [\rho B_2+(1+\delta)B_3]\,dx-O(1/n)
          =d(u+\epsilon_n)-1/3-\delta/2-O(1/n).                  \tag{4}
$$

For a row $z=i/n$ put $J=(d+z)^2/2$. Measure its 2-valuation
divided by $LAn^2$, negative 3-valuation divided by $HAn^2$,
and log absolute value divided by $An^2$ in base P. The row
output has the following lower, upper and upper bounds respectively,
up to $O(1/n)$.
$$
\begin{array}{ll}
  2 & J+\min_x[(Q-z)x+B_2(x)]=J+Q-1/2-z^2/2,\\
  3 & J+\max_x[(1-z)x-B_3(x)]=J+(1-z)d-(1-z^2)/2,\\
 \infty & u+\epsilon_n-\delta J+\delta\max_x[zx-B_3(x)]
          = u+\epsilon_n-\delta J+\delta[z(d-1)+z^2/2].
\end{array}
$$
The extrema on $[0,d]$ occur at $z,d-z,d-1+z$ respectively.
They follow by completing squares on the end intervals. The
linear terms of $f_j$ contribute $O(1/n)$ uniformly, as does
the cost of summing the columns.

Call the bounds $E_2,E_3,E_\infty$. All row values lie on a
rational lattice of step at least
$P^{An^2(\rho E_2-E_3-O(1/n))}$ by clearing a fixed common
denominator away from 2 and 3. Their log count divided by $An^2$
is at most
$$
 E_\infty+E_3-\rho E_2+O(1/n)
   =u+\epsilon_n+(d-1)(1-\rho z)-\delta/2-z(1-z)+O(1/n).
$$
The main term is positive. Sum on the rows and divide by n.
Subtracting from (4) leaves $(d-1)\epsilon_n-O(1/n)>0$.
Two vectors have identical images. Their difference proves
(2) and (3).

## 3. Shifting to the actual first column

Let $k_0$ be the first nonzero column. The row argument gives the
*stronger* left bound
$$
 \frac{v_2(c_k)}{L}\ge An^2 B_2((k-k_0)/n)-O(n)
 \qquad(k\ge k_0),\qquad k_0\le M-n+O(1).                         \tag{5}
$$
We give details because using (3) at $k_0$ as if it were at zero
would be incorrect.

Put $E_j=v_2(f_j)/L$ on the support and $+\infty$ elsewhere.
Choose an exposed minimum J of $E_j-\lambda j$ at
$J=M-k_0+O(1)\ge M-k_0$ exactly as in MINORS §3. The gaps in the
support are bounded by r, so comparison with a nearest supported
index still confines all minimizers to bounded distance of the
quadratic center. Avoid the countably many ties. Minimize
$v_2(c_k)/L+g_{Q,k}-\lambda k$ over nonzero columns of c through
$k_0+n-C_1$ for a sufficiently large fixed integer $C_1$.
For its minimizer w, the row with index $J+w$ before subtracting k
must have a competitor beyond this cutoff, proving the last
inequality of (5). Indeed w is the unique minimum within the cutoff
by the choice of J.

Relative to $g_{Q,k_0}-\lambda k_0+E_J-\lambda J$, the competitor
cost after subtracting $\lambda(J+w)$ is at least
$$
 A[(Qn-y)x+y^2/2]-O(n)
       \ge An^2(Q-1/2)-O(n)
$$
for $x=k-k_0>n-C_1$, $y=w-k_0\le n-C_1$.
Subtract $A[Qnh-h^2/2]+O(n)$ for each $h=k-k_0$ inside
the cutoff, since the tilted column cost at w is minimal there.
This gives exactly the lower bound in (5) inside, and
nonnegativity suffices in the remaining $O(1)$ indices up to
$h=n$. [Minors.lean](Minors.lean) proves the abstract comparison
including the case $Q>1$.

Drop the $k_0$ zero columns, shift coordinates, and put
$w=k_0/n$, $D'=d-w$, $M'=D'n$. Divide the polynomial by
$W_{k_0}Y^{k_0}$. Then
$$
 V(Y)=\sum_{k=0}^{M'} c_{k+k_0}(W_{k+k_0}/W_{k_0})Y^k.
$$
The weight ratios have exactly the earlier form with $M'$ in
place of M up to bounded rounding errors. The same n rows now
cancel starting at $M'$. By (5),
$$
 \log_P |c_{k_0}|\ge An^2(1-\rho/2)-O(n).
$$
Both valuation bounds of (3) hold to $O(1/n)$ in the new scaled
coordinates, replacing d by $D'$ in $B_3$. The right endpoint
has stayed fixed in the original coordinates.

## 4. A longer grid after the shift

We prove that the three conditions of [MINORS (5)](MINORS.md)
remain incompatible, with the same choices of sufficiently small
$\eta$ and sufficiently large precision constant in terms of the
new strict margins. Take **all** multiples s of r with
$\sigma=s/n\in[l,b+w]$. As in MINORS, let U be the terms of
$VF$ below degree $M'$, with F the original generating series.
Put $y_s=T^{As}$ and $F(1)=P_s+R_s F(y_s)$ as there. The
bounds needed to force
$$
            (\xi-P_s)V(y_s)=R_s U(y_s)                             \tag{6}
$$
as a rational identity now use
$$
 L_2=(\sigma+D'+1)^2/2+Q-1,\qquad
 K_3=(\sigma+D')^2/2+D'-1/2.
$$

Indeed in the tail $R_s(VF-U)(y_s)$ the normalized dyadic
valuation of a term of degree $j\ge M'+n$ is bounded below by
$$
  (\sigma+j/n)^2/2+(D'+Q-j/n)x+B_2(x)-O((n+j)/n^2),
             \qquad x=k/n.
$$
The leading expression increases with $j/n$ at rate at least one.
At the initial degree use $(Q-1)x+B_2(x)\ge Q-1$. This gives
$L_2-O(1/n)$. The term $(\xi-F_2)V(y_s)$ again suffices by the
assumed precision. For the denominator at 3 in $R_sU(y_s)$
use $j<M'$ and $x\le j/n$ to obtain
$$
   (\sigma+j/n)^2/2+(D'+1-j/n)x-B_3(x)
      \le (\sigma+D')^2/2+x-B_3(x)\le K_3 .
$$
The last inequality uses $B_3(x)=\max(x-D'+1,0)^2/2$ and
$D'\ge1-O(1/n)$. More precisely if $D'<1$ the maximum of
$x-B_3(x)$ is still attained at $x=D'$.
For $P_s V(y_s)$ use
$\sigma^2/2+(D'+\sigma)x-x^2/2\le(\sigma+D')^2/2$
and the same $x-B_3(x)$ bound. The rounding and periodic errors
in both estimates cost $O(1/n)$ in these normalized units. At
infinity the quotients of weights are bounded, so after clearing
we compare the exponents
$$
      \rho L_2-K_3-u=p_{D'}(\sigma),
$$
where v remains the **original** $1/(6(d-1))$. At l this is at
least $p_d(l)$, and at $b+w$ it is $p_d(b)+w$. The concavity and
uniform strict margin give (6) by the same integer comparison.

## 5. Root cost after the shift

In the real embedding the normalized tail cost now uses
$$
           L_\infty=(\sigma+D'+1)^2/2-D',
$$
by taking $x=D'$ at the initial tail degree. As in MINORS,
$$
          |V(y_s)|\le P^{An^2(u+\eta-\delta L_\infty+o(1))}.
$$
But this time take the Jensen radius $R=T^{-AM'/2}$. Since
$M'k-k^2/2\ge M'k/2$, on this circle every term is bounded by
$P^{An^2(u+o(1))}$. The constant term estimate of §3 gives
$$
       \sum_{V(\zeta)=0}\log_P^+(R/|\zeta|)\le An^2(v+o(1)).
$$
If every grid point has a root modulus within a fixed factor
$\alpha\in(1,T^{-Ar/2})$, those roots alone cost at least
$$
 \frac{An^2\delta}{2r}(b+w-l)(b+w+l+D')-O(n)
       \ \ge\ \frac{An^2\delta}{2r}(b-l)(b+l+d)-O(n).
$$
Thus some grid point has no such root, giving the real lower bound
$(1-1/\alpha)^{M'}|c_{k_0}|$. Since
$L_\infty\ge(\sigma+1)^2/2$, (1) contradicts the real upper bound.
This proves the asserted incompatibility uniformly.

The two rational approximation estimates follow from the end of
[MINORS §5](MINORS.md). In the unrestricted estimate simply take
j on the support, which has bounded gaps. The exponents themselves
are eventually increasing with gaps tending to infinity, including
at indices whose coefficients vanish. In particular all the
ordinary consequences in MINORS §6 now hold through period 483.

## 6. Varying the growing words themselves

Use the shortcut map $T_c(2x)=x$, $T_c(2x+1)=3x+2$. Consider
the parity tape obtained by taking for $n=0,1,\ldots$ the stages
$$
          V_1^n G_1 \ V_2^n G_2\ \cdots\ V_h^n G_h .               \tag{7}
$$
Each $G_i$ is an arbitrary fixed binary word, possibly empty.
Assume $h\ge1$ and every $V_i$ is nonempty of length $L m_i$ with $H m_i$ ones,
$m_i$ a positive integer. The order of the bits in each word is
free. The total $r=\sum m_i$ is the parameter for (1). For
example one may use 483 runs per stage of length
$6n$ each and grade $4n$ each, with arbitrary fixed intervening
words. A fixed number of additional copies of a run may be
absorbed into its following decoration.

**Claim.** Under (1), if a positive integer x realizes the first
N shortcut steps of (7), then $N\ll1+\log x$, with a constant
depending on the template. The same conclusion with logarithmic
height holds for positive rationals of odd denominator.

For each run let $\xi_i$ be the fixed point of its affine
branch, with cyclic indices. It is negative with odd denominator,
since its slope is $(P/D)^{m_i}>1$ and its offset is positive.
At the run start write $z=X-\xi_i$. Across the run and the
decoration this gives
$$
  z'=\gamma_i(P/D)^{m_i n} z + d_i,\qquad
  d_i=G_i(\xi_i)-\xi_{i+1},
$$
using affine branch evaluation and decoration slope $\gamma_i$.
Write $\Lambda_{n,i}$ for the product of successive multipliers
from the start through this decoration, so that
$\Lambda_{n,i}^{-1}=2^{U_j}3^{-V_j}$ at
$j=rn+M_i-1$, $M_i=\sum_{k\le i}m_k$.
With $g,g_i$ the total decoration length and decoration length
through i in one stage, respectively,
$$
 U_j=L[rn(n-1)/2+M_i n]+gn+g_i .
$$
The analogous formula for $V_j$ uses H and the corresponding
counts of ones. Here
$$
 rn(n-1)/2+M_i n
   =(j+1)^2/(2r)-(j+1)/2+M_i/2-M_i^2/(2r).
$$
Thus these are precisely the quadratic exponents of §1 with
$A=1/r$. Fill unused residue classes with zero coefficients and
choose the periodic corrections so the exponents are integral
there. This is possible by the same displayed formulas with
$M_i$ replaced by the desired residue representative and
arbitrary fixed integral partial decoration counts. Use
$q_j=-d_i$ on the occupied classes.

At any completed stage boundary of total length K, division by
the product of slopes and telescoping give
$$
  v_2\left(x-\xi_1-F_2\right)\ge K-O(1).
$$
Indeed the centered endpoint is integral at 2, the inverse slope
contains $2^K$, and future terms have valuation at least $K-O(1)$.
In the real embedding $x-\xi_1-F_\infty\ge x$ since the affine
tape has nonnegative offsets, all pins are negative, and the
terminal centered state divided by the total slope is at least x.
If some $d_i\ne0$, apply the separated linear estimate. For a
positive rational input use $x\ge P^{-h(x)}$ and comparability
of logarithmic heights up to additive constants under the fixed
translation. If all $d_i=0$, simply bound the valuation of the
nonzero rational $x-\xi_1$ by its height. Finally K at the last
complete stage before N is asymptotic to N, since stage lengths
grow linearly and their sums quadratically. This proves the claim.

This result and the
[earlier two-prime Hankel method](https://github.com/GettysburgResearch/collatz/blob/dd245a712f985909f541590e3f6c179b7ba011e4/research/pointwise-run-defects/TWO_PRIME_HANKEL.md)
have different ranges. The latter handles unequal densities of the
growing words. Here one equal-density group allows a much larger
number of changing runs near neutral drift, and the bound concerns
finite prefixes of actual positive trajectories.

**Open step.** Neither proof shows that an arbitrary escaping tape
contains the prescribed long schedules. The quantitative constants
are for fixed words, so allowing arbitrary decorations that depend
on the tested trajectory would change the assertion.

[Separate.lean](Separate.lean) checks all three row envelopes,
their combined logarithmic cost, the denominator and tail
inequalities, the shift in the product margin and the grid,
and the finite stage algebra. [check_separate.py](check_separate.py)
checks the rational constants, three profile extrema on 189 rows
and 1,350 decorated affine boundaries. The box count,
approximation argument and passage to finite schedules are written.
