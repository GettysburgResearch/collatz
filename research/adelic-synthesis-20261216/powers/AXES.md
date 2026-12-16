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
