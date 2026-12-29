# Simultaneous tracking to a small floor under sparse modifications

Explore · PROPOSED. The argument uses elementary counting. It does
not require the relaxed reachability theorem, PR 264 or analytic
estimates for ordinary trajectories. It concerns all choices on
a large set of launches. It does **not** settle what happens below
the floor or control an exceptional fixed launch.

## Theorem

Use raw $U(s)=3s+1$ on any positive integer and $D(s)=s/2$ on even
positive integers. A violation is a $U$ at an even input. A slot
consists of all multiplications through the next division, as in
[Pressure](Pressure.md). Write $Y_j$ for the state after $j$
divisions and $A_j$ for the number of multiplications through them.

Take integer launches $x\in[X,2X)$ and write $L=\log_2 X$.
Let $K$ be a nonnegative integer and $u\ge0$. Put

$$
 \gamma=\log_2 3,\qquad \lambda=1-\gamma/2,\qquad H=\lceil5L\rceil,
 \qquad h=u+4K+\log_2\binom{H+K}{K}+30\log_2(2L).
$$

Suppose $X\to\infty$ and $h=o(L)$, equivalently $u,K=o(L)$.
Put $W=2^{10000h}$. Apart from at most $X2^{-u}$ starts, **every**
path with at most $K$ violations through $H$ slots reaches $[1,W]$
before $H$. On each such path, letting $\tau(V)$ be the first slot
time at or below $V$ (time zero allowed), we have simultaneously

$$
\begin{aligned}
 A_j&=j/2+O(\sqrt{Lh}),\qquad
 \log_2 Y_j=\log_2 x-\lambda j+O(\sqrt{Lh})
                  &&(0\le j\le\tau(W)),\\
 \tau(V)&=\lambda^{-1}\log_2(x/V)+O(\sqrt{Lh})
                  &&(W\le V\le X).
\end{aligned}
$$

The constants are absolute. In particular, for fixed $K$ and
$u=\log_2 L$, **every possible timing of the interventions** reaches a
polylogarithmic floor on a density-one set. There is also a common
clock $T=L/\lambda-O(\sqrt{Lh})$ at which all these paths have size
at most $2^{O(\sqrt{Lh})}$, by taking the constant in the clock large
enough that $T\le\tau(W)$ for every such path. The floor exponent and
numerical constants here are deliberately loose.

## 1. A local test

Fix a sequence of nonnegative violation counts $t_i$ by slot through
$H$, extended by zeros afterwards. There are $\binom{H+K}K$ schedules
by stars and bars. In a slot with incoming parity $e$ we must use
$k=e+2t_i$ multiplications and then divide by two. Every such choice
is legal under the relaxed rules.

For this fixed schedule on any block of $m$ slots, the incoming parity
sequence is a bijective encoding of the block start modulo $2^m$.
Indeed a prescribed parity prefix of length $j$ fixes one class modulo
$2^j$ by induction. Raising a representative by $2^j$ changes the state
there by an odd factor $3^{A_j}$ (using counts local to the block), so
precisely one of the two lifts gives either next bit.

Call the block good if each prefix of length $1\le n\le m$, writing
$P$ for its odd departures, satisfies $|P-n/2|\le\sqrt{nh}$.
The fraction of bad residue classes is at most $2m2^{-h}$.
Indeed under uniform residues the bits are independent fair bits.
The bound for a fixed prefix is $2e^{-2h}$ by the binomial tail
estimate (apply the exponential bound with
$\cosh(t/2)\le e^{t^2/8}$). Sum over lengths.

## 2. Transport at records of the slope

Set $Q_j=3^{A_j}/2^j$. Call $j$ a record if $Q_j\le Q_i$ for every
$i\le j$. Include 0. At any record,

$$
              Y_j=Q_j x+B_j,\qquad 0\le B_j\le j/2.
 \tag{1}
$$

In fact the slot $U^k D$ acts as $s\mapsto 3^ks/2+(3^k-1)/4$.
Its translation is at most half its slope. Thus the total translation
is at most $\tfrac12\sum_{i<j}Q_j/Q_i$, giving (1).
The record is essential. No small-translation assumption is made at an
arbitrary time.

Fix a schedule and a possible pair $(j,A_j)$ with $0\le j\le H$.
Write $Q=Q_j\le1$, $R=\log_2(XQ)$, and consider records with
$R>10000h-2$. Put $m=\lfloor R/2\rfloor$.
Then $XQ\ge2^m$ and $XQ\gg H$. By (1) possible states are at most
$3XQ$, and for each fixed state the compatible launches lie in an
interval containing at most $2H/Q$ integers. This counts all possible
offsets and parity histories at that pair of clocks.

At most $8XQm2^{-h}$ positive integers up to $3XQ$ fail the local
test on the next $m$ slots, by covering with periods of length $2^m$.
Multiplying by the preceding interval bound cancels $Q$. Sum over
the schedules and at most $(H+1)(H+2K+1)$ pairs of clocks. The
$30\log_2(2L)$ term in $h$ absorbs all polynomial factors, leaving
at most $X2^{-u}$ exceptional launches.

Consequently on every remaining launch, **all** such records on
**all** the schedules have good next blocks. This includes adaptive
choices made with the entire integer available since each realized
schedule was counted. No conditional randomness after a record has
been used.

## 3. Chaining the tests

Start at record 0. From a chosen record $j\le H$ with
$R>10000h-2$, the next block is good. At its end,

$$
 \log_2(Q_{j+m}/Q_j)
 \le -\lambda m+\gamma\sqrt{mh}+2\gamma K
 \le -\lambda m/2 .
$$

