# Sublinear precision at the unshifted ordinary states

**PROPOSED theorem.** The resonance in [Shifted §6](SHIFTED.md) can be handled by a second Hankel matrix on the actual discrepancy times and the vacant slots between them. This removes the shift for sufficiently long floor segments. For fixed rank it gives an $O(\sqrt N)$ bound for the total log precision, including prime powers, at **each individual ordinary state**. The only external input is the fixed-dimensional p-adic Subspace Theorem used by [Compression](COMPRESSION.md).

## 1. Statement and regime

Keep the shortcut floor segment, cube and exact fit models from [Shifted §1](SHIFTED.md). Assume
$$
      N=3n-3,\qquad x_0=X\to\infty,\qquad
      x_t\ge X\quad(0\le t\le N),\qquad
      \frac{N}{\log_2 X}\longrightarrow c>
                         \frac{2\log2}{\log(4/3)} .
$$
Define the positive finite minimum
$$
 \omega_r=\min_{1\le h\le r,\ 0\le a\le h}
                  |(a/h)\log3-\log2| .
$$
Pick any one date $j\in[0,N]$. For each selected prime $p>3$ suppose $p^{a_p}\mid x_j$ and that the same entire shortcut cube has an exact slice-rank-$\le r$ fit at that precision. Put $M=\prod_p p^{a_p}$ and $\Lambda=\log M$. Then
$$
             \boxed{\quad
              \Lambda\ll_c r^3+r\sqrt{N/\omega_r}.\quad}          \tag{1}
$$
One may take the deepest successful layer independently at each prime. For fixed $r$, every state at every sufficiently large future minimum segment on an escape therefore has only $O_{c,r}(\sqrt N)$ log weight available to these fits. At an odd state following at least one odd departure the entire state is prime to six, so almost all its log height is excluded. No claim is made that non-descent should produce the forbidden fits.

The result is nontrivial for growing ranks as well. For example $\omega_r\ge 3^{-r}/r$ by the mean value theorem on the logarithms of distinct positive integers. Keeping $\omega_r$ in (1) is convenient as it requires no irrationality measure.

Argue by contradiction along a sequence on which $\Lambda$ divided by the right-hand scale tends to infinity. We have $\Lambda=O_c(N)$ from $x_j\le 2^N X$. In particular
$$
   r^3=o(N),\qquad r^2=o(N\omega_r),
   \qquad r\sqrt N=o(\Lambda).                                  \tag{2}
$$
All bounds below are along this sequence.

## 2. The anchored rational path and the common set of discrepancies

Use [Shifted §§2–3](SHIFTED.md) with synthetic input **zero** at date $j$. We spell out the changes. The window of length $1000(r+1)^2$ still lifts because all cleared $(r+1)$-square minors have log absolute value $O(r^3)=o(\Lambda)$ if nonzero. Obtain the rational recurrence $Z$, a periodic choice of bits $v$, its reference $b$, and $w=Z-b$. Write $s$ for the point in the trimmed window nearest to $j$. In particular $|s-j|\le r$ and
$$
              h(b_t)\le r\log6,\qquad h(w_s)=O(r) .               \tag{3}
$$
Here $h$ denotes logarithmic rational height. The second bound follows by transporting the zero seed at most $r$ affine steps or inverse steps to $s$.

If $w=0$ then $b=0$. To see this, for $s\ge j$ the path from zero terminates at a 2-integral rational, forcing every branch to be even, since an incorrect branch on zero first gives denominator two and subsequent denominators double. For $s<j$ the equation $0=3^q b_s+C$ along the actual branches gives $b_s=0$ as well. Indeed if $q>0$, the intercept $C$ is prime to three by its last one, while the denominator of a periodic reference is prime to three by the full-period fixed-point formula. A periodic reference containing zero is identically zero. In that case use $F=T-1/2$ as the annihilator of all trajectories of the zero word, of degree $1\le r$. Otherwise use the monic recurrence of $Z$ as in Shifted.

The layer argument of [Shifted §3](SHIFTED.md) therefore gives, on the core of departures
$$
            \mathcal I=[40(r+1)^2,\ N-40(r+1)^2),
$$
both $x_t\equiv Z_t\pmod M$ and
$$
              M\mid2Z_t+1\quad\text{at every }t\in\mathcal D,
       \qquad \mathcal D=\{t\in\mathcal I:u_t\ne v_t\}.          \tag{4}
