# One irreducible factor contains a linear fraction of the clock

**Proposed unconditional theorem.** Consider positive odd integers
$2^{a_i}x_{i+1}=3x_i+1$, $T_i=\sum_{j<i}a_j$, through date $n\ge1$.
Write $z_i=2^{T_i}x_i/3^i$ and form the single polynomial
$$
 P_n(Y)=x_0Y^n+\sum_{k=0}^{n-1}2^{T_k}Y^{n-1-k},\qquad
                       P_n(3)=2^{T_n}x_n=3^n z_n.              \tag{1}
$$
Modulo 2 it is $Y^{n-1}(Y+1)$. Let $U$ be its unique primitive
irreducible factor over the integers of positive leading coefficient
with $U(3)$ even. Put $V=P_n/U$, $d=\deg U$. Thus $U$ occurs once,
$V(3)$ is odd, and
$$
     U(3)=2^{T_n} y_n,\qquad y_n\mid x_n,\qquad V(3)=x_n/y_n.
$$
Both evaluations are positive since $P_n$ has no positive real roots.
Equivalently $U$ contains the unique 2-adic unit root of $P_n$. That
root $\beta$ is in $\mathbb Q_2$ and $v_2(3-\beta)=T_n$, by the
simple-root lifting lemma or direct factorization over $\mathbb Z_2$.

For **every** prefix,
$$
       d\ge\frac{T_n\log2-\log z_n}{\log6}
         =\frac{n\log3-\log x_n}{\log6}.                       \tag{2}
$$
For a **fixed** escaping orbit, $z_n$ is bounded by
[Forest §4](FOREST.md), so $d\ge (\log 2/\log 6)n-O_{x_0}(1)$
regardless of speed. A sharper result holds on a regular clock.
If $T_i/i\to s$, so $1\le s\le\log_2 3$, then
$$
 \boxed{\qquad
   \log U(3)=d\log3+o(n),\quad
   \log V(3)=(n-d)\log3+o(n),\quad
   d\ge\left(\frac{s}{\log_2 3}-o(1)\right)n .
 \qquad}                                                       \tag{3}
$$
In particular if $\log x_i=o(i)$ on the full escape, the factor
containing the unit root has degree $n-o(n)$. There is no
irreducibility assertion about the remaining $o(n)$ degrees.
All claims follow from the elementary discriminant and circle
estimates below, without assuming the comparison preprints.

## 1. Explicit finite inequality

Choose any $2\le R\le3$ and put
$$
 E=\log\left(x_0+\sum_{k<n}\frac{2^{T_k}}{R^{k+1}}\right),
 \qquad D=\max_{k<n}\big((k+1)\log R-T_k\log2\big).
$$
For $0<t<1$ define
$$
 L=-\log(1-t),\qquad \delta=\log\frac2{1+t},\qquad
 B=2(d-1)(D+E)+d(d-1)\delta+dL .
$$
Then
$$
       \boxed{\quad |\log U(3)-d\log3|,\quad
       |\log V(3)-(n-d)\log3|\ \le\ E+n\delta+\sqrt{BL}.\quad}  \tag{4}
$$
The same inequality, with its corresponding degree $d$, holds for
any primitive **squarefree** divisor with positive leading coefficient
in the role of $U$. The complementary factor can have repeated roots.

Let $A=\max_{k<n}|T_k\log2-k\log R|$. Then
$E\le A+\log(x_0+n)$ and $D\le A+\log R$.
Whenever $E+D=o(n)$, take $t=n/(n+E+D)$ to make (4) an $o(n)$
error. In detail $n\delta\le E+D$ and
$L=\log(1+n/(E+D))$, so $BL=o(n^2)$. This allows varying launches
with $\log x_0=o(n)$ and clocks uniformly close to a straight line
at scale $n$. On a fixed escape with the indicated limit, take
$R=2^s$ and use (1) to obtain (3).

## 2. The two bounds on the roots

Let $\rho$ run through the complex roots of $P_n$ with multiplicities,
$z=\rho/R$ (without a subscript), and $\ell(z)=\log^+|z|$.
Write
$$
       w(z)=\begin{cases}z,&|z|\le1,\\
                   1/\overline z,&|z|>1.\end{cases}
       \qquad \Lambda=\sum_{P_n}\ell(z).
$$
On $|Z|=1$ the polynomial $x_0 e^\Lambda\prod_{P_n}(1-w(z)Z)$
has the same modulus as $Z^n P_n(R/Z)/R^n$, at most $e^E$.
The maximum modulus principle at 0 and at any $|b|<1$ gives
$$
 \log x_0+\Lambda\le E,\qquad
 \sum_{P_n}\log|1-b w(z)|\le E-\log x_0-\Lambda .             \tag{5}
$$
At $R=3$ we have $E=\log z_n$. Applying
$|3-\rho|\le 6\max(1,|\rho|/3)$ to the roots of $U$ and bounding
its leading coefficient by $x_0$ proves (2).

