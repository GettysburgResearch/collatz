# A two-sided estimate at every height of every escaping class

**Explore · PROPOSED, source-qualified.** Use the positive shortcut
$T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Fix a hypothetical escaping
component. We estimate the deficit in its synchronized class counts
at each scale, including classes moving arbitrarily with the scale.
The bound requires no upper limit on the waiting time until two
members of one class meet. We use the record estimates [Flux][f],
[Tilt][t] and [Pressure][p] as inputs.

## 1. Statement

Use base-two logarithms, $\gamma=\log 3$, $d=2-\gamma$, and
$Q_t(x)$ the number of odd steps in the first $t$ shortcuts.
Use the corrected height
$$
 H(x)=\lim_{t\to\infty} 2^t3^{-Q_t(x)}T^t x .
$$
This is finite on an escape by the simple path bound, see
[Transfer](Transfer.md). We have $H(x)\ge x$ and
$H(T^t x)=3^{Q_t}2^{-t}H(x)$.

Let $S$ follow an odd state to the next odd state. With a fixed odd
reference $y$ put
$$
 C_i=\{x\text{ positive odd}:S^n x=S^m y,\quad m-n=i
                    \text{ for some }m,n\ge0\},\qquad
 h_i=\log\min_{C_i}H .
$$
Classes are disjoint by nonrepetition. Each is nonempty, since
$4x+1$ is in the class of $x$ and is prime to three when $3\mid x$,
and every odd unit (odd number prime to three) has a predecessor.
Extend class membership to all starts by their odd parts. Stepping
forward $t$ times advances the class by $Q_t$. All odd predecessors
of a member of $C_{i+1}$ are in $C_i$.

For real $K\ge2$ write
$$
 N_i(K)=\#\{x\in C_i:H(x)\le 2^K\}\quad\text{(odd only)},\qquad
 J_i(K)=\min\left(K,\inf_{j\ge0}
             \left[h_{i+j}+\frac{(j-K/d)^2}{K}\right]\right).
$$
Here j runs through integers. There are absolute positive $c,C$ with
$$
 \boxed{\quad
  c\,2^{-C J_i(K)}
       \le \sqrt K\,2^{-K}(1+N_i(K))
       \le C\,2^{-c J_i(K)} .
 \quad}                                                       \tag{1}
$$
When $J_i(K)$ is comparable to $K$, the constants in the exponent
matter and this is only an order estimate for the log deficit.
For $J_i(K)=o(K)$ it distinguishes scales inside the full exponent.
In particular a positive proportion of $2^K/\sqrt K$ requires and
suffices for a bounded minimum somewhere within $O(\sqrt K)$ of the
specified future date (with constants depending on the proportion,
or conversely on both bounds).

There is also a local limit, with control in total variation,
in §5. [Radii][r] previously gave the exact upper limiting
exponent at fixed i. Section 6 gives a necessary and sufficient
condition for this to be a limit.

## 2. A uniform estimate on one strict row

Set $\theta=11/20$, $D_t=11t-20Q_t$. Call time t a record when
$D_t>D_s$ for every $0\le s<t$, including time zero by convention.
At an integer $z>2$, put
$$
 A_z(t,j)=2^{-t}3^j\#\{x:T^t x=z,\ Q_t(x)=j,\ t\text{ a record}\}.
$$
Write $A_z^*$ for the count with $3\nmid x$ and the same factor.
For $t\ge1$, $0\le j\le t$, we use
$$
 \begin{split}
 A_z(t,j)&\le C t^{-1/2}2^{-c(j-t/2)^2/t},\\
 A_z^*(t,j)&\ge c t^{-1/2}2^{-C(j-t/2)^2/t}
       \quad (3\nmid z,\ |j/t-1/2|\le\delta,\ t\ge t_0).
 \end{split}                                                    \tag{2}
$$
Here $\delta>0$ is a sufficiently small absolute constant.

For the first assertion in $|j-t/2|\le t^{2/3}$ use [Tilt (1)][t]
and Stirling's formula. In particular for $3\nmid z$ in that range
$$
 A_z(t,j)=2^{-t}\binom tj(a_z+O(t^{-1/3})),\qquad
             a_z=\lim_{t\to\infty}\sum_j A_z(t,j)\asymp1 .
                                                               \tag{3}
