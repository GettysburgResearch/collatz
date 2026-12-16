# Removing negative cycles by a finite combination of trit depths

**PROPOSED.** This extends [Lowpass](LOWPASS.md) by using more than
one depth, with the same stationary law as [Mass](../dual/MASS.md).
It makes the relative frequency width $O(A/z)$ at **each depth**,
where $z$ is the positive target and $A$ can grow arbitrarily slowly.
The absolute frequencies at later depths can be much greater than
$3^q$. This is a separate tradeoff from a single-depth estimate.

A negative cycle gives an exponential times a periodic sequence in
depth. A polynomial in forward shift cancels every sufficiently fast
one. The remaining negative mass is uniformly bounded after weighting,
so a single narrow kernel separates the two signs. The estimate that
would force cancellation at the positive edge is still **OPEN**.

## 1. Width and test

Let $L_j=3^j$ and use $\phi_j(k)$, $h_j$, $M_j$ from Lowpass. Write
$e(t)=\exp(2\pi i t)$,
$$
 W(t)=\left(\frac{\sin\pi t}{\pi t}\right)^4,\qquad W(0)=1,\qquad
 \widehat W=\mathbf1_{[-1/2,1/2]}^{*4}.
$$
The Fourier transform uses kernel $e(-st)$. For any $A\ge1$ and
positive odd integer $z$ put
$$
 B_j(z,A)=\frac1{Az}\sum_{|k|\le 2 A L_j/z}
       \widehat W\left(\frac{k z}{A L_j}\right)
            e(-kz/L_j)\phi_j(k).
$$
All quantities below are real. For every $q\ge2$ construct a polynomial
$P_q(s)=\sum_{i=0}^{D_q}p_i s^i$ with
$$
   D_q=O(q^3\log q),\qquad p_0=1,\qquad
             \sum_{i=1}^{D_q}|p_i|\le q^{-10}.
$$
It depends on $q$ only and uses a finite list of negative cycles
obtained by testing launches at most $q$. Define
$$
                    G_q(z,A)=\sum_{i=0}^{D_q}p_i B_{q+i}(z,A).
$$
For an absolute $C$,
$$
 \boxed{\quad
 \frac{h_q(z)}{z^2}-C(A^{-4}+q^{-10})
           \ \le\ G_q(z,A)\ \le\ C M_q+C A^{-4}.\quad}          \tag{1}
$$
Dropping all zero frequencies changes the result by $O(1/(Az))$.
The small coefficient bound alone does not justify dropping the
later depths. Their individual terms can be exponentially large.

Take for example $A=A(z)=\log\log(e^e+z)$ with natural logs, using
$e^e=\exp(\exp(1))$ here. For $z\le3^q/4$ the relative width is
$O(\log(q+2)/z)$. With this choice, or **any** $A(z)\to\infty$ with
$A(z)=o(z)$, absence of positive escapes is equivalent to
$$
       \lim_{R\to\infty}\liminf_{q\to\infty}
        \max_{\substack{R\le z\le3^q/4\\z\ {\rm odd}}}
                         (G_q(z,A(z)))_+=0 .                      \tag{2}
$$
Use Mass and the persistent positive atom on every escape as in
Lowpass §1. A limsup works too. Equivalently take $A$ constant
through the two limits, then let $A\to\infty$.

## 2. A physical kernel independent of depth

Poisson summation in each residue class gives exactly
$$
                  B_j(z,A)=\frac1{z^2}\sum_{n\in\mathbb Z}
                         h_j(n)W(A(n/z-1)).                      \tag{3}
$$
Indeed the summand without $h_j$ has transform
$(Az)^{-1}e(-tz)\widehat W(tz/A)$. The periodized series converges
absolutely and its Fourier series is finite. The zero residue
has zero density when $j\ge1$.

Use signs $\epsilon=+1,-1$ and positive odd magnitudes. Put
$$
 a_\epsilon(w)=v_2(3w+\epsilon),\quad
 R_\epsilon(w)=(3w+\epsilon)/2^{a_\epsilon(w)},\quad
 r_\epsilon(w)=(1+\epsilon/(3w))^{-2}.
$$
Starting at $y_0=y$, follow $y_{t+1}=R_\epsilon(y_t)$ and write
$V_j(y)=\prod_{t<j}r_\epsilon(y_t)$, suppressing the sign in $y_t,V_j$.
Define
$$
 K_\epsilon(w,a)=\sum_{0\le b<a}(2^b w/z)^2
                              W(A(\epsilon\,2^b w/z-1)).
$$
The part of (3) of sign $\epsilon$ is
$$
         B_j^\epsilon=\sum_{y>0\ {\rm odd}} y^{-2}V_j(y)
                        K_\epsilon(y_j,a_\epsilon(y_{j-1})).       \tag{4}
$$
Indeed the inverse row at $\epsilon\,2^b w$ includes exactly the
paths ending at magnitude $w$ whose last halving count exceeds $b$.
Relative to the row at $\epsilon w$ the weights are multiplied by
$4^b$, as in (4) of Lowpass. Dividing the full path weight by
$w^2$ gives $V_j(y)/y^2$. This argument includes the even integers
in (3) without any parity mask on the Fourier side.

Uniformly in the inputs,
$$
                0\le K_+\ll1,\qquad 0\le K_-\ll A^{-4}.
$$
For $K_+$ split $u=2^b w/z$ at 2, using $W\le1$ below and
$W(A(u-1))\ll u^{-4}$ above. For $K_-$ use
$W(A(-u-1))\ll A^{-4}(1+u)^{-4}$ throughout. Both sums are geometric.
Consequently
$$
                h_j(z)/z^2\le B_j^+\ll M_j,                      \tag{5}
