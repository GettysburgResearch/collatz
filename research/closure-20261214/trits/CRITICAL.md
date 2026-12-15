# A sharp obstruction to extending the strict cover

**Written construction.** Use the notation of [the block law](BLOCKLAW.md). At any fixed positive linear margin $S_t=t-(\log_2 3)q_t>a t$, $a>0$, [the unscaled cover](COVER.md#5-every-positive-linear-margin-works) gives a uniform neighborhood estimate at every ordinary root. Here we show maximal failure at zero linear margin. Even the simultaneous constraints
$$
   A_t=\frac{3^{q_t}}{2^t}\le\frac1{1+t}\quad(t\ge1),\qquad
   \text{no seven consecutive zeros or three consecutive ones}     \tag{1}
$$
allow the intercepts to cover a fixed real interval to arbitrarily high precision. All logarithms below are base two.

* For every $N\ge1$ and every specified finite unit trit class there is a positive odd root $y$ in that class for which the intercepts of ordinary **first hits**, obeying (1), are a $2^{-N}$-net of $[1,2]$. The sources are odd, and every state strictly before the hit is greater than $y$. These first hits are prefixes of **one** outward word, so all the sources lie on a single ordinary trajectory. The target may be required to go straight to one in one accelerated odd step. Its trit depth and the word length used for the construction are $O(2^N+d)$ for an initial class of depth $d$. Here trit depth means digits prescribed, not the height of this particular target.
* Alternatively, using the progression estimate of BLOCKLAW, the root may be required to belong to the precursor tree of **any** specified positive unit $a$, with $\log(y/a)=O(2^N+d)$. Thus the obstruction is present in every such tree even at a controlled height cost.
* On a dense countable intersection of open subsets of the trit units, **each** $r\in[1,2]$ occurs as the exact real intercept of continuum many legal infinite paths satisfying (1).
* Even with the slope requirement of (1) **forever**, the *unnormalized harmonic mass* of an arbitrarily small open subinterval of $[1,2]$ can be made arbitrarily large at such terminating ordinary targets. The mass here uses the full harmonic law. The bounded-run requirement in this assertion applies to the selected finite prefix.

All except the height alternative in the second item and the harmonic mass interpretation in the last item are elementary. The trit roots in the third item are not asserted to be positive integers. The first item varies the ordinary target with the requested precision. It does not contradict nullity at a fixed ordinary root.

## 1. Steering from any trit class

Read bits in outward order with the usual composition
$$
                 F_w(s)=\beta_w+A_ws,\qquad F_{uv}=F_u\circ F_v .
$$
Every word of grade $q$ prescribes exactly one trit class modulo $3^q$ for its legality. On that class the endpoint $z_w=(z-\beta_w)/A_w$ is an affine bijection onto $\mathbb Z_3$ and the same holds for any fixed number of extra digits. In particular, after a legal prefix has consumed all prescribed trits of the root, an **arbitrary** finite suffix may be imposed by lifting the root in its original class. One extra trit ensures a unit endpoint.

Start in a specified unit class modulo $3^d$, $d\ge1$, and choose any single unit lift temporarily. At each unit state $z$ there is an
$$
                     e\in\{4,5,6,7\}
$$
for which $0^{e-1}1$ has unit endpoint $(2^e z-1)/3$. Two of the four exponents work modulo three, and at most one of those gives $2^e z\equiv1\bmod9$. Take $d$ such blocks. Their legality is fixed in the original class, even if subsequent lifts change the endpoint. Each block has slope at most $3/16$ and intercept at most $1/16$. The prefix formed by any number of them has intercept at most $1/13$.

Choose a large integer $M\ge d+20$ to be set below. Append $M$ more blocks $0001$. All choices after the first $d$ blocks are made before taking the final lift. These initial blocks satisfy (1) on every raw prefix. Indeed $3/2^e\le1/(1+e)$ for $e\ge4$, and $2^{-j}\le1/(1+j)$ along initial zeros. Bounds of this form concatenate because $(1+i)(1+j)\ge1+i+j$.

For the remaining word use only the two blocks
$$
 \begin{array}{c|cc}
       & A & \beta\\ \hline
  01   & 3/4 & 1/4\\
  011  & 9/8 & 5/8 .
 \end{array}
$$
At a block boundary of length $t$ put $P_t=(1+t)A_t$. Use $011$ when $P_t<1/4$ and $01$ otherwise. After the initial blocks $P_t$ is below $1/4$. At a large boundary $011$ multiplies $P_t$ by $(9/8)(1+3/(1+t))$, between $9/8$ and $3/2$. Block $01$ multiplies it by $(3/4)(1+2/(1+t))$, between $3/4$ and one. Thus the first boundary $T$ with $P_T\ge1/4$ has
$$
              4M\le T\ll M,\qquad
      3/16\le P_t\le3/8\quad\text{at all boundaries from }T.       \tag{2}
$$
The upper bound on $T$ follows since the initial slope is at least $(3/128)^{d+M}$. Before and after $T$, internal prefixes obey (1) as well. Their slopes are at most the preceding boundary slope, and the time factor increases by at most $1+2/(1+t)$. The run constraints follow from the block forms. The intercept at $T$ is less than $1/2$ for sufficiently large $M$. Indeed the preceding $011$ series adds at most $5 A_T$, by the geometric sum, after the initial intercept at most $1/13$.

By (2), subsequent boundary increments in the intercept are bounded below by $c/(1+t)$ and above by $1/(1+t)$. The spacing in time of boundaries is two or three. Thus the first boundary with intercept at least $2$ occurs at time $O(M)$, by summing the harmonic series up to a sufficiently large fixed multiple of $T$. All jumps after $T$ are at most $1/(4M)$. Take $M$ a sufficiently large absolute multiple of $d+2^N$. The indicated net is attained by the boundary prefixes ending in one.

Every prefix ending in one has an odd source. Choosing an odd integer lift $y>8$ realizing the word, for each raw prefix in this construction with positive length and intercept at most $3$ we have
$$
                    X_t=(y-\beta_t)/A_t\ge2(y-3)>y .
$$
This applies throughout the word up to the first crossing of $2$. Thus the constructed sources give first hits with the claimed inequalities, including at the intermediate even states. If needed, take one additional steering block and impose the unit endpoint so the selected boundary states are all units.

## 2. Ordinary roots in the same prescribed basin

Let $b$ be the resulting specified root class modulo $3^D$ with $D=O(d+2^N)$. To arrange a single accelerated step to one, solve
$$
                 2^j\equiv1+3b\pmod {3^{D+1}},
                 \qquad y=(2^j-1)/3 .
$$
The powers of $4$ generate the units congruent to one modulo three, since $v_3(4^{3^k}-1)=k+1$ by induction. Thus arbitrarily large even $j$ are available. These $y$ are positive odd units and obey the specified congruence.

For the second alternative fix the positive unit $a$. Use (5) of BLOCKLAW at length $t$ a sufficiently large constant times $D+1$, with root $a$, first forward bit one and terminal trit test $\mathbf1_{x\equiv b\bmod 3^D}$. Summing over central grades gives weight
$$
                  \tfrac12 3^{-D}\big[\Lambda(a)+O(t^{-5})\big]>0
$$
by the uniform unit floor and row mass there. This produces an odd $y$ with $T^ty=a$ and $y\le 2^t a$. To guarantee $y>8$, one can prescribe a bounded number of extra trits excluding the eight small integers. To guarantee $y\ge a$ if desired, for $a>2C_0$ use $y=(a-\beta)2^{S_t}$ with $\beta\le C_0$ and central grade. For $a\le2C_0$ exclude all such integers by a bounded number of extra trits. This proves the height alternative. In particular this construction cannot discriminate between termination and escape.

## 3. Infinite representations at residual trit roots

The steering word from §1 has a useful extra property. For each boundary after $T$ consider the open interval of intercepts available if the remaining normalized intercept is in $(1,2)$,
$$
                        (\beta_t+A_t,\ \beta_t+2A_t).
$$
The next block gives the interval with normalized endpoints $1,7/4$ for $01$, or $7/4,23/8$ for $011$, in coordinates $(r-\beta_t)/A_t$. In both cases this interval overlaps $(1,2)$. The first interval lies below one for sufficiently large $M$, and the last lies above two. Thus these finitely many intervals cover $[1,2]$.

For each integer $m\ge1$ the trit units admitting some such finite collection of legal block prefixes, with unit endpoints, at least $m$ initial contracting blocks, the run and slope constraints (1), and the displayed covering property form an open dense set. Openness follows from the finite trit tests. For density use §1 with $M$ as large as needed and impose a unit endpoint. Every earlier boundary is a unit since a nonunit would allow only zeros thereafter.

Intersect these countably many sets and impose the same conditions at every reachable unit endpoint of every finite word. This still gives a dense countable intersection of open sets: on each clopen domain where a word is legal and has unit endpoint the endpoint map is a homeomorphism onto the units, and off that domain there is no constraint. Use completeness of the trit space, or choose nested closed trit balls inside each successive dense open condition.

Given $r\in[1,2]$, select one of the prefixes in the covering and replace $r$ by $(r-\beta_t)/A_t\in(1,2)$ at its endpoint. Continue indefinitely. Condition (1) persists on concatenation, and the unrepresented real tail tends to zero since it is bounded by twice the current slope. At every selection there are options with arbitrarily many initial contracting blocks followed by steering blocks. To make the parsing explicit, use only words consisting of an initial sequence of blocks $0^{e-1}1$ ($4\le e\le7$) and then a nonempty sequence of $01$ or $011$. Each return to a run of at least three zeros starts a new contracting stage after steering. Choosing two different initial contraction lengths at every stage gives continuum many distinct infinite words. This proves the third assertion.
## 4. Many disjoint contributions to the harmonic mass

For a nonempty open interval $I\subset(1,2)$ we claim
$$
 \sup_y H(y)P_y\big\{\beta_\infty\in I,\,
                A_t\le(1+t)^{-1}\ \text{for all }t\big\}=\infty,  \tag{3}
$$
where the supremum may be restricted to the terminating odd targets of §2 in **any** prescribed finite unit class. Here $P_y,H$ use [BLOCKLAW](BLOCKLAW.md), including its source qualifications. The chosen finite prefixes obey both parts of (1) and come from ordinary first hits. There is no run restriction on their subsequent infinite tails.

Choose a compact interval of positive length inside $I$. We first show that one steering word of §1 with sufficiently large $M$ supplies positive weight bounded below independently of the prescribed trits. Use $D_t=22t-35q_t=(35/\alpha)(S_t-\rho t)$ as before. Along this word consider the positive dates at which $D_t$ is a weak minimum of all scores up to that date. Call them cuts. They end in one. The boundary $T$ is itself a cut: the contracting blocks have positive prefix scores and the following $011$ blocks drop by four each, attaining their minima at their ends. Also $D_T<0$ by (2) for large $T$.

At every raw date from $T$ through the end of steering,
$$
                  3/32\le (1+t)A_t\le1 .
$$
This follows from (2) and the internal slopes of the two steering blocks. Thus $S_t=\log(1+t)+O(1)$. There is a fixed integer $L$ such that $D_{t+L}<D_t$ for every such pair of dates when $T$ is sufficiently large. Indeed $S_{t+L}-S_t\le\log(1+L/(1+t))+\log(32/3)$, whereas $\rho L$ may be taken larger than five. Hence the gaps between cuts, including the last unfinished gap, are bounded by $L$ after $T$.

Retain cuts with intercept in the chosen compact interval. For a cut at $t$, the increase of the intercept before and including the next cut is at most $L/(1+t)\ll A_t$. The jumps between cuts tend uniformly to zero as $T$ increases. Since the path crosses the whole chosen interval, it follows that
$$
                          \sum_{\rm retained} A_t\gg_I1.
$$
Take the final root class to ensure unit endpoints on this word. At each retained cut require a **strict tail for $D$**. These events are disjoint, since the cut is exactly the last weak minimum of the whole path. For the prefix $w$ through a retained cut, the event has unnormalized mass $A_t\Lambda(y_w)\gg A_t$ by BLOCKLAW. The tail adds at most $A_t C_0$ to the intercept and so stays within $I$ for large $T$. The subsequent slopes still satisfy (1), since for large $t$ and every $j\ge0$,
$$
                  (1+t+j)A_{t+j}
                  \le (1+j/(1+t))2^{-\rho j}\le1 .
$$
Thus one finite steering construction contributes $\gg_I1$.

Now repeat the construction from the **same original root**, using the refined trit class inherited from the previous construction and taking the new $T$ larger than the lengths of all earlier words. The old legal prefixes and unit endpoints persist. All selected cut dates at all stages are distinct, so requiring the strict tails still gives disjoint events. After any prescribed finite number of stages realize the final root class as in §2. This proves (3). It also explains why a first-moment estimate averaged over ordinary roots cannot automatically be made uniform, even when the real mark is kept in a compact interval and every prefix slope tends to zero at the specified rate.

The height of the final integer can be enormous compared with the lengths of the earlier words. These constructions do not meet the small-source and normalized-height constraints of the [single-clock problem](README.md).
