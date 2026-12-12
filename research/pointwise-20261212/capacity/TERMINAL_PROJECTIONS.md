# The frequency law on an exact grade, uniformly over terminal tests

**Proposed written theorem, source-qualified.** This strengthens
the grade-diagonal law of [TERMINAL_ARCSINE](TERMINAL_ARCSINE.md).
It uses the same inputs from WINDOW, RATES and RANGE as its §2.
The estimate is in sum norm over grades, permits a separate terminal
observable in each grade, and has a power error uniform in all such
observables. No time average is needed.

Use $T(2z)=z$, $T(2z+1)=3z+2$, and let $Q_n$ count odd departures
through n steps. Use $\lambda=\log2-\tfrac12\log3$. For each
$0\le q\le n$ take **any** complex function $b_q$ on binary Haar
space $\mathbb Z_2$ with $\beta_q=\|b_q\|_2^2\le1$. Set
$$
                 G_q(x)=1_{Q_n(x)=q} b_q(T^n x).
$$
Fourier frequencies $\theta$ run over all dyadic points of the
circle, using the standard normalized Haar transform. Equivalently
for functions $b_q$ on any finite binary residue group of order
$2^k$, work on the cyclic group of order $2^{n+k}$. Use $\|\theta\|$
for distance to zero on the circle.

As in TERMINAL_ARCSINE let $B_1,B_2$ be independent standard
Brownian motions from zero and L their last meeting through time
one. Write
$$
    p_n(q,w)=\Pr\!\left(
        \operatorname{nint}\!\left(\frac{n+\sqrt n\,B_1(1)}{2}\right)=q,
                          \ L\ge w\right).
$$
Then for some absolute $\kappa>0$, uniformly in all real w and
in the choices of the functions,
$$
 \boxed{\quad
 \sum_{q=0}^n
    \left|\sum_{\|\theta\|\le e^{-\lambda n w}}
               |\widehat G_q(\theta)|^2-\beta_q p_n(q,w)\right|
                      \ll n^{-\kappa}.
 \quad}                                                           \tag{1}
$$
This includes tests whose periods grow arbitrarily quickly with n,
and the estimate holds at every individual time. It is an absolute
sum error, and does not give a relative approximation for each
single prescribed grade of small mass.

## 1. Removing the terminal functions

Use the notation and small $\epsilon$ of TERMINAL_ARCSINE §1,
take $n^{-\epsilon}\le w\le1-n^{-\epsilon}$, and use
$$
   J=\lfloor n^{1-2\epsilon}\rfloor,\quad
   r=\lambda nw+O(J),\quad M=\lfloor e^r\rfloor,\quad
   D_M(u)=\frac1M\sum_{j<M,\ j\ge0}\exp(2\pi i ju).
$$
Take x Haar and i,j independent uniform in $[0,M)$ as before.
Use the two inputs $x_1=x+i$, $x_2=x+j$. Write $Q_{a,l}=Q_l(x_a)$,
and put $s=\lfloor(\log M)/\lambda-n^{2/3}\rfloor$.
Starting at time s let $\tau$ be the **additional** time to grade
equality, and $\sigma$ the additional time to joint state and grade
fusion. Set $h=n-s\gg n^{1-\epsilon}$.

By Parseval
$$
  a_q:=\sum_\theta |D_M(\theta)|^2|\widehat G_q(\theta)|^2
     =\mathbb E[G_q(x_2)\overline{G_q(x_1)}].
$$
This identity also holds for square-integrable functions by
approximation in $L^2$. Condition on i,j and the first n binary
digits of x. Both grades and the fusion event are then fixed. On
each arm the remaining coefficient in $T^n x_a$ is $3^{Q_{a,n}}$,
so the terminal states are individually Haar conditionally. Thus
the conditional product mean on fusion and grade q is exactly
$\beta_q$. On equal grades q without fusion its modulus is bounded
by $\beta_q$ by Cauchy–Schwarz. Otherwise the product is zero.
In particular
$$
 \sum_q|a_q-\beta_q\Pr(Q_{1,n}=q,\ \tau\le h)|
                      \le2\Pr(\tau\le h<\sigma)
                      \ll n^{-\epsilon}.                          \tag{2}
$$
The last bound is the single-date estimate in TERMINAL_ARCSINE
§2 at $t=n$. It uses the comparison of the first grade tie to
Brownian collision, and then the delay estimate of RANGE (5).
The factor two in (2) allows discarding all configurations on
which the first grade tie has occurred without fusion.

## 2. Retaining the exact count

We show the sum-norm estimate
$$
  \sum_{q\in\mathbb Z}|\Pr(Q_{1,n}=q,\ \tau\le h)-p_n(q,w)|
                       \ll n^{-\epsilon}.                         \tag{3}
$$
Here and below a discrete probability at a nonattained count is
zero. We give details of the rounding step since a weak comparison
alone would not justify the use of arbitrary grade weights.

