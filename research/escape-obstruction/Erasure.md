# Fair continuation despite arbitrary prescribed exterior digits

**Explore · PROPOSED, source-qualified written proof.** Use binary
logs, $\gamma=\log 3$, and the integer shortcut
$T x=(3^e x+e)/2$, $e=x\bmod2$, on positive integers. Write
$Q_i$ for the number of odd departures before time $i$ and
$W_{[j,k)}$ for the parity word of those dates.

This strengthens [Later](Later.md), with the same finite-place
Subspace Theorem dependency through its §3. In particular the
supercritical conclusion there improves to the full fair law.
A ternary version of the adaptive replacement is used on
positive-drift blocks. An elementary argument for conditional
atomlessness suffices. Compare [PR 231, Ergodic (1)–(2)][erg]
for a stronger ternary entropy estimate in the stationary gap
setting. Here we work entirely with binary dates.

## 1. Statement

Let $X$ have any probability law on positive integers, varying
with $m\to\infty$. Take a consecutive interval $I\subset[0,m)$
of $l$ dates, $l\ge c m$ for fixed $c>0$. Let $U=W_I$.
Let $C$ include the complete upper part $\lfloor X/2^m\rfloor$
and all parity letters in $[0,m)\setminus I$. Any additional
discrete side information is allowed. No entropy bound on $C$
is needed.

Assume the law at a uniform cyclic position of $U$, averaged
over the position and $X$, converges in fixed word probabilities
to a stationary binary law $\mu$. Suppose its ergodic components
have **positive entropy rate almost surely**. With $h(\mu)$
the entropy rate, assume
$$
                 H(U\mid C)\ge l h(\mu)-o(l).                    \tag{1}
$$
The opposite inequality up to $o(l)$ follows from the block
partition argument of Later §2. The local letter frequencies
can vary both with $X$ and across the window. No bound on
the fraction of odd steps or their cumulative deviation is assumed.

For each finite binary word $w$, let $A_w(t)$ denote the number
of occurrences starting in $m+[0,t)$ on the actual trajectory.
Then
$$
 \boxed{\displaystyle
 \max_{\ 0\le t\le \gamma Q_m/(1-\gamma/2)}
       \big|A_w(t)-2^{-|w|}t\big|=o(m)
                 \quad\text{in probability}.}                  \tag{2}
$$
Use integer $t$. In particular when $I=[0,m)$ and $X$ lies
in any translated interval of length $O(2^m)$, (1) follows
from $H(W_{[0,m)})\ge mh(\mu)-o(m)$ with no side information
beyond the required $C$. The conclusion is also valid if we
replace these assumptions altogether by
$$
 H([T^m X]_{3^{Q_m}}\mid \lfloor X/2^m\rfloor)
                                  \ge \gamma\mathbb E Q_m-o(m),  \tag{3}
$$
where brackets indicate least residues. Thus for the translated
input in (1) of Later one can use either of its entropy tests at
**every** bias, even omitting the uniform grade assumption and
allowing a nonergodic limit with positive entropy components.
Indeed when the trit ceiling is lower than the parity ceiling,
(3) applies, and otherwise use that the residue is determined
by the word.

An application at the other end of the argument is that
**every proportional parity interval must lose entropy under
erasure** on a fixed strip under the same
component hypothesis. The last section gives a
precise uniform version including ordinary exterior bits.

## 2. An unpredictable block of ternary digits

For a stationary ergodic binary sequence $(e_i)_{i\in\mathbb Z}$
of entropy rate $h>0$ define in the ternary integers
$$
 V_i=\frac{e_i+3^{e_i}V_{i+1}}2
     =\sum_{j\ge0}3^{e_i+\cdots+e_{i+j-1}}2^{-j-1}e_{i+j}.
$$
The infinite sum exists almost surely by positive mean.
We will use this sequence in *reverse chronological order*.

The conditional law of $V_0$ given $\mathcal P=(e_j:j<0)$
is almost surely atomless. First, with $q=\sum_{j<n,\ j\ge0}e_j$,
$$
       2^n V_0=D+3^q V_n,\qquad
       D=\sum_{j=0}^{n-1}2^{n-j-1}3^{e_0+\cdots+e_{j-1}}e_j .
