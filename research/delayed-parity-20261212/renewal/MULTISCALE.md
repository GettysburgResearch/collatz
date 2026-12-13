# Keeping the square-root bound on arbitrary intervals

**PROPOSED written theorem.** This strengthens the upper
bound in [INTERVAL](../trace/INTERVAL.md), using the
stopped channels of [EXITS](../trace/EXITS.md). We use
their analytical inputs, in particular
[TAO (1)](../harmonic/TAO.md) and the translated
survival estimate of [FUSION](../probe/FUSION.md).
The result concerns approximation over an entire given
interval. It does not identify the constant Fourier
coefficient on that interval.

## 1. Result

Take $N=2^L$ consecutive positive integers $A+x$,
$0\le x<N$, with A arbitrary. For the shortcut map T
and odd count $Q_n$ take either of the functions
$$
 \begin{array}{ll}
  b_{Q_n(A+x)}(-1)^{T^n(A+x)}
       & (n\ge0,\ |b_q|=1),\\
  g(Q_n(A+x),T^n(A+x))
       & (n\ge L/\mu-C\sqrt L,\ |g|=1),
 \end{array}
$$
with $\mu=1-\tfrac12\log_2 3$ and C fixed. For each
such f use its normalized Fourier coefficients on
$x\bmod N$, and the probabilities
$p(h)=|\widehat f(h)|^2$. Uniformly in all the choices,
$$
        \boxed{\displaystyle
         \mathsf H(p)\ll_C\sqrt L .}                              \tag{1}
$$
There is a **common** list of at most
$2^{O_C(\sqrt L/\delta)}$ frequencies carrying at least
$1-\delta$ of every such law for $0<\delta\le1$.
The corresponding omitted squared norm is still at
most $\delta$ for amplitudes of modulus at most one,
by convexity. For fixed $\delta<1$ the order of the
logarithm of the list size in L is optimal in this
class by [OVERLAP](OVERLAP.md) using $n=L-1$ in
the first case. That lower bound has additional
inputs and says nothing about a lower bound at every
late date.

We first recall the channel notation. Use log base
two, $F=L^{1/4}$ and $J=\min(n,\lfloor L/\mu\rfloor)$.
At date j and grade q use the width and its log
$$
    W=W_{j,q}=2^{L-j}3^q,\qquad S=S_{j,q}=\log_2 W,\qquad
              R_{j,q}=\min(S,n-j).
$$
Channel intervals $I_{j,q}$, padded periods $M_{j,q}$
and their unitary Fourier transforms are as in INTERVAL.
Fix the **same** periods throughout with
$$
             K=k_*-1,\qquad k_*=4^r,\qquad
                     L^{1/40}\le K\le L^{1/30}.
$$
This choice is possible for large L. We retain all
$S\ge F$ as in EXITS. A retained channel with $j<J$
is a continuing source if $S\ge F+1$, so both target
channels are retained. Other retained channels stop,
including all at J. The letter b in a single step
denotes its parity, independently of the earlier
phase notation.

For levels $k=k_*, k_*/4,\ldots,4$ let $D^k_{j,q}$
be (4) of INTERVAL with its cutoff replaced by $k-1$.
The superscript k indexes a construction, not a power.
Thus $D^k$ has trit depth at most $k-1$ and mean
$\pi_j(q)=2^{-j}\binom jq$. Write
$$
    r^k_j=D^k_{j,q}/W_{j,q},\qquad
    U^k_j(q,y)=\sqrt{r^k_j(q,y)}\,\mathbf1_{I_{j,q}}(y)
            g(q+Q_{n-j}(y),T^{n-j}y) .
$$
We use g also for the first case of §1. Use the
whole-period operator $V^k$ at a step from j to
$j+1$ as in INTERVAL (6), with multiplier
$\sqrt{r^k_j(q,y)/r^{k,\prime}_{j+1}(q+b,z)}$ for
$z=(3^b y+b)/2$. In the denominator sum over **both**
possible parents, also using the same formula for
$r^k_j$ at parents outside the continuing rows.
Missing grades and terms with zero denominator have
weight zero. Only continuing rows are used in the
operator. Thus each $V^k$ is a contraction.

