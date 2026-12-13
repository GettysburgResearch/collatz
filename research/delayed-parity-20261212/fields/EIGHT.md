# Why the same centered test strategy stops at sixteen

**PROPOSED obstruction to a method.** Use the limiting weights
and mean clock inequality in [SIXTEEN](SIXTEEN.md).
There is no strict lower bound for **any** centered score
on the odd residues modulo eight, vanishing at one, using
only the permitted transitions, the phase rotation and
that clock budget in the limiting average. The obstruction
is an explicit stationary model. It also applies to centered
scores modulo four. It makes no claim of optimality among
methods using further constraints on ordinary integers.

Write $\gamma=\log_2 3$, $\alpha=\gamma-1$,
$\kappa=1-\alpha$, $\mu=\kappa/2$, and use
$W_u(\theta)=2^{\theta-1}g(\theta)\mathbf1_{u\le2^{-\theta}}$
from SIXTEEN. In this model u and $\theta$ have independent
uniform laws on $[0,1)$, u stays fixed and $\theta$ advances
by $\alpha$ modulo one. We allow stationary sequences of
positive integer exponents a and odd residue states s
satisfying
$$
            2^{a_j}s_{j+1}\equiv3s_j+1\pmod8,\qquad
            \mathbb E[a_j-1\mid u]\le .586 .
$$
In fact on the examples the long-time average of $a_j-1$
is at most $.58$ on each trajectory. There is a uniform
$O(1)$ allowance for the inequality with $.586$ on finite
initial segments, by uniform equidistribution of irrational
rotation on intervals.

We will have
$$
    \mathbb E[W_u(\theta) f(s_0)]=0
      \quad\text{for every f with } f(1)=0,\quad
                 f(1)+f(3)+f(5)+f(7)=0.                        \tag{1}
$$
Thus no analogue of SIXTEEN (4) with positive mean gain,
bounded potential and nonnegative clock penalty depending
only on u can hold with these constraints. Indeed taking its
expectation would telescope the potential and leave a
strictly positive right side.

## 1. A component favoring residue five

Put $A=.41,\ d=.29,\ t=\min(1,-\log_2 u)$,
taking $t=1$ at zero, and $e=\min(A,t)$.
Set $a_j=3$ when $\theta_j=\{\theta+j\alpha\}$
lies in $[\max(0,e-d),e)$, and set $a_j=1$
otherwise. The former positions are isolated, since
$d<\min(\alpha,1-\alpha)$. Use residue five when the
exponent is three. When it is one use residue three
if the next exponent is three and seven otherwise.
These obey the displayed transition rule. The time
mean of $a_j-1$ is at most $2d$.

Let $p_s=\mathbb E[W_u(\theta)\mathbf1_{s_0=s}]$.
Then
$$
 \begin{aligned}
    2p_5&=\int_{A-d}^A g(v)\,dv+
                     (1-2^{-d})\int_0^{A-d}g(v)\,dv,\\
    2p_3&=\int_{\kappa+A-d}^{\kappa+A}g(v)\,dv,\\
    p_3+p_5+p_7&=\mu/2 .
 \end{aligned}                                                    \tag{2}
$$
For the first line, when $A-d\le\theta<A$ the allowed
length in u for residue five and nonzero weight is
$2^{-\theta}$. Below $A-d$ we additionally need
$u>2^{-\theta-d}$. For the second line, a predecessor
of a three-exponent position with phase v has phase
$v+\kappa$ since $A<\alpha$. If $v<A-d$ this cannot
give positive weight because $d<\kappa$. For
$A-d\le v<A$ the allowed length is $2^{-v-\kappa}$.
For the last line integrate the cutoff in W. The identity
$\int_0^1 g=\mu$ follows from CENTERED (2) with the
constant label, or by taking the expected increment
of the running maximum of the fair score walk as in
[trace/CLOCK §3](../trace/CLOCK.md).

Since g is positive decreasing, $p_5>p_3$.
In fact $p_5>p_7$ as well. The following lower bounds
suffice:
$$
    g(.12)>.276,\quad g(.20)>.274,\quad
    g(.41)>.250,\quad g(.83)>.164.
$$
They follow by the same 256-step recurrence and martingale
error as SIXTEEN §3. For the four survival thresholds r
use the rational upper approximations to $2^v$ given by
$1.08674,1.14871,1.3287,1.7777$, respectively. Subtract
$1/2000000$ from the resulting survival fractions.
[check_eight.py](check_eight.py) checks all these inequalities
in exact arithmetic. Since $1-2^{-d}>.18$ and
$\kappa<.416$, (2) gives
$$
  2(2p_5+p_3)>
  2(.08\cdot.274+.21\cdot.250)+2\cdot.18\cdot.12\cdot.276+
       .29\cdot.164=.2083232>.208>\mu .
$$
This proves the other strict comparison.

## 2. Balancing the model

Take the preceding component with weight one. Add the
constant exponent one and residue seven model with weight
$(p_5-p_7)/(\mu/2)$. Add the alternating exponents
one and two with corresponding residues three and one,
with uniform initial phase independent of u and $\theta$,
with weight $(p_5-p_3)/(\mu/4)$. These obey the same
transition and budget requirements. Normalize the three
weights to sum to one. The resulting weighted masses of
three, five and seven are equal, giving (1).

All exponent words used here are legal for changing
ordinary starts on each finite interval. This does not
construct trajectories satisfying the simultaneous
relation between the starting integer, the phase and
the limiting occurrence statistics forced by a genuine
escaping component. The missing relation is one reason
this calculation cannot refute a stronger mod-eight
test using additional arithmetic information.
