# The primitive prime discrepancy after subtracting the integer term

**PROPOSED written theorem**, with the inputs of
[PROFILE](../section/PROFILE.md) and
[DYADIC_PROFILE](DYADIC_PROFILE.md). In particular we use
(S) of [DENOMINATORS](DENOMINATORS.md) and the
one-extra-trit argument of [MARKED](../section/MARKED.md).
We use natural logs unless a base is indicated. Let q be
fixed and prime to six, $D\ge1$, $L=3^D$. Use the same
rescaled $U(t)=U_D^q(t/q)$ of period $2L$ as in
DYADIC_PROFILE, with the same cyclic grid notation.
Define
$$
 \begin{aligned}
   \mathcal P_D^q(\omega)
     &=-\sum_{\substack{p\ge5\ {\rm prime}\\ a\ge1}}
                   (\log p)(\omega U)\langle p^a\rangle,\\
   A_i(q)&=\frac1q\sum_{x\in X_q}s(x)c_i(x),\\
   F_D(q)&=\frac1q\sum_{j=0}^{D-1}\sum_{x\in X_q}
      s(x)c_{j+1}(x)\mathcal B_{D-j}(\log_2 S^j x).
 \end{aligned}
$$
Here s is the nonnegative source of
[SHALLOW](../section/SHALLOW.md), and
$\mathcal B_h(z)=\sum_{b=1}^h\Pr(n_b-b\log_2 3\le z)$ for
the clock of independent fair bits. Only the first j odd
steps in each summand of F depend on the input. The
remaining test uses the real height of that endpoint.

Use the periodic deletion weight
$$
      \omega_N(t)=1-N^{-2}\left|\sum_{r=0}^{N-1}e(rt)\right|^2
$$
for any power of two $N\ge(D+2)^2$. At every prime power
$p^a$ the summands of $\mathcal P_D^q(\omega_N)$ are obtained
from the arithmetic formula
$$
 \frac1{qp^a}
   \sum_{\substack{m>0\ {\rm odd}\\p^a\nmid m}}
      \omega_N(m/p^a)
       \frac{K^{[D]}(m/(qp^a),m/(qp^a))-G(m/(qp^a))}
                                 {m/(qp^a)+1/3}.                 \tag{1}
$$
This uses increasing real height. Indeed the q-fold
rescaling and the grid enumerate every positive odd
numerator, and $2L/(qp^a)$ acts trivially in the first D
trits. In particular at $q=1,\ a=1$ every argument is
noninteger and has reduced denominator p. We have uniformly
in N
$$
 \boxed{\quad
   \mathcal P_D^q(\omega_N)-(\log N) U(0)
                    =2(\log 2)F_D(q)+O_q(D).\quad}              \tag{2}
$$
The subtraction is significant. For example
$U(0)=\sum_{i=1}^D A_i(q)+O(1)$ and
$A_i(q)\downarrow\Delta(q)/q$ by
[SURVIVAL](../section/SURVIVAL.md). Nevertheless an escape
in $X_q$ forces the left side of (2) **after subtraction**
to be $\gg_q D\log D$ for large D. More precisely, up to
an additive $O_q(D)$ and absolute multiplicative constants,
$F_D(q)$ has the scale of
$$
       \frac1q\sum_{j<D}\sum_{x\in X_q}
                  s(x)c_{j+1}(x)\log^+(S^j x).                  \tag{3}
$$
Here the constants in the escape lower bound may also
depend on a chosen escaping input.

There is a second expression using **no deletion**,
$$
 \boxed{\begin{aligned}
   \mathcal P_D^q(1)
       &=\sum_{d=1}^D\sum_{\substack{p\ge5\ {\rm prime}\\ a\ge1}}
                                      (\log p) C_d(qp^a)\\
       &=2(\log 2)F_D(q)-(\log3)\sum_{i=1}^D i A_i(q)
                                                    +O_q(D).
 \end{aligned}}                                                   \tag{4}
