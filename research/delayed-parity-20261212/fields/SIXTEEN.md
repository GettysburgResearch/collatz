# A centered test on eight odd residues

**PROPOSED written criterion, with an exact finite calculation.**
Use x uniform from one through X, $z_0$ its odd part,
$z_{i+1}$ the odd part of $3z_i+1$, and
$$
                   m=\max\{j\ge0:4^j\le 3^j X\}.
$$
Use a single score $f(z_m\bmod16)$ as follows.

| Odd residue | 1 | 3 | 5 | 7 | 9 | 11 | 13 | 15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| f | 0 | 32 | −100 | 45 | 10 | 20 | −51 | 44 |

The sum of the eight scores is zero, and the standard
cycle has score zero. In particular f has no principal
multiplicative character term on the units modulo 16.
For the natural density $d_E$ of starts missing one,
$$
    \boxed{\displaystyle
      \frac18d_E\le\liminf_{X\to\infty}\mathbb E f(z_m)
       \le\limsup_{X\to\infty}\mathbb E f(z_m)
       \le\frac{45}2d_E .}                                       \tag{1}
$$
The open bound $\liminf\mathbb E f(z_m)\le0$ would thus
suffice for positive Collatz. This reduces the modulus
in [CENTERED](CENTERED.md) from 64 to 16 by using the
possible transitions between adjacent residues. Only
the one indicated state is read by the test. The method
below uses ten dates in the proof of a finite inequality.

We use [ODD](ODD.md) and [CENTERED §1](CENTERED.md),
with their input [TAO (1)–(2)](../harmonic/TAO.md).
The additional calculation here is entirely rational.
Run `python3 -B check_sixteen.py` in this directory
to replay it. The criterion and the limiting argument
are written proofs, outside the finite check.

## 1. Costs along a failing trajectory

Use binary logs. Put
$$
   \gamma=\log 3,\qquad \kappa=2-\gamma,\qquad
   \alpha=\gamma-1,\qquad \rho=586/1000,
                         \qquad F_0=f/100.
$$
Write $a_j=v_2(3z_j+1)$ for the full exponent.
Every positive start through 1024 reaches one by
the finite test below. Hence on any failing trajectory
$$
          \sum_{j<J}(a_j-1)\le\rho J+\log z_0,                    \tag{2}
$$
since $3z_j+1\le(3073/1024)z_j$ and
$3073^{500}<2^{793}1024^{500}$.

For odd residue s let $d_s=\min(4,v_2(3s+1))$, and
use the possible successors
$$
  \mathcal A_s=\{t\in\{1,3,\ldots,15\}:2^{d_s}t\equiv3s+1
                                                    \pmod{16}\}.
$$
Every actual transition is included, since $d_s=4$
allows every residue. For $0\le u\le1$ and phase
$\theta\in[0,1)$ use
$$
     W_u(\theta)=2^{\theta-1}g(\theta)
                        \mathbf1_{u\le2^{-\theta}},
     \qquad g(\theta)=\Pr(S_l>\theta\text{ for all }l\ge1)
$$
with the reversed fair walk in ODD §3. This weight will
be forced by the crossing law. Take $\lambda(u)$ constant
on intervals with right endpoints
$.53,.65,.77,.87,1$, respectively equal to
$.080,.077,.074,.071,0$. Use the left interval at a
boundary and the first one at zero.

Define $V_0=0$. For $1\le l\le10$ set
$$
  V_l(s,\theta,u)=
    F_0(s)W_u(\theta)+\lambda(u)(d_s-1)
     +\min_{t\in\mathcal A_s}V_{l-1}(t,\{\theta+\alpha\},u).
$$
Put
$$
  G(\theta,u)=\min_s\big(V_{10}(s,\theta,u)-V_9(s,\theta,u)\big)
                               -\lambda(u)\rho .
$$
The finite inequality proved in §3 is
$$
        \int_0^1\!\int_0^1 G(\theta,u)\,du\,d\theta
                                      >\frac1{3000}.              \tag{3}
$$

