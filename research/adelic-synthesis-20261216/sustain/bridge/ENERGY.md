# The moving profile in mixed endpoint and clock norms

**PROPOSED, assuming the joint estimate (J) of [Source](SOURCE.md).** A finite nonnegative table recovers the powers of the escaping component masses. The critical exponent of the joint table is three. Taking the largest entry at each endpoint instead puts the critical exponent at two. Above the critical exponent the limit retains the whole equal-depth clock profile. The estimates below identify the possible leading term. Proving it vanishes remains OPEN.

## 1. The finite observations

Use the notation of [Charge](CHARGE.md). At depth $n\ge1$ retain the positive odd representatives $z<2\cdot3^n$, deleting a target if $S^j z=z$ for some $1\le j\le n$. Record
$$
 U_n(z,s)=\frac{Q_{n,z}(s)}z
   =\frac{3^n 2^{-s}}z
     \#\{(a_1,\ldots,a_n)\ge1:V_n=s,\ Y_n\equiv z\bmod3^n\},
       \qquad n\le s\le8n,
$$
and put zero elsewhere. The count requires each $a_i\ge1$. Both the counts and the deletion rule are finite.

For $1<r<\infty$, $1\le b\le\infty$, use
$$
 \|U\|_{r,b}^r=\sum_z\|U(z,\cdot)\|_b^r,\qquad
 \gamma=\frac r2(1-1/b),\qquad
 G_n=\sum_{a=1}^n\|\pi_a\|_b^r.
$$
Here $\pi_a$ is the free geometric clock of length $a$, with mean $2a$ and variance $2a$. Let $c_b=(4\pi)^{-(1-1/b)/2}b^{-1/(2b)}$ with $c_\infty=(4\pi)^{-1/2}$. Then
$$
   G_n\sim\begin{cases}
       c_b^r n^{1-\gamma}/(1-\gamma)&\gamma<1,\\
       c_b^r\log n&\gamma=1 ,
       \end{cases}
 \qquad G_\infty<\infty\quad(\gamma>1).
$$

For each escaping component $E$, fix an odd reference $y_E$ and use
$z_{E,m}=S^m y_E$, $t_{E,m}=T_m(y_E)$ for $m\ge0$. These targets are all distinct. Recall the class clock measures $B_{E,k}$, signed measures $D_{E,k}$ and masses $p_E\ge0$ of Charge. Define a comparison array $P_n$ by
$$
 P_n(z_{E,m},\cdot)=
 \begin{cases}
 p_E\,\delta_{t_{E,m}}*\pi_{n-m}&\gamma\le1,\ 0\le m<n,\\
 \delta_{t_{E,m}}*B_{E,m-n}&\gamma>1,\ m\ge0 ,
 \end{cases}
$$
and set all remaining rows to zero. The assertions are
$$
 \boxed{\quad
       \|U_n-P_n\|_{r,b}=o(G_n^{1/r}),
 \qquad
 \begin{cases}
 \displaystyle\lim_n G_n^{-1}\|U_n\|_{r,b}^r=\sum_E p_E^r
                      &\gamma\le1,\\[4pt]
 \displaystyle\lim_n\|U_n\|_{r,b}^r
             =\sum_{E,k}\|B_{E,k}\|_b^r<\infty &\gamma>1 .
 \end{cases}
 \quad}                                                         \tag{1}
$$
The second line for $\gamma>1$ detects escape without a positivity theorem for $p_E$, since any escaping launch contributes a positive entry to $B$. For $\gamma\le1$ the same implication uses strict positivity of $p_E$ on escapes, an additional input as in [Front](FRONT.md).

In particular, the three quadratic observations give
$$
 \lim_n\frac{\sum_z(\sum_s U_n(z,s))^2}{n}
 =\lim_n\frac{\sqrt{2\pi}\sum_{z,s}U_n(z,s)^2}{\sqrt n}
 =\lim_n\frac{4\pi\sum_z\max_s U_n(z,s)^2}{\log n}
 =\sum_E p_E^2 .                                                        \tag{2}
$$
The middle sum also measures a real frequency average. With $h_n(z;1+it)$ as in [Frequency](FREQUENCY.md),
$$
 \sum_{z,s}U_n(z,s)^2=
 \frac{\log2}{2\pi}\int_0^{2\pi/\log2}
       \sum_{z\ {\rm retained}}\frac{|h_n(z;1+it)|^2}{z^2}\,dt
       +O(e^{-c n}).
