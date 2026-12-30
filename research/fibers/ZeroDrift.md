# Stabilization at zero real drift

**Explore · PROPOSED.** This argument is independent of the proposed
pressure formulas and entropy flattening. It applies to the ordinary
shortcut (take $a=3$) and to every fixed odd integer $a\ge3$, with
additive constant 1. Write
$$
 T(n)=\begin{cases}n/2& n\text{ even},\\
                 (an+1)/2& n\text{ odd},\end{cases}
 \qquad \gamma=\log_2 a,\qquad p=1/\gamma.
$$
We sample the **parities of the successive states** independently,
with probability $p$ of odd. This is the bias giving zero mean
log multiplier. In particular $p\ne1/2$. It is important that we
do not assume any such law for an individual positive integer.

A word $w$ of length $k$ is realized by a unique input residue
$r_w\in[0,2^k)$. Its map on the unrevealed quotient is
$$
 T^k(2^k u+r_w)=a^{h(w)}u+z_w,\qquad h(w)=\#\{i:w_i=1\}.
$$
The *fiber* consists of all words with the same pair $(h,z)$.
Let $M_k$ be the size of the fiber of the random prefix.
Let $F(k,h)$ count occupied maps at fixed grade $h$.

## 1. The result

There is an almost surely finite, positive integer $M_\infty$ with
$$
 M_k\uparrow M_\infty.
 \tag{1}
$$
In particular, eventually the only siblings are common extensions of
ones already present. For any fixed $C$ and $|h-pk|\le C\sqrt k$,
$$
 \frac{F(k,h)}{\binom{k}{h}}\ \longrightarrow\
 \kappa=\mathbb E(1/M_\infty)>0.
 \tag{2}
$$
The conditional multiplicity distribution at these grades converges
in total variation to the law in (1). We prove a polynomial error
for (2) in §6. The constant is strictly below one since the $a+1$ words of grade
one at length $a+1$ occupy at most $a$ maps.

Above real drift zero, a convergent real series bounds the number
of typical words per fiber. Compare the fair-coin positive-drift
argument in [Stabilization](../adversarial/Stabilization.md).
Here the same bound can grow exponentially in a square root.
The proof uses the change of the input **difference** during long
parity agreements. Its odd factor records the random number of odd
steps, which the next short block can detect.

For $a=3$ see [Clusters §§1,3,5][clusters] for the predictable
mismatch tilt, the off-grade bound and the use of a binomial
count to separate later long holds. Its unrestricted late-merge
error (10) for one translation would not cover a union over
exponentially many in $\sqrt k$. We test a short fixed window
immediately after each selected agreement, work with **two**
bounded-loss paths, then remove that restriction by uniform
sampling in the final fiber.

## 2. Fresh collisions

Put $Q_i=\sum_{b<i}w_b$ using zero-based letters. Define
$$
 S(w)=\sum_{0\le b<k:\ w_b=1}\frac{2^b}{a^{Q_{b+1}}},
 \qquad 2^k z_w=a^{Q_k}(r_w+S(w)).
 \tag{3}
$$
This follows by iteration. Every new input bit selects exactly one
new parity since the multiplier on the quotient is odd. In particular
one may use a 2-adic input $X$ realized by the entire infinite tape.
No real size of $X$ will be used. We have $0\le z_w<a^{Q_k}$
by induction. Before the next step the input bit allows an extra
$a^{Q_k}$, giving at most $2a^{Q_k}-1$. Halving this or applying
the odd shortcut gives the strict upper bound at the new grade.

Two words in a fiber that end in different letters will be called
a fresh collision. Any two different words in a fiber give a fresh
collision on deleting their longest common suffix. Indeed the grades
then agree and the common affine suffix is injective. Equality of intermediate
states on the two representatives forces equal prefix constants
by reduction modulo $a$ to the power of the common prefix grade. Conversely
equal maps extend to equal maps under a common parity suffix, proving
monotonicity of $M_k$.

Measure the worst loss of log multiplier on any interval by
$$
 R(w)=\max_{0\le i\le j\le k}(j-i-\gamma(Q_j-Q_i)).
$$
For any suffix, its own $S$ is between 0 and $k2^{R(w)}$.

**Key estimate.** There are $\eta,c>0$ depending only on $a$ such
that, with $r=\eta\sqrt{k\log k}$ (unsubscripted logs are natural),
the probability of a fresh collision of the random prefix with
*any* rival, both losses at most $r$, is at most
$$
 \exp(-c\sqrt{k\log k}) \tag{4}
$$
for all sufficiently large $k$. Here and in the proof of (4) any
fixed Bernoulli bias in $(0,1)$ different from $1/2$ works, with
constants depending on the bias. Zero drift is used only after (4).

## 3. Fix the displacement

For a rival $v$ put $d=r_v-r_w$. By (3), $d=S(w)-S(v)$, so
$0<|d|\le k2^r$. Starting at $X,Y=X+d$ realizes both words and
$T^kX=T^kY$. We will union over at most $2k2^r$ fixed integer
translations. Until that union all probabilities refer to one
deterministic $d$ and the unconditioned random tape of $X$.