At two use natural log valuations $\nu(2)=\log2$. The Gauss norm
of $P_n$ at radius $1/R$ gives the exact identity
$$
                    \sum_{P_n}(\log R-\nu(\rho))_+=D.          \tag{6}
$$
Here $\rho$ now ranges over the 2-adic roots. Indeed the maximum
of $|a_j|_2R^{-j}$ over coefficients $a_j$ of $P_n$ equals
$R^{-n}e^D$ by (1), since $x_0$ is odd and $D>0$. Computing the
same norm from linear factors gives (6). Multiplicativity at any
positive real radius follows by using the least maximizing index
in each factor and the ultrametric inequality.

Let $u$ be the leading coefficient of the chosen squarefree divisor
$U$. It divides $x_0$, hence is odd. The discriminant of $U$ is a
nonzero integer. At two,
$$
 \log|\operatorname{disc}U|
     \ge\nu(\operatorname{disc}U)
     \ge d(d-1)\log R-2(d-1)D
$$
by $\nu(\rho-\rho')\ge\min(\nu(\rho),\nu(\rho'))$ and (6).
At infinity the same discriminant, now with complex roots, gives
$$
       \sum_{j\ne k}\log|z_j-z_k|
          \ge-2(d-1)(D+\log u),                               \tag{7}
$$
where the indices refer only to $U$ and ordered pairs are used.

## 3. Circle moments of a factor

Put $w_j=w(z_j)$. One has
$$
 |z_j-z_k|\le e^{\ell(z_j)+\ell(z_k)}
                       |1-w_j\overline{w_k}|.
$$
For one root on each side of the circle this is equality. For two on
the same side it follows, after inversion if necessary, from
$|1-u\bar v|^2-|u-v|^2=(1-|u|^2)(1-|v|^2)$ on the disk.
By (5) and (7),
$$
      \sum_{j\ne k}\log|1-w_j\overline{w_k}|
                              \ge-2(d-1)(D+E).
$$
For $|b|\le1$ we have
$|1-b|\le e^\delta |1-tb|$, by maximizing the ratio on the
circle. Replace $w_j\overline{w_k}$ by $t w_j\overline{w_k}$ and
insert the diagonal terms, each at least $-L$. Expanding the
absolutely convergent log series gives
$$
      \sum_{m\ge1}\frac{t^m}{m}\left|\sum_{j=1}^d w_j^m\right|^2
          =-\sum_{j,k}\log|1-tw_j\overline{w_k}|\le B.         \tag{8}
$$
For $a=R/3\le1$, by Cauchy–Schwarz,
$$
           \left|\sum_U\log|1-ta w_j|\right|\le\sqrt{BL},
$$
because $\sum_{m\ge1}t^m a^{2m}/m\le L$.
The same sum over $V$ has upper bound
$E-\log x_0-\Lambda+\sqrt{BL}$ by (5).

For every root,
$$
        |1-az|\le e^{\ell(z)} |1-a w(z)|
              \le e^{\ell(z)+\delta}|1-ta w(z)|.
$$
When $|z|>1$, the first inequality is equivalent after squaring to
$(1-a^2)(|z|^2-1)\ge0$. Multiplying over $U$ and using (5) proves
the upper bound in (4) for $U$. Multiplying over $V$ and using its
smoothed sum bound above proves the corresponding upper bound for
$V$. The two log deviations sum to $\log z_n\ge0$, so each is also
bounded below by the negative of the displayed error. This proves (4).

## 4. Controls

**Mersenne launches.** For $x_0=2^m-1$ the first $m$ odd departures
have $a_i=1$, with $x_i=2^{m-i}3^i-1$ for $0\le i\le m$.
Here $z_m=2^m-(2/3)^m$. On taking $n=m$, even the exact linear
clock has $E\ge\log x_0\asymp n$ at every radius. In fact all
complex roots have modulus $1+o(1)$ uniformly. In the variable
$W=2/Y$ the equation is
$$
                  W^m+\cdots+W+2(2^m-1)=0.
$$
For large $m$ there is no root of modulus at most $3/2$ by the
triangle inequality. Multiplication by $W-1$ then yields
$W^m=1-2(2^m-1)(1-1/W)$, of modulus bounded above and below by
positive constants times $2^m$. Thus $|W|=2+o(1)$ as asserted.
By contrast, on a fixed escape with $s=1$, (5) at $R=2$ and the
constant term in (1) show that all but $o(n)$ roots are within any
fixed radial tolerance of modulus 2. The launch-height restriction
in the asymptotic argument matters.

**An exact-speed negative control.** For the signed fixed state
$x_i=-1$ with $a_i=1$, $P_n(3)=-2^n$. At $R=2$ the sum of absolute
normalized coefficients is still only $1+n/2$ and $D=\log2$.
But the log deviations of the factors now sum to
$-n\log(3/2)$, so the last lower-bound step fails. Positivity
ensures the needed real lower bound in the ordinary problem.

Neither a large irreducible factor nor the angular estimate (8) is
inconsistent with an ordinary escape. An upper restriction on the
factor carrying the unit root, or a stronger comparison of its
archimedean and finite-place data, would still be needed.
