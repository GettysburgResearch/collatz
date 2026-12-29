# Early relaxed moves cannot change the two limiting tests

**Explore · PROPOSED, source-qualified.** We combine the
finite-tape upper bound of [Window (2)](../exceptions/Window.md)
with the ordinary results in [Speeds](Speeds.md). This gives
one test in which the entire early schedule may be optimized
after seeing the launches. It does not force a specified
exceptional integer to admit any ordinary shortcut repair.

**Strongest form.** Section 4 allows different schedules and
budget pairs for each launch. Only the maximum product in
(1) needs to be controlled. It also proves a sharp estimate
before the almost sure passage.

## 1. Statement

For almost every $u\in[1,2)$ use the $m$ nested launches
$X_s=\lfloor2^s u\rfloor$ for $m\le s<2m$. Time means
**number of divisions**. In a slot one may use
$$
         x\longmapsto E^r(Tx),\qquad E(z)=9z+2
$$
for any nonnegative integer $r$, paying $r$ violations.
This is the relaxed rule in [Window §1](../exceptions/Window.md),
including consecutive extra moves.

Allow at most $K=K_m$ violations per launch, all within the
first $h=h_m$ slots. The schedule may be different for every
launch, with joint hindsight across all launches and all future
bits. The **common bounds** $K,h$ can also be chosen with
hindsight. Suppose
$$
                      K(h+K)=o(m/\log\log m).                     \tag{1}
$$
Then all but $o(m)$ of the launches satisfy this simultaneous
conclusion. **Every** allowed path agrees with the ordinary
one in state and cumulative multiplication count by slot
$\lfloor m/2\rfloor$. The agreement persists thereafter.

Consequently the entropy law (1) and the common-date collision
law (4)–(5) of Speeds hold unchanged for arbitrary such
choices, including in the presence of cycles or escape.
Also, with $p$ the density reaching 1, the fraction of these
$m$ launches for which **some** allowed path reaches 1 by
slot $10m$ tends to $p$. In particular, if a single ordinary
failure exists then a positive fraction of the sampled
launches cannot be repaired under (1), even with no deadline
after the intervention.

## 2. Uniformity for one binary expansion

Fix $0<\epsilon<1$ and a dyadic integer $M=2^a$.
Treat all $M\le m<2M$ together. Put
$$
              r=\lfloor M/(C_\epsilon\log a)\rfloor .
$$
For now fix positive integer budgets $K,h\le r$. For each
$s\in[M,4M)$ flag the existence of a schedule still unmerged
in grade or state at slot $r$. By Window, this flag depends
only on the $r$ binary digits of $u$ ending at position $s$,
and its expectation is at most
$$
                       C\sqrt{K(h+K)/r}.
$$
In each residue class $s\bmod r$ the flags are independent
since the digit intervals are disjoint. The empirical fraction
$Z$ over the $3M$ positions satisfies
$$
         \Pr(Z-\mathbb E Z>\epsilon)\le
                         \exp(-c\epsilon^2 M/r).                  \tag{2}
$$
Indeed write $Z$ as a weighted average of the class averages,
with weights proportional to class sizes. By convexity, the
exponential moment of its centered value at $\lambda>0$ is
at most the largest corresponding centered moment of a class
average. The latter is at most
$\exp(\lambda^2/(8\lfloor3M/r\rfloor))$ by Hoeffding's lemma.
Optimize in $\lambda$ to obtain (2).

Take the union over all powers of two for $K,h\le r$.
There are $O(a^2)$ pairs, so $C_\epsilon$ can be chosen
to make the exceptional probabilities summable in $a$.
Borel–Cantelli and a countable intersection give these
bounds simultaneously for a sequence $\epsilon\downarrow0$,
eventually for each fixed $\epsilon$.
For any positive choices as in (1), round each up to a
power of two. The product bound remains $o(r)$ for each
fixed $\epsilon$, so both fit and the expectation is $o(1)$.
A zero budget or an empty window is trivial.

The flagged fraction on $[m,2m)$ is at most $3Z$.
Letting $\epsilon$ decrease proves the simultaneous conclusion.

## 3. Consequences and two budget conventions

Changing $o(m)$ entries in a histogram on $m$ observations
changes collision probability by $o(1)$ by coupling two
indices, and entropy by $o(\log m)$ by conditioning on the
change indicator and then the index. No allowed path can
reach 1 in the first $r$ slots since every slot at worst
halves the input. On unflagged indices first arrival at 1
is therefore identical, including the possibility of no hit.
[PrefixClocks](erase/PrefixClocks.md) for target 1 implies
that the ordinary proportion reaching 1 by slot $10m$ tends
to $p$. The unrestricted eventual frequency is also $p$ by
[empirical prefixes](erase/Prefixes.md).

If $p<1$, take $\epsilon$ sufficiently small relative to
$1-p$, then choose $\delta>0$ small enough that the rounded
expectation in §2 is at most $\epsilon$ whenever
$K(h+K)\le\delta m/\log\log m$. Even these common bounds
leave at least $(1-p)/2$ of all launches unrepairable for
all sufficiently large $m$.


