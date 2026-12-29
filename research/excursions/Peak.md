# A pre-descent peak law and two independent clocks

**Explore · PROPOSED.** The object here is the first excursion
of an ordinary integer trajectory above its own launch. We count
**launches**, with multiplicity even when paths merge. We use
[Beyond](Beyond.md), including the finite-place Subspace Theorem
in its proof, and classical elementary random walk limit laws.
[Late](Late.md) supplies a second route through exponent .0702.
An independent prefix proof suffices for a smaller power range
as explained in §5. No ordinary convergence assumption is made.

## 1. The law

Let $T(2x)=x,\ T(2x+1)=3x+2$. Take $x$ uniformly on any
interval of $2^k$ consecutive positive integers, or on any of the
odd-step progressions of [Late](Late.md) of that cardinality.
Write
$$
 D=\inf\{j\ge1:T^jx<x\},\qquad
 A=\inf\{j\ge0:T^jx\ge H x\},\qquad
 P=\sup_{0\le j<D} T^jx/x ,
$$
using infinity for an empty hitting time.
Uniformly as $H\to\infty$ with $H\le C\,2^{.09046k}$ for
any fixed $C>0$,
$$
             \boxed{\Pr(A<D)=\Pr(P\ge H)
                       \sim \frac{0.31614044741027858\ldots}{H}.} \tag{1}
$$
This is an unrestricted-time statement. The peak law
conditional on $P\ge H$ is consequently Pareto after division by
$H$, with limiting tail $1/t$ at each fixed $t\ge1$.

Put $z=\log_2 H,\ \gamma=\log_2 3,\ u=3\gamma/4-1,\ \alpha=1-\gamma/2$.
Condition on $A<D$. Then with probability tending to one
both clocks finish within $0.92 k$ steps, and
$$
 \left(\frac{A-z/u}{\sqrt z},\
        \frac{D-A-z/\alpha}{\sqrt z}\right)
   \ \Longrightarrow\
   \mathcal N\left(0,\frac{3\gamma^2}{16u^3}\right)
       \ \otimes\
   \mathcal N\left(0,\frac{\gamma^2}{4\alpha^3}\right).            \tag{2}
$$
One may assign any fixed value to the second coordinate on
nonreturn. In particular the climb and the return take about
$5.30\log_2 H$ and $4.82\log_2 H$ steps respectively. This is
a law for **rare high excursions**, not the ordinary duration
without conditioning.

For the unshortened map $3x+1$ without the immediate halving,
the pre-descent peak ratio has tail asymptotic
$0.63228089482055716\ldots/H$. Indeed every peak of shortcut
ratio greater than one is achieved just after an odd step.
The corresponding raw maximum is twice that height. If the
shortcut has no gain, the raw peak is at most twice the launch.
Here both (1) and (2) otherwise use the shortcut convention.

For comparison, [SharpPassage][sharp] treats two-sided ordinary
peak probabilities up to one bit-length, [rStation 232][p232]
proves an order estimate with a second arm, and [rStation 249][p249]
studies the distribution of *distinct* first outputs above a
common absolute height using an inverse tilted law. The distinctions
between a relative and an absolute peak, and between launches and
distinct outputs, matter for the constant.

## 2. One change of measure

The first $k$ parities form a uniform binary word by the
parity bijection, also on the progressions above. Extend to an
infinite fair word for analysis. Write $S_j=\gamma J_j-j$
for the corresponding walk. Under a new probability $\mathbb P_+$
let the one-probability be $3/4$ instead of $1/2$. Its density
through date $j$ relative to the original fair law is precisely
$2^{S_j}$. Write
$$
       T_z=\inf\{j:S_j\ge z\},\quad O_z=S_{T_z}-z,\quad
       T_-=\inf\{j\ge1:S_j<0\}.
$$
The drift under $\mathbb P_+$ is $u>0$. Under the fair law
it is $-\alpha<0$. At the finite or infinite upper crossing
one obtains by summing on $T_z=j$
$$
          \Pr(T_z<T_-)=2^{-z}\mathbb E_+
                       [2^{-O_z}\mathbf1_{T_z<T_-}].             \tag{3}
$$
The same identity holds with bounded tests of the stopped
prefix inside both expectations. After the crossing use a fresh
**fair** continuation. There is no claim that future bits of an
ordinary launch past date $k$ are fair.

Let $B$ be the first strictly positive ladder height of the
tilted walk and $\pi=\mathbb P_+(T_-=\infty)$. Its successive
strict ascending ladder heights have iid increments distributed
as $B$. They have $0<B\le\gamma-1$, and their law is nonarithmetic
since both $\gamma-1$ and $2(\gamma-1)-1$ occur, with irrational
ratio. The renewal overshoot theorem gives
$$
        O_z\Rightarrow O,\qquad
        \Pr(O\in dt)=\frac{\mathbb P_+(B>t)}{\mathbb E_+ B}\,dt.
