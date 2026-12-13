# Uniform phase sampling with a long recorded suffix

**PROPOSED written result.** This is the source comparison for the
decoding law of [CAPACITY](CAPACITY.md). It keeps a growing number
of exact raw steps before a fixed ordinary visit. We use the one-trit
estimate of [PR 237, TAO (1)][T] and [PR 230, COALESCENCE][C] with
their stated dependencies. The uniform mean argument follows the
ordinary size recurrences of [PR 215, untrimmed energy (3)][U]
and [PR 215, smooth source][S]. Here a compactness and integration
argument suffices for sharp intervals. No rate is claimed.

Write $T(2v)=v$, $T(2v+1)=3v+2$. For a fixed positive odd integer b
prime to three write $x\to b$ for eventual visitation. On that set
let $l(x),q(x)$ be the raw time and odd count before the first visit.
With $\gamma=\log_2 3$, set $\mu=1-\gamma/2$ and
$$
  z(x)=\{\log_2 x+\gamma q(x)-l(x)\}\in\mathbb R/\mathbb Z,\qquad
  Y_h(x)=T^{l(x)-h}x\quad (0\le h\le l(x)).
$$
Thus z is the log residual reduced modulo one. The integer $Y_h$
determines the entire final h-step segment, including its order.
Let $d>0$ be the ordinary hit density, as in [PR 230, MAXWELL][M].
One can also use the prefix mean argument below for existence
and [TAO (2)][T] for positivity when $b\ge3$. At 1 use the target 5,
which reaches 1.

## 1. Uniform means for approximately invariant tests

For each $D\ge1$ allow any bounded real test $|f|\le1$ on the
positive integers satisfying
$$
             |f(y)-f(Ty)|\le C D/y\qquad(y>D).                     \tag{1}
$$
For every fixed C these tests have ordinary means $p_f$ and
$$
   \lim_{K\to\infty}\sup_{D,f,\ X\ge KD}
              \left|X^{-1}\sum_{x\le X} f(x)-p_f\right|=0.           \tag{2}
$$

