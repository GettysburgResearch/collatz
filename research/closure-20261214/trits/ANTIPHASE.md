# The parity of the actual shortcut landing time

**PROPOSED written theorem, source-qualified.** A clock phase
changes sign at **every** shortcut step, even on halvings.
We give the corresponding affine pair limit, including its
constant. This supplies the reference law in [ONE](ONE.md).
The spectral argument is an adaptation of [ARCSINE][R],
[SPECTRUM][S], [ANGLES][G], [TWIST §3][T] and their inputs.
The last of these treats the number of **odd** steps. Here
the circle is replaced by antiperiodic functions to keep the
total elapsed time. We include a direct transport between
two heights using counted fusion, in place of the spectral
transport in [WALSH §1][W].

## 1. Statement

Let T be the shortcut, $|F|\le1$ on the positive integers,
$F(Tx)=-F(x)$ above a fixed cutoff, and suppose $|F|^2$
has ordinary mean q. For instance take
$$
       F(x)=\begin{cases}(-1)^{\tau_1(x)} & x\text{ reaches 1},\\
                              0 &\text{otherwise},
              \end{cases}
$$
with $\tau_1$ the first hitting time of 1. This F changes
sign even at 1, and q is the ordinary density of success.
Put $\gamma=\log_2 3,\ \mu=1-\gamma/2$. For real
$M\to\infty$ take y uniform on the real interval $[1,2)$.
For integers $k\ge0$ with $k/\sqrt M\to z$ we have
$$
 \boxed{\displaystyle
   \mathbb E F(\lfloor 2^M y\rfloor)
        \overline{F(\lfloor 2^M3^k y\rfloor)}
                    \longrightarrow q\,\operatorname{erfc}(\sqrt\mu\,z).}
                                                                    \tag{1}
$$
Thus the same coefficient as in [AFFINE][A] is obtained
with zero mean. Merely substituting F into the invariant
label statement would leave the sign changes unaccounted for.

## 2. Fixed frequencies and the angular law

First F has ordinary mean zero. Put
$U(t)=2^{-t}\sum_{1\le x\le2^t}F(x)$. Splitting into evens
and odds gives
$$
        U(t)=-\tfrac12 U(t-1)-\tfrac12 U(t-1+\gamma)+o(1).
$$
On odds remove the trit restriction on $Tx$ as in
[TWIST §2][T]. Indeed one can read F from the endpoint
after a prescribed number j of steps with the factor
$(-1)^j$, provided all initial states remain above the
cutoff. On intervals of length comparable to their distance
from zero use $j=\lfloor t/4\rfloor$ and the halving bound
as there, then remove an arbitrarily small initial segment.
The translated trit estimate in [SPECTRUM §1][S] suffices.

By boundedness of F, for $0\le h\le1$,
$|U(t+h)-U(t)|\ll h+2^{-t}$. Any sequence of translates
to plus infinity therefore has a further subsequence with a
continuous locally uniform limit W. This solves the homogeneous
equation. Iterating it m times and shifting the binomial
weights by one gives $W(v+\gamma)=W(v)$, since the common
factor $(-1)^m$ has modulus one and the weight difference in
sum norm tends to zero. The equation now gives
$W(v+1)=-W(v)$. The periods $2,\gamma$ are incommensurate,
so $W=0$. This proves the assertion. Hence
$$
         F_M(v)=F(\lfloor2^{M+v}\rfloor),\quad 0\le v<1,
$$
has fixed-frequency coefficients tending to zero by partial
summation, and $\|F_M\|_2^2\to q$.

Extend $F_M$ antiperiodically by $F_M(v+1)=-F_M(v)$, with
translations $U_w f(v)=f(v+w)$ on this space. Write
$R=U_\gamma$. The orthonormal basis on a unit interval is
$e^{2\pi i\ell v}$, $\ell\in\mathbb Z+1/2$. In this basis
the following weak limit holds, with $\operatorname{nint}$
denoting nearest integer:
$$
 \sum_{\ell\in\mathbb Z+1/2}|\widehat F_M(\ell)|^2
     \delta_{(\log_2|\ell|/M,\ \sqrt M(\ell\gamma-\operatorname{nint}(\ell\gamma)))}
        \ \Rightarrow\ q\,\mathcal L(X,Z).                        \tag{2}
