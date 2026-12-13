# An explicit gap with the standard period unchanged

**PROPOSED written consequence of [BUDGET](BUDGET.md).**
On odd positive integers use
$$
   S(v)=(3v+1)/2^{v_2(3v+1)},\quad a_v=\log(1+1/(3v)),\quad
   a=a_1=\log(4/3),\quad \nu=a/2 .
$$
An elementary change of finitely many costs gives an explicit
gap for the standard cycle, preserving all periods, all
nonstandard residues and the zero residue of
[LATTICES](../poles/LATTICES.md). It requires no external
maximum-delay assertion. There is a second choice preserving
the correction on all first visits and changing only the
period of the standard cycle.

## 1. Erasing a finite set

Let F be the forward closure under S of the odd states
below $2^{26}$, including one. This is a finite set since
all these starts reach one by [BUDGET §5](BUDGET.md).
Put
$$
     c_v=\begin{cases}
          0 & v\in F\setminus\{1\},\\
          a_v & \text{otherwise},
     \end{cases}
 \qquad
 t'_k(x)=\sum_{i=0}^{k-1} c_{S^i x},\qquad
 I=(0.2711,a).
$$
Then for **each odd x**
$$
    \boxed{\ t'_k(x)\in I+ma\text{ for some integers }k,m\ge0
       \quad\Longleftrightarrow\quad
                      x\text{ reaches an extra cycle}.\ }          \tag{1}
$$
Whenever the left side occurs the current state already lies
on that cycle. This assertion uses only BUDGET and elementary
arguments.

In fact at **every first visit** to any odd target the prior
cost is at most $0.2711$ by BUDGET. The trajectory up to
that visit under the shortcut map T has no repetition.
Before F all odd states are at least $2^{26}$. If an even
state below this occurs just before entering F or before
the target, truncate at the first such state, since the
next odd state will then already be in F. No subsequent
nonzero cost from F occurs before a first visit. Consequently
any cost above this bound involves a complete lap of the
cycle containing the current odd state. The standard period
is still a. The period for any extra cycle C also stays
unchanged,
$$
      \sigma_C=n_C\log 2-p_C\log 3,
$$
where $n_C$ is its shortcut period and $p_C$ its number
of odd states. Indeed F is disjoint from such a cycle.
The ratio $\sigma_C/a$ is irrational, since rationality
would force $n_C=2p_C$ by independence of the logarithms,
while each of its odd costs is strictly below a. Thus by
taking whole laps one reaches the gap modulo a. This proves
both directions of (1).

## 2. The altered trace and the finite correction to the original one

