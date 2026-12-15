# A universal two-arm coefficient for arbitrary late observations

**PROPOSED written theorem, source-qualified.** The universal
coefficient in [WINDOW §2](WINDOW.md) extends to bounded terminal
observations changing at each scale, including individual parity
bits. These can be far from invariant on each component. We
obtain a formula from the two surviving effective grades at a
fixed fraction of the binary input length. A consequence is
a criterion using only **two specified parity bits** in
[TWO.md](TWO.md).

Use the shortcut T and $\mu=1-\gamma/2$ with $\gamma=\log_2 3$.
Our inputs are [CUTS (2),(6)–(8)][C], the
[coalescing grade limit][G], the spacing comparison in
[AFFINE §§1–2][A], and their dependencies. The universality
here concerns simultaneous observations at a common future
date. The test need not have any limiting distribution.

## 1. Statement

Let $L=\lfloor cn\rfloor$, $c\ge 1/\mu$ fixed, and let
$H_n$ have modulus at most one on the positive integers.
Write $g_n(X)=H_n(T^L X)$. Put $s=\lfloor n/2\rfloor$,
$k_n(u)=\lfloor s/2+u\sqrt n\rfloor$. For w uniform on
$[2^{n-s},2^{n+1-s})\cap\mathbb Z$ form the tests
$$
 U_n(u)=H_n\left(T^{L-s}(3^{k_n(u)}w)\right),
 \qquad D_n(u,v)=\mathbb E|U_n(u)-U_n(v)|^2 .
$$
Use the same w for both arguments. For any fixed compact set of
u the grades are nonnegative for all large n. The kernels
$D_n$ are precompact for locally uniform convergence, with
continuous subsequential limits D. Fix any such subsequence.

For two fixed arms $X_i=3^{d_i}a+e_i$, $d_i\ge0$ integral and
$e_i\in\mathbb Z$, let $h_{12}$ be their two-arm potential in
[ROUGH (2)](ROUGH.md), the limiting expected absolute gap of
their effective grades on a fair binary tape. If a is uniform
on $[2^n,2^{n+1})\cap\mathbb Z$, then along the subsequence
$$
 \boxed{\displaystyle
     \sqrt n\,\mathbb E |g_n(X_1)-g_n(X_2)|^2
                         \longrightarrow h_{12}\,\Lambda(D),}
                                                                    \tag{1}
$$
where, with $\phi_t$ the centered normal density of variance
$t/4$,
$$
 \Lambda(D)=8\int_{u<v}(v-u)\phi_{1/2}(u)\phi_{1/2}(v)
                                            D(u,v)\,du\,dv .       \tag{2}
$$
In particular $\Lambda(D)\ge0$ and it vanishes exactly when
$D\equiv0$. The upper bound is absolute. In (1) one may instead
take any fixed initial date $t_0\ge0$, time remaining $L-t_0$
in the definition of $g_n$, and a uniform on
$$
        [2^{n-t_0}/b,\ 2^{n+1-t_0}/b)\cap\mathbb Z,
                       \qquad b=1\text{ or }3 .                   \tag{3}
$$
Keep the same kernel, the same h for the displayed arms in
that variable a, and the same normalization. Endpoint changes
by bounded amounts have no effect.

The kernel also describes the original signed block. Extend
$H_n$ arbitrarily with the same bound to positive rationals
of denominator a power of three, and use the same T on them.
With the original a and $g_n=H_n\circ T^L$ and the notation
of [RESPONSE (1)–(2)](RESPONSE.md), if there is a nonconstant
binary invariant label, then
$$
 \boxed{\displaystyle
   \sqrt n\,\mathbb E_a |B_n(g_n,a)|^2\ \longrightarrow\
       \frac{\beta}{4\sqrt{\mu/\pi}}\,\Lambda(D) .}                \tag{4}
$$
Here $\beta>0$ is the coefficient in [WINDOW (3)](WINDOW.md).
Without this hypothesis the left side stays bounded and tends
to zero if $D=0$. The hypothesis lets us identify the coefficient
and know strict positivity by the earlier invariant calculation.

## 2. Removing the intercept at the middle cut

