# A summable comparison error at an individual diffusive separation

**PROPOSED, conditional on [Weighted](WEIGHTED.md),
[Prefix](../renewal/PREFIX.md) and [Harmonic](HARMONIC.md).**
The inputs include the pair and stopped mixed-clock estimates and
the joint trit and clock estimate (J). We refine
[Critical pair](../renewal/CRITICALPAIR.md) by first removing the
local averages **with signs**. Then the cost of an approximation
in one coordinate also carries a rare test in the other. This
gives a power saving over the inverse square root for a single
specified slope.

## 1. Statement on one piece

Let $n\asymp\sqrt R$, $M\ge100n$, $M\ll\sqrt R$ and
$\lambda=3^M2^{-\nu}\in[1/8,8]$, with integer $M,\nu,n$.
Put $x_1=x,x_2=\lambda x$, and
$g_i(y)=f_i(\lfloor y\rfloor)$ for real orbit labels
$|f_i|\le1$, $f_i(Tm)=f_i(m)$. Use any subinterval I of
$[2^{R-C},2^{R+C}]$ for fixed C. Set $\alpha=\log_2 3$,
$d=2-\alpha$, and $L_i=dn+O(1)$ with $|L_i-dn|\le2$.
Use the independent ideal stopped shortcut clocks
$(\tau_i,Q_i)$ of Prefix at these levels. We claim
$$
 \boxed{\quad
 \left|\int_I \left(g_1(x_1)g_2(x_2)-
   \mathbb E\prod_{i=1}^2 g_i(3^{Q_i}2^{-\tau_i} x_i)\right)
                                           \frac{dx}{x}\right|
                            \ll R^{-9/16} .\quad}               \tag{1}
$$
The constants are uniform with the fixed comparisons above. If the
slope is reciprocal to one of these, interchange the two factors.
The normalization in (1) is unchanged on short pieces.

For each coordinate write
$$
 a=\lfloor0.9n\rfloor,\quad b=\lceil1.1n\rceil,\quad
 t_{i,q}=\lceil L_i+\alpha q\rceil,\quad
 G_{i,q}=3^q2^{-t_{i,q}},\qquad Z_{i,q}(y)=g_i(G_{i,q}y).
$$
Use $a\le q\le b$. Let $Z_i$ be the average of $Z_{i,q}$ under
the ideal count clipped to this range. By Prefix (4), clipping
costs $O(e^{-cn})$. An actual count starting at $\lfloor y\rfloor$,
also clipped and with infinity clipped to b, is denoted $Q_i^*(y)$.
The event of not reaching the level with count in $[a,b]$ costs
$O(e^{-cn})$ in normalized shell measure by the same tail estimate
and the complete binary periods through $t_{i,b}$. Use the prefix
masks $S_{i,q}$ of Prefix (centered indicators of count at most q)
and $\Delta_{i,q}=Z_{i,q}-Z_{i,q+1}$ for $a\le q<b$.

## 2. Subtracting the coarse test

Set
$$
   J=2^{dn},\qquad W=J2^{n^{1/32}},\qquad P_i=K_W Z_i ,
$$
where $K_W$ averages over translations in $[-W,W]$. For any
$D\in[W/8,8W]$ uniformly on the enlarged shells in use,
$$
                K_D(g_i-Z_i)(y)=O_A(R^{-A}).                  \tag{2}
$$
Indeed use the interval equation (4) of Harmonic repeatedly,
at the ideal shortcut choices stopped at the first crossing of
$L_i$, or $t_{i,b}$ if earlier. Before stopping the current
multiplicative factor is at least $2^{-L_i}$. Thus the interval
has length $\gg2^{n^{1/32}}$ and remains well above one. Each
application has arbitrarily high polynomial accuracy in n,
uniformly in the interval position. Average the errors through at
most $3n$ dates and use the clipping tail. This proves (2).