$$
where the upper bound is (2) of Mass.

## 3. Exact oscillating terms on the negative side

For each negative odd cycle $C$ of magnitudes under $R_-$ let
$\ell_C$ be its period and
$$
                 \rho_C=\ell_C^{-1}\sum_{w\in C}\log r_-(w)>0.
$$
We claim there exist $\ell_C$-periodic functions $b_C$ of $j$
depending also on $z,A$ such that
$$
   B_j^-=\sum_C e^{j\rho_C} b_C(j)+E_j,\qquad
       \sum_C\|b_C\|_\infty+\sup_{j\ge1}|E_j|\ll A^{-4}.           \tag{6}
$$
Here and below real exponentials $e^{j\rho_C}$ mean $\exp(j\rho_C)$.
This step accounts for the preperiod of each launch.

On any simple negative odd segment the product of $r_-$ is absolutely
bounded by the reciprocal estimate in Lowpass §2. This includes one
lap of a cycle. To apply the estimate for a single lap, its shortcut
orbit before the repeated endpoint is simple, since a repeat earlier
would give a shorter odd cycle. A launch which never repeats contributes
$O(A^{-4}y^{-2})$ uniformly to the error. For any other launch, let
$\tau$ be its first entry into $C$. Extend the cycle backwards to
date zero through $y_\tau$, writing this comparison path as
$\widetilde y_j$. Define $\widetilde V_\tau=V_\tau$ and evolve this
weight backwards and forwards by
$\widetilde V_{j+1}=\widetilde V_j r_-(\widetilde y_j)$.

The time-$j$ term of (4) built from the comparison path is exact
for $j>\tau$, including its incoming halving count. Through $j=\tau$
the absolute error is $O(A^{-4}y^{-2})$, since $V_j$ and
$\widetilde V_j$ are bounded there. Dividing the comparison term
by $e^{j\rho_C}$ gives a periodic sequence bounded by
$O(A^{-4}y^{-2})$ on every date, by the one-lap bound. Sum this
sequence over the launches entering $C$, then sum the errors over
all launches. This proves (6) by absolute convergence, even if
there are infinitely many negative cycles.

## 4. Selecting the depth polynomial

Since $\log r_-(w)\le2/(3w-1)\le1/w$, every cycle with
$\rho_C\ge 1/q$ has minimum at most $q$. It has period at most
$4q^2$, since
$\ell_C/q\le\sum_{i=1}^{\ell_C}1/i\le 2\sqrt{\ell_C}$.
These cycles can be found by testing for a return in at most
$4q^2$ steps from each odd start up to $q$, identifying equal
cycles. There are at most $q$ such cycles.

In $[1/q,2/q]$ choose the midpoint $\beta$ of a longest gap between
the listed rates and the endpoints. Its length is at least
$1/(q(q+1))$. Call cycles with $\rho_C>\beta$ high and all others
low. The difference of any high and low rates is at least
$1/(q(q+1))$. These selections can also be made with finite
precision by using a smaller certified gap. The exact midpoint rule
only fixes one choice. For every high cycle take the least positive
multiple $d_C$ of $\ell_C$ which is at least
$24q(q+1)\log(2q)$. Set
$$
             P_q(s)=\prod_{\text{high }C}
                     (1-e^{-d_C\rho_C}s^{d_C}).
$$
All coefficients are rational since the powers use whole laps.
The degree bound follows by summing $d_C$. Also
$$
   \sum_{i\ge1}|p_i|\le(1+(2q)^{-24})^q-1\le q^{-10}.
$$

Let $S$ mean forward shift in $j$. For each high cycle its own
factor annihilates $e^{j\rho_C}b_C(j)$ exactly. On each low cycle,
$P_q(S)$ acts after removal of the exponential as
$P_q(e^{\rho_C}S)$, whose coefficient absolute sum is bounded
by $(1+(2q)^{-24})^q$ by the rate gap. Since
$e^{q\rho_C}\le e^2$ for a low cycle, (6) gives
$$
                          |(P_q(S)B^-)_q|\ll A^{-4}.
$$
In particular only the genuinely periodic leading terms require
exact cancellation. The possible negative escapes contribute to
the bounded error. By (5) and monotonicity of $M_j$, the change
from applying the polynomial to $B^+$ is $O(q^{-10}M_q)$.
Since $M_q\le M_0<\infty$, this proves (1).

The elementary factors may require high arithmetic precision.
No claim of numerical stability, a uniform upper bound giving
(2), or exclusion of a positive cycle follows here. See
`check_depth.py` for finite checks of the periodized kernel and filter.

## 5. Combining the samples on one finer trit grid

The phases come from one measure. For any $Q\ge q+D_q$,
$\phi_j(k)=\phi_Q(3^{Q-j}k)$ for $q\le j\le q+D_q$. In particular
$$
 G_q(z,A)=\frac1{Az}
  \sum_{|k|\le 2A L_Q/z} c_Q(k)\,
       \widehat W\left(\frac{k z}{A L_Q}\right)
       e(-kz/L_Q)\phi_Q(k),
 \qquad
 c_Q(k)=\sum_{\substack{0\le i\le D_q\\3^{Q-q-i}\mid k}}p_i .
$$
This is one frequency band at the finer depth. Its coefficients
are allowed to have either sign even before the centering phase.
Equivalently one may take $q=\lfloor Q^{1/4}\rfloor$ for every
sufficiently large $Q$ in (2). The detected atom is at the earlier
depth $q$ and the range there is still $z\le 3^q/4$.