$$
This is a cumulative estimate for the trace of
[PRIME_TRACE](PRIME_TRACE.md) with an error linear in
the final depth. It retains the possible contributions
from long finite survival. Both prime-power series are
absolutely convergent at each finite D and N. We have
no bound on the left of (2) of order D. In particular
the formula does not exclude escape.

## 1. The real multiplier

Write $W=\omega U$ for either weight. Its Fourier series
on the period $2L$ is absolutely summable with weight
$\log(2+|k|)$ at integer numerator k. This follows from
[UNSMOOTHED §3](UNSMOOTHED.md), as the q-fold rescaling
retains the indices divisible by q and divides them by q,
and the multiplication contributes finitely many shifts.
There is no constant coefficient by DYADIC_PROFILE §1.
The asserted absolute convergence follows by
$\sum_{p^a\mid k}\log p=\log|k|$ at every nonzero k.
The same identity gives
$$
 \begin{split}
  \mathcal P_D^q(\omega)
     ={}&I(W)-(\log L-\log\pi)W(0)\\
        &+(\log2)\sum_{k\ge1}W\langle2^k\rangle
                    +(\log3)\sum_{a\ge1}W\langle3^a\rangle,\\
  I(W)={}&\int_0^\infty
                  ((P_v*W)(0)-e^{-v}W(0))\,\frac{dv}v ,
        \qquad P_v(t)=\frac{v}{\pi(v^2+t^2)}.
 \end{split}                                                       \tag{5}
$$
Indeed the integral on each Fourier mode is
$-\log(\pi|k|/L)$, with the corresponding absolute
integral equal to its absolute value.

For either sign one has
$$
            \int_0^1 |U(\pm t)-U(0)|\,\frac{dt}t\ll_q D .       \tag{6}
$$
For detail use the layer formula of
[PLATEAU (4)](../section/PLATEAU.md), with $u=\pm t/q$.
Write $A=A_j$ for the slope in that formula. On an octave
$X\le |x|<2X$, $X=2^m$ large, the normalized layer
difference is $O_{A'}((1+m)^{-A'})$ for each fixed $A'>0$
by PLATEAU (5), where the exponent is independent of
the slope. It is also $O_q(|u|^\alpha)$ for some
$0<\alpha<1$. Indeed for $x>0$, $A x\ge 2|u|$, use the
relative Hölder bound of [LOG_MULTIPLIER §5](LOG_MULTIPLIER.md)
on the cumulative factors in that formula, also with
the single trit test at cost at most three. The factor
$A/(S^j x+u+1/3)$ is $O(\min(1/x,A))$ here. Its
relative variation costs $O(|u|/(Ax))$. Hence the
difference is
$$
          O(\min(1/x,A)(|u|/(Ax))^\alpha)
                      =O(|u|^\alpha/x).
$$
For other positive inputs either active term is
$O(A)\ll |u|/x$ by its denominator. A negative x
contributes only if $A|x|<|u|$, with the same bound
using $|x|$. Interpolate the two octave estimates and
sum m with $A'>2$. On bounded inputs with fixed q the
same proof works by absolute Hölder continuity, since
$|x|\ge1/q$. Summing the D layers proves (6).
The proof applies also with upper endpoint q since
$|u|\le1$ in this case.

From SURVIVAL and $U(0)=-\sum_{d=1}^D C_d(q)$, one has
$|U(0)|\ll D$. By (6), and for $\omega_N$ its quadratic
vanishing at zero, the following signed integral converges:
$$
       I(W)=\frac12\int_{-L}^{L}
           (W(t)-W(0)1_{|t|\le1})\frac{dt}{|t|}+O_q(D).
                                                                    \tag{7}
