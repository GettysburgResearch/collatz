# Subdividing discrepancy times in the exact precision bound

**PROPOSED.** This gives an elementary route to [Universal (1)](UNIVERSAL.md).
It uses the local polynomial lift and isolated-discrepancy calculation
there, then the determinant argument of [Unshifted §§5–6](UNSHIFTED.md).
The number of discrepancies need never be proved to tend to infinity.
The grid below inserts extra dates even when only two discrepancies
are present. We also record a saving for growing ranks.

## 1. Statement

Consider positive ordinary shortcut orbits
$$
 x_0=X\to\infty,\qquad
 2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod 2.
$$
Suppose $x_t\ge X$ through $N=3n-3$ and
$$
 N/\log_2 X\longrightarrow c>2\log2/\log(4/3),\qquad c<\infty .
$$
At each prime of a finite set allow one depth $a_p\ge1$ and an
independent **exact** slice-rank-$\le r$ fit to the entire side-$n$
cube $x_{i+j+k}$, with indices starting at zero. Use any model in
[Budget §1](../../BUDGET.md), including rational congruence fits,
slices over the residue ring, and at depth one arbitrary fields of
characteristic $p$. Write
$$
 W=\sum_p a_p\log p,\qquad
 \omega_r=\min_{1\le h\le r,\ 0\le a\le h}
       |(a/h)\log3-\log2|>0
$$
where $a,h$ are integers and logs are natural unless marked.
For $1\le r\le N^{1/4}$ we obtain
$$
 W\ll_c r^4+r\sqrt{N/\omega_r}.                                 \tag{1}
$$
More precisely, on sequences in this range with $r^2=o(N\omega_r)$,
$$
 W\ll_c r^4+\sqrt{N/\omega_r}.                                   \tag{2}
$$
At fixed rank both give $O_{c,r}(\sqrt N)$. The proof uses no
assumption on which primes divide particular states.

## 2. Two distant discrepancies suffice

If $W\le C_0 r^4$ for the absolute threshold of
[Universal §2](UNIVERSAL.md), both estimates hold. Otherwise use
that section **up to the definition and separation of the core
discrepancies**. We recall exactly what is used. Put
$m_0=1000(r+1)^2$, $a_0=2m_0$. A periodic branch word $v$ has a
rational periodic reference $b$ satisfying
$$
  2b_{t+1}=3^{v_t}b_t+v_t,\qquad
  h(b_t)\le r\log6,\qquad b_t\in\mathbb Z_{(2)} ,
$$
where $h$ is log height in lowest terms. On the core
$[a_0,N-a_0)$ each discrepancy $u_t\ne v_t$ is isolated, including
the nearby buffer needed for the filtered Hankel test. This follows
from the common complex seed on each $m_0$-window, the periodic
projection of its recurrence and the overlap comparison in that
section. No global estimate on discrepancy count has entered.

For a matching run of $l$ departures starting at $i$ in the core,
$$
 2^l(x_{i+l}-b_{i+l})=3^q(x_i-b_i)
$$
where $q$ counts its ones. The numerator of $x_i-b_i$ is nonzero
because $x_i\ge X>6^r$ eventually. It is divisible by $2^l$ and
has magnitude at most $6^r(2^iX+1)$. Therefore
$$
                l\le \log_2 X+i+O(r).
$$
This excludes agreement on the whole core. For its first and last
discrepancies $s,t$ use the runs starting at $a_0$ and $t+1$.
The same bound, valid also at length zero, gives
$$
 s\le \log_2 X+O(r^2),\qquad
 t\ge (N-\log_2 X)/2-O(r^2).
$$
Thus $t-s\gg_c N$ since $c>3$. Write $\mathcal D$ for all core
discrepancies.

