# Removing the factor-three average in the parity Fourier test

**PROPOSED written theorem, source-qualified.** We give the
unaveraged profile of the one-sided parity test. Only escaping
components can supply a nonconstant term in the logarithmic
phase. We identify that term by ordinary orbit measures and
give a class of individual windows which would detect every
failure even with this term present. There is also a direct
relation to the onset in [SURFACE](SURFACE.md).

Use [PR 237, SIGNED §§1–6][S], in particular (3)–(8) and (11)
there, with the hypotheses in that note. For the positive starts
use [LOCAL (2)](../sampling/LOCAL.md) and its inputs. We use
the series representation in [PR 229, Profile (3)][P] for
the constants called $G_h$ there.

## 1. Profile on the logarithmic circle

Write $\gamma=\log_2 3$, $\alpha=1/\gamma$, $\nu=\ln2-\frac12\ln3$
and $\eta=\nu/\ln3=\alpha-\frac12$. Use the positive shortcut
map T with odd update $(3x+1)/2$ and even update $x/2$.
Let $(R,Z)$ be the simultaneous real and ternary series of SIGNED,
$e(x)=\exp(2\pi i x)$ and $\{\cdot\}_3$ the ternary fractional part.
For every odd integer h put
$$
 G_h=\sum_{l\in\mathbb Z}\mathbb E
            e\left(3^l hR/2-\{3^l hZ/2\}_3\right).
$$
Take $w\in C_c^\infty((0,\infty))$, nonnegative of integral one.
For integer $N\to\infty$ and $0\le b\le\gamma$ put
$$
 \begin{aligned}
 L_N(b)&=-\sum_{h\ {\rm odd}} G_h
                   \int w(v)e(hv2^{-N-b-1})\,dv,\\
 \rho(z)&=(\ln3)\sum_{q\in\mathbb Z}3^{z-q} w(3^{z-q}).
 \end{aligned}                                                    \tag{1}
$$
The latter function on the unit circle has mean one. We
study $L_N(b)$ at one specified b. The integral over all b
with probability normalization is the positive-side test
of SIGNED.

Use the ordinary component labels C of SURFACE, their
natural densities $p_C$ and stationary probabilities $\beta_C$.
Let $\sigma_C$ be the component part of the correction law of
LOCAL with all periodic sites as stopping set, grouping cycle
labels. Its mass is $p_C$. On an escaping component put
$$
 U(x)=\prod_{i\ge0}\frac{3T^ix}{3T^ix+(T^i x\bmod2)},\qquad
                   H(x)=x/U(x).
$$
Here $U$ is bounded below by an absolute positive constant
by the simple segment reciprocal estimate of LOCAL. Fix
one ordinary $o_C\in C$. Write $E_j(x)=2(T^jx\bmod2)-1$.

On a subsequence take simultaneous weak limits on the circle
for every escaping component,
$$
        \omega_C=\lim\frac1N\sum_{j<N}E_j(o_C)
                               \delta_{\log_3 T^j o_C\bmod1}.     \tag{2}
$$
These are finite signed measures. Such subsequences exist by
compactness, and a change of representative does not change
the limits since the paths eventually meet. In fact
$$
             |\omega_C|\le dz,\qquad m_C:=\omega_C(1)\ge2\alpha-1.
                                                                    \tag{3}
$$
In the mass notation $\omega_C(1)$ means integration of the
constant one. Indeed $H(T^j x)=3^{Q_j(x)}2^{-j}H(x)$, with
$Q_j$ the odd count, and $U(T^j x)\to1$. Thus the unsigned
orbit phases equidistribute by the irrational rotation
$-\alpha$. The lower bound follows from $H(T^j x)\ge1$.

On a cycle component with period P and q odd sites put
$m_C=2q/P-1$ and $\omega_C=m_C\,dz$. This is a definition
for cycles, not the signed distribution of their actual
heights. It has $m_C=0$ at the standard cycle and
$m_C\ge2/\log_2(10/3)-1>0$ at every other positive cycle.
Define
$$
        \Omega=\sum_C (\log_3)_*\sigma_C * \omega_C               \tag{4}
$$
with addition modulo one. Each variation is at most $p_C$.

**Theorem.** Along the subsequence above, uniformly in b,
$$
 \boxed{\displaystyle
   \frac{L_N(b)}N=
       \frac12\sum_C\beta_C m_C+
       \eta\int\rho((N+b)\alpha+z)\,d\Omega(z)+o(1).}             \tag{5}
