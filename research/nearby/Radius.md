# A sharp test for two different neighbors along one ordinary Collatz path

**Explore · PROPOSED, SOURCE-QUALIFIED.** The local probability
argument uses [Chambers](Chambers.md), [Triple](Triple.md) and
[Cloud](Cloud.md). For ordinary sampling we use the proposed mean,
angular and inverse-row estimates pinned in
[One §2, items 1–2](../one-even/One.md) and
[Records](../one-even/Records.md), as in [Neighbors](Neighbors.md).
This argument uses only the ordinary shortcut $T(x)=(3^e x+e)/2$,
$e=x\bmod 2$. All logs in scales are binary.

## 1. Statement

Let $b(k)\ge1$ be any nondecreasing integer function and set
$$
       k(w)=\lfloor\log_2 w\rfloor,\qquad S(w)=2^{b(k(w))},\qquad
             \mathcal I=\sum_{k\ge1}\frac{b(k)}{k^{3/2}} .          \tag{1}
$$
Always examine the ordinary path **before** first entry in $[1,R]$.
If it never enters, examine the entire path. Use states $w>R$.

* If (1) converges, as $R\to\infty$ the upper natural density of
  launches admitting even **one** such state $w$ for which
  $$
      \#\{ T^{\lfloor k(w)/4\rfloor}(v): |v-w|\le S(w),\ v>0\}
                                      \ \ge3                      \tag{2}
  $$
  tends to zero.
* If (1) diverges, fix disjoint positive-density sets $B,C$ whose
  indicators are invariant under $T$ above a fixed cutoff. For
  every fixed $R$, apart from a set of natural density zero, every
  launch $x\notin B\cup C$ has a state $w$ before the floor with
  $$
      w\notin B\cup C,\qquad
      w-S(w)\le u<w<v\le w+S(w),\qquad u\in B,\ v\in C .           \tag{3}
  $$
  Here $u,v$ can be required to be in $[w/2,2w]$. Any fixed finite
  number of distinct witness states may be required.

In particular the occurrence of (2) itself has density one at every
fixed sufficiently high floor in the divergent case. Take three
mutually exclusive positive-density labels, for example visits to
5, 85 and 341. For each launch at least two of the labels exclude
it. Use those two in (3). The three trajectories have stayed above
the invariant cutoff for the comparison time by $Tz\ge z/2$, so
they cannot have joined. This argument does not require any
nonconverging start.

For $b(k)$ eventually equal to
$\lceil\sqrt k/(\log k)^q\rceil$, the dividing line is $q=1$,
**including equality on the divergent side**. In particular the
restriction $\theta<1/6$ of [Windows](Windows.md) for three arms
improves to every $\theta<1/2$ for $b(k)\asymp k^\theta$.
The single-neighbor question has a different answer. Even the
fixed neighbor $w+1$ can attain every prescribed positive label
as in [Neighbors §2](Neighbors.md).

## 2. Convergence by counting overlapping intervals of dates

Convergence implies $b(k)=o(\sqrt k)$ by summing over $[k,2k]$.
Choose an eventually nondecreasing integer function
$$
          L(k)=\max\left\{b(4k),\left\lceil\frac{\sqrt k}
                                    {(\log k)^2}\right\rceil\right\}.
$$
Then $L(k)=o(\sqrt k)$ and $\sum_k L(k) k^{-3/2}<\infty$.
To handle even large jumps of $b$, group the observation heights
in bands. For $N=2^l\le k=k(w)<2N$, use the common choices
$$
              L=L(2N),\qquad D=\lfloor L^2/4\rfloor .
$$
For an occurrence of (2) call the states $a$ in the preceding
$D$ dates witnesses, also counting the launch if the occurrence
is earlier than date $D$. Each shortcut changes the logarithm by
at most one. Thus every witness has height $j=k(a)$ in $[N/2,3N]$ for large $N$.
Starting from it the event implies three surviving expressions at
$\lfloor N/8\rfloor$ in the experiment of Cloud with parameter $L$.
Indeed the birth at $w$ occurs before that date and the three
distinct values at their later common date must already be distinct.
By Cloud (1) the necessary prefix test on a fair tape has probability
$$
                         O((L^2/N)^{3/2}).                         \tag{4}
$$

We detail how to charge **all** witness dates, without assuming a
uniform distribution on arbitrary visits. Use the strict records of
Records, score $11t-20Q_t$. Restrict attention to launches before the
floor. For each witness $a$ take its immediately preceding record $y$,
including the possibility $a=y$. If this record has height $h$ and
its next record is more than $\lfloor h/4\rfloor$ steps away or never
comes, charge the **whole event** of such a record as an exception
before counting multiplicities. Its harmonic probability is
$O(e^{-ch})$ per record octave by Records §§1–2. A low record
could in principle precede a large excursion. To avoid summing this
exception separately in infinitely many bands, discard once for all
records above the floor with this property. Their total cost is
$O(\sum_{h\ge\lfloor\log R\rfloor}e^{-ch})$.

