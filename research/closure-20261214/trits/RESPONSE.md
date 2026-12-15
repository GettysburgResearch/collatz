# Uniform response to the sign of the first unread digit

**PROPOSED written theorem, source-qualified.** A signed binary
block removes the need for the polynomial separation of scales
in [BRIDGE](BRIDGE.md). We give an absolutely controlled series
of rows for its first-trit coefficient. Every row uses **ordinary
or rational arguments near a specified center**. The error is
uniform in the center and in every terminal test, including
individual future parity bits.

We use [BRIDGE §§1–2](BRIDGE.md) with
[FIBRES (3)](../coordinator/FIBRES.md),
[SLIDING (2)][S], and [NOMINAL (1)][N] for the identification
on invariant labels. The sign of the block also determines the
cancellation in the series. We keep this sign before performing
any estimates.

## 1. A test and its limiting operator

Use the shortcut T at two, including positive rationals of
denominator a power of three. Take positive integers d and a,
$h=2d$, $H=2^h$, $b_d=2^{-h}\binom h d$. As v runs uniformly
over $0\le v<H$, put $m=aH+v$. Use
$$
  \psi=\mathbf1_{[0,1/2)}-\mathbf1_{[1/2,1)},\qquad
  \chi(x)=3\mathbf1_{x\equiv0\bmod3}-1,\qquad
  \chi_2(x)=3\mathbf1_{x\equiv2\bmod3}-1.
$$
For any complex test g of modulus at most one on the indicated
positive rationals, set
$$
     B_d(g,a)= b_d^{-1}
          \mathbb E_v\ \chi(m)\psi(v/H)\,g(T^h(m/3^d)).
$$
Then for every $\epsilon>0$,
$$
 \boxed{\displaystyle
          B_d(g,a)=\mathcal B(g,a)+O_\epsilon(d^{-1/2+\epsilon})}
                                                                    \tag{1}
$$
with no growth condition on a or dependence on g in the error.

Here is the series for $\mathcal B$. With f the real stationary
density of [BRIDGE](BRIDGE.md), set
$$
 \begin{split}
      f_+(z)&=\tfrac23 f((2z-1)/3),\\
      p_b&=\int_0^1 f_+(b-t)\,dt,\qquad
      w_{0,b}=\int_0^1\psi(t)f_+(b-t)\,dt,\\
      w_{r,b}&=3^{-r}\int_0^1\psi(t)f((b-t)/3^r)\,dt
                                                 \quad(r\ge1).
 \end{split}
$$
Use positive integer b throughout. The operator is the sum
of the following rows:
$$
 \begin{aligned}
  L_r(g,a)&=\sum_b w_{r,b}\chi(a+b)\,
                          g((a+b)/3^r), &&r\ge1,\\
  D_0(g,a)&=\tfrac12\sum_b w_{0,b}\chi_2(a+b)\,g(a+b),\\
  D_l(g,a)&=\tfrac12\sum_b p_b\, 2^{-l}
      \sum_{j=0}^{2^l-1}\psi(j/2^l)
           \chi_2(y)\,g(T^l y),\quad y=2^l a+b+j, &&l\ge1 .
 \end{aligned}                                                     \tag{2}
$$
Every row has magnitude $O_A((1+l)^{-A})$ or
$O_A((1+r)^{-A})$ for each A, uniformly. In the $L_r$ rows
the same holds with absolute values on individual summands.
In the $D_l$ rows first sum the signed j block. The full
operator vanishes on constants. These facts also give a
pointwise $O(1)$ bound in (1).

If F is a bounded ordinary invariant label, take its extension
to the rational inputs by first integer landing. Define
$P_F$ as in [WAVELETS](WAVELETS.md) and now put
$\widetilde Q_F(x)=xP_F(\log_2 x)$. Then
$$
 \boxed{\displaystyle
 \mathcal B(F,a)=2\widetilde Q_F(a+1/2)
                      -\widetilde Q_F(a)-\widetilde Q_F(a+1).}    \tag{3}
$$
The argument of P here has no factor three.

## 2. One count, with sum-norm control on the real offset

Use the densities $p_{j,k}^*$ of the intercept R with exactly
k odd bits among the first j outside-first bits as in
[BRIDGE §1](BRIDGE.md), distinguishing them from $p_b$ above.
With $K_j(k)=2^{-j}\binom jk$ and out-of-range values zero,
$$
 \sup_k\|p_{j,k}^*-K_j(k)f\|_1\ll(1+j)^{-1}.                       \tag{4}
$$
Indeed in the last convolution of that proof take the supremum
in count. A translate of the binomial kernel $K_{j-i}$ by
at most i differs in supremum by $O(i/(1+j-i))$ from the
unshifted one. This follows by Fourier inversion on a period,
bounding the integrand by
$C i|t|\exp(-c(j-i)t^2)$ on $[-\pi,\pi]$.
The input errors in that proof have sum norm smaller than
every power of $1/i$ and count support $[0,i]$. Summing
proves (4). We also have, as used there,
$$
 \sup_{|u|\le2^{-s}}\sum_k
           \|p_{j,k}^*(\cdot+u)-p_{j,k}^*\|_1
                            \ll_A (1+s)^{-A},                     \tag{5}