For $s_j=z_j\bmod16$, $\theta_j=\{\theta_0+j\alpha\}$
and any fixed u, write $v_j=V_9(s_j,\theta_j,u)$.
The recurrence gives
$$
   F_0(s_j)W_u(\theta_j)
        \ge G(\theta_j,u)+v_j-v_{j+1}
                               +\lambda(u)(\rho-(a_j-1)).        \tag{4}
$$
Indeed use the actual successor in the minimum and
$d_{s_j}\le a_j$. Summed on an initial segment of a
failing trajectory this is bounded below by the sum of
the G terms minus $O(1+\log z_0)$, since the potentials
are bounded, $\lambda\ge0$ and (2) holds. The same estimate
with decreasing nonnegative weights holds with the error
multiplied by the maximum weight by summation by parts.

## 2. The phase that occurs on the true sample

Use the stopped transfer of ODD §§2–4 with
$L=\log X$, $t_*=2L/\kappa$, slowly growing Y,
$F=1+\log Y=o(\sqrt L)$ and $B=\lfloor F/100\rfloor$.
The bounded score $F_0$ is readable after d shortcut
steps whenever the remaining odd index is at least d.
On the branch stopping at grade $m-B$ the remaining
index B on a sufficiently long fair parity tape gives
a uniform odd residue modulo 16. In fact after the
$(B+1)$st one the next three parity bits are independent
fair bits and determine the three further bits of its
state by the parity bijection. The first $8B$ bits
suffice except with exponentially small probability.
Thus the branch contributes $o(1)$.

On the width branch the convergent starts contribute
$o(1)$ by choosing Y to grow slowly as in ODD §4.
By ODD (5) and the uniform density from CENTERED §1,
the total remaining mass is $d_E/2+o(1)$, proving
the upper bound in (1). For the lower bound fix R
large. With $j=m-q$ the number of residual odd steps,
keep $B<j\le R\sqrt{t_*}$. The remaining tail costs
a bounded constant times a quantity tending to zero
as R grows by ODD (5) and its normal limit.

Set
$$
           \theta_j=\{F-L-\gamma m+\gamma j\},\qquad
           D_j=\frac2{\sqrt{t_*}}\phi(\kappa j/\sqrt{t_*})
$$
with $\phi$ the standard normal density. This is the
phase progression in (4), since its step modulo one
is $\alpha$. Indeed the overshoot z in ODD (6)
equals $\theta_j$. The terminal width is
$2Y\,2^{-\theta_j}$. By ODD (6) and (8) the total
normalized score from the retained window is
$$
  \frac1Y\sum_{\substack{y\le2Y\\y\text{ fails}}}
       \sum_{B<j\le R\sqrt{t_*}}
             D_j W_{y/(2Y)}(\theta_j) F_0(z_j(y)\bmod16)+o(1).   \tag{5}
$$
This uses $b=0$ of ODD (8). The local errors sum to
$o(1)$ for fixed R, including normalization by the
integer part of the width. The indicator in W enforces
the exact interval of admissible y.

Apply (4) inside (5). The $D_j$ are decreasing for
$j\ge0$. Including and removing the first $B+1$ terms
costs $O((B+1)/\sqrt L)$ since the score and G are
bounded. Thus the total weighted error
$O((F+B+1)/\sqrt L)$ tends to zero. For every phase,
G as a function of u is piecewise constant on a bounded
number of intervals, with uniformly bounded magnitude.
By existence of $d_E$,
$$
       Y^{-1}\sum_{y\le2Y,\ y\text{ fails}}G(\theta,y/(2Y))
                      =2d_E\int_0^1 G(\theta,u)\,du+o(1)
$$
uniformly in phase. Indeed the discrepancy of the
failing count from $d_E t$ on all prefixes $t\le2Y$
is $o(Y)$ uniformly by splitting off a bounded initial
interval. The integral as a function of phase is of
bounded variation by §3. The same irrational rotation
argument as in CENTERED §1, with the decreasing Gaussian
weights, therefore gives the lower bound for (5), on
letting R grow,
$$
                \frac{2d_E}{\kappa}
                            \int_0^1\!\int_0^1 G(\theta,u)\,du\,d\theta .
