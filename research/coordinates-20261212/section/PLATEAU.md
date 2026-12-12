# The new trit layer becomes constant on every fixed real interval

**PROPOSED written theorem.** Use the one-extra-trit estimate
of [MARKED](MARKED.md), with its external input from Tao.
The identification of the limit with the escape deficit also
uses (S) as in [FREQUENCIES](FREQUENCIES.md). We use the
**continuous** centered folds $B_d$ of
[UNSMOOTHED](../backward/UNSMOOTHED.md). Write $L=3^d$,
$D_d=B_{d-1}-B_d$. For q prime to six put
$$
    D_d^q(u)=q^{-1}\sum_{a=0}^{q-1} D_d(u+2La/q).
$$
In particular $D_d^q(0)=C_d(q)$ and $D_d^1=D_d$.
For every fixed R,
$$
 \boxed{\quad
   \lim_{d\to\infty}\sup_{(q,6)=1}\sup_{|u|\le R}
             \left|D_d^q(u)+\frac{\Delta(q)}q\right|=0 .
       \quad}                                                     \tag{1}
$$
The limit for integers is constant even on intervals disjoint
from zero. It is the trace of a **single new frequency layer**:
all Fourier numerators divisible by three are absent in $D_d$
when the period is $2L$. The wider the real interval, the more
this tests small nonzero real frequencies.

We prove an additional uniform estimate, without (S).
For every $A>0$, every $R\ge0$,
$$
       \sup_{d\ge1,\ |u|\le R}|D_d^q(u)|
                   \ll_A (1+R)(1+\log q)^{-A}.                   \tag{2}
$$
We obtain local uniform convergence at fixed q even without
(S), with a signed expression for the limit. In particular
if $\varphi$ is a Schwartz function on the real line then
$$
   \int_{\mathbb R} D_d^q(u)\varphi(u)\,du
      =-\frac{\Delta(q)}q\int_{\mathbb R}\varphi(u)\,du+o(1)     \tag{3}
$$
uniformly in q. Equivalently the discrete Fourier distributions
converge on smooth rapidly decreasing tests to just the mass
$-\Delta(q)/q$ at frequency zero, with the definition of D
above. This is compatible with a zero mean over the growing
full period. It does not determine the mass.

## 1. Signed sources, without any bound on stopping time

Let $K^{[d]}(v,z)$ use the full stationary real series and
only d trits, as in TRACE_VARIATION. Put
$$
 b(v,z)=K^{[1]}(v,z)-G(v),\qquad
                   \psi(z)=\rho_1(z)-1 .
$$
These are mean zero on the first trit. The first function
vanishes on $v\le0$, is bounded and continuous in v, and equals
$\psi(z)+O(v^{-1/2})$ at large positive v. These facts follow
from atomlessness of the real series and its square-root
moment.

Use ordinary signed starts $x=m/q$ with m odd, including
negative m. Write $y=S^j x$ for the odd transition after
j complete gaps, $t_i$ for the total of the first i gaps,
and
$$
       A_j=3^j2^{-t_j},\qquad
       V_j=\sum_{i=1}^j 2^{t_{i-1}}3^{-i},
              \qquad y=A_j(x+V_j).
$$
All transitions exist since $3m+q$ cannot vanish. In this
proof V is the additive correction, not a transfer operator.
Take $j=d-1$. Our arithmetic formula is
$$
        -D_d^q(u)=\frac1q
           \sum_{x\in(2\mathbb Z+1)/q}
              \frac{ A_j b(x+u/A_j,x)}
                              {y+u+1/3}.                          \tag{4}
$$
A term with $x+u/A_j\le0$ is set to zero before division.
On active terms the denominator is positive since
$y+u=A_j(x+u/A_j+V_j)$.

First impose $0<y+u\le Y$ on the right. In the two
centered folds the continuum terms cancel. In the q-grid
the shifts visit the odd numerators over q once, and act
trivially on the d trits, as $2L/q$ is zero modulo $3^d$.
Expose j reverse gaps in the difference of the two real
cutoffs on this grid. They have common weight
$3^j2^{-t_j}$ on trit-legal terms. The decoded input is
$x=(y-\beta)/A_j$ with the real argument translated by
$u/A_j$. Its numerator is odd and each division length
is recovered exactly. Conversely every signed start gives
such a word and terminal odd numerator. The difference after
the cut is $b(x+u/A_j,x)$, proving the formula with the
terminal cutoff. At a fixed terminal numerator the absolute
sum is finite by summing the weights over all words of
grade j. Below we justify the infinite sum in source octaves.

## 2. Uniform cancellation outside a bounded set of sources

We claim that on either signed octave $X\le |x|<2X$,
$X=2^m$ large, the normalized sum in (4) costs
$$
                  O_A((1+R)m^{-A})                              \tag{5}