In the remaining case $a=T^i y$, $i\le h/4$, before the next record,
and $N/3\le h\le5N$ for large $N$. For $y$ uniform in its octave
the condition of no later record through date $i$ depends on its
first $i$ bits and costs $O(e^{-ci})$. Conditional on those bits
$a$ has uniform low $h-i$ bits, more than $\lfloor N/8\rfloor$.
Thus the expected number of witness dates following this record
and preceding the next is at most a constant times (4), by summing
in $i$. Only the necessary prefix test, never the actual future
record time, was used after conditioning. Apply the harmonic upper
bound for each record value in [Records (1)](../one-even/Records.md)
and sum over $O(N)$ octaves. This bounds the expected count by
$O(N(L^2/N)^{3/2})$.

If the sighting is at least $D$ dates from launch it supplies
at least $D$ witnesses, all before the floor. Dividing gives
$O(L/\sqrt N)$ for its harmonic probability. For a sighting in the
first $D$ dates of the launch, charge the launch itself. It lies in
one of $O(N)$ octaves in $[N/2,3N]$ and has the prefix test (4).
For the harmonic law truncated at $X$, each full or partial such
octave contributes at most $O((L^2/N)^{3/2}/\log X)$ by counting
the **whole** octave. If any contribute, $\log X\ge N/2$, so this
case costs $O((L^2/N)^{3/2})$ in total. The series
$\sum_{N=2^l} L(2N)/\sqrt N$ converges by monotonicity and (1).
Only bands with $2N>\log R-O(1)$ arise. We have a uniform harmonic
upper bound tending to zero.

Pass to upper natural density exactly as in Windows §2. Persistence
under entry at a record transfers the bound to units. For fixed
initial two-order, bad sightings through the initial odd state
have density zero by (4) applied separately on the corresponding
octaves, and the state after its departure is a unit. This proves
the convergent assertion.

## 3. A trial on both sides of the base path

Here is the local argument for divergence. Use a scale $m$ and a
prefix horizon $h\asymp\delta m$ for small fixed $\delta>0$.
Take $L$ with
$$
          c\sqrt m/(\log m)^2\le L\le c_0\sqrt m ,                 \tag{5}
$$
where $c>0$ is fixed and $c_0>0$ may be chosen sufficiently small.
The base arm starts with fair low bits, allowing its first bit
to be fixed odd. Fix three ordered centers separated on scale
$\sqrt m$ and in a bounded multiple of that scale. We seek three
arms with centered counts at $h$ in windows of fixed small radius
times $\sqrt m$ around these centers. The middle arm must be the
unchanged one. Both others start at **one common date** $i\ge1$
from strict neighbors on the specified sides at distance at most
$2^L$, inheriting the current base count. We claim probability
$$
                             \gg L/\sqrt m .                       \tag{6}
$$
The successful date and offsets are determined by the prefix.

Skip the first date. At trial start $i$ observe the next $L$ low
bits of $w=X_i$. The lower arm starts at $w-(w\bmod2^L)$ and the
upper at $w+(2^L-1)-(w\bmod2^L)$. They have $L$ zero and $L$ one
departures respectively. Discard after $L$ dates unless the base
has between $L/3$ and $2L/3$ ones. This test passes with probability
tending to one and makes both offsets strict. For fresh analysis
take $w$ itself as uniform source given all earlier bits. After
these $L$ dates, in its unread quotient $y$ the three expressions
are
$$
             y,\qquad 3^a y+c',\qquad 3^L y+3^L-1 ,
$$
where $a$ is the base count in this trial and $|c'|\le \exp(O(L))$.
The unread quotient has fair bits given the observed data.
Start the comparison of [Triple](Triple.md) at scale $L^2$,
centering the trial grades by $L/2$. Initial normalized positions
are uniformly in a compact interior set and residuals are at most
$\exp(O(L))$. Fail on the first grade tie and restart from the base
at that date. If no tie occurs by $h$, terminate the procedure.

Given any start early enough, say $i\le h/4$, for which the base
centered count so far is bounded by $C\sqrt m$, the probability
of completing this very trial at $h$ with all the prescribed counts
is at least $c_1(L^2/m)^{3/2}$. Indeed apply Triple (2) at scale
$n=L^2+h-i-L$, translating all target centers by the already known
centered base count and normalizing by $\sqrt n$. The compact sets
and target radii are uniform. Choose $c_0$ so $n\ge2L^2$.
The ratio $n/L^2$ is at most a fixed power of $\log L$ by (5).
The conditional expected cost in dates of a trial capped at $h$
is $O(L^2)$ even without the early-start restrictions. Use Triple (1)
and sum the bound $O((L^2/(L^2+t))^{3/2})$ for survival without a
grade tie after the prefix. An incomplete final prefix can just be
charged $L$.