$$
Here $Z_t\in\mathbb Z[1/6]$. The set $\mathcal D$ has size tending to infinity. A bounded number of discrepancies gives boundedly many reference pieces of total endpoint height $O(r^2+1)=o(N)$, forbidden by [Compression §2](COMPRESSION.md). Also $\mathcal D$ has diameter $\gg_c N$ by the argument at the start of [Shifted §4](SHIFTED.md), since covering all discrepancies by one interval of length $o(N)$ leads to the same contradiction. In particular $Z=b=0$ is impossible by (4).

Use a period $P$ of $v$, its number $q$ of ones, $\rho=q/P$, and $\beta=\rho\log3-\log2$. For $T_t=t-s$ let $Q_t$ count the template ones from $s$ to $t$, with a minus sign if time runs backwards. By [Shifted (6)](SHIFTED.md),
$$
               w_t/w_s=3^{Q_t}/2^{T_t},\qquad
               |Q_t-\rho T_t|\le r .                             \tag{5}
$$
Moreover the reduced denominator of $\rho$ is at most $r$. Indeed the rational sequence $2^{T_t} w_t/w_s$ has minimal degree $f\le r$ and its monic polynomial divides $T^P-3^q$. The absolute value of its constant coefficient is $3^{\rho f}$, which is rational, so $\rho f$ is integral. Consequently $|\beta|\ge\omega_r$.

## 3. The discrepancy slots are forced by exact rational powers

Put
$$
 \lambda_t=-1/2-b_t,\qquad D_t=w_t/\lambda_t,\qquad
            \tau=s+1+v_2(w_s).
$$
The numbers $\lambda_t$ are nonzero of 2-order $-1$ since the reference is 2-integral, and $h(\lambda_t)=O(r)$. Thus
$$
                       v_2(D_t)=\tau-t.                          \tag{6}
