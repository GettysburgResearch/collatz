# One bit from a uniform integer

**PROPOSED written criterion.** Use the shortcut Collatz map
$T(2u)=u,\ T(2u+1)=3u+2$. For each integer $X\ge2$ take
$$
 n=\max\{t\ge0:4^t\le 3^t X^2\},\qquad
 P(X)=\frac1X\#\{1\le x\le X:T^nx\text{ is odd}\}.
$$
There is **no input weight, no grade selection and no test of
any other bit**. Then
$$
 \boxed{\begin{aligned}
 P(X)\longrightarrow\tfrac12
     &\quad\text{if every positive start reaches one},\\
 \liminf_{X\to\infty}P(X)>\tfrac12
     &\quad\text{if at least one start does not reach one}.
 \end{aligned}}                                                    \tag{1}
$$
It suffices to prove an upper bound $1/2+o(1)$ on any
unbounded subsequence, even just for powers of two.
No such upper bound is proved here. See [GAP](GAP.md)
for a lower bound in terms of a single failing start or the
total density of all failures.

At $X=2^m$ this is the date used by
[PR 234, One date](https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/ONE_DATE.md),
which counts distinct occupied cells of a normalized correction
on a binary octave. See also [the one-bit test](../bit/README.md)
for a conditioned central grade with a reciprocal input window.