In (1), with the second product replaced by $Z_1Z_2$, replace
$g_i,Z_i$ throughout by $g_i-P_i,Z_i-P_i$. The total change is
$O_A(R^{-A})$. In fact each extra term pairs $g_i-Z_i$ with
$P_j$ in the other variable. Move its uniform convolution onto
$g_i-Z_i$ by translation in x. The resulting radius is $W/\lambda$
or $\lambda W$ in the i-th variable, so (2) applies. Translating
the integration endpoints and logarithmic weight costs
$O(W2^{-R})$. This step would fail with an absolute value inside
the integral of (1).

## 3. Costs in pairs

Use z uniform on $[-J,J]$, $z_1=z,z_2=\lambda z$. We will replace
$g_i(x_i)-P_i(x_i)$ by
$$
           Y_i=Z_{i,Q_i^*(x_i)}(x_i+z_i)-P_i(x_i+z_i).
$$
Here are bounds on the error and the size of the new factor,
valid for each z. We describe explicitly the tests to which
Weighted (1) is applied, taking $\rho=1/16$ there. Denote its
factor by $B=R^{-1+\epsilon}n^{1/16}$.

* Apart from an exceptional set of measure $O(e^{-cn})$ in
  normalized shell measure, the replacement error is at most
  $O(J/W)$ plus a sum of pair tests with nonnegative weights
  whose **total mean is bounded**. The first cost uses the
  translation bound on $P_i$. For the sum fix the true stopping
  count q, using its event as weight. This event is periodic
  modulo $2^{t_{i,q}}$. Given the stopped word, the true endpoint
  from $m=\lfloor x_i\rfloor$ is $G_{i,q}m+D_0$, an integer
  of the same label. The offset $D_0$ is given by Prefix (7).
  We may impose $D_0\le 2^{n^{1/32}}$ at cost smaller than every
  power of $1/R$ by Prefix (12). Compare the endpoint with
  $\lfloor G_{i,q}(x_i+z_i)\rfloor$. If the labels differ, these
  two starts fail to have a counted merger through $\lfloor R/4\rfloor$.
  The error is bounded by twice this test. The corresponding
  shifts relative to $\lfloor G_{i,q}x_i\rfloor$ are bounded by
  $2^{n^{1/16}}$ for large R, periodic as required. Set the
  endpoint shift to zero off the weighted event. On each unit
  cell in the period the actual endpoint is constant when used,
  and the other floors each change at most once. These shifts and
  weights meet the piece and variation limits of Weighted. Their
  event weights sum in mean to at most one.
* For each i there is a single majorant of
  $|Z_{i,q}(x_i+z_i)-P_i(x_i+z_i)|$ **for all retained q** by a sum
  or integral of pair tests with total coefficients $O(\sqrt n\log R)$,
  except for a uniform $O_A(R^{-A})$ error and a negligible set
  for the actual clipped choice. In this assertion about all q,
  restrict q to $|q-n|\le\sqrt n\log R$ and allow the omitted
  choices at their actual or ideal probability cost, by Prefix (4).
  Indeed compare any two retained counts by telescoping adjacent
  differences $\Delta_{i,q}$ across this entire range. Each
  difference is bounded by a bounded sum of pair tests at q and
  $q+1$ by Critical pair (5). Explicitly the ratio of successive
  gains is $3/2^j$ with $j=1$ or 2. A nearest odd integer w to
  $G_{i,q}(x_i+z_i)/2^{j-1}$ gives equal labels at $2^{j-1}w$
  and $(3w+1)/2$, both within four of the two floors. This gives
  the pair tests with bounded shifts. Take the union over all
  fixed shifts from $-4$ to 4 at each floor. This avoids requiring
  the choice of w itself to have the specified period. To compare with $P_i$ also
  include the ideal average, at each count, of a change in its
  argument by $w'\in[-W,W]$. This is one more pair test averaged
  over $w'$ and that count, since the terminal displacement is
  $O(2^{n^{1/32}})$. Again all floor shifts are periodic with
  at most a bounded number of jumps per unit cell. This argument
  also bounds $|Z_i-P_i|$ itself.

