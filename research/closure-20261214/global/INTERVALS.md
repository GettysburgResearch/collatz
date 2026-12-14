# One word forces mass throughout its real intercept range

**Proposed written theorem.** At any specified trit target, one legal
word forces a lower bound on many **local intervals of the real mark**.
This holds even with the full valuation fixed at its central value.
The bound is proportional to the interval length, with no denominator
depending on the target or the number of steps of the initial word.
The intervals allowed are specified below. This is compatible with
singular limiting fibres. The result with a uniform positive constant
uses the strict cone estimate of PR 231. A finite inequality without
that input is given too.

## Statement

Use positive gaps $a_1,\ldots,a_n$ in reverse chronological order, with
$$
 t_i=a_1+\dots+a_i,\quad A_i=3^i2^{-t_i},\quad
 \beta_i=\sum_{l=1}^i3^{l-1}2^{-t_l},\quad
 \Delta_i=\beta_i-\beta_{i-1}=A_i/3.
$$
The empty values are $t_0=\beta_0=0$ and $A_0=1$. Fix $z\in\mathbf Z_3$.
A word is legal if $\beta_n\equiv z\bmod 3^n$, with powers of two
inverted in the trit coordinate. This makes each successive
$z_i=(2^{a_i}z_{i-1}-1)/3$, $z_0=z$, integral in $\mathbf Z_3$.

For a real Borel set I, let
$$
 W_{g,t}^z(I)=\sqrt g\,3^g2^{-t}
   \#\{w:\ |w|=g,\ t_g=t,\ \beta_g\in I,\ w\ {\rm legal\ at}\ z\}.
$$
The vertical bars count gaps. At $|t-2g|\le D\sqrt g$ this is within
constant factors depending on D of the conditional trit mass
$3^g \Pr(\beta_g\in I,\ \beta_g\equiv z\bmod 3^g\mid t_g=t)$ for
independent $\Pr(a=j)=2^{-j}$ gaps. Indeed
$\Pr(t_g=t)=\binom{t-1}{g-1}2^{-t}\asymp_D1/\sqrt g$ there.

**Theorem.** Fix $D>0$. Suppose a legal word as above has
$t_n\le D\sqrt g$. Write $B=\beta_n$. Uniformly for $g$ sufficiently
large depending only on D, and for every $|t-2g|\le D\sqrt g$,
$$
 W_{g,t}^z(I)\ \gg_D\
 \sum_{i=1}^n l_i,\qquad
 \begin{cases}
    0\le l_i\le\Delta_i,\\
    (\beta_{i-1},\beta_{i-1}+l_i)\subseteq I,\\
    l_i=0\ \text{or}\ l_i\ge 2^{-D\sqrt g}\Delta_i .
 \end{cases}                                                       \tag{1}
$$
In particular, for each fixed $0<\rho<2/3$,
$$
  W_{g,t}^z([\rho R,R])\gg_{D,\rho}R
            \qquad(R_\rho\le R\le B),                             \tag{2}
$$
where $R_\rho$ is an absolute constant for that $\rho$.
Both $I$ and R are allowed to depend on the given word, z and g.

For an odd ordinary target $y$, all words in this statement decode
to odd positive sources $x=(y-\beta_g)2^t/3^g$. Each successive inverse
is a positive odd integer, so all valuation counts are exact. Thus
(2) counts $\gg_{D,\rho} R\,2^t/(3^g\sqrt g)$ actual sources in the
single prescribed interval
$$
         \left[(y-R)2^t/3^g,\ (y-\rho R)2^t/3^g\right]
$$
reaching y at **exactly** g odd steps and **exactly** t shortcuts.

## The estimate for strict words