$$
This is the ordinary shortcut numerator for the reversed word.
It lies between $0$ and $3^n-2^n$ by comparison termwise with
the all-one word. Given $q$ it determines that word, since its
initial state modulo $2^n$ is $-3^{-q}D$, and the parity map is
bijective modulo $2^n$. Thus the two residues of $V_0,V_n$
modulo $3^n$, together with $q$, recover the word. Stationarity
gives
$$
                  2H([V_0]_{3^n})\ge nh-O(\log n).
$$
The information of $\mathcal P$ about this residue is $o(n)$.
Indeed $Ln$ letters determine the residue except with
probability $o(1)$ for $L$ a fixed integer larger than the
reciprocal mean. The information of $\mathcal P$ about those
letters is $H(e_0,\ldots,e_{Ln-1})-Lnh=o(n)$, and the
exception costs at most one flag and $o(n)$ further bits.

The event that the actual $V_0$ is an atom given $\mathcal P$
is invariant under shifting one date, up to null sets.
Conditioning further on the actual letter $e_0$ preserves this
event almost surely. Indeed a finite mixture's atom set is
the union of those of its positive-weight parts, and in a
given part the other countably many points outside its own
atoms have zero probability. Given that letter the affine
recursion is injective in $V_1$. This proves the invariance.
By ergodicity, positive probability would give probability one.
A purely atomic conditional law has
$H([V_0]_{3^n}\mid\mathcal P)=o(n)$, by first retaining finitely
many atoms for each past and then using bounded convergence
on entropy divided by $n$. This contradicts the preceding
bounds.

For any stationary law all of whose components have positive
entropy almost surely, apply the same conclusion within
components, which are determined by the past. Consequently
$$
 \mathbb E\max_v\Pr([V_0]_{3^B}=v\mid\mathcal P)
                       \longrightarrow0\qquad(B\to\infty).      \tag{4}
$$
For an atomless probability the maximum mass of a cylinder
at depth $B$ tends to zero by compactness.

## 3. From predictable groups in base two to base three

In this section suppose (1) holds, also allowing $O_K(\log m)$
bits of further records in $C$, with $K$ fixed. Split $I$
into $K$ consecutive blocks of lengths $l_i=l/K+O(1)$, using
the right-to-left index order of Later §3. Include in the
records the grades $q_i$ and the ceilings of the suffix
excesses $P_i$ there. Use the ordinary chronological order
inside each block to form its numerator $Z_i=Z(W_i)$.
Let the references be the marginal laws of the blocks of
$U$ conditional on $C$. As in Later (9), the average total
dependence cost is $o(m)$.

**Claim.** For each $\epsilon>0$ we can choose the grouping
parameters so that among the $q_i$ low trits of $Z_i$, summed
over all blocks, the expected number outside active groups is
at most $\epsilon l$ for all large $m$. These parameters work
for every fixed $K$, with $m\to\infty$ first.

Here a mark at a trit means that given the earlier (lower)
trits the largest reference probability for the next trit
is at most $1-\delta$. Reference probabilities are taken under
the corresponding pushforward of the block marginal. Read
from low to high, taking $B_0$ trits at each mark with that
many remaining and one inactive trit otherwise, as in
[Windows §2](Windows.md).

We detail the transfer of (4). Read the binary letters of
the blocks **backwards**. At each trit index $j=0,\ldots,q_i-1$
take the binary position immediately after reading $j$ ones,
stopping at the $j$-th one, with the empty prefix for $j=0$.
These positions are distinct. The preceding binary letters
determine the lower $j$ trits. If the binary prefix has length
$s$ and $j+u\le q_i$, the next $u$ trits are, modulo $3^u$,
$$
  \left\lfloor D_{\rm prev}/3^j\right\rfloor
                    +2^{l_i-s}[V_{\rm next}]_{3^u}.             \tag{5}
$$
Here $D_{\rm prev}$ is the contribution to $Z_i$ of that
reversed prefix, and the next address is computed starting
at the next reversed binary letter. This follows from the sum
in §2, since $Z_i$ is $2^{l_i}$ times the truncated address
in the reverse order. The multiplier on $V_{\rm next}$ is a
unit. Thus a guess for the next $u$ trits from the preceding
trits and $C$ makes a guess for the next address modulo $3^u$
from the earlier binary letters and $C$.

