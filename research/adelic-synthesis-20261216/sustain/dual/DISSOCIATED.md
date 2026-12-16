# Dissociated frequencies from a stopped binary clock

**PROPOSED, conditional on the joint trit and clock estimate (J)
and the pair bound, as in [Packets](PACKETS.md).**
We obtain an extra quarter power on an individual Fourier
amplitude. The arithmetic input is that the same physical
frequency transported to different odd counts acquires **distinct
orders at three**. This also works in the presence of an arbitrary
slowly changing multiplier, with no independence assumption.

Let $X=B2^R$ be an integer with $R\to\infty$, $B\ge1$. Let
$|f|\le1$ with $f(Tx)=f(x)$ for positive integers $x>B$.
Write $g(x)=f(\lfloor x\rfloor)$ and $e(t)=\exp(2\pi i t)$.
Fix constants $0<a<b<c<1$. For any complex weight w bounded
by one and Lipschitz with constant at most $2^{-cR}$ on $[X,2X]$,
and every real frequency $2^{-bR}\le|\xi|\le 2^{-aR}$, we have
$$
 \boxed{\quad
   \left|\frac1X\int_X^{2X} w(x)g(x)e(\xi x)\,dx\right|
                       \ll_\epsilon R^{-3/4+\epsilon}.
          \quad}                                               \tag{1}
$$
Constants may depend on the fixed exponents. The same holds
for a Hilbert-space-valued f in the unit ball by duality.
The available bits R, and not the total height of the shell,
determine the range of wavelengths.

## 1. Moving one wavelength to small width

Take $W=1/(4|\xi|)$, $u=R^\rho$ for $0<\rho<1/4$ to be chosen.
In (1) one may replace g by its forward W-average at the cost of
a fixed nonzero scalar and an additive error
$O(W/X+W2^{-cR})$. Indeed move this average onto the other
factors. Its multiplier at $\xi$ has modulus
$|\sin(\pi/4)|/(\pi/4)$. Apply [Packets (2)](PACKETS.md)
with target width $2^u$ and the same proof there for this
choice of u. The drift estimate on visits gives total error
$O_P(u^{1-P})$ for any P, hence $O_A(R^{-A})$ for any A.
The ideal shortcut clock stops at the first crossing of
$L=\log_2 W-u$ by $t-\alpha q$, with $\alpha=\log_2 3$
and q the number of odd moves at date t. Thus
$$
 t_q=\lceil L+\alpha q\rceil,\quad G_q=3^q2^{-t_q},\quad
             G_*/2<G_q\le G_*,\qquad G_*=2^{-L}.
$$
The last move must be even and the overshoot is less than one.
Let $p_q$ be the probability of stopping with count q and let
$d=2-\alpha$. We may restrict to
$$
   \mathcal Q=\{q:|q-L/d|\le\sqrt R\log^2 R\},\qquad
         \max_{q\in\mathcal Q}p_q\ll R^{-1/2}.                 \tag{2}
$$
Indeed $p_q\le\Pr(\operatorname{Bin}(t_q,1/2)=q)$.
For $q=O(R)$ use the maximum binomial mass and the exponential
tail at distance $|dq-L|/2+O(1)$ from the center. Above a
sufficiently large multiple of R the exponential tail is
summable in q. The discarded probability is $O_A(R^{-A})$.

After the substitution $y=G_q x$, put $Y=G_*X$,
$I_q=[G_qX,2G_qX]$ and $\theta_q=\xi/G_q$. Here
$Y\ge 2^{(1-b)R+u}$ and $|\theta_q|\asymp2^{-u}$. We need
to bound the weighted sum with weights $p_q$ of
$$
  \frac1{G_qX}\int_{I_q}
      w(y/G_q)e(\theta_q y)\, A_{G_q W}g(y)\,dy ,
$$
where $A_V$ is the forward continuous average over length V.
Move this average onto the weight and character. Its multiplier
is constant in q since $\theta_q G_qW=\xi W$, and the error
is again $O(W/X+W2^{-cR})$. We can now replace g by the **same**
function for all q,
$$
           H=g-A_Kg,\qquad K=2^{2u}.
$$
In fact the removed average has multiplier $O(2^{-u})$,
and moving it costs $O(K/Y+K2^{-cR}/G_*)$ on each term.
All these errors are smaller than every inverse power of R.
By the first pair estimate in [Packets §1](PACKETS.md),
$$
     |H|\le2,\qquad
     \frac1Y\int_{Y/2}^{2Y}|H(y)|\,dy\ll\sqrt{u/R}.             \tag{3}
$$
This uses the displacement bound for each shift separately,
then integrates over the shifts. It is here that sparsity of
the terminal difference enters.

