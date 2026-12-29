# A lower bound in each correction interval on a single path

**Explore · PROPOSED, conditional on the inputs below.** The main
estimate assigns an absolute amount of incoming mass per unit
length to **each individual step** of an arbitrary legal path.
In particular a putative escaping component must have a lower
bound proportional to $r$ in every sufficiently small annulus
below the terminal correction $1$. The implied constant is
independent of the component.

Use [PR #246, Transfer §§2–3][transfer], [Profile (9)][profile],
[Diagonal §§2–3][diagonal] and [Flux §2][flux], with their stated
inputs. The finite construction in §2 only needs the restricted
mass bound, plus existence of the unrestricted limit for its
limiting form. No independence between neighboring starts is
involved.

## 1. Map and measures

The shortcut on positive integers is $T(x)=(3^e x+e)/2$ with
$e=x\bmod2$. Take a positive integer target $y$. As in
[Crossings](Crossings.md) write
$$
 S_i=\sum_{j\le i}g_j,\qquad a_i=3^i2^{-S_i},\qquad
 b_i=\tfrac13\sum_{j=1}^i a_j.
$$
Read positive gaps backwards from $y$. A list of length $i$
is legal when $b_i\equiv y\pmod{3^i}$, and then
$(y-b_i)/a_i$ is the positive integer reached by the inverse
steps. Use the finite measures of Diagonal
$$
    M_N^y=\sum_{\substack{w\text{ legal}\\|w|=N}} a_w\delta_{b_w},
                   \qquad M_N^y\Longrightarrow\mathcal F^y .
$$
The convergence here and all uniform lower bounds are in this
normalization. The restricted measures at $v$ keep only lists
with $S_i\ge(7/4)i$ at every prefix. They converge to $H^v$
with
$$
       H^v(\mathbb R)\ge h_0>0\qquad (3\nmid v)
$$
by Transfer and Profile. Their offsets all lie in $[0,B_0]$
where $B_0=\sum_{i\ge1}(3/2^{7/4})^i/3$.

## 2. Assigning disjoint parts of the input to the path

Fix a legal list of length $n$. For **each** $1\le i\le n$
and any $0<l\le b_i-b_{i-1}$ we have
$$
 \boxed{\displaystyle
 \mathcal F^y([b_{i-1}+c l,b_{i-1}+l])\ge c l}                   \tag{1}
$$
with an absolute $0<c<1$. This includes a last gap whose own
inverse input is divisible by three. Indeed the current point
$v=(y-b_{i-1})/a_{i-1}$ is a unit, since the given path makes
another inverse step there.

Choose a replacement gap $g>g_i$ making
$v'=(2^g v-1)/3$ an integer prime to three and satisfying
$$
 \frac{l}{64(1+3B_0)}
      \le a_{i-1}2^{-g}\le\frac{l}{1+3B_0}.
$$
The interval of gap choices has length six. It lies above
$g_i$ because $l\le a_{i-1}2^{-g_i}$. In each six consecutive
integers two gaps work modulo nine, since two has order six.
Following this gap use the restricted lists at $v'$. The real
mark from that part of $M_N^y$ is always
$$
 b_{i-1}+a_{i-1}2^{-g}(1+3B),\qquad 0\le B\le B_0 ,
$$
and the limiting mass is $3a_{i-1}2^{-g}H^{v'}(\mathbb R)$.
Take $c\le\min(1,3h_0)/(64(1+3B_0))$. Weak convergence on
closed intervals gives (1). More generally, one may add these
lower bounds for any choices of $l$ at distinct indices inside
a common closed test set. The finite input lists are disjoint
by their first deviation from the fixed path.

Here are two consequences. First, for $0<l\le b_n$,
$$
 \boxed{\displaystyle
       \mathcal F^y([c l/2,l])\ge c l/2.}                        \tag{2}
$$
Use the successive cells $[b_{i-1},b_i]$ up to $l$, shortening
the last at $l$. Take all these cells meeting $[l/2,l]$ in
positive length. If the shortened or full cell has length $d$,
then $b_{i-1}+cd\ge c(b_{i-1}+d)\ge cl/2$. The selected
lengths sum to at least $l/2$. The same proof starting at a
later cell translates (2) by its left endpoint, up to $b_n$.

Second, keeping all cells below $l$ gives
$\mathcal F^y([0,l])\ge c l$. Integrating this distribution
bound against a decreasing kernel yields
$$
   \int\frac{d\mathcal F^y(u)}{s+u}\ge
                       c\log(1+b_n/s)\qquad(s>0).                \tag{3}
$$
Indeed one may compare with $c$ times length on $[0,b_n]$
for every nonnegative decreasing test. This comparison does
not imply domination on every Borel set.

## 3. One escaping component

Suppose $C$ consists of the positive starts eventually meeting
a particular nonrepeating positive trajectory, allowing different
dates. On $C$ put
$$
 U(x)=\prod_{t\ge0:\ T^t x\ {\rm odd}}\frac{3T^t x}{3T^t x+1},
 \qquad P(x)=x/U(x).
$$
By reciprocal packing as in Diagonal (6), $U$ is bounded below
by an absolute positive constant and tends to one along each
such trajectory. We have
$$
  P(Tx)=(3^e/2)P(x),\qquad U(Tx)-U(x)=e/(3P(x)).
$$
For $x$ odd let $\Phi x=(3x+1)/2^{v_2(3x+1)}$ be the next
odd state. Write $x_{j+1}=\Phi x_j$ along any odd trajectory in
$C$, $U_j=U(x_j)$, $P_j=P(x_j)$, so
$\Delta_j=U_{j+1}-U_j=1/(3P_j)$.

Let $\nu=\log2-\frac12\log3$ and define the finite measure
$\alpha_C$ by
$$
 \int f\,d\alpha_C=\nu\lim_{X\to\infty}
       \frac1X\sum_{x\le X,\ x\in C}U(x)f(U(x))
$$
for continuous tests. This uses the limiting correction law in
Flux §2. For a fixed $y\in C$, restricting the sum to starts
that visit $y$ gives the measure
$$
   \frac1{P(y)}
       \left(B\mapsto U(y)-\frac{B}{P(y)}\right)_*
                                             \mathcal F^y .       \tag{4}
$$
Indeed for an ordinary visit with incoming affine mark $B$,
$U(x)=(y-B)/P(y)$. In Diagonal (7) the factor $U(x)$ cancels
the denominator $y-B$ up to the constant $1/P(y)$. One may
unwrap the angle there by choosing a period longer than the
uniform range in Diagonal (6). Formula (4) is a submeasure of
$\alpha_C$ by positivity on continuous tests.

Use $y=x_n$. Along the indicated inverse path,
$b_{n-j}=P_n(U_n-U_j)$. Thus each full cell
$[U_j,U_{j+1}]$ carries mass at least $c\Delta_j$, with the
stronger one-sided version (1) from the **right** end of that
cell. When adding bounds for several cells choose a single
target at or past the last cell, using the disjointness
argument in §2. In particular for $[u,v]\subset[U_0,1)$,
$$
 \alpha_C([u,v])\ge c\left(v-u-
       \sup_{j:\ [U_j,U_{j+1}]\cap[u,v]\ne\varnothing}
                                                     \Delta_j\right).
                                                                    \tag{5}
$$
Keep every cell in the interval, truncating at $u$ when needed
and discarding at most the one crossing $v$.

For $0<r\le U_n-U_0$, (2) and (4) give
$\alpha_C([U_n-r,U_n-cr/2])\ge cr/2$.
Sending $n$ to infinity and then taking the infimum of $U_0$
over odd starts in the component gives
$$
 \boxed{\displaystyle
 \alpha_C([1-r,1-cr/2])\ge cr/2\quad
            (0<r\le 1-\inf_{x\in C}U(x)).}                       \tag{6}
$$
The passage to endpoint values uses closed intervals, enlarging
by an arbitrarily small amount before the limit.
Even starts give the same infimum by removing powers of two.
In particular
$$
 \liminf_{s\to\infty} s\int u^s\,d\alpha_C(u)\ge c/(2e),
 \qquad
       \sum_C(1-\inf_{x\in C}U(x))\le 2\nu/c .
$$
Take $r=1/s$ for the first claim. For the second, finite sums
of the component masses are at most $\nu$.

## 4. When the gaps in the correction are small

Write $D_j=P_j-x_j=P_j(1-U_j)$. If $D_j\to\infty$ along
the chosen trajectory then for **every** $0<a<b<\infty$,
$$
       \liminf_{r\downarrow0}
       \frac{\alpha_C([1-br,1-ar])}{r}\ \ge\ c(b-a).             \tag{7}
$$
Indeed $\Delta_j/(1-U_j)=1/(3D_j)\to0$. A cell meeting the
indicated interval therefore has $1-U_j\le2br$ for all
sufficiently small $r$, uniformly over such cells. Apply (5).
Thus any locally finite vague limit on the positive half-line
under $u\mapsto(1-u)/r$ and mass division by $r$ dominates
$c$ times Lebesgue measure there. This follows first on compact
intervals by upper semicontinuity for vague limits, then by
regularity.

A weaker conclusion with a different hypothesis is useful. If
$\log P_n=o(n)$ then for every fixed $B>0$,
$$
                \#\{0\le j<n:D_j\le B\}=o(n).
$$
Indeed
$$
   \sum_{j<n}\frac1{3D_j}
      \le\log\frac{1-U_0}{1-U_n}\le \log(3P_n)
$$
by $1-U_n\ge\Delta_n$. This does not give pointwise divergence
of $D_j$. Even (7) need not contradict singularity. For example
the measure assigning $1/n-1/(n+1)$ to $1-1/n$ for every $n\ge1$
satisfies the limit with $c=1$ by Riemann sums. No upper estimate
incompatible with (6) or (7) has been obtained.

[check_intervals.py](check_intervals.py) tests the finite replacement
step at four truncation ratios. The limiting arguments above are
written proofs.

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[profile]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/PROFILE.md
[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