$$
for every $|u|\le R$, every j and q, even with the terminal
cutoff retained. On active terms the factor multiplying b
is at most $(1+3R)/X$. For $x>0$ use $A_j x\le y$ and
$y\le y+u+R$. For $x<0$ use $A_j|x|<u$.

Fix a large power B. For each possible total t mark the
center $-u2^t/3^j$ if it comes within $Xm^{-B}$ of the
octave. There are at most four such integers t since the
nonzero absolute values double. Discard the sources within
$Xm^{-B}$ of these centers at cost $O((1+R)m^{-B})$.
Outside these strips $x+u/A_j$ is nonpositive or at least
$Xm^{-B}$. Thus b can be replaced on active terms by
$\psi(x)$ at exponentially small relative-scale cost.
The activation test now depends only on $t_j$ and on the
component of the remaining octave containing x. We may
ignore any remaining component of length below $Xm^{-B}$
at the same cost.

Put $k=\lfloor m/16\rfloor$. When $j\ge k$ the terminal cutoff,
activation test, $A_j$ and y are all determined within
one such component by $(t_k,S^k x)$. Apply the comparison
of [SURVIVAL §3](SURVIVAL.md) to the initial trit against
this test, after dividing its weight by $(1+3R)/X$ and
clipping at one if needed off the observed support.
That proof works without change on negative inputs:
the binary periods and affine output intervals hold on the
entire signed line. No test uses the input sign beyond the
choice of interval. The model makes the initial trit
uniform and independent. This proves (5) in this case.

If $j<k$, discard $t_j>m/2$ at exponentially small cost
by the parity test on at most $\lfloor m/2\rfloor+1$ bits.
Fix a remaining word. In each component, x ranges in one
progression of numerator spacing $2^{t_j+1}$, possibly
cut further by the terminal interval. Activation is fixed.
The multiplier $A_j/(y+u+1/3)$ decreases on the active
interval, with the same bound as above. Since $\psi(x)$
has mean zero over three successive points, summation by
parts costs $O((1+R)/X)$ before normalization. There are
at most $O(2^{m/2})$ retained words, giving (5).
Choose B large enough throughout.

The uniform bound with the terminal cutoff permits its
removal on successive source octaves, proving (4).

## 3. The remaining sources and uniformity in q

At fixed q and x consider $V_\infty=\lim_j V_j$,
possibly infinite. If infinite, the term in (4) tends
uniformly to zero, since its active multiplier is at most
$1/V_j$. Otherwise $A_j\to\infty$, as the next summand of
$V_\infty$ is $1/(3A_j)$. Thus the negative inputs
eventually give zero for all $|u|\le R$, and each fixed
positive input contributes in the limit
$$
                      b(x,x)/(x+V_\infty).
$$
These conclusions are uniform on the indicated interval
by continuity. Summing (5) proves convergence at fixed q,
and comparing at $u=0$ identifies the constant via
FREQUENCIES. Before that identification the signed formula
does not require (S).

For q large let $T=\lfloor(\log_2 q)/8\rfloor$.
If $j\ge T$, use (5) above $X_0=2^{\lfloor\eta T\rfloor}$ for a sufficiently small fixed $\eta>0$.
For the remaining signed inputs use the bound $1/V_T$
for every active multiplier. This costs exponentially
little in T after normalization, uniformly even in u.
Indeed $V_T\ge1/3$ always and
$V_T\ge2^{1.9(T-1)}3^{-T}$ unless the first $T-1$ gaps
have unusually small total. The proportion of that event
is at most $O(2^{-c T})$ for an absolute $c>0$ by
the binomial upper tail. Take $\eta<\min(c,1.9-\log_2 3)$.
The complete covering periods of length $2^{2T+1}$ fit with
bounded relative cost, and there are $O(qX_0)$ inputs.

For $j<T$, direct quadrature of the difference of the two
folds bounds the absolute value by $O(3^d/q)$ uniformly
over all translations. To see this, group by the d trits,
with spacing $2\cdot3^d/q$ in the real argument. For the
cumulative divided by $v+1/3$ as in UNSMOOTHED, supremum
plus total variation is $O(\rho_d(z))$ by monotonicity of
each factor. The means of these bounds over cylinders
are bounded. Apply this also at depth $d-1$, keeping the
same d-trit grouping. Subtract with a common real cutoff
and pass to the limit. The identical argument works at
bounded q for a finite number of early depths.

This proves (2), hence (1) by separating finitely many q
and using (2) also on their limiting values. Finally (2)
provides a common bound growing at most linearly in $|u|$.
Truncating the Schwartz test proves (3).

The argument concerns the continuous fold difference of
UNSMOOTHED. It does not replace the loss fold by this
difference at an arbitrary real translation; their traces
agree at zero by the arithmetic changes of scale there.