Apply [Universal §3](UNIVERSAL.md). Its proof needs the two distant
dates just found. In brief, the local lift at a discrepancy has
a nonzero homogeneous component. The common annihilator of degree
$d\le2r$ gives the filtered Hankel square there. Its antidiagonal
and Smith orders force $a_2\le (r+1)(d-1)$ and every selected odd
power to divide $2x_i+1$ for each $i\in\mathcal D$. In particular
$W=O_c(N)$. Start $Z_s=-1/2$ on the branches $v$, and write $w=Z-b$.
Forward propagation gives $2Z_i+1\equiv0$ at all these odd powers
for $i\in\mathcal D$. The homogeneous sequence has shift dimension
at most $r$. Consequently, for template density $\rho$, and signed
template count $Q_i$ from $s$ to $i$,
$$
 w_i=w_s3^{Q_i}2^{-(i-s)},\qquad
 |Q_i-\rho(i-s)|\le r,\qquad \operatorname{den}(\rho)\le r.        \tag{3}
$$
Here the discrepancy bound follows from [Shifted (6)](SHIFTED.md)
and the denominator bound from [Unshifted §2](UNSHIFTED.md).
The zero-density template is impossible by the isolation and floor
as in Universal §3. Since $Q_t\gg_c N/r$ and $2b_t+1$ is nonzero
of height $O(r)$, the same argument gives $a_3=O_c(r)$, taking an
absent exponent as zero. These uses of the earlier notes are purely
algebraic.

It suffices to prove (2). Indeed a sequence violating (1) by a
factor tending to infinity would have $r^2=o(N\omega_r)$, by
$W=O_c(N)$, and would also violate (2). Henceforth suppose
$$
 r^2=o(N\omega_r),\qquad
 W/(r^4+\sqrt{N/\omega_r})\longrightarrow\infty .                 \tag{4}
$$

## 3. A common spacing

For each $i\in\mathcal D$ let
$$
 \lambda_i=-1/2-b_i,\qquad D_i=w_i/\lambda_i .
$$
These rationals are nonzero, $D_s=1$, and $v_2(D_i)=s-i$.
All $D_i$ are 1 modulo a common integer $M$ with
$\log M\ge W-O_c(r^2)$. Indeed keep the part prime to six and
reduce each depth by $\max(0,v_p(w_s))$, stopping at zero.
Where any depth survives, $w_i-\lambda_i=Z_i+1/2$ vanishes to
the original depth and $v_p(\lambda_i)=v_p(w_i)=v_p(w_s)$.
The extra loss is at most $h(w_s)=O(r)$.

For $i,j\in\mathcal D$ put $B_0=\lceil\sqrt{N/r}\rceil$.
Sort the $(B_0+1)^2$ values
$a(i-s)+b(j-s)$ with $0\le a,b\le B_0$. Two consecutive values
differ by $O(N/B_0)$, so their coefficient difference $(A,B)$
is nonzero, bounded by $B_0$ in each coordinate, and
$$
                 |A(i-s)+B(j-s)|\ll N/B_0 .
$$
By (3), $|AQ_i+BQ_j|\ll N/B_0+rB_0$. Since $h(\lambda_i)$,
$h(\lambda_j)$ and $h(w_s)$ are $O(r)$, this gives
$$
       h(D_i^A D_j^B)\ll N/B_0+rB_0\ll\sqrt{Nr}.
$$
Taking the nearest numerator at denominator $r$ gives
$\omega_r\le(\log3)/(2r)$. Thus the last height is $o(\log M)$
by (4). The product is 1 modulo $M$, so it is exactly 1.

Let $g=\gcd_{i\in\mathcal D}(i-s)>0$, $k_i=(i-s)/g$.
For each prime, the valuation vectors of every pair $D_i,D_j$
with $i,j>s$ are proportional in the ratio $k_i:k_j$ by their
dependence and their orders at two. Hence $D_i^{k_j}=D_j^{k_i}$
up to sign. Both sides reduce to 1 modulo $M>2$, eliminating the
sign. This also holds for $i=s$ or $j=s$. Choose integers $a_i$
with $\sum_i a_i k_i=1$ and let $\xi=\prod_i D_i^{a_i}$. Then
$D_i=\xi^{k_i}$, $\xi\equiv1\bmod M$ and $v_2(\xi)=-g$.
Since $k_t\gg_c N/g$ and $h(D_t)=O(N)$, $h(\xi)=O_c(g)$.
The nonzero numerator of $\xi-1$ therefore gives
$$
                g\gg_c\log M\gg W,\qquad
                N/g=o(\sqrt{N\omega_r}).                        \tag{5}
