# Three different ordinary outcomes on consecutive integers

**Explore · PROPOSED, SOURCE-QUALIFIED.** We use the common-tape
calculation in [Chambers](Chambers.md), the elementary comparison
in [Reading](../one-even/Reading.md), and the proposed angular and
natural-mean inputs specified in [One §2, items 1–2](../one-even/One.md).
The all-height conclusions in §3 also use the record estimates of
[Records](../one-even/Records.md). No extra even multiplication is
used in any of the trajectories here.

## 1. Three consecutive integers

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$. Let $A,B,C$ be three disjoint
sets of positive natural densities whose indicators are invariant
under $T$ above a fixed cutoff. Then for $X$ uniform on the ordinary
integer octave $[2^n,2^{n+1})$,
$$
       \Pr(X\in A,\ X+1\in B,\ X-1\in C)=n^{-3/2+o(1)} .           \tag{1}
$$
The order of the labels is arbitrary. For instance one can require
a visit to 5, a visit to 85 and a visit to 341 in any assigned order.
Each of these odd units maps straight into the powers of two under
the ordinary shortcut, and their preceding visit sets have positive
density by the record lower bound and natural means.

More generally, for each fixed $r$ there are fixed integer offsets
$d_1,\ldots,d_r$ such that for **any** $r$ disjoint such sets of
positive density the specified outcome on $X+d_i$ has probability
$n^{-r(r-1)/4+o(1)}$. For the upper bound any fixed distinct offsets
suffice. Indeed expose the first $\lfloor n/3\rfloor$ bits of $X$.
Any join at that date forces equal labels since actual states have
stayed above the cutoff. Apply [Chambers (1)](Chambers.md).
The same upper bound applies to the probability of $r$ different
all-time merger components even without specifying any labels.

### Lower bound on the actual octave

Take the translates of Chambers §4, in particular $0,1,-1$ for (1).
Let $f_i$ be the prescribed indicators, with means $p_i>0$.
Use $\gamma=\log_2 3,\ \alpha=1-\gamma/2$, $Rv=\{v+\gamma\}$
and $f_{i,m}(v)=f_i(\lfloor2^{m+v}\rfloor)$ on $[0,1)$.
For all large $m$ choose integers $k_1<\cdots<k_r$, bounded in
absolute value by $C\sqrt m$ and separated by at least $\sqrt m$,
such that
$$
       \int\prod_i f_{i,m}(R^{k_i}v)\,dv\ \ge \tfrac12\prod_i p_i .
$$
In fact average each $k_i$ independently over disjoint intervals
of length $\lfloor D\sqrt m\rfloor$ with gaps at least $\sqrt m$.
The shifted rotation averages are $L^2$-close to the respective
constants by One (1) for large fixed $D$, and the products telescope
with all factors bounded by one.

Apply Reading at each chosen center with offset allowance $m^{F}$,
where $F>2+s_r$. Choose a sufficiently small fixed $\xi>0$.
A union of the fine cells of Lebesgue measure at least
$\nu=\frac14\prod_i p_i$ then reads **all** the prescribed labels
for all states within $m^F$ of $3^{j_i}2^{m+v}$,
$|j_i-\alpha k_i|\le\xi\sqrt m$.

Choose $h=\delta n+O(1)$ integral, $t=8h$, $m$ an integer satisfying
$$
                  |n-(m+\alpha t)|<\nu/10 .
$$
Here $\delta>0$ is sufficiently small and fixed, to be chosen below.
Such an $h$ exists by irrational rotation by $8\alpha$. A finite
initial orbit is a $\nu/10$-net, so the adjustment is bounded
independently of $n$. Sample $v$ uniformly and put
$X=\lfloor 2^{m+\alpha t+v}\rfloor$. Discard cells outside or
straddling the desired octave, losing at most $\nu/10+o(1)$ in
measure. On the remaining cells the first $h$ bits of $X$ are
uniform up to exponentially small total variation error. As in
[One §3](../one-even/One.md), the real length of the input interval
per cell is comparable to $2^{\alpha t-\lceil m^{2/3}\rceil}$,
and $8\alpha>1$. Globally the first $t$ bits are also uniform up
to exponentially small error. The latter assertion is on the entire
original $v$ interval before restricting to cells.

Select on the first $h$ bits the event that each odd count $Q_i(h)$
satisfies
$$
      |Q_i(h)-h/2-\alpha k_i|<\xi\sqrt m/3.
$$
By Chambers (2) its probability $p_*$ on a fair tape is at least
$n^{-s_r-o(1)}$. The scaled centers $\alpha k_i/\sqrt h$ stay in a
fixed compact subset of the open ordered chamber. On the whole fair
tape, conditional on this prefix, each arm has ordinary independent
fair increments marginally from $h$ to $t$. By Chebyshev the chance
of any centered increment sum exceeding $\xi\sqrt m/2$ in absolute
value is $O_r(\delta/\xi^2)$. Fix $\delta$ small enough that this is
less than $\nu/4$. Thus simultaneous success on good cells costs at
most $\nu p_*/4$ in this step, plus the global period error.
We did not condition later increments on the cell.

