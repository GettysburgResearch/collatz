# A Brownian block conditional on almost all of the remaining trits

**PROPOSED written theorem.** This compares several trajectories on
a finite ternary grid, conditionally on a large specified portion of
their input. It is a short-time result in the original binary time.
[FLOW](FLOW.md) uses the conditional statement to pass beyond the
binary sampling range.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$ on rationals with odd
denominator. Let $Q_h(x)$ count the ones in the first h departures.
For a ternary unit u use
$$
        X_d(u)=a/3^d,\qquad
        0<a<2\cdot3^d,\quad a\text{ odd},\quad
                          a\equiv u\pmod{3^d}.
$$
A random u is uniform on ternary units, equivalently uniform at the
largest required finite depth. Use the usual 2-adic valuation and the
usual real size, specifying which is meant when needed.

## 1. Statement

Take a fixed finite number of coordinates, an integer $N\to\infty$,
and $d/N\to b>0$. Assume
$$
 d_i=d+O(\sqrt N),\qquad 0\le j_i=O(\sqrt N),\qquad
              (j_i+2d-2d_i)/\sqrt N\to z_i.
$$
Put $x_i=X_{d_i}(2^{j_i}u)$. For integers $t$ with $t/N\to s$ and
$0<s<b$, use
$$
  r=\lceil d-t/2+N^{3/4}\rceil,\qquad
  Z_i(h/N)=\frac{2(d-d_i)+2Q_{h+j_i}(x_i)-h}{\sqrt N},
                    \qquad 0\le h\le t.                          \tag{1}
$$
Interpolate linearly, rescaling the time interval to $[0,s]$ by
a factor tending to one. For every bounded continuous functional B
of these paths,
$$
 \boxed{\displaystyle
   \mathbb E[B(Z)\mid u\bmod3^r]\ \longrightarrow                     \mathbb E[B(W)]\quad\text{in }L^2 .}          \tag{2}
$$
Here W consists of standard Brownian motions started at the $z_i$,
independent until meeting, which run together after meeting.
Coincident initial positions begin together. In particular the
result holds for endpoint bins with a fixed finite set of boundaries
in each coordinate. Their marginal boundaries have limiting
probability zero.

The independent-increment and coalescence argument draws on
[PR 212, Coalescing grade paths][G] and its short binary comparison.
For merging two arms we use [PR 231, Pair (1)][P], with its written
proof. The conditional claim needs an extra step. Two conditionally
independent choices above the retained trits use one common source
of binary digits. Their relative slopes can agree. At those dates
a rational offset, controlled by the fresh upper trits, prevents
long stretches of common parities.

## 2. Coupling two choices

Write $D=\max d_i$, and draw v uniformly among units modulo $3^D$.
For the second family take
$$
            w=v+3^r\Delta\pmod{3^D},
            \qquad \Delta\text{ uniform modulo }3^{D-r}
$$
independently of v. This is the pair of conditional draws required
for the second moment in (2). We show that the two limiting Brownian
systems are independent.

Fix $\Delta$, let $\xi=X_D(v)$, and consider its real coordinate
in $(0,2)$. Each arm of the first family equals
$$
          2^{j_i}3^{D-d_i}\xi+c_i,
$$
and each of the second equals
$$
          2^{j_i}3^{D-d_i}(\xi+\Delta/3^{D-r})+c'_i .
$$
The offsets $c_i,c'_i$ are ordinary integers, chosen by parity
and the condition of lying in $(0,2)$. In choosing by parity,
$3^D\xi$ is odd, and the parity of $\Delta$ is fixed by its
chosen representative. Each offset is constant on pieces of a
common partition into $\exp(O(\sqrt N))$ intervals, uniformly in
$\Delta$. All formulas here are exact on the grid.