First, if $u,u'$ stay bounded and $|u-u'|\to0$, then
$\Pr(U_n(u)\ne U_n(u'))\to0$. Use the initial $n-s$ fair bits
of w and normalize both inputs by taking the smaller grade's
input as a fresh Haar variable at two. Their grade difference
is $o(\sqrt n)$, so the coalescing limit [G, (1)][G] gives
counted fusion with probability tending to one by time
$\lfloor n/4\rfloor$. Counted fusion is equality of affine
functions of the unread tape, including their grades.
Since the remaining time suffices, this proves the assertion.
It implies the kernel compactness, by boundedness and diagonal
selection on rationals followed by this sequential modulus.
Every limiting D is symmetric, nonnegative and zero on the
diagonal.

We need the following uniform comparison at time s. Suppose
$g_i=s/2+O(\sqrt n)$ are integer grades, $0\le\theta\le1$
and $c_i$ are integers with
$|c_i-3^{g_i}\theta|\le n^{12}$. Take w uniform on
$[2^{n-s}/b,2^{n+1-s}/b)\cap\mathbb Z$, with the same choice
of b as in (3). Then for $u_i=(g_i-s/2)/\sqrt n$,
$$
 \mathbb E \left|
  H_n(T^{L-s}(3^{g_1}w+c_1))-
  H_n(T^{L-s}(3^{g_2}w+c_2))\right|^2
                      =D_n(u_1,u_2)+o(1) .                       \tag{5}
$$
The error is uniform on any fixed bounded range of the
normalized grades, including bounded endpoint adjustments.

Here are the details of the spacing removal needed in (5).
Sort so $g_1\le g_2$ and take $d=g_2-g_1$. After normalizing
the lower intercept modulo $3^{g_1}$ with a bounded endpoint
adjustment, the second state equals $3^d$ times the first plus
an integer e with $|e|\le 2n^{12}3^d$. Put
$M=\lfloor2^{n-s}/b\rfloor$, $A=3^{g_1}$. Compare with X
uniform over **all** integers in $[AM,2AM)$ and second arm
$3^d X+e$.

The proof of [AFFINE §2][A] gives this comparison with $o(1)$
error for our bounded test of the two terminals. To specify
why it applies, use the cut j there at
$$
      j=\frac{\log_2 A+\tfrac12\log_2 M}{\mu}+o(n)
                  =\frac{\gamma+1}{4\mu}n+o(n).
$$
One can take a fixed limiting ratio to $\log_2 M$ as in that
proof. Its normalized grade rectangles and (2) there use
only the starts and the grades. Within each rectangle the
two true states belong with high probability to the families
of that proof. The mixed family estimate there makes all
states in each family coalesce with its representative within
$\lfloor(\log_2 M)/5\rfloor$ more steps outside cells of total
relative measure $O(\epsilon)+o(1)$ for mesh $\epsilon$.
This uses the event of equality of physical states on the
fresh binary input. It implies equality of the terminal tests
because
$$
           j+\lfloor(\log_2 M)/5\rfloor<L-s
$$
for all large n, with linear slack even at $c=1/\mu$.
The test on each representative is now $H_n$ applied after
$L-s-j$ steps. Thus the same replacement by a bounded test of
the cell index and the same rectangle summation give the
comparison. The invariance argument for labels in AFFINE is
unnecessary here. This only invokes the removal of the spacing,
without using the invariant-label correlation of AFFINE §3.

On the full interval remove e at cost $o(1)$, by counted
synchronization for an offset of log size $O(\sqrt n+\log n)$
as at the start of [AFFINE §3][A]. The first $\lfloor n/5\rfloor$
bits of $3^d X$ are fair up to exponentially small error.
Comparing now with the definition of $D_n$ by the same
spacing removal, for $b=3$ simply use grades $g_i-1$ and
cofactor length $2^{n-s}$ there. The full integer intervals
then agree up to relative $o(1)$, and the changes in the kernel
arguments are $O(1/\sqrt n)$. The sequential modulus proves
(5). Uniformity follows by applying the proof to any sequence
of the data, taking convergent normalized grades on further
subsequences if needed.


## 3. Entering the macroscopic grade range

On the common fresh tape from (3), let $G_i(j)$ denote the
effective grade at absolute date j, starting at
$G_i(t_0)=d_i$. Let $A_j$ be the event that the arms have
yet to fuse at j. Define $Y_i(j)=G_i(j)-j/2$. For estimates
through date s we may use a Haar tape with an exponentially
small error. For fixed arms and fixed $t_0$ we have
$$
 \Pr(A_j)\ll(1+j)^{-1/2},\qquad
   \mathbb E\,[\mathbf1_{A_j}(|Y_1(j)|^2+|Y_2(j)|^2)]
                                             \ll\sqrt{1+j}.       \tag{6}
$$
The first estimate is [CUTS (6)][C]. For the second, sum
centered increments over doubled intervals, starting with a
bounded initial interval and clipping the last one at j.
On $[r,r']$ with $r'\le2r$, conditional on the prefix at r
the second moment of each centered increment is $(r'-r)/4$.
Since $A_j\subseteq A_r$, the restricted $L^2$ norm of
this increment is $O(r^{1/4})$. Sum geometrically and
square. This also bounds deviations of the grade **center**,
which a bound for the gap alone would leave uncontrolled.

At s, writing the variable in (3) as $a=r+2^{s-t_0}w$,
the two states are $3^{G_i(s)}w+c_i$ with residuals as in
(5) for $\theta=r/2^{s-t_0}$, except at a cost $o(n^{-1/2})$
by [CUTS (6)][C] and Markov's inequality. Conditional on the
prefix, w has the range used in (5) up to bounded endpoints.
Apply (5) on $A_s$ with $|Y_i(s)|\le R\sqrt n$. The rest
of $A_s$ costs $O(R^{-2}/\sqrt n)$ by (6), and on fusion the
difference is exactly zero. Thus along our subsequence the
left side of (1), up to $o(1)$, is
$$
              \sqrt n\,\mathbb E
              D(Y_1(s)/\sqrt n,Y_2(s)/\sqrt n).                  \tag{7}
$$
Here we used (6), locally uniform convergence, $D(u,u)=0$
and then $R\to\infty$. The scaled expectation in (7) may
be taken on Haar input.

Fix $0<\delta<1/4$ and $m=\lfloor\delta n\rfloor$.
Let $K_t(x,y)$ be the expectation of D after time t for
two coalescing Brownian motions starting at $x,y$, each of
variance rate $1/4$. Expression (7) is equal to
$$
          \sqrt n\,\mathbb E K_{1/2-\delta}
                   (Y_1(m)/\sqrt n,Y_2(m)/\sqrt n)+o_\delta(1).
                                                                    \tag{8}
$$
Indeed on $A_m$ truncate to a fixed compact set in the two
scaled grades and to residuals bounded by $n^{12}$, as above.
Normalize at m using the state of lesser grade as a common
Haar input. The upper state is a power of three times that
input plus an integer of log size $O_R(\sqrt n+\log n)$ by
the common-center residual bound. The conditional convergence
of the two normalized grades through s follows from [G][G],
uniformly by subsequences on this compact range. The absolute
center lost in normalizing is restored by adding the initial
lower centered grade. Since D is bounded continuous and
$\sqrt n\Pr(A_m)=O_\delta(1)$, the error tends to zero after
scaling. Remove the truncation by (6) and the residual estimate.
On the complement of $A_m$ both expressions vanish.

For $x\le y$ the reflection principle and the zero diagonal give
$$
 K_t(x,y)=\int_{u<v}D(u,v)
      [\phi_t(u-x)\phi_t(v-y)-\phi_t(v-x)\phi_t(u-y)]\,du\,dv .
$$
The integral defining this function on the half-plane extends
smoothly across $x=y$, with bounded second derivatives uniformly
for $1/4\le t\le1/2$ by integrability of the Gaussian derivatives.
At $(0,0)$ it vanishes, with y derivative
$$
      \lambda_t=\frac4t\int_{u<v}(v-u)
                     \phi_t(u)\phi_t(v)D(u,v)\,du\,dv
$$
and x derivative $-\lambda_t$. By symmetry of the expectation,
on the entire plane
$$
             K_t(x,y)=\lambda_t|y-x|+O(x^2+y^2).
$$
Use this only on $A_m$ in (8). The remainder after scaling
is $O(\sqrt\delta)+o(1)$ by (6). The leading term is
$\lambda_{1/2-\delta}\mathbb E|G_2(m)-G_1(m)|$, which tends to
$\lambda_{1/2-\delta}h_{12}$ by [CUTS (2)][C].
Now send $\delta\downarrow0$. This proves (1) and (2).

## 4. From pairs to the signed block

Use the rows (2) of [RESPONSE](RESPONSE.md) with $g_n$ in
place of the invariant mark and subtract $g_n(a)$ in each
summand. The sum over all rows is unchanged. For each argument
of cost B as in [WINDOW §2](WINDOW.md) one has
$$
        \mathbb E |g_n(X)-g_n(a)|\ll B/\sqrt n
$$
by counted fusion through $\lfloor n/2\rfloor$, using the
denominator clearance argument of [ENERGY §2](ENERGY.md).
On fusion the two observations at the same later date agree.
The argument of [WINDOW §2](WINDOW.md) and [ENERGY (8)](ENERGY.md)
therefore gives arbitrarily accurate finite truncations in
$n^{1/4}\|\cdot\|_2$, uniformly for large n. This uses the
uniform signed row bounds of RESPONSE, which hold for all
these marks. The replacement of $B_n$ by the infinite series
costs $o(1)$ in that norm by [RESPONSE (1)](RESPONSE.md).

On a fixed finite truncation condition on $a\bmod3$, writing
$a=3v+z$. Coefficients are now fixed. In each pair stop at
the maximum of the denominator clearance dates as in
[ENERGY §2](ENERGY.md). On every fixed stopping prefix of
length $t_0$ the remaining variable has range (3) with
$b=3$ up to bounded endpoints, and the arms are integral.
Apply (1) under this conditioning. Denominator clearance has
an exponential tail for the fixed pair. To remove a truncation
of the stopping date, use $O((B_1+B_2+t_0)/\sqrt n)$ for
nonfusion conditional on the stopping prefix for $t_0\le n/4$,
as in [ENERGY §2](ENERGY.md), and the exponential tail above
$n/4$. Therefore all pair coefficients in the truncation
are those of [WINDOW §2](WINDOW.md) with the factor
$4V\sqrt{\mu/\pi}$ replaced by $\Lambda(D)$, where V was the
variance there. This step uses the **same** two-arm potentials
after every fixed prefix.

Expand the squared modulus by the zero-sum coefficient identity
[ENERGY (9)](ENERGY.md), valid also for complex tests since
the coefficients are real. Remove the finite truncations. If
a nonconstant binary invariant label exists, [WINDOW (3)](WINDOW.md)
identifies the common multiplier and yields (4). Its proof
uses only the existence of such a label to identify the
positive coefficient via [ENERGY](ENERGY.md). Without one,
the scaled norm bound and the conclusion when $D=0$ follow
already from the truncations.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md

