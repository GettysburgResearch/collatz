# Power Fourier decay on typical strict fibres

**PROPOSED written theorem.** The inputs are [Regeneration](REGEN.md)
with its pressure argument, the *finite* curvature estimate
[Curvature (1)](CURVATURE.md), the elementary tail bounds of
[Gaussian §1](GAUSSIAN.md), and [Ternary trace §1][T] for the
continuous family of strict fibre measures. No ordinary starting
integer is being taken Haar-random here.

## 1. Statements

Let $a=\log2$, $b=\log3$, $\nu=a-b/2$, $\beta=22/35$.
For iid fair bits $\epsilon_i$ in outward order let $q_t$ be
their total through step $t$, and $\mathcal S$ the event
$\beta t-q_t>0$ at every $t\ge1$. Write $(B,Z)$ for the real
and ternary values of
$$
                  \sum_{i\ge1}\epsilon_i\,3^{q_{i-1}}2^{-i}.
$$
Under $\mathcal S$ the real support lies in $[0,C_\beta]$ as
in [Gaussian](GAUSSIAN.md). Use the unnormalized disintegration
$$
  \mathbb E[\mathbf1_{\mathcal S}g(B) h(Z)]
        =\int_{\mathbb Z_3} h(y)\,\mu_y(g)\,dm_3(y),
   \qquad \Lambda(y)=\mu_y(1)
$$
with trit Haar probability $m_3$. Take the continuous version
in [Ternary trace][T]. Indeed its marked strict finite rows are
obtained by using independent Haar trit input after a finite word
of fair bits strict through that length. Their integrated laws
converge to the left hand side on continuous tests by the series
and decreasing strict events. The row convergence is uniform
on bounded Lipschitz tests, giving the stated version. In
particular $\Lambda$ is bounded and is bounded below on units.

Fix $C,c>0$ and $g\in C^1,\ \psi\in C^2$ on $[0,C_\beta]$ with
$\psi$ real,
$$
         \|g\|_{C^1},\|\psi\|_{C^2}\le C,\qquad
                     |\psi'|,|\psi''|\ge c .
$$
Put $e(u)=e^{2\pi i u}$. There is $\delta>0$ such that
for $R\ge2$
$$
 \boxed{\displaystyle
   \int_{\mathbb Z_3}\sup_{R\le|\tau|\le2R}
          |\mu_y(g e(\tau\psi))|\,dm_3(y)\ll_{C,c} R^{-\delta}.}   \tag{1}
$$
In particular, for each fixed pair $g,\psi$, for $m_3$-almost
every $y$,
$$
                   |\mu_y(g e(\tau\psi))|
                            \ll_{y,g,\psi}(1+|\tau|)^{-\delta/2}.
                                                                    \tag{2}
$$
This follows by summing Markov's inequality over dyadic $R$.
For $g=1$ this gives positive Fourier dimension of the image
on almost every unit fibre. The derivative bound is only used
for the uniformity over all frequencies in (1).

There is also a bound applying to **every cylinder**. Put
$$
     \mu_{y,j}(g)=3^j\mathbb E[
                \mathbf1_{\mathcal S}\mathbf1_{Z\equiv y\bmod3^j}
                         g(B)],
       \qquad m=\left\lfloor(1+1/2000)\frac{\log R}{\nu}\right\rfloor .
$$
After decreasing $\delta$ if needed we have
$$
 \boxed{\displaystyle
     \sup_{y,\ j\ge0:\ 3^j\le 2^m}
       \sup_{R\le|\tau|\le2R}
                |\mu_{y,j}(g e(\tau\psi))|\ll_{C,c} R^{-\delta}.} \tag{3}
$$
For (3) one may drop the lower bound for $|\psi'|$.
The allowed depth is greater than the central grade $m/2$
by a positive proportion of $m$.

In contrast, (2) is an almost-everywhere statement. The set of
ordinary positive integers is Haar null, and (3) alone does
not imply (2) at any one of them. A rapid inverse-log bound
at every root is in [Curvature (3)](CURVATURE.md).

