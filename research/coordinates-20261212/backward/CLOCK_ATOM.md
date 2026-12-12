# A single dyadic quadrature test and a possible atom at zero

**PROPOSED written theorem, unconditional.** This uses the
simultaneous real and trit projection in [STRIP](STRIP.md).
The seed is elementary and the projection uses odd
representatives. The limiting probability on an arithmetic
lattice in [REAL_TRACE](REAL_TRACE.md) is not needed.
Compare the bounded logarithmic window for the unit seed in
[WINDOW](../section/WINDOW.md), which gives a natural basin
density. Here the point masses are explicit and strictly
positive at *every* odd positive integer.

Let $\phi$ be zero on the nonpositive real line, and prescribe
its values at the positive integers by
$$
       \phi(2a+1)=\phi(2a+2)=2^{-a-2}\quad(a\ge0).
$$
Between successive integers use linear interpolation. It is a
probability density. Its sums over the even and odd translates
are both identically $1/2$, by linearity on each unit interval
and equality at the ends. Set $w_m=2\phi(m)$ for m odd positive.
Then $\sum_m w_m=1$.

Use D independent positive gaps with law $\Pr(G=g)=2^{-g}$
and the affine maps $x\mapsto(3x+1)/2^g$, composed outermost
first. Write the result as $x\mapsto\beta+A x$ with
$A=3^D/2^l$, where l is the total length. Let $Z^\circ$ be the
odd representative of $\beta\bmod 3^D$ in
$\{1,3,\ldots,2\cdot3^D-1\}$. Use an independent real seed X
of density $\phi$. Write $O_D$ for the density on the unit
circle of
$$
             \frac{\beta+A X-Z^\circ}{2\cdot3^D}\pmod1,
$$
defined pointwise by summing the individual continuous
periodized densities. For $D=0$ use the empty word. Then
$O_0=1$ identically. Write $f\langle q\rangle$ for the
average of $f(a/q)$ over $0\le a<q$.

We obtain both statements
$$
 \begin{split}
     &O_D\langle q\rangle=1
                       \qquad(q\text{ odd},\ D\ge0),\\
     &\boxed{\displaystyle
       \limsup_{D\to\infty} O_D\langle 2^{2D+1}\rangle=1
                  \quad\Longleftrightarrow\quad
                  \text{the Collatz conjecture}.}               \tag{1}
 \end{split}
$$
In the second line the limit under the conjecture exists.
Every failure gives a strictly smaller upper limit. Thus the
odd grids have exact quadrature even at finite depth, while
an asymptotic on a **single grid per depth**, with spacing
half the reciprocal of $4^D$, would decide the question.
We do not establish that asymptotic.

We also obtain a one-sided pointwise limit in §4. It is a
transform of a discrete probability measure on nonnegative
reals whose possible atom at zero counts every failure.
The transform converges exponentially fast on compact
intervals without assuming a bound on any stopping time.

## 1. The pointwise transfer

Use the shortcut map T on signed integers. On signed odd
integers m put
$$
 S m=(3m+1)/2^{g_1(m)},\qquad g_1(m)=v_2(3m+1),
 \quad g_i(m)=g_1(S^{i-1}m),\quad t_D(m)=\sum_{i=1}^D g_i(m).
$$
Every such step exists and preserves sign. The following
identities are pointwise for the indicated seed:
$$
 \begin{split}
    O_D(u)&=2\sum_{m\ {\rm odd}}\phi(m+2^{t_D(m)+1}u),\\
    H_D(u)&=2\sum_{m\ {\rm odd}}\sum_{r=1}^{t_D(m)}
                                          \phi(m+2^r u),\\
     O_D(u)-O_0(u)&=H_D(2u)-H_D(u).                              \tag{2}
 \end{split}
$$
The function $H_D$ is periodic of period one and has
mean $2D$. Both sums are over all signed odd integers.