For clarity, at a uniformly chosen binary position of $U$
in this reverse order, the best success probability given
the full preceding block letters, the date and $C$ for
predicting that next address can be made arbitrarily small.
First choose $u$ large in (4) for the reversal of $\mu$.
Then choose a fixed length $d$ such that the next $d$ letters
supply $u$ ones with probability arbitrarily near one. This
uses positive mean on almost every component. For a length-$d$
word use a default answer if it lacks enough ones.
Under the limiting process the best prediction from any fixed
lookback has success at most (4) plus the default probability.

To pass this assertion to the actual conditional law, choose
a large fixed lookback $b$. Ignore the first $b$ and last $d$
positions per block. The average entropy for the next $d$
letters given the full preceding block letters, date and $C$
is $d h(\mu)+o(1)$. Indeed expand in one-letter conditionals
and sum, using the total block entropies and the bounded number
of lost boundary terms. Given only the last $b$ letters the
average entropy tends to $H_{\bar\mu}(b+d)-H_{\bar\mu}(b)$
where $\bar\mu$ is the reversed stationary law. As $b$ grows
this tends to $d h(\mu)$. The difference at each fixed $b$
is the expected divergence between the two predictors, so
Pinsker's inequality and finite alphabet convergence justify
the claim about success, after taking $b$ sufficiently large.
The probability of the default in the actual population is
also small. This argument uses a uniform binary position
before any restriction to positions after ones. Since those
positions are distinct, the *sum* of the success probabilities
over the usable trit indices, divided by $l$, is also arbitrarily
small by (5). A prediction rule on the selected positions
can simply be extended to all other positions. End effects at
fixed $d,b,u$ are negligible.

In particular apply this to the rule that greedily predicts
the most likely trit at each step. If the next $u$ positions
are unmarked but that prediction fails there, at least one
actual unmarked digit differs from its most likely value.
The expected total number of such individual errors is at most
$\delta\sum_i \mathbb E q_i\le\delta l$. They affect at most
$u$ starting positions apiece. Choose $u$ so the prediction
success bound above is below $\epsilon/4$, then $\delta$ with
$u\delta<\epsilon/4$. The expected number of unmarked intervals
of length $u$ is at most $\epsilon l/2+o(l)$. Choose
$B_0>4u/\epsilon$ and count runs of inactive positions just
as in Later §4. This proves the claim.

The inequality of Windows (4) now holds in base three, with
the uncovered charge counted in **bits**, i.e. multiplied by
$\gamma$. Use the low $q_i$ trits and declare any padding
trits inactive. Indeed in a group of $B_0$ trits the reference
law has positive mass on different classes modulo three,
uniformly for the chosen $\delta$. Their difference is a
unit, giving the same strict Fourier contraction on the
cyclic group of order $3^{B_0}$ and the identical compactness
and Taylor argument. Apply the predictable interleaved chain
rule directly to the trits of $Z_i$ and the fresh uniform.
One may charge conditional divergence using the full word
rather than its numerator by data processing. Thus either
base is available with a common positive contraction constant,
taking the lesser of the two. The analogous binary coverage
bound uses Later §4 on $U$ and remains valid with the side
information in (1) since all predictor entropy calculations
there are conditional on the side information.

## 4. A later window with an arbitrary initial grade profile

For now assume (1) and suppose that the linearly interpolated
profile of cumulative grades *inside* $I$, divided by $l$
with time rescaled to $[0,1]$, converges uniformly in probability
to a deterministic curve $g$. It is nondecreasing, 1-Lipschitz
and $g(1)=p>0$, the mean of $\mu$. Allow additional dates
$k=O(m)$ satisfying Later (4) for some $\zeta>0$, namely
$$
  \max_{0\le j\le k}
       \big(\gamma (Q_{m+k}-Q_{m+k-j})-j\big)=o(m),\quad
                \gamma Q_{m+k}-k\ge\zeta m .                    \tag{6}
$$
Use convergence in probability after division by $m$ and
probability tending to one, respectively. We prove, for
every $\epsilon>0$ and every sufficiently small fixed $a>0$,
$$
      \liminf_{m\to\infty}\frac1t H(W_{[m+k,m+k+t)})
                 \ \ge\ 1-\epsilon,\qquad t=\lfloor a l\rfloor. \tag{7}