## 2. A continuous Riesz product

For any nonzero list $\epsilon_q\in\{-1,0,1\}$ on $\mathcal Q$,
$$
                       \left|\sum_q\epsilon_q\theta_q\right|
                                               \ge2^{-o(R)} . \tag{4}
$$
To see this, divide by a frequency of smallest count in
$\mathcal Q$. The resulting numbers are powers of two divided
by distinct powers of three, with nonnegative exponents
$O(\sqrt R\log^2 R)$ for both. On clearing the largest **used**
power of three exactly one summand is a unit at three. This
proves nonvanishing, and the common denominator and the size
of the divided-out frequency give (4). This is dissociation
for signs. We do not assume there are no relations with larger
integer coefficients.

Choose $0<\eta<c-b$ sufficiently small, also $\eta<1-b$.
Partition $[Y/2,2Y]$ at the endpoints of all $I_q$, then into
intervals of length $2^{\eta R}$, with one leftover per piece.
Discarding the leftovers costs $O(|\mathcal Q|2^{\eta R}/Y)$.
On each full interval U freeze the weights at its left endpoint.
This costs $O(2^{(\eta-c)R}/G_*)$. Up to absolute scalar factors
it remains to bound
$$
      \frac1Y \sum_U\int_U |H(y)P_U(y)|\,dy,\qquad
       P_U(y)=\sum_{q\in\mathcal Q} b_{U,q} e(\theta_q y),
       \qquad |b_{U,q}|\le2p_q .                              \tag{5}
$$
Zero coefficients handle missing intervals. In particular
$\sum_q|b_{U,q}|^2\le C R^{-1/2}$.

Here are the moment details for this real interval version.
For a fixed sufficiently small constant $c_0>0$ set
$z=c_0R^{1/4}$. Each $v_q=z\operatorname{Re}(b_{U,q}e(\theta_q y))$
has modulus at most $1/2$ for large R. Use
$\exp(v)\le (1+v)\exp(2v^2)$ on this range. By the coefficient
bound $\exp(2\sum_q v_q^2)=O(1)$. The normalized integral of
$\prod_q(1+v_q)$ over U is $1+o(1)$ uniformly. Its constant
term is one by (4). Every other character averages to at most
$2^{-\eta R+o(R)}$ in absolute value, and the sum of all absolute
coefficients is at most $\exp(2z)$ by $\sum_q p_q\le1$.
Apply the same argument to both signs of both real and imaginary
parts. Thus, for every fixed finite $l\ge2$,
$$
            \left(\frac1{|U|}\int_U |P_U|^l\right)^{1/l}
                                  \ll_l R^{-1/4}.
$$
Combine this with (3) by Hölder **over all intervals together**.
The right side of (5) is
$O_l(R^{-1/4}(u/R)^{(1-1/l)/2})$.
First choose $\rho$ sufficiently small and then l sufficiently
large for (1). No claim is made about a fixed power saving
in a joint trit estimate at a bounded terminal width.

## 3. A weighted Fourier bound for a difference of local means

On $\mathbb Z/X\mathbb Z$ put $F(i)=f(X+i)$,
$E_J F(i)=J^{-1}\sum_{j=0}^{J-1}F(i+j)$.
Fix $0<s<t<h<1$ and set
$J_s=\lfloor 2^{sR}\rfloor$, $J_t=\lfloor 2^{tR}\rfloor$.
Suppose $|M|\le1$ and neighboring values differ by $O(2^{-hR})$.
Then
$$
  \boxed{\quad
       \max_\xi
       \left|\widehat{M(E_{J_s}F-E_{J_t}F)}(\xi)\right|
                          \ll_\epsilon R^{-3/4+\epsilon}.
             \quad}                                            \tag{6}
$$
Use normalized coefficients at frequencies in
$X^{-1}\mathbb Z\cap(-1/2,1/2]$. Move each average to
$M(i)e(-i\xi)$ at cost $O(2^{(t-h)R})$ after freezing M.
For $|\xi|>2^{-sR/2}$ both multipliers are exponentially small.
For $|\xi|<2^{-(t+h)R/2}$ their difference is exponentially
small. In the remaining range interpolate M linearly between
integers and use (1) with $a=s/2$, $b=(t+h)/2$ and any
$c\in(b,h)$. Passing to unit cells costs
$O(2^{-sR/2}+2^{-hR})$. This proves (6), including the zero
frequency. In particular we can take M to be an average over a
longer window, or identically one.

These inequalities apply equally to stopped labels. They give
quantitative restrictions on a description of an orbit label.
They do not construct that description from its invariance.