$$
To see this, use the $O_q(L)$ bound on the integral of
$|W|$ over its period. For $v\ge L$ use zero mean and the
exponential damping $e^{-\pi v|k|/L}$ of all Fourier
modes. For $v\le L$ the integral in v of the Poisson
kernel with measure $dv/v$ is
$\arctan(L/|t|)/(\pi|t|)$. It differs from $1/(2|t|)$
by $O(1/L)$ for $|t|\le L$ and is $O(L/t^2)$ outside,
where summing over periods costs $O_q(1)$. The integral
of the difference between the kernel mass on $[-1,1]$
and $e^{-v}$ against $dv/v$ is bounded absolutely,
giving the asserted error times $|W(0)|$.

For $|t|\le1$ the right side of (7) costs $O_q(D)$
when $\omega=1$, and is $(\log N)U(0)+O_q(D)$ when
$\omega=\omega_N$. Use (6) and
$\int_0^1\omega_N(t)\,dt/t=\log N+O(1)$, by the bounds
$O(N^2t^2)$ below $1/N$ and
$1-\omega_N(t)\ll (Nt)^{-2}$ up to $1/2$ above that.

For $1\le |t|\le L$ both weights give the same answer
to $O_q(D)$:
$$
           \frac1q\sum_{j<D}\sum_{x\in X_q}
                     s(x)c_{j+1}(x)\log^+ S^j x .                \tag{8}
$$
In fact $1\le |t|\le q$ costs $O_q(D)$ by the extension
of (6). On the remainder apply PROFILE (1) at $u=|t|/q$.
For $\omega_N$ the deletion over $1\le t\le L$ costs
$O(1)$ per step function, by the period mean $1/N$
of $1-\omega_N$ and $(1+\log L)/N=O(1)$. Integrating
each step from $t=q$ to L gives $\log^+ S^j x$ up to
$O_q(1+\log^+ x)$ since
$S^j x+1\le(3/2)^j(x+1)$. The moments of
DYADIC_PROFILE (3) suffice for all these errors.
This proves (8).

## 2. Eliminating the partial-gap endpoints

For a real z put $z_+=\max(0,z)$ and define
$$
              P_h(z)=\sum_{b=1}^h\mathbb E(z-R_b)_+ .
$$
Here $P_h$ denotes a renewal sum, distinct from the
Poisson kernel in §1. By DYADIC_PROFILE (11) and the
exponential bound on the negative tail of $R_b$,
uniformly in h we have
$$
 \begin{split}
   &0\le\mathcal B_h(z)\ll1+z_+,\qquad
         0\le P_h(z)\ll(1+z_+)^2,\\
   &|P_h(z+w)-P_h(z)-w\mathcal B_h(z)|
                                     \ll |w|+w^2 .                \tag{9}
 \end{split}
$$
Indeed the mass below $-r$ for $r\ge0$ is $O(e^{-cr})$
by summing $\mathbb E e^{-c R_b}$ for small $c>0$.
The second line integrates the bound on the mass of
an interval of length $|w|$.

Set $z_i=\log_2 S^i x$ and $\gamma=\log_2 3$.
For $h=D-i,\ 1\le i\le D$ we claim
$$
 \begin{split}
   \sum_{a=0}^{g_i-1}\mathcal B_h(z_i+a)
       ={}&P_{h+1}(z_{i-1})-P_h(z_i)-(z_{i-1})_+\\
          &+2\mathcal B_{h+1}(z_{i-1})+O_q(1+g_i).              \tag{10}
 \end{split}
$$
The left side is $P_h(z_i+g_i)-P_h(z_i)+O(g_i)$ by
(9). Put $z=z_{i-1}$, so
$z_i+g_i=z+\gamma+\delta$ with
$\delta=\log_2(1+1/(3S^{i-1}x))$.
This displacement $\delta$ costs $O_q(1)$ inside $P_h$
since $\delta(1+z_+)+\delta^2\ll_q1$.
The increment law of $R_b$ gives exactly
$$
      P_{h+1}(z)=\mathbb E\big[P_h(z+\gamma-G)
                                    +(z+\gamma-G)_+\big]