$$
The same estimate under (3) needs no hypothesis on $g$
or $\mu$, using $l=m$.

For (3), condition throughout on the upper part and then
the two grades $Q_m,Q_{m+k}$. This costs only $O(\log m)$
additional information about the residue, and the lift used
in Later §2 has only two possibilities once the upper part
is given. Apply the uniform-residue calculation of Later §5,
valid at every grade satisfying (6). Restricting first to
good events of probability $1-o(1)$ changes the entropy
bounds by $o(m)$ by the chain rule and the bounded output
lengths. For (1) the same restriction permits a deterministic
$o(1)$ allowance on the normalized profile. Include the
two grades and the block records in $C$.

Use the entire length $m$ in the observation (5) of Later.
The contribution outside $I$ is a known translation given
$C$, since the grades of all blocks are known. Remove it at
a cost of at most two bits. As in §3, use $K$ blocks inside
$I$. Write
$$
       D_i=l_i+\lceil P_i\rceil+\lceil\log(m+1)\rceil .
$$
Use a binary replacement of $D_i$ bits if $l_i\ge\gamma q_i$,
and otherwise a ternary replacement of $\lceil D_i/\gamma\rceil$
trits. Write $d_i$ for the log of the number of choices
in the chosen base, so $D_i\le d_i<D_i+\gamma$. These widths
cover the numerators. Also
$$
        d_i-\max(l_i,\gamma q_i)\ge0,\qquad
        \sum_{i=1}^K(d_i-\max(l_i,\gamma q_i))
                           =o_{K\to\infty}(l)+o_{m\to\infty}(m). \tag{8}
$$
The first limit in this notation takes $m\to\infty$ at fixed
$K$ before increasing $K$. Indeed on each interval of the
limiting partition use the affine interpolation of $g$ at its
endpoints. For that interpolation the maximum suffix excess
is zero or the full excess, whichever is larger. The error
after scaling by $l$ is bounded by a constant times the sum
of the integrals on each interval of the absolute difference
between $g'$ and its interval average. This tends to zero by
approximation in $L^1$ by continuous functions. At fixed $K$
the profile error and integer roundings vanish after normalization.

A positive proportion of the blocks are eligible for the
visibility argument. More precisely choose an integer $b_2$
with $(1+b_2)p/4>2$. In the right-to-left order exclude the
first index and the final $b_2$ indices. Require
$$
        \gamma(q_i+\cdots+q_{i+b_2})> d_i +l/(10K).              \tag{9}
$$
For all large $K$ and then large $m$, at least $pK/4$
indices remain. Indeed the set where $g'>p/2$ has measure
at least $p/2$. At almost every such point the union of
its cell and the $b_2$ neighboring cells to its left has
average slope greater than $p/4$ for all large $K$ by
differentiation. Use bounded convergence on that set and
$d_i\le\gamma l/K+o(m)$ at fixed $K$. This gives slack
in (9) even after allowing profile errors.

Take $\eta=p/8$ and retain eligible indices, in order, until
the total of the $d_i$ first reaches $\eta l$. This total
is at most $(\eta+\gamma/K)l+o(m)$. Any sublist at spacings
at least $b_2+1$ is a valid separated list for Later §3
provided its width sum stays a fixed linear amount below
$\min(t,\zeta m)$. To verify this use the $K$ blocks and
the two exterior pieces of $[0,m)$, if nonempty, as the
ordered blocks there, with the exterior pieces inactive.
Inversion of the full inner residue uses exactly (9).
Every varying index has an entire internal block immediately
to its right. Its log width is at most
$\gamma l/K+o(m)$, strictly below the combined length of
these two blocks. Hence the negative valuation argument still
proves that every inactive form is nonzero. The product
estimate and the moving observation proof there use only
$d_i\ge\gamma q_i$, the width sum and the full grade.
In particular they allow fresh uniform integers with a
power of three as their range size. No extra conditioning
on those uniforms is used.

