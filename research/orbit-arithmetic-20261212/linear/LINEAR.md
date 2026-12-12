# A linear number of bits synchronizes the entire affine rectangle

**PROPOSED written theorem.** All times below count steps of
$T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. The statement uses a
suitably chosen finite prefix. It makes no typical-time claim,
and does not put any specified ordinary integer in that prefix.

**Theorem.** There is an absolute C with the following property.
Let $H\ge2$. For all the inputs
$$
           3^a x+b,\qquad 0\le a\le H,\quad |b|\le\exp(H)
                     \quad (a,b\in\mathbb Z),                     \tag{1}
$$
one can choose **one** residue of x modulo $2^L$ with $L\le CH$.
On every completion of that residue, at time L all these inputs
have identical endpoints and identical effective grades. The latter
are the initial a plus the number of subsequent odd departures.
This applies to 2-adic arguments, hence to ordinary integers,
in particular every completion making the full list positive.

The order is optimal, since the extreme initial grades alone
require at least $\lfloor H\rfloor$ steps. It also applies after
an arbitrary prescribed prefix of length k with $O(H+k)$ additional
bits. Indeed the resulting affine family on the unread tail has
grades at most $H+k$ and log absolute sizes of the intercepts
bounded by $O(H+k)$, interpreting size as $1+|b|$.

The proof first thins the list by fair bits. For the main step,
run the currently lowest arm with an odd bias until the first tie
at the bottom. Every other arm has a negative drift in its gap
at parity mismatches. A single increasing function of the gap
includes the waiting times and controls the **maximum** gap
throughout. Resolve a tie, restore small offsets and repeat. The
total cost of these interventions is sublinear.

## Precedents and dependencies