$$
Multiplying by 100, (3) and $\kappa<1/2$ imply
the lower bound of (1).

## 3. The rational certificate

Here is the calculation for (3) with its error budget.
Put $M=12288$ and $B_0=10^8$. Change variable to
$r=2^\theta\in[1,2]$. It suffices to give a lower bound
of $1/3000$ for
$$
             \int_1^2 H(r)\,dr,\qquad
    H(r)=\frac1r\int_0^1 G(\log_2 r\bmod1,u)\,du ,                \tag{6}
$$
since the omitted factor is $1/\ln2>1$.

First bound the survival probability by retaining only
the first 256 steps in g, writing the result as $g_{256}$.
As in CENTERED §2 count by
$$
      C_t(q)=\mathbf1_{2^t\ge r_0 3^q}
                         (C_{t-1}(q)+C_{t-1}(q-1)),\quad C_0(0)=1
$$
with missing entries zero. At $r_0=1$ the calculation
gives
$$
   2^{-256}\sum_q C_{256}(q)<.3,\qquad
     2\cdot4^{-256}\sum_q 3^q C_{256}(q)<1/2000000 .
$$
The first bounds g uniformly. The second bounds
$g_{256}-g$ uniformly by the maximal inequality of ODD §3
after step 256. Indeed a surviving path at grade q
has future loss probability at most
$2\cdot3^q/2^{256}$ by the same martingale.
For $1\le r<2$ the exact value $g_{256}(\log_2 r)$ is
the fraction surviving at the least threshold
$r_0>r$ among $2^t/3^q\in(1,2]$ through 256 steps.
The code computes these integer counts by tracking
the largest admissible grade and adding adjacent counts.

For each u the circular total variation of $W_u$ is
at most $.6$. On the unit phase interval its positive
variation is at most $.3/2$, since the factor multiplying
$2^{\theta-1}$ is nonnegative decreasing and at most $.3$.
The closing jump adds at most $.3/2$ to positive variation.
Rotation preserves circular variation. Changing the list
of the first l weights changes every $V_l$ by at most
the sum of their absolute changes by the recurrence.
Thus G has circular variation at most $19\cdot.6$ in
phase. Also $|V_{10}-V_9|\le.54$, because the final
one-step cost has absolute value at most $.3+3\cdot.080$
and the preceding minima do not increase the maximum
difference. Hence $|G|<.6$. It follows that H in (6)
has total variation at most $19\cdot.6+.6/2<12$,
including the factor $1/r$. A midpoint rule on M equal
intervals of $[1,2]$ costs at most $12/(2M)$ by integrating
the variations on both sides of each midpoint.

At each rational midpoint r use the ten successive
mantissas t obtained from it by multiplying by three
and dividing by two or four to stay in $[1,2)$.
Replace $t g(\log_2 t)/2$ by
$\lfloor B_0 t g_{256}(\log_2 t)/2\rfloor/B_0$
and its cutoff $1/t$ in u by
$\lfloor B_0/t\rfloor/B_0$. The integrated absolute
error per weight is at most $1/2000000+2/B_0$.
Consequently (6) at a midpoint changes by at most
$19(1/2000000+2/B_0)<1/50000$ by the same difference
bound. Split the u interval at the ten new cutoffs
and the fixed band endpoints for $\lambda$. Each
evaluation there now uses integer costs in units of
$1/(100 B_0)$. The code checks the explicit transition
minimum against the residue rule. It computes $V_9$
and $V_{10}$ from the last costs backwards, rounds
each contribution after division by r down in units
of $1/(100 B_0^2)$, and accumulates the integer sum.
The resulting lower midpoint average is
$$
             \frac{10775011073951055684}{100 M B_0^2}
                          >\frac{85}{100000}.
$$
Subtracting $12/(2M)+1/50000$ still leaves more than
$1/3000$. This proves (3).

The exact companion script also checks the score sum,
the arrival of all starts through 1024, and the
integer inequalities for the clock budget. The
calculation does not estimate the missing upper
bound on the signed sum in (1).