The top-level tuple $U^{k_*}$ is the one in EXITS.
We will couple its Fourier probabilities along a
stopped path of dates and grades with the same
marginal domination by $|\widehat U^{k_*}_j|^2$
as there. Our refinement is to arrange a stronger
frequency relation whenever a smaller trit depth
is needed in the code. Errors are charged only on
frequencies away from zero after multiplication
by the **previous** power of three.

## 2. Size of the changes of weights

Here and below "negligible" means $O_a(L^{-a})$
for every fixed $a>0$. Constants at power savings
in k are uniform in all levels. We record two
facts about the periodic coefficients. The bar over
a periodic function denotes its average. For $k>4$,
$$
 \begin{split}
   &\sum_q\overline{|D^k_{j,q}-D^{k/4}_{j,q}|}
                                      \ll_a k^{-a},\\
   &\sum_{q'}W_{j+1,q'}\overline{|r^{k,\prime}_{j+1}
                                     -r^k_{j+1}|}
                                      \ll_a k^{-a}
                              \qquad(a>0).                        \tag{2}
 \end{split}
$$
The second estimate holds also at the bottom level
with an absolute bound. All grades can be used
in (2). At a given grade each estimate before
summing is trivially at most twice the corresponding
binomial probability. For the second line this
uses the correct means on both incoming branches.

Here are details giving the uniform estimate in j
without requiring a trit comparison relative to an
individual small grade probability. At fixed j,
both constructions may be tested on an auxiliary
interval of length $2^M$ and then $M\to\infty$.
Use the replacement argument in INTERVAL §1 on
**all grades**, with m bits reserved at the end,
$m=k-1$ or $k/4-1$. If $j\le m$ no replacement
is needed. For larger j, to compare the two
constructions it suffices to perform at most
$k$ additional synthetic steps, starting after
the common synthetic portion. At each of these
steps at least $k/4-1$ actual dates remain.
TAO (1) on pieces of length $2^{k/4-1}$ gives
$O_a(k^{-a})$ in sum norm per step, and the endpoint
errors go to zero as $M\to\infty$ at fixed j,k.
The final bounded affine translations can likewise
be dropped in this limit. Taking the limit gives
the first inequality by periodic averaging, with
room to increase a. For the second compare the
construction with the last $k-1$ actual steps
followed by another actual step, against the one
at date $j+1$ using just $k-1$ actual steps.
This requires at most one replacement. The
ordinary push of the former gives the periodic
weight $r^{k,\prime}_{j+1}$ away from endpoints,
scaled to the auxiliary width. Multiplying by
the width in (2) makes this comparison independent
of the choice of original width. This proves (2).
Also, all the estimates for squared differences
of square roots follow from
$(\sqrt x-\sqrt y)^2\le |x-y|$.

We will bound energies after summing over dates.
Put $H_k=k^4$ and write $H=H_k$ at a fixed level.
In particular $H_{k_*}=o(F)$. We have
$$
       \sum_{0\le j\le J}\sum_{q:S\ge F}
          \pi_j(q)(1+R_{j,q})^{-2/3}\ll L^{1/3}.                 \tag{3}
$$
For the portion using $n-j$ sum directly. For S,
the binomially weighted S is the random walk
starting at L with steps $-1,\log_2 3-1$, equally
likely, of negative mean. Its expected number
of visits to each fixed unit interval is uniformly
bounded. Indeed after a visit there is a fixed
positive chance of a prescribed long run of
negative steps followed by never returning above
the bottom of the interval, by the negative drift
and the strong law. Restart the trial at successive
visits separated by at least that run length.
Sum over unit intervals from F to $O(L)$ to get (3).