We may read the low binary digits of $\xi$ as those of an independent
Haar odd 2-adic number, using the same offsets from the real piece,
with an error tending to zero in total variation. This holds through
$t+\max_i j_i+O(1)$ digits, and also with any additional $cN$
digits if $s+c<b$. In fact for each real piece and each odd
binary class modulo $2^m$, the number of allowed numerators is
its interval length in numerator units times $(2/3)2^{-m}$ up to
$O(1)$, by excluding multiples of three. Multiplication by $3^{-D}$
permutes odd binary classes. Summing errors costs
$O(\exp(O(\sqrt N))2^m/3^D)=o(1)$. One can keep the true
probabilities of the real pieces by the same count.

Use this model for binary arguments. Each arm starts odd. For
$j_i>0$ its first $j_i$ parities are determined by the offsets
and the initial odd class, and need not be fair conditional
on the piece. **Before** conditioning on pieces, the fair
marginal law after the initial one, up to vanishing error,
follows from the grid count applied at depth $d_i$ to
$X_{d_i}(2^{j_i}v)$ or $X_{d_i}(2^{j_i}w)$. We use only this
unconditional marginal fact for the initial $j_i$ bits and for
bounds on real sizes.

After aligning the arms by their $j_i$ steps and reading h common
bits, the slope in the unread common binary tail is
$3^{K_i(h)}$, where
$$
                 K_i(h)=D-d_i+Q_{h+j_i}(x_i).
$$
At $h=0$ the common variable is constrained to be odd, so the first
aligned step can be discarded, at a cost $O(N^{-1/2})$ in (1).
For $h\ge1$ use the filtration containing $\Delta$, the real
piece, and the first h bits of the common variable. The next signs
$2e_i-1$ are a known vector or its negative, equally likely.
They are therefore martingale differences. The initial positions
converge in probability to $z_i$ since $j_i=O(\sqrt N)$ and the
marginal counts have fair fluctuations. Each path has the
tightness and uniform fourth moment bounds of a simple random
walk after the discarded step.

We will also use a bound on the real values **on the original
grid**. With probability tending to one, all the aligned states
through the block have real size at most $N^{10}$. Indeed they
start in $(0,2)$, and using a fair word for each marginal,
$\sqrt{T^m x}$ is bounded by the same word started at 2 and
then square-rooted. Its expectation stays bounded by the
inequality
$$
 \mathbb E\sqrt{(3^e y+e)/2}\le
            \frac{1+\sqrt3}{2\sqrt2}\sqrt y+1
$$
for a fresh fair e after the fixed initial one. The coefficient
is strictly less than one. Apply the union bound and the grid
comparison for each arm. Similarly, simultaneously at every
aligned date, each count differs from $h/2$ by at most $N^{2/3}$
with probability tending to one.

## 3. Times when the two slopes coincide

First take a pair across the two families. Work up to
$t_0=t-\lceil4N^{3/4}\rceil$ for large N. If their slopes agree
at h, their remaining depths are equal to some
$$
          d'=D-K_i(h)\ge r+\tfrac12 N^{3/4}
