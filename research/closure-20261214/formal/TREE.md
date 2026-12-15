# Local statistics of the actual negative tree at the critical tilt

**PROPOSED written theorem, source-qualified.** Keep the sets
$P_j$ of [ATOMS](../global/ATOMS.md). Uniform sampling on one
level has the same exponential moments **on the log scale**
as iid bits of parameter $1/3$ run up to the $j$-th zero, for
all sufficiently small finite-range perturbations. This holds
even under a prescribed terminal string of $o(j)$ trits and
a logarithmic bound on every gap. It determines local large
deviation rates and the trajectory's empirical trit law.
The subexponential factor in $|P_j|$ remains undetermined.

## 1. Statement

Use inverse bits $0,1$ with
$$
                 I_0 y=2y,\qquad I_1 y=(2y-1)/3
$$
at integral states. Start at $-1$. Read the paths in inverse
order, writing $Y_i$ for the signed state before bit $B_i$
with $Y_0=-1$. For $j\ge1$, $m\in P_j$ corresponds to
exactly one legal word $w$ beginning with zero, containing
$j$ zeros, ending at $-m$. Indeed the first step leaves
the fixed point, subsequent magnitudes are at least two,
and the forward map on negative integers recovers every
letter in reverse order by parity. All such words are counted,
including those with ones after the last zero. Write $t=|w|$
and $k=t-j$ for the total and the grade.

Use natural logs and a fixed test length $r\ge1$. For a real
function $\phi$ of $r$ consecutive bits let $V_\phi(w)$
be its sum over the word, using a fixed zero past at the
left boundary and testing each window ending at a current bit.
Put $a=2/3$. On the binary histories of length $r-1$ use the
transition matrix adding the following weight to the entry
from $s$ to the history obtained by appending $b$ and
dropping the first bit,
$$
           e^{\phi(sb)}
             \begin{cases}
                a\,e^{-u}, & b=0,\\
                1/3,       & b=1.
             \end{cases}                                         \tag{1}
$$
For a zero-length history both edges go to the single state.
For $\|\phi\|_\infty$ sufficiently small let $u(\phi)$ be
the value of $u$ making the Perron eigenvalue one. It exists
uniquely and is real analytic near zero, since at zero the
eigenvalue is simple, has derivative $-a$ in $u$, and is
strictly decreasing in $u$.

For each $j$ let $E_j$ be any of the following families,
including simultaneous imposition of both restrictions.

* All $m\in P_j$.
* Prescribe $m\bmod 3^l$ arbitrarily with $l=o(j)$, including
  nonunit classes.
* Forbid every run of $\lceil\log_2 j\rceil$ zeros, equivalently
  bound each gap by that length with an analogous trailing test.

Then
$$
 \boxed{\quad
       \lim_{j\to\infty}j^{-1}\log
          \left(a^j\sum_{m\in E_j} e^{V_\phi(w(m))}\right)
                   =u(\phi).\quad}                               \tag{2}
$$
Both restricted conclusions are uniform in the choice of class
in the sequential sense. In particular $|E_j|=(3/2)^j e^{o(j)}$,
and the limiting log moment per zero under **uniform** sampling
is again $u(\phi)$.

For comparison, in an iid Bernoulli-$1/3$ tape stop at the
$j$-th zero and compute the same potential. Its exponential
moment is between fixed positive multiples of $e^{j u(\phi)}$.
Indeed normalize (1) to transition probabilities by multiplying
by the ratio of right Perron coordinates at the new and old
states. Each word gains only the ratio at its two ends. Under
the new chain the stopping time is finite almost surely.

## 2. Why binary words can be used without a fixed gap cap

We give the upper proof of (2) first. The argument is a
binary-time variant of [PIECES §§4–6](PIECES.md) and uses the
conditional entropy identity of [PR 231, ERGODIC (1)][E].
Set $\beta=\log_2(12/5)$ and
$$
                      D_i=i-\beta Q_i
$$
with $Q_i$ the count of ones before date $i$. All the words in
§1 have $D_i\ge0$. After the initial doubling, magnitudes
are at least two, and at a one the factor on magnitude is at
most $(2+1/2)/3$. In particular $t\le j/(1-1/\beta)$.
It suffices to bound, for each length $t$, the total weight
at score
$$
            V_\phi(w)+(\log a-u(\phi))j                         \tag{3}