Reveal the letters of $X$ in order. After $i$ letters one knows
both prefixes. Writing $X=r_{w[:i]}+2^i U$, the current states
have the form $a^{Q_i}U+b$ and $a^{Q'_i}U+b'$ with known integer
intercepts and rival grade $Q'_i$. In particular the next parity
mismatch is **predictable**, since the two slopes are odd.

Write $m$ for the total number of mismatches. For an aligned endpoint
$Q_k=Q'_k$, half of the mismatched letters of $X$ must be ones. Put
$\rho=2\sqrt{p(1-p)}<1$. The probability of such alignment with
$m\ge A r$ is at most $\rho^{Ar}$. Indeed at each mismatch multiply
a martingale by $1/(2p)$ on a one, $1/(2(1-p))$ on a zero, and
leave it unchanged elsewhere. Its mean is one and at alignment it
equals $\rho^{-m}$. Choose $A$ sufficiently large that the translation
union still leaves exponential decay in $r$.

At a date of equal grades before $k$, the difference
$D_i=T^iY-T^iX$ is a known integer. On the event in (4) it cannot
vanish before $k$, by the different final letters. Applying (3)
to the two remaining suffixes of equal grade and common endpoint
gives
$$
 0<|D_i|\le k2^r. \tag{5}
$$
The length $L$ of the coming agreement stretch is exactly
$\nu_2(D_i)$ since a shared step divides the difference by two
and multiplies it by an odd number. Thus every such stretch has
length at most $r+\log_2 k\le 2r$ for large $k$.

If the two grades differ at date $i$, agreement for $\ell$ steps
requires $(a^{Q'_i}-a^{Q_i})U+b'-b$ divisible by $2^\ell$ by the
parity bijection. The coefficient has valuation at most
$C_a+\log_2 k$, by factoring $a^s-1$ for $s=|Q'_i-Q_i|$ (odd
powers leave the valuation of $a-1$ unchanged, and after the first
squaring each further squaring increases it by one).
This forces at least $(\ell-C_a-\log_2 k)_+$ bits of $U$, up to
integer rounding, hence the same number of future letters of $X$.
The conditional probability is at most
$\max(p,1-p)^{(\ell-C_a-\log_2 k)_+}$, taking the constant large
enough.

Consequently, when $m\le Ar$, except on an event of probability
$\exp(-\Omega(k))$, fewer than $k/4$ dates are agreements at
unequal grades. To see this, list the at most $m+1$ disjoint
intervals of those dates in $\exp(O((m+1)\log k))$ ways.
For a fixed list of total length at least $k/4$, require unequal
grades at each left end and agreement throughout each interval.
The conditional bounds multiply by sequential exposure. The loss
in the exponent is only $O((m+1)\log k)=o(k)$. This estimate also
survives the translation union.

## 4. The test after a long agreement

The remaining event has at least $k/2$ dates in equal-grade
agreement stretches of length at least $k^{1/4}$. Indeed there
are at most $m+1$ stretches and $(m+1)k^{1/4}=o(k)$.
By (5) there are at least $k/(4r)$ such long stretches. All end
in time for a mismatch because the collision is fresh.

Set $W=\lceil 3\log_2 k\rceil$. Scan for the first date with equal
grades, nonzero difference, and known $L=\nu_2(D_i)\ge k^{1/4}$,
with $i+L+W\le k$. Test that stretch and the following $W$ letters,
then restart the search at $i+L+W$. Stop if no such date exists.

A test can cost at most two original long stretches, the one
containing its start and at most one more starting in the $W$-bit
window. A skipped part at the beginning of the next stretch can
make that stretch too short to test. At most one original long
stretch ends within the final $W$ dates, because $W<k^{1/4}$.
Thus at least $N=\lfloor k/(10r)\rfloor$ tests take place.

Here is the cost of a sparse mismatch pattern. At the start of
a test put $D_i=2^L u$ with $u$ odd. Conditional on the history
the number $J$ of ones during the $L$ shared steps is binomial
$(L,p)$, and
$$
 D_{i+L}=u a^J.
$$
Now condition also on the $W$ subsequent letters of $X$,
independent of $J$. Those specify $T^{i+L}X\bmod 2^W$.
Each pattern of mismatches in this window specifies the rival
parities there, hence $T^{i+L}Y\bmod 2^W$. This determines
$u a^J\bmod 2^W$. Distinct $0\le J\le k$ give distinct residues
by the valuation bound of §3 and the choice of $W$. Therefore
each pattern allows at most one $J$.

Call the test sparse if at most $b\log k$ mismatches occur in the
window. Choose $b>0$ small enough that
$\sum_{t\le b\log k}\binom{W}{t}\le k^{1/32}$ for all large $k$,
using $\binom{W}{t}\le(eW/t)^t$. By the binomial maximum estimate,
the conditional probability of a sparse test is at most
$$
 k^{1/32}O_p(L^{-1/2})\le k^{-1/16}. \tag{6}
$$
No part of the tape after the test start has been inspected when
selecting it. In particular (6) does not condition on how many
tests will eventually occur, on grades at $k$, or on (5).

Of the first $N$ tests, at most $Ar/(b\log k)$ are nonsparse,
so at least half are sparse for sufficiently small fixed $\eta$.
For a specified set of test numbers among these $N$, the probability
that all the designated tests occur and are sparse is at most (6)
to the power of the set size. Apply the conditional estimate at
each successive start, counting a missing designated test as failure.
The resulting bound for one translation is
$2^N k^{-N/32}$. Multiplication by $2k2^r$ leaves (4) on taking
$\eta$ small since $N\log k/r\sim1/(10\eta^2)$. This finishes the
key estimate.

## 5. Uniform control of rare rivals

For an integer $n\ge2$ call a prefix of length $k\ge n$ good if at
every length $n<j\le k$ its loss is at most
$r_j=\eta\sqrt{j\log j}$ and it does not have a fresh collision
there with a rival also of loss at most $r_j$.
Under the iid law, uniformly in $k$,
$$
 \Pr(\text{bad})=O(n^{-\delta}) \tag{7}
$$
for some $\delta>0$. Sum (4) over $j>n$. For the loss bound, on
$J\le j\le 2J$ the losses are all at most twice
$\max_{i\le2J}|i-\gamma Q_i|$. The centered bounded-increment
walk has probability at most $2\exp(-c_a r_J^2/J)$ of exceeding
$r_J/2$ in absolute maximum, by the exponential martingale maximal
inequality. Sum over dyadic $J=2^\ell n$.

In a length-$k$ fiber group the words by their common suffix
after time $n$. Every group has size exactly the multiplicity of
the corresponding length-$n$ prefix, by cancellation and extension.
**At most one group can contain any good words**, by deleting the
longest common suffix between two such words. In particular at most
$2^n$ words in each fiber are good. This is the step allowing an
unrestricted number of highly atypical rivals.

Inside each fiber the sampled prefix is uniform. Hence for every
$B>0$
$$
 \Pr(M_k>B)\le O(n^{-\delta})+2^n/B .
$$
Take $k\to\infty$, then $B\to\infty$, then $n\to\infty$.
Monotonicity proves (1). A useful stronger estimate comes from
drawing a second word uniformly from the same fiber. Its marginal
law is the same as that of the first word. The probability that
their suffixes after $n$ differ is precisely
$$
 \mathbb E(1-M_n/M_k)\le 2\Pr(\text{bad})\ll n^{-\delta}.
 \tag{8}
$$
The identical inequality holds with $M_k$ replaced by $M_\infty$
by monotone convergence.

## 6. Bridges

Uniform sampling at grade $h$ in (2) preserves uniformity within
each fiber. Estimate (7) still holds with a constant depending on
$C$. For the first half of the tape the conditional law is bounded
by a constant times the iid law. Divide the maximum atom of a
binomial on the remaining letters by the probability of the grade,
using Stirling. The same applies to the reversed second half.
For $j>k/2$ a loss violation requires a centered deviation of
order at least $\sqrt{k\log k}$ somewhere in one of those halves
because the endpoint is within $O(\sqrt k)$ of its mean. Apply
the same maximal inequality. For the fresh-collision events at
$j>k/2$ divide the sum of (4) by the probability of the grade,
losing only $O_C(\sqrt k)$. This proves the conditional versions
of (7) and (8), reducing $\delta$ if needed.

Take $n=\lfloor k^{1/4}\rfloor$. The conditional law of the first
$n$ bits has total variation distance $O_C(n^2/k+n/\sqrt k)$ from
the iid law. Couple sampling without replacement to sampling with
replacement until an index repeats, then compare the two biases.
Since $0\le 1/M_n-1/M_k\le1-M_n/M_k$, (8) for both laws gives

$$
 \frac{F(k,h)}{\binom{k}{h}}=\mathbb E(1/M_k\mid Q_k=h)
     =\kappa+O_C(k^{-\delta'})
$$
for some $\delta'>0$. For total variation of $M_k$, first couple
the $n$-prefixes as above. Under the iid law $M_n\le M_\infty$ is
tight. When $M_n\le B$ a change of multiplicity costs at least
$1/(B+1)$ in (8). Apply this for fixed $B$ under both laws, then
let $B$ grow. This proves the distribution assertion.

## 7. Scope

The polynomial rate concerns the normalized **count of maps**.
It does not give a comparable bound for the expected number of
rivals. A rare exceptional fiber can have very high multiplicity.
The translation test used a nonfair parity bias and random fresh
letters, including for the tests selected adaptively. A prescribed
positive integer has neither hypothesis. In particular (1) does
not rule out an orbit with no descent, or an isolated cycle.

[clusters]: https://github.com/GettysburgResearch/collatz/blob/9effe1e0aacad5297cbeed8cc3c8c730f4c9a31f/research/ordinary-descent-20261212/path/CLUSTERS.md
