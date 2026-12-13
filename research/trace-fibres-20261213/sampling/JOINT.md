# Clock increments after an arbitrarily long rational inverse word

**PROPOSED written theorem.** At every odd grid, the time through
the next k inverse gaps has, up to every inverse power of $\log k$,
the independent geometric sum law even jointly with the entire
word seen so far. The old word may be arbitrarily long. The grid
may change with k. This is a comparison of the **total** of the
new gaps, without comparing the whole list of gaps.

Use [VERTICAL](VERTICAL.md) and its inputs, including
[SIGNED](../angle/SIGNED.md), and write
$$
 X_D=\{a/D:a>0\text{ odd}\},\qquad
 \|h\|_D=\frac2D\sum_{y\in X_D}|h(y)|
$$
for every odd positive integer D. Keep the indicated denominator
even when a fraction reduces. Let $P_{k,t}$ be the operators of
VERTICAL, $P=\sum_t P_{1,t}$, $p_g=2^{-g}$ for $g\ge1$, and
$K_k=p^{*k}$ the independent geometric clock law, with $K_0$
at zero. Use the real density f of VERTICAL.

## 1. Distributional result

The law
$$
        \mathbf P_D(dy,d\omega)=\frac2D\sum_{y'\in X_D}
                f(y')\delta_{y'}(dy)\mathbb Q_{y'}(d\omega)
$$
has mass one. As there, $L_i$ is the raw date of the i-th one
in inverse order, $L_0=0$, and $W_s$ denotes the first s bits.
The main estimate is
$$
 \boxed{\displaystyle
       \sup_{D\text{ odd}}\sum_t
          \|P_{k,t}f-K_k(t)f\|_D\ll_A(\log(2+k))^{-A}.}            \tag{1}
$$
For every $d\ge0$ let $U=(y,W_{L_d})$. It follows that
$$
 \boxed{\displaystyle
 d_{\rm TV}\left(\mathcal L_{\mathbf P_D}(U,L_{d+k}-L_d),
                  \mathcal L_{\mathbf P_D}(U)\otimes K_k\right)
                       \ll_A(\log(2+k))^{-A}}                     \tag{2}
$$
uniformly in d,D. In particular an arbitrary test of the
**endpoint y and every previous inverse step** is allowed.

Recall why the grid enters. Under $k$ inverse gaps the
source x has denominator $3^kD$ and odd numerator, and each
such positive x occurs exactly once over y, times and words.
In forward order use the odd-to-odd map
$$
 S(v)=(3v+1)/2^{v_2(3v+1)}
$$
on positive rationals of odd denominator. Starting from an odd
numerator at $3^kD$, the denominator can be written at each
successive depth with one fewer power of three, and the
numerator stays odd. Conversely the inverse formulas of
VERTICAL give this unique path. Thus for nonnegative h
$$
           \sum_t\|P_{k,t}h\|_D=\|h\|_{3^kD},                   \tag{3}
$$
with upper bound for signed h. Also $Pf=f$, by expanding the
identity for f in VERTICAL over the initial inverse zeros,
whose remaining term goes to zero. Hence
$\|f\|_D=\|f\|_{3^kD}\to1$ by the Riemann sum. The inverse
source after d gaps has exactly the distribution of the root
under $\mathbf P_{3^dD}$. The conditional law thereafter is
(1) of VERTICAL at that new root. Integrating the sum-norm
error of the new clock proves (2) from (1).

## 2. Smooth starting laws

For a compactly supported bounded-variation probability
density $\phi$ on the positive half-line, zero elsewhere,
write $\phi_g(v)=\phi((2^gv-1)/3)/3$. Uniformly when the
support bound, supremum and total variation are at most
$r^C$, for $r\to\infty$ we have
$$
    \sup_{D\text{ odd}}\sum_t
       \left\|P_{r+1,t}\phi-
            \sum_{g\ge1}p_g P_{r,t-g}\phi\right\|_D
                       \ll_{A,C}r^{-A}.                          \tag{4}
$$
This is the estimate of VERTICAL (5) before selecting any
single y. In detail, apply SIGNED (1) to
$\phi_g-p_g\phi$ for $g\le C'\log r$. Its integral is zero.
The same proof applies for every odd D in the present grid
normalization. The real estimate is unchanged, the intermediate
mesh and the cost of an incomplete binary period decrease by
the extra factor in D, and the inverse identities hold with
that denominator. In particular the sum norm **over the grid**
costs no D factor. For larger g, use (3) with $D'=3^rD$.
The norm of $\phi_g$ on this grid is at most
$O(r^{2C}(2^{-g}+1/D'))$ and vanishes for
$2^g>C''r^C D'$. Hence the total tail, including $p_g\phi$,
is within the required bound on choosing $C'$ large.

For any one fixed $\phi$,
$$
            \sup_{D\text{ odd}}\|P^r\phi-f\|_D\ll_{A,\phi}r^{-A}.
                                                                    \tag{5}
$$
Indeed summing (4) without the time test makes the sequence
uniformly Cauchy with this rate. Any two fixed densities in
this class have the same limit on the grids by SIGNED (1)
applied to their difference. To identify the limit take a
fixed such density $\psi$ approximating f in real $L^1$.
By (3), $\|P^r\psi-f\|_D\le\|\psi-f\|_{3^rD}$, whose limit
is the real $L^1$ error uniformly in D. Use the continuity off
a countable set and the tail in VERTICAL. This proves (5).

## 3. Returning to the stationary input

All moments of a single gap are bounded uniformly in D and
the date of the gap. Indeed for the first gap
$$
   \mathbf P_D(L_1=g)=\frac2{3D}
       \sum_{a>0\text{ odd}} f((2^g a/D-1)/3)\ll 2^{-g}
$$
by the inverse-square bound and comparison of the decreasing
majorant with its integral. All later gaps use the same
calculation at the corresponding finer grid. In particular
$\mathbf E_D L_m^p\ll_p m^p$ for every fixed $p\ge1$ and
$m\ge1$ by the triangle inequality for the moment norm.

Use $\phi=1_{(0,1]}$, so $\phi\le C f$. Put
$m=\lfloor\sqrt{\log k}\rfloor$ and form the density
$\psi$ by normalizing
$$
                      \sum_{t\le m^2} P_{m,t}\phi .
$$
For large k its integral is $1+O_A(m^{-A})$ before
normalization by the geometric clock tails for the real
integral. The truncation cost in the grid norms is
$O_A(m^{-A})$ by comparison to $Cf$ and the moment bounds.
Thus by (5)
$$
          \psi\ll f,\qquad
          \sup_D\|\psi-f\|_D\ll_A(\log k)^{-A}.                  \tag{6}
$$
The support is contained in $(0,C(3/2)^m]$ by the gap maps.
The supremum and total variation are at most $C2^{m^2}$,
by summing the word probabilities times the density scale
$2^t3^{-m}$. Hence (4) can be used on this **same** density
for all $r\ge l=\lfloor k^{1/4}\rfloor$ up to k with fixed C
large enough.

Iterate (4) from l to k. Up to cost $O_A(k^{-A})$ in the
sum of grid norms, the k-row of $\psi$ is
$$
                       \sum_s K_{k-l}(t-s)P_{l,s}\psi .
$$
Uniformly in s the sum-norm distance between the translated
$K_{k-l}$ and $K_k$ is $O((s+2l)/\sqrt k)$. In fact a
unit shift costs twice the largest atom by unimodality,
which is $O(k^{-1/2})$ by the negative binomial formula and
the central binomial bound. Average the remaining shift
against $K_l$. By (6) and the first moment bound, replacing
the displayed kernel by $K_k(t)$ costs $O(l/\sqrt k)$.
Use (3) and (6) to replace $P^l\psi$ by f and the original
k-row of $\psi$ by that of f. This proves (1).

## 4. A moment estimate for use with several clocks

Write $D_k=L_k-2k$. For every fixed $p\ge1$,
$$
                  \|D_k\|_{L^p(\mathbf P_D)}\ll_p\sqrt k          \tag{7}
$$
with absolute uniformity over grids. Indeed by (3) for
the stationary input the last $r=\lfloor k/4\rfloor$
successive forward gaps from the inverse source $V_{L_k}$
have total $L_k-L_{k-r}$. The source has weights
$2 f(x)/(D3^k)$ on $X_{D3^k}$. As in VERTICAL §3, the
first k parities after the initial one have any given event
with probability at most a constant times its fair probability,
uniformly in D. The inverse-square bound on each unit real
interval gives the comparison by complete odd periods, with
$2^{k+1}\le D3^k$ for large k. Thus on $L_k-L_{k-r}\le k$
the centered difference has p-th moment $O_p(k^{p/2})$ by
the independent geometric bound. The omitted event has
probability $O(e^{-c k})$, so its cost is negligible by
Cauchy–Schwarz and the crude $2p$ moments above. This gives
$\|D_k-D_{k-r}\|_p\ll_p\sqrt k$ and summation along
$k\mapsto k-\lfloor k/4\rfloor$ down to bounded k gives (7).

For $1\le l\le k/2$ it follows that
$$
   |\mathbf E_D D_lD_k|\ll_A l+\sqrt{lk}(\log(2+k))^{-A}.          \tag{8}
$$
Apply (2) to $D_l(D_k-D_l)$, observing $D_l$ in the old
prefix. The independent comparison has expectation zero.
Under each law the second moment of the product is
$O(lk)$ by (7) with fourth powers. Integrating the product
against the absolute difference of laws by Cauchy–Schwarz
costs the square root of the sum norm times $O(\sqrt{lk})$.
Use twice the required exponent in (2) and add
$\mathbf E_D D_l^2\ll l$.