$$
including $j=0$ for the full density.

## 3. Fewer than d odd departures

With $q=Q_h(m/3^d)<d$ put $r=d-q$.
As in [BRIDGE (6)](BRIDGE.md) the terminal numerator is
$a+b$ with $b=\lceil 3^r R_h\rceil$, where $R_h$ is the
finite affine intercept in the reversed parity word.
Also $\chi(m)=\chi(a+b)$ and, crucially,
$$
                     v/H=b-3^r R_h .
$$
We may replace $R_h$ by R in the ceiling and in this last
sign test with exponentially small cost. Use the same
argument as BRIDGE, adding the half-cell boundaries to
the small exceptional neighborhoods. In particular the
zero boundary can be discarded. The normalized contribution
is therefore the sum of the $L_r$ expressions with
$p_{h,d-r}^*/b_d$ in place of f.

Fix $0<\eta<1/8$. For $r\le d^\eta$, (4) gives a total
error $O(d^{-1/2+\eta})$ on replacing these densities by
$K_h(d-r)f/b_d$. One may then drop the ratio, since its
distance from one is $O(r^2/d)$, and the absolute weight
sums with f decrease rapidly. For the latter assertion,
each signed integral on a ceiling cell is the difference
of integrals on its two halves. Summing absolute values
over b is bounded by the translation modulus at
$1/(2\cdot3^r)$ by disjointness of the halves. Thus (5)
gives the rapid bound. It applies as well to
$p_{h,d-r}^*$, so the total tail past $d^\eta$ costs
less than every power of $1/d$, even after normalization.

## 4. At or beyond clearance

Suppose the d-th odd departure occurs on step $h-l$,
$0\le l\le d$. Conditional on the prefix through this step,
let $v_0$ be the residue of v modulo $2^{h-l}$,
$j=(v-v_0)/2^{h-l}$. Then j is uniform on $0\le j<2^l$.
With the prefix intercept $R_{h-l}$ the new integer is
$$
  y=2^l a+j+b,\qquad b=\lceil R_{h-l}\rceil,\qquad
                  v_0/2^{h-l}=b-R_{h-l}.
$$
This follows by integrality just as in §3. The trit weight
is $\chi_2(y)$ by BRIDGE §2 and the terminal mark is
$g(T^l y)$. For $l\ge1$ the sign $\psi(v/H)$ is exactly
$\psi(j/2^l)$. Thus conditionally, for every b,
the signed j average is $O_A((1+l)^{-A})$ by
[SLIDING (2)][S] at modulus three, date l and length
$2^{l-1}$ on each half. This proves the high-row bound in
(2), as $\sum_b p_b=1$. The probability of the specified
clearance step is at most $C b_d$. Consequently the tail
past $l>d^\eta$ again has arbitrary power decay.

For $l\le d^\eta$ the prefix has final bit one and
$d-1$ preceding odd bits. Replace its intercept by
$(3R+1)/2$, retaining the count of the preceding $h-l-1$
bits and using the independent last bit with weight $1/2$.
The ceiling and half-cell sign errors are exponentially small
by the same coupling as in §3. For $l=0$ the sign is
$\psi(b-(3R+1)/2)$, producing exactly the signed density in
$w_{0,b}$. Apply (4) through $h-l-1$ bits. This gives
$O(d^{-1/2+\eta})$ total normalized error. The remaining
factor before the half weight is
$$
         K_{h-l-1}(d-1)/b_d=1+O((1+l)^2/d).
$$
For instance at $l=0$ the ratio is one, and decreasing
the number of trials by one changes it by a relative
$O((1+l)/d)$ on this range. The coefficient error is
summable using the high-row bound. This proves (1) with
$\eta<\epsilon$. The constant test gives zero in the limit
by summing a mean-zero three-periodic function on the two
halves of the original block.

## 5. Invariant identification

At a fixed positive real t use the initial interval of
numerators through $t\,2^{2d}$ and put
$N=2d+\log_2 t$. Invariance identifies the eventual mark
in [NOMINAL (1)][N] with $F(T^{2d}(m/3^d))$. That formula
in its bounded invariant version [HARMONICS][H] gives
$$
 \frac1{2^{2d}b_d}\sum_{1\le m\le t2^{2d}}
             \chi(m)F(m/3^d)\longrightarrow tP_F(\log_2 t).
$$
Indeed the Gaussian coefficient at zero divided by $b_d$
tends to one and the stationary first-hit term is absent.
Subtract these limits at $a,a+1/2,a+1$ with weights
$-1,2,-1$, respectively. Endpoint conventions change the
sum negligibly. This proves (3) at each a. The uniform
error for moving a comes from §§2–4, not from uniform
subtraction of the initial-interval theorem.

[S]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md
[N]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/NOMINAL.md
[H]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/HARMONICS.md
