# Five shortcut steps per input bit

**PROPOSED written theorem.** Let $T$ be the positive shortcut
Collatz map. Choose x **uniformly** from $1,\ldots,2^m$, with
no conditioning. Put
$$
  P_m=2^{-m}\#\{1\le x\le 2^m:T^{5m}x\equiv8\pmod9\}.
$$
Here m is the input scale. With $\rho=\log2/\log(10/3)$ and
$d_E$ the logarithmic density of starts never visiting one,
$$
 \boxed{\displaystyle
   (2\rho-1)d_E
      \le \liminf_M\frac1M\sum_{m\le M}P_m
      \le \limsup_M\frac1M\sum_{m\le M}P_m
      \le d_E .}                                                  \tag{1}
$$
In particular every positive integer reaches one if and only
if $P_m\to0$, or equivalently if the Cesàro means have a
vanishing lower limit. We have not proved vanishing. The lower
bound in (1) concerns the averages, not an individual lower
limit of $P_m$. See [SAMPLING (1)](SAMPLING.md) for a different
test that works along any unbounded sequence of single scales.

The proof uses [SAMPLING](SAMPLING.md) with the same input from
Tao's Proposition 7.3. It gives a full statement in sum norm.

## 1. Averaging the input scale

Let $m_C$ be the least member of a meeting component C and
$d_C$ its logarithmic density. Put
$$
 \kappa=\frac{\log2}{\nu},\qquad \gamma=5-\kappa>0,\qquad
 \nu=\log2-\tfrac12\log3,\qquad a=\tfrac12\log3 .
$$
For any common test $|F|\le1$ of a terminal integer,
$$
 \boxed{\displaystyle
 \frac1M\sum_{m=1}^M 2^{-m}\sum_{x\le2^m}F(T^{5m}x)
    =\sum_C d_C\,\frac1{\gamma M}
               \sum_{0\le j\le\gamma M} F(T^j m_C)+o(1).}        \tag{2}
$$
The test may depend on M. This is a statement about **uniform**
ordinary inputs in complete intervals. It permits, for example,
testing the entire union of moving path segments of a finite
list of orbits. The standard pair contributes its two phases
equally in the limit.

For the test $F(y)=\mathbf1_{y\equiv8\ (9)}$ the standard pair
contributes zero. Every other minimum has $q_t\ge\rho t$ for
the odd count, so that the two-odd observation in SAMPLING §2
gives at least $(2\rho-1)t-O(1)$ hits through time t.
This proves (1). If $d_E=0$ the individual $P_m$ tend to
zero by SAMPLING (2)–(3) since $X=2^m$, $n=5m$ put b tending
to $-\infty$, so the shorter-time baseline vanishes.
A failure would have $d_E>0$ by
[CURRENT §3](../harmonic/CURRENT.md).

## 2. The phase of one ordinary input interval

Keep the formula [SAMPLING (4)](SAMPLING.md) at $X=2^m$,
$n=5m$, $g=g_B$, $u=\lceil2n^{1/8}\rceil$ and no suffix
condition. The initial term $B^0$ is $o(1)$ in sum norm since
the mean of $\log Y$ is $\nu(u-\gamma m)$ and its variance
is $O(m)$. Formula (7) there allows truncating the forcing
to fixed positive inputs. For a fixed y, possibly a half-integer,
put
$$
 \alpha=\log_3 2,\quad \theta_{m,j}=\log_3 y+(4m-j)\alpha,\quad
 H(v)=\tfrac32(\log3)\,3^{v-\lceil v\rceil},\quad
 K_m(j)=\frac{\nu}{a\sqrt{\kappa m}}\,
       \phi\left(\frac{\nu(j-\gamma m)}{a\sqrt{\kappa m}}\right).