For clarity, take $J=\lfloor c_2 m/L^2\rfloor$ attempts at most,
with small $c_2$ and then small $c_0$ so $J\gg m/L^2$. Each attempt
starts only after a preceding failure and starts are at stopping
dates for the revealed base bits. Set subsequent costs to zero if
the deadline has already been reached. For each $j\le J$ the expected
total cost of the previous attempts is at most $C' c_2 m$.
By Markov's inequality the $j$-th start exists by $h/4$ with
probability at least $3/4$ for small $c_2$. The maximal inequality
for the ordinary base walk bounds the chance of an excessive
centered base count anywhere through $h$ by $1/4$ for large $C$.
The probability of a good early start is therefore at least $1/2$.
Completion events from these starts are disjoint since each
successful comparison occupies the remaining time. Summing proves
(6). The tested starts and their discarded alternatives are not
composed on any path.

## 4. Transferring the trials to the ordinary integers

For fixed $R$ above the cutoffs let $g_M$ be the Boolean label
that accepts $B\cup C$ or a sighting of (3), with $u,v\in[w/2,2w]$,
at a state $R<w\le M$ before the floor. It is invariant above $M$.
Suppose its limiting means stay below $1-\beta$ for some $\beta>0$.
Take $N=16^l$, $M=2^{\lfloor N/4\rfloor}$ and $M'=2^{4N}$.
[Records §2](../one-even/Records.md) gives $m\in[N,N+J_\beta]$
with $\int(1-(g_M)_m)\gg_\beta1$ in the notation of Neighbors.
Choose
$$
    L=\min\{ b(\lfloor N/2\rfloor),\lfloor c_0\sqrt N\rfloor\}.
$$
The sum over $l$ of $L/\sqrt N$ diverges by monotonicity, grouping
(1) over $[N/32,N/2)$ and clipping at a constant. Discard scales
with $L/\sqrt N< l^{-2}$, so (5) holds on a divergent subseries.

Repeat the angular selection of [Neighbors §1](Neighbors.md) with
the three labels $1_B,1-g_M,1_C$, taking the middle rotation
index **zero**. Average the first over a negative interval and the
last over a positive interval of length $D\sqrt m$, separated
from zero by $\sqrt m$. Only the two fixed labels use angular
mixing, since the middle factor is bounded between zero and one
and has integral bounded below. Keep whole good cells by Reading.
The lower states there stay above $2^{2m/3-O(\sqrt m)}>M$ through
their comparisons, so the error is uniform in the changing label.

Take $h=2\lfloor\delta m/2\rfloor$, $t=8h$ and
$x=\lfloor2^{m+\alpha t+v}\rfloor$ as in One §3, conditional on an
odd unit launch. Use (6) with centers $\alpha k_j$ for the chosen
rotation indices, with tolerance a small fixed multiple of $\sqrt m$
as in Neighbors. All potential sites before $h$ have height at
least $N/2$ and at most $3N$, and the offsets are at most $2^L$.
The permitted radius therefore suffices and the neighbors are within
the required factor two. As before the prefix event has fair
probability $p_*\gg L/\sqrt m$ on each cell up to exponentially small
period errors. For the last $t-h$ steps the unconditional fair-tape
loss for excessive increments restricted to this prefix is a small
constant times $p_*$, by taking $\delta$ sufficiently small. This
uses the odd slopes at $h$, even though the inserted offsets were
chosen from observed digits.

We spell out a change in controlling the real error. The real
intercept at $h$ need not be polynomial in $m$ because of the
$2^L$ possible displacements. For each fixed date and integer offset
the expected square root of its real error at $h$ is at most
$O(1+2^{L/2})$ by Chambers (3). Sum over $O(h2^L)$ choices.
After the remaining $7h$ steps the expected square root for the
**selected** intercept on the fair tape is bounded by
$O(1)+O(\chi^{7h} h 2^{3L/2})=O(1)$ by conditional contraction.
Fill in the base arm on failure of selection. Thus the probability
of an error above $m^6$ is $O(m^{-3})=o(p_*)$, also for the true
interval by counting full periods. This argument applies to both
insertions. The ordinary trajectories stay above $M$ through all
these dates using the worst-case halving bound. The transfer of
Neighbors §1 now gives $\gg (L/\sqrt N)2^{m+\alpha t}$ odd units
on which $g_{M'}-g_M=1$. In particular ordinary invariance along
the middle path gives $w\notin B\cup C$ at the selected site.

Entry into these units at a strict record preserves the improvement,
because all preceding states are higher than the unit and hence
above $M$. Records (1) and bounded record multiplicity in a comparable
interval give a mean increment $\gg L/\sqrt N$, a contradiction
on summing. This proves (3) first at one high floor and then at any
fixed smaller floor. Disjoint successive finite height windows
give any fixed number of distinct sites as in One §4. No statement
identifies the second outcome across all observation dates.