Discard the last J dates in the **no-tie test**, keeping them in
the count. This costs $O(J/h+h^{-\gamma})=O(n^{-\epsilon})$
for the total mass, by the survival comparison in
TERMINAL_ARCSINE §2 on horizons $h-J,h$. We work with the
subprobability of the event $E=\{\tau>h-J\}$. After obtaining
the estimate on that event subtract it from the unrestricted
first-arm law. For the Gaussian comparison put
$$
  Y_l=\frac{l+\sqrt n\,B_1(l/n)}2,\qquad
  E'=\{B_1,B_2\text{ do not meet on }[s/n,1-J/n]\}.
$$
By the coupling in TERMINAL_ARCSINE §2 at horizon $h-J$,
one can couple these data so that
$$
  \Pr(E\mathbin\triangle E')\ll n^{-\epsilon},\qquad
  |Q_{1,n-J}-Y_{n-J}|\ll n^{1/2-3\epsilon}
                  \quad\text{on }E\cap E'
                                                                    \tag{4}
$$
outside an additional event of probability $O(n^{-\epsilon})$.
Explicitly, the two binomials at s can be matched to independent
normals to $O(n^{1/2-1/10})$ before standardization. The coupling
from RATES (3) up to the first tie has error
$O((h-J)^{1/2-\gamma})$. The bounds for these two exceptions and
the Brownian minimum test are as in that section. The displayed
powers use $10\epsilon<\gamma$ and $\epsilon<1/100$.

Conditional on the original prefix through $n-J$ the additional
count on arm one is a fresh $\operatorname{Bin}(J,1/2)$. In the
Brownian model the additional count is a fresh $N(J/2,J/4)$.
Thus one may convolve the two subprobabilities in (4) separately
with these laws and round the final Gaussian count. This does
not condition either continuation on success of the coupling.

The binomial has sum-norm distance $O(J^{-1/4})$ from the
nearest-integer rounding of the stated normal. Indeed on
$|k-J/2|\le\sqrt J\log J$, Stirling with the Taylor expansion
of binary entropy about $1/2$ gives the local Gaussian value
with relative error $O((1+\log^4 J)/J)$. Integrating the density
over the unit bin incurs relative error $O((1+\log J)/\sqrt J)$.
The remaining total tails are smaller than any inverse power of J.
The rounded normal law also changes by $O(|u|/\sqrt J)$ in sum
norm when its mean is translated by u, by integrating the absolute
derivative before rounding. The successful pairs in (4) therefore
cost at most
$$
        O(J^{-1/4}+n^{1/2-3\epsilon}/\sqrt J)=O(n^{-\epsilon})
$$
in the final sum norm. Failed matches and mismatched events cost
at most twice their probability. The unconditional first-arm count
has the same rounded comparison directly with J replaced by n.

It remains to restore the Brownian meeting window. The event that
the last meeting time on $[0,1]$ is in $[1-J/n,1]$ has probability
$O(\sqrt{J/n})$. Apart from this event the occurrence of any
meeting in $[s/n,1-J/n]$ agrees with $L\ge s/n$. Replacing
$s/n$ by w costs $O(n^{-\epsilon})$ by the arcsine law and
$|s/n-w|=O(n^{-2\epsilon})$. This proves (3).

## 3. Spectral balls and an operator consequence

Equations (2) and (3) prove the desired estimate for the smoothed
energies $a_q$. Apply it with $r=\lambda nw-J$ and
$r=\lambda nw+J$. For the smaller M the kernel is
$1+O(e^{-2J})$ on the ball in (1). For the larger M it is
$O(e^{-2J})$ outside. These bounds hold for every grade, and
the total energy summed over grades is
$\sum_q\beta_q\Pr(Q_n=q)\le1$. Thus the two smoothed estimates
squeeze the individual energies to the claimed accuracy in
sum norm. Outside the initial range of w use monotonicity,
the total energies on each grade, the rounded normal estimate
at n, and the arcsine endpoint masses. This proves (1) with
$\kappa=\epsilon/2$.

For instance let $V_q$ map b to $1_{Q_n=q}b(T^n x)$ on Haar
$L^2$ and let P be orthogonal projection onto the frequencies in
(1). Then
$$
       \sum_q\|V_q^*PV_q-p_n(q,w)I\|_{\rm op}\ll n^{-\kappa}.
$$
Indeed each operator in the norm is self-adjoint. Choose a
near-maximizing unit test separately on each grade and apply (1).
After dividing the q term by $\Pr(Q_n=q)$ this also has the
interpretation of a mean error over a binomial grade for the
normalized isometries. Terminal tests on a fixed grade keep their
spectral distribution on this scale regardless of how many future
steps they use, with the stated average-error guarantee. The
argument does not remove the grade restriction before squaring,
or determine the orbit of any individual positive integer.