$$
For example apply the nonarithmetic key renewal theorem to
the tail integral for strict overshoot, with integrand
$\mathbb P_+(B>s+t)$ in the distance $s$ to the boundary.
It is bounded, decreasing and compactly supported. The mass
at an exact hit tends to zero by bounding a renewal atom
by the renewal measure of arbitrarily short intervals and
using Blackwell's theorem. This also handles non-strict crossing.
Any fixed initial word does not change the limiting overshoot
law, by restarting at its final value. Truncate the lower
survival test at a fixed large time and then send that time
to infinity. The missed probability is bounded by the chance
of a late negative visit, exponentially small by positive drift.
Thus the constant in (3) is
$$
             C_*=\pi\,\frac{1-\mathbb E_+2^{-B}}
                                  {(\ln2)\mathbb E_+ B}.          \tag{4}
$$
It is positive since an initial run of ones buys arbitrarily
high initial slack and the tilted walk has a finite infimum
almost surely.

## 3. The clocks in the model

For a bounded-increment random walk of positive mean $d$ and
variance $\sigma^2$, the time to level $z$ has limiting normal
law after centering at $z/d$ and scaling by $\sqrt z$, with
variance $\sigma^2/d^3$. Indeed at a fixed date $j$ the
maximum through $j$ minus the value there is tight by reversal
of increments and the finite infimum. Apply the ordinary CLT
at $j=\lfloor z/d+t\sqrt z\rfloor$. This also holds for a
strict crossing.

Under $\mathbb P_+$ this normal limit for $T_z$ is independent
in the limit of the overshoot and each fixed initial word.
To see this, stop at $z-z^{1/4}$. The remaining distance
is $z^{1/4}+O(1)$ so its overshoot has the same limiting
law uniformly in the first overshoot. Its remaining time
is $o_{\Pr}(\sqrt z)$ by the positive drift. A fixed initial
word changes the initial distance and time by bounded amounts.
The same truncation as in §2 now includes the test $T_z<T_-$.
The tilt correction in (3) is a bounded function of the
overshoot. Hence under the conditional fair experiment the
climb has the first normal limit in (2). The return uses
the opposite of a new fair walk to cross $z+O_z$, with
$O_z$ bounded, giving the second normal independently.
In particular
$$
             .09046(1/u+1/\alpha)<.92,
$$
so with conditional probability tending to one the experiment
ends before $0.92 k$. The event of a high crossing on the fair
experiment which fails to do so has probability $o(1/H)$.

## 4. Back to actual integers

Discard $x<2^{k/2}$ at cost $o(1/H)$. Through date $k$, while
all earlier actual states are at least $x$, the actual
logarithmic ratio is between $S_j$ and $S_j+\epsilon_k$,
with $\epsilon_k=O(k2^{-k/2})$ by summing the positive odd
corrections. This includes the first step dropping below $x$.
By [Beyond (1)](Beyond.md), actual upper hits at or after $k$
before first descent cost $o(1/H)$.

Before date $k$ the actual upper event contains the model
event with the same date cutoff. It is contained in the event
that $S$ reaches $z-\epsilon_k$ before going below
$-\epsilon_k$. The latter, even without the date cutoff, has
the same asymptotic (3)–(4). Indeed every fixed prefix has
the same sign tests for large $k$ since the walk never revisits
zero, and late lower hits under the tilt have uniformly
vanishing probability after truncation. Thus the events differ
on a set of probability $o(1/H)$. For the dates themselves
there are two possible rounding issues.

1. A crossing of $z-\epsilon_k$ before reaching $z$ requires an
   overshoot at the former threshold of at most $\epsilon_k$.
   By the tilt and continuity of the limiting overshoot this
   costs $o(1/H)$.
2. At the fair return below zero, the undershoot has a
   continuous limiting law by the identical renewal argument
   on the sign-reversed fresh fair tail. Its ascending ladder
   has possible values 1 and $2-\gamma$, with irrational ratio.
   The initial distance is $z+O(1)$ uniformly. Thus with
   conditional probability tending to one the undershoot
   exceeds $\epsilon_k$, so the actual return occurs exactly
   there. Earlier actual return is impossible on this coupling.

These estimates give (1)–(2) for the true trajectories. More
strongly, the coupling identifies the entire stopped parity
prefix with probability $1-o(1)$ under the high event.

## 5. Inputs and exact constants

If one only wants $H\le 2^{v k}$ for a fixed
$v<1-H_2(1/\gamma)$, the count of words with
$S_k\ge-O(1)$ is already $2^{k H_2(1/\gamma)+o(k)}$ by
the binomial bound. It covers all late events after removing
the small launches in §4. Thus that range needs no Subspace
Theorem or entropy replacement argument.

[constants.py](constants.py) propagates both one-sided killed
walks for 1,400 steps with integer path weights. With
$r=.966>(\sqrt6+\sqrt2)/4=\mathbb E_+2^{-S_1/2}$ the missed
negative visits after step $n$ cost at most $r^{n+1}/(1-r)$.
The remaining mass before the first strictly positive step
is known exactly, bounding its omitted contributions to the
two moments because both integrands are in $[0,1]$.
Rational logarithm enclosures give
$$
       .3161404474102785832<C_*<.3161404474102785833 .
$$
This is a numerical check of (4), separate from proving the
asymptotic transfer.

[sharp]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/SharpPassage.md
[p232]: https://rstation.ai/problems/collatz/papers/232
[p249]: https://rstation.ai/problems/collatz/papers/249