## 4. The product bound alone suffices

Here the budget pair may vary **at each index** under the
same product restriction. In fact measure the cost of a
schedule by
$$
                 b=k(d+k)
$$
where $k$ is its actual number of violations, $d$ the last
edited slot, with cost zero for the ordinary path. For a fair
$r$-bit launch let $P^*(r,B)$ be the probability that some
schedule of cost at most $B$ is unmerged in grade or state
at slot $r$. Consider edits only through $r$. For $B\ge2$,
$$
                   P^*(r,B)\asymp\min(1,\sqrt{B/r}).              \tag{3}
$$
The lower bound follows from Window (2) with one violation
through $\min(r,\lfloor B\rfloor-1)$. For the upper bound
assume $r>C_0B$ with $C_0$ sufficiently large.

Group positive costs by rounding $k$ up to a power of two $K$,
so $K\le2\sqrt B$ and $d\le h_K=\lceil 2B/K\rceil$.
Use the whole family with budget $K$ through $h_K$. As in
[Window §4](../exceptions/Window.md), put
$$
  u_K=\lceil h_K/K\rceil,\qquad W_K=\lceil\sqrt{u_K}\rceil,\qquad
  H_K=Ku_K,\qquad t_K=H_K+\lceil C_1 K\rceil.
$$
Allow edits even through $H_K$ and then continue ordinarily
for the remaining $\lceil C_1 K\rceil$ steps to $t_K$.
Here $K W_K\asymp\sqrt B$ and $t_K\asymp B/K$ uniformly.
Constants may depend on the absolute $C_1$ from Window.

A label is the adjusted grade $p$ and the affine intercept
on the remaining tape. Use the cost $M$ and grade span $D$
from Window §2. At date $t_K$ add this entire family to one
list which already contains the ordinary path. Between such
additions continue every active label ordinarily. Always
merge duplicates. Window §4 gives for the arriving list
$$
                 \mathbb E M_K\ll K W_K\ll\sqrt B .
$$
Also the expected maximum of $|p-t_K/2|$ **over all arriving
lists** is $O(\sqrt B)$. Indeed at $H_K$ the expected
exponential cell charge is at most $W_K e^{CK}$ by Window §4.
A deviation larger than $z\sqrt B$ costs at least
$W_K\exp(c zK-O(1))$ in this charge. For sufficiently large
$z$ the probability bound $C e^{-c' z K}$ sums over dyadic
$K$ with exponential decay in $z$. The extra ordinary steps
change the deviation by at most $O(K)=O(\sqrt B)$.

Run the list up to $U=\lceil C_2 B\rceil$ chosen to contain
all arrival dates and with $U\le r/2$. Put
$$
        S=\max_{t\le U,\ p\ {\rm active}}|p-t/2|,\qquad
                           L=\mathbb E S/\sqrt B.
$$
The ordinary contraction in Window (5) with unit weights
gives, at every date,
$$
                  \mathbb E M_t\ll\sqrt B(1+L).
$$
Indeed at most $1+2S$ grades are occupied and only boundedly
many families can arrive at one date, since $t_K\asymp B/K$
for dyadic $K$. Iterate the contraction adding the expected
arrival costs. No independence between lists is used.

For each aligned dyadic interval $[s,s+l]\subset[0,U]$ with
$s\ge l$ test ordinary increments only for labels which also
had an active ordinary history on $[s-l,s]$. By Window (4)
the expected number at $s$ is
$O(1+\sqrt{B/l}(1+L))$. The candidate list is determined
by the prefix through $s$, so the next $l$ increments on
each candidate have a binomial total. Exactly the union
bound of Window (7) with at most $U/l$ intervals of this
length gives, outside probability $e^{-z}$, $z\ge0$, a
simultaneous centered increment bound
$$
             C\sqrt{l(1+\log(1+L)+\log(U/l)+z)} .
$$
Along any active path from its list's arrival to any date,
take maximal dyadic intervals with the preceding interval
also inside this path segment, as in Window §3. They cover
all but the first step, with boundedly many per length on
this one ordinary segment. Summation over lengths costs
$O(\sqrt{B(1+\log(1+L)+z)})$. Duplicate removal loses no
continuation. Including the maximum deviation on arrival
and taking expectations gives
$$
                  L\ll1+\sqrt{\log(1+L)},
$$
hence $L=O(1)$. We have $\mathbb E(D_U+M_U)\ll\sqrt B$.
Apply Window (4) once to the remaining $r-U$ steps, keeping
the ordinary path in the list. This proves (3).

In §2 use the flag of (3) directly, with dyadic upper
thresholds for $B$. This proves all the conclusions with
**any** individual schedules satisfying
$\max_s k_s(d_s+k_s)=o(m/\log\log m)$, and the corresponding
small-fixed-constant obstruction of §3. The logarithm of
the logarithm enters in the almost sure passage, with no
claim it is necessary.