Indeed for a fixed word, the lift of the output real coordinate
at u has the form $y+2\cdot3^D u$, with y running over all
odd integers in the trit class of $\beta$. The inverse seed
is $m+2^{l+1}u$ with $m=(y-\beta)/A$. As in
[ALL_DENOMINATORS §1](ALL_DENOMINATORS.md), m is an odd
integer. Successive inversions recover odd numerators since
each reverse gap has input formula $(2^g y-1)/3$. Divisibility
of the final numerator by $3^D$ forces the divisibility at
all earlier inverse gaps by reducing modulo the successive
powers of three. Conversely the physical odd transitions
from m give one such word, with $l=t_D(m)$. The word
probability $2^{-l}$ times the real Jacobian $2^{l+1}$
equals two. This proves the first formula.

Now project instead modulo $3^i$ with all integer
representatives and real scaling $3^i$, for $1\le i\le D$.
The same computation has Jacobian factor one after multiplying
by probability. The terminal output is allowed to be even.
Thus the last gap in physical order may stop at any r with
$t_{i-1}(m)<r\le t_i(m)$, still with starting m odd.
Write $R_i(u)$ for this projected density. We have
$H_D=2\sum_{i=1}^D R_i$, giving the period and mean.
The last formula in (2) telescopes for each m.

For finiteness at every u, the real sum of the inverse
weights at any fixed lift v is bounded by ignoring trit
legality. The operator
$$
            h(v)\longmapsto\sum_{g\ge1} h((2^g v-1)/3)
$$
maps a bound $C1_{v>0}(1+v)^{-2}$ to another bound of
the same form. Indeed at $0<v<1$ start at the first
$2^g v>1$ and sum a geometric tail, and at $v\ge1$ use
the decay directly. Iterate this estimate and sum over
equally spaced lifts. This gives bounded lower semicontinuous
densities at each fixed D. We do **not** require global
continuity. For instance at $D=1$ near $u=-1/6$ the lift
with $y=1$ has real argument tending to zero. Arbitrarily
long legal gaps can give positive contributions from the
right although that lift contributes zero from the left.

The first assertion of (1) is now immediate by the permutation
of an odd grid under doubling. More generally, the sum of
$O_D-1$ on every finite doubling orbit is zero if the orbit
is periodic.

The trit averaging relation also holds with an arbitrary
initial seed satisfying the above majorant. With superscripts
denoting the seed it reads
$$
  \frac13\sum_{a=0}^2 O_D^\phi((u+a)/3)
            = O_{D-1}^{P\phi}(u),\qquad
      P\phi(v)=\tfrac13\sum_{g\ge1}\phi((2^g v-1)/3).            \tag{3}
$$
One simply reduces the output representatives modulo
$2\cdot3^{D-1}$ and absorbs the innermost gap into the
real seed. The same relation holds for $R_D$ when $D>1$.

## 2. The dyadic sample

For a word of length l let $a_w$ be the odd input residue
class modulo $2^{l+1}$ for the full physical gaps, determined
by $y$ odd. With $k\ge0$, its conditional contribution
to $O_D\langle2^{k+1}\rangle$ **before** the word probability
is
$$
             2^{l-k}\sum_{j\in\mathbb Z}
                              \phi(a_w+2^{l-k}j).                \tag{4}
$$
This is ordinary grid quadrature after the affine inverse.
If $l\le k$ it equals one, by grouping the grid in unit
progressions. The probability of these words is
$\Pr(\operatorname{Bin}(k,1/2)\ge D)$, since l has the law
of the time of the D-th one in a fair sequence.

For $l=k+r>k$ group by the first r physical bits. These
begin with one. The residues modulo $2^r$ are exactly the
inputs with those r parities. If there are i ones in that
prefix, any remaining k bits with $D-i$ ones complete the
word. There is no restriction at its last physical bit.
Multiplying (4) by $2^{-l}$ and summing over completions
therefore gives
$$
  \sum_{r\ge1}\sum_{m>0\ {\rm odd}}
               \phi(m)\, 2^{-k}\binom{k}{D-K_r(m)}
$$
for the long words, where $K_r$ counts the ones in the
first r physical bits and out-of-range binomials are zero.
For fixed m the positive r with $K_r(m)=i$ are exactly
$t_{i-1}<r\le t_i$. Thus for $D\ge1$ we have the exact formula
$$
 \boxed{\displaystyle
  O_D\langle2^{k+1}\rangle-1
     =\frac12\sum_{m>0\ {\rm odd}}w_m
       \sum_{i=1}^D p_i(k,D)(g_i(m)-2),\qquad
         p_i(k,D)=2^{-k}\binom{k}{D-i}.}                         \tag{5}