To see the one-trit input, for large $L=X/D$ discard $y\le D\sqrt L$
in any initial interval of size comparable to X. In the remaining
range replace $f(y)$ by $f(T^t y)$ for
$t=\lfloor(\log_2 L)/4\rfloor$. The cost is $O_C(L^{-1/4})$
per retained value by the lower bound $T^i y\ge y/2^i$ and (1).
Partition into intervals of $\lfloor\sqrt L\rfloor$ consecutive
integers, discarding at most this many at the end. On each use
TAO (1) with the terminal test independent of the recorded odd
count. The time condition holds. Thus for every $A>0$ and
$X/2\le X'\le2X$,
$$
     \sum_{y\le X'}(3\mathbf1_{y\equiv2\ (3)}-1) f(y)
                   \ll_{A,C} X(1+\ln L)^{-A}.                     \tag{3}
$$

Put $a=\ln2,\ b'=\ln(3/2)$, and define
$$
 U(v)=\frac{\mathbf1_{v\ge0}}{D e^v}\sum_{x\le D e^v}f(x),\qquad
 R(v)=U(v)-\tfrac12 U(v-a)-\tfrac12 U(v+b').
$$
For $v\ge1$ replace $f(x)$ by $f(Tx)$ using (1), with total
normalized error $O_C((1+v)e^{-v})$. Even inputs halve and odd inputs
give precisely the residue class from (3) through
$3D e^v/2+O(1)$. Therefore $R(v)\ll_{A,C}(1+v)^{-A}$ uniformly.
The residual is bounded everywhere and vanishes below $-b'$.

For every sequence of tests and every $v_i\to\infty$, the translates
$U_i(v_i+\cdot)$ have a subsequence converging locally uniformly to
a bounded continuous function. Indeed on each fixed compact interval
the oscillation between arguments at distance $h\le1$ is
$O(h)+O(e^{-v_i})$, by counting and the change of divisor. Use
compactness on a countable dense set and the oscillation bound.
Every limit is the mean of its translates by $-a,b'$. Iteration
and comparison of binomial probabilities shifted by one imply
invariance by $a+b'$ since the sum of absolute changes tends to zero.
Then the mean equation gives invariance by a, so the limit is constant
by irrationality of $\ln3/\ln2$.

The constant is calibrated by the exact identity
$$
     2\int_{-\infty}^{v}R(s)\,ds=
       \int_{v-a}^v U(s)\,ds-\int_v^{v+b'}U(s)\,ds .
$$
The omitted integral above v tends to zero uniformly as $v\to\infty$.
Thus $U(v)-2\int R/(a-b')\to0$ uniformly, by applying the
subsequence argument to any putative exception. Since $a>b'$,
this proves existence and (2).

## 2. The inverse path experiment

At each fixed h use the ordinary limiting law conditional on
$x\to b$ of $(z(x),Y_h(x))$. Here the inputs with $l(x)<h$
are negligible, since $x\le 2^h b$ there. The limit exists by
(1)–(2) on tests Lipschitz in z, with arbitrary dependence on
$Y_h\le2^h b$. Indeed the phase changes under T by zero at
even inputs, and by $\log_2(1+1/(3x))$ at odd departures before
the hit. The suffix remains the same when $l(x)>h$.
Use uniform approximation on the compact circle to pass to continuous
tests. Consistency gives a law of $(Z,Y_0,Y_1,\ldots)$ with
$Y_0=b$, $T Y_{i+1}=Y_i$ and no earlier visit. This is the
ordinary first-hit inverse path with its phase. Only these
finite-dimensional definitions will be required.

Take $r=2^{-n}$, $m=n+n^{1/4}$, and any integer $h=h_n\ge0$ with
$$
                         \mu h/n\to\alpha<1.                      \tag{4}
$$
For $v$ uniform on $[0,1)$ set $x(v)=\lfloor 2^{m+v}\rfloor$.
On a hit with $l(x(v))\ge h$, use the phase
$$
                         z_m(v)=\{m+v+\gamma q(x(v))\}.
$$
**Claim.** Add independent noise uniform on $[0,r]$ to Z modulo
one. The joint law of this noisy phase and $Y_h$ differs in total
variation by $o(1)$ from the following experiment. Condition v
on the hit and $l(x(v))\ge h$, then return
$(z_m(v),Y_h(x(v)))$ with **no** added noise.

## 3. Proof of the comparison

First, under the log-uniform source, all but $o(1)$ mass of
the hits have $l(x(v))\ge h$ and $Y_h(x(v))\le D=2^n$.
The hit mass is $d+o(1)$ by ordinary density. On hits
$l(x(v))/m\to1/\mu$ in probability by [COALESCENCE §3][C].
For $0<\alpha<1$ use its precritical path convergence and
polynomial affine error in §1 up to a time strictly after
$(1-\alpha)m/\mu$ and strictly before $m/\mu$. They give
$$
                 \log_2 Y_h(x(v))/m=\alpha+o_{\Pr}(1)
$$
on hits by evaluating at the random date $l(x(v))-h$.
The linear part at each of these dates has exponential size,
so the polynomial additive error is negligible on log scale.
For $\alpha=0$ simply use $Y_h\le 2^h b$.

For tests $\varphi$ bounded by one and Lipschitz with constant
at most $2/r$ in the phase, define
$$
 f(x)=\mathbf1_{\{x\to b,\ l(x)\ge h,\ Y_h(x)\le D\}}
                             \varphi(z(x),Y_h(x)).
$$
The test is zero off its indicated domain. For large n it satisfies
(1) with an absolute constant and this D. Indeed at $l(x)=h$
and $x>D$ both values vanish, and otherwise use phase variation
and the unchanged suffix. Use (2) with $X=2^m$ and on every
initial interval through that octave, then partial summation for
the log-uniform weight. The cell rounding in v costs $O(2^{-m})$
in total for bounded tests. We obtain, uniformly in $\varphi$,
$$
        \mathbb E_v f(x(v))=
           d\,\mathbb E[\mathbf1_{Y_h\le D}\varphi(Z,Y_h)]+o(1).
$$
The identification for each fixed n follows from §2, where
the cutoff on the discrete coordinate is an allowed fixed test.
Taking $\varphi=1$ and using the preceding source bound shows
$\Pr(Y_h>D)=o(1)$ in the inverse law too. Thus both cutoffs
can be removed at cost $o(1)$. Replacing $z(x(v))$ by $z_m(v)$
costs $O(2^{n-m})$ uniformly. Apply this comparison to arbitrary
bounded tests averaged over the noise interval. This yields total
variation comparison with the finite experiment if **both**
phases have noise.

Finally the finite experiment changes by $o(1)$ in total variation
under phase displacements of absolute value at most r. Move v by
this displacement and discard the seam, of size at most r.
All perturbed arguments are within $O(1+2^{m-n})$ integers of
the unperturbed one. By [PR 222, mixed families (1)][F] they all
join with common grade by date $\lfloor\epsilon m\rfloor$ except
for $O_\epsilon((1+m-n)/\sqrt m)=o(1)$ probability. Here choose
$0<\epsilon<\min(1/3,(1-\alpha)/(2\mu))$. The Haar bound
transfers by complete binary periods, since the test uses only
that many bits and the underlying log-uniform integer weight is
bounded by a constant times $2^{-m}$. No path visits b by that
date by the halving bound. On hits the remaining time at merger
is at least h except on $o(1)$ mass by the hit clock just used.
Thus the suffix and total odd count agree, and the observed
phase changes by exactly the displacement. Averaging over these
displacements removes the finite noise. This proves the claim.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[U]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/UNTRIMMED_RENYI_ENERGY.md
[S]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/SMOOTH_SOURCE_CLOCK_GROUPS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