$$
For $3\mid z$ only an all-even inverse is possible. The indicated
version with weight $2^{-t}3^j$ is explicit in Tilt, and uniform
bounds for $a_z$ are [Flux §3][f]. For the remaining upper tail
use [Pressure (1)][p] with exponent $B=4$ and
$p=1/2+\epsilon(j/t-1/2)$ for a small constant $\epsilon>0$.
[Flux (6)][f] compares the weights. The log tilt
$j\log(2p)+(t-j)\log(2-2p)$ is at least
$c_1\epsilon (j-t/2)^2/t$ by Taylor's formula for small $\epsilon$.
The upper error $C_4t(p-1/2)^4$ is absorbed by taking $\epsilon$
smaller, and then so is $\frac12\log t$ outside the central range
up to a constant. This proves the first inequality.

For a central lower bound at a unit, take paths of length $t-2$
at the **same** positive grade. Write each start as $2^r w$
with w odd. If it is a unit multiply it by four. Otherwise use
$2^r(4w+1)$, which is a unit. Indeed $T(4w+1)=4T(w)$, so this
inserts two even steps after the first odd step. Both operations
preserve the strict final record. In the insertion case the new
suffixes beginning inside the inserted even pair have positive
score because the old suffix after that odd step has nonnegative
score. Preimages are at most two-to-one, and the normalizing
factor drops by four. Thus for each fixed $B$ and all sufficiently
large t, (3) gives
$$
                  A_z^*(t,j)\gg_B t^{-1/2}
                   \quad (|j-t/2|\le B\sqrt t).
$$

For $u=|j/t-1/2|\le\delta$ take $b=\max(1,\lceil t u^2\rceil)$
blocks of almost equal lengths $m_l$ summing to t, and set $m=t/b$.
At each internal cut prescribe the cumulative grade within
$\sqrt m$ of $(j/t)$ times the cumulative length. The initial
and final grades are exact. Every block grade is within
$6\sqrt{m_l}$ of $m_l/2$, since $u\sqrt m\le1$. Choose $\delta$
small and $t_0$ large so that the central estimate always applies.
Read the blocks backwards from z. Terminal records concatenate
to terminal records, and every new input for inversion is a unit
above 2 by [Flux (5)][f]. Distinct choices give disjoint paths.
The factors defining A multiply. Each block contributes at least
$c_2/\sqrt m$, and each internal cut has at least $\sqrt m$
choices. This gives $c_2^b/\sqrt m$ after decreasing $c_2$ if
necessary, proving (2).

## 3. No unknown coalescence time in the sum

Restrict to **one** component. Let $\mathcal Z$ consist of all
its positive integers z with $D_s(z)\le0$ for all $s\ge1$.
They are odd. These are the last records of [Flux §1][f] on
this component. Every launch has a unique such last record,
the **first** attainment of the future global maximum of D.
Indeed $D_s\to-\infty$ by $H(T^s x)\ge1$. Every incoming
strict record ending at a member of $\mathcal Z$ has this
property, even if the score later ties.

For some absolute $\eta>0$,
$$
                    \sum_{z\in\mathcal Z} H(z)^{-1+\eta}\ll1 .     \tag{4}
$$
This even holds summed over all components. In $[2^n,2^{n+1})$
there are at most $2^{n h_2(\theta)}$ candidates by testing
$Q_n\ge\theta n$ and the bijection between n-step parity words
and residues modulo $2^n$. Here $h_2$ is binary entropy.
Use $H(z)\ge z$ and take $\eta<1-h_2(\theta)$.

Two heights within a class differ by a power of two, by following
their trajectories to a common state at equal odd depth. Write
$k_i$ for the greatest member of $\log H(y)+\gamma i+\mathbb Z$
at most K. This lattice contains every log height in class i.
Each odd launch counted in $N_i(K)$ has a unique multiple by
a power of two at exact log height $k_i$. Thus $N_i(K)$ counts
**all** starts at that exact height in the extended class,
including even ones. Write $l_z=\log H(z)$ and let $i_z$ be the
class of z. For each z form
$$
                   j=i_z-i,\qquad t=k_i-l_z+\gamma j .