$$
Here X is arcsine on $(0,1)$, and Z conditional on $X=x$ is
centered normal of variance $\mu^3/(2\pi^2(1-x))$.

We specify the changes in the cited proof, including the
stopping sign and its seam.

* Use smooth real band kernels $\psi$ of integral zero in
  [SPECTRUM §1][S]. Circle convolution is on antiperiodic
  functions. Its difference from the physical band
  $B_m(w)=\int\psi(u)F(\lfloor2^{w+2^{-m}u}\rfloor)\,du$
  at $w=M+v$ has support of length $O(2^{-m})$ at the
  seam and is bounded. By the same signed trit removal as
  above, [SPECTRUM (2)][S] has both coefficients $-1/2$.
  At physical width $2^{w-m}$ use the prescribed date in
  that proof, well inside the halving bound. Its
  superpolynomial error in $1+w-m$ is unchanged.
* Use $s=m+m^\delta$, $D=M-s$ and the stopped walk of
  [SPECTRUM §2][S]. If there have been j odd branches,
  the elapsed time at stopping is
  $t=\lfloor D+v+\gamma j\rfloor+1$ and the final height
  is $s-1+\{D+v+\gamma j\}$. Its sign is $(-1)^t$.
  Thus for $G_m(z)=h(z)B_m(s-1+z)$ on $[0,1)$ extended
  antiperiodically, the band approximation of (4) there
  becomes
  $$
             -U_D \sum_j p_D(j)R^j G_m .
  $$
  Indeed the extension contributes
  $(-1)^{\lfloor D+v+\gamma j\rfloor}$ and the remaining
  minus sign is constant. Here h is the first-passage
  factor and $p_D$ the Gaussian weights there. All absolute
  errors in (3)–(5) there are unchanged.
* The two bounds of [ANGLES (1)][G] hold with this R.
  Within each local family all joins use the same number
  of steps, so joined marks coincide by the sign rule.
  In the integral at translate $k\gamma$, the two branches
  in [ANGLES §2][G] acquire the factors
  $(-1)^{\lfloor k\gamma\rfloor+p}$, $p=0,1$, constant on
  the corresponding pieces. The proof bounds absolute
  values separately on each piece, including the short
  real average and expansion by distinct labels. This
  preserves also its power saving. Consequently the
  common-height comparisons [SPECTRUM (6)–(7)][S] and
  [ARCSINE (4)–(5)][R] hold verbatim with these unitaries
  and correlations. The constant sign in both factors
  cancels. The Gaussian coefficients and nonnegative
  reference weights are the same constructions, now on
  this orthonormal basis.
* Continuous resolution [ARCSINE (3)][R] applies since
  every basis frequency is nonzero and the multiplier
  calculation is identical at half integers. The upper
  endpoint argument in [ARCSINE §3][R] uses only a
  negligible seam and the bound on disagreement at an
  integer translation by counted fusion within a fixed
  fraction of the binary horizon. The sign rule gives
  equality there. At the lower endpoint the shift-average
  multiplier uses $\|\ell\gamma\|_{\mathbb R/\mathbb Z}$
  at half integers, so the argument of (7) there with
  [SPECTRUM (6)][S] applies. All bands through a fixed
  cutoff together have vanishing energy by the fixed
  coefficients above, Parseval and decay of the smooth
  multipliers. Thus each endpoint range of log width
  $\epsilon M$ has upper limiting energy $O(\sqrt\epsilon)$.
* Insert the total norm limit q in [ARCSINE (8)][R].
  The Abel inversion yields limiting band weights
  $q\,dx/(\pi\sqrt x)$. The translated inner products in
  (9) there consequently have the same limits with q
  replacing V. To see tightness directly, average their
  differences from the norm over integer translates
  $0\le k\le \lfloor\sqrt M/B\rfloor$. By (9) with
  constant test, the limit of the average tends to zero
  as $B\to\infty$, by continuity of its limiting function
  of $k/\sqrt M$ at zero. Uniformity on compact sets of
  that ratio follows by subsequences. On frequencies with
  $\sqrt M\|\ell\gamma\|\ge 4B$ the real part of the
  averaged multiplier is at most $1/2$ by a geometric
  sum. This is tightness and completes the characteristic
  function argument for (2).

