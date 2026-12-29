# Sparse interventions, even with unlimited retries

**Explore · PROPOSED, source-qualified.** The upper estimate uses the
scalar pair bound [PR 248, Pair (2)][pair] and the record bounds and
conversion in [PR 264, Records §§1,3][rec]. The converse uses the
proposed single-intervention theorem [PR 264, Threshold §1][threshold]
with its own inputs. The new issue is that an edited path can itself
offer edit sites before it has returned to the ordinary path.

## 1. Threshold

Let $T(2w)=w,T(2w+1)=3w+2$. Count dates by divisions. In the raw
path $U(x)=3x+1$ is mandatory at an odd integer. At an even site $s=2w$
one may replace division by $U$ if
$$
 s>2R,\qquad 2^{b(\lfloor\log_2 s\rfloor)}\mid w,                  \tag{1}
$$
where $b(k)$ is any nondecreasing nonnegative integer schedule.
Stop allowing interventions at the first entry of the **controlled**
path in $[1,R]$. The path then continues ordinarily. A violation is
a use of $U$ at an even integer. Define
$$
          S(b)=\sum_{k\ge1}\frac{(1+b(k))2^{-b(k)}}{\sqrt k}.
$$

* If $S(b)<\infty$, then outside a set of starts of upper natural
  density $o_{R\to\infty}(1)$, **every** permitted path using finitely
  many violations eventually rejoins the unmodified path. The state,
  division date and total number of multiplications agree there.
  There is no bound on the number of violations and no requirement
  to choose them in advance. For any fixed cutoff $F$, if $R$ is large
  the paths coincide by first entry of either in $[1,F]$ if this occurs.
* If $S(b)=\infty$, for each fixed $R$ and fixed positive-mean label
  as in [Destinations](Destinations.md), almost every launch admits
  a path to that label with a **single** violation under (1). This
  is Threshold §1. Thus for a label of mean strictly between zero and
  one, even with unbounded finite budgets the limiting switchable
  fraction is zero or one according to convergence or divergence.

For instance take $b(k)$ eventually equal to
$\lceil\frac12\log_2 k+q\log_2\log_2 k\rceil$, with fixed real $q$.
The switch occurs at $q=2$, on the divergent side. Visits to 5 give
a nonconstant example under the positive-basin inputs in Destinations.

## 2. A local tree of comparisons

For now use a constant divisibility test $2^d\mid w$, $d\ge2$, without
a height restriction. At such an input $2w$, a violation must be
followed by $U$ at $6w+1$. The resulting even integer $18w+4$ has
valuation two, so another violation there is forbidden. Thus the
operation at this division changes $w$ to $E(w)=9w+2$, adding two
multiplications to the grade.

Start at a proposed edit, with unmodified state $w=2^d v$ and modified
state $E(w)$. When sampling, take $v$ with fresh fair binary digits.
The root comparison continues both states ordinarily. Call the root
live until the first date at which the two states and grades agree,
excluding that date. The initial grade difference is two. At each
positive age $l$ at which the root is live and $2^d\mid T^l(E(w))$,
give it a child comparison starting from that state and its own
$E$-image. Continue recursively with the **same** test. A child uses
its own age for liveness. It can outlive its parent. The tree includes
hypothetical children even on schedules where an earlier child was
taken instead. Birth at a division of exact merger can be handled
on the common arm, as explained in §4.

For an ordinary unedited edge the probability of being live at age $l$
is at most
$$
                     C(1+d)/\sqrt{1+l}.                          \tag{2}
$$
Indeed after $d$ divisions the two states are
$v$ and $3^{2+\lfloor d/2\rfloor}v+T^d(2)$ with that exponent
as grade difference. Apply Pair (2) for $l\ge2d$ and the trivial
bound otherwise.

Let $\Delta_d=(1+d)2^{-d}$. The probability of a child at age $l\ge1$
is at most
$$
                       C\Delta_d/\sqrt{1+l}.                      \tag{3}