The last inequality follows from $m\ge4998h$ and $4K\le h$.
Choose a new record $j'$ where the slope is smallest in the block.
Then $j<j'\le j+m$, and the next value of $R$ is at most
$(1-\lambda/5)R$. Since every slot has slope at least $1/2$,
every time in this block has $\log_2(XQ_i)\ge R-m\ge R/2$.

Up to the chosen record, or any partial final block, the accumulated
error in $A_i$ from $i/2$ is at most

$$
 2K+\sqrt h\sum_{\text{chosen blocks}}\sqrt m
     =O(\sqrt{Lh}),
$$

since the block scales decrease geometrically. Hence
$\log_2(XQ_i)=L-\lambda i+O(\sqrt{Lh})$. In particular the newly
chosen record always has index less than $H$ for sufficiently large
$X$: its remaining log scale is positive, and $1/\lambda<5$.
Using zero extension to test a block was therefore legitimate even
when the planned end of the block lay beyond $H$.

Stop at the first chosen record with $R\le10000h-2$.
By (1) its height is at most $2XQ+H/2\le W$.
Until this point $XQ_i\ge2^{5000h-1}$, so even away from records
the cumulative translation relative to $Q_jx$ is at most
$\tfrac12\sum_{i<j}1/(XQ_i)=o(1)$. This proves the tracking
estimate up to the claimed floor. Every first downward crossing lands
in $(V/2,V]$ since a slot can shrink by at most a factor of two.
The first-passage formula follows.

## 4. Two consequences

**Small linear budget.** Given $0<\alpha<1$, there are
$c_\alpha,\delta_\alpha>0$ such that all but
$O(X^{1-\delta_\alpha})$ starts have no path avoiding $[1,X^\alpha]$
through $H$ with at most $c_\alpha L$ violations.
Take $K=\lfloor c L\rfloor$ and $u=\delta L$. By the elementary
binomial bound, $h/L$ can be made arbitrarily small with positive
constants $c,\delta$. The proof needs only that this ratio be
sufficiently small to give $W\le X^\alpha$ and to keep the accumulated
clock error below $(5\lambda-1)L$ in the estimate of $\log_2(XQ_i)$.

**Restrictions by divisibility.** Suppose a violation is allowed only
if $2^{B(s)}\mid s$, with $B(s)\to\infty$. Then on a density-one
set, every path under that restriction reaches $X^{o(1)}$ after
$L/\lambda+o(L)$ divisions. There need be no explicit budget.
To see this let $b=\min_{s\ge2^{\sqrt L}} B(s)$, taking $B$ integer
valued. A violation at $s$ leaves the slot at
$9(s/2)+2\equiv2\pmod{2^{b-1}}$ for large $b$, since $9s+4$ cannot
also be an allowed site. If further violations also require divisibility
by $2^b$, none is possible in the next $b-3$ slots. The tested arguments
agree with 2 or 4 modulo at least 8 by the ordinary $2,1$ alternation.

Apply the theorem with $K=1+\lceil H/(b-2)\rceil=o(L)$ and
$u=\log_2 L$ down to $V=\max(W,2^{\sqrt L})$. Up to the earlier
of $H$ and this first crossing, the path costs at most $K$, by the
spacing just proved. Keep its prefix to that point and continue
ordinarily to apply the theorem. This proves the assertion for every
site-restricted path, including at the sparse thresholds proposed in
[PR 264](https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Threshold.md).

The result controls the rate of descent on the approach to the floor.
Neither a universal landing at a fixed target nor ordinary convergence
follows from this argument.

## 5. A fixed divisibility restriction, with no budget at all

Here is a stronger variant at a fixed modulus. Permit violations only
at multiples of 128, in arbitrary number. For each fixed $D>0$ there
is $C_D$ such that, except for $O_D(X/L^D)$ launches in $[X,2X)$,
**every** such path reaches $[1,L^{C_D}]$ in at most $58L$ slots.
Before first landing the peak is at most $X L^{O_D(1)}$.

To prove this take $m=\lceil A\log_2 L\rceil$, with $A$ large
depending on $D$. The proof of [Pressure §1](Pressure.md) gives a set
of at most $100(1.998)^m$ residue classes modulo $2^m$ covering
all starts of blocks with $\ge0.62m$ multiplications in $m$ slots.
Indeed every candidate word determines one residue class; further
conditions on higher bits for an allowed site only narrow that class.

Inspect every possible record through $58L$ slots with
$R=\log_2(XQ)>2m$. Here each slot uses at most three multiplications
so there are $O(L^2)$ candidate clock pairs. By (1), for a fixed
pair the record states are at most $3XQ$ and each accounts for
$O(L/Q)$ launches **even when the schedules vary**. Since
$XQ\ge2^m$, at most $O(XQ(0.999)^m)$ states are covered by the
bad residues. Summing over pairs excludes $O(XL^3(0.999)^m)$
launches. We used the residue bound for the union of all allowed
continuations. There is no factor counting the earlier schedules.

On a retained launch start at record zero. Whenever $R>2m$, take
the boundary with minimum slope product among the next $m$ slots.
This is a new record with log drop at least
$(1-0.62\gamma)m>m/58$. Even at the last record the remaining log
$R$ is positive, since each slot loses at most one bit of slope.
Consequently all selected records occur within $58L$ slots.
At the first with $R\le2m$, (1) bounds the state by
$2^{2m+1}+29L$. Between records there are at most $m$ slots
of bounded multiplier, proving the peak bound as well.

In particular this also applies to a restriction requiring the
same divisibility only above a fixed cutoff, by stopping on first
entry below that cutoff. The argument gives no conclusion about
recurrence after first entry into the moving floor.