## 3. High frequencies of a difference

At a fixed step write X for the continuing rows and
Y for the retained targets. Define
$$
        x^k=U^k_j|_X,\qquad y^k=U^k_{j+1}|_Y,\qquad
                       z^k=V^k y^k .
$$
All energies in this proof use counting norm and
unitary Fourier transform. For a frequency t in
turns put
$$
       s_k(t)=2\cdot3^k t\bmod1\quad\text{on X},\qquad
       a_k(t)=3^k t\bmod1\quad\text{on Y}.
$$
Call the corresponding frequency high if the
distance of this value from an integer is at
least $2^{-12H}$. Denote restriction of the Fourier
transform to these frequencies by $P_k$, with
the side implicit.

For any of $u=x,y,z$ the following estimates hold:
$$
 \begin{split}
  &\sum_{j<J}\|P_k u^k\|_2^2\ll\sqrt{LH},\\
  &\sum_{j<J}\|P_k(u^k-u^{k/4})\|_2^2
                                \ll_a k^{-a}\sqrt{LH}
                                             \quad(k>4),\\
  &\sum_{j<J}\|P_k(z^k-x^k)\|_2^2
                                \ll_a k^{-a}\sqrt{LH}.
 \end{split}                                                      \tag{4}
$$
The estimates for z also hold for its **separate**
parity branches, with the same branch used on both
sides of the differences. At the top level the
squared error for $z^{k_*}-x^{k_*}$ even without
$P_{k_*}$ is negligible.

To prove these assertions work in the physical
variables. Up to negligible boundary errors, all
the vectors at date j are periodic amplitudes times
the interval indicator and the common continuation
phase there. Indeed for $z^k$ the incoming point
at the next date lies in its corresponding interval,
except at the endpoints as in INTERVAL §2. The trit
and parity periods of the amplitudes divide
$2\cdot3^k$ on X, or $3^k$ on Y. For a single grade
let E be the mean squared amplitude times the channel
width. For the single x and y vectors,
$E\ll\pi_j(q)$ at its own date. For $z^k$, allowing
the discrepancy from $x^k$, the corresponding bound
can also use a constant times
$\pi_{j+1}(q)+\pi_{j+1}(q+1)$. In fact comparison to
$x^k$ costs in summed squared amplitude at most the
second line of (2) by contraction on each target
with factor
$\sqrt{r^k_{j+1}}-\sqrt{r^{k,\prime}_{j+1}}$
there, exactly as in INTERVAL §2. For the x and y
differences across levels use the first line of (2).
The same result for z differences then follows by
comparison with x. Individual branches are obtained
by parity restriction on X. All boundary errors here
are negligible after summing, since the widths are
at least $2^F$, the dimensionless weights at most
$O(3^{k_*})$, and operators have multipliers at
most one.

For precision when using the additional binomial
terms in the preceding bounds, a shift by one date
and one grade changes S and $n-j$ by $O(1)$, so
(3) continues to hold for them. In each of the
differences in (4) we have $\sum_q E\ll_a k^{-a}$
at each step. For any of the vectors or differences
the high energy on its channel is at most
$$
          C E\, \min\left(1,\sqrt{\frac{H}{1+R_{j,q}}}\right)
                                      +\text{negligible},         \tag{5}
$$
using the actual date and grade of that channel.
This is the proof of INTERVAL (10) with the indicated
periodic amplitude. Translate by positive multiples
through $2^{12H+1}$ of the relevant period
$2\cdot3^k$ or $3^k$. The amplitudes agree, and the
phase agrees on fusion by $\lfloor R_{j,q}/8\rfloor$
dates. For amplitudes with parity included, the
relevant two-adic test may share this one bit
with the amplitude. Under either fixed bit, its
probability is at most twice its Haar probability.
The remaining trit weights separate by the Chinese
remainder theorem. The period for averaging including
the fusion test, as well as each translation length,
is small enough to make the boundary errors negligible
since $H_{k_*}=o(F)$. The translated survival bound
of FUSION and the geometric average in ENTROPY (4)
now give (5).