$$
For $l\ge d$, liveness through $l$ is known after reading $l-d$ bits
of $v$. Indeed equality in grade cancels the unread slope at a test
of state equality. The modified state has odd slope in the quotient
left unread. Its next $d$ bits are uniform. The divisibility probability
is therefore $2^{-d}$, and conditional on passing the test the quotient
of the new unmodified state by $2^d$ has fresh bits again.

For $l<d$ the modified state is
$3^{2+\lfloor l/2\rfloor}2^{d-l}v+T^l(2)$. Since the last term
is 1 or 2, a child is impossible unless $l=d-1$. In that case the
test costs at least $d-1$ bits, meaning probability at most
$2^{1-d}$, and if possible again leaves a fresh quotient. Liveness
before $d$ is automatic since the unmodified state has only halved
and the adjusted gap stays positive. This proves (3), including the
overlap of consecutive divisibility tests.

Let $U(t)$ be the expected number of live nodes at age $t$ from the
root, including descendants. Each possible child's future is averaged
conditioning only on its own birth, without testing other children or
the parent's later merger. The fresh quotient property gives
$$
 U(t)\le C(1+d)(1+t)^{-1/2}
         + C\Delta_d\sum_{l=1}^t(1+l)^{-1/2}U(t-l).
$$
The convolution of two copies of $(1+l)^{-1/2}$ through any date is
bounded by an absolute constant, by splitting at the midpoint.
Induction gives
$$
 U(t)\le 2C(1+d)/\sqrt{1+t}\qquad
      (0\le t\le L,\ \Delta_d\sqrt{1+L}\le c)                    \tag{4}
$$
for sufficiently small absolute $c$. This also bounds the probability
of any live node at $t$. Once the tree has no live node, there are
no later births. These are finite binary tests: when $w$ is sampled
before fixing its low bits, all tests through age $L$ use at most
$L+d$ of those bits. No distribution on infinite ordinary launches is
being assumed.

## 3. Looking for a long-lived tree on an ordinary path

Assume $S(b)<\infty$. Put $d_m=\min(\lfloor m/4\rfloor,b(\lfloor m/3\rfloor))$.
For large $m$ it is at least two and
$$
            \sum_m \Delta_{d_m}/\sqrt m<\infty,\qquad
            \Delta_{d_m}\sqrt m\to0 .                            \tag{5}
$$
The first bound follows by grouping triples and adding the exponentially
small truncation terms. For the second, use monotonicity of $\Delta_{d_m}$
and sum over $[m/2,m]$.

On the ordinary path test each site $s=2w>2R$ satisfying (1) before
first entry in $[1,M]$, $M=\lfloor\sqrt R\rfloor$. Define the following
exceptional event using only the site. For $k=\lfloor\log_2 w\rfloor$
grow the tree of §2 from $w$, with weakened test
$d=b(\lfloor k/2\rfloor)$ and without a height restriction. Declare
the site bad if the tree has a live node at age $L=\lfloor k/8\rfloor$.
The weakened test contains all genuine child interventions through
this age: states after $i$ divisions are at least $w2^{-i}$ and the
trial division has even input twice the corresponding unedited output.
For large $R$ the second violation in one division is forbidden by
(1), as in §2. This argument uses only the lower bound for $b$ at
high sites.

We show that the upper natural density of launches encountering any
bad site is $o_{R\to\infty}(1)$. Use the score records of
[Records §1][rec], the strict maxima of $11t-20Q_t$ with time zero
included, where $Q_t$ counts ordinary odd departures. At the date of
$w$ let $y$ denote the most recent record value, $m=\lfloor\log_2 y\rfloor$
and write $w=T^j y$, $j$ less than the time to the next record. We
have $y>M$. Average over uniform $y$ in its octave for now.