$$
In particular if there are no escapes the limit is independent
of w and b, with the cycle means weighted by
$(\beta_C+2\eta p_C)/2$. At an arbitrary subsequential limit,
only the escape terms in (4) can cause variation with b.
There is no normality assumption on the parity sequence of an
escaping positive integer.

## 2. A finite signed boundary calculation

Retain the notation for the ordinary signed sums $A_j,D_j$ in
[SIGNED (6)][S], on the positive side. For clarity here
$$
 D_j(Y)=\sum_{x\ge1}E_j(x)\left[
       \tfrac32 1_{2x\equiv1\bmod3} w_Y(x-1/2)
                       -\tfrac12 w_Y(x)\right],
 \qquad w_Y(z)=Y^{-1}w(z/Y).
$$
By SIGNED (3)–(8) and (11), **before averaging in b**, one has
$$
  L_N(b)=\sum_{j<N}\sum_{x>0\ {\rm odd}} f(x) E_j(x)
        +\sum_{0\le j<N}\sum_{q\in\mathbb Z}D_j(2^{j-N-b}3^q)
        +o(N),                                                   \tag{6}
$$
with f the real stationary density. Indeed the unaveraged
grouping there is absolute in date and grade. The $A_0$
sum is bounded. For $j\ge N$ the $q\ge1$ tail costs $O(1)$
by the arbitrary-power log bound (7) of SIGNED. For $j<N$
adding $q\le0$ costs $O(1)$ by compact support away from zero.
All bounds are uniform on the displayed compact b interval.
Although SIGNED uses support inside $(1,2)$, a finite smooth
partition and fixed dilations give (6) for general w as
well. Translating b through any fixed bounded range in the
proof there changes only the bounded-width transition bands.

For positive x put
$$
       V_j(x)=E_j(x)\rho((N+b-j)\alpha+\log_3 x).
$$
For $H_0\ge3$ truncate the x sum in $D_j$ to $x\le H_0$.
The total over q of the errors is
$O_{A,w}((1+\log H_0)^{-A})$ for any fixed A, uniformly in j.
In fact nonzero tails require $Y\gg_w H_0$, and one uses the
subinterval estimate of SIGNED (7) with one extra power and
sums geometrically spaced scales. The identity
$$
  \sum_q w_{2^{j-N-b}3^q}(v)
         =\rho((N+b-j)\alpha+\log_3 v)/(v\ln3)
$$
is exact for $v>0$. After multiplication by $\ln3$ the
positive part of the resulting difference, with the signs
$E_j$ retained, uses $y=(2x-1)/3$ and is
$$
     \sum_{\substack{y\le(2H_0-1)/3\\y\ {\rm odd}}}
                          V_{j+1}(y)/y .
$$
Indeed $x-1/2=3y/2$ and its logarithmic shift is $1-\alpha$.
The subtracted term is $\frac12\sum_{x\le H_0}V_j(x)/x$.
Since $V_{j+1}(2x)=V_j(x)$, add the even predecessor terms
and subtract them back as in the untilted argument. We get
$$
  \sum_{y\le2H_0}\frac{V_{j+1}(y)}y
  -\sum_{x\le H_0}\frac{V_j(x)}x
  -\sum_{\substack{2H_0/3<y\le2H_0\\y\ {\rm odd}}}
                      \frac{V_{j+1}(y)}y+O_w(1/H_0).
$$
After averaging over $j<N$, replacing $V_{j+1}$ by $V_j$
costs $O_w((1+\log H_0)/N)$. Write
$\bar V(x)=N^{-1}\sum_{j<N}V_j(x)$, which obeys
$\bar V(2x)=\bar V(x)+O_w(1/N)$. Average over
$M<H_0\le M^2$ with probability $dH_0/(H_0\ln M)$.
The shell factors are $\ln2$ and $\ln3$ respectively,
up to $O_w(1/\ln M)$ for the two end intervals. On this
logarithmic octave the odd part of the harmonic sum is
half the full sum with error $O_w(1+(\ln M)/N)$ by doubling.
Thus for the second term of (6), after division by N,
the answer is
$$
     \frac{\eta}{\ln M}\sum_{M<x\le M^2}\frac{\bar V(x)}x
              +O_w(1/\ln M+(\ln M)/N).                          \tag{7}
$$
This is the step where retaining the time-dependent phase
in the predecessor calculation matters.

## 3. Identification and consequences