Finally sum (5) by Hölder with exponents $4,4/3$,
using
$$
      \sum_{j,q} E(1+R_{j,q})^{-1/2}
        \le \left(\sum E\right)^{1/4}
                   \left(\sum E(1+R_{j,q})^{-2/3}\right)^{3/4}.
$$
For the second factor use (3), giving $O(L^{1/3})$ before raising
to $3/4$. The first sum is $O(L)$, and
$O_a(Lk^{-a})$ for differences. This proves (4).

## 4. Exact flows on the grouped frequencies

At a step partition the rows into classes
$u=(q,s_k)$ and columns into classes $v=(q',a_k)$,
using their respective frequency coordinates.
Use $P_u,P_v$ now for the orthogonal projections
onto these classes, including the unitary Fourier
change of basis as appropriate. An allowed pair has
$$
                 q'=q+b,\qquad s_k=3^b a_k\bmod1.                \tag{6}
$$
All individual rows in u can be coupled to all
columns in v for our purposes. Only (6) is required.
Every class at a smaller k lies in one class at a
larger k, and the pairs satisfying (6) respect
these projections.

Write $V_b^k$ for $V^k$ on just parity b of the
source, and zero elsewhere. Define
$$
               f_k(u,v)=\|V_b^k P_v y^k\|_2^2                   \tag{7}
$$
on allowed pairs and zero otherwise. There is at
most one receiving u for each $(v,b)$. The output
in (7) belongs to this row class, by the frequency
relation INTERVAL (8). Images of the different
parities are orthogonal. For the same parity and
different v the images are also orthogonal: the
operator $(V_b^k)^*V_b^k$ is diagonal in the physical
variables, with period dividing $3^k$ on each
target channel. Indeed there is at most one
predecessor on this branch, and in the odd case
its availability and coefficient have the stated
period after the inverse division by three.
This diagonal operator preserves each column
frequency class. Consequently
$$
       \sum_v f_k(u,v)=\|P_u z^k\|_2^2,\qquad
       \sum_u f_k(u,v)\le\|P_v y^k\|_2^2 .                       \tag{8}
$$
The second assertion is contraction.

Let $\bar f_{k/4}$ be the projections of the finer
assignments to these same endpoint classes for $k>4$.
We have, summing here also over steps,
$$
     \sum_{j<J}\sum_{u\ {\rm high},v}
          |f_k(u,v)-\bar f_{k/4}(u,v)|
                       \ll_a k^{-a}\sqrt{L H_k}.                 \tag{9}
$$
Indeed the projected assignment has (7) with
$V_b^{k/4},y^{k/4}$ and the **same** $P_v$, by
orthogonality of the finer assignments within v.
The mixed product $(V_b^k)^* V_b^{k/4}$ also has
period dividing $3^k$ by the same predecessor formula.
Thus when summing the squared norms of the differences
of these vectors over the high pairs they are
orthogonal for distinct coarse v. We obtain exactly
the high energy bound of (4) on the branch differences.
Use
$$
       \big|\|a\|^2-\|b\|^2\big|
                         \le\|a-b\|(\|a\|+\|b\|)
$$
and Cauchy–Schwarz with the single-vector bounds of
(4), increasing the initial power saving. For the
smaller level restricted to high classes of the larger,
the triangle inequality bounds its energy by twice
the larger-level energy plus twice the energy of the
difference, both available at the larger level.
This gives (9). The factor $\sqrt{L H_k}$ in the error is
important. A bound with L instead would not suffice.

## 5. Simultaneous refinement

We construct a single coupling at each step, with
row and column capacities from the **actual**
individual squared Fourier amplitudes
$|\widehat x^{k_*}|^2$ and $|\widehat y^{k_*}|^2$.
In particular the construction does not change the
distribution of the source to match a lower level.
At the top assign masses $g_{k_*}\le f_{k_*}$ to
the allowed coarse pairs. Trim excesses over row
class capacities. By (4) without frequency restriction
at the top and (8), the total trimming is negligible
and so is the total unserved row capacity. The
column capacities already hold. We need no lower
bound on the amount of column capacity used.

An edge at level k is active for refinement if
$$
                         \|s_k\|\ge2^{-10H_k} .                   \tag{10}
$$
Its two endpoint classes are then high in the sense
of §3, since $\|a_k\|\ge\|s_k\|/3$ by (6).
Given the selected masses $g_k$, refine only pairs
whose ancestors **and the pair itself** are active.
For each such pair propose all the masses at level
$k/4$ from $f_{k/4}$ over it. Trim these nonnegative
numbers to meet the following upper bounds:

1. Inside each parent pair the total is at most $g_k$.
2. At each finer endpoint class the total is at
   most the actual capacity of the class.

Use any successive deletions of just the excesses,
first for parent pairs, then row and column classes.
All constraints are upper bounds. Use $g_{k/4}$
for the result and zero on other pairs.

Here are the estimates for these trimmings. For each
step from k to $k/4$, the **endpoint** trimmings summed
over dates are at most
$$
                          O_a(k^{-a}\sqrt{L H_k}).               \tag{11}
$$
In fact before the trimmings the row totals are at
most the energies of $z^{k/4}$ and the column totals
at most those of $y^{k/4}$ in each class. On the
rows compare $z^{k/4}$ to $x^{k_*}$ via
$z^{k},z^{4k},\ldots,z^{k_*}$. On the columns
compare $y^{k/4}$ via the corresponding y's. At
each comparison $u^h$ with $u^{h/4}$ use (4) at
h: **every proposed endpoint** lies over a high
endpoint at h for $h=k,4k,\ldots,k_*$. Sum
absolute differences of squared norms over the
finer classes by the Cauchy–Schwarz argument of
(9), including its triangle inequality for the
smaller level, now just using orthogonal Fourier
projections.
The restriction to any subset of the high
frequencies only decreases the squared-norm bounds
in that argument. The top discrepancy on rows is
negligible. The estimates
$O_a(h^{-a}\sqrt{L H_h})$ sum geometrically for
large a, giving (11).

Write $D_k$ for the total deficit of $g_k$ from
$f_k$ just on pairs with all **strict** ancestors
active, summed over steps. Top deficit is negligible.
For an active parent with all ancestors active the
first trimming costs at most
$|\bar f_{k/4}-f_k|+(f_k-g_k)$ there. The unused
fraction of the parent mass after this trimming,
before endpoint trimmings, is at most
$|\bar f_{k/4}-f_k|$. Thus (9),(11) give
$$
       D_{k/4}\le D_k+O_a(k^{-a}\sqrt{L H_k}),\qquad
       \sum_{\rm eligible}
         \left(g_k-\sum_{\rm children}g_{k/4}\right)
                     \ll_a k^{-a}\sqrt{L H_k}.                   \tag{12}
$$
The sum is over active parent pairs with all ancestors
active, over all steps. In particular the second
bound is independent of any deficits passed down.

Realize all these assignments simultaneously starting
at the finest level. Each pair at that level uses any
coupling of the available row and column masses in
its two endpoint classes, since the relation there
is complete between the two classes. More explicitly
one can allocate submasses separately on the two
sides and take a normalized product for each pair.
Next fill the residuals at its parents, and continue
up to the top. There is enough endpoint capacity
since at each parent class the mass already used
is exactly the sum of the selected child masses
incident there, and both endpoints of each such
mass have their prescribed parent. Thus each
actual coupled edge has (6) at the top, and on
some successive lower levels. Call an edge **lost
at k** if it was active at every level reached
through k, with $k>4$, but not refined from k
to $k/4$. Its total mass at this step of refinement
over all dates has the second bound of (12).
We need not count inactive parents as lost.

This gives the same one-sided path construction
as EXITS §2. At each date distribute the continuing
submass by the coupled rows, using the proportion
assigned to each column and level. Kill any excess
on an unserved row. The submasses reaching any date
are dominated by the full corresponding energies
because of the column capacities. Stop on entering
a stopping channel. The total killed mass is
negligible, and the expected number of lost edges
at k is bounded by (12). This construction also
preserves all single-date bounds of EXITS. At the
initial channel apply the padded-to-exact coupling
INTERVAL (9), which only needs this initial marginal.

## 6. A code using several trit depths

For an actual coupled path let $\tau\le J$ be its
stopping date and $t_j$ the frequencies in turns.
For each k put
$$
              u_j^k=\operatorname{center}(2\cdot3^k t_j).
$$
Use a fixed half-open interval for centering.
Whenever (6) at k holds on the edges of an interval
$[i,i+l)$,
$$
         2^l u_i^k-3^{q_{i+l}-q_i}u_{i+l}^k\in\mathbb Z .        \tag{13}
$$
Indeed (6) implies the one-step assertion by
multiplying by two. If the absolute values of both
endpoints are below $2^{-2l-2}$ this integer must
be zero. The decoder works backwards. For such a
good interval, given the later endpoint only the
grade difference in $[0,l]$ needs to be described.
Any single edge at this level can always be encoded
by its parity and the bounded integer in (13),
using a fixed number of bits.

### Intervals longer than the first block length

Start at level $k_*$ with the entire interval $[0,\tau)$.
As in INTERVAL §6 take the maximal aligned dyadic
intervals covering it, processed from right to left.
For lengths $l>H_{k_*}$ use the good-interval code
just described, splitting all other intervals in half
and starting with the later half. Each decision gets
a flag. At lengths at most $H_{k_*}$ pass to the
procedure below.

For l above this cutoff the probability at any given
possible interval of ending by $\tau$ and failing the
small-endpoint test is
$$
         O\left(\min\left(1,
                        \sqrt{\frac{l}{1+J-i-l}}\right)\right).
$$
This follows from the angle estimate of EXITS,
also valid for the doubled angle by decreasing
the distance threshold by a factor two. Here
$k_*\ll l$. Thus at dyadic length $l\ge H_{k_*}$
the expected number visited is $O(1+\sqrt{L/l})$.
Indeed there are at most two initial intervals of
the given length, and other nodes require a bad
parent. Sum the last probability over all aligned
possible parents, as in INTERVAL §6. Alignment
here is to multiples of the length from zero and
does not require knowing $\tau$ in that sum.
This part costs $O(\sqrt L)$ in expectation since
the cost per visited interval is $O(\log(2+l))$.
The expected number of initial calls of length at
most $H_{k_*}$ to the next procedure is
$O(\sqrt{L/H_{k_*}})$, absorbing the $O(\log L)$
possible shorter initial intervals since
$H_{k_*}\ll L^{4/30}$.

### One call at level k

A call treats a nonempty interval of at most
$H_k=k^4$ consecutive edges assigned at least down
to this level, with (13) available there. It
receives the final endpoint in this level's
coordinates and returns the first endpoint.
At $k=4$ simply give all single edges in reverse
order. At $k>4$, if any edge in the interval is
lost at k, likewise give all its edges separately.
The cost of such an exceptional call is $O(H_k)$.
Use a flag to indicate this option.

Otherwise call a source date j in this interval
low if $|u_j^k|<2^{-10H_k}$. Give the first and last
low dates if present, say a and b, or a flag for
their absence. For the block $[a,b+1)$, first
encode the single edge at b, then use (13) with
zero integer from a to b, writing the grade difference
even for this zero-integer block. This works since
$b-a\le H_k$ and both dates are low. For $a=b$
only the single edge is used. No hypothesis on
intermediate dates in this block is needed.

There remain at most two stretches of edges in
the call, or one stretch if no low dates were
present. All their sources are high in the sense
of (10). Since they have not been lost, all were
refined to $k/4$. Split each such stretch from
its start into blocks of length $H_{k/4}$ and
a possible last shorter block. Process these
using the procedure at $k/4$, staying in that
level for the whole stretch. As always process
all the pieces in reverse chronological order.
The number of bits at this call apart from its
child calls is $O(k+\log(2+H_k))$, outside the
exceptional option. Indeed there are at most
two stretches on which a change of level is
needed, costing $O(k)$ each as checked below.

Let $N_k$ be the expected number of calls at
level k, counting the coupled paths with no
top failure. By (4) applied to the **actual**
frequencies, with the refinement restriction
taken into account as follows, the expected
number of high source dates reached at level k
is $O(\sqrt{L H_k})$. For the top this is (4)
directly. At lower levels a reached high source
must also be high in every ancestor since its
edge was refined to this level. On this set
compare the actual energies to $|\widehat x^k|^2$
by the same telescope as in (11), using only
x vectors. This costs at most $O(\sqrt{L H_k})$,
including all steps. This proves the stated
bound using (4).

Each edge is visited at most once at a given
level. Consequently
$$
             N_{k/4}\le 2N_k+
                        O(\sqrt{L H_k}/H_{k/4}),\qquad
             N_k\ll\sqrt{L/H_k}.                               \tag{14}
$$
Indeed the second estimate follows by induction
from the top estimate, since
$\sqrt{H_k/H_{k/4}}=16>2$.
The expected total cost of all the calls is thus
$$
 \ll \sum_k k\sqrt{L/H_k}
         +\sum_{k>4} H_k O_a(k^{-a}\sqrt{L H_k})
                \ll\sqrt L .                                    \tag{15}
$$
The second sum uses (12) for the exceptional
calls. The k's run over powers of four.

## 7. Precision and termination

First supply $\tau$ and $q_\tau$ in $O(\log L)$ bits
and a flag for direct encoding versus the short periodic
arc description. Then use the endpoint description
in EXITS §3, of expected cost $O_C(\sqrt L)$ bits, to describe
$u_\tau^{k_*}$ to accuracy $O(1/W_{\tau,q_\tau})$.
Changing to the doubled angle costs at most one
extra centering choice. Thus the decoder need not know
n or which phase function was used. Every restriction of
terminal events to the constructed subflow is permitted by
the domination of §5.

For a passage to the smaller level $k'=k/4$ we
use the exact relation at the common boundary
$$
                      u^k=3^{k-k'} u^{k'}-m
$$
for an integer m with $|m|\le 3^{k-k'}+1$.
Supply this integer to cost $O(k)$ bits. Supply
the analogous integer also at the other end of
the stretch on returning to k. These are exact
integers from the true values. With exact
integers also in (13) the only error is propagated
linearly from the terminal approximation. The
two scale changes cancel in the multiplier for
each stretch. Hence the initial error is at most
$$
                 O\big(3^{q_\tau}2^{-\tau}/W_{\tau,q_\tau}\big)
                               =O(1/N).
$$
To obtain $t_0$ also give the integer lift of
$u_0^{k_*}$, costing $O(k_*)$. Use the final
index from INTERVAL (9) to give the exact input
frequency h, costing $O(\log L)$.

All the lengths and choices are recoverable in
order using fixed length fields where the ranges
are known and the specified flags and recursive
rules. On failure of the grid coupling, of the
top transport or of the exceptional-set estimate
in the terminal description, give h literally
after a failure flag. These cases cost $o(1)$
in expectation apart from the flag. Thus there
is a prefix code of expected length $O_C(\sqrt L)$
for descriptions determining h, with decoder
independent of A, n, g. The coding inequality
proves (1), and taking all descriptions of length
at most a large constant times $\sqrt L/\delta$
gives the common list by Markov's inequality.