$$
This follows by clock orthogonality and the large-clock estimate below.

## 2. Combining the estimates in both directions

Temporarily allow all odd $z>0$ and all integer clocks, keeping the same deletion rule. Let $d_n(z)$ be zero on the deleted targets and one elsewhere. At every launch
$$
          d_n(z)\sum_{0\le i<n:S^i x=z}W_i(x)\le1,              \tag{3}
$$
since a repeated visit forces deletion. By [Trace (4)](TRACE.md) the extended table equals
$$
 \widetilde U_n(z,\cdot)
    =\frac{d_n(z)}z\,\pi_n+
          \sum_{i<n} d_n(z)D_{i,z}*\pi_{n-i-1}.                 \tag{4}
$$
The initial term has norm $O_r(\|\pi_n\|_b)=o(G_n^{1/r})$. Here and below this holds even for $b=1$, since then $G_n=n$.

Truncate the signed launch expansion of each $D_{i,z}$ in [Charge (1)](CHARGE.md) at $x\le Y$. Fix a large $L$ and put
$$
 a_{i,z}=d_n(z)\mathbf1_{i<n,\ z\le e^{Li}}
                  \|D_{i,z}|_{x>Y}\|_1 .
$$
Then, uniformly in $n$,
$$
       \sup_z\sum_i a_{i,z}+\sup_i\sum_z a_{i,z}
                             \le\epsilon_Y,\qquad
                     \lim_{Y\to\infty}\epsilon_Y=0 .             \tag{5}
$$
For the first sum apply the proof of Trace (2) with (3) in place of its infinite-horizon bound. For dates after the initial block the remaining horizon is shorter than $n$, so (3) still applies. For the second sum use Charge (2) with $Z_i=e^{Li}$. To obtain uniformity in $i$, fix a lower cutoff $Y_0$ and apply the interval proof there for $Y\ge Y_0$. The part through $e^{Ci}$ is bounded by the same summable interval estimates starting at $Y$ and hence by $O_A((1+\log Y_0)^{-A})$. The part beyond $e^{Ci}$ is $O(e^{-c i})$ independently of $Y$. After taking $i$ sufficiently large, the remaining finitely many dates are handled by ordinary absolute convergence at each of their finitely many targets.

By the triangle inequality, convolution and Hölder's inequality, the contribution to the $r$-th power of the norm from this part alone is at most
$$
 \sum_z\Big(\sum_{i<n}a_{i,z}\|\pi_{n-i-1}\|_b\Big)^r
 \le\epsilon_Y^{r-1}\sum_{i<n}\|\pi_{n-i-1}\|_b^r\sum_z a_{i,z}
 \le\epsilon_Y^r(1+G_n).                                       \tag{6}
$$
For $z>e^{Li}$, the restricted signed measure has norm at most $2\cdot3^i/z$ by Charge (1). Its $\ell^r$ norm over these targets is $O_r(3^i e^{-Li(1-1/r)})$. Choose $L$ so this is summable. After convolution the contribution in mixed norm is $O(1)$ for $b=1$ and $o(1)$ for $b>1$ by summable domination, using $\|\pi_{n-i-1}\|_b\to0$ for fixed $i$. Thus (4) is approximated by its finite launch sum with error at most $O(\epsilon_Y)G_n^{1/r}+o(G_n^{1/r})$.

## 3. Matching a finite set of launches

A fixed eventually periodic launch gives only $o(G_n^{1/r})$ to the norm, since $1/H_i(x)$ is summable over $i$ by geometric lap discount, and the same domination argument applies. For an escaping $x\in C_j$ of component $E$, take $m=i+j$. For all sufficiently large $i$ the endpoint is $z_{E,m}$, the clock is $t_{E,m}+v(x)$ and $d_n(z_{E,m})=1$. Replacing $1/H_i(x)$ by $1/H(x)$ then costs $o(G_n^{1/r})$. In fact the endpoints at distinct $i$ differ, so the $r$-th power of the cost is bounded by
$$
       2^r\sum_{i<n}|1/H_i(x)-1/H(x)|^r\|\pi_{n-i-1}\|_b^r
            =o(G_n).
$$
The limit follows by first taking the coefficient small for large $i$ and then using the fixed-date bound for the finitely many remaining terms.