$$
The function H is periodic of period one and mean one.
For $W_j(y)$ in SAMPLING (4) with the present m, extended
by zero outside $u\le j<5m$, one has
$$
       \sum_{j\ge0}
          \left|\nu W_j(y)-K_m(j)H(\theta_{m,j})\right|=o_y(1).
                                                                    \tag{3}
$$
Indeed the binomial factor at
$q=\lceil\theta_{m,j}\rceil-1+d$ has coefficient
$3^{\theta_{m,j}-\lceil\theta_{m,j}\rceil-d}$ for $d\ge0$.
For any fixed d use the local limit calculation of SAMPLING (6),
before its factor $1/\log3$, with the fixed grade shift d.
The error is $o(1)$ in sum norm over j by the same tail estimate.
Omitted j outside the displayed range have exponentially small
K mass since its center is $\gamma m$.
The contribution of $d\ge D$ is $O(3^{-D})$ by the uniform
renewal bound in SAMPLING §3. Summing d gives (3).

## 3. Irrational rotation and the residual time

First average over $0\le h<H_0$ at input indices $m+h$
where $H_0\to\infty$ and $H_0=o(\sqrt m)$. The letter $H_0$
here denotes the number of indices. Replacing $K_{m+h}$
by $K_m$ costs $o(1)$ in sum norm uniformly there, since
the change of center is $o(\sqrt m)$ and the ratio of widths
tends to one. This follows by uniform continuity on each
fixed number of standard deviations, then a Gaussian tail.
Now the phases in (3) advance by $4\alpha$, an irrational
rotation. The mean of H on consecutive blocks of growing
length tends to one uniformly in the initial phase. For
continuous periodic functions this follows by trigonometric
approximation and a geometric sum. Bound H between two
continuous functions with integrals arbitrarily close by
smoothing near its sole jump. This proves that the averaged
kernels in (3) may be replaced by $K_m(j)$ in sum norm.

Apply this at each fixed x and $x-1/2$ in the truncated
forcing. The coefficient of $\sum_j K_m(j)F(T^jx)$ becomes
$b(x)/\nu$ with b as in SAMPLING §4. As in that section,
shifting a path by a fixed number of dates costs $o(1)$.
Group by component and remove the truncation to get
$$
 \frac1{H_0}\sum_{h=0}^{H_0-1} 2^{-(m+h)}
              \sum_{x\le2^{m+h}} F(T^{5(m+h)}x)
      =\sum_C d_C\sum_{j\ge0}K_m(j)F(T^jm_C)+o(1).                \tag{4}
$$
This shorter average also permits arbitrary terminal tests,
common over its block.

Finally the mean of the $K_m$ through M satisfies
$$
     \sum_{j\ge0}\left|
       \frac1M\sum_{m=1}^M K_m(j)
         -\frac1{\gamma M}\mathbf1_{\{0\le j\le\gamma M\}}
                     \right|\longrightarrow0.                     \tag{5}
$$
For $j$ in $[\epsilon M,(\gamma-\epsilon)M]$, set
$m_0=j/\gamma$. On $|m-m_0|\le D\sqrt{m_0}$, replace
$\sqrt m$ by $\sqrt{m_0}$ in the kernel width at a total
cost $o_{\epsilon,D}(1)$ before division by M. A Riemann
sum in $(m-m_0)/\sqrt{m_0}$ gives $1/\gamma$ after D
grows. The tails cost $O_\epsilon(e^{-c_\epsilon D^2})$
by the Gaussian bound. This gives uniform convergence of
the unnormalized sum on the indicated interval. Both measures
are positive with total mass tending to one, so after sending
$\epsilon$ down to zero this proves (5).

In the Cesàro average replace each term with $m>\sqrt M$
by the forward average of length $\lfloor M^{1/8}\rfloor$.
The two boundary errors are $o(1)$ by boundedness. Apply (4)
uniformly on this range and then (5). This proves (2).
The multiplier five can be replaced throughout by any fixed
integer greater than $\kappa$, using the corresponding
$\gamma$ and phase advance.