$$
Only the spacing of $\mathcal D$ will be used from now on.

## 4. Extra slots with short initial corrections

Choose integers $u\to\infty$ so slowly that
$uN/g=o(\sqrt{N\omega_r})$, possible by (5). Set
$$
 G=\lfloor g/u\rfloor,\qquad H_0=\lceil uN/g\rceil .
$$
Then $G\sim g/u$, $G=o(N)$ and $G\to\infty$.
Let $t_0,\ldots,t_m$ be all dates in $[a_0,N-a_0]$ congruent to
$s$ modulo $G$, in increasing order. Thus
$$
   t_j=t_0+jG,\quad m\sim uN/g\to\infty,\quad
   mG\sim N,\quad H_0=O(m)=o(G),\quad m^2+r^2=o(N\omega_r).        \tag{6}
$$
Every discrepancy has the form
$$
   s+kg=s+kuG+k(g-uG),\qquad 0\le k(g-uG)<H_0
$$
since $k\le N/g$. Hence in each complete slot $[t_j,t_{j+1})$
all discrepancies lie in its first $H_0$ departures. The total
number in the core is at most $1+N/g=O(m)$.

Write $y_i=x_i-b_i$, and let $q(i,j)$ be the **actual** odd count
from date $i$ to date $j$. Put
$$
 a=\lfloor\rho G\rfloor,\quad A=3^a,\quad B=2^G,\quad
 c_j=3^{aj-q(t_0,t_j)},\qquad z_j=c_j y_{t_j}/A .
$$
By (3) and the total number of discrepancies, the exponent in
$c_j$ is $O(r+m)$ uniformly. Write $q_j=q(t_j,t_j+H_0)$. The
initial part of each slot gives
$$
    2^{H_0}y_{t_j+H_0}=3^{q_j}y_{t_j}+C_j .
$$
All $b_i$ for $i\ge t_0$ have denominators dividing the same odd
denominator of $b_{t_0}$, since the affine steps introduce only
factors of two and $b_i$ stays 2-integral. Also
$$
       2y_{i+1}=3^{u_i}y_i+(u_i-v_i)(2b_i+1).
$$
Consequently the $C_j$ have this same common denominator available
and log heights $O(H_0+r)$. On the remainder of the slot $y$ evolves
homogeneously. Substituting the definitions gives exactly
$$
        Bz_{j+1}=A z_j+\gamma_{j+1},\qquad
        \gamma_{j+1}=c_j3^{-q_j}C_j .                            \tag{7}
$$
The $\gamma_j$ have log heights and a common denominator of log
size $O(r+m)$, by clearing one power of three in addition to the
common denominator for $b$. All $z_j$ are 2-integral, with a common
denominator of log size $O(G+r+m)=o(N)$.

Put $\beta=\rho\log3-\log2$. The actual word differs from $v$
on $O(r^2+m)$ dates including the margins, and the floor bounds
the total log correction by $N/(3X)$. Hence by (3),
$$
    \log x_i=\log X+\beta i+O(r^2+m)\qquad(0\le i\le N).
$$
Since $|\beta|\ge\omega_r$, the floor at $N$ and (6) force
$\beta>0$. Also $\beta\le\log(3/2)$. The $y_i$ are positive and
$\log y_i=\log x_i+o(1)$ uniformly. Using $t_0=O(r^2+G)$,
$$
 \begin{aligned}
  \log z_j&\le\log X+\beta Gj+o(N),\\
  \log(z_j/z_i)&=\beta G(j-i)+o(N\omega_r) .
 \end{aligned}                                                    \tag{8}
