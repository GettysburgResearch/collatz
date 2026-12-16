# An obstruction to the direct two-flag construction

This tests a specific proposed route to Collatz via the December 14 absolute
spectral height comparison. It gives a uniform quantitative obstruction even
when every frequency, test order and finite-place weight can be chosen after
seeing the orbit. It does not decide Collatz.

## Input and scope

Use the definitions of [Absolute spectral height inequalities on the
projective line, section 2, Theorem E and equations E1gain, E1same,
E1opposite, E1separate][E]. All references to the papers below are pinned
to the December 14 release. We bound the actual two sides of that inequality
in this specialization. No application of Theorem E itself is needed.

Take a positive odd segment

$$
  2^{g_i}x_{i+1}=3x_i+1,\qquad t_i=\sum_{j<i}g_j.
$$

At each frequency $u$ in the support of a nonzero integer step profile
$a$ use any mark

$$
  P_i=[3^i:2^{t_i}x_i],\qquad i=i(u)\ge1,
$$

piecewise constant. These marks read the real clock and both valuation
clocks at once. In affine coordinates their increments are $2^{t_i}/3^{i+1}$.
Use either coordinate axis as the flag at each rational prime, including
arbitrary auxiliary primes. Take the identity real metric or any diagonal
metric. For the latter we require the **total** weights on the two axes to
agree, which cancels the flag costs. Below we give an extension to arbitrary
real metrics for balanced weights.

Write $dR=du/u^2$, $dB=du/u$, $R_j=\int a^j dR$, $B=\int a\,dB$.
Let $U,V$ be independent with law $a\,dB/B$. Put $X=x_{i(U)}$,
$Y=x_{i(V)}$ and

$$
 \mathcal D=\mathbf E\sum_{p\ge5}
      \left|\frac{v_p(X)}U-\frac{v_p(Y)}V\right|\log p.
$$

If the support lies in $[l,Tl]$ for $T>1$, define

$$
 K(T)=\frac{\gamma+\log(2\pi)+\log(T-1)}4+\frac{\log T}{8}
       +\frac12\sum_{p^k\le T,\ k\ge1}\frac{\log p}{p^{k/2}}.
$$

**Claim.** For the identity or balanced diagonal metric, the right side
minus the left side of Theorem E is at least

$$
          \boxed{\tfrac12 R_1\log2+\tfrac14 B\mathcal D-K(T)R_2.}       \tag{1}
$$

For any real determinant-one metric and equal axis weights at least $R_1/2$
per axis, the same bound holds with the first term omitted. Stability in
Theorem E automatically holds under this last weight condition.

This is a lower bound on slack. In particular even an exact evaluation of
all local pivots cannot yield a contradiction from these numerical data
when the displayed bound is positive. Including more outside primes can
fail for a structural reason. A prime common to very few sampled states
costs more on the other states than it can gain on those states.

## Local calculation

Write $m=3^i$, $n=2^{t_i}x_i$. They are coprime since $i\ge1$.
The first isolated pivot at $p$ is the smaller valuation of the two shifted
coordinates. It is

$$
 \tfrac12\big(c_p-|c_p-u w_p|\big)
$$

when the preferred flag is the reduction axis of the mark, with
$c_p=v_p(mn)\log p$. For the other flag this is still an upper bound,
since the smaller pivot is then $-u w_p/2$. For every later isolated
layer $j$ the pivot is at most the first pivot. Multiply a column
attaining the first pivot by $\xi_s^j$, which keeps it in the same lattice,
kills the earlier layers and reproduces that first output in layer $j$.

Thus the isolated sum over all places is bounded above by

$$
 \tfrac12\int a\log(mn)\,dR
 -\tfrac B2\sum_p\mathbf E\left|c_p(U)/U-w_p\right|.
$$

The last sum is at least $\mathcal D/2$ by the triangle inequality applied
to two independent samples. This uses $\gcd(6,x_i)=1$. The same proof
retains the two additional summands at 2 and 3 by using $t_i$ and $i$
in place of the state valuations.

By the cross-group bound E1separate, after the scalar subtraction all
shared inputs can improve the isolated sum by at most

$$
 \tfrac12\sum_{p^k\le T}(\log p)\int a(u)a(u/p^k)\,dR(u)
 \le\tfrac12 R_2\sum_{p^k\le T}(\log p)p^{-k/2}.
$$

The last step uses Cauchy–Schwarz and a change of variables.

## Real calculation

The identity and diagonal mark norms are at least $\sqrt{2mn}$. For a
general real metric let the two row lengths be $A,C$, so $AC\ge1$.
The mark's Euclidean length is at least both $m/C$ and $n/A$ by the
area determinant, hence at least $\sqrt{mn/(AC)}$. The flag costs
contribute at least $(R_1/2)\log(AC)$ when the weights balance as above.

