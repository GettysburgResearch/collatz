# Measuring the jumps with a two-sided path

**PROPOSED.** This note obtains the same $O(n^{-1/2})$ normalized
error for the jump masses as [Count](COUNT.md) obtains for integers.
Here **no** ordinary mixing estimate is needed. Use the measures and
estimates of [Walk](WALK.md), [Matching](MATCH.md), [Entry](ENTRY.md)
§§1–2 and [Bridge](BRIDGE.md) §§1–2.

Let $a_n(s)=\nu\{I=n,M=s\}$, $n\ge1$, $s=q-pn>0$ for integral $q$.
We prove for a finite constant $\mathcal B\ge0$,
$$
       n^{3/2}a_n(s)=\kappa\mathcal B\,\Phi(s)
                              + O((1+s)^4 n^{-1/2}).              \tag{1}
$$
The constant $\mathcal B$ is exactly one by [Root](ROOT.md). The main
idea is to retain the actual path through the central block. Count
the existence of a winning match, even if several words tie.

## 1. The cut and the tests

Put time zero just before the final $n$ letters $u$ of an actual
history. Time $n$ is the endpoint. Fix a nonnegative integer $g$
and give the cut height $H_0=g$. Heights increase by $e-p$ along
each forward bit $e$, including in the older past. Write $Z_t$ for
the ternary endpoint at each date $t$. The actual word must satisfy
$H_n=s$, that is $g=s-\sigma(u)$. When $M=s$ the following conditions are necessary.

* $g$ is a nonnegative integer, since $u$ is an eligible competitor
  and the winning word has length $n$.
* $H_i>0$ for $1\le i\le n$ because all suffix scores are at most
  $s$ and the difference $H_i$ cannot vanish by irrationality.
* The older past has $M(Z_0)\le g$, since a better score there
  could be extended by $u$. In particular all past heights are
  nonnegative.

The measure at fixed $g$ is $\nu$ on the older past restricted by
$M(Z_0)\le g$, times $P$ on $u$ with the stated path and count
conditions. This uses the splitting formula of Walk §2. Different $g$
give disjoint contributions at fixed $s$.

Here is a precise test on a segment from date $t$ through $t+j$.
Look for a positive word $v$ of length $j$ eligible at $Z_{t+j}$.
Denote the actual block by $b$. Require first fusion at $j$ between
$b$ and $v$ in the sense of Matching §2. Put $k'=q(v)-q(b)$.
Record a **strict** mark if $k'>H_t$. Record an **equal** mark if
$t=0$ and $k'=g$. Allow the empty word and fusion at zero.
No other time $t$ permits equality, since $H_t$ is nonintegral
there. In particular at $g=0$ an equal mark is already present at
zero. Extending a mark by the actual tail to $n$ gives an eligible
word of score $s+k'-H_t$ and length $n-t$.

For the initial test through $L$, require at least one equal mark
and no strict mark with $0\le t+j\le L$ (allow $t<0$), counting
marks by their **ending date**. Call the indicator $D_L$. A strict
mark ending at or before zero is impossible under $M(Z_0)\le g$. To see this,
extend it to zero. An infinite union over earlier start dates is
measurable. At the terminal end require $T_L(s)$ from Bridge §2.

If the initial test through $n$ passes then the winner has score $s$
and length $n$. Indeed the equal mark supplies the required word.
A strictly better word could be chosen positive. Align it on the
right with the actual history, so $t=n-|v_{\rm full}|$, and cut at
first fusion. Removing a common tail preserves the score advantage
and leaves a positive prefix, hence gives a strict mark. Conversely
a winner at $n$ gives an equal mark by the same cutting procedure
and precludes every strict mark. This proves the equivalence using
existence alone. On such histories the terminal test through $L<n$
also passes because equality is impossible at a shorter length.

## 2. Cost of a mark

For an actual height $h=H_t\ge0$ and fixed $Z_t$, fresh independent
actual letters give the following bound for either kind of mark of
length $j$ with nonnegative path heights on the segment, namely
$$
                  C\exp(-c h-c j^{1/4}).                         \tag{2}