In particular, for $K/\sqrt M\to z'$,
$$
          \langle F_M,R^K F_M\rangle
            \to q\,\operatorname{erfc}(\mu^{3/2}|z'|) .           \tag{3}
$$
This follows by the arcsine integral at the end of
[ARCSINE §5][R], or directly by (9) there.

## 3. Transport using the measured grade

Suppose $k/\sqrt M$ is bounded. Choose
$t=\operatorname{nint}(\gamma k/\mu)$,
$j_0=\lfloor t/2\rfloor$, $K=k+j_0$. We claim
$$
              \|F_{M+\gamma k}-R^K F_M\|_{L^2([0,1))}\to0 .       \tag{4}
$$
Take v uniform on $[0,1)$ and set $Y=2^{M+v}3^k$. The
first t parity bits of $\lfloor Y\rfloor$ are fair up to
exponentially small total variation error. Indeed the log
weight on this octave has supremum and variation
$O(2^{-M}3^{-k})$ in physical coordinates and $t=O(\sqrt M)$.
Hence $j=Q_t(\lfloor Y\rfloor)$ differs from $j_0$ by at
most $a=\lceil M^{1/3}\rceil$ with probability tending
to one. Also
$$
          |T^t\lfloor Y\rfloor-3^j2^{-t}Y|\le M^4
$$
with probability tending to one. For the affine residual
from the integer use the contracting half-moment in
[MIXED (1)][B] under fair parities. For the rounding term
$3^j2^{-t}$ the same half-moment is bounded, since
$\tfrac12(2^{-1/2}+(3/2)^{1/2})<1$.

Put $l=\max(0,j_0-a)$ and $w=\lfloor3^l2^{-t}Y\rfloor$.
On this event both $T^t\lfloor Y\rfloor$ and
$\lfloor 3^{j_0}2^{-t}Y\rfloor$ belong to the family
$$
        3^d w+b,\quad 0\le d\le 2a,\quad |b|\le M^4+3^{2a}+1 .
$$
Its exponent range and logarithm of the total half-moment
weight at center zero are $O(a+\log M)$. The input w
has log size $M+O(a+1)$ and its first $\lfloor M/4\rfloor$
bits are fair up to exponentially small error by the same
log weight estimate. Thus [MIXED (1)][B] gives simultaneous
fusion by this date with probability tending to one. The
states stay above the defect cutoff by the halving bound.
This argument does not condition the fair tape on the grade
j. It uses all the indicated arms at once. We obtain
$$
 F(\lfloor Y\rfloor)
       =(-1)^t F(\lfloor2^{M+v+\gamma K-t}\rfloor)
$$
except on a set of probability tending to zero.

Since $\gamma K-t=O(1)$, the right hand side equals
$R^K F_M(v)$ up to $o(1)$ in mean square. In detail, the
integer shift to return $v+\gamma K-t$ to $[0,1)$ is
bounded. Each doubling changes the sign except for a
possible unit rounding displacement, which costs $o(1)$
in probability by additive counted fusion on a high octave
as in §2. The argument for a downward shift is the same
after changing the variable. The factors of $-1$ combine
to give $(-1)^{\lfloor v+\gamma K\rfloor}$ as required.
This proves (4).

Finally $F_M\overline{R^K F_M}$ is periodic and is
asymptotically invariant in $L^1$ under the ordinary
rotation by $\gamma$, since $\|R F_M-F_M\|_2\to0$ by (3).
Thus its integral against $(\ln 2)2^v$ differs by $o(1)$
from its unweighted integral. Average the weight over a
fixed number of rotations then use irrational rotation
equidistribution for this bounded Riemann integrable
weight. Applying (3),(4) with $K/\sqrt M\to z/\mu$
proves (1).

[R]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[G]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[T]: https://github.com/GettysburgResearch/collatz/blob/804b0170ac090082ec214586bd2674dacc4f116f/research/trace-fibres-20261213/sampling/TWIST.md
[W]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/WALSH.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md