Let $D_{E,j}^{Y}$ be the signed measure in Charge restricted to $x\le Y$, and put
$$
 B_{E,k}^{Y}=\sum_{j>k}D_{E,j}^{Y}*\pi_{j-k-1},
 \qquad p_E^{Y}=\sum_{j,s}D_{E,j}^{Y}(s).
$$
For these signed approximations the matching just proved gives at $z_{E,m}$ the row $\delta_{t_{E,m}}*B_{E,m-n}^{Y}$. Indeed $i<n$ is equivalent to $j>m-n$ and $n-i-1=j-(m-n)-1$. For each fixed launch the exceptional early dates, including the finitely many $m\ge0$ corresponding to $i<0$, cost $o(G_n^{1/r})$ in total.

If $\gamma>1$, the kernel indexed by $(k,s)$ equal to $\pi_{-k-1}(s)$ for $k<0$ and zero otherwise has mixed norm $(1+G_\infty)^{1/r}$. Thus by the triangle inequality and [Charge (4)–(5)](CHARGE.md),
$$
  \Big(\sum_{E,k}\|B_{E,k}^{Y}-B_{E,k}\|_b^r\Big)^{1/r}
     \le (1+G_\infty)^{1/r}
               \sum_{E,j}\|D_{E,j}^{Y}-D_{E,j}\|_1\to0 .
$$
The same estimate with the full signed array shows the required summability of $B$.

Suppose $\gamma\le1$. For fixed $Y$ only finitely many $(E,j)$ occur in the signed array. There are only finitely many nonzero rows with $m\ge n$, at bounded cost depending on $Y$. On the others, putting $a=n-m$,
$$
     \|B_{E,-a}^{Y}-p_E^Y\pi_a\|_b=o_Y(\|\pi_a\|_b)
                                      \qquad(a\to\infty).         \tag{7}
$$
Indeed $\pi_a(s)=2^{-s}\binom{s-1}{a-1}$ for $s\ge a$. Stirling's formula on $|s-2a|\le R\sqrt a$ gives the Gaussian of variance $2a$ with uniform error $o_R(a^{-1/2})$. Outside this interval the total mass is $O(R^{-2})$ by variance, and unimodality bounds the maximum by the larger boundary value. This proves $\|\pi_a\|_b\sim c_b a^{-(1-1/b)/2}$ and
$\|\delta_v*\pi_{a+j-1}-\pi_a\|_b=o_{j,v}(\|\pi_a\|_b)$ for fixed $j,v$. For each fixed $j$ the ratio is bounded independently of $v$ for large $a$, proving (7) by summable domination. Summation over $1\le a\le n$ costs $o_Y(G_n)$ in $r$-th power since $G_n$ diverges. Finally $\sum_E|p_E^Y-p_E|\to0$ by Charge (4). This completes the approximation for the extended table by taking $n$ large and then $Y$ large.

## 4. Returning to the finite table

The discarded clock tail in (4), using the original nonnegative $Q$, has mixed norm bounded by
$$
 \Big(\sum_{z\ {\rm odd}} z^{-r}\Big)^{1/r}3^n\Pr(V_n>8n)
 \le C_r\left(\frac{3}{16(\sqrt2-1)}\right)^n .
$$
For the spatial tail, $Q_{n,z}$ has period $3^n$ as a function of its integer residue. The masses $\rho_n$ sum to $3^n$ over one full residue system and satisfy $\sup_z\rho_n(z)\le2^n$. Indeed the one-step weights $3\,2^{-a}$ on the allowed congruence have sum at most two. Each block of $3^n$ consecutive odd targets thus obeys $\sum_z\rho_n(z)^r\le 2^{(r-1)n}3^n$. On blocks starting after the first one, summation with the factor $z^{-r}$ costs $O_r((2/3)^{(r-1)n})$ in $r$-th power. These tails prove the finite approximation in (1). The norm formulas follow by distinctness of the reference targets and, for $\gamma>1$, convergence of the sum over $k\ge-n$ to the full sum.

The finite criterion still requires a new upper bound. For instance an $o(\sqrt n)$ joint quadratic sum along an unbounded sequence would exclude escape given the positivity input. A merely bounded quadratic sum on typical ternary residues would not give the needed weighted estimate on the positive representatives. Nor does this criterion address additional positive cycles.