This improves the power in [PR 225, SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION.md).
We use the ideas of the constructive pair method in
[PR 146](https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/PREFIX_COMPRESSION.md),
the centered packing argument of
[PR 222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
and the hold bound used in
[PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md).
The fair thinning in §3 would follow with room to spare from
[PR 233, POPULATION (3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/POPULATION.md).
We give all the estimates needed here, including a weaker
elementary thinning proof, to keep this theorem independent of any
external fusion asymptotic or ordinary convergence assertion.
Take H integral by rounding up and work with sufficiently large H.
Increasing H to a fixed threshold handles the other cases.

## 1. Arms and offsets

After reading the low j bits $x=r+2^j z$, $0\le r<2^j$, keep
the current state $3^q z+c$ of each arm, with q its effective grade.
Call $(q,c)$ its label. Reading the bit $w=z\bmod2$, the departure
has parity $e=(w+c)\bmod2$ and gives the next label
$$
       q'=q+e,\qquad c'=(3^e(3^q w+c)+e)/2 .
$$
Thus we can prescribe the parity of any one arm at every step.
Equal labels stay equal and we keep just one copy. Throughout the
construction use the real centered offset
$$
        R=c-3^q r/2^j,\qquad R'=(3^e R+e)/2 .
$$
If the conditional probability that the arm is odd is at most
$p=8/15$, then for some absolute $\rho<1$,
$$
       \mathbb E(\sqrt{|R'|}\mid\text{past})
                       \le\rho\sqrt{|R|}+1 .                    \tag{2}
$$
Indeed $((1-p)+p\sqrt3)/\sqrt2<1$. This covers both fair steps
and steps biasing one chosen arm to be odd with probability p.
All other arms have conditional odd probability p or $1-p$.
For estimates on an individual arm we can keep its identity even
after a merger.

For a pair ordered by grade, write the states as $X,3^g X+D$,
$g\ge0$. With parities e and f respectively, the updates before
any reordering are
$$
       g'=g+f-e,\qquad
       D'=(3^f D+f-3^{g'}e)/2 .                                 \tag{3}
$$
Here $D$ is an integer and $D=R_{\rm high}-3^g R_{\rm low}$.
The parities differ precisely at odd D.

## 2. Holding and forcing

At a positive gap g let $v_g=\nu_2(3^g-1)$. If D is even, a
common even step sends it to $D/2$, and a common odd step sends
it to $(3D+1-3^g)/2$. Put $\nu_2(0)=+\infty$.

* If $0<\nu_2(D)<v_g$, either choice drops the valuation by one.
* At $\nu_2(D)=v_g$, choosing even drops it below $v_g$.
* At $\nu_2(D)>v_g$, choosing odd drops it below $v_g$.

Thus we can force a mismatch after at most $v_g$ holds.
Under either random rule in §1 the duration W **including** the
next mismatch is dominated by $v_g+Z$, with Z a geometric variable
on $1,2,\ldots$ of success probability $1-p$. This is conditional
on the history at entry. Indeed when the valuation is at least
$v_g$, at each trial it drops below that level with probability
at least $1-p$. At lower valuation at most $v_g$ steps remain,
including the mismatch. The mismatch itself uses a fresh bit,
since the old D already decides that it occurs.

For odd $g$, $v_g=1$, and for even $g$, $v_g=2+\nu_2(g)$.
This follows by factoring $3^{2j}-1$ and using $3^2=1\bmod8$.
Consequently
$$
             v_g\ll\log(2+g),\qquad \sum_{g=1}^u v_g\le 3u .    \tag{4}
$$

We record a deterministic pair bound. At a mismatch with
positive gap choose the lower arm odd so g decreases. This
reaches equal grades in $O(g)$ steps by (4). The difference
then has log size $O(g+\log(2+|D|))$ by (3), since each step
grows its magnitude by at most $3/2$ times the old magnitude
plus $1+3^g$ with g the initial gap.

At equal grades orient so $D\ge0$. For positive even D choose
both even and halve it. For odd D choose the first even and
the second odd. This makes gap one and offset
$A=(3D+1)/2$. Take $v=\nu_2(A)$ common even steps, then
the first odd and the second even. At equal grades the new
difference is
$$
              \frac{A/2^v-1}{2}
                      \ \le\ \frac{3D}{4\cdot 2^v}.
$$
Thus the total number of steps until equality is
$O(\log(2+D))$. For every nonfinal reduction the decrease in
log size pays for its steps, and the last reduction costs at
most $O(\log(2+D_{\rm initial}))$ as well. In summary, a pair
can be fused in
$$
                      O\big(g+\log(2+|D|)\big)                  \tag{5}
$$
additional bits.

## 3. Fair thinning in linear time

After $O(H)$ bits we can retain at most $O(H^{4/5})$ labels,
with grade spread $O(H)$ and every $|R|\le H^{10}$.

First choose fair bits. Put
$V_j=\sum(1+\sqrt{|R|})$ over **distinct** labels and write
$G_j$ for the grade spread. At a fixed grade the offsets are
unit spaced. Thus there are $O_B(1+G_j)$ terms with $|R|\le B$.
Using (2) with B a sufficiently large constant gives
$$
        \mathbb E(V_{j+1}\mid\text{past})
                  \le \rho' V_j+C(1+G_j),\qquad \rho'<1 .
$$
Indeed on the other terms the additive constants are absorbed
by increasing $\rho$ slightly. Here $V_0\le\exp(O(H))$ and
$G_j\le H+j$. After $C_1 H$ steps with a large absolute
$C_1$ we can choose a prefix with $V_j=O(H)$. In particular
there are $O(H)$ labels and their offsets are $O(H^2)$.

Order these labels by grade. We give an elementary estimate
for one consecutive pair at gap g after another H fair bits.
Its probability of remaining distinct is at most
$$
                       C(1+g) H^{-1/5}.                          \tag{6}
$$
Throughout these H bits both absolute offsets stay at most
$H^{40}$ except with probability $O(H^{-10})$, by (2),
Markov's inequality and a union bound.

Starting at a positive gap a, run until the first grade tie.
Before that tie the embedded gap jumps are a fair simple
random walk. With $\ell=\log(2+H)$, every hold duration is
at most $C_2\ell$ except with total probability $O(H^{-10})$
over the H steps, by §2 and the deterministic $O(H)$ gap bound.
In a budget $m=\lfloor H^{3/4}\rfloor$ the conditional chance
of missing a tie is therefore at most
$$
                  C(1+a)\sqrt{\ell/m}+O(H^{-10}).
$$
Indeed otherwise at least $\lfloor m/(C_2\ell)\rfloor$ jumps
would avoid zero. By reflection the probability of that event
is bounded by $2a+1$ times the largest point mass of the free
walk, which is $O(\sqrt{\ell/m})$. At gap zero the tie is
already available.

At a tie with offsets at most $H^{40}$, give the pair
$r=\lceil C_3\ell\rceil$ fair steps. For $C_3$ large, (2)
gives bounded expected square-root offsets for both. Also the
expected square of the grade difference is at most r, since the
signed difference starts at zero and is a martingale with
increments bounded by one. With probability at least $1/2$
the offsets are bounded by an absolute constant and the gap
by $2\sqrt r$ (increase the offset bound if needed). Then (5)
gives a merging word of length $O(\sqrt r)$, since $D$ has
log size $O(1+g_{\rm current})$. Allocate $\lceil C_4\sqrt r\rceil$
fair steps to this word. The total conditional chance of success
from the tie is at least $\exp(-C_5\sqrt{\ell})$. Whether or
not it succeeds, the new gap is $O(\ell)$.

Use $\lfloor H^{1/8}\rfloor$ such trials, each seeking a tie
for at most m steps, then running the two short blocks immediately.
They fit in H steps for large H. Abort on a missed tie or an
excessive offset at a tie. The first wait starts at g, and
every subsequent wait at $O(\ell)$. Thus the union bound for
aborts costs
$$
      O\big((1+g)\sqrt{\ell/m}
            +H^{1/8}\ell^{3/2}/\sqrt m+H^{-9}\big).
$$
The probability that all trials are attempted and fail is at
most $(1-\exp(-C_5\sqrt{\ell}))^{\lfloor H^{1/8}\rfloor}$ by
conditioning successively. This proves (6).

The number of surviving labels minus one is at most the number
of consecutive pairs still distinct. In (6) the original gaps
sum to $O(H)$, giving expected count $O(H^{4/5})$. By (2) and
a union bound the probability of an offset exceeding $H^{10}$
at the end is $o(1)$. Choose a prefix satisfying both bounds,
enlarging the count constant by a fixed factor. This proves
the asserted thinning.

## 4. Negative drift in a common increasing function of the gap

Suppose the minimum grade is unique. During this stage choose
bits so this arm is odd with probability $p=8/15$ at each step
until some arm ties it. No arm can pass it without a tie.
For the analysis we may continue the same bias for a fixed
horizon even past the first tie, and track each other arm only
up to its own first tie with the chosen arm.

For a positive gap g to such an arm, the next jump goes down
with probability p. With $r=(1-p)/p<1$ define
$$
  w_g=\frac1p\sum_{j\ge0}r^j(v_{g+j}+5),\qquad
  F(0)=0,\qquad F(g)=\sum_{a=1}^g w_a .
$$
Then
$$
       p w_g-(1-p) w_{g+1}=v_g+5,\quad
       1\le w_g\ll\log(2+g),\qquad g\le F(g)\ll g .             \tag{7}
$$
For the last upper bound use (4) on $1,\ldots,g+j$ and sum
geometrically. If $g'$ is the gap at the jump, then
$$
       \mathbb E\big[W+F(g')-F(g)\mid\text{past}\big]
            \le v_g+1/(1-p)-(v_g+5)\le-1 .                     \tag{8}
$$
This uses the sign distribution at the mismatch and the hold
bound, with no independence assumption between separate arms.

Here is a uniform finite-horizon version. Assume initially
at most $O(H)$ arms, spread at most $H^{3/2}$, and
$|R|\le H^{10}$. With positive probability, simultaneously
for all opponents and all dates $0\le t\le H^2$ up to and
including their own first ties,
$$
          F(g_t)+t\le F(g_0)+C_6\ell^3.                          \tag{9}
$$
We may also require every $|R|\le H^{40}$ throughout this
horizon. To prove it, consider the first $H^2+1$ jumps of
one pair or stop at its first tie. These gaps are at most
$3H^2$ even if the physical horizon has been exceeded.
Clip each W above at $C_7\ell$. By §2 and (4), the union
probability of any clipping over all the pairs and jumps is
$O(H^{-10})$ for $C_7$ large. With the clipped W the increment
Z in (8) has conditional expectation at most $-1$ and
$|Z|\le C_8\ell$. Thus
$$
     \mathbb E(e^{\lambda Z}\mid\text{past})\le1,\qquad
                  \lambda=c/\ell^2
$$
for small absolute c, by $e^x\le1+x+2x^2$ for $|x|\le1$.
After a tie set further increments to zero. Iteration and
Markov's inequality bound the probability of any specified
partial sum exceeding $C_9\ell^3$ by $\exp(-cC_9\ell)$.
Union bound over arms and jump numbers. On the event without
clipping, between successive jumps add at most $C_7\ell$ to
the last sum, since the gap stays fixed. This proves (9)
with failure probability $o(1)$. The offset requirement also
has failure probability $o(1)$ by (2) and a union bound.

## 5. Successive stages

Start from §3. Write G for the current spread and assume at
least two distinct labels remain. If the minimum is unique,
choose a prefix as in (9), stopping at the first tie of the
lowest arm with any opponent. It occurs within the horizon,
since $F(G)+C_6\ell^3<H^2$ for large H in the stipulated range.
If the minimum is tied already, spend zero steps here.
Writing t for this duration and $G_*$ for the spread at its
end, monotonicity and (9) give
$$
                    F(G_*)+t\le F(G)+C_6\ell^3.                 \tag{10}
$$
This maximum bound works even if the opponent attaining the
maximum changes. If the tied arms have fused, the label count
has dropped. Otherwise force two tied arms to fuse by (5).
Their difference is the difference of their centered offsets,
so this costs $O(\ell)$ bits.

The forced bits can grow the remaining offsets to at most
$H^{C_{10}}$, by their update in §1. Use $O(\ell)$ further fair
bits to restore all offsets to at most $H^{10}$. Such a choice
exists by (2), Markov's inequality and a union bound. During
these two short blocks the spread can grow by at most
$O(\ell)$ and hence F by at most $O(\ell^2)$ by (7).
The new spread $G_{\rm next}$ satisfies
$$
            F(G_{\rm next})+t\le F(G)+C_{11}\ell^3.
$$
The number of stages is $O(H^{4/5})$ because each removes
at least one label. All starting spreads are therefore $O(H)$
by induction, using
$F(G_{\rm initial})+O(H^{4/5}\ell^3)=O(H)$.
This justifies the $H^{3/2}$ condition at every use of (9).

Sum the last inequality. The total biased duration is $O(H)$.
All the short blocks together cost $O(H^{4/5}\ell)=o(H)$.
Adding the preparation proves the theorem. Every choice fixes
only a finite prefix, and the identical final pair $(q,c)$
gives the single affine state $3^q z+c$ on its entire cylinder.

A missing step for ordinary convergence would be to control a
**specified completion**, in particular the all-zero high tail
of a positive ordinary start. The existence theorem supplies
no choice of those digits for a prescribed start.

## Lean scope

[Pair](Pair.lean), [Drive](Drive.lean) and [Fuse](Fuse.lean), in
that order, prove the deterministic two-arm estimate of §§1–2 in
Lean 4.36.0 with Std. In particular `AffinePair.pair_bound` gives
a uniform cylinder with common grade and state after at most
$4g+3+5(1+\lfloor\log_2(|D|+3^g)\rfloor)$ steps.
These files do not formalize the probability estimates or the
multi-arm argument in §§3–5.