The chance of an inter-record wait exceeding $m/8$ is $O(e^{-c'm})$
by the ordinary parity bijection and the binomial bound. For each
$j\le m/8$ the chance of no new record through $j$ is $O(e^{-c'j})$,
using only the first $j$ bits. Given them, $w$ has uniform low $m-j$
bits. Moreover $7m/8-1\le k\le 9m/8+1$. Thus a bad tree implies
$2^{d_m}\mid w$ and a live node in the weaker $d_m$-tree at age
$\lfloor m/12\rfloor$. Indeed the weaker tree contains every earlier
birth along a live lineage, and there can be no gap in its liveness
before $L$. This reduction avoids conditioning on $k$. The needed
$\lfloor m/12\rfloor+d_m$ bits are still available. By (4) and (5)
the conditional cost is at most $C\Delta_{d_m}/\sqrt m$, including
the initial divisibility test. Sum over $j$ with its exponential weight.

Consequently the bad-site event has harmonic probability, uniformly
in the upper sampling cutoff, at most
$$
          C\sum_{m\ge\lfloor\log_2 M\rfloor}
                  \left(e^{-c'm}+\Delta_{d_m}/\sqrt m\right)=o(1).
$$
Here each record at a fixed $y$ costs at most $C/y$ by Records (1).
Apply Records §3 to convert to upper natural density, with the
ordinary floor $M$ and the additional site restriction $s>2R$.
For each fixed initial valuation of the launch, sightings before or at
the first odd shortcut's intermediate state have density zero. Each
possible $w$ there lies on a fixed dyadic dilation of the odd part
or is $3l+2$ for odd part $2l+1$, and the required divisibility
tends to infinity. This verifies the initial-site proviso in that
conversion.

## 4. Why all schedules are covered

Outside the bad-site event, on the ordinary path before its first
entry in $[1,M]$ every eligible root has an extinct tree by its own
age $L$. Track any allowed path, recording the state and total grade
after each division. At each date it agrees either with the ordinary
baseline or with the unedited continuation of some live node of a
tree rooted on that baseline.

For the induction, first take the ordinary version of the next
division. If a node is no longer live at this new date, its state and
grade agree with its parent's ordinary continuation, since from the
merger on they remain equal. Move up to a live ancestor or to the
baseline. If the path spends a violation here, the trial raw even
input is exactly twice the just computed state, regardless of its
predecessor. Hence the edit is represented by a child of that live
node, or a new baseline root. This also handles edits at the very
date of merger, without treating them as fresh child tests on a dead
edge. A birth on a live node is inside the root's test horizon,
since that entire tree is extinct by its horizon. No independence
of different candidate schedules is needed.

While any tree from $w>R$ is live, both the ordinary state and every
node state are at least $w2^{-L}\ge w^{7/8}>M$ for large $R$.
Thus if the baseline reaches $[1,M]$, every controlled path is then
identical to it and has already lost permission to edit. If the
baseline never enters that floor, after any last intervention its
remaining tree dies in finite time as well. This proves §1 including
the assertion about all fixed floors. For the divergent side the
single-intervention result in [Threshold][threshold] already supplies
success before first entry into $[1,R]$. For a nonconstant label,
apply it also to the complement.

## 5. An ordinary consequence and the limit of the inference

Under the positive-basin input of [Renewal §7][renew], ordinary Collatz
is equivalent to the following assertion for **one** convergent schedule
$b$: along some $R_j\to\infty$, the upper natural density of starts
admitting a finite path to 1 under (1), with permission stopped at the
controlled floor, tends to one. Indeed the upper density differs from
the ordinary convergence density by $o_{R\to\infty}(1)$. A single
counterexample would have a unit in its failing component, with a
positive-density ordinary predecessor basin by the cited input.

For ordinary successes one may even remove the stopping requirement
when asking whether any finite set of permitted edits can make the
trajectory fail to reach 1. Fix a large auxiliary floor $M$ first.
Among successful ordinary points at most $M$ the maximum height
before first reaching 1 is finite. Take $R$ above it and above $M^2$.
The same bad-site bound through this fixed floor costs a tail starting
at $\lfloor\log_2 M\rfloor$ and all trees from above $2R$ die before
baseline entry there. Now send $M$ to infinity. This argument also
works for any fixed cycle basin, using the finite maxima through
arrival at that cycle. It does not remove the stopping requirement
on an escaping component.

The missing step for a proof of ordinary Collatz is a sufficiently full
supply of paths with the **convergent** schedule. Unrestricted relaxed
coverage and the divergent half of this theorem give no such supply.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[rec]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Records.md
[threshold]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Threshold.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