At date $t$ the actual integer states differ from
$3^{Q_i(t)} 2^{-t} X$ by the real affine offsets starting from $d_i$.
On fair bits their expected absolute values are $O(t+1)$ by the
recursion in Chambers (3). The probability any exceeds $m^F/2$ is
$O(m^{1-F})=o(p_*)$. Rounding the real input costs $o(1)$ on the
selected count windows. With $j_i=Q_i(t)-t/2$ this is exactly the
reading test, since $3^{Q_i(t)}2^{-t}2^{m+\alpha t+v}=3^{j_i}2^{m+v}$.
The labels pull back along all these ordinary trajectories by the
deterministic height bound $Tz\ge z/2$. We have retained Lebesgue
measure $\gg \nu p_*$ inside the octave. Each integer has mass
$O(2^{-n})$, proving the lower bound. In particular, the small
probability of the selected prefix was never subtracted from an
uncontrolled additive angular error.

## 2. One prescribed neighbor on an ordinary path

For **any fixed nonzero integer** $d$ and label $f$ of positive mean
as above, consider a state $w=T^i x$ and the ordinary trajectory
starting at $w+d$. Ask for $i\ge1$, $w>R$ before the path of $x$
first enters $[1,R]$, and
$$
              2^{b(\lfloor\log_2 w\rfloor)}\mid w,\qquad f(w+d)=1.
$$
Take $R>|d|$ and $b$ nonnegative, nondecreasing and integer-valued.
For every fixed such $R$ almost every $x$ admits any prescribed
finite number of distinct choices of $w$ if
$$
              \sum_{k\ge1}(1+b(k))2^{-b(k)}/\sqrt k=\infty.        \tag{2}
$$
When the series converges, the upper density allowing a label
**change** $f(w+d)\ne f(w)$ in this test tends to zero as
$R\to\infty$.

Here are the modifications to [Threshold](../one-even/Threshold.md).
In the lower-bound trials put $Y_i=X_i+d$ with no grade bonus.
After $b$ zero departures from $w$, the relation is
$$
       Y_{i+b}=3^g X_{i+b}+T^b(d),\qquad g=Q_b(d).
$$
For negative $d$ use the same integral shortcut on negative states,
which remain negative. For either sign $|T^b d|\ge1$ and
$|T^b d|\le |d|2^{2g-b}$, by the even halvings and at most doubling
on odd steps. Thus $b/2-O_d(1)\le g\le b$. In the lower bound
increase $b$ to at least a fixed $b_0(d)$ so $g\asymp 1+b$.
This preserves divergence. The trial recursion, waiting estimates
and likelihood of [Rare](../one-even/Rare.md) apply unchanged.
For a fixed trial date the real intercept changes by $d$, still
costing $O_d(t+1)$ in expected absolute value. The lower-bound test
uses states of size tending uniformly to infinity. All dates in the
chosen trial are above the cutoff.

For amplification use the indicator of a sighting in $(R,M]$
at any **nonnegative** date before entry in $[1,R]$. This is invariant
above $M$. The new high sightings in the improvement step have positive
date, and at fixed $M$ the initial state lies above $M$ on a set of
density one. The record argument and disjoint successive windows
of Threshold §2 now give the claimed choices. For convergence use
the same conditional prefix at a preceding record as in Threshold
§3. After $b'$ zero departures the gap is $O(1+b')$ and
$\log(1+|T^{b'}d|)=O_d(1+b')$, sufficient for Pair (P). Here the
site height is $w$ itself, which is still at least $2^{3k/4}$ in
that argument. For the step from units to all integers, the states
through the first odd departure with fixed initial two-order have
bounded two-order and cannot pass a growing divisibility test.
The remaining image is a unit. This proves the convergent case.

## 3. The local alternative is unique at high sites

Take $0<\theta<1/6$. For any fixed finite list of disjoint labels as
in §1, choose any divergent schedule (2). With lower density tending
to one as $R\to\infty$, both of the following hold on a single
ordinary path before entry in $[1,R]$.

* Each prescribed label can be seen at $w+1$ at a separate, permitted
  high state $w$. One may require any fixed finite number of appearances
  of each.
* At **every** high state $w$ along that path, the ordinary trajectories
  from the whole integer window $|j|\le 2^{k^\theta}$ about $w$,
  $k=\lfloor\log_2 w\rfloor$, give at most two distinct values at
  date $\lfloor k/4\rfloor$ from that window.

This follows from §2 and [Windows (4)](Windows.md). The only other
value, when present, may depend on the location along the path.
This dependence is essential even for fully known mutually exclusive
targets such as 5, 85 and 341.

In particular if a nonconvergent ordinary start exists, the failure
set is another positive-density label by the record lower bound
(applied to a unit on its path, doubled up to any fixed high level).
Its presence as one local alternative would be forced along almost
every converging trajectory. The estimates do not rule out a global
partition into distinct components. They control the local options
at one state, with the surviving alternative allowed to change.