$$
by $\exp(o(t))$ from above. We can allow every word with
$D_i\ge0$ beginning at the prescribed address.

Cut at minima as in PIECES. More explicitly, from date
zero choose as each next cut a last minimum of $D$ on
all **later** dates through $t$. Every piece has nonnegative
final relative score, and its nonempty prefix scores are at
least that final score. The number of possible pieces of
length $d$ from any fixed entering integer is $O((1+d)^2)$.
For fixed grade $k'$ the terminal integer is
$$
         2^d3^{-k'}Y-\tfrac13
                \sum_{h=1}^{k'}2^{d-i_h}3^{-(k'-h)}
$$
where $Y$ is the entering state and $i_h$ are local one
positions numbered from one. Each summand inside the sum
is at most one by the piece inequality and $\beta<\log_2 3$.
Thus at most $1+d$ possible terminal integers per grade suffice,
and each determines the piece by forwarding.

Use Gibbs probabilities on the words of a fixed length.
Writing their log weight sum as entropy plus expected score,
remove the long pieces by the diagonal truncation in PIECES §5.
In detail, on a subsequence all expected fractions of positions
at each fixed piece length converge. Keep pieces of lengths
through a slowly increasing cutoff so that the expected
retained fraction tends to the sum $\theta$ of these limits.
The removed boundaries use $o(t)$ bits to specify, and the
removed pieces cost $o(t)$ conditional entropy by the polynomial
piece count and the chronological chain rule. Their score per
date averaged over each piece is at most
$$
           \|\phi\|_\infty+(1-1/\beta)(\log a-u(\phi))<0          \tag{4}
$$
for small tests. If $\theta=0$ this already gives a strict
upper bound.

Otherwise take the stationary limit seen at retained dates
as in PIECES §5, including the piece lengths, relative
positions, bits and actual trit states. One may continue
the word at the right with zeros, even at a nonunit.
Tightness at retained positions and the $o(t)$ boundaries
give stationarity, with each date in a finite piece.
In each ergodic component the odd frequency $p$ satisfies
$p\le1/\beta$ by summing over piece starts. The score
contribution per retained date is given by the stationary
mean of (3). Windows crossing omitted boundaries cost
$o(t)$ in all.

The entropy contribution per retained date is at most
$$
                H(B_0\mid B_{i<0},Y_0),                          \tag{5}
$$
where the conditional entropy uses the unmarked state and
bit process. Indeed before each retained bit in the chain
rule we know the preceding bits and the full trit state.
Keep only a fixed finite past and fixed trit depth, use
concavity of conditional entropy, take the limit on finite
alphabets and then increase both precisions. This proves
the upper bound regardless of any loss from conditioning
on the boundaries. It averages over ergodic components
of the unmarked process. Those components are known from
its past, which is determined by the conditioning data
since for a known bit the state update can be reversed.

We record explicitly the binary version of (5). In an
ergodic component with binary entropy rate $h$ and
$p>0$, it equals
$$
                         (h-p\log3)_+.                           \tag{6}
$$
Indeed the state is determined by the future bits, since
its first $d$ trits are determined by reading the next
$d$ ones. Induce on $B_{-1}=1$, a set of measure $p$.
The successive gap process there is stationary ergodic,
of mean $1/p$. Its past is equivalent to the bit past
on that set. The conditional entropy of its next gap
given its past and the current state equals (5) divided
by $p$. To see this, use the chain rule on the successive
bits up to and including the next one. Each information
increment is the ordinary one-step information given
the entire past and the state at that date, because the
earlier state is recovered by reversing the known letters.
Averaging the sum on the inducing set gives the factor
$1/p$ by partitioning dates according to the most recent
one strictly before them. This argument with no state
conditioning gives $h/p$ for the entropy rate of the
gaps. Apply [ERGODIC (1)][E] to these two rates to obtain
(6). At $p=0$ the entropy is zero directly.

On a component with $h\le p\log3$, use (4). On every
other component the combined contribution per retained
date is bounded by
$$
         h-p\log3 +\mathbb E\phi+(1-p)(\log a-u(\phi))\le0 .     \tag{7}
$$
For the inequality compare the true one-step probabilities
given the bit past with the normalized transition probabilities
of (1). The mean log ratio of the Perron coordinates vanishes
by stationarity. Thus the left side is the negative expected
conditional relative entropy. Combining these bounds proves
the required upper estimate for (3), and then the upper
bound in (2).