$$
In particular summing over all $k\ge0$ gives
$$
    \sum_{k\ge0}(O_D\langle2^{k+1}\rangle-1)
           =H_D(0)-2D=\sum_m w_m(t_D(m)-2D).                     \tag{6}
$$
Indeed the sum of each $p_i$ over k is two, and absolute
convergence follows from $t_D(m)\le2D+\log_2 m$ proved below.

The computation of (4)–(5) also applies to signed Schwartz
seeds with unit periodization. Use $2\phi(m)$ for $w_m$
and include odd negative m, provided the odd sum is $1/2$.
For negative m one has $t_i(m)\le i\log_2 3+\log_2|m|$
by the negative recurrence, so all the sample sums used
in that computation converge absolutely. No global
boundedness assertion from §1 is needed for those seeds.
At a dyadic point the series in (2) converge locally
uniformly for the displayed seed and for Schwartz seeds.
Indeed for the point $a/2^{k+1}$ in the first line, a
term with $l=t_D(m)>k$ evaluates at the odd integer
$m'=m+2^{l-k}a$. Its first $l-k$ parities agree with
those at m. Hence $l-k\le t_D(m')$ and
$|m'|\ge2^{l-k-2D}$. At distance at most
$2^{-k-2D-2}$ from the point, the displacement is at
most $|m'|/2$. Summing the decay over the possible
$m'$ at each l gives a geometric majorant in l.
The second line follows by the same argument with $l$
replaced by the partial length r, rescaling the point
to account for the factor two. This specifies the point
values used by dyadic quadrature.

## 3. Why one grid decides the question

Put $\eta=\log_2(10/3)<2$. On any positive odd path,
successive use of the recurrence gives
$$
 \begin{split}
     t_i(m)&\le 2i+\log_2 m,\\
     t_i(m)&\le \eta i+\log_2 m
           \qquad\text{if none of }m,\ldots,S^{i-1}m
                                      \text{ equals one}.
 \end{split}                                                       \tag{7}
$$
Indeed $2^{t_i}S^i m/m$ is the product of
$3+1/(S^j m)$ over $j<i$, each at most four, and at most
$10/3$ if the state is not one. A path that hits one has
$g_i=2$ for all subsequent departures.

For $k=2D$ the weights $p_i=p_i(2D,D)$ in (5) decrease
in i, $p_1=O(D^{-1/2})$, and
$\sum_{i=1}^D p_i=(1-2^{-2D}\binom{2D}D)/2\to1/2$.
Use summation by parts with $p_{D+1}=0$:
$$
        \sum_{i=1}^D p_i(g_i-2)
                  =\sum_{i=1}^D(p_i-p_{i+1})(t_i-2i).
$$
Consequently for the set E of odd positive inputs never
reaching one we have
$$
  O_D\langle2^{2D+1}\rangle
    \le 1+\frac{p_1}2\sum_m w_m\log_2 m
        -\frac{2-\eta}2\left(\sum_{i=1}^D p_i\right)
                                           \sum_{m\in E} w_m .   \tag{8}
$$
In particular **every** nonempty E gives a strict upper
limit below one. If E is empty, each fixed m in (5)
has only finitely many nonzero $g_i-2$, so its sum tends
to zero. The absolute value is bounded by
$2\sum_i p_i+p_1\log_2 m$ using nonnegativity of the
$g_i$ and (7). This is summable against w uniformly.
Dominated convergence proves the converse of (1).
The same bound gives an error $O((1+\log D)2^{-D})$ by
retaining just $m<2D$ in the right side of (5) at this k.

## 4. A positive ray and its limiting atom

Define on the nonnegative real axis
$$
   h(u)=\phi(1+u)/\phi(1).
$$
It is bounded by one, Lipschitz, identically one on
$[0,1]$, and decreases to zero. Also
$\phi(m+u)=\phi(m)h(u)$ for every positive odd m.
For $0\le z\le (4/3)^D/2$, the exact formula on the
positive ray is
$$
          O_D(z4^{-D})
            =\sum_m w_m h(2z\,2^{t_D(m)-2D}).                     \tag{9}
$$
No negative m can contribute. In fact for such an input
the terminal y is at most $-1$, so
$A m=y-\beta\le-1$ and
$A(m+2^{t_D+1}z4^{-D})\le-1+2z(3/4)^D\le0$.

The positive quantities $2^{t_D(m)-2D}$ converge to a
limit $\lambda(m)$ which is zero exactly for $m\in E$.
Otherwise $\lambda(m)$ is an integral power of two, using
the clock at the first visit to one. In all cases
$$
          |2^{t_D(m)-2D}-\lambda(m)|\le m(5/6)^D .               \tag{10}
$$
Indeed if one has already been reached the error is zero.
Otherwise (7) bounds the current quantity by $m(5/6)^D$.
If the path visits one at a later time, its limiting
quantity satisfies the same bound at that later time.

Let $\sigma=\sum_m w_m\delta_{\lambda(m)}$. Its transform
on this ray satisfies
$$
     O_D(z4^{-D})=\int h(2zv)\,d\sigma(v)+O(z(5/6)^D)
                  \quad(0\le z\le(4/3)^D/2) .                   \tag{11}
$$
This follows directly from (10) and $\sum m w_m<\infty$.
Thus for any $z_D\to\infty$ with $z_D(5/6)^D\to0$ the
point values converge to $\sigma(\{0\})=\sum_{m\in E} w_m$,
by dominated convergence. This atom includes unknown extra
cycles as well as escapes. The transform bound does not
give a rate for convergence of the transform to the atom.

One may replace the piecewise linear seed in (9)–(11)
alone by $\phi(u)=\sinh(1)e^{-u}1_{u>0}$, using
$w_m=2\phi(m)$ and $h(u)=e^{-u}$. This replaces the
transform by an ordinary Laplace transform. That seed
still has odd sum $1/2$ but its integral is $\sinh(1)$
and its unit periodization is not constant, so the
exact grid formula (5) above uses the specified linear
interpolation instead.

## 5. Odd multiples of the grid and checks

Let q be any odd positive integer. At a rational with odd
denominator use the parity of its numerator and the same
formulas for the shortcut and the odd map. In particular
a physical odd step starting at $m/q$ uses the gap
$v_2(3m+q)$ in its numerator. Then
$$
  O_D\langle q2^{k+1}\rangle-1
     =\frac1q\sum_{m>0\ {\rm odd}}\phi(m/q)
            \sum_{i=1}^D p_i(k,D)(g_i(m/q)-2).                  \tag{12}
$$
Indeed (4) now uses spacing $2^{l-k}/q$ and the same
$a_w$. For $l\le k$ the reciprocal spacing is integral
as before. For $l=k+r>k$ the numerators are now
$m\equiv q a_w\bmod 2^r$, so the first r parities are
the parities of $m/q$. The proof in §2 gives (12)
using $\sum_{m>0\ {\rm odd}}\phi(m/q)=q/2$ from the
constant value of $O_0$. A bound sufficient for absolute
convergence at fixed q is
$t_D(m/q)\le D\log_2(3+q)+\log_2 m$, by $3m+q\le(3+q)m$.
There is no coprimality requirement at three. In particular
one may also remove a factor of three using (3).
The decision statement in (1) uses $q=1$ only.

[ClockAtom.lean](ClockAtom.lean) checks (10), the exact
zero test on the atom, and a finite form of the decreasing
weight argument in §3, importing [Strip.lean](Strip.lean).
It uses $7/4$ instead of $\eta$ and $x\le2^B$ instead of a
logarithm for the size of the start. The result
ClockAtom.sample_bound works with any nonnegative decreasing
weights. For Lean and Mathlib 4.36.0 with this directory
included on LEAN_PATH, run

    lean -DwarningAsError=true -o Strip.olean Strip.lean
    lean -DwarningAsError=true ClockAtom.lean

The analytic projection and the regrouping in (5) are written
arguments. [check_clock_atom.py](check_clock_atom.py) checks
the finite arithmetic separately. It uses another piecewise
linear seed with the same periodizations, now with finite
support for exact summation. It compares direct enumeration
of the affine words with forward clock samples at 128
combinations of $D,q,k$, including the odd grids, with
33,969 distinct words.