$$
Here t is integral. With invalid indices assigned zero, the exact
formula is
$$
          2^{-k_i}N_i(K)=
              \sum_{z\in\mathcal Z} H(z)^{-1} A_z(t,j).          \tag{5}
$$
Indeed an incoming path must have exactly these two clocks, and
conversely they force both the height and the class. The term at
$(0,0)$ uses $A_z(0,0)=1$. On a contributing row
$$
       j\le\theta t,\quad
       0\le (1-\gamma\theta)t\le t-\gamma j=k_i-l_z\le K .
$$
Thus the relevant clocks are bounded by a fixed multiple of K,
independently of the future of any representative of the class.

## 4. Proof of (1)

Abbreviate $J=J_i(K)$. For a contributing row,
$$
 J\le l_z+(j-K/d)^2/K
    \ll 1+l_z+(j-t/2)^2/(1+t)
$$
because $dj-K=2j-t-l_z+(k_i-K)$, $l_z\le K$ and $t\ll K$.
Either $t\ge K/3$ or $l_z\ge 2K/3-1$. In the second case part
of $2^{-\eta l_z}$ absorbs $\sqrt K$. Thus (2), (4), (5) give
the upper bound of (1), including the extra 1 by $J\le K$.

For the lower bound it suffices to consider $J\le\epsilon K$
and K sufficiently large, since otherwise the 1 suffices with a
larger C. Use an optimizing j and a unit $z\in C_{i+j}$ with
$l_z\le h_{i+j}+2$, using $4w+1$ for a nonunit minimizer w.
The point z **need not** belong to $\mathcal Z$. The same
integral clock $t=k_i-l_z+\gamma j$ has $t\asymp K$ and
$$
                (j-t/2)^2/t\ll 1+J.
$$
Taking $\epsilon$ sufficiently small gives the central range
$|j/t-1/2|\le\delta$ in (2). All the strict paths to this one
z contribute to the desired cell, whether or not t is their
last record. Apply the lower bound in (2) and $l_z\le J+2$
to finish.

## 5. Moving classes and total variation

Write
$$
  B=\sum_{z\in\mathcal Z} a_z/H(z),\qquad
  g(u)=\sqrt{d/\pi}\exp(-d^3u^2/4),
$$
with $a_z=0$ on multiples of three. We have $0<B\ll1$.
Indeed choose a forward odd step from any escaping launch. The
output is a unit, as are all subsequent states, including the
last record taken from that output. Then (3) gives positivity
and (4) gives finiteness.

For this fixed component put
$$
  e_i(K)=2^{-k_i}N_i(K)-\frac{B}{\sqrt K}
                  g\!\left(\frac{i+K/d}{\sqrt K}\right).
$$
Then
$$
             \sqrt K\sup_i |e_i(K)|+\sum_i |e_i(K)|\to0.          \tag{6}
$$
In fact for each fixed z, when $u=(i+K/d)/\sqrt K$ stays
bounded, $t=2K/d+O_z(\sqrt K)$ and $2j-t=-du\sqrt K+O_z(1)$.
Use (3) and the ordinary binomial local limit to obtain
$\sqrt K A_z(t,j)=a_z g(u)+o(1)$ uniformly on compact sets.
For nonunits only $j=0$ is possible. The Gaussian upper in (2)
bounds the tails for fixed z because $t\asymp K$ on contributing
rows for large K. This gives both norms separately for one z.

For domination in the sum norm, put $L=K-l_z\ge0$. Then
$L-1\le t\le L/(1-\gamma\theta)$ and
$2j-t=dj-L+O(1)$. For $L\ge2$ sum the Gaussian upper over
the distinct integers j, obtaining $O(1)$, and for smaller L
there are boundedly many terms. For the scaled supremum use
$t\ge K/3$ or $\sqrt K\ll 2^{\eta l_z}$. Apply (4) and dominated
convergence to (5) to obtain (6).