## 3. Keeping the total, final trits and gap bound simultaneously

Take the stationary Markov bit law given by (1) after the
Perron normalization. Write $h,p$ for its entropy rate and
odd frequency. It gives equality in (7) and $h>p\log3$
for sufficiently small $\phi$, by continuity at the
Bernoulli law. The induced gap law of §2 has entropy
rate $h/p>\log3$, mean $1/p$ near three, and exponential
gap tails by positivity of the finitely many transitions.

Approximate this gap law on $\{1,\ldots,K\}$, with a large
fixed $K$, by clipping each gap to $K$. The loss of entropy
rate is at most $H(G\mid\min(G,K))=o_K(1)$ by the chain
rule and finite one-gap entropy. Mix with a constant sequence
of gaps $K$ in just the proportion needed to restore the
mean $1/p$. This costs $o_K(1)$ more by concavity, and
gives a stationary law of entropy rate above $\log3$ in
the mean interior of [CAPPED §1](CAPPED.md). For the
interior, truncated geometric laws of nearby means have
entropy above $\log3$ for large enough $K$.

The sum of $\phi$ over the bits of one gap is a function
of the present gap and at most $r$ preceding gaps, of
magnitude at most $\|\phi\|_\infty$ times the current gap.
Its expectation under the approximation tends to
$\mathbb E\phi/p$, by the inducing identity, integrable
domination for clipping, and the vanishing mean contribution
of the restoring mixture. At fixed $K$ this function is
a finite combination of gap pattern counts, so is available
among the tests in CAPPED.

Prescribe a terminal class modulo $3^l$ with $l=o(j)$, using
$l=1$ and any one class if none is required. Set
$$
          n=\lfloor jp/(1-p)\rfloor,\qquad
          m_0=\left\lceil\sqrt{jl}\right\rceil .
$$
Begin with zero, reaching $-2$. Take $n-m_0$ capped gaps
of exact total $j+n-1-2m_0$, ending at a unit. The ratio
of total to gap count tends to $1/p$ so CAPPED gives,
for each $\epsilon>0$ and suitable fixed $K$, at least
$$
       \exp\big((n-m_0)(h/p-\log3-\epsilon)\big)
$$
choices for all sufficiently large $j$, with potential per
gap within $\epsilon$ of $\mathbb E\phi/p$. Boundary tests
of fixed length have negligible cost.

Use [FAIRWINDOWS (2)](FAIRWINDOWS.md) to finish at the
specified signed trits with $m_0$ more gaps of total $2m_0$.
Here $l=o(m_0)$ and the cap $L=\lceil\log_2 j\rceil$
has $m_0 2^{-L}=o(1)$. This last piece has $o(j)$ bits,
so its score changes the lower bound by $o(j)$. The first
zero followed by the capped phase meets the same cap once
$K+1\le L$. These are distinct complete legal words with
exactly $j$ zeros. Consequently the lower rate for (2) is
at least
$$
         \log a+\frac{h-p\log3+\mathbb E\phi}{1-p}
                         =u(\phi),
$$
letting $\epsilon$ decrease to zero. This proves (2).

## 4. Local deviations and the observed trit law

Let $F$ be any fixed real function of $r$ bits, put
$u_F(t)=u(tF)$, and sample $m$ uniformly from any family
in §1. Then with exponentially small probability of any
fixed positive deviation,
$$
             V_F/j\longrightarrow u_F'(0)
                    =\tfrac32\mathbb E_{\mathrm{Ber}(1/3)} F.     \tag{8}
$$
Indeed use (2) and the exponential Markov bound on both
sides. The derivative follows by differentiating the simple
eigenvalue in (1) against the stationary distribution.
For $t$ in a sufficiently small open neighborhood of zero
and $x=u_F'(t)$ the local rate is exact,
$$
 \lim_{\epsilon\downarrow0}\lim_{j\to\infty}
 \frac1j\log\Pr\{|V_F/j-x|<\epsilon\}=u_F(t)-tx,                  \tag{9}
$$
interpreting the inner limit with either liminf or limsup.
Under weights proportional to $e^{tV_F}$, (2) gives
exponential concentration at $x$ by the same argument.
On the indicated event the reverse weight is between
$e^{-j(tx+|t|\epsilon)}$ and $e^{-j(tx-|t|\epsilon)}$,
giving (9).

