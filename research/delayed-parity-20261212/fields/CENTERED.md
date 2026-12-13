# A signed sum with threshold zero on the odd orbit

**PROPOSED written criterion.** For x uniform from one through
X, let $z_0$ be the odd part of x and $z_{i+1}$ the odd part
of $3z_i+1$. Use the same odd index as [ODD](ODD.md),
$$
                     m=\max\{j\ge0:4^j\le 3^j X\}.
$$
Read just $z_m\bmod64$. Set $a=\min(v_2(3z_m+1),6)$,
which that residue determines. Use this integer score f.

| a | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| f | 23 | 0 | -25 | -49 | -73 | -97 |

The score has mean zero over the odd residues modulo
64, and vanishes at the standard cycle. Write
$J(X)=X^{-1}\sum_{x=1}^X f(a)$.
For $d_E$ the natural density of starts missing one,
$$
    \boxed{\displaystyle
       \frac1{32} d_E\le\liminf_{X\to\infty}J(X)
          \le\limsup_{X\to\infty}J(X)\le\frac{23}2 d_E.}          \tag{1}
$$
Thus positive Collatz is equivalent to
$\liminf J(X)\le0$. The open step is a nonpositive
upper bound up to $o(1)$ along any unbounded sequence.
No subtraction of a limiting background or testing of
another state is required. As a function of the units
modulo 64 the score is a linear combination of nontrivial
multiplicative characters.

The proof uses [ODD](ODD.md) and its inputs
[TAO (1)–(2)](../harmonic/TAO.md), including Tao's published
Proposition 7.3. We include the short argument giving
existence of $d_E$ from this transfer. The two finite
bounds used in §2 have an exact replay in
[check_centered.py](check_centered.py).

## 1. Density at the terminal widths

Keep the notation of ODD, in particular
$L=\log_2 X$, $\gamma=\log_2 3$,
$\kappa=2-\gamma$, $t_*=2L/\kappa$.
For any label invariant under a shortcut step let
$D(u)$ be the proportion having this label from one
through $\lfloor u\rfloor$. For example take the
indicator of missing one. We show that this proportion
has a limit.

Use the transfer of ODD §2 with **only** the short-width
stop $\sigma$ and fixed large F. The test is readable
after any number of steps by invariance, so the one-step
proof with depth $\lfloor(\log_2 W)/2\rfloor$ and the
unit-strip visit bound give, for every $A>0$,
$$
          D(X)=\mathbb E D(2^{F-z})+O_A(F^{-A}),
                 \qquad z=S_\sigma-(L-F)\in[0,1).
$$
The normalization error $O(2^{-F})$ is absorbed.
For fixed F the expectation has limit
$$
                  \frac2\kappa\int_0^1 g(u)D(2^{F-u})\,du         \tag{2}
$$
as X grows, where $g(u)=\Pr(S_l>u\text{ for all }l\ge1)$
is the reversed walk probability in ODD (6). To see this,
use (6) and (8) there, on the entire central window
$|q-L/\kappa|\le R\sqrt{t_*}$. The derivations there
apply on both sides since they use only the unrestricted
walk at the crossing. Here $z$ at grade q is
$\lceil L-F+\gamma q\rceil-(L-F+\gamma q)$.
The integrand is Riemann integrable since g is monotone
and the second factor has finitely many jumps for fixed F.
Irrational rotation by $\gamma$ equidistributes it on
each subinterval of the scaled q window, uniformly in
the initial phase. This follows first for exponentials
by a geometric sum and then for interval indicators by
continuous upper and lower approximation. Approximate
the Gaussian weights by constants on small subintervals
and then let R grow using the tight tails of ODD §3.
The Gaussian integral gives $2/\kappa$.

Thus the upper and lower limits of $D(X)$ differ by
$O_A(F^{-A})$ for each large F. Sending F to infinity
proves existence. In particular we may use $d_E+o(1)$
as the failing fraction uniformly on every final
interval from one through a width tending to infinity.
Positivity of $d_E$ under any failure follows as in ODD.

## 2. Two finite bounds

For every $0\le z<1$ we claim
$$
                           2^{z-1}g(z)<21/125 .                    \tag{3}