## 2. A common trit translation for every legal word in one cell

Use the last minimum on $[m,\infty)$ of the outward scores
as in [Regeneration §2](REGEN.md). A possible first block
$w$ of length $t$ and grade $q$ has multiplier $1/Y=3^q2^{-t}$
and real intercept $B_w/2^t$. Its remaining path is required
to be strict, independently in its own coordinates.
Consequently for $m_3$-almost every $y$ the fibre is the sum
over legal such blocks of
$$
          Y^{-1}\int g(B_w/2^t+u/Y)\,d\mu_{y_w}(u),
           \qquad y_w=(2^t y-B_w)/3^q .                          \tag{4}
$$
Legality means $y_w\in\mathbb Z_3$. This follows by changing
variables from $y_w$ to $y$ on the legal cylinder, with
Jacobian $3^{-q}$ in Haar measure, and using the original
block probability $2^{-t}$. Use continuous tests from a
countable dense set to take a common exceptional null set.

Keep only
$$
        m\le t\le m+10^{-6}\log R,\qquad
                    |q-t/2|\le10^{-6}\log R .
$$
By [Gaussian §1](GAUSSIAN.md) the remaining mass outside
these ranges is $O(R^{-c_0})$ for some $c_0>0$, uniformly
where (4) holds. Indeed longer blocks use the elementary
exponential cost of (2) there, and the grade tail uses its
(3). Sum over at most $t+1$ grades per length and use the
boundedness of $\Lambda$. For large $R$ every retained cell
satisfies
$$
            R^{1+1/3000}\le Y\le R^{1+1/1000}.
$$
In (4) with $g$ replaced by $g e(\tau\psi)$ we may therefore
drop $u/Y$ inside that test at total cost $O_{C}(R^{-1/3000})$
by the total mass bound.

For a retained pair $(t,q)$ take an ordinary representative
$y_0$ of the first $q$ trits of $y$, chosen above $C_\beta+1$.
Then
$$
   \zeta=2^t(y-y_0)/3^q,\qquad
   x_w=(2^t y_0-B_w)/3^q,\qquad
   y_w=x_w+\zeta,\qquad B_w/2^t=y_0-x_w/Y .
$$
Given the first $q$ trits, $\zeta$ is an independent Haar
variable. The integers $x_w$ are distinct by the parity
dictionary. Their set $E$ lies in $[(y_0-C_\beta)Y,y_0Y]$.
It consists of the strict $t,q$ sources of $y_0$ subject to
the extra condition $Q_i(x)\ge\beta i$ at $i\le t-m$
by [Gaussian (2)](GAUSSIAN.md). Write $b_x=y_0-x/Y$ and
$$
 \begin{split}
 H_\tau(\zeta)&=Y^{-1}\sum_{x\in E}
                    \Lambda(x+\zeta)g(b_x)e(\tau\psi(b_x)),\\
 P_\tau(\xi)&=Y^{-1}\sum_{x\in E}
                    g(b_x)e(\tau\psi(b_x)+\xi x).
 \end{split}                                                       \tag{5}
$$
Thus the term of (4) at these clocks after dropping the small
real tail is $H_\tau(\zeta)$. With negative sign for the
Fourier transform in $\zeta$ we have
$\widehat H_\tau(\xi)=\widehat\Lambda(\xi)P_\tau(\xi)$.

## 3. Two estimates on the ordinary trigonometric sum

Uniformly in $\xi\in\mathbb R/\mathbb Z$ and
$R/2\le|\tau|\le 3R$ we have
$$
         |P_\tau(\xi)|+|\partial_\tau P_\tau(\xi)|
                                   \ll_{C,c} R^{-1/1000}.         \tag{6}