Use [PR 231, RECORD_CONES, (1), (2) and (7)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its stated signed mixing dependencies. We explain the consequence
for the *exact* total. Encode a reverse gap by $a-1$ zeroes followed
by one. For a bit word, call it strict if every nonempty prefix has
odd fraction strictly below $22/35$. A word of s bits and k ones has
slope $3^k/2^s$, and its intercept is at most
$$
 C_0=\frac{1}{2(1-e^{-\gamma})},\qquad
 \gamma=\log 2-(22/35)\log 3>1/500
$$
when strict, by summing the decaying prefix multipliers times $1/2$.

Let $V_z(s,k)$ be the sum of slopes of strict legal bit words with
these counts, allowing a final zero. Legality and all the counts
depend only on $z\bmod 3^k$. Use any ordinary representative $y\ge3$
of that residue. These words are exactly the strict record cell
at y, by reversing. For unit z, PR 231 with test $u\mapsto u$ gives
$$
 V_z(s,k)=b_y2^{-s}\binom sk+O(1/s),\qquad 0<c\le b_y\le C.
$$
Here $b_y$ is the first moment of the measure in that note. The
positive lower bound follows from the common compact support in
$(0,1]$ and the lower mass bound. Use the **same** y at $s-1$.
Removing words with a final zero then gives, for $|s-2k|\le D'\sqrt k$,
$$
 V_z^\circ(s,k)
 =V_z(s,k)-V_z(s-1,k)/2
 =\frac{k}{s} b_y2^{-s}\binom sk+O(1/s)\gg_{D'} 1/\sqrt k .        \tag{3}
$$
A final zero can be appended to any shorter strict legal word. It
neither changes the number of ones nor its intercept. The remaining
words end in one, so they are precisely strict gap words of total s.

## Inserting a branch inside each interval

Take $C_*=1024>1+3C_0$. For each positive $l_i$, take the least
positive integer d with $4^{-d}C_*\Delta_i\le l_i$. If necessary
increase d by one to make
$$
             z'_i=4^d z_i+(4^d-1)/3
$$
a unit. This is possible since its residue modulo three is $z_i+d$.
Replace the i-th gap by $a_i+2d$ keeping all earlier gaps. The
new word is legal through i and has inverse state $z'_i$. Put
$h=4^{-d}\Delta_i$. Then
$$
        \frac{l_i}{16 C_*}< h\le\frac{l_i}{C_*},\quad
        \beta'_i=\beta_{i-1}+h,\quad A'_i=3h.
$$
The bound on $l_i/\Delta_i$ implies $2d\le D\sqrt g+14$.
Every strict suffix of $k=g-i$ gaps and total $s=t-t_i-2d$ legal
at $z'_i$ gives a full mark in
$$
    [\beta_{i-1}+h,\ \beta_{i-1}+h(1+3C_0)]\subseteq I.
$$
For large g, $k\sim g$ uniformly and $|s-2k|\le D'\sqrt k$ for
a fixed $D'=D'(D)$. These completions contribute at least
$\sqrt g\,3h V_{z'_i}^\circ(s,k)\gg_D l_i$. Different i have
disjoint completions since the first changed gap is different.
This proves (1).

The finite form replaces (3) by the exact minimum $b$ of
$\sqrt g V_u^\circ(t-t_i-2d,g-i)$ over the selected pairs $(i,d)$
and the units $u\bmod3^{g-i}$. With this convention the right side
of (1) can be multiplied by $3b/(16C_*)$ in an explicit lower bound
provided the suffix lengths and counts are positive. This requires
no asymptotic input and allows $b=0$.

To obtain (2), use
$$
               \Delta_i\le(\beta_{i-1}+1)/2.                       \tag{4}
$$
Indeed $\Delta_i\le(3/2)\Delta_{i-1}$ and $\Delta_1\le1/2$,
so the sum of the earlier increments is at least
$2\Delta_i(1-(2/3)^{i-1})\ge2\Delta_i-1$. The first mark at
least $\rho R$ is at most $3\rho R/2+1/2$. All complete intervals
after this mark up to R, together with the final partial interval,
are eligible for (1) with the possible exception of a partial length
at most $2^{-D\sqrt g}(R+1)/2$. This leaves $\gg_\rho R$ as claimed.
## Staying at one target and varying the real scale

Fix $0<\rho<2/3$. If a positive orbit escapes, write
$y_i=S^i y_0$ for its odd states. For each large integer Y, take
the first $y=y_i\ge Y$. It belongs to $[Y,2Y]$, and $i\le Y$
by distinctness. The total clock $s_i$ of this prefix is at most
$2i$ since each factor $3u/(3u+1)$ is at least $3/4$ and
$y_i\ge y_0$. Its reverse is legal and the intercept obeys
$$
      \frac{\beta_i}{y_i}=
      1-\prod_{j<i}\frac{3y_j}{3y_j+1}\ge\frac1{3y_0+1}.
$$
Consequently at $g=Y^2$ this **one target** satisfies
$$
 W_{g,t}^y([\rho R,R])\gg_\rho R
 \quad\text{for all}\quad
 |t-2g|\le\sqrt g,\qquad R_\rho\le R\le y/(3y_0+1).              \tag{5}
$$
For any chosen finite $y$ and word the same argument works at
every sufficiently large g.

There is also a limit version in the notation of
[PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
Suppose $H(z)<\infty$. Take any finite legal word at z and
$0\le l_i\le\Delta_i$. Then the limiting **joint** fibre satisfies
$$
 \mathcal F^z\left(\bigcup_i[\beta_{i-1},\beta_{i-1}+l_i]\right)
                   \gg \sum_i l_i.                                 \tag{6}
$$
Indeed take (1) with $D=1$, g tending to infinity. Summing the
central rows with $|t-2g|\le\sqrt g$ after dividing by $\sqrt g$
gives the same lower bound for the stopped intercept measures
$W_g^z$ of (8) in that note. These converge weakly to $\mathcal F^z$
by its last-minimum decomposition, (4), (7) and (9), since the
coefficients in (8) are summable even after taking the supremum of
the strict masses. The set in (6) is closed. In particular
$\sup_w\beta_w\ll H(z)$ wherever H is finite.

This is a localized version of the side-branch mechanism in
[BLOCKS](../coordinator/BLOCKS.md). That argument counts without
constraining the real mark after injection and detects extra cycles
through their small remaining real distance. Here the marked strict
suffix is used to land **inside an assigned portion of each gap**.
There is no claim that the whole fibre dominates Lebesgue measure.
Restrictions on which subintervals can be tested are essential.
For example only one end of a large real gap is tested at all
small scales in (1) and (6). See also
[PR on the neighborhood lengths of correction sets](https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/CONTENT.md).