For the quadratic terms change to reciprocal frequency $s=1/u$ on
$[b,Tb]$ with $b=1/(Tl)$. Put $D=(T-1)b$. On a cell $I=[r,r+d]$
the diagonal entropy multiplied by its length is

$$
  (r+d)\log(r+d)-r\log r-d\log d\ge d(1+\log(b/d)).
$$

The integral of $1/|s-t|$ over $I$ times the complement of $I$ in this
support interval is at most $2d(1+\log(D/d))$. On the left, integrate
$\log(D/(s-r))$ in $s$, and on the right use $r+d-s$. Bounding the
absolute value of each cross product by the mean of the squares gives

$$
 C_P(a)\ge -\tfrac12(\gamma+\log(2\pi)+\log(T-1))R_2.
$$

The integral of $1/(s+t)$ in $t$ on the same support interval is at most
$\log T$. The same mean-of-squares bound gives
$D_P(a)\ge-\tfrac14 R_2\log T$. Combining gives (1).

[E]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L663-L1183

## A pointwise separation lemma for the actual orbit

The preceding calculation has a stronger consequence on **one** path.
It needs no distributional hypothesis on the angles, no upper bound on
excursions, no monotonicity of the selected dates, no bound on $x_0$ and
no asymptotic Diophantine theorem. Let $A=\max a$ and suppose every
selected $x_{i(u)}\ge S>1$. This floor is only imposed at the marks.

Use the stronger version of (1) retaining prime 2. Put $z=U/l$,
$z'=V/l$ in $[1,T]$. Write
$$
  q_i=(v_p(2^{t_i}x_i)\log p)_{p\ne3},\qquad
  \Delta=\mathbf E\left\|q_{i(lz)}/z-q_{i(lz')}/z'\right\|_1.
$$
Thus $\Delta/l$ can replace $\mathcal D$ in (1). Then
$$
                   \boxed{\Delta\ge\frac{B\log S}{40AT^2}.}              \tag{2}
$$

**Proof.** Abbreviate $i=i(lz)$. Fix a sampled vector $q_*=q_{i_*}/z_*$
whose mean distance from the samples is at most $\Delta$. At least half
the probability lies on the set $W$ where
$\|q_i-zq_*\|_1\le2T\Delta$. Its Lebesgue measure is at least $B/(2A)$
because the density of $z$ is $a(lz)/(Bz)$. Put $L=\log S$,
$y=\|q_*\|_1\ge L/T$, $E=4T\Delta$. The case $E\ge L/6$ already gives
(2), since $B/A\le\log T$.

For $z<z'$ in $W$, set $j=i(lz')$, $d=y(z'-z)$. If $d>E$ then
$\|q_j\|_1>\|q_i\|_1$ and hence $j>i$. Indeed
$$
   \|q_{k+1}\|_1-\|q_k\|_1=\log(3+1/x_k)\ge\log3.
$$
It follows that $(j-i)\log3\le d+E$, and also
$(t_j-t_i)\log2\le d+E$ by the first coordinate. Since the vector
$(z'-z)q_*$ is nonnegative, the negative part of $q_j-q_i$ has mass
at most E. On restriction to primes greater than 3 this gives
$$
                 \log\gcd(x_i,x_j)\ge \log x_i-E\ge L-E.
$$
The gcd divides the strictly positive intercept
$$
 M_{ij}=2^{t_j-t_i}x_j-3^{j-i}x_i
       =\sum_{k=i}^{j-1}3^{j-1-k}2^{t_k-t_i}<3^{j-i}2^{t_j-t_i}.
$$
Thus $L-E<2(d+E)$. No two members of $W$ can have scaled distance
$d$ in $(E,G)$ with $G=(L-3E)/2>L/4$.

Cover $W$ greedily from its leftmost point, using the closure if needed.
Each cluster lies within $E/y$ of its left endpoint and successive
left endpoints have distance at least $G/y$. Consequently
$$
 \frac{B}{2A}\le |W|\le \frac{E}{y}\left(1+\frac{y(T-1)}G\right)
                    \le \frac{5TE}L.
$$
This proves (2), including the zero-distance limit.

**Consequence.** Even with an arbitrary real metric and balanced flag
weights as above, actual comparison slack is at least
$$
         \frac{B^2\log S}{160lAT^2}-K(T)R_2 .
$$
Since $R_2\le AB/l$, every fixed-width family with $B/A$ bounded below
and $A=o(\log S)$ leaves positive slack of order at least
$(B/l)\log S$. In particular a fixed order over a fixed ratio of
frequencies cannot work on the high tail of an escaping orbit. This is
an obstruction for these marks with coordinate flags. Moving the flags
to rational translates, using a ramified cover, letting the frequency
support become sparse, or scaling the jet order beyond this estimate
requires a separate argument.