Use the measures and analytic inputs in [TRACE](../poles/TRACE.md).
Keep the terminal weights $b_y=a_y$. Replace the argument
$t_k(x)=\sum_{i<k} a_{S^i x}$ by $t'_k(x)$, giving
$$
        M'_k=\sum_{x>0\ {\rm odd}}
                     \frac{a_{S^k x}}x\,\delta_{t'_k(x)} .
$$
In the inverse description TRACE (2), reconstructed odd
states along the inverse path specify the same cost
subtraction. The restriction to $x\le2^{20k}$ still costs
exponentially little mass by TRACE §2.

For each odd y, let $\lambda_{k,y}$ be TRACE's first-visit
measure, with weight $1/x$ on odd starts first visiting
y at odd date k, recording $t_k(x)$. Put $\lambda'_{k,y}$
for the same with the new costs. They coincide for
$y\notin F$. To see the exact adjustment for F, let
$\lambda^F_{k,y}$ for $y\in F$ restrict $\lambda_{k,y}$
to starts entering F at y. With $D_t$ denoting translation,
$$
 \begin{split}
 \lambda_{k,y}
    &=\lambda^F_{k,y}
     +\sum_{\substack{b\in F\setminus\{y\}\\b\to y}}
             D_{t_{h}(b)}\lambda^F_{k-h,b},\\
 \lambda'_{k,y}
    &=\lambda^F_{k,y}
     +\sum_{\substack{b\in F\setminus\{y\}\\b\to y}}
                       \lambda^F_{k-h,b},                         \tag{2}
 \end{split}
$$
where $h=h(b,y)$ is the first date of y from b, and
negative indices give zero. This is simply a partition
by the first entrance in F. The first line is triangular
in the order of decreasing distance to one in F. Hence
by TRACE §3 and finite induction, all of these measures
converge in interval norm as $k\to\infty$. Their limits
satisfy the same equations omitting k and $k-h$.
In particular the primed limits $\lambda'_y$ have the
original masses, are atomless, and have support in
$[0,0.2711]$. Formula (2) specifies them by finitely
many translations and linear combinations of the
original first-visit limits at the targets in F.

The uniform summability TRACE (3) is unchanged, since
it uses just the total masses of the rows. Thus all of
TRACE §4 applies with the primed first-visit limits,
giving a fixed-window limit $M'$ and the whole-line
periodic sum $\Lambda'$, now with
$$
                   M'=\Lambda'\quad\text{on }(0.2711,\infty).
$$
Their standard-cycle contribution vanishes on every
$I+ma$ there. Moreover the transform
$F'(z)=\int e^{-zt}\,dM'(t)$ on $\operatorname{Re}z>0$
has continuation as in LATTICES §2. Here the prime on
$F'$ denotes the new transform. In that note's notation
the exact change from its original transform $F_{\rm orig}$ is
$$
 F'(z)-F_{\rm orig}(z)
    =\sum_{y\in F\setminus\{1\}} a_y
                          (L'_y(z)-L_y(z))
       +a\,\frac{L'_1(z)-L_1(z)}{1-e^{-az}},
     \qquad L'_y(z)=\int e^{-zt}\,d\lambda'_y(t).                \tag{3}
$$
This proves the residue assertions, using
$L'_1(0)=L_1(0)$. The original standard harmonics can
change. No open gap for the original standard-circle
projection is claimed by this argument.

As in [CEILING §1](../poles/CEILING.md), this gives a
limit from a prescribed sequence of tests. With $d_C$
the ordinary density for each periodic component C,
$$
 \boxed{\displaystyle
    \lim_{k\to\infty}
       \frac1{J|I|}
       \sum_{m=1}^J M'_k(I+ma)
                          =\nu\sum_{C\ {\rm extra}}d_C,
        \qquad J=\lfloor\sqrt k\rfloor.}                          \tag{4}
$$
The source cutoff $x\le2^{20k}$ is permitted. Indeed one
can replace $M'_k$ by $\Lambda'$ with $o(1)$ error in
the normalized average. At bounded m this follows from
the fixed-window statement with the support bound.
At any sequence of m tending to infinity in this range
it follows from TRACE (8) applied to the primed measures.
For each extra cycle the translated interval mass is a
continuous periodic function by atomlessness. Irrational
rotation around its period gives mean
$|I|\nu d_C\sum_{y\in P_C}a_y/\sigma_C=|I|\nu d_C$,
where $P_C$ consists of the odd cycle states. The uniform
tail estimate in TRACE §4 allows summation. Equation (4)
still leaves the exclusion of extra cycles open, and
escapes make no contribution to this test.

## 3. A second choice with all first-visit laws unchanged

Alternatively, for any fixed integer $m\ge2$ put
$c_1=ma$, $c_v=a_v$ at $v\ne1$, and use $b_y=c_y$.
All first-visit laws remain exactly the original ones
since a prior visit to one prevents a new odd state.
Every first-visit argument is below $0.498$ by
[BUDGET (1)](BUDGET.md). The standard period is now
$ma>0.498$, so here too one has (1) with that period
and gap $(0.498,ma)$. The new transform $F_m$ differs by
$$
 F_m(z)-F_{\rm orig}(z)
      =\left(\frac{ma}{1-e^{-maz}}-\frac{a}{1-e^{-az}}\right)
                                                        L_1(z).
$$
At $z_j=2\pi i j/(ma)$, $j\ne0$, no extra cycle contributes.
Consequently
$$
                      \operatorname{Res}_{z_j} F_m=L_1(z_j).
$$
In particular $m=4$ gives a guaranteed nonzero **first**
harmonic, without a singularity input. Rotating its phase
to center the interval of possible arguments gives
$$
     |\operatorname{Res}_{z_1} F_4|
          \ \ge\ \cos\!\left(\frac{0.498\pi}{4a}\right)\nu d_1>0 ,
$$
where $d_1$ denotes the ordinary density reaching one.
Indeed $0.498<2a$ and every phase in the integral lies
on this arc after centering. More generally
$\operatorname{Re}\operatorname{Res}_{2\pi i/(ma)}F_m$
increases to $\nu d_1$ for integers $m\ge4$ with error
$O(m^{-2})$ by monotonicity of cosine on $[0,\pi]$.
These identities use exact residues. They do not bound
the time needed to approximate them from finite sums.