$$
The common divisor $A$ cancels in the ratio.

## 5. The two determinant alternatives

For completeness we apply [Unshifted §§5–6](UNSHIFTED.md) to (7).
Take fixed $0<\alpha<\theta<1/2$ with
$$
      \alpha\log2>(\log2)/c+\tfrac12\log(3/2),
$$
possible by the assumption on $c$. Write
$l=\lfloor\alpha m\rfloor$, $J=\lfloor\theta m\rfloor$ and
$K=\lfloor m/2\rfloor$. Consider the matrix
$(\gamma_{i+j})_{1\le i\le l,\ 0\le j\le J}$.
Any nonzero square minor of the correction array, also allowing
column $K$, has absolute log magnitude $O(m(r+m))=o(N\omega_r)$.
This follows by clearing its common denominator in each row and
expanding the determinant.

If the rows are independent, select $l$ independent columns and
adjoin column $K$. Add the row $z_j$ on top. Its determinant $D$
is nonzero because the cofactor at $K$ is nonzero and $z_K$
dominates every selected $z_j$ by a factor $\exp(\Omega_c(N\omega_r))$
by (8), overwhelming all cofactor bounds and the number of terms.
By (7) the row operation on the corresponding Hankel array
$(z_{i+j})_{0\le i\le l}$ giving this determinant is lower bidiagonal
with diagonal $1,B,\ldots,B$. Thus $v_2(D)\ge Gl$. A denominator
has log size $o(N)$ by the common denominators in §4, so
$$
  Gl\log2-o(N)\le\log |D|\le\log X+\tfrac12\beta N+o(N),
$$
contradicting the choice of $\alpha$.

Otherwise take the first dependent row, of index $d+1\le l$.
Cleared minors on independent columns give integers $p_0,\ldots,p_d$
of log magnitudes at most $O(m(r+m))$ when nonzero, with $p_d\ne0$
and
$$
       \sum_{i=0}^d p_i\gamma_{j+1+i}=0\qquad(0\le j\le J).
$$
If the first row vanishes use $d=0,p_0=1$. For
$v'_j=\sum_{i=0}^d p_i z_{j+i}$, (7) gives $B v'_{j+1}=A v'_j$
for $0\le j\le J$. Hence $v'_0$ has 2-order at least $G(J+1)$.
Its denominator has log size $o(N)$ and its absolute value is at
most $\exp(\log X+\tfrac12\beta N+o(N))$. The preceding contradiction
applies again since $\theta>\alpha$, so $v'_j=0$ through $J+1$.
This is already impossible for $d=0$.

For $d>0$ the vectors $F_j=(\gamma_{j+1},\ldots,\gamma_{j+d})^t$
and $(z_j,\ldots,z_{j+d-1})^t$ now obey the same forward companion
update $T$ through these shifts. The $F_0,\ldots,F_J$ span by
independence of the first $d$ rows. Cayley–Hamilton implies that
the first $d$ vectors form a basis. Put $h=J-d+1$. Then
$$
        T^h=[F_h,\ldots,F_{h+d-1}][F_0,\ldots,F_{d-1}]^{-1}.
$$
By the same minor bounds its entries are at most
$\exp(O(m(r+m)))$ in magnitude. Applying this matrix to the
initial $z$ vector gives $z_J\le\exp(o(N\omega_r))\max_{i<d}z_i$.
This contradicts (8) since $J-d\ge(\theta-\alpha)m-O(1)$.
Both alternatives fail, proving (2) and thus (1).

This argument concerns exact fits on the full cube. It gives no
mechanism producing a fit on a trajectory above its launch and
does not exclude such trajectories.

[Finite arithmetic checks](check_subdivide.py) compare the slot
transitions and augmented determinants on constructed short words.
The checks do not establish an asymptotic estimate.