Fix M while sending N to infinity. For any fixed x in a cycle
component C the periodic tail of $E_j(x)$ and irrationality
of $\alpha$ give $\bar V(x)=m_C+o(1)$. On an escaping component,
$$
          \log_3 x-j\alpha
            \equiv\log_3 U(x)+\log_3 H(T^j x)\pmod1 .
$$
Replacing H inside this phase by the actual height costs $o(1)$
on average by continuity and $U(T^jx)\to1$. Thus
$$
  \bar V(x)=\int\rho((N+b)\alpha+\log_3 U(x)+z)\,d\omega_C(z)
                       +o(1).
$$
The statement also holds on cycle components with U stopped
at the first periodic site. These errors are uniform over
the circle of phase translates by compactness in the continuous
function norm. The unweighted time means of $E_j(x)$ tend to
$m_C$ for each x. Dominated convergence in the first term of
(6) gives the first term of (5). Now send M to infinity in (7)
and use the harmonic version of LOCAL (2) for the discrete
labels and correction U. The tests are uniformly bounded
and Lipschitz in U since $U\ge c_*>0$. Alternatively take
a finite net of the common shift in $\rho$. This proves (5).

Here are three consequences.

1. Choose w with
   $$
              \|\rho\|_\infty<1/(2(1-\alpha)).
   $$
   For **each such single window**, without a factor-three
   average, $\sup_b|L_N(b)|=o(N)$ if all starts reach 1, and
   $\liminf_N\inf_b L_N(b)/N>0$ otherwise. Indeed on each
   escape, write $\omega_C=dz-2\lambda_C$ where $\lambda_C$
   is positive of mass at most $1-\alpha$ by (3). The integral
   of every translate of $\rho$ against $\omega_C$ is at least
   $1-2(1-\alpha)\|\rho\|_\infty>0$. The cycle terms are
   nonnegative. The first term in (5) alone is bounded below
   by a fixed positive multiple of stationary failure mass,
   independent of the extracted subsequence. Such windows
   exist supported in $(1,B)$ for **every $B>9/4$**. Choose
   a smooth probability density in the variable $\log_3 v$
   supported in an interval strictly inside
   $(0,\min(1,\log_3 B))$ of length greater than
   $2(1-\alpha)=\log_3(9/4)$, approximating a constant there
   with supremum below the stated bound. Change variables
   back to v. The number $9/4$ is sufficient here. We have
   no assertion of its optimality.
2. For **any** w as in (1), if
   $\limsup_N(\max_b L_N(b)-\min_b L_N(b))/N>0$, an escaping
   component has a nonzero signed harmonic at a nonzero integer
   k along a subsequence:
   $$
        \lim_N \frac1N\sum_{j<N}
                    E_j(o_C)e(-kj\alpha)\ne0 .
   $$
   Indeed one nonconstant Fourier coefficient of (4) must
   survive multiplication by the corresponding coefficient
   of $\rho$. For that component and k, (2) differs from
   the displayed test by the phase $e(k\log_3 H(o_C))$
   and a vanishing error. It follows in particular that the
   odd states of that trajectory, read at all their dates,
   do not have uniform base-three logarithms along that
   subsequence. A component with unmodulated growth is not
   excluded by this criterion.
3. Return to any subsequential profile of SURFACE. For fixed
   $u>0$, choose $N=\lfloor u\sqrt{2m}\rfloor$ along its
   defining sequence. Then $m_C\to R_C(u)/u$ in the sense
   that the time means at these dates have this limit,
   whether or not the nonzero harmonics have limits. Hence
   $$
      \lim_m\frac1\gamma\int_0^\gamma\frac{L_N(b)}{N}\,db
        =\frac1{2u}\sum_C(\beta_C+\lambda p_C/\gamma)R_C(u),
                  \qquad\lambda=2-\gamma .                       \tag{8}
   $$
   This also follows from the averaged input in SIGNED after
   applying LOCAL to its harmonic boundary. If the right
   side is called $J(u)$, [SURFACE (5)](SURFACE.md) becomes
   $$
        \Phi(-s)-D(s,t,t+h)
               =2K\int_0^h u J(u)\,du+O_{a,s,t}(h^3).
   $$
   All limits are taken at fixed positive u first. No
   convergence of frequencies on a single escape is needed.
   Thus the two tests see the same ordinary drift with the
   same combination of the two sampling laws.

An independent bound forcing the first test to be sublinear,
or the last onset to be $o(h^2)$, is open. These deductions
do not provide that bound.

[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/SIGNED.md
[P]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md