$$
All $D_t$ with $t\in\mathcal D$ satisfy $D_t\equiv1\pmod {M'}$ at a **single common modulus** of log at least $\Lambda-O(r)$. In fact reduce each exponent $a_p$ of $M$ by $\max(0,v_p(w_s))$, stopping at zero. At every surviving prime, $v_p(w_t)=v_p(w_s)<a_p$ and (4) gives $v_p(\lambda_t)=v_p(w_s)$, proving the assertion by subtraction. The total loss is bounded by $h(w_s)$.

For any two discrepancy dates $t,u$ there are integers $A,B$ not both zero with
$$
       \max(|A|,|B|)\le\lceil\sqrt N\rceil,\qquad
       |AT_t+BT_u|\le 3\sqrt N
$$
by the two-variable pigeonhole argument in [Shifted §5](SHIFTED.md). By (3), (5) and the height bounds on $\lambda$,
$$
                         h(D_t^A D_u^B)=O(r\sqrt N).
$$
This rational is one modulo $M'$, so it is exactly one by (2). Thus all pairs are multiplicatively dependent. The following gives the precise common base, including any signs.

For $n_t=t-\tau$, the rational numbers satisfy $D_t^{n_u}=D_u^{n_t}$. Indeed their prime valuation vectors satisfy this identity additively by the dependence and their 2-orders, taking one date with nonzero $n_u$. If $n_t=0$, the same dependence with such a date implies all valuations of $D_t$ vanish. Any remaining sign ambiguity is removed by reduction modulo $M'>2$. Thus the identity holds for every pair. Let
$$
           g=\gcd_{t\in\mathcal D}|n_t|,\qquad k_t=n_t/g.
$$
Using integers $a_t$ with $\sum a_t k_t=1$, put $\xi=\prod D_t^{a_t}$. The equality $D_t^{k_u}=D_u^{k_t}$ follows from the identity just proved and reduction modulo $M'$ to remove a possible sign. Therefore
$$
              D_t=\xi^{k_t},\qquad \xi\equiv1\pmod{M'},
                   \qquad v_2(\xi)=-g.                           \tag{7}
$$
Every discrepancy is at a slot $t=\tau+gk$. The slots need not all be used.

There is some discrepancy $t_*$ with $|n_{t_*}|\gg_c N$, by the diameter bound. Since $h(D_{t_*})=O(N)$, (7) gives $h(\xi)=O_c(g)$. On the other hand $\xi\ne1$ and $\log M'\ge\Lambda-O(r)$, hence $g\gg_c\Lambda$. The diverging number of discrepancies gives $g=o(N)$. In particular, using $j$ afresh as an index for consecutive slots in the core, write
$$
               t_j'=\tau+g(k_0+j),\qquad 0\le j\le m,
$$
we have
$$
   m\to\infty,\qquad gm=N(1+o(1)),\qquad
   m^2+rm+r^2=o(N\omega_r).                                      \tag{8}
$$
The last bound follows from (2), $g\gg_c\Lambda$ and $\Lambda/(r\sqrt{N/\omega_r})\to\infty$.

## 4. A new affine equation at every slot

Write $\xi=A/B$ in lowest terms with $B>0$. By (7) the numerator is odd and $v_2(B)=g$. Put
$$
             U_j=\xi^{k_0+j}\frac{x_{t_j'}-b_{t_j'}}{w_{t_j'}},
       \qquad \delta_j=u_{t_j'}-v_{t_j'},\qquad
             d_j=\sum_{a<j,\ a\ge0}\delta_a .
$$
The normalized difference $(x_t-b_t)/w_t$ is unchanged on every regular departure. At a discrepancy its next value is its old value times $3^{u_t-v_t}$ plus $(1-3^{u_t-v_t})/D_t$, by the two affine formulas. Inserting (7) at the occupied slots, with no correction at the vacant slots, gives
$$
               U_{j+1}=\xi\big(3^{\delta_j}U_j+1-3^{\delta_j}\big).
$$
Thus the rational sequence
$$
          z_j=3^{-d_j}\frac{U_j-1}{A-B},\qquad
          \gamma_j=3^{-d_j}
$$
satisfies the exact equation
$$
                  Bz_{j+1}=A z_j+\gamma_{j+1}
                                         \qquad (0\le j<m).      \tag{9}
$$
Here the corrections have logarithmic height at most $m\log3$ and only three in their denominators. The large factor $A-B$ is common to all the $z_j$.

We justify the size and denominator estimates used below. For every slot put $c_j=\xi^{k_0+j}/w_{t_j'}$. Then
$$
                            h(c_j)=O_c(r),\qquad v_2(c_j)=1.      \tag{10}
$$
The order at two follows immediately from the definition of $\tau$. For height, at the distant slot $t_*$ in (7) the value of $c$ is $1/\lambda_{t_*}$ of height $O(r)$. At primes other than two and three the valuation of $w_t$ is fixed. Thus the sum of absolute log-prime-weighted valuations of $\xi$ at such primes is $O_c(rg/N)$, by dividing the bound at $t_*$ by $|k_{t_*}|\gg_c N/g$. At three the same calculation with (5) gives $v_3(\xi)=\rho g+O_c(rg/N)$, since $T_{t_*}=gk_{t_*}+O(r)$. Applying these estimates at $|k_0+j|=O(N/g)$ proves (10) by summing the absolute valuations at finite primes. This argument uses no estimate on how close $\rho$ is to $\log_3 2$.

Consequently $U_j=c_j(x_{t_j'}-b_{t_j'})$ is 2-integral of order at least one, and $z_j$ has 2-order zero. A common denominator of all $z_j$ has log at most
$$
                            O_c(g+rm+m).                          \tag{11}
$$
Indeed clear $A-B$ once, the individual denominators of $c_j,b_{t_j'}$ by their product, and all powers of three by $3^m$. By $x_t\ge X$ and (3), (10),
$$
                  \log|z_j|=\log x_{t_j'}-\log|A-B|+O_c(r+m).
                                                                    \tag{12}
$$
The additive term one in $U_j-1$ cannot cancel its exponentially larger main term.

The actual and template words differ only in the two outer margins of total length $O(r^2)$ and at the slots in the core. The ordinary logarithmic correction over $N$ dates is at most $N/(3X)$. Equation (5) therefore gives uniformly
$$
          \log x_t=\log X+\beta t+O_c(r^2+m) .
$$
Since $|\beta|\ge\omega_r$, (8) and the floor at $N$ force $\beta>0$. In particular $\beta\le\log(3/2)$. Equations (8) and (12) give
$$
 \begin{split}
    \log |z_j|&\le\log X+\beta g j+o(N),\\
    \log |z_j/z_i|&=\beta g(j-i)+o(N\omega_r)
                                      \qquad(0\le i,j\le m).
 \end{split}                                                       \tag{13}
$$
For the first bound use $t_0'=O(g+r^2)=o(N)$. In the second, the common denominator $A-B$ cancels.

## 5. An augmented Hankel determinant

Let $H=\log X$. Choose constants $0<\alpha<\theta<1/2$ sufficiently close to $1/2$ that
$$
        \alpha\log2> (\log2)/c+\tfrac12\log(3/2).                \tag{14}
$$
This is possible by the strict assumption on $c$. Put $l=\lfloor\alpha m\rfloor$, $J=\lfloor\theta m\rfloor$ and $K=\lfloor m/2\rfloor$. Form the matrix with columns $j=0,\ldots,J$ and rows $i=1,\ldots,l$ having entries $\gamma_{i+j}$.

**Full row rank is impossible.** If it has rank $l$, choose $l$ independent columns and adjoin column $K$. Put the row $z_j$ above these $l$ rows and call the resulting determinant $D$. It is nonzero. In the expansion along its first row the cofactor at $K$ has magnitude at least $\exp(-O(m^2))$ by clearing $3^m$ on each row. Every cofactor has magnitude at most $\exp(O(m^2))$ by expansion. The last column dominates because $\log |z_K/z_j|\gg_{c,\theta}N\omega_r$ for $j\le J$ by (8), (13).

But $D=B^l$ times the determinant of the Hankel matrix on these columns and rows $z_{i+j}$, $0\le i\le l$. Indeed the row transformation in (9) is bidiagonal, with first diagonal entry one and every other diagonal entry $B$. All $z$ are 2-integral. Hence $v_2(D)\ge gl$. On the other hand only the top row uses the denominator in (11), and the remaining $l$ rows each use at most $3^m$. It follows that
$$
   gl\log 2-o(N)\ \le\ \log |D|\ \le\
                      H+\tfrac12 \beta N+o(N).
$$
This contradicts (8), (14) and $H/N\to(\log2)/c$.

## 6. Dependent correction rows are impossible too

Choose the first row dependent on the preceding ones, of index $d+1\le l$. The first row is nonzero so $1\le d<l$. Taking minors on independent columns gives integers $p_0,\ldots,p_d$, with $p_d\ne0$ and log magnitudes at most $O(m^2)$ for nonzero coefficients, such that
$$
               \sum_{i=0}^d p_i\gamma_{j+1+i}=0
                                  \qquad(0\le j\le J).           \tag{15}
$$
Let $v_j'=\sum_{i=0}^d p_i z_{j+i}$. By (9), $Bv'_{j+1}=A v'_j$ for $0\le j\le J$. Therefore $v'_0$ has 2-order at least $g(J+1)$. Its denominator has log $o(N)$ by (11). If nonzero, then
$$
       g(J+1)\log2-o(N)\le\log |v'_0|
                        \le H+\tfrac12\beta N+o(N),
$$
again impossible by (14). Thus $v'_j=0$ for $0\le j\le J+1$.

Both the $\gamma$ and the $z$ states now obey the same companion matrix $T$ of (15), dividing by $p_d$ in the rationals. It need not be invertible. Put $G_j=(\gamma_{j+1},\ldots,\gamma_{j+d})^t$. The first $d$ rows of the correction matrix were independent, hence $G_0,\ldots,G_J$ span $\mathbb Q^d$. Since $G_{j+1}=TG_j$, the first $d$ of these are already a basis by Cayley–Hamilton. For $h=J-d+1$,
$$
            T^h=[G_h,\ldots,G_{h+d-1}][G_0,\ldots,G_{d-1}]^{-1}.
$$
Every entry of this matrix has magnitude at most $\exp(O(m^2))$ by the same cofactor bounds, independently of any companion coefficients. Applying it to the initial $z$ state gives
$$
                   |z_J|\le e^{O(m^2)}\max_{0\le i<d}|z_i|.
$$
But $J-d\ge (\theta-\alpha)m-O(1)$, so (13) bounds the log ratio on the left versus every such initial term below by a positive constant times $N\omega_r$. This contradicts (8). Both rank alternatives are excluded, completing the proposed proof of (1).

## What is missing

The argument gives a necessary lower bound for exact modular rank at actual state factors. The sparse-slot determinant uses the large binary factor shared by every transition of (9). A non-descending trajectory has not been shown to produce such a slot structure, or to admit any cheap fit in the first place.
