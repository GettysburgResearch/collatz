# A rational sum that tests regularity in any direction

**PROPOSED written result.** In this test one can choose
**any one point** on the unit circle and ask for a finite
radial limit after multiplying by the distance to the circle.
The value need not be prescribed. Under even one Collatz
failure there is an oscillation bounded away from zero in
**every direction on every sufficiently small scale**.
There is no assumption on the rate of escape, existence of
an odd frequency, or the size of a cycle. We have no proof
of regularity at even one point.

The two formulas here compare poles on finite grids and
multiplicities on a sparse infinite set. This is motivated
by the two formulas for the same count in
[Lichtman's §2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
The method does not use his theorem. Unlike
[the time series](../poles/BOUNDARY.md) there is no second
summand testing cycles. All finite summands are rational
functions of one variable with integer coefficients.
The elementary natural-boundary claim is in §2. For the
stronger assertions from §3 onward use the strict-cone
estimates of [VARIATION §2](../harmonic/VARIATION.md),
including Tao's Proposition 7.3 as in [TAO](../harmonic/TAO.md).

## 1. A finite rational formula

Take all length-n binary words w. Read bits chronologically.
For a prefix of length j let $q_j$ be its number of ones.
Write t for the **first** maximizing j in
$$
                  \max_{0\le j\le n}(11j-20q_j).
$$
Let c be the unique integer $1\le c\le2^n$ with this word
under the positive shortcut map $T(x)=(3^b x+b)/2$,
$b=x\bmod2$. Compute it without searching by
$$
       c\equiv-3^{-q_n}D_n\pmod {2^n},\qquad
     D_j=\sum_{0\le i<j} b_i2^i3^{q_j-q_{i+1}} .
$$
The usual parity bijection follows by flipping the input bit
at position j, which preserves all earlier parities and flips
the next. The congruence follows from
$2^j T^j c=3^{q_j} c+D_j$.

On $|z|<1$ form
$$
   \boxed{\displaystyle
       F_n(z)=\sum_w
        \frac{3^{q_t} z^{\,3^{q_t}c+D_t}}
              {1-z^{\,2^n 3^{q_t}}},\qquad F(z)=\lim_n F_n(z).
         }                                                         \tag{1}
$$
In particular $F_0(z)=z/(1-z)$. For every n,
$\lim_{r\uparrow1}(1-r)F_n(r)=1$, since each term gives
$2^{-n}$. We give a different description of F. Passing
to the radial limit **before** taking n to infinity
does not test convergence of positive trajectories.

Expanding the denominators gives one term
$$
             3^{q_t(x)}z^{\,2^tT^tx}                               \tag{2}
$$
for each positive x, with the same maximizing rule through
date n. The exponent $m=2^tT^t x$ satisfies $m\ge3^{q_t}x$
and $m\ge2^t$. On $|z|\le r<1$, the term is bounded by
$C_r r^{x/2}$ since $\sup_{m\ge1} m r^{m/2}<\infty$.

If x hits 1 the first maximum tends to later dates,
since the score grows by two on each standard lap. Thus
(2) tends to zero. If x does not hit 1 every odd state
is at least three. At an odd input $Tx\le (5/3)x$.
Hence $1\le T^j x\le x 2^{-j}(10/3)^{q_j}$ and
$$
          11j-20q_j\le
        (11-20/\log_2(10/3))j+20\log_{10/3}x\ \to-\infty .
$$
The first maximum then stabilizes at a finite time.
These arguments prove locally uniform convergence in (1),
and
$$
             F\equiv0\quad\Longleftrightarrow\quad
                \text{all positive starts reach 1}.               \tag{3}
$$

## 2. A second description and an elementary natural boundary

Call an integer y a root if $11j-20q_j(y)\le0$ for **all**
$j\ge1$. The set $\mathcal R$ of roots consists of odd
integers missing 1. Call a finite word strict if its
final score exceeds all earlier scores, including the
empty word by convention. Cutting at the stabilized first
maximum gives a strict word ending at a root. Conversely
each such concatenation has its first absolute maximum
there. Thus (1) becomes
$$
   \boxed{\displaystyle
      F(z)=\sum_{y\in\mathcal R}\sum_{t\ge0}
                  2^t A_t(y)\,z^{\,2^t y},\qquad
    A_t(y)=\sum_{\substack{T^t x=y\\
                       \text{strict through }t}}
                          3^{q_t(x)}2^{-t}.}                       \tag{4}
$$
These are the normalized strict weights in VARIATION.
Each strict inverse of an ordinary positive y is positive,
by reversing one step at a time. There are no collisions
among exponents from different pairs $(t,y)$ because y is
odd. Every root occurs at **all** t by the all-even inverse.

The number of roots through Y is $O(Y^{1-0.007})$.
Indeed the first $\lfloor\log_2 Y\rfloor$ bits require odd
fraction at least $11/20$. Use a bounded number of binary
periods and the entropy bound $1-H_2(11/20)>0.007$ in
bits. Thus $\sum_{y\in\mathcal R}1/y<\infty$, and the
support of (4) through Y has the same power saving by
geometric summation. Under a failure the radius of
convergence is one, because infinitely many nonnegative
integer coefficients are positive. By the classical
Fabry gap theorem the whole unit circle is a natural
boundary. Indeed the increasing enumeration $m_j$ of
the nonzero positions satisfies $m_j/j\to\infty$.
Alternatively the proof below gives the natural boundary
with the additional strict-cone input.

## 3. A nonzero atom survives at every magnification

VARIATION (5)–(6) gives uniformly bounded $A_t$ and
uniform convergence to a function A positive on the ternary
units and zero on nonunits. If there is any failure,
there is a root prime to three. Start with a failing odd
integer, take one step (to residue two modulo three), and
cut at the first absolute maximum from that new state.
No subsequent step can create a multiple of three.

For $u>0,\ |\xi|=1$ consider the holomorphic functions
$$
               f_{u,\xi}(s)=uF(\xi e^{-us}),\qquad\Re s>0 .
$$
Write $u=a2^{-l}$ with integer l and $1\le a<2$.
From any sequence $u\downarrow0$ with arbitrary directions
one can pass to a subsequence with $a\to b\in[1,2]$ and
$$
       \xi^{2^{l+j}}\to \theta_j\qquad(j\in\mathbb Z)
$$
simultaneously for every fixed j, ignoring finitely many
initial indices. The $\theta_j$ have absolute value one
and $\theta_{j+1}=\theta_j^2$. Then locally uniformly,
$$
  f_{u,\xi}(s)\ \to\
    G(s)=\sum_{y\in\mathcal R}\sum_{j\in\mathbb Z}
             b2^j A(y)\,\theta_j^y\,e^{-s b2^j y}.                 \tag{5}
$$
Indeed set $t=l+j$ in (4), assigning zero when $t<0$.
For $\Re s\ge c>0$ the absolute sum on the j line for
a fixed y is $O_c(1/y)$ by comparison with a dyadic
geometric sum below one and an exponential tail above.
This proves the claimed convergence and local boundedness.

Under a failure, **no** limit (5) has the form $C/s$ for any
constant C, including zero. It is the Laplace transform of
an atomic complex measure on $(0,\infty)$ with a nonzero atom
at each $b2^j y$ for a unit root. There is no cancellation
at such a point since the positive odd part uniquely
determines the pair $(j,y)$ even for negative j.
The transform of $C\,dv$ on the positive line is $C/s$.
Uniqueness follows, for instance, by multiplying both
measures by $e^{-v}$ and comparing their Fourier transforms
on $\Re s=1$. The infinite collection near zero is harmless
by the same absolute estimate.

## 4. The test on any radial segment

For any fixed compact real interval $I\subset(0,\infty)$
of positive length let
$$
  D(u,\xi)=\inf_{C\in\mathbb C}\ \sup_{s\in I}
                        |usF(\xi e^{-us})-C| .
$$
Then
$$
 \boxed{\displaystyle
 \begin{array}{ll}
       D(u,\xi)=0\quad\text{always} &\text{under convergence},\\[2pt]
       \displaystyle\liminf_{u\downarrow0}\ \inf_{|\xi|=1}D(u,\xi)>0
                                  &\text{under any failure}.
 \end{array}}                                                     \tag{6}
$$
Otherwise choose a violating sequence and apply (5).
The approximating constants are bounded, so some limit
has $sG(s)$ constant on I, hence everywhere by analyticity.
This contradicts §3. The same holds replacing the supremum
by any fixed $L^p(I)$ norm for $1\le p<\infty$. On a
complex segment of positive length inside the right
half-plane the identical argument applies. In particular
there is also an obstruction on every arc of angular length
u at radius $e^{-u}$.

Thus it would suffice that $(1-r)F(r\xi)$ have a finite
limit as $r\uparrow1$ at **one** point $\xi$ of modulus
one. For a dyadic root of unity the $\theta_j$ are all
one, so in that case $(1-r)F(r\xi)$ has strictly positive
lower limit under a failure. This follows by compactness
from the positive series in (5). Even here its limit
cannot exist. The exact range of dyadic oscillation and
a finite version of (6) are in [RADIAL](RADIAL.md).