Taking $F=1$ gives $|w|/j\to3/2$. Thus empirical bit
frequencies divided by the actual length converge to
their Bernoulli-$1/3$ values. The same holds in every
subinterval of length at least $\eta j$ for fixed
$\eta>0$. To see the latter, a subfamily of weight
$\exp(o(j))$ at score (3) with $\phi=0$ must have
$\theta=1$ by (4), and its stationary bit limit is the
ergodic Bernoulli law by equality in (7). One can fix
the length at a cost of a polynomial factor. Mark a
violating subinterval and decompose the expected empirical
law into this interval and the complement. Any part of
positive limiting proportion has stationary limiting
law by telescoping. Ergodicity forces each such law to
be the same Bernoulli law. Restricting to one sign of a
violation gives a contradiction, proving exponential
concentration.

In particular the empirical distribution of $Y_i$ converges
on every fixed trit cylinder to the geometric-gap series
law of parameter $1/3$ in [LOWER](LOWER.md), with the
same exponential concentration on all such long intervals.
Indeed read a fixed large number of bits ahead to determine
the state through the specified trit depth, except when too
few ones appear. The Bernoulli proportion of this exception
tends to zero with the number of bits read. This argument
also gives the joint limit with finitely many nearby bits.
It gives no estimate on the trit distribution at one
specified date of the path.

## 5. Local counts at any ergodic law, at exact grade

The same argument gives a local counting law beyond the
neighborhood in (2). Fix **any stationary ergodic binary
process** $\lambda$ with odd frequency $p>0$, entropy rate
$h$, and
$$
                           h>p\log3 .
$$
In particular $p<1$. Take any integers $k_j$ with
$k_j/(j+k_j)\to p$, put $t=j+k_j$ and require exactly
$k_j$ ones and $j$ zeros. For a positive integer $R$ let
$N_{j,R}$ count legal words satisfying these counts and
matching the $\lambda$ frequencies of all bit patterns
of lengths through $R$ within $1/R$. Use any of the
terminal and gap restrictions of §1. Then
$$
 \boxed{\quad
    \lim_{R\to\infty}\lim_{j\to\infty}\frac{1}{t}\log N_{j,R}
                           = h-p\log3,\quad}                     \tag{10}
$$
again in both liminf and limsup senses. This holds on
$P_j$ with the convention of §1. It also holds for
**every sequence of supplied trit units** if one counts
legal binary words directly from those units, with no
first-bit restriction and prescribing any terminal signed
cell. Even the upper bound needs no ordinary size or
barrier requirement on these targets. With $h\le p\log3$
the analogous upper rate is at most zero, with no claim
of nonemptiness.

Indeed for the lower bound use the induced gap law of
$\lambda$ of mean $1/p$ and entropy $h/p$. In §3 only
finite mean and finite one-gap entropy are required for
the clipping, mixture and finite-test approximation.
The mean is in the required interior for sufficiently
large fixed caps, since the entropy of the geometric
law with this mean dominates $h/p>\log3$. Replace $n$
in that construction by $k_j$, keeping $m_0$ unchanged.
At an arbitrary supplied unit omit the initial zero
and increase the first phase's total by one to compensate.
Use all the pattern indicators in place of the potential,
converting the per-gap frequencies to per-bit frequencies
by dividing by the limiting mean gap. The resulting
lower rate per bit is $p(h/p-\log3)$.

For the upper estimate along any diagonal of increasing
$R,j$ on which the sets are nonempty, sample uniformly
and take a random date, **without deleting any pieces**.
The entropy upper bound (5) holds with $\theta=1$
directly, since the entering trit state is determined by
the known initial address and preceding bits. The limiting
bits have law $\lambda$ and their trit states are fixed by
the future almost surely. Hence the joint limit is ergodic
and (6) gives the asserted upper bound. One can take a
diagonal tending to the iterated upper limit because
the tests are nested. This proves (10).

The positive rate condition is essential. For a mean gap
at most $\log_2 3$, including the limiting small-source
range of [START](../START.md), even the maximum binary
entropy obeys $h<p\log3$. Indeed the entropy per gap is
bounded by the geometric entropy at that mean, which is
strictly less than $\log3$ there. Thus the upper result
at an ergodic limit allows a single exceptional word,
precisely the size of obstruction in START.

[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md