$$
with $\Pr(G=k)=2^{-k}$ for positive k.
By (9), $\mathbb E G=2$ and $\mathbb E G^2<\infty$,
this equals
$P_h(z+\gamma)-2\mathcal B_h(z)+z_++O(1)$.
One may replace $\mathcal B_h$ by $\mathcal B_{h+1}$
at additional cost at most one inside this factor.
This proves (10).

Multiply (10) by $c_i(x)$ and sum over i. The P terms
telescope up to the boundary $c_1 P_D(z_0)$ and the terms
$$
       (c_{i+1}-c_i)P_{D-i}(z_i),\qquad 1\le i<D.
$$
Each of these differences costs $O(1)$ since
$0\le c_i-c_{i+1}\le1/(3S^i x+1)$, while the boundary
is $O((1+\log^+x)^2)$. The sum of the $g_i$ is bounded
by DYADIC_PROFILE (4). Thus after weighting by $s(x)/q$
all errors cost $O_q(D)$. The negative term in (10),
multiplied by $\log2$, cancels (8) exactly. Applying
DYADIC_PROFILE (1), we obtain
$$
 \begin{split}
     I(W)+(\log2)\sum_{k\ge1} W\langle2^k\rangle
        ={}&2(\log2)F_D(q)
        +1_{\omega=\omega_N}(\log N)U(0)+O_q(D).                \tag{11}
 \end{split}
$$

## 3. The powers of three and the size of the result

With $\omega_N$ we have $W(0)=0$ and
$W\langle3^a\rangle=0$ for all $a\ge1$ as in
[OFF_INTEGER §3](OFF_INTEGER.md). For $a\le D$ the samples
are integers, and for larger a the average includes all
L shifts by multiples of two. Equations (5) and (11)
prove (2).

For the constant weight the grid identity in
[UNSMOOTHED §1](UNSMOOTHED.md) gives the first line of
(4). The trit averaging gives
$U\langle3^a\rangle=U_{D-a}^q(0)$ if $1\le a<D$, and
zero otherwise. Since $U_m^q(0)=\sum_{i=1}^m A_i(q)+O(1)$
uniformly in m, the remaining terms of (5) are
$$
       -(\log L-\log\pi)U(0)
                +(\log3)\sum_{m=1}^{D-1}U_m^q(0)
       =-(\log3)\sum_{i=1}^D iA_i(q)+O_q(D).
$$
This proves (4).

Finally (9), $\mathcal B_h\le h$, and
$\Pr(n_b\le z)\ge1/2$ for $1\le b\le z/4$ show that
$\mathcal B_h(z)$ is comparable to $\min(h,z_+)$ up
to an absolute additive constant. We explain why the
truncation at $D-j$ does not reduce the scale of (3).
Write $w_j=(z_j)_+$. Then $w_{j+1}\le w_j+1$.
For a given j map it to
$j'=j-\lfloor w_j/2\rfloor$. If $j'\ge0$ then
$w_{j'}\ge w_j/2$ and $D-j'\ge w_j/2$ for $j<D$.
Also $c_{j'+1}\ge c_{j+1}$. Each image is used at
most twice, since a difference of at least two in the
original indices increases the image by at least one.
If $j'<0$ then $w_j>2j$ and $w_j\le w_0+j$, so
these indices cost $O((1+w_0)^2)$ in total. The source
moments again apply. This proves the comparison to (3).

If there is an escape in $X_q$, start sufficiently late
on it at a trit unit of positive s-weight, using SHALLOW.
At that start the survival factors have positive limit
by reciprocal packing on a simple orbit. Its D distinct
positive grid heights give a lower bound
$\log(D!)-D\log q$ for the sum of their positive logs.
Thus (3) is at least a positive multiple of $D\log D$
for large D, and (2) has the same lower bound even after
the stated subtraction.