Apply the replacement schedule of Later §5 on the $K$ blocks
using exclusion distance $b_2$, always skipping unretained
indices. The conditional translation and lift argument applies
to either base by reducing the fresh difference modulo its
own range size, costing one lift bit. Given a small $\delta'>0$,
target stationary selection probability
$$
                          z=(1-\delta')a/\eta .
$$
First take both coverage errors in §3 much smaller than
$\eta\delta'$ and fix the resulting common contraction. Then
take $a>0$ small enough that the transition $z/(1-b_2z)$
fits that contraction and $t<\zeta m/2$. As $K$ increases,
the selected width lies between $(1-2\delta')t$ and
$(1-\delta'/2)t$ with probability tending to one, uniformly
over the records. This follows from geometric covariance
decay, the total retained width and the maximum width bound
above. Therefore the mean entropy after replacement is at
least $(1-2\delta')t-o_{K\to\infty}(l)-o_{m\to\infty}(m)$.

The uncovered cost is $z$ times at most the sum in (8)
and the expected uncovered binary and ternary lengths from
§3, measured in bits. This costs at most $\delta' t$ up to
the same order of errors, by our choice of tolerances.
The total dependence cost is $o(m)$. Telescoping and passing
first to large $m$ and then to large $K$ gives (7) on choosing
$3\delta'<\epsilon$. The arithmetic observation recovers this
lower bound for the actual letters even with the side
information, by the lift estimate of Later §2 and (6).

## 5. Passing to random profiles

We justify using (7) at almost every limiting profile even
when neither the source frequencies nor the final grade
concentrate. Use the random empirical law $\nu_m$ of $U$
with cyclic continuation, and in case (1) the random value
$$
                       J_m=-l^{-1}\log\Pr(U\mid C)
$$
evaluated at the actual word and records. At this stage use
the original $C$ only. These nonnegative variables are
uniformly integrable since $\Pr(J_m>1+z)\le 2^{-lz}$
for $z\ge0$ by counting words given $C$.

In any joint subsequential weak limit $(\nu,J)$ one has
$J\le h(\nu)$ almost surely. To check this, fix a word size
$b$. The number of possible empirical $b$-word frequency
vectors is polynomial in $l$. For each vector the number
of words realizing it is at most $2^{l H_{\nu_m}(b)/b+O_b(1)}$.
Indeed for a uniform draw in this class partition into
$b$-blocks, average over offsets and use entropy concavity,
or average cyclically in the class before partitioning.
Thus conditionally on any $C$, the probability of exceeding
$H_{\nu_m}(b)/b$ in $J_m$ by any fixed positive amount tends
to zero. Take all $b$, giving the assertion. The laws $\nu$
are stationary with barycenter $\mu$. By affinity under
stationary mixtures, $\mathbb E h(\nu)=h(\mu)$. This standard
entropy identity also follows by conditioning the next
letter on the infinite past, which identifies the ergodic
component by its word frequencies. Now (1) and uniform
integrability force
$$
                        J=h(\nu)\quad\text{almost surely}.
$$
Furthermore almost every $\nu$ has positive entropy components
almost surely, by disintegrating the same stationary mixture
into its ergodic components.

For (3) instead take
$$
           J_m=-m^{-1}\log\Pr([T^m X]_{3^{Q_m}}
                                  \mid\lfloor X/2^m\rfloor)
$$
at the actual residue, without recording the random grade.
Then $J_m\le\gamma Q_m/m+o(1)$ in probability as an upper
bound, by counting at most $3^q$ answers for each possible
grade $q$ and summing the exponential tail over $q$.
These $J_m$ are uniformly integrable by the same argument.
In any joint subsequential limit $J=\gamma\lim Q_m/m$ almost
surely in the sense of the limit coordinates, by (3).

Include in the joint limits the curves of §4 in (1), the
normalized grade $Q_m/m$, and all the additional-time curves
from Later §6 on $[0,10]$ with time divided by $m$.
Use compactness of the curve coordinates. Fix a point of
the limiting support satisfying the almost sure equalities
and component properties above. We can realize convergence
to it along a further sequence by conditioning on shrinking
neighborhoods sufficiently slowly, at cost $o(m)$ bits.
Indeed each fixed open neighborhood has positive lower
limiting probability and we can take a diagonal subsequence.
For any such event $E$ in case (1),
$$
 H(U\mid C,E=1)\ge l\,\mathbb E(J_m\mid E)+\log\Pr(E).
$$
Here $\Pr(U\mid C,E=1)\le\Pr(U\mid C)/\Pr(E\mid C)$ at
the sampled pair, and the conditional expectation given $E$
of $\log\Pr(E\mid C)$ is at least $\log\Pr(E)$ by nonnegativity
of divergence. The analogous inequality holds for the residue
in (3). This proves that the conditioned sequence meets the
same required saturation, with $\nu$ now the limiting input
law in (1), and with a deterministic limiting grade profile.
Any extra $O_K(\log m)$ bits in the proof of (7) can be added
afterwards.

Write $p_0$ for the chosen limiting value of $Q_m/m$. For
$p_0=0$ the target assertion at the limit is vacuous. Otherwise
let $P(v)$ be the limiting additional-time curve of ones
and $F(v)=\gamma P(v)-v$. At every contact
$$
       F(v)=\min_{0\le u\le v}F(u),\qquad F(v)>-\gamma p_0
$$
we can use (7) with $k=\lfloor vm\rfloor$, since (6) follows
from the chosen curves. As in Later §6 this forces every
word curve to have its fair right derivative there. In case
(1) pass also to a fixed limit of $l/m\ge c$ so the interval
length $a l$ in (7) yields the same right derivative test.
In particular the right derivative of $F$ is $\gamma/2-1<0$.
An interval strictly above the running minimum cannot start
before the first hit of $-\gamma p_0$, since it would start
at a contact with that negative right derivative. Integration
of the Lipschitz curves proves (2) at the limit, through
$v=\gamma p_0/(1-\gamma/2)<10$. This holds almost surely
in every joint subsequential limit. The maximum deviation
in (2), divided by $m$, is a continuous functional of the
limiting curves and endpoint up to $o(1)$ from the integer
grid. Hence (2) follows.

## 6. Exterior entropy loss on a single strip

Take $N$ consecutive distinct shortcut states in $[M,FM]$ for
fixed $F>1$, with $M\to\infty$ and $N/\log M\to\infty$.
Let $X$ be a uniformly sampled state, $m=\lceil\log(FM+1)\rceil$.
Suppose the stationary limit of the parity sequence sampled
on this segment exists and has positive entropy on almost
every ergodic component. For each fixed $c>0$ there is
$\eta>0$ such that for all large $M$ and **every** interval
$I=[s,s+l)\subset[0,m)$ with $l\ge c m$ one has
$$
            H(W_I\mid C)/l\le h(\mu)-\eta                         \tag{8}
$$
for either of these choices of $C$:

* all exterior parity letters within $[0,m)$,
* all ordinary binary digits of $X$ outside $I$, counting the
  units bit as position zero.

In the second case the same statement holds with the *interior
ordinary digits* in place of $W_I$, since given the lower
digits they are in bijection by the parity map.

Indeed the limiting averaged word statistics within each $I$
are the same as on the segment, uniformly, since shifting the
date by $O(m)$ changes its law by $O(m/N)$ in total variation.
If (8) failed, pass to a sequence approaching saturation. In
the first case use the full $m$ in (1), with upper part zero.
In the second case apply (1) with $m'=s+l$ in place of $m$.
The digits above $m'-1$ give the required upper part, and the
digits below $s$ give the earlier parity letters. This does
not require recovering any later parity from ordinary upper
digits. In either application the tested horizon $m'$ (or $m$)
is at least $c m$. Outside a proportion $O(m/N)$ of starts,
each interval of $O(m)$ dates used here stays in the strip.
Its grade differs from its length divided by $\gamma$ by
$O_F(1)$, by telescoping log ratios and the correction
$O(m/M)$. Thus (2) at one additional horizon length forces
the grade fraction to tend to $1/2$, whereas this fraction
tends to $1/\gamma$. This proves the uniform gap.

The same proof works for a subpower strip $[M,M^{1+o(1)}]$,
with $m$ chosen to cover that upper endpoint. The grade error
is then $o(m)$. These conclusions are restricted to limits
with the stated component property. They still allow, for
example at the level of entropy inequalities, that erasing a
small interval leaves essentially no uncertainty about it.

[check_erasure.py](check_erasure.py) checks the finite
reconstruction, trit indexing and ordinary bit bijection.
It does not check the asymptotic arguments.

[erg]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