Whenever a negligible exceptional set is used we may first
remove it at the cost of the original bounded factors. The
majorants are then enlarged to the whole shell. All polynomial
numbers of terms against the $O_A(R^{-A})$ remainder in Weighted
are harmless. Products of one listed test in each variable
therefore have integral bounded by a constant times B times
the product of the weight means, up to this remainder. Thus
replacing both factors in the centered product costs
$$
                        O(B\sqrt n\log R)                       \tag{3}
$$
including the product of the two replacement errors. The bound
is uniform in z.

## 4. The remaining masks

Average $Y_1Y_2$ over z. Change $x+z$ back to x, at endpoint
and density cost $O(J2^{-R})$. In each factor use the exact
summation by parts
$$
  Z_{i,Q_i^*(x_i-z_i)}(x_i)-P_i(x_i)
     =(Z_i-P_i)(x_i)+
        \sum_{a\le q<b}S_{i,q}(x_i-z_i)\Delta_{i,q}(x_i).
$$
The constant term is the centered comparison product. The two
single sums have masks $K_J S_{1,q}$ or $K_{\lambda J}S_{2,q}$.
Their norms in $L^1$ sum to $O(1)$ by Prefix (3). Their absolute
values can be used as weights for the pair tests of the
corresponding difference, since the periods divide those for
the tests and the variation on the enlarged period is $O(2^{3n})$.
Using the second majorant of §3 at zero shift in the other
coordinate, Weighted bounds these sums too by (3).

For a double term use the absolute value of the mask
$$
          V_{qr}(x,y)=\frac1{2J}
          \int_{-J}^J S_{1,q}(x-z) S_{2,r}(y-\lambda z)\,dz .
$$
The variation bound follows again by translation and averaging
on the separate periods. The cost is
$O(B\sum_{q,r}\langle|V_{qr}|\rangle)$, with negligible remainder.
We show
$$
                    \sum_{q,r}\langle|V_{qr}|\rangle\ll n^{3/4}.          \tag{4}
$$
Use the product torus and first smooth both masks separately by
$K_{J_0}$ with $J_0=J/n^{100}$. Their smoothed contribution to the
left is $O(\log^2 n)$ by Prefix (3). The residual Fourier
multiplier on a pair of frequencies $\xi,\zeta$ is
$$
 m_J(\xi+\lambda\zeta)
       (1-m_{J_0}(\xi)m_{J_0}(\zeta)),\qquad
                 m_H(v)=\frac{\sin(2\pi H v)}{2\pi H v}
$$
with the continuous value at zero. It is $O(n^{-20})$ if
$\max(|\xi|,|\zeta|)\le n^{40}/J$ or
$|\xi+\lambda\zeta|\ge n^{20}/J$. Otherwise both frequencies
are nonzero and their absolute values agree up to an absolute
factor. For each fixed $\zeta$ sum the squared first-mask
coefficients on the bounded number of dyadic bands in this
range. By Prefix (2) their sum is $O(D_{1,q})$, where
$D_{1,q}=\|S_{1,q}(2\cdot)-S_{1,q}\|_1$. Parseval bounds the
residual $L^2$ norm by
$$
              O(\sqrt{D_{1,q}}\|S_{2,r}\|_2+n^{-20}).
$$
The sums of the two factors separately are $O(n^{1/4})$ and
$O(\sqrt n)$ by Prefix (1) and weighted Cauchy–Schwarz. This
proves (4). There is no summation over slopes.

Finally $B n^{3/4}\ll R^{-9/16}$ with, for example,
$\epsilon=1/64$. Combining (2)–(4) gives (1).
The gain comes from requiring **both** pair tests through the
long deadline in Weighted. A bound only on the short initial
grid would not suffice.