The rounding in (6) cannot simply be suppressed. For example
$$
               2^{-K}\sum_i N_i(K)\longrightarrow
                     B/(d\ln 2).
$$
Indeed $2^{k_i-K}=2^{-\{K-\log H(y)-\gamma i\}}$. Its mean
over long consecutive strings tends to $1/(2\ln2)$ uniformly
in the initial phase, by irrational rotation (bound the jump by
continuous majorants and minorants). Partition a bounded range
of u into small intervals, then use the Gaussian tails and
$\int g=2/d$. Without rounding, $\sum_i 2^{-k_i}N_i(K)\to2B/d$.

## 6. When the fixed-class exponent exists

For fixed i let $\nu=\liminf_{n\to\infty}h_n/n$ and
$s=s_\nu$ be the unique solution in $[\gamma-1,1]$ of
$$
              \log(3^{s-1}/(2^s-1))=\nu s .
$$
By [Radii (3)][r] the upper limit of $\log N_i(K)/K$ is s.
For **any** sequence $K\to\infty$ we obtain
$$
 \frac{\log N_i(K)}{K}\to s
 \quad\Longleftrightarrow\quad
 \frac{h_{i+\lfloor K/(a-\gamma+\nu)\rfloor}}
             {i+\lfloor K/(a-\gamma+\nu)\rfloor}\to\nu,\qquad
                    a=(1-2^{-s})^{-1}.                          \tag{7}
$$
In particular the exponent has a full limit precisely when
$h_n/n$ does.

To verify the small changes of index below, note
$\gamma-4\le h_{n+1}-h_n\le\gamma-1$.
Use a forward odd step from a minimizer for the upper bound.
For the lower bound replace the next minimizer by a unit at
most four times as high if needed, then use an inverse gap 1
or 2. When $\nu=0$, we have $s=1,a=2$ and (1) gives exactly
(7), since $J=o(K)$ is equivalent to a minimum of log height
$o(K)$ within $o(K)$ of the tested date. This also works
for arbitrary moving i in the formulation with $o(K)$.
When $\nu>0$ necessity follows from [Radii §5][r] applied at
$k_i=K+O(1)$ and the same bounded step size. For sufficiency
repeat [Radii §4][r] with $j=\lfloor K/(a-\gamma+\nu)\rfloor$
and a unit within two log units of the minimum at $i+j$.
Now $t=k_i-l_z+\gamma j$ has $t/j\to a\in[2,3]$.
[Every row (1) and its lower bound along limits][er] give log
count at least $j(a h_2(1/a)-\gamma)+o(K)=sK+o(K)$ by the
defining equation of s. A terminal minimum of multiplier as
used there suffices. No $\theta$ condition is needed here.

**Limit of the argument.** An escape would produce a positive
moving profile toward negative class indices. No fixed class
needs to carry positive density. In particular neither (6) nor
the strict loss in (1) when the tested minima grow supplies a
contradiction. Ruling out a positive total mass B is still open.

[check_calendar.py](check_calendar.py) tests the finite identities
including class shifts, exact record rows and unit insertions on
finite portions of the tree entering 1. It does not test the
existence of an escape or certify any asymptotic input.

[f]: https://github.com/GettysburgResearch/collatz/blob/8f9e1e1801c23eb113a15dc18e29d53f069ad6cc/research/inverse-circuits-20261220/records/FLUX.md
[t]: https://github.com/GettysburgResearch/collatz/blob/8f9e1e1801c23eb113a15dc18e29d53f069ad6cc/research/inverse-circuits-20261220/records/TILT.md
[p]: https://github.com/GettysburgResearch/collatz/blob/8f9e1e1801c23eb113a15dc18e29d53f069ad6cc/research/inverse-circuits-20261220/records/PRESSURE.md
[r]: https://github.com/GettysburgResearch/collatz/blob/f80911e47f0b8fc23db127e866bc8c3761b1795d/research/adelic-synthesis-20261216/sustain/audit/RADII.md
[er]: https://github.com/GettysburgResearch/collatz/blob/f80911e47f0b8fc23db127e866bc8c3761b1795d/research/adelic-synthesis-20261216/sustain/audit/EVERY_ROW.md