The analytic input is [TAO](../harmonic/TAO.md) via
[Tao's Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
We use [CURRENT](../harmonic/CURRENT.md), the sharp correction
distribution of [CORRECTION](../bit/CORRECTION.md) and
the interval transport of [SAMPLING](SAMPLING.md).
The threshold for a single unsmoothed interval is exact.
A trajectory with the minimum possible asymptotic odd
proportion could in principle put its odd dates precisely
at the weakest phases of the interval. The correction
distribution is what makes the resulting inequality strict.

## 1. Strength of the conclusion

Let $C$ range over the components of starts whose forward
paths meet. Each has logarithmic density $d_C>0$ and
$\sum_C d_C=1$ as in [TERMINALS §5](TERMINALS.md).
Write
$$
 L=\log3,\qquad a=L/2,\qquad \nu=\log2-a,\qquad
                   \alpha=\log_3 2.
$$
On a periodic component, including the standard one, let
$p_C$ be its limiting odd proportion. On each escaping
component take the probability measure $\mu_C$ on the
circle given by pushing
$\sigma_C/(\nu d_C)$ of CORRECTION forward by
$v\mapsto\log_3 v\bmod1$. Use circle distance
$\|s\|=\operatorname{dist}(s,\mathbb Z)$ and set
$$
 \Delta_C=\frac{L^2}{8}\iint
      \min(\|s-t\|,1-\alpha)^2\,d\mu_C(s)\,d\mu_C(t).
$$
This is positive since $\sigma_C$ has no atoms and the
map is finite-to-one on its support in $[c_0,1]$.

Allow more generally $X\to\infty,\ n\to\infty$ with
$b_n=(\log X-\nu n)/\sqrt n\to b$ for any fixed $b\ge0$.
Take $P_n$ to be the odd proportion from one through
$\lfloor X\rfloor$ after n steps. Let $\Phi$ be the standard
normal distribution function. Then
$$
 \boxed{\displaystyle
   \liminf_n(P_n-\tfrac12)\ \ge\ \Phi(-b/a)
    \left[\sum_{\rm periodic}d_C(p_C-\tfrac12)
             +\sum_{\rm escaping}d_C\Delta_C\right].}             \tag{2}
$$
With no escapes we have equality with a limit. Since $p_C=1/2$
on the standard pair and $p_C>1/2$ on any other cycle, this
implies (1) at $b=0$. The same conclusion holds for
$X=(4/3)^{n/2}$ or for any other choice with
$\log X=\nu n+o(\sqrt n)$.

## 2. The phase in the transport formula

Let $\phi$ be the standard normal density. Use
$N=\log X/\nu$, $J=n-N$, $u=\lceil2n^{1/8}\rceil$ and
$$
 K_n(j)=\frac{\nu}{a\sqrt N}
     \phi\left(\frac{\nu(j-J)}{a\sqrt N}\right),\quad
 B(s)=\frac{3L}{2}\,3^{s-\lceil s\rceil},\qquad
 \theta_{n,j}=\alpha(n-j)-\log_3 X .
$$
Below $K_n$ is used on $u\le j<n$. Its mass tends to
$\Phi(-b/a)$ and its maximum and total variation are
$O(n^{-1/2})$. The periodic function B has mean one.
It takes its upper value at its sole jump on the circle.

Write $m_C$ for the component minimum, $y_{C,j}=T^j m_C$
and $e_{C,j}=y_{C,j}\bmod 2$. For escaping C use the corrected
height $H(y)=y/V(y)$ of CORRECTION, where $V(y)$ is the
product of $3z/(3z+1)$ over odd states z on the future path
including y when odd. Define
$$
 h_C(s)=\int B(s+t)\,d\mu_C(t),\qquad
             s_{C,n,j}=\theta_{n,j}+\log_3 H(m_C).
$$
Here $h_C$ is continuous by dominated convergence and absence
of atoms. The needed expansion is
$$
 \begin{split}
 P_n={}&\tfrac12\Phi(b/a)
       +\Phi(-b/a)\sum_{\rm periodic}d_C p_C\\
      &+\sum_{\rm escaping}d_C
              \sum_{u\le j<n}K_n(j)e_{C,j}h_C(s_{C,n,j})+o(1).
 \end{split}                                                       \tag{3}
$$
In particular an escaping itinerary is never assumed independent
of the irrational rotation $s_{C,n,j}$.

For the proof, start with [SAMPLING (4)](SAMPLING.md) in its
uniform case $g_B$, with the indicator of odd terminal state.
The initial term is $\Phi(b/a)/2+o(1)$ by (3) there, with
modulus two. Its signed remainder can be truncated to $x<2^I$
at cost $O_A(I^{-A}+n^{-A})$ for every A by SAMPLING (7).
For each fixed $y>0$ the kernels there satisfy
$$
 \sum_{u\le j<n}\left|
        \nu W_j(y)-K_n(j)B(\theta_{n,j}+\log_3 y)\right|=o_y(1).
                                                                    \tag{4}
$$
Indeed put $s=\theta_{n,j}+\log_3 y$. The grade
$q=\lceil s\rceil-1+d$ in $W_j(y)$ for $d\ge0$ has
coefficient $3^{s-\lceil s\rceil-d}$ and smaller grades
are absent. Use the local limit calculation of SAMPLING (6)
before the factor $1/L$, with any fixed grade shift d.
The binomial mass is replaced by $L K_n(j)/\nu$ with
$o_{d,y}(1)$ error in sum norm over j. The remaining $d\ge D$
cost $O(3^{-D})$ on both sides by the uniform binomial sum
in SAMPLING §3. The geometric sum gives (4), including the
exact value at integer s.

For a periodic component the odd indicator along a fixed
start x is eventually periodic. On every fixed arithmetic
progression of dates the phases in (4) advance by an irrational
rotation, since $\alpha$ is irrational. Their B averages
tend to one uniformly in the starting phase, by bounding
B by continuous functions of integrals arbitrarily close
and using geometric sums on trigonometric polynomials.
The same holds with the Gaussian weights. Restrict to
$j\le D\sqrt n$, partition into blocks of length
$\lfloor n^{1/4}\rfloor$ and freeze K on each block.
The error from freezing is bounded by the block length
times total variation. Then let D grow by the Gaussian tail.
This gives $\Phi(-b/a)p_C$ for the weighted sum of the
odd indicator times B on each fixed path, using either
$y=x$ or $y=x-1/2$ in (4).

On an escape match the orbit of x with $y_{C,j'}$ after
a fixed time shift $j'-j$ and finitely many initial steps.
Shifting the K weights by that amount and discarding the
bounded boundary terms costs $o_x(1)$. Crucially, since
$H(T^jx)=3^{q_j(x)}2^{-j}H(x)$ and $T^jx=T^{j'}m_C$,
$$
 \theta_{n,j}+\log_3 x
       \equiv s_{C,n,j'}+\log_3 V(x)\pmod1 .
$$
For $x-1/2$ in (4), replace $V(x)$ on the right by
$(1-1/(2x))V(x)$. Thus after alignment the signed coefficients
over $x<2^I$ in this component apply exactly the signed measure
of CORRECTION (1), divided by $\nu$, to the test
$v\mapsto B(s_{C,n,j'}+\log_3 v)$. It has uniformly bounded
variation on $[c_0,1]$, including jump values. Hence the
replacement of the signed measure by $\sigma_C/\nu$ costs
$O_A(I^{-A})$ after summing components and Gaussian weights,
by summation by parts and CORRECTION (1). The positive
coefficient on an odd preimage occurs only when $x\equiv2$
modulo three, in which case its shifted product also lies
in $[c_0,1]$. For periodic components the grouped unshifted
coefficients converge in sum norm to $d_C$ after division
by $\nu$, by TERMINALS §5. Letting I increase proves (3).

## 3. Rearrangement at the exact threshold

Fix an escape and omit C. On the circle with uniform
probability measure $\lambda$, every measurable A of mass
$\alpha$ satisfies
$$
                 \int_A h(s)\,ds\ge \tfrac12+\Delta_C .           \tag{5}
$$
Indeed for a fixed translation t the lowest $\alpha$
fraction of $B(s+t)$ is on $I_t=(-t,\alpha-t)$ modulo one,
apart from endpoints. Its integral is
$$
        \int_0^\alpha (L/2)3^s\,ds
              =\frac{3^\alpha-1}{2}=\frac12.
$$
On the open unit interval the derivative of B is at least
$L^2/2$. For $r=\lambda(A\setminus I_t)=\lambda(I_t\setminus A)$,
the excess integral from exchanging the two pieces of mass
r is at least $(L^2/2)r^2$. After translating, the cheapest
such exchange removes the interval $(\alpha-r,\alpha)$
and adds $(\alpha,\alpha+r)$, by monotonicity. This lower
bound equals $(L^2/8)\lambda(A\triangle I_t)^2$.
By the triangle inequality and squaring,
$$
  \int\lambda(A\triangle I_t)^2\,d\mu(t)
    \ge \tfrac14\iint \lambda(I_s\triangle I_t)^2
                                   \,d\mu(s)d\mu(t).
$$
The latter symmetric differences have mass
$2\min(\|s-t\|,1-\alpha)$ because $\alpha>1/2$.
Integration proves (5).

For the odd dates on this trajectory, CURRENT (7) gives
$\sum_{j<t} e_j\ge\alpha t-O_C(1)$ for every t. Since
$b\ge0$ we may take $K_n(j)$ nonincreasing for $j\ge0$.
Indeed if the center J is positive it is $o(\sqrt n)$
and may be moved to zero at cost $o(1)$ in sum norm.
Partial summation, including the negligible missing dates
below u, gives
$$
     \sum_{u\le j<n} K_n(j)e_j\ge\alpha\Phi(-b/a)-o(1).
$$
On the other hand the full phases $s_{C,n,j}$ tend to
uniform measure with total mass $\Phi(-b/a)$ under these
weights, by the rotation argument of §2.

Choose a level c such that the lowest $\alpha$ fraction
of h consists of $\{h<c\}$ and possibly a measurable part
of $\{h=c\}$, using nonatomicity of circle length.
Then $c\ge0$ and pointwise
$$
                  e_j h(s_{C,n,j})
        \ge c e_j-(c-h(s_{C,n,j}))_+ .
$$
By continuity the last term can be integrated by phase
equidistribution. Summing gives lower limit at least
$$
   \Phi(-b/a)\left[\alpha c-\int (c-h)_+\right]
                          \ge \Phi(-b/a)(1/2+\Delta_C)
$$
by (5). This proof permits arbitrary correlation between
odd dates and phase. Sum by positivity over escaping components
in (3). Using $\sum_C d_C=1$ now gives (2).

[Exact controls](check_unweighted.py) check the alignment of
finite path products on both sides of the shift, including at
the jump, and finite analogues of the two exchange inequalities
on circle grids. They do not verify the asymptotic statements.