$$
This upper estimate supplements the lower bound in ODD.
Use only the first 64 reversed steps. Take r the smallest
member strictly larger than $2^z$ of
$$
       \left\{2^t/3^q:\ 1\le t\le64,\ 0\le q\le t,\quad
                                  1<2^t/3^q\le2\right\}.
$$
There are 41 members, including two. For a member r use
$C_0(0)=1$, zero for missing indices, and
$$
       C_t(q)=\mathbf1_{2^t\ge r3^q}
                         (C_{t-1}(q)+C_{t-1}(q-1)).
$$
These count exactly the surviving words at each grade
when every nonempty initial score satisfies $2^{S_l}\ge r$.
Every trajectory counted in $g(z)$ survives this test.
The finite maximum of $r\sum_q C_{64}(q)/2^{65}$ over the
41 choices, computed by this integer recurrence, is
$$
             \frac{1161563857911136847}{6917529027641081856}
                        <\frac{21}{125},
                   \qquad\text{attained at }r=4/3 .
$$
This proves (3).

Also every positive start through 127 reaches one
within 75 shortcut steps by direct iteration.
Consequently on any failing odd trajectory we have
$z_i\ge128$ and
$$
   \sum_{j<J}(a_j-1)
                \le (59/100)J+\log_2 z_0,\qquad
                 a_j=v_2(3z_j+1).                                \tag{4}
$$
Indeed $3z+1\le(385/128)z$ and
$385^{100}<2^{159}128^{100}$. Here $a_j$ denotes the
full exponent without clipping. The score at that date
satisfies the pointwise bound
$$
                f(\min(a_j,6))\ge 23-24(a_j-1).                  \tag{5}
$$

## 3. Positive contribution despite arbitrary phase correlation

Use the two stopping rules in ODD §2, with
$Y\to\infty$ slowly, $F=1+\log_2 Y=o(\sqrt L)$
and $B=\lfloor F/100\rfloor$. The transfer applies to
the bounded signed score by the same proof. On the
branch stopping at grade $m-B$ the final score has mean
$o(1)$. Indeed on the fair tape the next gap at the
requested odd position has probabilities $2^{-a}$ for
$a\ge1$, giving exactly zero mean under the displayed
clipping. On the width branch we may ignore the convergent
inputs y at cost $o(1)$, taking Y slowly enough as in
ODD §4. The positive constant 23 in (5), restricted
to failing y, then contributes $23d_E/2+o(1)$ by the
uniform density result and ODD (5). The upper bound
of (1) follows already since the score is at most 23.

To bound the possible negative term, fix R large
and restrict first to $B<j=m-q\le R\sqrt{t_*}$.
Outside this range use the bounded score itself,
costing $o_R(1)$ in the sense of an error whose upper
limit tends to zero with R by ODD §3. On this central
range use (5) for the entire failing contribution.
For a fixed failing $y\le2Y$ and index j the probability
mass on this y after stopping is at most
$$
        \frac1Y\left(\frac{21}{125}+o(1)\right)
                      \frac{2}{\sqrt{t_*}}
                          \phi(\kappa j/\sqrt{t_*})              \tag{6}
$$
uniformly for fixed R. Indeed if the terminal width
$2^{F-z}$ contains y, divide ODD (6) by
$\lfloor 2^{F-z}\rfloor$, use (3) and ODD (8), and
absorb the local limit error using the positive minimum
of the Gaussian on the compact window. If it does not
contain y the mass is zero.

The weights $2\phi(\kappa j/\sqrt{t_*})/\sqrt{t_*}$
are decreasing and have sum at most $1/\kappa$ on the
positive integers. By summation by parts and (4) their
weighted sum against $a_j(y)-1$ on this window is at most
$$
             \frac{59}{100\kappa}+O(F/\sqrt L).
$$
All these terms are nonnegative, so extending the lower
end to zero costs at most the same order of error in
this upper bound. The error term uses $\log_2 y\le F$.
Multiply by (6)'s prefactor and sum over the
$2Y(d_E+o(1))$ failing integers through $2Y$.
Using (5), letting R grow and restoring the constant
term yields
$$
   \liminf J(X)\ge d_E\left(\frac{23}2-
                    24\cdot\frac{42}{125}\frac{59}{100\kappa}
                              \right)
                         \ge\frac{737}{20750}d_E .
$$
The last rational bound uses $3^{200}<2^{317}$,
so $\kappa>83/200$. This proves (1).