$$
on the preceding good count event. At every step the numerator
at the remaining denominator is multiplied by $2^{-1}$ modulo
that denominator. For example the odd branch at depth l gives
$(a+3^{l-1})/2$ at depth $l-1$. Thus at h the two remaining
numerators are congruent to $2^{-h}v,2^{-h}w$ modulo $3^{d'}$.
The difference of the states in second-minus-first order is
$z/3^{d'-r}$ with
$$
           z\equiv 2^{-h}\Delta\pmod{3^{d'-r}},\qquad
           |z|\le 2N^{10}3^{d'-r}.                                \tag{3}
$$
With probability tending to one no such z is divisible by $2^L$
for $L=\lceil20\log_2 N\rceil$. For each h and $d'$ in this
range the indicated residue is uniform. The probability of any
candidate is at most $4N^{10}2^{-L}+3^{-(d'-r)}$, and there are
$O(N^2)$ choices. This includes the candidate zero.

Matching parities for L steps requires identical states modulo
$2^L$ by the binary parity bijection. We conclude that all
holds at slope equality, clipped at $t_0$, have length at most
$L+1$ including the date of the next mismatch, with probability
tending to one. This last event concerns only the binary records,
so it transfers back to the Haar model. We have used the real
bound only to establish it on the grid.

For a pair **within** one family stop the comparison at the first
equal slope. At that date their difference is an integer determined
by the prefix and offsets. Indeed the common variable cancels,
including the common $\Delta/3^{D-r}$ if present. The difference
is dyadic and is integral at two. With probability tending to
one its size is at most $2N^{10}$, by comparing the observed
binary prefixes to the grid. Starting the comparison at aligned
date one also covers initially equal limiting positions.
By [Pair (1)][P], for a fresh Haar input and its integer translate c,
the probability of missing equal-state and equal-additional-count
merger for m further dates is at most
$$
          C_\eta(1+|c|^\eta)/\sqrt{1+m},\qquad 0<\eta<1.
$$
Use $\eta=1/100$ and first take $m=\lfloor\epsilon N\rfloor$,
then send $\epsilon$ down to zero. The additional delay before
the two grades stay equal is $o_{\Pr}(N)$ on the observation
horizon. If the first equality occurs close to the end it
suffices to charge the short remaining part as delay. This use
of a stopped prefix is valid in the Haar model since the
current state has odd slope on the fresh tail.

## 4. Off-diagonal quadratic variations

Here are details of the stopped binary comparison so the role
of the rational offsets is explicit. Call a date live for a pair
if it is before its first slope equality within a family. Across
families all dates through the shortened horizon are live.
For either pair the sum of products of the two parity signs on
the live part of any initial time interval, divided by N,
converges to zero in probability, uniformly over the interval.

To see this let $g=K_j-K_i$. On mismatches g jumps by a fair
sign. Indeed the occurrence of a mismatch is known before
the current fresh bit. Thus at the successive jumps it is
simple random walk, which can be completed with independent
signs at any stop. While $g\ne0$, L successive matches from
a given date require equality of states modulo $2^L$.
The affine line with slope $3^g$ then gives conditional
probability at most
$$
             2^{-(L-v(g))_+},\qquad
             v(g)=v_2(3^g-1)\le2+v_2(g).
$$
This follows by solving one linear congruence for the first
state, which is Haar on a fresh tail. The inequality for v follows
by factoring successive differences of squares and holds also
for negative g.

For each fixed $l\ge1$, with probability tending to one,
every class modulo $2^l$ contains at most
$$
                   C(l+1)2^{-l} N                                \tag{4}
$$
live physical dates in its g values. The constant is independent
of l. To verify (4), allow $C_1 N$ jumps for a fixed $C_1>s+2$,
using the completed walk for upper bounds. A nonzero visit
uses a holding time of conditional mean at most $v(g)+2$.
The excess of the total time over the sum of these bounds is
$o_{\Pr}(N)$, also when counting a fixed class only. For example
use the centered holding times of the successive visits,
clipping at the observation end. Their conditional second
moments are $O(\log^2 N)$ since $|g|=O(N)$, so the martingale
variance bound suffices. The live zero visits use $o_{\Pr}(N)$
time. The expected number of visits to zero in the completed
walk is $O(\sqrt N)$ by the binomial bound, and §3 applies
to all of their holds in the observed part.

On each fixed residue modulus the occupation fractions of
the completed simple walk converge in probability to uniform,
also with arbitrary starting residue. This is the finite
irreducible chain time-average theorem. Weighting by
$1+v_2(g)$ away from zero does not spoil (4). For a fixed
truncation use
$\sum_{j\ge1}\mathbf1_{2^j\mid g}$ truncated in j, reinserting
zero for upper bounds. A class of depth l gets at most
$O((l+1)2^{-l})$ of this truncated mean, uniformly in the
truncation. The expected discarded part divided by N beyond
a fixed cutoff M is $O(2^{-M}+N^{-1/2}\log N)$. Indeed at walk
date h a class modulo $2^j$ has probability at most
$O(2^{-j}+(1+h)^{-1/2})$, by summing a unimodal binomial mass
function in steps of $2^{j-1}$ on its parity lattice. For
nonzero g only $O(\log N)$ valuations occur. Sending M to
infinity proves (4) with slack in C.

For each fixed a the same bound, with a changed constant, holds
for a slope class $3^g\bmod 2^a$, by the valuation inequality
applied to differences of exponents. Now retain any prefix
of live length $M'\ge\epsilon N$. At each of its dates the
conditional law of the two states modulo $2^a$ is the uniform
measure on an affine line. Let L be the average of those laws.
For two lines with slopes $v,v'$ the number of common points
is at most $2^{\min(a,v_2(v-v'))}$. By (4), also counting
coincident slopes, this gives
$$
               \sum_{x,y}L(x,y)^2
                     \le C_\epsilon(a+1)^2 2^{-2a}.              \tag{5}
$$
Indeed bound the intersection count by
$1+\sum_{l=1}^a2^l\mathbf1_{v\equiv v'\bmod2^l}$ and average.
All bounds for finitely many l hold simultaneously.

The empirical distribution of the actual pairs of residues
differs from L by $o_{\Pr}(1)$ in sum norm for fixed a,
uniformly in these prefixes. For each atom split the a-bit
lookaheads by their starting dates modulo a. Subtracting the
conditional probabilities gives bounded martingale differences
in each list. The maximal inequality controls all partial sums
there. An incomplete lookahead at the end costs $O(a)$ dates.
The binary parity bijection gives the same comparison for
length-a words of parity pairs. By (5) the entropy in bits
of the empirical word law is at least
$2a-O_\epsilon(\log(a+1))-o_{\Pr}(1)$. Subadditivity bounds
it above by a times the entropy of its one-date law up to
$o_{\Pr}(1)$, because the fixed offsets change only boundary
counts. Taking a sufficiently large fixed a proves that the
one-date law approaches the uniform law on the four symbols.
This proves the assertion about products of signs, since
prefixes of less than $\epsilon N$ live dates cost at most
$\epsilon$ and we may send $\epsilon$ down to zero.

## 5. Identifying the continuous limit

The diagonal predictable quadratic variations converge to time,
and the cross-family ones to zero by §4. Within a family, for a
pair with first slope equality at $\tau$, the predictable
covariation at time v differs from $(v-\tau/N)_+$ by
$o_{\Pr}(1)$ uniformly, by §§3–4. Cap the times at the
observation end. As in [PR 212][G], take any joint weak limit
of the tight paths, brackets and capped times. The martingale
identities for the paths and their pair products minus brackets
pass to the limit by the fourth moment bounds, first for bounded
continuous past tests and then by a monotone class argument.
Use the joint filtration of paths and brackets. The limiting
brackets are adapted and continuous.

For a within-family pair the limiting difference has a fixed
weak sign up to the limit of $\tau/N$ by the integer unit
jumps of the gap. It is zero afterward if the time is interior,
by §3 and tightness. When starts coincide one can first pass to
a subsequence of initial orderings on the finite sign space.
More precisely, keep that random initial ordering as an extra
variable in the filtration. Thus the appropriately signed gap
is a nonnegative martingale starting at the absolute difference
of the limiting starts. It cannot hit zero and then leave it.
Its bracket grows at rate two until the limiting capped meeting,
so this meeting is exactly the first zero capped at the horizon.
At an interior meeting the difference is zero by continuity
and the discrete slope equality. The discarded last
$O(N^{3/4})$ dates cost $o(1)$ in scaled brackets and
$o_{\Pr}(1)$ in the paths by tightness.

Lévy's characterization now gives independent Brownian motions
for all distinct representatives until the first within-family
meeting. One may append independent Brownian continuations
after the stop to apply the characterization. Identify the
meeting coordinates and repeat with the remaining representatives,
whose subsequent brackets have the same rule. This finite
construction uniquely gives two independent coalescing systems.
In particular each marginal has the desired law. The mean and
the second moment of the conditional expectation in (2) now
give (2), using the conjugate functional in the second copy
when B is complex.

[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
