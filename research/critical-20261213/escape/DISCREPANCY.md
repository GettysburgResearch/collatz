# An extension to late dates with small discrepancy

**Proposed addendum to [REAL_GRID](REAL_GRID.md).** In its Collatz
application with fixed start, suppose $J=o(M)$ and put
$$
  F(t)=|H\cap[b,t)|,\qquad \alpha=J/(M-b),\qquad
  W=\max_{b\le t\le M}|F(t)-\alpha(t-b)|.
$$
Then (1) holds with $W$ replacing $J$ on the left. Both bounds of (2)
hold whenever $J(W+1)\le M^{1-\delta}$, for fixed $0<\delta<1$.
In particular the larger range $J\le M^{1-\delta}$ is allowed
if the discrepancy is bounded. No discrepancy estimate for general
sparse masks is assumed or obtained.

It suffices to exclude concentration in the real sampling lemma
for $W+\log M=o(d)$ and $d=o(M)$. Indeed the two applications of the
lemma then go through with $T=W+E+\log M+1$ in the covering argument
and $T=W+\log M+1$ in the doubling argument. In the latter case
$M/(TJ)\gg M^{\delta/2}$ for nonzero $J$.

Take $Y_t=3^{F(t)}(x_t+1)$ and the same $a,t_i,d_0,e_i,D,K,C,U,z$
as in REAL_GRID. Write $f_i=\lfloor\alpha t_i\rfloor$ and
$L=\lceil W\rceil+2$. Replace the integral matrix by
$$
            V_{ij}=3^{L-f_i-f_j}U_{ij}.
$$
Indeed at $u=a+t_i+t_j$ one has $F(u)\ge f_i+f_j-W$.
The factor $2^D$ divides $Y_u$ as before, so $V$ is integral.

The approximation
$$
  V_{ij}=3^L C
     (3^{-f_i}\beta^{t_i})(3^{-f_j}\beta^{t_j})
       +O(2^{-(1+\lambda)D+o(d)})
$$
is uniform. In the backward telescoping sum at $u$, an error
at $u+v$ must have $v>D$, and its rescaled size is at most
$$
  2^{-D}\beta^{-v}3^{L-f_i-f_j+F(u+v)}
   \le 2^{-D}\beta^{-v}3^{L+W+2+2\alpha d+\alpha v}.
$$
Now $\alpha=o(1)$, so summing the geometric tail proves the estimate.

One has $3^L|C|\le 2^{\lambda a+o(d)}$ by forward telescoping to
$M$ from $b$, using $\beta^{-b}|Y_b|\le x_0+1$ and
$|b_t|\le3^{W+\alpha(t-b)}$. Also $|C|\ge1/2$ from the estimate
at $i=j=0$ since $U_{00}$ is a nonzero integer. Thus the determinant
bounds for $V$ are unchanged, with $Rd\le6\lambda a$ and the signed
minors $P'_j$ bounded by $2^{10\lambda a}$. The exact relation
$$
 V_{ij}=3^{L-f_i-f_j}\beta^{e_i+e_j} z_{i+j}
$$
gives the new integer recurrence coefficients
$$
 P_j=2^R 3^{f_R-f_j}\beta^{e_j}P'_j.
$$
They still have height at most $2^{11\lambda a}$ because
$f_R\le J=o(M)=o(\lambda a)$.

The unscaled $z_i$ have approximation
$z_i=C(\beta^{d_0})^i+O(2^{o(\lambda a)})$ by the first row of
the estimate for $V$ and $f_i\le J$ for $i\le2K$. This larger
absolute error costs $o(\lambda a)$ in the last-row estimate
forcing $P(\beta^{d_0})=0$, which has margin at least $100\lambda a$
in the exponent. The odd denominators of $z_i$ are unchanged.
The upper bound on $3^R|w_0|$ still holds since adding
$2^{o(\lambda a)}$ in place of one inside its parentheses changes
the logarithm by $o(\lambda a)$, and
$11+1+6\lambda<16$. This proves the required contradiction.