$$
Indeed $k'\ge h$ and for the initial translation
$c'=3^{k'}R(v)-R(b)$ one has
$|c'|\le j3^{k'}$, $c'\in\mathbb Z$, $c'\equiv Z_t\bmod 3^{k'}$.
These follow from positive $v$, prefixes of $b$ at height at least
zero, and the ternary relation. For each $k'$ there are at most
$2j+1$ translations. Use Entry (3) with the actual letters fresh
and sum the geometric tail. The estimate is uniform in the past.
Below polynomials in $h,j$ may always be absorbed by decreasing $c$.

Use the unnormalized forward measure from $g$ with positive prefix
weights $P(b)U^-(g+\sigma(b))$ on paths staying positive after the
cut. At time zero its mass is $U^-(g)$ if $g>0$, and 1 otherwise.
Consistency follows from Walk (4) with signs reversed. Integrate also
the older past with $M(Z_0)\le g$ and sum over $g\ge0$. Call this
possibly infinite measure $\Lambda$. For $D_{-1}=0$ the essential
bound is
$$
 \int |D_i-D_{i-1}|(1+H_i)^b\,d\Lambda
                                  \ll_b L_i \quad(b\ge0).         \tag{3}
$$
At zero only $g=0$ contributes and its older mass is at most one.
A new equal mark at $i>0$ costs a stretched exponential by (2) at
$t=0$, including the older mass $O(1+g)$ and terminal harmonic
weight $O(1+g+i)$. For a change to failure a strict mark ends at $i$,
and an equal mark has previously occurred. We detail the two cases.

**Starts before the cut.** Write $t=-d<0$, so $j=i+d$.
Before the block of $d$ older letters $a$, the height is
$h=g-\sigma(a)$. Forget the older maximum test except for the
requirement that the history before $a$ has ceiling at most $h$.
The measure there is $\bar\nu_h$ of mass $O(1+h)$.
At fixed $d$ sum over $h\ge0$ on the grid $pd+\mathbb Z$.
By splitting $\nu$, the $d$ letters and the next $i$ letters now
carry ordinary product weight before the terminal harmonic factor.
There is no extra multiplicity from summing $g$, since $a,h$ determine
$g$. Apply (2), with the past before $a$ fixed, paying at most
$O((1+h+j)^{1+b})$ for the terminal weight and moment. Summation over
$h,d$ leaves stretched exponential decay in $i$.

**Starts at or after the cut.** Write $t+j=i$, $t\ge0$. If
$j\ge i/2$, use (2) after the prefix to $t$. At given $h=H_t$,
$g\le h+t$ and $H_i\le h+j$. The number of $g$ and possible heights
in any unit range, older mass, and final weights cost at most a
polynomial in $1+h+i$. Thus this case is stretched exponentially
small. If $j<i/2$ and the previous equal mark has length $e>t/2$,
use (2) for that equal mark alone, absorbing polynomial factors
in $i,g$. Otherwise take an equal mark of length $e\le t/2$.
At fixed $g$ it costs $O(\exp(-c g-c e^{1/4}))$. From its end the
ballot estimate to a height $h$ at $t$ costs
$O((1+g+e)(1+h)L_{t-e})$. Apply (2) at $t$ and pay
$O((1+h+j)^{1+b})$ for the terminal weights. Here $t-e\ge i/4$.
Sum over $g,e,h,j$ with the older mass $O(1+g)$ to obtain (3).
This accounts for dependence between the two marks without multiplying
probabilities of overlapping tests.

In particular
$$
          \mathcal B=\lim_{L\to\infty}\int D_L\,d\Lambda
             =\sum_{i\ge0}\int(D_i-D_{i-1})\,d\Lambda            \tag{4}
$$
is finite and nonnegative and the truncation error is $O(L^{-1/2})$.

## 3. The middle and the missed competitors

Take $L=\lfloor n/4\rfloor$. Count paths as in §1 passing $D_L$
and $T_L(s)$. Exactly the signed expansion of Bridge §3 applies.
The initial signed measures now use the increments in (3) at height
$H_i$. In the zero-time term the only contribution is at $g=0$.
The middle factor is Bridge (5) with $a=H_i$, since harmonic weights
cancel and $g$ is integral. The estimate (3) supplies the required
moments. Thus the truncated count times $n^{3/2}$ is
$$
                  \kappa\mathcal B\Phi(s)+O((1+s)^2/\sqrt n).
$$

For clarity, here are explicit bounds for the difference from the
true mass. Work under the original product weights on the actual
letters, without the terminal harmonic factor, and require the
specified ending height. A true winner with no equal mark by $L$
costs a stretched exponential by (2) summed over all $g$ where the
restriction $j>L$ applies to the length only. More explicitly sum
$C(1+g)\exp(-c g-c j^{1/4})$ over $g\ge0$, $L<j\le n$.
A falsely retained history must have a strict mark ending after $L$.
The cases $t<0$, $j>L/2$ or a prior equal mark longer than $L/4$
all cost stretched exponentials by the estimates of §2, now with at
most $n$ possible ending dates. For $j>L/2,t\ge0$ the same polynomial
count uses $g\le h+n$. The continuation after the tested block costs
at most one. Otherwise $t>L/2$ and the equal mark has length $e\le t/2$.

If $m=n-t\le L/2$, the strict mark extended to $n$ gives a better
word of length at most $L/2$. Remove any negative prefix. The terminal
test detects it unless the final $L$ actual bits have fewer than
$L/2$ ones. This exceptional $P$ mass is exponentially small, even
after summing the older masses for $0\le g\le s+pn$, of total
$O((1+n+s)^2)$.

For $m>L/2$, repeat the last, disjoint-block estimate of §2 up to
the strict mark, then complete from height at most $h+j$ to $s$
at cost $O((1+h+j)(1+s)L_{n-t-j})$. The total is at most
$$
 C(1+s)\!\!\sum_{t>L/2,\ n-t>L/2} L_t
            \sum_{0\le j\le n-t}e^{-c j^{1/4}} L_{n-t-j}
                 \ll (1+s)L_n/\sqrt n .
$$
Both convolution bounds follow by splitting at the midpoint.
These errors give (1), enlarging constants at bounded lengths.
All the estimates count only pasts capable of the indicated marks.
No uniform distribution of an actual integer endpoint was used.