$$
In fact the strict cell without the extra condition in §2
is determined by the grade and state at
$l=\lfloor(\log_2 Y)/3\rfloor$, since $\beta l<\beta t-q$.
The extra condition depends only on $x\bmod 2^{t-m}$.
Expand it in additive characters with absolute sum at most
$2^{t-m}$. On each term apply [Curvature (1)](CURVATURE.md)
with $X=Y$ and $\omega(x)=\tau\psi(y_0-x/Y)$. Its second
derivative is comparable to $R/Y^2$, within the required
bounds. The allowed amplitudes include both $g$ and $g\psi$
in the real displacement. The loss $2^{t-m}\le R^{10^{-6}}$
is absorbed by the power $Y^{-1/500}$. This proves (6)
without a lower bound on $|\psi'|$.

With $|\psi'|\ge c$, uniformly in the same $\xi$,
$$
       \int_{-3R}^{3R}
           (|P_\tau(\xi)|^2+|\partial_\tau P_\tau(\xi)|^2)\,d\tau
                       \ll_{C,c}1 .                              \tag{7}
$$
Majorize the integral by a Gaussian of width comparable to
$R$ and expand the square. The absolute kernel at $x,x'$ is
$O(R\exp(-c_1(R(x-x')/Y)^2))$ by separation of the values
of $\psi$. Summing in $x'$ costs $O(Y)$ for each of the
$O(Y)$ values of $x$. This proves (7) after normalization.

## 4. Integrating the supremum

Let $1<p<2$ be as in [Regeneration (1)](REGEN.md),
$r=p/(p-1)>2$. In particular $\widehat\Lambda\in\ell^p$.
For $I_R=\{\tau:R/2\le|\tau|\le 3R\}$ use Hausdorff–Young
in the trit variable and Minkowski's inequality to get
$$
 \begin{split}
 \|H\|_{L^r(I_R\times\mathbb Z_3)}
  &\le \left\|\Big(\sum_\xi|\widehat\Lambda(\xi)
                         P_\tau(\xi)|^p\Big)^{1/p}\right\|_{L^r(I_R)}
   \le \|\widehat\Lambda\|_{\ell^p}
                         \sup_\xi\|P_\tau(\xi)\|_{L^r(I_R)}\\
  &\ll R^{-(1-2/r)/1000}
 \end{split}
$$
by (6)–(7). The derivative satisfies the same bound.
On each unit interval the supremum to power $r$ is controlled
by a constant times the integral of the function and its
derivative to power $r$, by the fundamental theorem of calculus
and Hölder. Hence the $L^r(m_3)$ norm of the supremum of
$|H_\tau(\zeta)|$ on $R\le|\tau|\le2R$ has the same power
bound, by summing over unit intervals inside $I_R$.

This works after fixing the low trits of the target. Average
over those trits and sum the $O((1+\log R)^2)$ retained pairs
$(t,q)$ with the triangle inequality. The errors in §2 are
uniform in the real frequency. This proves (1).

## 5. A deterministic residue

For (3), average (4) conditionally on $y\bmod 3^j$ with the
same errors. If $j\le q$ in one term, first fix the $q$
trits and average out $\zeta$ entirely. The bound follows
from (6) at $\xi=0$. If $j>q$ then the first $j-q$ trits of
$\zeta$ are prescribed. Thus we need only the Fourier
coefficients of $H$ on the group of order $D=3^{j-q}$.
Here $D\le 2^m/3^q\le Y$. By orthogonality,
$$
          \sum_{\xi\in D^{-1}\mathbb Z/\mathbb Z}
                          |P_\tau(\xi)|^2\ll_{C}1
$$
since each $x\in E$ has $O(1+Y/D)$ partners in its class.
By (6) and Hölder the desired conditional mean is at most
$$
 \|\widehat\Lambda\|_{\ell^p}
        \left(\sum_{\xi\in D^{-1}\mathbb Z/\mathbb Z}
                            |P_\tau(\xi)|^r\right)^{1/r}
                   \ll R^{-(1-2/r)/1000}.
$$
Sum the clock pairs to conclude. When $D>Y$ the elementary
square sum costs $O(1+D/Y)$ instead, which explains the
restriction in (3).

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
